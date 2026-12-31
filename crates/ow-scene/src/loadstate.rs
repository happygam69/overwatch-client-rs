//! The map/scene load state machine — the twelve-state lifecycle, its
//! forward/reverse edges, and the scene-system phase callbacks.
//!
//! `FUN_14076a210` (1,171 B) is the state-name table: twelve XOR-8 pages
//! at `0x14385a9fc`–`0x14385ab44`, answered as `local_68[param_1]`:
//!
//! ```text
//! 0 SHUTDOWN            1 SHUTTING DOWN      2 WAITING
//! 3 ABANDONING SCENES   4 HOTFIXING          5 REQUEST MAP DATA
//! 6 GLOBAL LOADING      7 WORLD LOADING      8 WORLD LOADED
//! 9 WORLD REPLICATING   10 GAME MODE LOADING 11 WORLD_RUNNING
//! ```
//!
//! The forward driver `FUN_1407691f0` switches on the state byte at `+0x28`
//! (`chunks/chunk_0339.txt`): `2→3`, `3→ notify → 4`, `4→5`, `5→
//! FUN_14076b900`, `6→ FUN_14076be70`, `7→ FUN_14076bc50`, `8→ notify → 9`,
//! `9→ notify → 10`, `10→ FUN_140c1e210 → 0xb`. The three callees' own
//! transitions are read in the same record (`chunks/chunk_0340.txt`): state
//! 5 resolves the map-data list and reaches 6, state 6 runs the world-load
//! cascade and reaches 7, state 7 walks the entity/component rows and reaches
//! 8. [`forward`] now carries those known next states too; the older pass-37
//! prose that swapped the labels of 5 and 6 is corrected by the switch order.
//!
//! `FUN_140769950` is the per-state poll; state 7 advances only when its eight
//! row arrays have no row with `+0xcc < 2` and the children's `+0x188` ready
//! gate passes. `FUN_14076d0a0` is the reverse stepper with the full table:
//! `3→2`, `4→3` (`vt+0x88`), `5→4` (`vt+0x80`), `6→5` (`vt+0x78`), `7→6`
//! (`vt+0x70`), `8→7` (`vt+0x68`), `9→8` (`vt+0x60`), `10→9` (`vt+0x58`),
//! `11→10` (`vt+0x50`). The children are the session/scene shell's `+0x250`
//! list; [`SceneSystem`] exposes those phase callback slots and
//! [`LoadMachine`] walks the table, notifying the children in forward order on
//! entry and reverse order on exit.
//!
//! `FUN_14076a6b0` is the hotfix-stall watcher with the recorded timers:
//! `120,000 ms` on `+0x78` and `30,000 ms` on `+0x70`, and the decoded labels
//! `HotfixCompletedLongStall`, `HotfixActiveSessionMismatch`,
//! `HotfixPendingSessionMissing`, `HotfixStalled`. The map-change apply
//! `FUN_1407693b0` remains a named constant, not a modelled walk.

/// The load state byte lives at this offset (`+0x28` in every recorded
/// switch).
pub const STATE_OFFSET: usize = 0x28;

/// The twelve states, in the name table's order.
#[derive(Clone, Copy, Debug, PartialEq, Eq, PartialOrd, Ord)]
pub enum LoadState {
    /// `0` — `SHUTDOWN`.
    Shutdown,
    /// `1` — `SHUTTING DOWN`.
    ShuttingDown,
    /// `2` — `WAITING`.
    Waiting,
    /// `3` — `ABANDONING SCENES`.
    AbandoningScenes,
    /// `4` — `HOTFIXING`.
    Hotfixing,
    /// `5` — `REQUEST MAP DATA`.
    RequestMapData,
    /// `6` — `GLOBAL LOADING`.
    GlobalLoading,
    /// `7` — `WORLD LOADING`.
    WorldLoading,
    /// `8` — `WORLD LOADED`.
    WorldLoaded,
    /// `9` — `WORLD REPLICATING`.
    WorldReplicating,
    /// `10` — `GAME MODE LOADING`.
    GameModeLoading,
    /// `11` — `WORLD_RUNNING`.
    WorldRunning,
}

impl LoadState {
    /// The state's value — the byte the switches read.
    #[must_use]
    pub const fn value(self) -> u8 {
        self as u8
    }

