# Audit: docs/formats — DATA / RENDER / CONTENT group

Read-only audit, 2026-11-19. Scope: the 14 pages named in the task. No doc was
edited; every claim is from the tree at audit time. Dedupe targets checked: `docs/texture-1to1.md`, `docs/casc-1to1.md`,
`docs/ow-tank-1to1.md`, `docs/audit-ow-tank.md`, `docs/owlib-comparison.md`,
plus every other page under `docs/formats/`.

## 0. Group membership
In the group: `casc`, `renderer`, `materials`, `chunk-kinds`, `asset-types`,
`stu`, `content`, `effects`, `frontend-pipeline`, `engine`, `sound`, `replay`,
`shaders`, `lighting`.

Also present under `docs/formats/` (13 files, **none belongs to this group**):
`animation`, `brush-collision`, `brush-mesh`, `camera`, `character-controller`,
`domino`, `maps`, `model`, `model-collision`, `shape-ingest`, `shape-narrowphase`,
`static-collision`, `weapons` — the gameplay / geometry / model group. Two are
borderline data-side and are cited below: `maps.md` (also holds the chunk-kind
table `chunk-kinds.md` corrects, and the practice-range draw counts) and
`model.md` (vertex-element / mesh assembly).

## 1. Per-file table

| file | organisation | state summary at top? | duplication | stale claims | minimal edits |
|---|---|---|---|---|---|
| `casc.md` (2143) | reference body (7-2030) + **dated session log tail** (2011-2143: "What the port refuses… 2026-11-06", "Three more units… 2026-11-19", "`Memcmp` … 2026-11-19") | **no** — opens on `## Layout` | D1: `casc-1to1.md` §A/§B/§E restate the same functions+addresses; D2: internal, `Gaps` (1991-2010) repeats 2040-2108 | S1: "the CASC suite is 30/30" (2044) vs 35 verified unit descriptors in `dev/verify_harness/units/`; S2: `casc-1to1.md` claims to list *only* verified CASC functions (line 66) but omits `fn/Memcmp`, `fn/CdnIndexPageSelectBatch`, `fn/ClientStrlen`, which this page (287) and the ledger record as verified | add 5-line state block from its own `Gaps`+`Verification`; correct 30/30 → 35; move 2011-2143 to a `## Recent reads (dated)` subsection or `docs/history/`; link `Gaps` → the dated sections instead of repeating them |
| `renderer.md` (1374) | reference by stage (D1-D5 rows, 103-1209), beta D3D12 fenced off (1096-1209), `Open` + `Verification` at end | **yes** — intro 3-37 + `## Current state` 38-101 | D3: `Current state` "Pass list: open" (88-101) repeats `Open` bullet 1 (1264-1272); `systems-coverage.md` row 25 restates the implemented/stage list (by design) | none provable | collapse `Open` bullet 1 to a pointer at `Current state`; no other change |
| `materials.md` (904) | reference (chain 9-16, then per-asset sections) + `Current state` + `Open` + `Verification`; the 2026-10-29/30 audit sections (505-644, 856-884) are dated inserts | **yes** — `## Current state` 17-56 | D4 (largest): `texture-1to1.md` — see §2; internal: practice counts stated 4× (38-43, 728, 762, 798) and the same open items in `Current state` (44-56), `Open` (781-855) and 856-884 | none provable (the `dev/bc6h_oracle.py`/`bc6h_tables.py` absence claim at 32-34 is **true**: only `dev/tex_oracle.py` exists) | make §856-884 and the texture bullets of `Open` (781-855) a pointer to `texture-1to1.md` §B/C/D/E, keeping the client-side facts (records, `0x3F` semantics, `FUN_141f1ca80`) here; keep the unit table 676-707 here (texture-1to1 §212-215 already defers to it); print the practice counts once |
| `chunk-kinds.md` (424) | reference, thesis-first (1-13), numbered sections 1-6 | **partial** — intro states the read answer; `§5` (327-374) implemented, `§6` (375-424) open+next | D5: `maps.md` 824-836 + 1679-1702 hold the same kind table and the same correction | S3: §3 "Consequences" (185-199) says `formats/maps.md`'s collision section "and `ow-tank::collision`'s module comment" still call the 220-cell container the collision chunk — `maps.md` 824-836 is already corrected and `crates/ow-tank/src/collision.rs:1-6` is already corrected; S4: the same bullet cites `formats/brush-collision.md`'s "the cell path", a phrase that does not occur in that file | rewrite 185-199 as history ("corrected in `maps.md` 2026-11-02; `collision.rs` header corrected, four inner doc comments still say 'collision chunk'"); drop the brush-collision citation |
| `asset-types.md` (236) | reference (registry → job table → names → chunk tag → tool) | **partial** — evidence class at 8-10; risk: no read/open line until 175 | D6: §1b table (53-128) and §1c table (129-185) both list job/load/release (`0x085`/`0x040`/`0x087` etc.); D7: `shaders.md` 71-77 repeats three §1b rows | none provable (its own §2 tag table matches `model.md`'s per-chunk gate) | add 3-line state block (`§1` type→job readable, `§1b` job→loader read, `§1c` names read with 2 type ids open at 175-184, job 4 open at 122); make §1c show only name+type+job and point at §1b for load/release |
| `stu.md` (286) | reference (v1/v2 layouts → load path → typed layer → MSTU → hero/entity → combat numbers) + `Gaps` + `Verification` | **no** | D8: `frontend-pipeline.md` §4c (308-342) repeats §205-217 field for field; D9: `ow-tank-1to1.md` "Hero health pools" row (line 38) + `systems-coverage.md` row 16 restate §218-252 | none provable | add state block derived from §Gaps (268-277); make §205-217 a 3-line pointer to `frontend-pipeline.md` §4c (keep `m_heroLoadout` and the display-string decode, which 4c does not carry) |
| `content.md` (66) | reference, smallest page; `Current state` → `Unlocks` → skin themes → `Open` | **partial** — `## Current state` 11-16 is a disclaimer, not a read/open split | — | S5: `systems-coverage.md` row 24 says "unlocks, skin themes, loot boxes, voice conversations and catalogs **read** where shipped"; this page's `Open` (59) says "The catalog (`0x063`) parses zero of twenty readable assets" | extend `Current state` to: read = 28 unlock classes pinned by `unlocks_real` (22), open = no real-data unlock test (58), catalog 0/20 (59); correct `systems-coverage.md` row 24 in the same change |
| `effects.md` (229) | reference (kind table → per-tag layouts → what is *not* read → reference staleness) + `Verification` + `Open` | **no** | D10: `owlib-comparison.md` 269-291 repeats the 10-row size table (183-204) and the five-unread-tags verdict (157-182) | none provable | add state block from its own §"What the client does not read" + §Open; replace the `owlib-comparison.md` table with a pointer to 183-204 |
| `frontend-pipeline.md` (442) | **session log by stage**: `The answer in one line` (7-19), stages 1-5, dated sub-reads 4a/4b/4c, `Stage verdicts` (369-378), `Open` (379-401), method notes (402-429), queue (430-442) | **partial** — answer + verdict table + queue; no single read/open header | D8 (see `stu.md`); `systems-coverage.md` row 29 restates §1-2 (by design); internal: `§5`, `§6`, `§8` overlap | S6: `systems-coverage.md` "Not in scope / UI implementation — the client uses imgui" (line 56) is contradicted here (21: "The UI layer is CEF"; 55: "The developer overlay is Dear ImGui") — the overlay, not the UI | add 3-line state header above `## The answer in one line`; delete the `imgui` line in `systems-coverage.md` "Not in scope" (keep the ImGui *overlay* finding, it is this page's) |
| `engine.md` (391) | reference (creation → constructors → registry → schedule → base ctor) + `Open` | **yes** — 7-9 states the contract ("Everything here is evidence class **read** unless a line says otherwise; the open list is at the end") + crate path | `systems-coverage.md` row 26 restates 11-320 (by design) | none provable | add a `## Verification` block (the only group page besides `lighting`/`frontend-pipeline` without one) naming the existing `ow-engine` tests |
| `sound.md` (89) | reference, boundary stated up front (3-5) | **partial** — 3-5 + `Open` (76-81) | D11: `owlib-comparison.md` §9 (658-691) covers the same metadata-only verdict; `asset-types.md` §1b holds the same job/loader addresses for `0x043`/`0x0B2`/`0x0BB`/`0x3F` | none provable; note `owlib-comparison.md` says "Five of eleven named types have no reference layout" while §65 here says "The four types with no layout at all" — different denominators, colliding wording | one line above `## Where the audio is` fixing the count wording (four install types vs five reference names); no content move |
| `replay.md` (80) | reference, two layout tables + `Open` | **partial** — 3-8 + `Open` (68-73) | D12: `owlib-comparison.md` §8 (606-657) restates the verified prefix and the not-decoded payload | none provable | none required |
| `shaders.md` (99) | reference (group → code → instance) + `Open` | **partial** — 3-8 states read / out-of-scope | D7 | none provable | replace 68-90 with a one-line pointer to `asset-types.md` §1b/§1c; keep the `0x086`-is-job-0 finding (58-66), which is this page's own |
| `lighting.md` (43) | reference, shortest page: layout → code → `Open` | **no** | one row of `asset-types.md` §1c (`0x0BD`/`0x0BE`, jobs 29-30) — by design | none provable, but there is no `## Verification` and no mention of `crates/ow-tank/tests/lighting_real.rs`, which exists and is what produces the "27 of 323 manifests" figure | add the state block from §4 and a `## Verification` block naming `cargo test --release -p ow-tank --test lighting_real` |

## 2. Duplication detail (both line ranges)

D1 **`casc.md` ↔ `casc-1to1.md`** — `casc-1to1.md` §A (28-65) is the verified
unit table; §B (82-119) repeats read+install facts `casc.md` documents in prose,
address for address (segment parse, page cache, encoding, CDN index,
`DynamicKeyStateLookup`); §E (120-246) is a correction log against `casc.md`.
`casc.md` 2040-2108 restates three §A rows (`fn/ConfigKeyEntryParse`,
`fn/DynamicIndexResolveRange`, `fn/PageSlotFind`) and 2109-2143 adds
`fn/Memcmp`, which §A does not carry. The live split is fine (prose here,
verdicts there); the dated duplicates are the defect.

D2 **`casc.md` internal** — `## Gaps` (1991-2010) "Still open: the batch wrappers
`0x1424b0e50`/`0x1424b0ef0` are read only at the expression level…" duplicates
the framing of 2040-2108 and overlaps 287-289.

D3 **`renderer.md` internal** — `Current state` 88-101 ("Pass list: open. There is
no named render-graph or pass table in the image…") and `Open` 1264-1272 ("The
per-frame pass sequence: world/opaque, GBuffer, lighting…") state the same
negative twice.

D4 **`materials.md` ↔ `texture-1to1.md`** (largest overlap in the group):
- status bullets: `materials.md` 20-33 ↔ `texture-1to1.md` 22-45;
- practice-range counts: `materials.md` 38-43, 728, 762, 798 ↔ `texture-1to1.md` 126-131 (also `maps.md` 744-745);
- differential unit table: `materials.md` 676-707 ↔ `texture-1to1.md` 133-160 (the same seven units with cases/coverage/mutants);
- open texture list: `materials.md` 781-855 ↔ `texture-1to1.md` 81-99 + 100-132 + 165-186 (sampler, 1D/cube/volume, UINT, BGRA, R16_UNORM, `0x0F1`; fallback `0x0C000000000001EE` at 163/876 ↔ 115/118);
- "no oracle unit drives…": `materials.md` 700-707 ↔ `texture-1to1.md` 158-164;
- `materials.md` 856-884 ↔ `texture-1to1.md` 69-79: the same four edges (`image_size` as stride, eager all-payload decode, UINT as UNORM, material fallback).

D5 **`chunk-kinds.md` ↔ `maps.md`** — kind table `chunk-kinds.md` 171-177 ↔
`maps.md` 1696-1699; name decode `chunk-kinds.md` 21-62 ↔ `maps.md` 824-826.

D6 **`asset-types.md` internal** — §1b (57-128) and §1c (129-185) both carry
job/load/release for the same types (`0x0B3`, `0x085`/`0x088`, `0x040`,
`0x087`, `0x0BD`/`0x0BE`, `0x043`, `0x0B2`, `0x0BB`).


D7 **`shaders.md` ↔ `asset-types.md`** — `shaders.md` 71-77 (jobs 23/24/25 with
load/release) ↔ `asset-types.md` 92-94; `shaders.md` 68-84 ↔
`asset-types.md` 129-185.

D8 **`frontend-pipeline.md` §4c ↔ `stu.md` §"The hero asset's own fields"** —
`frontend-pipeline.md` 310-330 ↔ `stu.md` 205-217: `m_0EDCE350` display string
(type `0x07C`), `m_64DC571F` one-byte playable marker, `m_heroLoadout`,
`GetCleanString` stripping, movement row through `m_gameplayEntity`. `stu.md`
already defers "measured values" to §4c.

D9 **`stu.md` ↔ `ow-tank-1to1.md`** — the "Hero health pools" row (line 38)
restates `stu.md` 218-252 (tokens 199/1736/221, Symmetra 100/100, Zenyatta
50/150) and adds only the verdict.

D10 **`effects.md` ↔ `owlib-comparison.md`** — 269-291 repeats `effects.md`
157-182 (five tags with no read site, `0x143610490`) and 183-204 (the ten-row
reference-vs-build size table: `ECMD` 32/24 … `ESHT` 32/8).

D11 **`sound.md` ↔ `owlib-comparison.md`** — §9 658-691 restates the metadata-only
verdict and the same `STUSound`/`m_soundBank` chain.

D12 **`replay.md` ↔ `owlib-comparison.md`** — §8 606-657 restates the verified
prefix, `prp` at the tail, and "payload not decoded".

Outside the named targets (no action this pass): the practice-range count string
also sits at `open-questions.md` 2263-2268, `rebuild-plan.md` 120-122 and
`docs/history/status-handoff-2026-11-17.md` 217-218; the `0x34`-kind effects
summary at `open-questions.md` 2922-2932 and `status-in-depth.md` 147.

## 3. Stale claims, both sides

S1 `casc.md` 2044 "…and the CASC suite is **30/30**"; `open-questions.md` 2564
repeats it; `casc-1to1.md` 22 says a third number ("twenty-seven CASC units").
Tree: `dev/verify_harness/units/` holds **35** descriptors with `suite: casc`,
and all 35 are `verified` in `dev/verify_harness/ledger.json`. Three counts, one
tree — 35 is the number.

S2 `casc-1to1.md` 66 "These are the only CASC functions for which the five-stage
word 'verified' is earned: the table's thirty-one rows plus the leaf" —
contradicted by `casc.md` 287-289 (`fn/CdnIndexPageSelectBatch` verified) and
2137-2139 (`fn/Memcmp` verified); both unit files exist
(`units/fn-CdnIndexPageSelectBatch.json`, `units/fn-Memcmp.json`), and
`fn/ClientStrlen` is a third omission. (`casc-1to1.md` is outside this group;
recorded because `casc.md` is the page that proves it stale.)

S3 `chunk-kinds.md` 185-199 asserts that `formats/maps.md`'s collision section
"and `ow-tank::collision`'s module comment" still call the 220-cell container
the collision chunk. Both are already corrected: `maps.md` 824-836 ("until
2026-11-02 this file called it the collision chunk") and
`crates/ow-tank/src/collision.rs:1-6`. The residue is three inner doc comments —
`collision.rs:44` "The collision chunk component's class hash", `:156` "The
collision chunk's cell container", `:214` "Read the collision chunk payload's".

S4 `chunk-kinds.md` 195 cites `docs/formats/brush-collision.md`'s "the cell
path"; the phrase does not occur there (headings: "The node, and what it
resolves to", "The brush records (read)", "The ring builder", "The tree → mesh
walk", "The face conversion", "The other route into the same ingest", "The
install side", "Checks").

S5 `systems-coverage.md` row 24 (line 45) "…unlocks, skin themes, loot boxes,
voice conversations and catalogs read where shipped" vs `content.md` 59 "The
catalog (`0x063`) parses zero of twenty readable assets."

S6 `systems-coverage.md` line 56 "UI implementation — the client uses imgui; not
a gameplay target" vs `frontend-pipeline.md` 21 ("The UI layer is CEF") and 29
("The front end is **not native UI**"). The imgui finding at
`frontend-pipeline.md` 55-61 is the **developer overlay** — a different object.

## 4. What a state summary would say (derived only from each page's own text)
`casc.md` — read: "Every claim here is checked against the retail install
(`2.25.0.1.154504`) and, where marked, against the client's own functions in
`Overwatch.exe`" (3-5); verified: "**The batch selection is verified
(2026-11-19).**" (287); open: "Still open: the batch wrappers
`0x1424b0e50`/`0x1424b0ef0` are read only at the expression level, and the
config-to-slot wiring is an inference" (2005-2007), "The CDN HTTP transport
itself is still a TACTLib port and has no real endpoint test" (2008-2010), "The
record byte's low seven bits are read as a class, not as a meaning"
(2027-2028). Next anchor: the CDN endpoint test, then the record byte's class.

`stu.md` — read: "Retail Overwatch 2 assets are version 2" (13-14) and
"**Read** from the current image: the model load dispatcher `0x141b5df70`…"
(183-184); implemented: "`ow-tank::mstu` exposes `parse_header` / `parse`"
(199-200), "Read and tested in `ow_tank::hero_select` +
`ow_tank::entity::MoverRow`" (213-214); open, verbatim from `## Gaps`
(268-277): "v1 STU has no real-data run", "The scalar node types that hold
combat numbers are not mapped; see `formats/weapons.md`", "instances stored as
top-level indices without a back-link are invisible to it", "Hero entity
coverage has not been re-counted through the bundle-aware asset path", "D.Va
declares no health pool on the hero entity". Next anchor: the combat-number
node types.

`effects.md` — read: the `EFCT` root and "the client's 0x34-entry kind table"
(17-41) plus the seven typed components (54-134); install: "the table is marked
**install**, not **read**" (151-153); open (217-229): the unnamed fields, "The
runtime record layout: only the payload side is read", the two array sub-chunk
consumers, `ECMP`/`ECSS`. Next anchor: the runtime record layout.

`lighting.md` — read: the manifest layout (7-30) and `ow-tank::lighting`
(31-37); install: "**27 of 323** registry manifests openable (296 are the
streamed-content wall), **0 parse failures**" (23-25); open (38-43): "What a
lighting chunk (`0x0BE`) holds — only the manifest is parsed", the meaning of
`unknown1..7`. Next anchor: a lighting chunk's own layout.

`asset-types.md` — read: "The type -> job half is fully readable from the file"
(33), "**The job id -> loader mapping is read.**" (55), the client's own names
(129-185); open: "job 4 (type `0x27`), whose registration stores its job id in a
way this read does not resolve" (122), "**Still open:** the type id of `SHADER
GROUP` and of `STU`" (175-184). Next anchor: job 4's registration.

`content.md` — read: "twenty-eight classes are named and pinned by a unit test"
(22); open (56-60): "The unlock reader has no real-data test", "The catalog
(`0x063`) parses zero of twenty readable assets". Next anchor: a real unlock
byte run.

Pages needing no new header: `renderer.md` (38-101), `materials.md` (17-56),
`engine.md` (7-9: "Everything here is evidence class **read** unless a line says
otherwise; the open list is at the end"), `frontend-pipeline.md` (7-19 answer,
369-378 verdicts, 430-442 queue), `sound.md` (3-5), `replay.md` (3-8),
`shaders.md` (3-8), `chunk-kinds.md` (1-13 thesis, 327-374 implemented,
375-424 open).

## 5. Cross-references into `docs/formats/` that do not resolve

Checked mechanically over every `docs/**/*.md` and `*.md`: **0** markdown links to
a missing file, **0** markdown links to a missing `#anchor` (8 anchor links exist
tree-wide, all resolve), **0** bare `` `formats/x.md` `` mentions of a missing file. Six naive-regex "misses" are C-style call prose
(`[obj+0x60](obj, body+0xe4)` at `character-controller.md` 992, 1159, 1165,
1246, `open-questions.md` 769, `history/modlog-2026-11.md` 1685) — not links.

Broken **prose** heading references (the real finding):

1. `"The cell path's consumer: open"` cited as a `formats/maps.md` heading in
   `docs/systems-coverage.md` 23, `docs/open-questions.md` 1399 and
   `docs/movement-plan.md` 243. The heading is now `### The pathing container's
   consumer: **open** (2026-11-02, census corrected)` at `maps.md` 1438.
2. `docs/formats/maps.md` 1222 cites `formats/domino.md` "The cell array's
   runtime form"; that text is a bold lead-in at `domino.md` 215, not a heading.
3. `docs/formats/chunk-kinds.md` 195 cites `formats/brush-collision.md`'s "the
   cell path" — absent (S4).
4. `docs/casc-1to1.md` 125 quotes `"Harness proof"` as a `casc.md` heading; it
   quotes text that has since been deleted, not a live reference — no action.

## 6. Ordered actions (minimal; every finding kept)

1. `materials.md` + `texture-1to1.md`: one owner per fact. `materials.md` keeps
   the client-side read (records, `FUN_141f1ca80`, unit table 676-707);
   `texture-1to1.md` keeps the not-1-to-1 edges. Replace `materials.md` 781-855
   texture bullets and 856-884 with pointers (D4) — ~90 duplicated lines, no
   finding lost.
2. `casc.md`: "30/30" → 35 (S1); add the 5-line state block (§4); put the dated
   tail 2011-2143 under one `## Recent reads (dated)` heading so 7-2030 stays a
   reference (D1/D2).
3. `systems-coverage.md`: delete "catalogs read where shipped" (row 24, S5) and
   line 56's "the client uses imgui" (S6) — two one-line fixes to the page the
   whole tree reads as state.
4. Fix the three `"The cell path's consumer: open"` citations (§5.1): cheapest
   is to add the old name in brackets to `maps.md` 1438 — one edit, three
   callers repaired.
5. `shaders.md` 68-90 → pointer to `asset-types.md` §1b/§1c (D7), keeping the
   `0x086`-is-job-0 finding.
6. `stu.md` 205-217 ↔ `frontend-pipeline.md` §4c (D8): field identities in
   `stu.md`, measured values and the viewer stage in `frontend-pipeline.md`,
   cross-linked both ways.
7. `chunk-kinds.md` 185-199: rewrite as history (S3) and drop the
   brush-collision citation (S4). The three `collision.rs` doc comments are a
   3-line code fix for a later pass, not a doc edit.
8. `effects.md`: keep 157-204 as owner; replace the `owlib-comparison.md`
   269-291 table with a pointer (D10).
9. `casc-1to1.md` §A: add `fn/Memcmp`, `fn/CdnIndexPageSelectBatch`,
   `fn/ClientStrlen`; fix "twenty-seven" (S1/S2). Outside this group, but it is
   the CASC verdict ledger.
10. One-liners: `lighting.md` and `engine.md` `## Verification` blocks (both name
    existing tests); `renderer.md` 1264-1272 → pointer to `Current state` (D3);
    `sound.md` count wording; `domino.md` 215 bold → heading (§5.2).
