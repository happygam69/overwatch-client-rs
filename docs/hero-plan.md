# Hero loading and selection: what is read, what is open, and the plan

Status 2026-11-15. This page is the work queue for the character/hero half of
the front end. It records conclusions and addresses only, never disassembly.

Sources: `Overwatch.exe` in the working Ghidra project (`dev/ghidra_run/owmod_clean`,
base `0x140000000`), the install's own data, and the probe runs named below.

## 1. What is read and proven today

| part | where it is read | proof |
|---|---|---|
| the mode's roster: `STUGameMode.m_teams[]` -> `STUGameModeTeam.m_availableHeroes` (`0x59C86C8D`), empty marker `STU_D1DC7C55` = every hero, whitelist `STU_C45DE560` / `STU_3C14F504` -> `m_heroes` (`0x056D3E39`) | `crates/ow-tank/src/hero_select.rs:180` | `crates/ow-tank/tests/hero_select_real.rs` (4 modes, then all 137) |
| the hero asset's own name `m_0EDCE350` (display string type `0x07C`), playable marker `m_64DC571F`, gameplay entity `m_gameplayEntity` (`0x950BBA06`) | `hero_select.rs:324` | `hero_select_real.rs` (names, marker, Training Bot as a named NPC) |
| the movement row the walk applies (`0x19452F15` / `0xCFD3E635` / `0x61D6B4E9` / `0x0DDD18C3` / `0xB74245E8`), capsule, step limits, take-off lane | `crates/ow-tank/src/entity.rs`, `crates/ow-client/src/hero.rs:48` | `hero_select_real.rs` (5 tests) |
| the hero the **mode itself applies**: `STUGameModeTeam.m_controllerScript` (`0xA2781AA4`) -> `STUStatescriptStateHero` (`0x91428992`) whose `hero` input (`0x37AB13D3`) is either `STUConfigVarDynamic` (`0x4B093107`) `m_identifier` (`0x4D2DB658`) `= 940`, or (once, "Assault" `0x023000000000016b`) a literal hero `0x02E0000000000009` | `crates/ow-tank/src/graph.rs` (`hero_states_of`), `hero_select::mode_team_scripts` | `crates/ow-tank/tests/hero_pick_real.rs` (137 modes -> 35 graphs -> 13 nodes -> 12 dynamic + 1 literal) |
| the viewer stage: `ow-client --list-heroes`, a launch prompt, `--hero <name\|index>` applies the hero's first-person model, forward speed and fall clamp | `crates/ow-client/src/hero.rs:151`, `main.rs:2207` | `hero.rs` unit tests + `hero_select_real.rs` |

The viewer stage is a **declared viewer default** (`hero.rs:20`), not a claim
about the client: the roster and every applied value are read, the choice is the
operator's.

## 2. What the client does that is not implemented

Four reads close the gap between "the roster is data" and "a picked hero is a
spawned player". None of them is closed yet.

1. **What binds runtime variable 940.** The mode's controller graph reads one
   runtime variable; the store that writes it *is* the pick. Open since
   2026-11-09 (`formats/frontend-pipeline.md` section 4b).
2. **The hero state's consumer.** `STUStatescriptStateHero` is a runtime
   component type; who asks for it and what it does with the hero value is
   open (section 4b, "Still open").
3. **The write side of the player component array** — who sets a player's
   position and hero (`GetPlayerComponentByIndex 0x14214dcc0`, 640 call sites).
   Open (`open-questions.md` section 18 item 3).
4. **The page's route into the engine.** `onDataPost` (`+0x218`) and
   `onRegisteredFunctionCalled` (`+0x238`) are the only doors, and the producer
   that fills those two slots is not found (`open-questions.md` section 18
   item 1, "the cheapest next read").

## 3. Anchors measured 2026-11-15 (new this session)

Nothing below changes a conclusion above; these are the seams the four reads
start from.

**The hero state's registration** — `0x140402690` calls
`RegisterComponentTypeDescriptor` with: descriptor out `0x14404EF60`, decoded
class-name blob `0x143962DF4`, class `0x91428992`, size `0xF0`, handle
`0x2CFABF7924BC00A5`, ctor `0x1417AFC20`, interface-fill `0x1417ADE10`, field
adapter `0x1417B0250`, two more callbacks `0x14176B3C0` and `0x14174A2E0`,
destructor `0x1417AEFA0`, interface table out `0x14404EEC0`.

