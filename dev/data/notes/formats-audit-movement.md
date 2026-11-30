# Formats audit: movement / collision / map / model / animation

Read-only audit of the 13 findings pages. Tree: HEAD `9f0d729`, working tree dirty
(`docs/formats/character-controller.md` is modified, uncommitted). Method: headings
enumerated per file; every claim below is a `file:line` pair read in this pass.
Prior art: `dev/data/notes/doc-refactor-plan.md` (top-level docs, same tree) — its
premise is reused here: **`docs/systems-coverage.md` is the single state owner**
(AGENTS.md:171-173), so a formats page needs a 3-6 line *status block*, not a
second state ledger.

Scope of "state summary" check: does the page open with read / implemented / open
and a next anchor?

## Per-file table

| file | organisation | state summary? | duplication | stale claims (provable) | minimal edits |
|---|---|---|---|---|---|
| `formats/character-controller.md` (4162) | session log: state 7-85, then a **newest-first** block 129-1251 (2026-11-07..11-16), then appends 1450-3338 (2026-11-01..11-02), 3341-4029 (2026-10-25..11-07), verification 4030, and a section dated **2026-11-06** last (4086-4162) | yes, `## Current state` 7-85 — but stale in 3 of 6 bullets | C1, C2, C3, C5, C6 | 81 `no playable movement is implemented` vs systems-coverage:48 + `crates/ow-client/src/main.rs:1652 run_walk_test`, `crates/ow-client/tests/walk_real.rs`; 82 `the old … was deleted with ow-sim/movement.rs` vs `crates/ow-sim/src/movement.rs` (777 lines, the ramp leaf, `lib.rs:28`); 17-18 lists the wish spring as **Open** vs 1313, 3393 and movement-plan:141 (`fn/MoverWishSpring`, verified); 295 `the client's resolve has no slide` vs 742-744 `The client's slide is here and not in the resolve`; 3633 cites maps.md "The cell path's consumer: open" (no such heading) | (a) rewrite 81-85; (b) move the wish spring out of the Open bullet 17-18; (c) cut 295's sentence to "the resolve scales, the slide is the stage (see 707-798)"; (d) fix 3633's pointer; (e) the 2026-11-06 tail (4086) sits below a 2026-10-25 block (3341) — move it up with the other 2026-11-0x appends, do not edit it |
| `formats/static-collision.md` (3038) | reference by question: `Status in one line` 15-92, then 18 numbered checks 93-2869, a ledger `What this leaves` 2872-2943, and a `Checks` table 2944-3038 | yes, 15-92 — but 78 lines long and it repeats the ledger | C1, C3, C4, C5 | title 1 and intro 5-6 say **three** bounded checks; the page contains **18** (93, 274, 369, 402, 544, 661, 819, 1154, 1361, 1480, 1679, 1883, 2052, 2240, 2638, 2772) | retitle to "static collision: eighteen bounded checks"; shorten 15-92 to <=8 lines and point at 2872 for the ledger |
| `formats/brush-mesh.md` (962) | reference + append trail: status 19-53, context 54, hull 91, six ops 162, emission 312, chain 436, negative 497, **544-703**, **704-845 (second copy)**, variants 846, implementation 856, checks 911, open 931 | yes, 19-53 | C7 (internal: 544-703 equals 704-845), C9, C2 | 46 `C's instance encoding is read; C's class is not` and 46-53 `reaches a wall … next anchor` vs `model-collision.md:19-37` (`C` **is** class `0x564B1018`, size `0x198`) | delete **704-845**: `diff` of 544-703 vs 704-845 is 4 hunks only, every one the *correction* living in 544-703 (615 "downgraded" vs 743 "strongest candidate"), so 544-703 supersedes it and nothing is lost (−142 lines); lift 544 out from under 497 (`## [node+0xe8]: the store was not found`) — a whole-conversion section nested under a negative |
| `formats/brush-collision.md` (257) | reference, short: status 16-22, node 24, records 56, ring builder 103, tree-to-mesh 135, face conversion 167, other route 190, install 210, checks 245 | yes, 16-22 — every open item in it is now closed elsewhere | C7, C8 | 20-21 `op case bodies and the triangle emission are open` vs brush-mesh:19-53 + 162-311 (implemented, four meshes bit-exact); 47-56 `The instance array's field encoding is open` vs model-collision:254-289 (`read, and now implemented`); 22 `No install asset carrying a brush was found` vs model-collision:449-474 (a real brush's ring and mesh pinned from install data); 232-244 open items 1-4 all closed (1 by model-collision:149-289, 3 by brush-mesh:162-311, 4 by brush-mesh:856-898 + `ow_tank::brush_convert`) | rewrite 16-22 and 232-244 as a "superseded by" block; keep the record formats, vertex decode and ring-builder findings (56-134) and 167-189's "already implemented in `ow-sim::collider::shell`" note |
| `formats/model-collision.md` (529) | reference, question per step: status 19-37, chain 38, update 74, 4-byte-RVA 105, step 1 114, step 2 149, instance array 254, flag records 290, deserialiser 303, `C+0x48` 325, install 356 (real brush 449, scale 475), open 499, checks 516 | yes, 19-37 — the best-structured page in the group | C7 (it is the newer half of it) | none found | none required; add one forward pointer at 19 marking `brush-collision.md` and `brush-mesh.md` superseded, so a reader arriving from the older pages is stopped |
| `formats/shape-ingest.md` (459) | numbered reference §1-§9; opens with the answer (11-22), not a status; corrections table 398-410; open §8 412-444; probes §9 445-459 | **no** (11-22 is a finding, not a state) | C10 (§1 25-76 vs domino 397-452), C8, C11 | 73-77 `(formats/domino.md cites 0x142cc054f; that address is inside …)` — `domino.md:68` now already records the corrected start, so the parenthetical and §7 row 1 are stale in place | rename 11-22 to `## Status in one line` and add the two lines its own text supports: "not tested: 420-428 (`no conversion is read, so ow-tank gains no module`)", "next anchor: §8 item 1 (the inline entry appender)"; drop the 73-77 parenthetical and §7 rows 1, 3, 5 |
| `formats/shape-narrowphase.md` (301) | reference, top-down: call shape 10, order 37, hit record 93, publish 119, types 138, `What is verified, and what is not` 265-293, lesson 294 | **no** heading; 265-293 does the job | C5, C6 | none found | hoist 265-278 into a 4-line `## Current state` at 9 (read: types 2 and 4+ layouts; verified: `fn/ShapeNarrowphase`, `fn/CollisionSphere`/`Capsule` analytic paths, `fn/MeshSweep`; open: the types 2/4+ implementation and the support-point path) — all four facts are already on the page |
| `formats/domino.md` (602) | mixed: state 8-20, one 358-line dated block 21-378 (2026-11-01 pool API), function table 379, reference tables 397-579, next 580, verification 596 | yes, 8-20 — but it omits the whole 21-378 body | C10 (397-452 vs shape-ingest 25-76) | 596-602 `no Rust code was changed, so there is nothing to verify by test yet` vs movement-plan:141-146 (`ow_tank::domino_world`, 7 tests) and static-collision:2986-2996 (7 named `domino_world::tests::{…}`); 412 `+0x2b8 pair pool, stride 0xc0` vs shape-ingest:33 (`+0x2b8 **shape entries**`) — judgement item 1 | replace 596-602's verification paragraph with the unit list; add one bullet to 8-20 naming the pool API and its date; do **not** resolve 412 by editing alone |
| `formats/maps.md` (1818) | reference + append trail: state 7-62, vocabulary 63-210, headers 211-820 (deep `###`-to-`####` chains, e.g. 447-659), collision 822-1758, verification 1759 | yes, 7-62 | C2, C4, C11 | 57-60 `Open: … and the collision mesh` and 831-832 `The client draws the visual mesh only; there is no character collision implementation` vs systems-coverage:48 (`the walk's collision is the map's level collider only … ow_tank::collision_level, install test collision_level_real`), chunk-kinds.md:282 (4b) and movement-plan:317-324; 1327 `three writers image-wide` vs shape-ingest:409 (not reproduced — re-derive before use); 1497 cites `0x142cb0a73` vs shape-ingest:404 (group starts `0x142cb0a20`) | fix 57-60 and 831-832 to the read state (level collider implemented); replace 1327 with the corrected sentence or a "not re-derived" marker; fix 1497 |
| `formats/model.md` (318) | pure reference by chunk tag: chunk table 7, MDLC 51, MRNM 123 (runtime block 137, vertex element 184), `Not read` 236, LOD 248, MSTU 293, reproduce 309 | **no**; only `### Not read` 236-247 | none in this group | none found | add `## Current state` above 7 from the page's own text: read/verified = 7-247 plus the units at 309-318 (`fn/MrnmFixup`, `fn/MrnmRuntimeSize`, `fn/MrnmHandler`); open = 236-247 in its own words; next anchor = the format-byte join |
| `formats/animation.md` (391) | reference: state 6-19, skeleton 20, bone indices 51, clip 135, runtime pose 180, kind dispatch 213, FP blend 231, retarget 253, hardpoints 275, view model + FP camera 340, open 358, verification 380 | yes, 6-19 + `## Open` 358-379 | C12 (340-357 vs camera 60-107, 144-151) | none provable | cut 344-345 and the drag-spring lines 349-351 from 340-357 (they restate camera.md:63-73 and 92-107) and leave "see `formats/camera.md`"; keep 350-354 (the `0x00020400` clips) — animation-side and unique |
| `formats/camera.md` (157) | reference: state 7-16, config 18, projection 60, FP 92, input 109, modes 127, open 144 | yes, 7-16 + 144-156 | C12 | 155-156 names `--cam-look-inverse` as a deviation; `docs/deviations.md` FIT-ANI-02 lists only `--fp-cam-drop`/`--fp-cam-back`, and `cam-look-inverse` has 0 hits in `crates/` | delete `--cam-look-inverse` from 155 (no new FIT row is allowed) or name the real flags only |
| `formats/weapons.md` (117) | reference: state 7-15, chain 16, volley 32, damage 59, executor 80, open 101, verification 114 | yes, 7-15 + 101-113 | none | none found | none |

## Duplication clusters (both sides named)

- **C1 — the per-model body builder `0x14201ae60`, its four callers, the 272/161 holder counts.**
  `character-controller.md:303-330`; `static-collision.md:15-92`, 341-368, 819-1130, 2206-2212, 2881;
  `movement-plan.md:325-338`; `systems-coverage.md:23,48`. Four prose copies of one finding.
- **C2 — the brush-to-mesh-to-collider chain** `0x14213c440 -> 0x142cf2010 -> 0x142ccc120 -> 0x142cca460 -> 0x142ccb1b0`.
  `character-controller.md:96-115`; `brush-collision.md:135-166`; `brush-mesh.md:436-496`; `shape-ingest.md:233-264`.
- **C3 — the sweep's world and the character's world slot.** `static-collision.md:544-660` (check 7) and
  1361-1479 (check 11); `character-controller.md:239-260, 3617-3648`; `domino.md:6, 587`.
- **C4 — the corrected shape-producer census.** `maps.md:1438-1678`; `static-collision.md:1883-2239`.
- **C5 — the mesh record layout, the support hull, `0x142cc9460`.** `static-collision.md:2240-2447, 2614-2637,
  2897-2902`; `character-controller.md:610-666, 1404, 2209-2263`; `shape-narrowphase.md:63, 198, 278`;
  `movement-plan.md:130-150`.
- **C6 — the per-type narrowphase table.** `character-controller.md:2205-2263`; `movement-plan.md:130-136`;
  `shape-narrowphase.md:138-264`.
- **C7 — descriptor `C`.** `brush-mesh.md:604-703` **and** `704-845` (two copies); `brush-collision.md:30-70`;
  `model-collision.md` (whole file).
- **C8 — the shape-pool ingest.** `shape-ingest.md:11-22, 367-411`; `brush-collision.md:190-209`;
  `character-controller.md:303-305`.
- **C9 — the emission evidence.** `brush-mesh.md:312-435`; `model-collision.md:449-474` (re-uses the same
  pinned record pattern).
- **C10 — the Domino pool table from `DmWorldConstruct`.** `domino.md:397-452`; `shape-ingest.md:25-76`;
  and `domino.md:21-378` vs `shape-ingest.md:77-124`.
- **C11 — corrections recorded in one page, not folded into the target.** `shape-ingest.md:398-410` vs
  `domino.md:68` (folded), `maps.md:1327, 1497` (not folded), the `function-names.csv` row (not folded).
- **C12 — the FP camera numbers.** `animation.md:340-357` vs `camera.md:63-73, 92-107, 144-151`.

## Cross-references that point at nothing

Verified first: every `formats/*.md` path named anywhere in `docs/*.md` and `docs/formats/*.md`
exists (0 missing files); the group's 8 markdown links (`character-controller.md` 6, `static-collision.md` 1,
`model.md` 1) all resolve. The broken references are
quoted section names and one flag name:

