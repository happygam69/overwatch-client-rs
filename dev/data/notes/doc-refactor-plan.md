# Top-level and planning docs: one job each

Read-only survey, 2026-11-12 tree (HEAD `9f0d729`, working tree dirty). Rule under
test: `AGENTS.md` §"Keep these files updated" (AGENTS.md:162-181). Evidence is
file:line only; nothing here is a re-reading of the client.

## The dominant problem

Nine files currently claim to answer "what is the state right now":

| where the claim lives | form |
|---|---|
| `README.md`:38-47 | public table |
| `docs/status-in-depth.md`:8-180 | long-form prose |
| `docs/systems-coverage.md`:8-51 | per-system ledger (the designated owner, AGENTS.md:171-173) |
| `STATUS-handoff.md`:584-909 | session narrative + measurement tables |
| `docs/roadmap.md`:36-53 | "Current position" |
| `docs/rebuild-plan.md`:3-21 | "Stage status" |
| `docs/port-playbook.md`:539-550 | "Where the state lives" |
| `docs/README.md`:26-27 | index rows |
| `docs/architecture.md`:38-42 | `ow-sim` trust sentence |

Five of them are provably wrong today (see "Stale claims"). The fix is not more
editing: it is to give the state exactly one owner and reduce the rest to a
pointer.

## Per-file verdict

