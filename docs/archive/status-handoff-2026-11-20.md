# STATUS-HANDOFF archive - moved at the 2026-11-12 session

Everything `STATUS-handoff.md` stopped carrying at that rotation, moved
verbatim: nine session narratives (2026-11-10 .. 2026-11-12), the 2026-11-19
session with its measurement tables, the assignment that drove it, the measured
collision state, the five walls, the "measured, not fixed" notes, the 33-entry
candidate list, and the copy of the playbook method.

Nothing here is updated: the numbers are what the sessions measured, and a
correction is a new entry in `MODLOG.md`, not an edit here. The live state is
`docs/systems-coverage.md`, the queue is `docs/open-questions.md`, and the
handoff is `STATUS-handoff.md`.

The prose arrived verbatim, including its links: they are written from the
repository root, because they were written in `STATUS-handoff.md`. It was
condensed on 2026-11-21 - see the note below.

**Thinned on doc passes 2-3 (no new claim).** The nine session narratives are
gone; every measurement table, the per-unit results, the five-walls state, the
"measured, not fixed" notes, the candidate list and the method are kept as they
were measured. Session facts that appear nowhere else survive as one line each.

## What the sessions built (one line each; detail in `MODLOG.md`)

- `dev/fn.py` ended the "find then read" problem: `read <addr>` returns name, role, the
  unit and verdict, every `docs/` mention, true extent, image-wide callers/callees and the
  disassembly in ~0.4 s, with no Ghidra session and no built corpus range (it also reads
  bodies the unwind table misses, e.g. `MrnmFixup` `0x141b893e0`). Subcommands: `find`
  (chunk tag or `type:0x0b3`), `scope <addr>`, `jobs`, `jobs --crate ow-tank`, `names`,
  `surface ow-tank`. The whole-image index is 119,802 functions, 1.87M call edges, 35,835
  slot dispatches; `imm_scan.py` is broken offline (wants an `<image>.json` side file).
- Item 19 (job id -> loader) is answered: `0x141fd89f0` fills a job slot, its callers are
  the registrations, and the descriptor holds the job id at `+8`, the **load** callback at
  `+0x48` and the **release** at `+0x78`. 32 of 33 jobs resolved; `ow-tank` cites the
  loaders of jobs 1, 15, 28 and 31 only. `dev/fn.py names` decodes 37 client asset names
  (`MODEL` `0x00C`, `MODELVERTEXDATA` `0x161`, `FRACTURABLE` `0x112`, `SKELETON` `0x007`,
  `MATERIAL` `0x014`, `MATERIAL DATA` `0x0B3`, `TXTR` `0x0F1`, `TXTR_PAYLOAD` `0x04D`,
  `SHADER REFLECTION DATA` `0x040`, `SHADER CODE` `0x087`, `MAPDATA` `0x002`, `SOUNDBANK`
  `0x043`, `VOICEWEMFILE` `0x0B2`, `SOUNDWEMFILE` `0x0BB`); `SHADER GROUP` and `STU` have
  no resolved type id. `dev/fn.py surface ow-tank` reported **86** named client functions
  reachable from what the crate cites but not anchored by it (`ow-tank-1to1.md` section F).
- One full read-and-implement cycle: `MapChunkHeaderFixup` (`0x142e49360`, 61 bytes) -
  three self-relative RVAs (`+0x00`, `+0x08`, `+0x18`) become pointers, a stored zero
  stays zero, `+0x10` untouched, decided branchlessly with a `cmove`. Implemented as
  `chunkkind::fixup_header_in_place`, proved by `fn/MapChunkHeaderFixup` (160 cases, 4/4
  mutants; coverage finds 0 of 0 sites because of the `cmove`), install check pins `0x20`,
  `0x862720`, `0x862878`.
- `fn/MeshShapeFill` (`0x142cae540`, 89 bytes) is the only writer of the 0x4c-byte shape
  record the query consumes: `ow_tank::mesh_shape::shape_record` is that expression dword
  for dword (96 cases, 8/8 mutants). Its five callers: `0x140c264b0`, `0x142077580`,
  `0x14209fc90`, `0x14210bac0` and `ShapeEntryFromDescriptor` `0x142cb7f10`.
- `dev/crate_coverage.py` counted only the `0x14…` address form, so the `FUN_…` form a
  human writes was invisible (16 of `ow-tank`'s citations, 13 of `ow-casc`'s). Fixed:
  `ow-tank` 254 cited addresses (was 238), `ow-casc` 212 (was 199).