1. **`"The cell path's consumer: open"` — 3 sites, no such heading or label.**
   `docs/formats/character-controller.md:3633`, `docs/movement-plan.md:243`, `docs/systems-coverage.md:23`.
   The real heading is `docs/formats/maps.md:1438` (`### The pathing container's consumer: **open**
   (2026-11-02, census corrected)`). Fix: point at 1438's title, or add a one-line
   `### The cell path's consumer: open` anchor at `maps.md:1438` and keep the three citations.
2. **`docs/open-questions.md:74` — self-link with a broken anchor.** It links
   `#the-gate's-wall-time-seven-install-suites-are-98-of-it-2026-11-19` from inside that very heading
   (`docs/open-questions.md:70`); the apostrophe breaks the slug and the link points at its own section.
   Fix: drop the link, keep "see item 1".
3. **Label-not-heading (works today, no anchor).** `docs/formats/maps.md:1023` cites "The node-type table
   is recovered" and `docs/formats/maps.md:1222` cites `formats/domino.md` "The cell array's runtime form";
   both exist only as bold run-ins (`maps.md:1387`, `domino.md:215`). Promote each to a heading if the
   citation is worth keeping.
4. **Phantom flag.** `docs/formats/camera.md:155` `--cam-look-inverse` (see table row).

