# open-questions.md triage (read-only pass, 2026-11-19)

Source: `docs/open-questions.md`, 3,088 lines. Rules read: `AGENTS.md`
("Keep these files updated": the queue's next item is at the top;
`docs/systems-coverage.md` is the live state; `docs/history/` holds rotated
narrative), `docs/README.md` (open-questions.md = "pick the next thing to work
on").
Headings: 1 H1 (line 1), 26 H2, 1 H3 (line 2043) = 27 sections besides the H1.
Verdicts on the 26 H2 sections: **22 OPEN, 3 CLOSED, 1 REFERENCE**; the single
H3 is CLOSED (= 4 closed headings). 4 of the 22 open ones (§6, §14, §18, §19)
are *open residual wrapped in a large closed narrative*.

## 1. Line-range table

| start-end | heading (line) | verdict | evidence |
|---|---|---|---|
| 1-11 | `# Open questions: the work queue` (1) | REFERENCE | title + closure rule ("An entry is closed when the answer has an address or a value…", 3-5) |
| 12-22 | `## Chain fragments whose seam the parent never reaches - answered 2026-11-08` (12) | CLOSED | :14 "Closed by measurement, not by argument." 41 of 25,638 roots; answer lives in `docs/ghidra-image-audit.md` (no `formats/` page) + `MergeChainBodies.java` `NO-SEAM` gate |
| 23-67 | `## Before anything else: the image repair backlog (2026-11-04)` (23) | CLOSED (residual owned elsewhere) | :25 "**Status: the no-risk repairs are done in the live project** (saved, from a restorable copy at `C:/Temp/ghidra_snapshot/owmod_clean.rep`)"; :51 "**Still open:** the merge of 25,184 chained fragments…" → `docs/ghidra-image-audit.md:588` (§11), `ImageWorklist.java`. Not a gameplay question; do not sit at the top of a gameplay queue |
| 70-146 | `## The gate's wall time: seven install suites were 98% of it (2026-11-19)` (70) | CLOSED | :72 "**Closed 2026-11-11: the seven suites are now seconds.**" table at 78-90, fix text 116-124; MODLOG.md:627-657. **But see C6 — the numbers are contradicted by AGENTS.md and the 2026-11-19 modlog** |
| 147-223 | `## 0. The engine object and its subsystem schedule` (147) | OPEN | :149-151 status ("the creation step's five callees, the meaning of the 65 subsystem rows and the 20 dropped constructions are open"); residual list :205 "Open, in the order they block progress" 1-4 |
| 224-359 | `## 1a. The fan's per-candidate refinement block` (224) | OPEN (stale status line) | :226 "**Status: the block is read and implemented; the outer walk is open.**" is contradicted at :243 "**The outer walk is read and implemented (2026-11-02).**"; residual :314 "**Still open in the composer:**"; 281-359 are closed notes (C3) |
| 360-621 | `## 1. The mover's input→velocity control law` (360) | OPEN | velocity expression read (:404-432); residual = wish producer's live geometry + velocity→position; :496 "the 2026-11-01 scan found only its own vtable slot; it is likely dead, not proven dead" |
| 622-830 | `## 1b. The live walk in `ow-client`: the four stages it does not have` (622) | OPEN | :675 "**What is still open is the contact source**"; :762 "What is still open, and why no jump is shipped"; :797 level collider `BuildBvh` reachability |
| 833-854 | `## 2. The first-person camera consumer and per-frame look` (833) | OPEN | no close note; `docs/systems-coverage.md:49` (row 7/11) "the per-frame look/interpolation consumer is **open**" |
| 857-875 | `## 3. The reference-skeleton retarget` (857) | OPEN | no close note; coverage row 10 "the Pose2d VM and reference retarget are **open**" |
| 878-892 | `## 4. The Pose2d dataflow VM` (878) | OPEN | no close note; coverage row 10 |
| 895-915 | `## 5. The weapon fire loop and damage application` (895) | OPEN | no close note; coverage rows 5-6 "damage application … **open**" |
| 918-2140 | `## 6. Character collision` (918) | OPEN residual / body NOT-A-QUESTION | Question para :920-923 is stale (C1). The tail from :2122: :2122 "**What is still open.** The client's character-vs-world pass `0x142cf3f80`…"; the 918-2042 round-log duplicates `formats/maps.md`, `formats/static-collision.md`, `formats/brush-collision.md`, `formats/chunk-kinds.md` |
| 2043-2138 | `### The character's own shape: a capsule, and both links are closed (2026-11-07)` (2043) | CLOSED | heading says "both links are closed"; :2054 "**The type-1 element (link 1, closed).**"; :2068 "**The radius (link 2, closed).**"; :2075 "**The values (closed 2026-11-07).**"; :2088 "**The step limits (closed 2026-11-07).**". Answer held by `formats/character-controller.md`, `crates/ow-tank/src/character_collision.rs`, install test `every_hero_declares_a_collision_capsule` |
| 2141-2155 | `## 7. Domino schema and integration in the current image` (2141) | OPEN residual / duplicate (C9) | no close note; `systems-coverage.md:15` (row 3) "the world schema is read … the integrator, the descriptor producer and the tick parameters are **open**" |
| 2158-2168 | `## 8. The view-model spring target` (2158) | OPEN | no close note; coverage row 11 "the per-frame offset/scalar application is **open**" |
| 2171-2182 | `## 9. Camera modes, 3P camera and shake` (2171) | OPEN | no close note; coverage row 7 |
| 2185-2194 | `## 10. Bots and abilities` (2185) | OPEN | no close note; coverage row 13 "test geometry only; no client AI read" |
| 2197-2257 | `## 11. The map request producer and the bundle directory producer` (2197) | OPEN | :2216 "The remaining question is **who builds that message**"; :2240 "Where that blob is produced is not read."; coverage row 18 |
| 2260-2304 | `## 12. Material and texture resolution on the practice range` (2260) | OPEN | :2271 "**Settled on the parsing side (2026-10-29).** … Parsing the header is no longer the open part."; residual = "the material application and sampler path above remain open" (:2290) |
| 2307-2317 | `## 13. v1 STU, replay payload, audio decode` (2307) | OPEN | :2309-2313 all three still unread; coverage rows 22-23 "audio decode not started", "frame payload not decoded" |
| 2320-2663 | `## 14. CASC: the container path after the eleven verified leaves` (2320) | OPEN residual + big closed narrative | :2412, :2427, :2451, :2610 "now read and closed"; :2564 "The CASC suite is 30/30 verified"; residual :2639 "Two neighbours are not blocked and are the next candidates" + the two walls at :2564-2566, :2645-2656 |
| 2666-2825 | `## 15. The renderer: D3D11 production path, pass list, draw list and pipeline selection` (2666) | OPEN | :2795-2800 "(2) Read the engine-ring consumer … (5) Read the outer caller …"; 53 opcodes open (:2762) |
| 2828-2916 | `## 16. The model render-mesh consumer: elements to input layout` (2828) | OPEN | :2838 "**What is open.**" items 1-6 (value decode, input-layout builder, runtime-block fields, MDLC unit, LOD inclusion predicate, bone-index join) |
| 2919-2944 | `## 17. Effects: the runtime record and the array sub-chunks` (2919) | OPEN | :2929 "What is not read is the destination: the runtime record the builder fills" |
| 2947-3042 | `## 18. The frontend pipeline: menu, mode, map, character select, spawn` (2947) | OPEN residual + large read narrative | :2953 "**The answer (2026-11-08).**"; :2985 "**What is open.**" items 1-4; :3029 "**Still open: what binds runtime variable 940**" |
| 3043-3079 | `## 19. The asset-type registry: job id -> the loader that fills it` (3043) | OPEN residual (mostly CLOSED) | :3045 "**Answered 2026-11-11** (the open part is the last paragraph)"; :3060 "32 of the 33 jobs are resolved"; :3068 "**Still open.** Job 4 (type `0x27`)…"; answer in `docs/formats/asset-types.md` §1b |
| 3082-3088 | `## How an entry is closed` (3082) | REFERENCE | 4-step closure rule; belongs next to the H1 rules, not at the end of a queue |

## 2. Proposed split

**Archive (verbatim, in file order) → `docs/history/open-questions-2026-11-19.md`**

| lines | count | what |
|---|---:|---|
| 12-67 | 56 | chain-fragment answer + image repair backlog |
| 70-146 | 77 | gate wall-time measurement (closed) |
| 918-2138 | 1,221 | the whole §6 collision round-log plus its closed sub-section (2043-2138). Durable findings already live in `formats/maps.md`, `formats/static-collision.md`, `formats/brush-collision.md`, `formats/chunk-kinds.md`, `formats/brush-mesh.md`, `formats/shape-narrowphase.md` |
| 2331-2638 | 308 | §14's verified/closed narrative (the eleven leaves, BLTE, page table, encoding sections, page cache, CDN footer/page/selection, MD5, the two 2026-11-17 leaves) — durable copy in `docs/casc-1to1.md` + `formats/casc.md` |
| 2953-3025 | 73 | §18's read narrative (router, ImGui, map-start sequence) — durable copy in `formats/frontend-pipeline.md` |

**Move-out total: 1,814 lines** (58.7% of 3,088). File after split ~1,274 lines
+ ~60 new stub lines. Anything moved is copied byte-for-byte; a correction goes
in the live file as a new entry, never as an edit of archived text (AGENTS.md,
"Keep these files updated").

**Stays in `docs/open-questions.md`, in this order (next thing at the top)**

1. Rules header: 1-11 + `How an entry is closed` (3082-3088) merged into one
   ~12-line block (the queue's contract, not an entry).
2. **1b (622-830, trimmed to its four open stages)** — the live client's walk,
   jump, ground resolve, spawn: the only section whose gaps are visible in
   `ow-client` today.
3. **Collision after the strip** — one new entry from :2122-2138 (contact
   source `0x142cfc090`, ground vector resolve through `body+0x960`) and the
   per-model gate (:1858 slot-8 transfer; `+0x454` bit `0x200`). Cross-reference
   the archived §6 instead of repeating it.
4. **1 + 1a residuals (360-621, 224-280)** — pass 0/ring/shape-pass
   transcription in Rust (:314) and the wish producer's live geometry.
5. **0 (147-223)** — engine object residual list (already ordered by blocking).
6. **7 (2141-2155) collapsed to three lines** inside 3/4 — same question (C9).
7. **Camera and view model cluster: 2 (833), 9 (2171), 8 (2158)** — one
   subsystem, three entries; the FP pose is the shared blocker
   (`docs/deviations.md:25-29`: `FIT-ANI-02`, `FIT-CAM-05`, `FIT-CAM-06`).
8. **Animation: 3 (857), 4 (878).**
9. **Combat: 5 (895), 10 (2185)** — bot abilities are the same statescript
   graph (C10).
10. **Content pipeline: 11 (2197), 18 residual (2985-3042), 12 (2260),
    15 (2666), 16 (2828), 17 (2919).**
11. **Data: 13 (2307), 14 residual (2639-2663), 19 residual (3068-3079).**

## 3. Contradictions

- **C1 — §6's question is answered by its own file and by coverage.**
  `open-questions.md:920-923` ("The map mesh is currently visual only … has no
  character collision. `--no-map` still offers the flat stand-in plane") vs
  `open-questions.md:625-627` ("The client walks (`docs/movement-plan.md`, last
  section; MODLOG 2026-11-08)") and `docs/systems-coverage.md:48` (row 27: "the
  character walks in `ow-client`: the walk's collision is the map's **level
  collider only**"). The stale question makes the section read as fully open
  when only the *contact source* is.
- **C2 — the spawn floor value.** `open-questions.md:820` "floor `y = -4.231`"
  vs `docs/formats/maps.md:181` "floor under its centre is `y = -4.006` (the
  box's own bottom is `-4.231`)" and `systems-coverage.md:48` "floor y -4.006".
  `-4.231` is the box bottom, not the floor.
- **C3 — §1a contradicts its own status line.** :226 "**Status: the block is
  read and implemented; the outer walk is open.**" vs :243 "**The outer walk is
  read and implemented (2026-11-02).**" — one paragraph apart.
- **C4 — the batch ring's candidate list is closed in one doc, open in the
  other.** `open-questions.md:334` "**The batch ring's candidate list is closed
  as a negative (2026-11-07).** … there is **no list-shaped seam to add**" vs
  `systems-coverage.md:13` (row 2) "what remains is … plus the batch ring's
  candidate list (`block+0x490`/`+0x498`), whose consumer no literal offset
  finds".
- **C5 — the jump is shipped and not shipped, in one bullet.** :712 "**The jump
  law (read 2026-11-16; the jump is shipped).**" vs :762 "What is still open,
  and why no jump is shipped:"; `systems-coverage.md:48` says "The jump is read
  and shipped end to end". Same bullet (~:700) says "Missing: the *gravity* the
  client integrates with (read 2026-11-16: `-17.5 m/s^2` …)" — missing and read
  in one sentence, while `systems-coverage.md:48` ships `ow_sim::air` with
  `-17.5`.
- **C6 — gate wall time: three docs, two answers.** `open-questions.md:72-75`
  "the seven suites are now seconds … The whole gate now runs in **99.6 s**"
  (table :85: `index_find_real` 1154 s -> 1.5 s) and `MODLOG.md:627,639,657`
  agree — vs `AGENTS.md:86-90` "over an hour of wall clock, 98% of it in seven
  install suites (`index_find_real` alone ~16 min)" and
  `docs/history/modlog-2026-11.md:1923,1936,1972` (2026-11-19) "`index_find_real`
  alone 935-1154 s". Unreconciled in a read-only pass; the entry cannot be
  archived as closed until one measurement settles it.
- **C7 — CASC unit counts.** `open-questions.md:2320` heading "after the eleven
  verified leaves" and :2564 "The CASC suite is 30/30 verified" vs
  `systems-coverage.md:49` (row 14) "**verified leaves:** … `CdnIndexPageSelectBatch`
  (**32 units, all five-stage**)".
- **C8 — §2 and §9 ask the same per-frame camera question.** `open-questions.md:835-841`
  ("Which system applies the offset and scalars? … which function consumes the
  five `*InterpolationSpeedInverse` vars…") and :2173-2176 (mode selection, 3P
  pose, shake) both resolve through the same unread FP pose, and
  `docs/deviations.md:25-29` (`FIT-ANI-02`, `FIT-CAM-05`, `FIT-CAM-06`) names
  that one gap three times. §8 (2158, view-model spring target) is the third
  entry in the same cluster.
- **C9 — §7 duplicates §1b/§6 and its question is already answered.**
  `open-questions.md:2143-2150` ("Which fields, offsets and operation order hold
  in this build?") vs `systems-coverage.md:15` (row 3) "the world schema is read
  (config-sized pools, `DmWorldConstruct`, `ShapePoolAlloc`,
  `ShapeEntryFromDescriptor`, `ShapeAddToBody`/`ToOwner`); the integrator, the
  descriptor producer and the tick parameters are **open**" — and that
  integrator is exactly §1b's resolve loop (:2122-2136).
- **C10 — §5 and §10 overlap on ability activation.** :911-914 "Read the
  executor's node dispatch and the `ModifyHealth` applying function, then join
  the weapon graph to its ability / impact graph" vs :2189-2192 "Read the
  bot/entity spawning path and the ability graph activation" — one statescript
  node-dispatch read satisfies both, so they are one queue item.

## 4. Notes for the edit (not part of the split)

- `docs/deviations.md` still lists 7 `FIT-*` rows; after the split no queue
  entry may be closed by deleting a row (closure step 3, `open-questions.md:3078-3080`).
- Do not shorten `docs/systems-coverage.md` rows 2/12/27 while moving §6 out:
  the long row 12 text is the live record the archived §6 rounds feed.
- Gate: per AGENTS.md the unscoped `cargo xtask verify` is suspended; a doc-only
  split runs `cargo xtask verify --fast` (doc checks included) and the handoff
  must say which run was made and which suites were not run.