    /// The state's name, verbatim from the decoded pages.
    #[must_use]
    pub const fn name(self) -> &'static str {
        match self {
            LoadState::Shutdown => "SHUTDOWN",
            LoadState::ShuttingDown => "SHUTTING DOWN",
            LoadState::Waiting => "WAITING",
            LoadState::AbandoningScenes => "ABANDONING SCENES",
            LoadState::Hotfixing => "HOTFIXING",
            LoadState::RequestMapData => "REQUEST MAP DATA",
            LoadState::GlobalLoading => "GLOBAL LOADING",
            LoadState::WorldLoading => "WORLD LOADING",
            LoadState::WorldLoaded => "WORLD LOADED",
            LoadState::WorldReplicating => "WORLD REPLICATING",
            LoadState::GameModeLoading => "GAME MODE LOADING",
            LoadState::WorldRunning => "WORLD_RUNNING",
        }
    }

    /// The state for a byte value; every byte past the table is `None`,
    /// because the table has twelve pages and no else-arm is recorded.
    #[must_use]
    pub const fn from_value(value: u8) -> Option<Self> {
        Some(match value {
            0 => LoadState::Shutdown,
            1 => LoadState::ShuttingDown,
            2 => LoadState::Waiting,
            3 => LoadState::AbandoningScenes,
            4 => LoadState::Hotfixing,
            5 => LoadState::RequestMapData,
            6 => LoadState::GlobalLoading,
            7 => LoadState::WorldLoading,
            8 => LoadState::WorldLoaded,
            9 => LoadState::WorldReplicating,
            10 => LoadState::GameModeLoading,
            11 => LoadState::WorldRunning,
            _ => return None,
        })
    }
}

/// What `FUN_1407691f0`'s switch does with a state: either the numeric
/// edge the record spells, or the callee it hands the advance to.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Advance {
    /// The switch writes the next state directly (`2→3`, `4→5`, `8→9`,
    /// `9→10`).
    Set(LoadState),
    /// The switch notifies and then writes the next state (`3→ notify +
    /// 4`).
    NotifyThenSet(LoadState),
    /// The switch calls a function that performs the state's work; the
    /// address is the callee and the read record gives the state it reaches.
    Calls {
        callee: u64,
        known_next: Option<LoadState>,
    },
}

/// The forward driver's dispatch for a state.
///
/// `None` for states the switch has no arm for (`0`, `1`, `11`): the
/// record's switch starts at `2`, and the terminal state does not advance
/// forward.
#[must_use]
pub const fn forward(state: LoadState) -> Option<Advance> {
    Some(match state {
        LoadState::Waiting => Advance::Set(LoadState::AbandoningScenes),
        LoadState::AbandoningScenes => Advance::NotifyThenSet(LoadState::Hotfixing),
        LoadState::Hotfixing => Advance::Set(LoadState::RequestMapData),
        LoadState::RequestMapData => Advance::Calls {
            callee: 0x14076b900,
            known_next: Some(LoadState::GlobalLoading),
        },
        LoadState::GlobalLoading => Advance::Calls {
            callee: 0x14076be70,
            known_next: Some(LoadState::WorldLoading),
        },
        LoadState::WorldLoading => Advance::Calls {
            callee: 0x14076bc50,
            known_next: Some(LoadState::WorldLoaded),
        },
        LoadState::WorldLoaded => Advance::Set(LoadState::WorldReplicating),
        LoadState::WorldReplicating => Advance::Set(LoadState::GameModeLoading),
        LoadState::GameModeLoading => Advance::Calls {
            // The record spells this arm as `FUN_140c1e210 + 0xb`: the
            // callee sets state 0xb.
            callee: 0x140c1e210,
            known_next: Some(LoadState::WorldRunning),
        },
        LoadState::Shutdown | LoadState::ShuttingDown | LoadState::WorldRunning => {
            return None;
        }
    })
}

/// The reverse stepper `FUN_14076d0a0`'s edge for a state.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct ReverseEdge {
    /// State the reverse step writes.
    pub to: LoadState,
    /// Child phase notified during the step, if any. The children are walked
    /// in reverse order, and every phase here is a leave callback.
    pub phase: Option<ScenePhase>,
}

/// The reverse table, read from `FUN_14076d0a0`'s switch.
///
/// `None` for states with no reverse arm (`0`, `1`, `2`). State `5→4` also
/// releases the pending map record; [`LoadMachine::reverse_one`] clears it.
#[must_use]
pub const fn reverse(state: LoadState) -> Option<ReverseEdge> {
    Some(match state {
        LoadState::AbandoningScenes => ReverseEdge {
            to: LoadState::Waiting,
            phase: None,
        },
        LoadState::Hotfixing => ReverseEdge {
            to: LoadState::AbandoningScenes,
            phase: Some(ScenePhase::LeaveHotfixing),
        },
        LoadState::RequestMapData => ReverseEdge {
            to: LoadState::Hotfixing,
            phase: Some(ScenePhase::LeaveRequestMapData),
        },
        LoadState::GlobalLoading => ReverseEdge {
            to: LoadState::RequestMapData,
            phase: Some(ScenePhase::LeaveGlobalLoading),
        },
        LoadState::WorldLoading => ReverseEdge {
            to: LoadState::GlobalLoading,
            phase: Some(ScenePhase::LeaveWorldLoading),
        },
        LoadState::WorldLoaded => ReverseEdge {
            to: LoadState::WorldLoading,
            phase: Some(ScenePhase::LeaveWorldLoaded),
        },
        LoadState::WorldReplicating => ReverseEdge {
            to: LoadState::WorldLoaded,
            phase: Some(ScenePhase::LeaveWorldReplicating),
        },
        LoadState::GameModeLoading => ReverseEdge {
            to: LoadState::WorldReplicating,
            phase: Some(ScenePhase::LeaveGameModeLoading),
        },
        LoadState::WorldRunning => ReverseEdge {
            to: LoadState::GameModeLoading,
            phase: Some(ScenePhase::LeaveWorldRunning),
        },
        LoadState::Shutdown | LoadState::ShuttingDown | LoadState::Waiting => return None,
    })
}

