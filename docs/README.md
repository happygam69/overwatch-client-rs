# Project docs

A clean-room Rust reimplementation of the Overwatch client's gameplay: data from
the operator's install, behaviour from the complete current-build
`Overwatch.exe` Ghidra image. The rule is **1 to 1 or not implemented**; how a
claim is established and proved is [`provenance.md`](provenance.md).

## Start here

| if you want to… | read |
|---|---|
| know the goal, the scope and the stage order | [`roadmap.md`](roadmap.md) |
| see every system and its state | [`systems-coverage.md`](systems-coverage.md) — the state owner |
| know what is open, and the next anchor | [`open-questions.md`](open-questions.md), then `python dev/queue.py --next` |
| know what is **not** 1 to 1, per crate | [`not-1-to-1.md`](not-1-to-1.md) |
| know how evidence and proof tiers work | [`provenance.md`](provenance.md) |
| port a client function | [`port-playbook.md`](port-playbook.md) |
| know the crates and the data flow | [`architecture.md`](architecture.md) |
| look up a term | [`glossary.md`](glossary.md) |
| know which tool answers a question | [`tools.md`](tools.md) |
| work in the decompiler | [`ghidra-project.md`](ghidra-project.md), [`ghidra-migration.md`](ghidra-migration.md), [`ghidra-image-audit.md`](ghidra-image-audit.md) |
| read the findings for a system | [`formats/`](formats/) |
| read the verified small leaves (node records, trees, arenas) | [`formats/leaves.md`](formats/leaves.md) |
| find a function's current address | [`function-names.csv`](function-names.csv) |
| find a struct layout | [`struct-layouts.csv`](struct-layouts.csv) |
| know which legacy code is not 1 to 1 | [`deviations.md`](deviations.md) |
| read a rotated ledger or a retired page | [`archive/`](archive/) |

## Reading orders

- **Movement:** `formats/character-controller.md` → `formats/character-collision.md`
  → `formats/domino.md` → `formats/static-collision.md` → `open-questions.md`.
- **Combat:** `formats/weapons.md` → `formats/statescript-vars.md` →
  `open-questions.md` (the fire loop is open).
- **Camera:** `formats/camera.md` → `formats/animation.md` (first person) →
  `crates/ow-client/src/main.rs`.
- **Map/client:** `formats/maps.md` → `formats/chunk-kinds.md` →
  `formats/model.md` → `formats/materials.md` → `formats/texture.md` →
  `crates/ow-scene/src/lib.rs`.
- **View model:** `formats/animation.md` → `crates/ow-tank/src/blendtree.rs`.
- **Front end / hero select:** `formats/frontend-pipeline.md` →
  `formats/statescript-vars.md` → `crates/ow-tank/src/hero_select.rs` →
  `crates/ow-client/src/hero.rs`.
- **Data:** `formats/casc.md` → `formats/stu.md` → `formats/asset-types.md` →
  `formats/materials.md`.

## Conventions

- **Evidence classes** — *read* (a decompiled path or a data value with an
  address in `Overwatch.exe`), *install* (a value read from the shipped files),
  *verified* (a Rust implementation proven identical), *open* (not read). There
  are no others.
- **Addresses** are current-image addresses: `0x140000000 + RVA`, or a name from
  `function-names.csv`. There is one address frame, and `cargo xtask
  frame-check` enforces it.
- **A deviation** is legacy code that is not yet 1 to 1. It is listed in
  `deviations.md`, carries a `FIT-*` marker, and is removed when replaced. No
  new one may be added.
- **State has one owner** (`systems-coverage.md`). Other pages link to it
  instead of keeping a copy of the numbers.
- **Not tested** is written down where it is true.

## The gate

```sh
cargo xtask verify                         # fmt, the four doc checks, clippy, lib tests
cargo test --release --workspace --tests   # the install-reading suites, on their own
python dev/queue.py                        # progress per tier, and what to do next
python dev/queue.py --stale                # which recorded verdicts are out of date
```

A change is done when the gate passes and the docs that describe it are updated
in the same commit. A suite the gate did not run has not been run.

## The archive

[`archive/`](archive/) holds rotated ledgers and retired pages: the milestone
logs, the older status and open-question records, the movement and hero plans,
the dated audits, the 2026-11 port plan and the Renderer's abandoned D3D12 plan.
Read them as history — their numbers are frozen at the date in the header.