- `BuildBvh`'s three callers are not three functions: `0x142cca7d9` is a fragment of
  `ColliderFaceAppend` (`0x142cca460`) and the other two are interior points of its own
  recursion. One external caller, reachable: `0x142137480 -> 0x14213bbc0 -> 0x14213a510
  -> 0x14213acf0`, and `0x14213c440 GeometryBuild -> 0x142cf2010 MeshToColliderFaces ->
  0x142ccc120 ColliderMeshEmit -> 0x142cca460 -> 0x142ccb1b0 BuildBvh` (`fn/BuildBvh`).
  Round 5's conclusion stands - the chunk's sectors are not a producer of Domino shapes.

## Measurement tables

**The collision worlds, measured** (`--walk-test --collision level|models|both`,
sphere proxy):

| world | shapes | forward | drift | strafe | grounded |
|---|---|---|---|---|---|
| the level collider | 1 | 5.500 m | 0.000 | 4.540 m | yes |
| the per-model holder meshes | 3,017 | 5.493 m | 0.005 | **5.500 m** | **no** |
| both (what the client has) | 3,018 | 5.190 m | 0.460 | 2.030 m | yes |

**The same, after the capsule (2026-11-12):**

| world | forward (sphere) | forward (capsule) | drift | strafe (sphere) | strafe (capsule) |
|---|---|---|---|---|---|
| the level collider only | 5.500 m | **5.500 m** | 0.000 m | 4.540 m | 4.519 m |
| the per-model holder meshes | 5.493 m | 4.978 m | 0.764 m | 5.500 m | 5.500 m |
| both - what the client has | 5.190 m | 4.999 m | 0.628 m | 2.030 m | 1.902 m |

The capsule is `0.15` m wider than the proxy, so it meets coarse holders the proxy
passed and stops a little earlier at the room's wall. The shape is the client's;
the *response* is what is missing. `crates/ow-client/tests/walk_real.rs` pins all
four rows - including the broken "both" row - so the gap cannot be forgotten.

**The walk's two missing values:**

| what | where it lives | why the walk cannot have it yet |
|---|---|---|
| the push limit | the mover's body `+0x628` (a state-modifier parameter from the install) times the frame duration | the walk's body copy leaves it at zero, so the step stage cannot push and the body ends 1.5 cm inside the surface after four rounds |
| the round cap | `step_state[0x94]`, a runtime field of the character's collision state | it bounds how far a slide goes in one frame |
| the narrowphase's own answer for a shape already inside | `0x142cfc090` | the leaf's flags let the body through a wall on the second round |

**The collision resolve's bodies:**

| body | address | what it does |
|---|---|---|
| `MoverAdvance` | `0x140ca7f30` | builds the sweep block: displacement, duration, push limit, epsilon `0.005`, cap `min(step_state[0x94], body+0x1a88)` |
| `RunCharacterControllerSweep` | `0x142cbcee0` | copies that block into the solver's, shifting the tail by `0x10` |
| `CollisionSolver` | `0x142cf3f80` | the character path: pair build, pair walk, fixed point |
| the step stage | `0x142cf5020` | a **call-free leaf**: pushes the *target* out of the contact planes |
| `CharacterPositionResolve` | `0x142cd5270` | the handle decode and the delegation |
| `CharacterBodyUpdate` | `0x142cd4610` | the motion scaled by the smallest contact factor |
| the capsule narrowphase | `0x142cfc090` | the contact's factor: the GJK's swept extension |