/// The scene-system phase callbacks, mapped to the client's child-vtable
/// offsets.
///
/// The session/scene shell's `+0x250` child list is fanned out on every load
/// state transition. The entry phases are called in child order, the leave
/// phases in reverse child order, and the ready gate is tested by the state-7
/// poll.
#[derive(Clone, Copy, Debug, PartialEq, Eq, Hash)]
pub enum ScenePhase {
    /// `vt+0x10`, state 3 entry.
    EnterAbandoningScenes,
    /// `vt+0x18`, state 4 entry.
    EnterHotfixing,
    /// `vt+0x20`, state 5 entry.
    EnterRequestMapData,
    /// `vt+0x30`, state 7 entry.
    EnterWorldLoading,
    /// `vt+0x38`, state 8 entry.
    EnterWorldLoaded,
    /// `vt+0x40`, state 9 entry.
    EnterWorldReplicating,
    /// `vt+0x48`, state 10 entry.
    EnterGameModeLoading,
    /// `vt+0x50`, reverse 11→10.
    LeaveWorldRunning,
    /// `vt+0x58`, reverse 10→9.
    LeaveGameModeLoading,
    /// `vt+0x60`, reverse 9→8.
    LeaveWorldReplicating,
    /// `vt+0x68`, reverse 8→7.
    LeaveWorldLoaded,
    /// `vt+0x70`, reverse 7→6.
    LeaveWorldLoading,
    /// `vt+0x78`, reverse 6→5.
    LeaveGlobalLoading,
    /// `vt+0x80`, reverse 5→4.
    LeaveRequestMapData,
    /// `vt+0x88`, reverse 4→3.
    LeaveHotfixing,
    /// `vt+0x188`, the state-7 ready gate (not a transition notification).
    ReadyGate,
}

impl ScenePhase {
    /// The client vtable byte offset of the callback.
    #[must_use]
    pub const fn vtable_slot(self) -> u32 {
        match self {
            ScenePhase::EnterAbandoningScenes => 0x10,
            ScenePhase::EnterHotfixing => 0x18,
            ScenePhase::EnterRequestMapData => 0x20,
            ScenePhase::EnterWorldLoading => 0x30,
            ScenePhase::EnterWorldLoaded => 0x38,
            ScenePhase::EnterWorldReplicating => 0x40,
            ScenePhase::EnterGameModeLoading => 0x48,
            ScenePhase::LeaveWorldRunning => 0x50,
            ScenePhase::LeaveGameModeLoading => 0x58,
            ScenePhase::LeaveWorldReplicating => 0x60,
            ScenePhase::LeaveWorldLoaded => 0x68,
            ScenePhase::LeaveWorldLoading => 0x70,
            ScenePhase::LeaveGlobalLoading => 0x78,
            ScenePhase::LeaveRequestMapData => 0x80,
            ScenePhase::LeaveHotfixing => 0x88,
            ScenePhase::ReadyGate => 0x188,
        }
    }

    /// True for the leave callbacks, which walk the children in reverse order.
    #[must_use]
    pub const fn is_leave(self) -> bool {
        matches!(
            self,
            ScenePhase::LeaveWorldRunning
                | ScenePhase::LeaveGameModeLoading
                | ScenePhase::LeaveWorldReplicating
                | ScenePhase::LeaveWorldLoaded
                | ScenePhase::LeaveWorldLoading
                | ScenePhase::LeaveGlobalLoading
                | ScenePhase::LeaveRequestMapData
                | ScenePhase::LeaveHotfixing
        )
    }
}

/// One scene child system, as the load state machine drives it.
///
/// Default methods are no-ops; a system overrides the phases it handles.
/// `ready` is the `vt+0x188` gate polled in state 7; a system with nothing
/// asynchronous is ready by default.
pub trait SceneSystem {
    /// The state-7 poll gate (`vt+0x188`).
    fn ready(&self) -> bool {
        true
    }
    /// `vt+0x10`: state 3 entered.
    fn enter_abandoning_scenes(&mut self) {}
    /// `vt+0x18`: state 4 entered.
    fn enter_hotfixing(&mut self) {}
    /// `vt+0x20`: state 5 entered.
    fn enter_request_map_data(&mut self) {}
    /// `vt+0x30`: state 7 entered.
    fn enter_world_loading(&mut self) {}
    /// `vt+0x38`: state 8 entered.
    fn enter_world_loaded(&mut self) {}
    /// `vt+0x40`: state 9 entered.
    fn enter_world_replicating(&mut self) {}
    /// `vt+0x48`: state 10 entered.
    fn enter_game_mode_loading(&mut self) {}
    /// `vt+0x50`: reverse 11→10.
    fn leave_world_running(&mut self) {}
    /// `vt+0x58`: reverse 10→9.
    fn leave_game_mode_loading(&mut self) {}
    /// `vt+0x60`: reverse 9→8.
    fn leave_world_replicating(&mut self) {}
    /// `vt+0x68`: reverse 8→7.
    fn leave_world_loaded(&mut self) {}
    /// `vt+0x70`: reverse 7→6.
    fn leave_world_loading(&mut self) {}
    /// `vt+0x78`: reverse 6→5.
    fn leave_global_loading(&mut self) {}
    /// `vt+0x80`: reverse 5→4.
    fn leave_request_map_data(&mut self) {}
    /// `vt+0x88`: reverse 4→3.
    fn leave_hotfixing(&mut self) {}
}

