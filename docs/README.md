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
| track a flood entity and its port status | [`entity-status-protocol.md`](entity-status-protocol.md) |
| run a cheap verification pass, and keep it from being redone | [`verification.md`](verification.md) |
| port a client function | [`port-playbook.md`](port-playbook.md) |
| know the crates and the data flow | [`architecture.md`](architecture.md) |
| look up a term | [`glossary.md`](glossary.md) |
| know which tool answers a question, and the gate | [`tools.md`](tools.md) |
| work in the decompiler | [`ghidra-project.md`](ghidra-project.md), [`ghidra-image-audit.md`](ghidra-image-audit.md) |
| read the findings for a system | [`formats/`](formats/) |
| read the verified small leaves (node records, trees, arenas) | [`formats/leaves.md`](formats/leaves.md) |
| find a function's current address | [`function-names.csv`](function-names.csv) |
| find a struct layout | [`struct-layouts.csv`](struct-layouts.csv) |
| know which legacy code is not 1 to 1 | [`deviations.md`](deviations.md) |
| read a rotated ledger or a retired page | [`archive/`](archive/) |

Reading order through a system is the cross-links inside the owning
`formats/<system>.md` page. Conventions (evidence classes, address frame,
deviations) are defined once, in [`provenance.md`](provenance.md),
[`architecture.md`](architecture.md) and [`deviations.md`](deviations.md).

## The gate

A change is done when `cargo xtask verify` passes and the docs that describe it
are updated in the same commit. The gate and its commands are
[`tools.md`](tools.md).

## The archive

[`archive/`](archive/) holds the rotated ledgers and retired pages that live
docs still cite: the long-form open-question record, the hero and port plans,
and the Renderer's abandoned D3D12 plan. Read them as history — their numbers
are frozen at the date in the header; their pre-condensation text is in git
history.