| file | single job | state | action | evidence |
|---|---|---|---|---|
| `STATUS-handoff.md` (909) | the live handoff: what works, what is open, what is next | MIXED: nine session narratives (L3-583) + a 2026-11-19 session (L584-642) + two unit ledgers (L643-657, L695-743) + method copy (L835-909). Numbers contradict each other in one file | rotate L3-583 and L643-762 to `docs/history/status-2026-11-20.md`; keep L764-783 (batch loop), L864-897 (no-two-agents, per-unit loop) as a 30-line handoff; delete L835-863 (copy of the playbook) | 27/27 at L695-698 vs 31/31 at L597 vs 99/104 at L601-603 |
| `docs/status-in-depth.md` (180) | nothing of its own: a second long-form status | DUPLICATED + STALE: L31-48 = `systems-coverage.md`:48; L50-101 = `systems-coverage.md`:13; L143-180 = `systems-coverage.md`:46 | delete; leave `docs/README.md`:27 pointing at `systems-coverage.md` | "203,999" and "same answer record byte for byte" appear in both files, once each |
| `docs/roadmap.md` (73) | the goal, what 1-to-1 means, what is out of scope | MIXED: L3-35 and L55-73 are live and unique; L36-53 is a stale third copy of the state | keep L3-35 + L55-73; replace L36-53 with "state: `systems-coverage.md`; queue: `open-questions.md`" | L38-42 "Gameplay is not", L47 "Open: movement … collision" vs `systems-coverage.md`:48 |
| `docs/rebuild-plan.md` (182) | the stage order and the gate for each stage | MIXED: L23-165 live per-stage evidence; L3-21 a stale status table | keep stages; rewrite L3-21 as a pointer, or merge the stage table into `roadmap.md` | L16 "5 units verified" vs `systems-coverage.md`:35 "32 units"; L21 "no playable movement" vs README.md:44 |
| `docs/port-plan.md` (246) | the measured gameplay scope and the unit/state vocabulary | LIVE, but its vocabulary is copied into the playbook | keep; delete the duplicated tables (see next row) | L13-29 and L31-52 |
| `docs/port-playbook.md` (552) | the procedure: pick, read, transcribe, prove | LIVE; three sections duplicate `port-plan.md` | keep §0-§12; §0 (L17-30) and §10 (L460-474) become links to `port-plan.md`:13-29 / :86-99; §13 (L539-550) becomes a link to `AGENTS.md`:162-181 | same counts in both: 3,864 / 1,541 / 1,303 / 2,312 / 6 / 5 |
| `docs/movement-plan.md` (419) | movement: the read pipeline and what is still open | MIXED: L8-116 pipeline + blocking reads (live, unique); L151-310 checklist with landed-code narration; L311-419 "What landed (2026-11-08)" + fallbacks | keep L8-150; move L311-413 to `docs/history/status-2026-11-20.md`; L151-310 shrink to the open items | L311-413 repeats `systems-coverage.md`:48 and `formats/character-controller.md` |
| `docs/audit-ow-tank.md` (214) | the 2026-11-06 `ow-tank` audit: P0/P1 defects and their state | HISTORICAL, partly live: rows carry a status column (`[checked]` / `[fixed]`); four were closed later | keep as the defect record; add one header line naming it a dated audit and what is still open; link it from `docs/README.md` (it is linked from nothing but MODLOG) | L66-78 status column; MODLOG.md:760 "closed four rows" |
| `docs/ow-tank-1to1.md` (196) | every `ow-tank` area that is not proven 1-to-1 | LIVE owner of that question | keep; refresh the two stale counts | L16 "103 verified units … sixteen targeting `ow-tank`" |
| `docs/casc-1to1.md` (370) | every `ow-casc` result: verified, read, ported, open | LIVE owner of that question | keep; refresh the unit count | L22 "twenty-seven CASC units" vs `systems-coverage.md`:35 "32 units" |
| `docs/texture-1to1.md` (225) | texture parse/decode: what is exact, what is a viewer substitute | LIVE but frozen at 2026-10-30 | keep; drop "As of 2026-10-30" or re-date it; link it from `docs/README.md` (only `formats/materials.md` and `ow-tank-1to1.md` reach it) | L20 |
| `docs/owlib-comparison.md` (791) | a one-time comparison against the OWLib tree | HISTORICAL snapshot pinned to a commit; linked from nothing at all | rotate whole file to `docs/history/owlib-comparison-2026-11-10.md`; keep §12-13 (open edges, "use as pointer, then measure") as a short `docs/provenance.md` note if wanted | L10 "commit `ce9dacd`" (HEAD is `9f0d729`) |
| `docs/ghidra-project.md` (369) | the working Ghidra program: what it is and how to use it | LIVE | keep as is | L13-33, L251-296 |
| `docs/ghidra-migration.md` (151) | the one-time runbook that built `owmod_clean` | HISTORICAL: the swap is done (`owmod_clean` is the working project) and a second, different clean copy now exists (`C:/Temp/owread`) | rotate to `docs/history/`; keep the "swap" facts as one paragraph in `ghidra-project.md`; the readable-copy runbook in `port-plan.md`:101-196 is the live one | L1-9 vs `ghidra-project.md`:8-11; `port-plan.md`:110-113 |
| `docs/ghidra-image-audit.md` (644) | how far the analysis is trusted, and the repair backlog, with its state | LIVE (repair backlog); §11 records the first pass | keep; it is correctly cited from AGENTS.md:120, README.md:72, `open-questions.md`:28 | L588-637 |
| `docs/systems-coverage.md` (59) | the per-system state ledger | LIVE and the designated owner — but it now carries the *evidence* too (row 12 is 4,000+ words) | keep as the owner; cap each row at "state + next anchor" and move the narration to `formats/<system>.md`, which the row already cites | L23 (row 12), L48 (row 27) |
| `docs/architecture.md` (111) | crates, data flow, address conventions | LIVE, small duplication | keep; L38-42's "not trusted for a per-frame gameplay claim" contradicts `systems-coverage.md`:48 | L38-42 |
| `docs/deviations.md` (37) | the enforced `FIT-*` removal list | LIVE | keep as is | whole file |

## Proposed sequence of moves

Each step is separately revertable and each leaves the tree consistent.

1. **Give state one owner.** In `docs/README.md`:26-27, `README.md`:52-60,
   `roadmap.md`:36-53, `rebuild-plan.md`:3-21, `architecture.md`:38-42 and
   `port-playbook.md`:539-550, replace every state claim with one line:
   "state: `docs/systems-coverage.md`; queue: `docs/open-questions.md`;
   handoff: `STATUS-handoff.md`". Nothing is deleted before step 2, so nothing
   is lost if the wording disagrees.