The resolve needs the runtime's body records and its contact collection
(`0x142cc5600` and the triangle fold), and the pair build (`0x142cd4d90`) needs the
world's fixture list and the handle encoding. The shape stage is done.
`ShapePoolAlloc` (`0x142cb00c0`) is read and unimplemented - the free-list pop
(head at `pool+0x14`, link at `entry+0xA0`, used count `pool+0x08`, high-water
`pool+0x10`, stride `0xC0`, grow `cap/2 + cap` with a minimum of 2); its grow
branch is unreachable offline (the allocator's heap vtable is null in the image),
so a unit would prove the pop only.

**Suite wall time (2026-11-11 fix):**

| suite | before | after |
|---|---:|---:|
| `ow-casc` `index_find_real` | 1154 s | 1.5 s |
| `ow-scene` `skin_pose_gate` | 428 s | 4.4 s |
| `ow-tank` `effect_real` | 213 s | 4.0 s |
| `ow-scene` `practice_launch` | 186 s | 5.2 s |
| `ow-scene` `hero_draws` | 159 s | 2.8 s |
| `ow-tank` `hero_pick_real` | 152 s | 2.8 s |
| `ow-tank` `brush_real` | 134 s | 2.7 s |

**Mutation-stage wall time** (harness `batch.py`: all mutants of a unit are arms of
one dispatch under `OW_MUTANT_INDEX`, so the crate compiles once; a compiler error
is attributed to its arm and anything unattributable falls back to one build per
mutant): `fn/OrthonormalizeCameraBasis-cargo` 23.2 s -> 6.6 s,
`fn/BuildMoverPhysicsCommand` 17.2 s -> 5.8 s, `fn/Md5Final` 17.0 s -> 7.5 s, same
verdicts; each stage's wall time is now printed.

**Harness v7** (same five stages, same corpus, same gates; see
`dev/verify_harness/PERFORMANCE.md`'s 2026-11 section): `all`/`casc` replay a ledger
entry whose every bound digest still matches (`--force` re-proves, a named unit always
re-runs), units run in a thread pool (`--unit-jobs`), mutant build slots are a knob
(`--slots`). First run after v7 re-proves everything once (entries carried version 6).
`cli.py all` was 45 minutes before; at 2026-11-11 it measured **222 s, 106 of 108 units
verified**; `cli.py casc` **35/35**.

**xtask**: the pool builds every binary once and runs `min(4, cpus)` at a time
(`--test-jobs`); `-p`/`--package` and `--skip` scope a run and print what they left
out, and unscoped `cargo xtask verify` is still the definition of done. The 19-minute
`index_find_real` floor is untouched (a perf change, not a port).

## The previous session (2026-11-19): four more units, four walls closed

| unit | address | result |
|---|---|---|
| `fn/ConfigKeyEntryParse` | `0x1424cebd0` (481 B) | 87.5% both-edge (14/16 of 21 sites, 5 dead edges), 11/11 mutants + 1 declared equivalent |
| `fn/DynamicIndexResolveRange` | `0x1425115d0` (291 B) | 100% (7/7), 5/5 |
| `fn/PageSlotFind` | `0x1424fa440` (247 B) | 100% (12/12), 12/12 |
| `fn/CdnIndexPageSelectBatch` | `0x1424da910` (660 B) | 100% both-edge (18/18 of 20 sites, 2 dead), 11/12 mutants |
| `fn/Memcmp` | `0x142efecf0` (199 B) | 100% (17/17), 6/6 |

`cli.py casc` is **31/31 verified**, re-proved end to end under harness v7; adding
`fn/Memcmp` gives **99 verified of 104 units** (99 of 100 distinct addresses), with the
same five non-verified ones. `crate_coverage.py ow-casc`: **29 verified / 29 `entry`
without a unit / 84 interior / 9 code / 3 data** over 154 cited addresses.

### The units that are not verified (2026-11-10: three, not five)

| unit | why |
|---|---|
| `fn/MeshSweep` | 61.1% branch coverage, below its gate |
| `fn/OrthonormalizeCameraBasis-state` | missing guest-pointer probe arm (reports `divergent`) |
| `fn/MoverAdvance` | declared scaffold (`"scaffold": true`), reported SKIP |

`fn/AnimTimeWrap` and `fn/CurveKeySampleDual` left this list on 2026-11-10: the
local `gcc` compiles the tier-1 C candidates again and both verify.
`fn/CurveKeySampleDual` needed two reads (the search's back edge wants a 128-key
track; the linear scan's entry test has two dead edges, declared in
`options.unreachableBranches`).

## The five walls (already read, already documented - do not re-read)

**Walls 2, 4 and 5 are closed (2026-11-19); walls 1 and 3 stand.** Each closed one
failed only on a path that can be declared a gap: the vector grow (2), the
single-pass rewrite missing from `pagecache.rs` (4), and a "marshalling job" that
turned out to be four flat fields (5).

1. `BlteFrameHeaderParse` `0x1424a90e0` - chunk table allocated via three IAT calls
   (`0x1424a92a4`, `0x1424a9301`, `0x1424a936c` -> import slot `0x143aafdc9`;
   type-`0x10` extras via `0x143aafdd0`). Oracle maps no heap. **stands.**
2. `ConfigKeyEntryParse` `0x1424cebd0` - grows its vector through an allocator
   vtable (`[rax+0x10]` at `0x1424cec83`; free at `0x1424cecaf`). It does call the
   verified `ParseHexKeyId` (`0x14248f040`). **closed 2026-11-19.**
3. `PageCacheInvalidateAll` `0x1424fab50`, `PageCacheInvalidateRange` `0x1424fabd0`,
   `PageCacheClose` `0x1424f9eb0`, `PageCacheInit` `0x1424f8790` - execute the
   client mutex `0x142694c20`/`0x142694c50` inside the window. **stands.**
4. `PageSlotFind` `0x1424fa440` - lock-free, but the client does the key-hit test
   and the LRU-victim choice in **one** pass that returns the chosen slot, touches
   it and writes a `failed` flag; the crate split it into `PageCache::find` +
   `PageCache::claim`. Closed by shipping the single pass as `pagecache::slot_find`.
5. `DynamicIndexResolveRange` `0x1425115d0` - operates on the whole segment object;
   the crate's `IndexSegment::resolve_range` builds the key state itself. Closed as
   a four-flat-field marshalling job.

Plus the already-declared: `CdnIndexPageResident` `0x1424da590` (HTTP range read in
streamed mode) and `PageReadPlan` `0x1424faa20` (container lock).

## Measured, not fixed (2026-11-19; xtask note 2026-11-19)

- `crates/ow-casc/tests/index_find_real.rs::find_range_and_duplicate_choice_match_the_install`
  takes **1154 s (19 min) and passes**: it walks every install key group and calls
  `Store::location_of` + `Store::resolve_range` twice per group, and each call
  rebuilds the segment's whole 18-byte entry buffer (`SegmentEntries::key_state`) and
  a fresh `KeyState`, so a 1.1M-key install means tens of GB of copying. Since the
  xtask pool it sets the gate's floor instead of being paid on top of other suites.
  Not a failure, pre-existing, and not fixed: the honest fix is a `key_state`-free
  resolve path, a perf change rather than a port.
- The `ow-tank` install tests (`component_payload_sizes_match_the_client`,
  `effect_assets_parse_and_every_component_keeps_the_clients_widths`,
  `a_model_carries_no_brush_container_chunk`) are the same shape; they now run
  concurrently and every binary's duration shows in the gate log.

*[The next section of the original page - "Next: work in batches, not one unit at a
time" - stayed live and is not archived here; it is in `STATUS-handoff.md`.]*

## The candidate list (33 entries)

From `python dev/crate_coverage.py ow-casc --top 100`, the `entry` rows not yet
verified. Addresses are **exe-frame** (image base `0x140000000`).

| addr | name | impl file | state |
|---|---|---|---|
| 0x14269ab80 | HexPairDecode | install | **DONE** |
| 0x1424aec30 | BuildInfoSelectRow | install | **DONE** (real extent runs to `0x1424aed7b`+) |
| 0x14248f2a0 | BuildInfoLoadFromInstall | install | path building; likely FS/vtable-dependent; verify |
| 0x1424c1030 | - | install | chained fragment (0x890 stack frame); verify extent |
| 0x142498a70 | EncodingEspecStringIndex | encoding | **DONE** (vector grow is the declared gap) |
| 0x1424d1c60 | EncodingSectionsRead | encoding | read |
| 0x1424d1b40 | EncodingHeaderRead | encoding | 281 B; read |
| 0x1425208d0 | DynamicIndexNormalizeIntervals | index | **DONE** |
| 0x142520700 | DynamicIndexAppendInterval | index | **DONE** (capacity grow is the declared gap) |
| 0x142520590 | DynamicIndexEntrySink | index | **DONE** |
| 0x1425209a0 | DynamicIndexDecodeEntries | index | **DONE** |
| 0x14250fcf0 | DynamicIndexSegmentParse | index | 1240 B; read |
| 0x1425111a0 | DynamicIndexFindEntry | index | **DONE** |
| 0x142501b40 | DynamicKeyStateLookup | index | 0x13e; read |
| 0x14250e400 | DynamicIndexSegmentOpen | index | 0x5c; read |
| 0x14250c8f0 | DynamicContainerOpenArchive | cdn | 0x1e4; read |
| 0x1424f9bf0 | PageSlotPublish | pagecache | 0xe; tiny |
| 0x1424a6df0 | - | pagecache | 0xc; trampoline (`lea r8,[rcx+0x58]`+…) |
| 0x1424a7d70 | - | pagecache | 0x33; read |
| 0x1424d6e50 | BlteBlockReadLz4 | blte | calls external LZ4; likely open |
| 0x1424a90e0 | BlteFrameHeaderParse | blte | **wall 1** |
| 0x1424cebd0 | ConfigKeyEntryParse | install | wall 2, closed |
| 0x1424da590 | CdnIndexPageResident | container | **open** (HTTP) |
| 0x1424fab50 | PageCacheInvalidateAll | pagecache | **wall 3** |
| 0x1424fabd0 | PageCacheInvalidateRange | pagecache | **wall 3** |
| 0x1424f9eb0 | PageCacheClose | pagecache | **wall 3** |
| 0x1424f8790 | PageCacheInit | pagecache | **wall 3** |
| 0x1424fa440 | PageSlotFind | pagecache | wall 4, closed |
| 0x1425115d0 | DynamicIndexResolveRange | index | wall 5, closed |
| 0x1424faa20 | PageReadPlan | pagecache | **open** (container lock) |
| 0x1424fb1c0 | PageCacheRead | pagecache | read |
| 0x1424fa540 | PageLoad | pagecache | read |
| 0x1424fbf00 | ContainerReaderInit | pagecache | read |
| 0x1424fcd20 | DynamicContainerReadPage | pagecache/cdn | read |
| 0x1424f48d0 | DynamicContainerRead | cdn | read |
| 0x1424ccc00 | BuildConfigParse | install | 6784 B, 256 call sites - the big one; last |

The ordering hint from the queue tool (proved callees first, then smallest body):
`CdnIndexPageResident`, `BlteFrameHeaderParse`, `ConfigKeyEntryParse`,
`DynamicIndexSegmentParse`, `EncodingHeaderRead`, `DynamicIndexAppendInterval`,
`DynamicIndexDecodeEntries`, `BuildConfigParse`, then the small leaves.

## Method (from `docs/port-playbook.md`)

For each function:
1. **Read** it: `python dev/fn_extent.py <addr>` (`.pdata` extent + chains),
   `python dev/rd.py <start> <end>` (capstone), and the merged Ghidra decompile via
   `dev/ghidra_run`. Follow the machine, not the C. **Chained fragments matter**:
   several `.pdata` extents are tiny because the real body lives further down
   (e.g. `0x1424aec30` runs to `0x1424aed7b`+).
2. **Transcribe** into the crate file named above, operation for operation: same
   widths, wrapping arithmetic, byte views for structures, floats as raw bits. If a
   callee is outside the system (allocator, CRT, HTTP, mutex), declare it an open
   stage with the address - never a plausible default.
3. **Wire the probe**: one match arm per entry in
   `crates/ow-casc/src/bin/verify_probe.rs`, and register in
   `dev/verify_harness/candidate_rust.py` (`ENTRY_SOURCES` = files the ledger binds,
   `ENTRY_MUTATION` = the symbol mutants edit).
4. **Fixture** `dev/verify_harness/<name>_fixture.py` with `make_args(i)`: declared
   cases first (`i < len(SPECIALS)`) sitting exactly on branches and constants, then
   deterministic generation. Pointers are arena offsets; lengths/counts must stay
   tied to buffers (the client has no bounds checks).
5. **Unit** `dev/verify_harness/units/fn-<Name>.json`. Addresses are **v2b** (the v2b
   frame base plus the RVA; the delta is stated at the top of
   `dev/verify_harness/runner.py`); the exception - a function dereferencing an
   absolute pointer baked into image data - uses
   `{"address": {"exe": "0x14…"}, "base": "0x140000000"}` (see
   `fn/ParseBoolString`). `coverageWindow` = the function's own byte extent.
   `allowedImageReads` lists every image address the code reads.
6. **Run** `python dev/verify_harness/cli.py fn/<Name>`.

## Tokens dropped with the narrative

Kept here so they stay greppable; the sentences that carried them are in git
history (`git log -p -- docs/archive/status-handoff-2026-11-20.md`).

`0x140b90a80`, `0x140b90a92`, `0x140b90b70`, `0x140b90b82`, `0x141b88e50`, `0x1421c14f0`, `0x142cc5b40`, `0x142cc5b60`, `0x142cc5b80`, `0x142cc5ba0`, `0x142cf49f0`, `0x142e4939d`