## Ordered action list

1. **Repoint the 3 dead "cell path's consumer" citations** (`character-controller.md:3633`,
   `movement-plan.md:243`, `systems-coverage.md:23`) — three one-line edits, no finding touched.
2. **Delete `brush-mesh.md:704-845`** — a superseded duplicate of 544-703 (`diff` = 4 hunks, all of
   them corrections present in the kept copy). −142 lines, no finding lost.
3. **Rewrite `brush-collision.md:16-22` and `232-244`** as "superseded by `brush-mesh.md` (emission)
   and `model-collision.md` (class, encoding, install brush)". It is the group's most misleading page:
   four of its open items are closed and it states no brush exists in the install.
4. **Fix `character-controller.md` 81-85 and 17-18** — the "no playable movement" / "deleted
   `ow-sim/movement.rs`" / "wish spring open" trio. These are the three claims most likely to be
   quoted into a plan.
5. **Fix `maps.md` 57-60 and 831-832** ("no character collision implementation" → level collider
   implemented: `ow_tank::collision_level`, `collision_level_real`).
6. **Fix `movement-plan.md:311-350`** — step 1 still says the world is built from **two** producers;
   the shipped default is level-only (`crates/ow-client/src/main.rs:2437`, `CollisionSource::Level`),
   matching `character-controller.md:239-358` and `systems-coverage.md:48`.