- Its vtable (written by the ctor) is `0x143247B80`.
- **The field adapter's own body is read** (2026-11-15, 96 bytes, three `.pdata`
  pieces): `0x1417B0250` matches exactly **one** field hash, `0x176ED263` (the
  controller), resolves it through `0x1421CD960` at type `0x12` and returns the
  object only when the resolved thing answers its query; every other hash falls
  through to the shared requester `0x1416B84C0`. So the runtime component has
  **one** field, and the `0xA228776 -> an int` that `frontend-pipeline.md` used
  to list beside it is not implemented by the client and does not occur in the
  image (corrected there).
- `0x14404EEC0` is in the BSS tail, so **the file read is zeros**; the table is
  filled at startup by the registrar, exactly as `ghidra-project.md` section
  Zeros says. The source is the interface-fill blob **`0x1417ADE10`**.
- That blob is a dispatch chain on the interface id (`edx`); it names **23**
  interfaces: `0x176ED263` (the `controller` input, `0x176ED263`), `0x5D7E4ECE`,
  `0x0566DC50`, `0x0ADDDE2C`, `0x47F3143A`, `0x48481646`, `0x52C54CB2`,
  `0x861FA5EE`, `0x89A4A792`, `0xB43F493E`, `0xBB844B42`, `0x5250D0BB`,
  `0x5E635B95`, `0x7138286B`, `0x1F8CF699`, `0x30D78567`, `0x3CE40E49`,
  `0x8FF65D25`, `0x15AD3195`, `0x3DD16C18`, `0x4E87690F`, `0xD389BB11`,
  `0xEB4F2408`. Three shapes occur: an identity check against an interface
  object (`cmp [rcx], 1` / object-address compare), a forward to a table
  (`0x143D30D00`, `0x143D01B50`), and an asset-id compare on `[rcx+8]`.
- The vtable's own slots are mostly *table getters*: `0x1417AD3A0` returns
  `0x14404EEC0`, `0x1417AD3B0` returns `0x14404F440`, `0x1417ADBA0` compares
  `[rdx+0x88]` against a global, `0x1417AE710` scans a list. The remaining
  slots (`0x1421C3230`, `0x1421C2FA0`, `0x1421C30A0`) are the same generic
  "visit fields / name / serialize" helpers the dynamic-variable class uses,
  so **the hero state's own behaviour is not in its vtable** — it is one of the
  23 interface implementations or one of the two extra callbacks.

**The dynamic-variable class's registration** — `0x140184AA0`:
descriptor out `0x143D046B0`, class `0x4B093107`, size `0x18`, ctor
`0x1411358F0` (vtable `0x143177FA8`), field adapter `0x140FD9670`,
interface-fill `0x14064FEC0`, callbacks `0x140AA6750` / `0x14064FEB0`
(a jump thunk to `0x140548EC0`) / `0x141134770`, interface table out
`0x143D04610` (again BSS). Its field adapter maps the two STU fields it owns —
`0x176ED263` (an object ref, resolved through `0x1421CD960`) and one int field
(`-0x5DD7888A`).

**The interface-id census that has to come next.** Interface ids are 32-bit
class checksums, so each one can be found as an immediate: a byte search for the
little-endian id locates every code site that *asks for* that interface. The
same technique on the number `940` (`0x3AC`) yields **154** candidate immediate
sites in the image (address list: `dev/data/rea/imm940.json`, produced
2026-11-15 with the bridge's `search_byte_patterns`). That list is the input to
read 1, not its answer: the writer is the one site that stores into the mode's
runtime-variable pool, and the pool is built by `StatescriptVarPoolConstruct`
`0x1421530B0` (pool `0x68`, holder `0x240`, 16 x `0x20` slot table, instance
`>= 0x15B0`).

**The browser callback config** — `ValidateBrowserCallbackTable 0x142EC6CB0`
(`FUN_142ec6cb0`) reads a config struct by offset: `+0x98` required
`onConnected`, `+0xB8`/`+0xD8` the deprecated pair, `+0x118`
`onWindowSizeRequested`, `+0x158` `onBufferTextureUpdated`, `+0x178`
`onSharedTextureUpdated`, `+0x198` `onCursorChangeRequest`, each logged through
`BNL_Browser`. It has exactly one caller, `0x142ECAB00`, and the factory entry
`0x142EC84F0` reported **no direct caller** in this project — so the front end
reaches it indirectly, which is consistent with "the producer is not found":
the next probe is the *store* of the two slot values, not another caller walk.

## 4. The REA second opinion: measured, blocked

REA's own Ghidra provider (12.1.4, `GHIDRA_INSTALL_DIR` + `JAVA_HOME` set at
user level) is the independent whole-body analysis the working project's cut
bodies need. Measured 2026-11-15 on `dev/data/offline_recover/Overwatch_clean.exe`
(65,682,640 bytes, sha256 `e02f89fd…e5037`):