fn notify(system: &mut dyn SceneSystem, phase: ScenePhase) {
    match phase {
        ScenePhase::EnterAbandoningScenes => system.enter_abandoning_scenes(),
        ScenePhase::EnterHotfixing => system.enter_hotfixing(),
        ScenePhase::EnterRequestMapData => system.enter_request_map_data(),
        ScenePhase::EnterWorldLoading => system.enter_world_loading(),
        ScenePhase::EnterWorldLoaded => system.enter_world_loaded(),
        ScenePhase::EnterWorldReplicating => system.enter_world_replicating(),
        ScenePhase::EnterGameModeLoading => system.enter_game_mode_loading(),
        ScenePhase::LeaveWorldRunning => system.leave_world_running(),
        ScenePhase::LeaveGameModeLoading => system.leave_game_mode_loading(),
        ScenePhase::LeaveWorldReplicating => system.leave_world_replicating(),
        ScenePhase::LeaveWorldLoaded => system.leave_world_loaded(),
        ScenePhase::LeaveWorldLoading => system.leave_world_loading(),
        ScenePhase::LeaveGlobalLoading => system.leave_global_loading(),
        ScenePhase::LeaveRequestMapData => system.leave_request_map_data(),
        ScenePhase::LeaveHotfixing => system.leave_hotfixing(),
        ScenePhase::ReadyGate => {}
    }
}

/// The map/scene request the load machine carries while loading.
///
/// The client's pending record lives at state machine `+0x30`; this is the
/// loader-relevant identity, not the full `0x138`-byte record.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub struct LoadRecord {
    pub header: Option<u64>,
    pub base_map: Option<u64>,
    pub scene_map: Option<u64>,
}

/// Why [`LoadMachine::advance`] or [`LoadMachine::reverse_to`] refused.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum StepError {
    /// State 2 (`WAITING`) has no pending record yet.
    MissingRecord,
    /// State 7's poll gate is not met.
    NotReady,
    /// The requested state cannot be reached by the read reverse table.
    NoReversePath { from: LoadState, to: LoadState },
}

impl core::fmt::Display for StepError {
    fn fmt(&self, f: &mut core::fmt::Formatter<'_>) -> core::fmt::Result {
        match self {
            StepError::MissingRecord => write!(f, "load state WAITING has no pending map record"),
            StepError::NotReady => write!(f, "load state WORLD LOADING is not ready"),
            StepError::NoReversePath { from, to } => {
                write!(f, "no reverse path from {} to {}", from.name(), to.name())
            }
        }
    }
}

impl std::error::Error for StepError {}

/// The load state machine, with the client's forward/reverse edges and the
/// scene child fanout.
///
/// The machine starts in `SHUTDOWN`; [`LoadMachine::start`] is the load-request
/// setter (`+0x28 = 2`) and moves it to `WAITING` with the pending record.
/// Each [`LoadMachine::advance`] runs one forward state step, each
/// [`LoadMachine::reverse_one`] one reverse step. `history` records every
/// state entered.
pub struct LoadMachine {
    state: LoadState,
    record: Option<LoadRecord>,
    systems: Vec<Box<dyn SceneSystem>>,
    history: Vec<LoadState>,
}

impl Default for LoadMachine {
    fn default() -> Self {
        Self::new()
    }
}

impl LoadMachine {
    /// A machine at `SHUTDOWN`, with no systems attached.
    #[must_use]
    pub fn new() -> Self {
        Self {
            state: LoadState::Shutdown,
            record: None,
            systems: Vec::new(),
            history: Vec::new(),
        }
    }

    /// The current state.
    #[must_use]
    pub fn state(&self) -> LoadState {
        self.state
    }

    /// The pending map record, if any.
    #[must_use]
    pub fn record(&self) -> Option<LoadRecord> {
        self.record
    }

    /// Every state entered since [`LoadMachine::start`], in order.
    #[must_use]
    pub fn history(&self) -> &[LoadState] {
        &self.history
    }

    /// Number of attached child systems.
    #[must_use]
    pub fn system_count(&self) -> usize {
        self.systems.len()
    }

