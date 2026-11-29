//! The map/scene load state machine — the twelve-state lifecycle the
//! pass-37 read decoded in full.
//!
//! `FUN_14076a210` (1,171 B) is the state-name table: twelve XOR-8 pages
//! at `0x14385a9fc`–`0x14385ab44`, answered as `local_68[param_1]` — the
//! first machine in the read whose complete state vocabulary is decoded:
//!
//! ```text
//! 0 SHUTDOWN            1 SHUTTING DOWN      2 WAITING
//! 3 ABANDONING SCENES   4 HOTFIXING          5 REQUEST MAP DATA
//! 6 GLOBAL LOADING      7 WORLD LOADING      8 WORLD LOADED
//! 9 WORLD REPLICATING   10 GAME MODE LOADING 11 WORLD_RUNNING
//! ```
//!
//! `FUN_1407691f0` is the forward driver, a switch on the state byte at
//! `+0x28`: `2→3`, `3→ notify + 4`, `4→5`, `8→9`, `9→10`, and `10→
//! FUN_140c1e210 + 0xb`; states `5`, `6` and `7` hand their advance to
//! named callees (`FUN_14076b900`, `FUN_14076be70`, `FUN_14076bc50`)
//! whose internal transitions are not read. [`forward`] carries that
//! dispatch exactly: the numeric edges are modelled, the callee edges name
//! their callee and refuse the next state.
//!
//! `FUN_140769950` (517 B) is the per-state poll that runs every frame,
//! and `FUN_14076a6b0` (2,555 B) is the **hotfix-stall watcher** with the
//! recorded timers: `120,000 ms` on `+0x78` and `30,000 ms` on `+0x70`,
//! and the decoded labels `HotfixCompletedLongStall`,
//! `HotfixActiveSessionMismatch`, `HotfixPendingSessionMissing`,
//! `HotfixStalled`. The reverse stepper `FUN_14076d0a0` (the full reverse
//! table) and the map-change apply `FUN_1407693b0` are read by name only,
//! so they are constants here, not modelled walks.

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
    /// The switch calls a function whose own transition is not read; the
    /// address is the callee. States `5`/`6`/`7` and `10` (whose callee
    /// sets `0xb`).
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
            known_next: None,
        },
        LoadState::GlobalLoading => Advance::Calls {
            callee: 0x14076be70,
            known_next: None,
        },
        LoadState::WorldLoading => Advance::Calls {
            callee: 0x14076bc50,
            known_next: None,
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
/// The reverse stepper (`FUN_14076d0a0`) — read by name only.
pub const REVERSE_STEPPER: u64 = 0x14076d0a0;
/// The map-change apply (`FUN_1407693b0`) — read by name only.
pub const MAP_CHANGE_APPLY: u64 = 0x1407693b0;

#[cfg(test)]
mod tests {
    use super::*;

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
        // Values are the table indices.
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
    fn the_callee_edges_name_their_callees_and_refuse_their_interiors() {
        // States 5/6/7 hand the advance to named functions whose interiors
        // are not read, so the next state is None — refused, not inferred
        // from the pipeline order.
        assert_eq!(
            forward(LoadState::RequestMapData),
            Some(Advance::Calls {
                callee: 0x14076b900,
                known_next: None
            })
        );
        assert_eq!(
            forward(LoadState::GlobalLoading),
            Some(Advance::Calls {
                callee: 0x14076be70,
                known_next: None
            })
        );
        assert_eq!(
            forward(LoadState::WorldLoading),
            Some(Advance::Calls {
                callee: 0x14076bc50,
                known_next: None
            })
        );
        // The record spells state 10's arm as `FUN_140c1e210 + 0xb`: the
        // callee sets 0xb, so this one edge is known.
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
        // The switch starts at 2; shutdown states and the running state do
        // not advance forward.
        assert_eq!(forward(LoadState::Shutdown), None);
        assert_eq!(forward(LoadState::ShuttingDown), None);
        assert_eq!(forward(LoadState::WorldRunning), None);
    }

    #[test]
    fn the_known_edges_chain_into_two_pipeline_runs_around_the_callees() {
        // WAITING..REQUEST MAP DATA is one contiguous numeric run.
        let mut state = LoadState::Waiting;
        let mut run = vec![state];
        while let Some(Advance::Set(next) | Advance::NotifyThenSet(next)) = forward(state) {
            state = next;
            run.push(state);
        }
        assert_eq!(
            run,
            [
                LoadState::Waiting,
                LoadState::AbandoningScenes,
                LoadState::Hotfixing,
                LoadState::RequestMapData,
            ]
        );
        // WORLD LOADED..WORLD_RUNNING is the second: two numeric edges,
        // then the recorded 0xb callee.
        let mut state = LoadState::WorldLoaded;
        let mut run = vec![state];
        loop {
            match forward(state) {
                Some(Advance::Set(next) | Advance::NotifyThenSet(next)) => {
                    state = next;
                    run.push(state);
                }
                Some(Advance::Calls { known_next, .. }) => {
                    if let Some(next) = known_next {
                        state = next;
                        run.push(state);
                        continue;
                    }
                    break;
                }
                None => break,
            }
        }
        assert_eq!(
            run,
            [
                LoadState::WorldLoaded,
                LoadState::WorldReplicating,
                LoadState::GameModeLoading,
                LoadState::WorldRunning,
            ]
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
    }
}