| attempt | result |
|---|---|
| `mcp__rea__procedure_pseudo_code` (via the running MCP server) | `provider_timeout` after 330 s, `operation: procedure_pseudo_code` |
| `rea analyze --snapshot dev/data/rea/ow_clean.snapshot --provider ghidra` | `failure_kind: timeout`, `Ghidra startup deadline elapsed` |
| same, with `REA_GHIDRA_STARTUP_TIMEOUT_MS=3600000` | running; no snapshot yet |

The deadline is REA's own knob, default `330000` ms (`DEFAULT_GHIDRA_STARTUP_TIMEOUT_MS`).
A running MCP server keeps the environment it was started with, so the MCP path
cannot be raised without restarting the server; the CLI path can, and that is
the only route to the snapshot. Until a snapshot exists, REA re-analyses the
whole 65 MB image per session — it is a dedicated job, not a per-question tool
(`tools.md`, "REA's own Ghidra provider").

**Consequence for this plan:** every read below is stated with the working
project's address, and any body that the working project cuts is flagged
"whole-body confirmation pending" rather than re-derived from REA. No
conclusion in section 3 depends on REA.

### 4b. Update 2026-11-15 (later): working, and what it can and cannot confirm

REA is usable now. `dev/rea_session.py` keeps one MCP server alive
([`tools.md`](tools.md)), so the 48-minute analysis is paid **once**:

| measurement | result |
|---|---|
| `open_binary` | returns `ok` in **145 ms** and analyses **nothing** (lazy) |
| the first real query | pays the whole import + auto-analysis, 48 min (measured 2,890,356 ms for the same image via the CLI) |
| a query after that | **0.64 s** (`analyze_function` on `0x1421551E0`, Evidence `ev_2b3e24…`, 106 KB, sha256 `e02f89fd…` matched) |

What it confirms, and what it cannot:

- **`.pdata` functions are confirmed whole.** `0x142157910` and `0x1417B0250`
  both decompile, and REA's independent body for `0x1417B0250` shows exactly one
  field branch, `param_2 == 0x176ED263` - which is the correction made in
  section 3 above, from a second decompiler.
- **A blob with no `.pdata` entry is not confirmable by either instrument.**
  `0x1417ADE10` (the interface-fill blob) answers
  `No procedure exists at the requested address: 0x1417ade10`. So "whole-body
  confirmation" is bounded by the client's own unwind table, and the one address
  this section wanted confirmed is outside it. That blob stays a *limb of the
  registration read*, not a function with a body claim.

This does not change any conclusion in section 3; it removes the expectation
that REA can supply the missing piece.

## 5. The plan

Each phase is one revertable step, and each states its proof. Nothing here
invents a selector: a phase that cannot be read stays open.

### P1 — selection driven by the mode's own data (implementable now, tier B)

The install's selection *rules* are mode data and are already read; only
`ow-client` ignores them, because it hard-codes the practice range
(`hero.rs:167`).

1. `hero_select::mode_applied_hero(mode)` — read the mode's `hero` node and
   return either the literal hero the mode writes (measured: exactly one mode,
   "Assault" `0x023000000000016b` -> `0x02E0000000000009`) or
   `AppliedHero::Runtime(940)` when it reads the runtime variable. No third
   state, no default.
2. `--mode <name|guid>` and `--list-modes` in `ow-client`: the roster, the rule
   lines and the applied hero are read for **any** type-`0x0C5` mode, not only
   the practice range. `--list-heroes` then means "this mode's roster".