    /// Attach a scene child system to the phase fanout.
    pub fn add_system(&mut self, system: Box<dyn SceneSystem>) {
        self.systems.push(system);
    }

    /// The load-request setter: write the pending record and enter `WAITING`.
    pub fn start(&mut self, record: LoadRecord) {
        self.record = Some(record);
        self.state = LoadState::Waiting;
        self.history.clear();
        self.history.push(LoadState::Waiting);
    }

    /// Whether every attached child reports its state-7 ready gate.
    #[must_use]
    pub fn all_ready(&self) -> bool {
        self.systems.iter().all(|system| system.ready())
    }

    fn enter(&mut self, state: LoadState) {
        self.state = state;
        self.history.push(state);
    }

    fn fanout(&mut self, phase: ScenePhase) {
        if phase.is_leave() {
            for system in self.systems.iter_mut().rev() {
                notify(system.as_mut(), phase);
            }
        } else {
            for system in self.systems.iter_mut() {
                notify(system.as_mut(), phase);
            }
        }
    }

    /// Run one forward step. Returns the new state, or `None` from a state
    /// with no forward arm (`SHUTDOWN`, `SHUTTING DOWN`, `WORLD_RUNNING`).
    ///
    /// State 2 requires a pending record; state 7 requires every attached
    /// child's ready gate, matching `FUN_140769950`'s poll.
    pub fn advance(&mut self) -> Result<Option<LoadState>, StepError> {
        match self.state {
            LoadState::Shutdown | LoadState::ShuttingDown | LoadState::WorldRunning => {
                return Ok(None);
            }
            LoadState::Waiting => {
                if self.record.is_none() {
                    return Err(StepError::MissingRecord);
                }
                self.enter(LoadState::AbandoningScenes);
            }
            LoadState::AbandoningScenes => {
                self.fanout(ScenePhase::EnterAbandoningScenes);
                self.enter(LoadState::Hotfixing);
            }
            LoadState::Hotfixing => {
                self.fanout(ScenePhase::EnterHotfixing);
                self.enter(LoadState::RequestMapData);
            }
            LoadState::RequestMapData => {
                // FUN_14076b900 notifies the children at +0x20 before reaching 6.
                self.fanout(ScenePhase::EnterRequestMapData);
                self.enter(LoadState::GlobalLoading);
            }
            LoadState::GlobalLoading => {
                // FUN_14076be70's cascade has no child notification slot.
                self.enter(LoadState::WorldLoading);
            }
            LoadState::WorldLoading => {
                if !self.all_ready() {
                    return Err(StepError::NotReady);
                }
                self.fanout(ScenePhase::EnterWorldLoading);
                self.enter(LoadState::WorldLoaded);
            }
            LoadState::WorldLoaded => {
                self.fanout(ScenePhase::EnterWorldLoaded);
                self.enter(LoadState::WorldReplicating);
            }
            LoadState::WorldReplicating => {
                self.fanout(ScenePhase::EnterWorldReplicating);
                self.enter(LoadState::GameModeLoading);
            }
            LoadState::GameModeLoading => {
                self.fanout(ScenePhase::EnterGameModeLoading);
                self.enter(LoadState::WorldRunning);
            }
        }
        Ok(Some(self.state))
    }

    /// Advance until a state with no forward arm or a blocked gate; returns
    /// the final state.
    pub fn run_to_end(&mut self) -> Result<LoadState, StepError> {
        while self.advance()?.is_some() {}
        Ok(self.state)
    }

    /// Run the forward path to `WORLD_RUNNING` from a started machine.
    pub fn run_to_running(&mut self) -> Result<LoadState, StepError> {
        self.run_to_end()
    }

    /// Run one reverse step from the reverse table, notifying the children in
    /// reverse order. Returns the new state, or `None` when no reverse arm
    /// exists.
    pub fn reverse_one(&mut self) -> Option<LoadState> {
        let edge = reverse(self.state)?;
        if let Some(phase) = edge.phase {
            self.fanout(phase);
        }
        // FUN_14076c8d0's 5→4 path frees the pending +0x30 record.
        if self.state == LoadState::RequestMapData {
            self.record = None;
        }
        self.state = edge.to;
        self.history.push(edge.to);
        Some(edge.to)
    }

    /// Walk the reverse table until `target`; refuses when a step has no
    /// reverse arm before reaching it.
    pub fn reverse_to(&mut self, target: LoadState) -> Result<LoadState, StepError> {
        while self.state != target {
            let from = self.state;
            if self.reverse_one().is_none() {
                return Err(StepError::NoReversePath { from, to: target });
            }
        }
        Ok(self.state)
    }
}

/// The state-name table's own address and page span.
pub const STATE_NAME_TABLE: u64 = 0x14385a9fc;
/// The first decoded page.
pub const STATE_NAME_PAGES_START: u64 = 0x14385a9fc;
/// One past the last decoded page.
pub const STATE_NAME_PAGES_END: u64 = 0x14385ab44;

