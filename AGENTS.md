# AGENTS.md

## Project

A clean-room Rust reimplementation of the Overwatch client's **gameplay** —
movement, combat, the view model, the camera — with a Bevy shell and a `wgpu`
inspector. The operator's install supplies the data; the client's own code
supplies the behaviour. Nothing from the game ships here: no assets, no
extracted files, no decompiled code.

## The hard rule

**1 to 1 or not at all.**

A function is implemented only when all three hold:

1. the client's own code or value has been **read** from the complete
   `Overwatch.exe` Ghidra image;
2. the implementation follows it **operation for operation**; and
3. a test proves the result is **identical**.

There is no substitute for a read expression — no placeholder, no "close
enough", no measured replacement. If the client's expression is not read, the
function is **open** (`docs/open-questions.md`) and has no implementation at
all.

**100% is the target and the only acceptable state per function.** A function is
either done at its tier or open. "Mostly done", "works in practice", "covered by
neighbouring code" and "matches roughly" are not states. A tolerance is never
acceptance. Progress is counted per function by `python dev/queue.py`; that
number is the truth, not the prose in the docs.

**The proof is chosen by tier, never skipped** (`docs/tiers.md`):

| tier | covers | proved by | done is |
|---|---|---|---|
| **A – feel** | movement, camera, collision, weapons, abilities | the emulator ladder | `verified` |
| **B – translation** | formats, registries, tables, asset dispatch | the install's own data, exhaustively | `proved` |
| **C – structure** | frame loop, object model, anything behind a vtable | a recorded run vs first divergence | `linked` |

A tier decides *which instrument* proves the function and *how wide* the claim
is. It never decides whether the code was read or whether the result was
tested.

## Sources

- **Behaviour: `Overwatch.exe` only** — the complete current-build image in the
  Ghidra project, base `0x140000000`. Record addresses and conclusions, never
  disassembly or decompiled text. `docs/ghidra-project.md`.
- **Data: the operator's installation**, read in place, never written. `ow-casc`
  / `ow-tank` answer format, registry and value questions. `docs/formats/`.
- **No external game code.** A public source may confirm a number, never create
  one. `docs/provenance.md`.

## Hard rules

1. **Never commit game assets, decompiled code or extracted files.** Extract only
   into a gitignored folder.
2. **`.gitignore` is a whitelist** — it ignores everything and includes sources
   only. Never turn it into a normal ignore list.
3. **Commit only when the operator asks**, and stage nothing beyond the task.
4. **Touch nothing outside this project folder** unless explicitly named. The
   install and the Ghidra project are read-only.
5. **No credentials** anywhere in the repo or in any readable file.
6. **A stage that cannot be read is declared open, not faked** — and nothing is
   built on an invention. If a feature needs a declared stand-in, the feature is
   open too. `docs/deviations.md` lists the legacy stand-ins; **no new `FIT-*`
   marker may be added**.
7. **Addresses are current-image addresses** — `0x140000000 + RVA`, or a name
   from `docs/function-names.csv`. Never an address from another build.
8. **A zero read is not a value.** The `.data` tail from RVA `0x03B79600` to
   `0x0450A3BC` is BSS: zero in the file, filled at startup. Read the writer, or
   the registrar call site. `docs/ghidra-project.md` §Zeros;
   `python dev/pe_layout.py --addr <addr>` classifies any address.
9. **No seed lists for content.** A map, chunk set or texture is resolved by the
   client's own path, never by a proximity seed or a hand-picked GUID list.
10. **Fix a wrong doc on sight.** A stale page costs the next session hours.

## The gate

```sh
cargo xtask verify              # one gate: fmt, doc checks, clippy, every test  ← every change
python dev/verify_harness/cli.py <unit>        # the unit you touched  ← every unit
python dev/queue.py              # progress per tier, and --next
python dev/queue.py --stale      # is any recorded verdict out of date, and why
```

