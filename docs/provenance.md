# Evidence, proof and provenance

How a claim is established, which instrument proves it, and what is never
allowed. A gameplay claim is either **read** from the client's own code or it is
not made; a data claim is either **read** from the install or it is not made.
There is no third source and no "probably". A feature that cannot be read is
**open**: no implementation, no placeholder.

## Evidence classes

| class | meaning | shape in a doc |
|---|---|---|
| **read** | a decompiled instruction path, a data value, or a static table in `Overwatch.exe` | `MoverAdvance` at `0x140ca7f30` reads the offset at `+0xc0` |
| **install** | a value or layout read from the shipped files | `19452F15` = `5.5` for every readable hero |
| **verified** | a Rust reconstruction proven identical to the client's bytes | `fn/AnimTimeWrap` passes all five harness stages |
| **open** | not read | "the ramp writer is not located" |

No other class exists. A claim that fits none of them is an open question, not a
finding.

## Proof tiers

One rule — 1 to 1 or not at all — three instruments. A tier decides *which*
test proves a function and *how wide* the claim is; it never decides whether the
code was read or whether the result was tested.

| tier | question | covers | proved by | done is |
|---|---|---|---|---|
| **A – feel** | same bytes, same result? | movement, camera, collision, weapons, abilities | the emulator ladder: the client's own bytes under Unicorn, diffs and mutants against the Rust candidate | `verified` |
| **B – translation** | same bytes, same output? | formats, registries, tables, asset dispatch | the install's own data, **exhaustively**: all 1,045 readable banks, all 9,076 light chunks, not a sample | `proved` |
| **C – structure** | same event, same state? | frame loop, object model, anything behind a vtable | a recorded run compared to the first divergence | `linked` |

A tier-B proof must be exhaustive over what ships; one that samples is a smoke
test and the file must say so. A tier-B proof never credits a tier-A function: a
data test that walks through a camera formula does not prove the camera. Only tier
A proves operation-by-operation equality.

A function with no system tag takes the tier of the crate whose unit cites it
(`ow-sim`/`ow-engine` A, `ow-tank`/`ow-casc`/`ow-stu` B, `ow-client`/`ow-scene`/
`ow-render` C); failing that it stays `unclassified`, and **unclassified is never
counted as done**. The assignment is derived, not stored: `python dev/queue.py
--assign-tiers` prints the table, so this page and the tool cannot drift apart.

**A vtable dispatch is not tier C.** A fixture supplying an instance whose first
qword is a real `.rdata` table lets the emulator execute the dispatch into real
client code, and the unit is proved like any other. What tier C owns is the
instance's *provenance*: which class it is and what created it.

## The loop

One unit is proved on its own. Its verdict binds its own address, its own source
files and the probe that calls it — never a caller, a sibling, or another unit.
Editing a caller does not re-open the callee, and there is no sweep.

```sh
python dev/verify_harness/cli.py <unit>   # prove the unit you touched; records the verdict
python dev/queue.py                       # progress per tier, and what to do next
python dev/queue.py --stale               # which verdicts' bindings moved, and why (runs nothing)
```

There is no run-all: `cli.py all` refuses and exits 2 by operator decision
(2026-11-20) — re-proving everything costs the unit count instead of the change.
Freshness is a digest question: a verdict is bound to the oracle bytes, the
candidate artifact, the options, the surfaces, the harness version and the
declared equivalent mutants. A change to the verifier's *judgement* is
`HARNESS_VERSION` in `dev/verify_harness/ledger.py`; bumping it makes every
entry stale visibly.

`cargo xtask verify` is the pre-commit gate (fmt, the four doc checks, clippy,
the library tests; 5 s warm). It runs neither the ladder nor the install-reading
suites, which are `cargo test --release --workspace --tests`.

## Rules for writing findings

1. **No game content is committed.** The `.gitignore` is a whitelist. Art,
   models, sounds, maps, locale data, extracted tables and keyrings stay on the
   machine.
2. **No decompiled code is committed.** A finding is "the function at
   `<address>` does X, because Y". No disassembly, no pseudocode.
3. **One address frame.** Every address is a current-image address:
   `0x140000000 + RVA`, or a named function whose address is in
   [`function-names.csv`](function-names.csv). A capture address (`0x7ff6…`) is
   another build or another process and is not evidence.
4. **Read the real files rather than guessing.** A format claim is written down
   only when a byte-level check agrees with it.
5. **Every load-bearing claim has a check** that fails if the claim is wrong. A
   table with no check is a note, not a finding.
6. **Fix a wrong doc on sight.** A stale page costs the next session hours.

## What comes from where

- **Behaviour — the executable.** The complete current-build `Overwatch.exe`:
  every `.text` page, the install's plaintext `.pdata`. The Ghidra project is the
  working copy; the image is the evidence. [`ghidra-project.md`](ghidra-project.md).
- **Data — the installation.** Container, BLTE, encoding, manifests, STU,
  models, clips, materials and values, read in place and checked by tests that
  read the same bytes.
- **External sources — checking only.** Public projects and the wiki can confirm
  a number, never create one. OWLib/TankLib and TACTLib supply class and field
  *names* and a second opinion; where they disagree with the install, the
  install wins. Use them as a pointer, then measure; never import their code.
- **Everything else is open.** [`open-questions.md`](open-questions.md) is the
  queue; an entry closes when the answer has an address or a value, the finding
  is in the owning `formats/<system>.md`, and the implementing code has a test.