/// The hotfix-stall watcher's long timer, on `+0x78`.
pub const HOTFIX_LONG_STALL_MS: u32 = 120_000;
/// The watcher's short timer, on `+0x70`.
pub const HOTFIX_SHORT_STALL_MS: u32 = 30_000;
/// The watcher's timer offsets, in the record's order (`+0x78`, `+0x70`).
pub const HOTFIX_TIMER_OFFSETS: [usize; 2] = [0x78, 0x70];
/// The watcher's decoded labels.
pub const HOTFIX_LABELS: [&str; 4] = [
    "HotfixCompletedLongStall",
    "HotfixActiveSessionMismatch",
    "HotfixPendingSessionMissing",
    "HotfixStalled",
];

/// The per-state poll (`FUN_140769950`).
pub const POLL: u64 = 0x140769950;
/// The forward driver (`FUN_1407691f0`).
pub const FORWARD_DRIVER: u64 = 0x1407691f0;
/// The state-name table (`FUN_14076a210`).
pub const STATE_NAME_FUNCTION: u64 = 0x14076a210;
/// The hotfix-stall watcher (`FUN_14076a6b0`).
pub const STALL_WATCHER: u64 = 0x14076a6b0;
/// The reverse stepper (`FUN_14076d0a0`).
pub const REVERSE_STEPPER: u64 = 0x14076d0a0;
/// The map-change apply (`FUN_1407693b0`) — read by name only.
pub const MAP_CHANGE_APPLY: u64 = 0x1407693b0;
/// The state-5 callee (`FUN_14076b900`).
pub const REQUEST_MAP_DATA: u64 = 0x14076b900;
/// The state-6 callee (`FUN_14076be70`).
pub const GLOBAL_LOADING: u64 = 0x14076be70;
/// The state-7 callee (`FUN_14076bc50`).
pub const WORLD_LOADING: u64 = 0x14076bc50;
/// The state-10 callee (`FUN_140c1e210`).
pub const GAME_MODE_LOADING: u64 = 0x140c1e210;
/// The state-7 poll ready gate (`FUN_14076e1b0`).
pub const WORLD_LOADING_POLL: u64 = 0x14076e1b0;
/// The load-request setter (`FUN_1407696e0..140769890`).
pub const LOAD_REQUEST_SETTER: u64 = 0x1407696e0;

#[cfg(test)]
mod tests {
    use super::*;
    use std::cell::RefCell;
    use std::rc::Rc;

    #[test]
    fn the_twelve_names_are_the_table_order_verbatim() {
        let names: Vec<&str> = (0..12u8)
            .map(|v| LoadState::from_value(v).expect("twelve states").name())
            .collect();
        assert_eq!(
            names,
            [
                "SHUTDOWN",
                "SHUTTING DOWN",
                "WAITING",
                "ABANDONING SCENES",
                "HOTFIXING",
                "REQUEST MAP DATA",
                "GLOBAL LOADING",
                "WORLD LOADING",
                "WORLD LOADED",
                "WORLD REPLICATING",
                "GAME MODE LOADING",
                "WORLD_RUNNING",
            ]
        );
        assert_eq!(LoadState::WorldRunning.value(), 11);
        assert_eq!(LoadState::Waiting.value(), 2);
        assert!(LoadState::from_value(12).is_none());
        assert!(LoadState::from_value(0xff).is_none());
    }

    #[test]
    fn the_numeric_edges_are_the_recorded_switch_arms() {
        assert_eq!(
            forward(LoadState::Waiting),
            Some(Advance::Set(LoadState::AbandoningScenes))
        );
        assert_eq!(
            forward(LoadState::AbandoningScenes),
            Some(Advance::NotifyThenSet(LoadState::Hotfixing))
        );
        assert_eq!(
            forward(LoadState::Hotfixing),
            Some(Advance::Set(LoadState::RequestMapData))
        );
        assert_eq!(
            forward(LoadState::WorldLoaded),
            Some(Advance::Set(LoadState::WorldReplicating))
        );
        assert_eq!(
            forward(LoadState::WorldReplicating),
            Some(Advance::Set(LoadState::GameModeLoading))
        );
    }

    #[test]
    fn the_callee_edges_carry_their_read_next_states() {
        // The switch calls the callee; the callee's own body reaches the next
        // state (flood chunks 0339/0340).
        assert_eq!(
            forward(LoadState::RequestMapData),
            Some(Advance::Calls {
                callee: 0x14076b900,
                known_next: Some(LoadState::GlobalLoading)
            })
        );
        assert_eq!(
            forward(LoadState::GlobalLoading),
            Some(Advance::Calls {
                callee: 0x14076be70,
                known_next: Some(LoadState::WorldLoading)
            })
        );
        assert_eq!(
            forward(LoadState::WorldLoading),
            Some(Advance::Calls {
                callee: 0x14076bc50,
                known_next: Some(LoadState::WorldLoaded)
            })
        );
        assert_eq!(
            forward(LoadState::GameModeLoading),
            Some(Advance::Calls {
                callee: 0x140c1e210,
                known_next: Some(LoadState::WorldRunning)
            })
        );
    }