3. When the mode writes a literal hero, the pick defaults to it and a
   `--hero` that names a hero outside the mode's roster stays an error.
4. `hero_select_real` gains: every one of the 137 modes reports its applied
   hero as either a literal in its own roster or `Runtime(940)`, and exactly one
   mode is a literal.

Proof: `cargo test --release -p ow-tank --test hero_select_real -- --nocapture`
and the same for `hero_pick_real`. Both bind install data, not the image.

Not in P1 (declared, not measured — do not fake): `STUGameRulesetTeam +56`
(`0x87C00EC0`; no ruleset-team instance exists in any offline asset), the
`STU_3C14F504` whitelist (no mode uses it), and the class default of
`HeroPool::Absent`.

### P2 — the pick (read 940's writer) — the four reads, in this order

1. **The pool's get/set pair.** ~~From `StatescriptVarPoolConstruct
   0x1421530B0` and the dynamic-variable class's interface-fill `0x14064FEC0`,
   find the call that reads `pool[identifier]`.~~ **Done 2026-11-15** — the
   whole family is read in [`formats/statescript-vars.md`](formats/statescript-vars.md):
   the pool is a 16-bucket table (`identifier & 0xF`) with one `0x10`-byte
   entry per identifier, `StatescriptSlotResolve 0x142157910` inserts,
   `0x1421551E0` and nine numbered getters read, and `0x142153770` writes a
   *prioritised binding* rather than a plain value.
2. **The writer of 940.** **Answered as a negative, 2026-11-15:** the number
   940 is never an immediate in the code. It reaches the pool as
   `STUConfigVarDynamic+0x10` through the key builder `0x142153AB0`, so an
   immediate scan cannot find its writer at all — `dev/data/rea/imm940.json`
   (154 sites) is a dead end by construction. The remaining question is which
   *executor* hands the hero node that config var; the six candidate writers
   are named in [`formats/statescript-vars.md`](formats/statescript-vars.md) §6.
   `spawn` / `heroselect` / `modeselect` / `practice` / `training` / `workshop`
   are still 0 hits in the image, so the name is not available either.
3. **The state's consumer.** Byte-search the 23 interface ids from section 3 to
   find the code that requests them; the requester is the consumer. Confirm the
   body whole ("whole-body confirmation pending") before writing it up.
4. **The spawn write side.** `GetPlayerComponentByIndex 0x14214DCC0` gives
   `entity +0x1A0` -> `+0x290` -> `{ +0x60 array, +0x68 flag }`; the store
   census of that array (position and hero) is the spawn.

P2's output is documentation plus the first `ow-tank` reader for whatever it
proves; it is not an implementation of a selector unless a selector is read.

### P3 — apply a hero to a player object

Only after P2: the client has no player component array at all, so this phase
creates one, and every field it fills must come from a P2 read.

## 6. Verification status

- **P1 is done (2026-11-15).** `ow_tank::hero_select` now exposes
  `modes(data)` (every type-`0x0C5` mode with its own display name),
  `resolve_mode` (name / asset index / `0x` GUID, ambiguity is an error) and
  `mode_applied_hero(data, mode, reg)` (one `Unset` / `Runtime(id)` /
  `Literal(hero)` per mode, teams must agree). `ow-client` gained `--list-modes`
  and `--mode <name|index|0xguid>`; the picker's roster and rules come from that
  mode; a mode that names its hero defaults to it without a prompt; a literal
  the roster does not contain is *reported*, never applied.
  Proof: `crates/ow-tank/tests/hero_pick_real.rs::every_mode_reports_one_hero_rule`
  (137 modes: 87 `Runtime(940)`, 1 `Literal(Winston)`, 49 `Unset`; 135 name
  themselves, and the two that do not — `0x0230000000000074`,
  `0x0230000000000156` — are pinned by GUID) plus
  `the_applied_literal_hero_is_on_that_mode_s_roster`, and the `resolve_mode`
  unit tests.
- Everything in section 1 is proven by the tests named there (install data).
- Section 3 is read from the working project; the two registration stubs, the
  interface blob and the vtable getters are **read**, the bodies behind the 23
  interfaces are **not read**, and the REA whole-body confirmation is
  **pending** (section 4).
- P2's first read is done; P2 is not. P3 has not started.