**There is no "verify everything" command for the harness, by operator decision
(2026-11-20).**
`cli.py all` refuses and exits 2. A verdict is bound to the oracle bytes, the
candidate artifact, the options, the surfaces, the harness version and the
equivalent-mutant declarations; a unit is re-proven only when one of those
moved, which `dev/queue.py --stale` answers per unit in seconds. Editing a
harness file does not sweep units either: if a change can alter a verdict, that
is what `HARNESS_VERSION` in `dev/verify_harness/ledger.py` is for - bump it,
and every entry goes stale visibly as one number to work down.

**A unit is proved in isolation, and that is the whole rule.** Its verdict binds
its own address, its own source files and the probe that calls it - never a
caller, a sibling, or another unit. So editing a caller does *not* re-open the
callee, and there is no sweep to run: `python dev/queue.py --stale` names the few
verdicts whose own bindings moved, and each is re-proved with
`python dev/verify_harness/cli.py <unit>`. `dev/verify_changed.py` was retired by
the operator on 2026-11-20 for that reason - it selected by *uncommitted files*
rather than by what a verdict binds, so it re-proved clean units.

One coupling is real and stays visible: `crates/ow-sim/src/bin/verify_probe.rs`
holds every tier-A entry and each cargo unit's digest covers the whole file, so
editing it lists every cargo unit as stale. That is a bookkeeping staleness, not
a behavioural one - re-prove the units whose arms you touched, and when a shared
probe helper moves, re-prove the entries that call it. The structural fix is one
probe file per entry.

**`cargo xtask verify` is one command and takes no flags.** It is
fmt, the four doc checks, clippy (`-D warnings`) and the **library** tests - **5 s warm**, 41 s from cold (measured 2026-11-18, 12 cores).

**It does not run the integration suites** (`crates/*/tests/*.rs`). They read
the install, they are the expensive half (~2 m 23 s serially), and they are a
separate act:

```sh
cargo test --release --workspace --tests    # the integration suites
```

Clippy still compiles every one of them, so a test target that no longer builds
does fail the gate - but a suite the gate did not run has **not** been run, and
the report says so. Never imply a green install pass, and there is no `--fast`,
`-p` or `--skip`: one command, one meaning.

## How to work

- **Read before writing.** No read, no implementation.
- **A fixture is optional.** A tier-A unit with no `argFactory` runs on the
  harness's generator (edge pools plus seeded draws over the declared `args`).
  Write one only for float math that the NaN pools make incomparable, for a
  linked/self-referential input, for a state snapshot, or for one structural
  case the mutation gate needs - `docs/port-playbook.md` §1 lists them.
- **One revertable step at a time.** Ask before a large refactor.
- **Keep notes as you go.** Address and conclusion go into
  `docs/formats/<system>.md` immediately.
- **Name what you understand** in `docs/function-names.csv`; the Ghidra project
  takes names in batches (`python dev/gh_apply_names.py --pending`, ≥ 20 rows).
- **Log, don't look.** Instrument counts, positions and timings, then verify from
  the numbers. A windowed eye-check is the operator's job.
- **Say how to test it.** Every change ends with the exact command and what
  should be seen.
- **Plain language.** The operator is not the programmer; explain a term once.

## Honesty

- If something is not tested, write **"not tested"**.
- If you are unsure, say so. A confident wrong answer costs hours.
- After two real attempts, stop and write `STATUS-handoff.md` instead of trying
  variations.

## Keep updated

| file | what it holds |
|---|---|
| `MODLOG.md` | milestones, newest first; rotate to `docs/history/modlog-YYYY-MM.md` |
| `STATUS-handoff.md` | the loop a session runs; no state table |
| `README.md` | what works and what does not |
| `docs/systems-coverage.md` | every system: tier, state, next anchor |
| `docs/formats/<system>.md` | findings, addresses, evidence class |
| `docs/open-questions.md` | the work queue |
| `docs/tiers.md` | the three proofs and their done-states |
| `docs/tools.md` | **the** tool list, regenerated by `python dev/make_index.py` |