    #[test]
    fn the_terminal_states_have_no_forward_arm() {
        assert_eq!(forward(LoadState::Shutdown), None);
        assert_eq!(forward(LoadState::ShuttingDown), None);
        assert_eq!(forward(LoadState::WorldRunning), None);
    }

    #[test]
    fn the_reverse_table_is_the_full_read_chain() {
        assert_eq!(
            reverse(LoadState::AbandoningScenes),
            Some(ReverseEdge {
                to: LoadState::Waiting,
                phase: None
            })
        );
        assert_eq!(reverse(LoadState::Waiting), None);
        assert_eq!(reverse(LoadState::Shutdown), None);
        let expected = [
            (LoadState::Hotfixing, LoadState::AbandoningScenes, 0x88),
            (LoadState::RequestMapData, LoadState::Hotfixing, 0x80),
            (LoadState::GlobalLoading, LoadState::RequestMapData, 0x78),
            (LoadState::WorldLoading, LoadState::GlobalLoading, 0x70),
            (LoadState::WorldLoaded, LoadState::WorldLoading, 0x68),
            (LoadState::WorldReplicating, LoadState::WorldLoaded, 0x60),
            (
                LoadState::GameModeLoading,
                LoadState::WorldReplicating,
                0x58,
            ),
            (LoadState::WorldRunning, LoadState::GameModeLoading, 0x50),
        ];
        for (from, to, slot) in expected {
            let edge = reverse(from).expect("reverse edge");
            assert_eq!(edge.to, to);
            let phase = edge.phase.expect("leave phase");
            assert!(phase.is_leave());
            assert_eq!(phase.vtable_slot(), slot);
        }
    }

    #[test]
    fn the_phase_vtable_slots_are_the_child_callbacks() {
        let slots = [
            (ScenePhase::EnterAbandoningScenes, 0x10),
            (ScenePhase::EnterHotfixing, 0x18),
            (ScenePhase::EnterRequestMapData, 0x20),
            (ScenePhase::EnterWorldLoading, 0x30),
            (ScenePhase::EnterWorldLoaded, 0x38),
            (ScenePhase::EnterWorldReplicating, 0x40),
            (ScenePhase::EnterGameModeLoading, 0x48),
            (ScenePhase::LeaveWorldRunning, 0x50),
            (ScenePhase::LeaveGameModeLoading, 0x58),
            (ScenePhase::LeaveWorldReplicating, 0x60),
            (ScenePhase::LeaveWorldLoaded, 0x68),
            (ScenePhase::LeaveWorldLoading, 0x70),
            (ScenePhase::LeaveGlobalLoading, 0x78),
            (ScenePhase::LeaveRequestMapData, 0x80),
            (ScenePhase::LeaveHotfixing, 0x88),
            (ScenePhase::ReadyGate, 0x188),
        ];
        for (phase, slot) in slots {
            assert_eq!(phase.vtable_slot(), slot);
            assert_eq!(phase.is_leave(), (0x50..=0x88).contains(&slot));
        }
    }

    struct Recorder {
        log: Rc<RefCell<Vec<String>>>,
        name: &'static str,
        ready: Rc<RefCell<bool>>,
    }

    impl SceneSystem for Recorder {
        fn ready(&self) -> bool {
            *self.ready.borrow()
        }
        fn enter_abandoning_scenes(&mut self) {
            self.log.borrow_mut().push(format!("{}:enter3", self.name));
        }
        fn enter_world_loading(&mut self) {
            self.log.borrow_mut().push(format!("{}:enter7", self.name));
        }
        fn enter_world_loaded(&mut self) {
            self.log.borrow_mut().push(format!("{}:enter8", self.name));
        }
        fn leave_world_loaded(&mut self) {
            self.log.borrow_mut().push(format!("{}:leave8", self.name));
        }
        fn leave_world_loading(&mut self) {
            self.log.borrow_mut().push(format!("{}:leave7", self.name));
        }
    }

    fn recorder(
        name: &'static str,
        log: &Rc<RefCell<Vec<String>>>,
        ready: &Rc<RefCell<bool>>,
    ) -> Box<dyn SceneSystem> {
        Box::new(Recorder {
            log: Rc::clone(log),
            name,
            ready: Rc::clone(ready),
        })
    }

