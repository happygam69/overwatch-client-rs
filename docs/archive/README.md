# Archive

Rotated ledgers and retired pages. Everything here is **history**: the numbers
are frozen at the date in the file, and nothing here is updated — including
mentions of the `ow-client` crate and `AGENTS.md`, both removed on 2026-11-18.
The live state is [`../systems-coverage.md`](../systems-coverage.md), the live
queue is [`../open-questions.md`](../open-questions.md), and the findings are
in [`../formats/`](../formats/).

**Condensed on the doc pass of 2026-11-21 (pass 3).** The pages kept here were
rewritten down to their status blocks, tables and open items: the session
narratives, the dead ends and the repeated derivations are gone, and a cut
narrative that said something found nowhere else survives as one line. No claim,
address or measured value was added or changed. The pre-condensation text of any
file is in this repository's history: `git log -p -- docs/archive/<file>.md`.

Pages whose conclusions had moved entirely into the live docs were removed
outright on the doc pass of 2026-12-02 — the status and open-question snapshots
superseded by `systems-coverage.md` and `open-questions.md`, the movement plans
(movement is verified), the 2026-11-06 audits, and the OWLib comparison pinned
to a long-gone commit. Their text is in git history under the same paths.

## Still cited

| file | what it holds |
|---|---|
| [`open-questions-2026-11-21.md`](open-questions-2026-11-21.md) | the per-system question records, sections 0–19 — the long-form record behind `open-questions.md` |
| [`hero-plan-2026-11-21.md`](hero-plan-2026-11-21.md) | the hero plan; P1 shipped, the remaining reads are in `open-questions.md` |
| [`port-plan-2026-11-21.md`](port-plan-2026-11-21.md) | the 2026-11 scope measurement and the readable-copy procedure |
| [`renderer-d3d12-plan-2026-11.md`](renderer-d3d12-plan-2026-11.md) | the abandoned D3D12 beta proof plan (R0–R11) |
| [`ghidra-migration-2026-10-31.md`](ghidra-migration-2026-10-31.md) | the runbook that built `owmod_clean`: clean-import, structs, annotations, quality analysis |

## Not archived here

The two milestone logs (`modlog-2026-10.md`, `modlog-2026-11.md`) were removed
on 2026-11-22: every conclusion they held is recorded in the `formats/` pages,
and the full text survives in this repository's history
(`git log -p -- docs/archive/modlog-2026-11.md`). The pre-refactor research logs
of `docs/formats/character-controller.md`, `static-collision.md`, `camera.md`,
`materials.md`, `maps.md`, `renderer.md`, `casc.md` and `brush-mesh.md` were
condensed into their pages rather than rotated; they remain in this repository's
history: `git log -p -- docs/formats/<page>.md`.
