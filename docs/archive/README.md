# Archive

Rotated ledgers and retired pages. Everything here is **history**: the numbers
are frozen at the date in the file, and nothing here is updated — including
mentions of the `ow-client` crate and `AGENTS.md`, both removed on 2026-11-18.
The live state is [`../systems-coverage.md`](../systems-coverage.md), the live
queue is [`../open-questions.md`](../open-questions.md), and the findings are
in [`../formats/`](../formats/).

**Condensed on the doc pass of 2026-11-21 (pass 3).** Every page here except the
two milestone logs was rewritten down to its status blocks, tables and open items:
the session narratives, the dead ends and the repeated derivations are gone, and a
cut narrative that said something found nowhere else survives as one line. No
claim, address or measured value was added or changed. The pre-condensation text of
any file is in this repository's history:
`git log -p -- docs/archive/<file>.md`.

## Milestone logs

| file | covers |
|---|---|
| [`modlog-2026-10.md`](modlog-2026-10.md) | 2026-10-26 .. 2026-10-31: renderer D1–D5, CASC/CDN/BLTE, textures, bundles, the engine base constructor |
| [`modlog-2026-11.md`](modlog-2026-11.md) | 2026-11-01 .. 2026-11-19: collision, the fan, brush ingest, engine subsystems, Ghidra repair, CASC leaves, the jump law |

## Rotated status and queue records

| file | was |
|---|---|
| [`status-in-depth-2026-11-12.md`](status-in-depth-2026-11-12.md) | the long-form status that used to open the README; now its address roster and measured counts |
| [`status-handoff-2026-11-17.md`](status-handoff-2026-11-17.md) | the per-unit evidence ledger (cases, coverage, mutants) and the old collision state |
| [`status-handoff-2026-11-20.md`](status-handoff-2026-11-20.md) | the measurement tables (walk, suites, harness, xtask), the five walls, the "measured, not fixed" notes and the 33-entry candidate list |
| [`open-questions-2026-11-19.md`](open-questions-2026-11-19.md) | the character-collision closed answers, the capsule section and the image-repair backlog |
| [`open-questions-2026-11-21.md`](open-questions-2026-11-21.md) | the per-system question records, sections 0–19, as status blocks plus open items with addresses |

## Retired plans and audits

| file | why retired |
|---|---|
| [`movement-plan-2026-11-08.md`](movement-plan-2026-11-08.md) | the frozen "what landed" snapshot of the movement plan |
| [`movement-plan-2026-11-21.md`](movement-plan-2026-11-21.md) | the movement plan itself; movement is now verified and its state lives in `systems-coverage.md` |
| [`hero-plan-2026-11-21.md`](hero-plan-2026-11-21.md) | the hero plan; P1 shipped, the remaining reads are in `open-questions.md` |
| [`port-plan-2026-11-21.md`](port-plan-2026-11-21.md) | the 2026-11 scope measurement and the readable-copy procedure; the live parts moved to `port-playbook.md` §0 and `ghidra-migration.md` |
| [`audit-ow-tank-2026-11-06.md`](audit-ow-tank-2026-11-06.md) | the dated `ow-tank` defect audit (P0/P1 tables, unfailable tests); most rows are fixed |
| [`collision-audit-2026-11-06.md`](collision-audit-2026-11-06.md) | the dated collision data-path audit: the ranked parser gaps and the code defects |
| [`owlib-comparison-2026-11-10.md`](owlib-comparison-2026-11-10.md) | a one-time comparison against the OWLib tree, pinned to commit `ce9dacd`; kept for its gap tables and recommendation |
| [`renderer-d3d12-plan-2026-11.md`](renderer-d3d12-plan-2026-11.md) | the abandoned D3D12 beta proof plan (R0–R11) |

## Not archived here

The pre-refactor research logs of `docs/formats/character-controller.md`,
`static-collision.md`, `camera.md`, `materials.md`, `maps.md`, `renderer.md`,
`casc.md` and `brush-mesh.md` were condensed into their pages rather than
rotated. They remain in this repository's history:
`git log -p -- docs/formats/<page>.md`.