    #[test]
    fn the_machine_walks_the_forward_chain_and_fans_out_children() {
        let log = Rc::new(RefCell::new(Vec::new()));
        let ready = Rc::new(RefCell::new(true));
        let mut machine = LoadMachine::new();
        machine.add_system(recorder("a", &log, &ready));
        machine.add_system(recorder("b", &log, &ready));
        assert_eq!(machine.advance(), Ok(None), "SHUTDOWN has no arm");
        machine.start(LoadRecord {
            header: Some(0x0790_0000_0000_00d4),
            base_map: Some(0x0800_0000_0000_00d4),
            scene_map: Some(0x0800_0000_0000_00d5),
        });
        assert_eq!(machine.state(), LoadState::Waiting);
        assert_eq!(machine.run_to_running(), Ok(LoadState::WorldRunning));
        assert_eq!(
            machine.history(),
            &[
                LoadState::Waiting,
                LoadState::AbandoningScenes,
                LoadState::Hotfixing,
                LoadState::RequestMapData,
                LoadState::GlobalLoading,
                LoadState::WorldLoading,
                LoadState::WorldLoaded,
                LoadState::WorldReplicating,
                LoadState::GameModeLoading,
                LoadState::WorldRunning,
            ]
        );
        assert_eq!(
            *log.borrow(),
            vec!["a:enter3", "b:enter3", "a:enter7", "b:enter7", "a:enter8", "b:enter8",]
        );
        assert_eq!(machine.advance(), Ok(None));
    }

    #[test]
    fn waiting_needs_a_record_and_world_loading_needs_ready() {
        let mut machine = LoadMachine::new();
        machine.state = LoadState::Waiting;
        assert_eq!(machine.advance(), Err(StepError::MissingRecord));
        let ready = Rc::new(RefCell::new(false));
        let log = Rc::new(RefCell::new(Vec::new()));
        machine.add_system(recorder("a", &log, &ready));
        machine.start(LoadRecord::default());
        // Walk to WORLD LOADING.
        for _ in 0..5 {
            assert!(machine.advance().unwrap().is_some());
        }
        assert_eq!(machine.state(), LoadState::WorldLoading);
        assert_eq!(machine.advance(), Err(StepError::NotReady));
        *ready.borrow_mut() = true;
        assert_eq!(machine.advance(), Ok(Some(LoadState::WorldLoaded)));
    }

    #[test]
    fn reverse_walks_children_in_reverse_order_and_clears_the_record_at_5_to_4() {
        let log = Rc::new(RefCell::new(Vec::new()));
        let ready = Rc::new(RefCell::new(true));
        let mut machine = LoadMachine::new();
        machine.add_system(recorder("a", &log, &ready));
        machine.add_system(recorder("b", &log, &ready));
        machine.start(LoadRecord::default());
        machine.run_to_running().unwrap();
        log.borrow_mut().clear();
        assert_eq!(
            machine.reverse_to(LoadState::WorldLoading),
            Ok(LoadState::WorldLoading)
        );
        assert_eq!(*log.borrow(), vec!["b:leave8", "a:leave8"]);
        // 7->6, 6->5, 5->4; the record is freed on the 5->4 step.
        assert_eq!(machine.reverse_one(), Some(LoadState::GlobalLoading));
        assert_eq!(
            *log.borrow(),
            vec!["b:leave8", "a:leave8", "b:leave7", "a:leave7"]
        );
        assert!(machine.record().is_some());
        assert_eq!(machine.reverse_one(), Some(LoadState::RequestMapData));
        assert_eq!(machine.reverse_one(), Some(LoadState::Hotfixing));
        assert!(machine.record().is_none());
        assert_eq!(
            machine.reverse_to(LoadState::Shutdown),
            Err(StepError::NoReversePath {
                from: LoadState::Waiting,
                to: LoadState::Shutdown
            })
        );
    }

    #[test]
    fn the_stall_watcher_constants_are_the_recorded_timers() {
        assert_eq!(HOTFIX_LONG_STALL_MS, 120_000);
        assert_eq!(HOTFIX_SHORT_STALL_MS, 30_000);
        assert_eq!(HOTFIX_TIMER_OFFSETS, [0x78, 0x70]);
        assert_eq!(HOTFIX_LABELS[0], "HotfixCompletedLongStall");
        assert_eq!(HOTFIX_LABELS[3], "HotfixStalled");
    }

    #[test]
    fn the_read_addresses_stay_put() {
        assert_eq!(STATE_OFFSET, 0x28);
        assert_eq!(STATE_NAME_TABLE, 0x14385a9fc);
        assert_eq!(
            STATE_NAME_PAGES_END - STATE_NAME_PAGES_START,
            0x148,
            "the twelve pages span"
        );
        assert_eq!(POLL, 0x140769950);
        assert_eq!(FORWARD_DRIVER, 0x1407691f0);
        assert_eq!(STATE_NAME_FUNCTION, 0x14076a210);
        assert_eq!(STALL_WATCHER, 0x14076a6b0);
        assert_eq!(REVERSE_STEPPER, 0x14076d0a0);
        assert_eq!(MAP_CHANGE_APPLY, 0x1407693b0);
        assert_eq!(REQUEST_MAP_DATA, 0x14076b900);
        assert_eq!(GLOBAL_LOADING, 0x14076be70);
        assert_eq!(WORLD_LOADING, 0x14076bc50);
        assert_eq!(GAME_MODE_LOADING, 0x140c1e210);
        assert_eq!(WORLD_LOADING_POLL, 0x14076e1b0);
    }
}