2. **Rotate today's `STATUS-handoff.md`.** Create
   `docs/history/status-2026-11-20.md`; move L3-583 (nine session narratives),
   L584-682 (the 2026-11-19 session, its two measurement tables and the
   harness-speed notes), L695-762 (measurements, five walls, "measured, not
   fixed") and L784-834 (the 33-entry candidate list) verbatim, with a header
   naming the date and saying the numbers are frozen. These are the exact two
   categories AGENTS.md:169-173 says must already be there ("the narrative
   behind a finished system, the per-unit evidence ledger").
3. **Cut `STATUS-handoff.md` back** to: open work, the batch loop (from
   L764-783), the delegation rules (L864-897) and the standing/hard rules
   (L898-909). Delete L835-863 and point at `port-playbook.md` sections 1-6;
   that is a copy with the same six steps.
4. **Delete `docs/status-in-depth.md`** and remove `docs/README.md`:27 and
   `README.md`:57. Everything unique in it is either in `systems-coverage.md`
   or is a stale claim (below). If the long-form prose is wanted, it belongs in
   `formats/<system>.md` per system.
5. **De-duplicate the port vocabulary.** Delete `port-playbook.md`:17-30 and
   :460-474; both are `port-plan.md`:13-29 and :86-99 with the same six
   numbers. Keep `port-plan.md` as the owner of scope and vocabulary.
6. **Split `movement-plan.md`.** Keep L8-150 (the read pipeline, the blocking
   reads, the stage table - the reason the file exists). Move L311-413 to the
   same history file as step 2. Reduce L151-310 to the still-open items.
7. **Rotate the two cold files**: `docs/owlib-comparison.md` (whole file) to
   `docs/history/owlib-comparison-2026-11-10.md`, and
   `docs/ghidra-migration.md` to `docs/history/ghidra-migration-2026-10-31.md`,
   keeping in `ghidra-project.md` one paragraph on how `owmod_clean` was built.
8. **Fix the counts** in `ow-tank-1to1.md`:16, `casc-1to1.md`:22 and
   `rebuild-plan.md`:16 against `python dev/crate_coverage.py` and
   `python dev/verify_harness/cli.py list` in the same pass (see the stale
   list).
9. **Re-point the index.** `docs/README.md` gains rows for `port-plan.md`,
   `port-playbook.md`, `audit-ow-tank.md` and `texture-1to1.md` (today only
   `port-playbook.md` is reachable, and only through `STATUS-handoff.md`), and
   loses the `status-in-depth.md` row.
10. **Trim `systems-coverage.md` rows 12 and 27** to state-plus-anchor, moving
    the narration to `formats/character-controller.md` and
    `formats/chunk-kinds.md`, which those rows already cite. Do this last: it
    is the only step that can lose detail.

## Direct answers

**Linked from none of `AGENTS.md`, `README.md`, `docs/README.md`,
`STATUS-handoff.md`, `CONTRIBUTING.md`** (grep, whole-tree cross-check):

| file | reachable from |
|---|---|
| `docs/port-plan.md` | nothing in that set (cited only from `port-playbook.md`:5, `open-questions.md`:390) |
| `docs/audit-ow-tank.md` | nothing in that set (`MODLOG.md`:760, plus `dev/data/scratch/`) |
| `docs/texture-1to1.md` | nothing in that set (`formats/materials.md`:3, `formats/renderer.md`:29, `ow-tank-1to1.md`:7) |
| `docs/owlib-comparison.md` | nothing anywhere in the repo |

**Does `STATUS-handoff.md` still hold the two section types AGENTS.md says must
be in `docs/history/`?** Yes.

- narrative behind finished systems: L3-52, L53-134, L135-269, L270-327,
  L328-370, L371-439, L440-488, L489-541, L542-583, L608-642, L658-682 - eleven
  sections, each duplicating a `MODLOG.md` entry (MODLOG:37, 88, 160, 343, 377,
  419, 615, 669 cover nine of them).
- per-unit evidence ledger: L643-657 ("The units that are not verified") and
  L695-713 ("Current state (measured...)"), plus the per-unit work table at
  L784-834.

**Is `docs/status-in-depth.md` still referenced, and does it duplicate
`STATUS-handoff.md`?** It is referenced twice (`README.md`:57,
`docs/README.md`:27). It duplicates `systems-coverage.md`, not
`STATUS-handoff.md`: L31-48 is `systems-coverage.md`:48, L50-101 is
`systems-coverage.md`:13, L143-180 is `systems-coverage.md`:46. Its renderer
paragraph (L143-180) is the only place that repeats `STATUS-handoff.md`-style
narrative, and that content also sits in `formats/renderer.md`.

## Stale and self-contradicting claims

1. **`ow-casc` unit counts, six different numbers.** `STATUS-handoff.md`:1 "(30 entries
   without a unit)", :696 "33", :623-624 "29 verified / 29 entry without a
   unit", :597-600 "`cli.py casc` is **31/31 verified**", :601-603 "99 verified
   of 104 units", :698 "`cli.py casc` is 27/27 PASS". `casc-1to1.md`:22
   "twenty-seven CASC units". `systems-coverage.md`:35 "32 units".
2. **Chronology inside `STATUS-handoff.md`.** L3-583 are 2026-11-10..11-12
   sessions; L584 is headed "The previous session (2026-11-19)" and L744
   "Measured, not fixed (2026-11-19 ...)". The newest work sits under older
   work, and the "previous session" is newer than everything above it.
3. **The walls are both open and closed in one file.** `STATUS-handoff.md`:714-716
   says "Walls 2, 4 and 5 are closed (2026-11-19); walls 1 and 3 stand", then
   :718-731 lists all five as walls with no marking - and :588-590 records
   `fn/ConfigKeyEntryParse` (wall 2), `fn/PageSlotFind` (wall 4) and
   `fn/DynamicIndexResolveRange` (wall 5) as verified units.
4. **"Gameplay is not implemented"** - `rebuild-plan.md`:3-5 and :21 ("no
   playable movement/combat claim yet"), `roadmap.md`:38-42 ("Gameplay is
   not"), :47 ("Open: movement, ..., collision") versus `README.md`:44
   ("walking ... works"), :46 (jump verified) and `systems-coverage.md`:48
   ("the character walks in `ow-client`").
5. **CASC stage status** - `rebuild-plan.md`:16 "5 units verified; the rest
   open" versus `systems-coverage.md`:35 listing 32 verified leaves.
6. **Collision is closed in one doc and open in another.**
   `status-in-depth.md`:118-126 "the candidate evaluator `0x1420328c0` is open
   ... those five primitives are open" versus `systems-coverage.md`:23
   (`fn/ShapeNarrowphase` verified, types 0/1/3 verified, types 2 and 4+ read)
   and `docs/history/status-handoff-2026-11-17.md`:25-28 ("the collision answer
   is read end to end").
7. **`ow-sim` trust** - `architecture.md`:38-42 "not trusted for ... a per-frame
   gameplay claim" versus `systems-coverage.md`:48 and `README.md`:44, both of
   which ship the per-frame law as the live walk.
8. **Pinned commit** - `owlib-comparison.md`:10 compares against commit
   `ce9dacd`; the tree is at `9f0d729`, so its unit counts (L722-728: ow-casc
   132, ow-tank 254) are snapshots, not state.
9. **A rotation that did not happen.** `docs/history/status-handoff-2026-11-17.md`:1-8
   says two blocks were moved out and the page "cut back to the live state";
   `STATUS-handoff.md` is 909 lines with eleven narratives and two ledgers.
   `AGENTS.md`:169-173 still states the rule as an obligation, which is why the
   contradiction is provable rather than a matter of taste.
10. **Whole-gate wording.** `CONTRIBUTING.md`:28-34 and `README.md`:100-104
    treat the unscoped gate as the definition of done; `AGENTS.md`:86-106
    suspends it and says it "overrides rule 10 until the operator lifts it", so
    `CONTRIBUTING.md` is the stale side.

## Open questions for the operator

- Which single file owns "current state"? This report assumes
  `docs/systems-coverage.md`, because `AGENTS.md`:171-173 already says so. If
  `STATUS-handoff.md` is meant to stay the summary, steps 1-3 invert.
- May `dev/verify_harness/ledger.json` (gitignored) be the only record of
  per-unit verdicts? `port-playbook.md`:544 says the ledger is the owner, while
  `casc-1to1.md` section A duplicates the same verdicts in tracked prose.
- Does `owlib-comparison.md` still have a reader? Nothing links it and it is
  pinned four commits behind.
- Should `ghidra-migration.md` survive at all now that `owmod_clean` exists and
  the readable copy lives at `C:/Temp/owread` (`port-plan.md`:110-113)?
- `docs/open-questions.md` is 3,088 lines with 26 sections, five marked
  "answered". It was out of this survey's scope, but it is now larger than
  every planning doc combined and is effectively a second state store.