7. **Shrink the `movement-plan.md:139` stage-table cell** (≈2,500 chars re-deriving static-collision
   checks 1-18) to a link; same for 130-136 vs `shape-narrowphase.md`.
8. **Fold `shape-ingest.md`'s corrections table** into `maps.md:1327, 1497`, then delete the
   already-folded rows (1, 3, 5) and the 73-77 parenthetical.
9. **Add the three missing status blocks** (`shape-ingest.md`, `shape-narrowphase.md`, `model.md`) —
   each is a hoist of text already on the page, no new reading.
10. **`domino.md`**: fix 596-602 ("nothing to verify by test yet") and add the pool-API bullet to 8-20.
11. **`static-collision.md`**: retitle (18 checks, not three) and shorten `Status in one line` to a
    pointer at `What this leaves`.
12. **`animation.md` 340-357** → point at `camera.md`; **`camera.md` 155** → drop the phantom flag.
13. **`rebuild-plan.md:156-165`** (stage 6 read order, "next is … the wish spring") is stale by the
    same evidence as action 4 — point it at `movement-plan.md` instead of restating it.

## Judgement calls for the operator

- **`record+0x2b8` is named two ways, and the mechanism is the thing that differs.**
  `domino.md:42` calls it **fixtures** and `domino.md:428` calls it the **pair** pool (`0xc0`,
  `config+0x28`); `static-collision.md:612` and `:620` agree on "pair pool"; `shape-ingest.md:3` and
  `:43` call it the **shape-entry** pool (`0xc0`, `config+0x28`), and `character-controller.md:1989`
  follows shape-ingest (`record+0x2b8 : 0xc0 shape entries`). One offset, one stride, two meanings —
  and domino.md is not even self-consistent. Only one naming can be right, and the wrong one points
  the whole "who fills the pool" question at the wrong array. This needs a re-read, not an edit.
- **"No per-frame control law" vs "the per-frame law ships", both in the state owner.**
  `docs/systems-coverage.md:29` says the former; `docs/systems-coverage.md:48` (row 27) says the walk is
  "stepped with the read per-frame law … (`ow_sim::frame`, `ow-client::walk`)". Whichever the operator
  means ("a viewer walks, gameplay is not claimed") decides how `character-controller.md:81-85` and
  `rebuild-plan.md:3-5` should read.
- **How much check narrative belongs in `static-collision.md` at all.** It is the group's most
  defensible page (question per check, explicit supersessions), but its 78-line status repeats its own
  ledger and 18 checks with inline "this supersedes that" is a session log in reference clothing.
  Keeping it is defensible; this audit only insists on the title fix.

## Not done here

No file outside this report was modified. Not checked: whether the code still matches the addresses
these pages cite (that is `cargo xtask verify`'s job and the harness ledger's), and the findings
themselves — this audit asks only whether each finding is findable once and stated once.
