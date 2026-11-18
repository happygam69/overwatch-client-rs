# STATUS-HANDOFF archive - rotated 2026-11-17

Two blocks moved verbatim out of `STATUS-handoff.md` when the page was cut back
to the live state:

- the older half of "Current state" - the collision, brush and chunk narrative,
  which `docs/movement-plan.md` and `docs/formats/` now carry as tables and pages;
- "Exact today", the per-unit evidence ledger (test counts and coverage per
  differential unit).

Live replacements: `docs/systems-coverage.md` is the per-system state, and
`docs/open-questions.md` is the queue. This file is cold storage - its numbers are
as of 2026-11-17 and are not updated.

The prose arrived verbatim; the one mechanical change then was that a relative link
inside the moved text was re-pointed one directory up, because the file now sits in
`docs/history/`. It was condensed to the ledger on 2026-11-21 - see the note below.

**Thinned on doc passes 2-3 (no new claim).** The per-unit evidence ledger is kept
in full, now as tables; the collision, brush and chunk narrative is cut to its
conclusions (one line each, with the address) because `docs/formats/` and
`systems-coverage.md` carry the detail. Nothing measured was dropped.

## Exact today

### Movement and collision units (cases / branch coverage / mutants)

| unit | address | cases | coverage | mutants |
|---|---|---:|---|---|
| `fn/MoverRampVector` | `0x140ca75b0` | 264 | 100% | - |
| `fn/MoverRampScalar` | `0x140ca75f0` | - | - | - |
| `fn/MoverRampScalarOffset` | `0x140ca7570` | - | - | - |
| `fn/BuildMoverPhysicsCommand` | `0x140cb74a0` | - | - | - |
| `fn/MoverWishSpring` | `0x140cc0dc0` | 264 | 90% | 12/12 |
| `fn/MoverWishForward` | `0x140cb5510` | 264 | 100% | 5/5 |
| `fn/MoverWishInverse` | `0x140cb5350` | 264 | 100% | 5/5 |
| `fn/MoverWishCopy` | `0x140ca7700` | 264 | 100% | 5/5 |
| `fn/StateTransform` | `0x140cb83b0` + `FUN_140c71e10` | 264 | 20%, mismatch path declared | 11/12 |
| `fn/MoverStateVector` | `0x140ca5c50` | 264 | 100% | 5/5 |
| `fn/DefaultMoverSettings` | `0x1405a87d0` | 264 | - | 4/4 |
| `fn/ApplyMoverSettings` | `0x140c862e0` | 264 | 33%, vector grow + `+0x298` declared | 11/12 |
| `fn/ApplyStateModifiers` | `0x140cbcbe0` | 336 | 76.5% | 12/12 |
| `fn/MoverGate` | `0x140ca7d80` | 126 | 90.9% | 7/8 |
| `fn/CharacterPosition` | `0x142cd4ff0` | 264 | 100% | 4/5 |
| `fn/RigidPosition` | `0x142cb4770` | 264 | 100% | 4/5 |
| `fn/VariantPosition` | `0x142cf5630` | 264 | 100% | 4/4 |
| `fn/WorldPosition` | `0x142cbcec0` | 264 | 100% of the wrapper branch | 1/1 |
| `fn/MoveCharacterController` | `0x142cd4bc0` | 36 | 100% of the no-shape branches | 10/10 |
| `fn/ApplyCharacterControllerMove` | `0x142cd5370` | 19 | 100% | 8/10 |
| `fn/SetCharacterControllerVelocity` | `0x142cbd1b0` | 12 | 100% of the wrapper branch | 7/7 |
| `fn/ShapeSphere` | `0x142ccd410` | - | - | - |
| `fn/ShapeCapsule` | `0x142ccd380` | - | - | - |
| `fn/ShapeBox` | `0x142ccf460` | - | - | - |
| `fn/ShapePoints` | `0x142cd3720` | - | - | - |
| `fn/ShapeDispatch` | `0x142cb9030` | 4 | 75%, type-3 edge open | 10/10 |
| `fn/MoveCharacterControllerShape` | `0x142cd4bc0` (shape path) | 9 | 83.3%, contact-event edge open | 8/10 |
| `fn/CollisionSweepBounds` | `0x142cd5540` | 328 | 100% of 3 reachable sites | 11/11 |
| `fn/CollisionSphere` | `0x142ccdf40` | 328 | 88.9%, support-point path declared | 12/12 |
| `fn/CollisionShapeFilter` | `0x142cbb350` | 328 | 100% | 12/12 |
| `fn/CollisionCapsule` | `0x142ccd7b0` | 328 | 94.4%, support-point path declared | 12/12 |
| `fn/MeshSweep` | `0x142caed30` | 328 | 61.1%, support-point path declared | 12/12 |
| `fn/ClosestPointGjk` | `0x142cc9460` | 264 | 74.5% of swept sites (12 declared) | 12/12 |

What those units prove, in one line each: the wish spring's input copy, the
`+0x10fc`/`+0x1100` spring, both state-id branches and the 1/1024 quantiser; the
forward/inverse 4x4 column-major transform with the interior `RBX`/`RSP` harness
extension (`det = 39/256` in the inverse fixture, so the `rcpps` path runs); the
state lookup's gate, bitmap/rank/table index, entry decode and matrix copy; the 37-
kind evaluator; the `+0x690` record predicate; the world slot/variant dispatch,
both handle-position leaves, the no-shape controller move and the velocity wrapper;
the shape-bound leaves and the type-0/1/2/4 dispatcher; the collision sweep's
start/end/expansion stage (quaternion rotation, support-point transform and fold,
centre/half-extent split); the type-0 analytic narrowphase (inside test, local-frame
segment fold, ray/sphere solve, hit point and normal, fraction clamp); the query's
layer filter (whole return register, because the leaf leaves the second mask's high
byte in `EAX`); the type-1 capsule (line-against-segment closest approach, both
endpoint clamps, inside report, three sphere-leaf recursions); the **type-3 mesh**
narrowphase (BVH walk, both child pushes, AABB/swept-hull tests, triangle mask, the
per-triangle fast path `0x142cce430`, the `0xFF` index-run grouping with its
single-corner carry, the last-accepted-triangle rule, the published 0x44-byte hit,
both walk counters - `collide::mesh_sweep`); and the closest-point solver the mesh
and type-0/1 leaves hand support queries to, whose four-vertex body `0x142cc7740`
runs in the tetrahedron cases. The position units use the harness's `vec4` return
channel (XMM0 as 128 bits, lanes compared exactly). The modifier differential also
corrected the shared SSE NaN helpers: `minss`/`maxss` return the source on any NaN,
and `mulss`/`addss` prefer a quiet first source over a quiet second and over a
signaling NaN.

Still open on this path: the record's parent/pose paths, the settings vector-growth
path, the fan writer, the contact event (`0x142cf32d0`), the type-3 mesh rigid
velocity path and Domino. `ow-sim` is a workspace member, so the gate runs its
tests.

### Other verified units

- **CASC oracle:** eleven verified units, `cli.py casc` 10/10 at the time:
  `Salsa20Xor`, `Salsa20StateInit`, `Md5Transform`, `DynamicIndexHash`,
  `DynamicIndexKeyHash`, `EncodingHeaderParse`, `EncodingFindCKey`,
  `EncodingFindEKey`, `EncodingPageIndexSearch`, `CdnIndexFooterParse`. The oracle
  found and fixed the zero-length and trailing-twelve-byte index-hash defects.
- **Build-154504 manifest:** `CmfKey154504` (`0x142e48a20`) and `CmfIv154504`
  (`0x142e48700`) use the table at `0x1436100c0`, read from the installed
  `Overwatch.exe` at runtime; the encrypted manifest decrypts to 1,301,598
  GUID-sorted records. Both have differential units (364 synthetic cases each,
  every channel, all key and IV bytes); the coverage stage cannot measure the body
  (acknowledged gap, gate 0), so the row stays in `ow-tank-1to1.md` section B.
- **Bundle assets:** the CMF record byte's bit 7 selects the encoded store or a
  type-`0x09C` bundle; the entry lookup is `FUN_141fd5820`, implemented in
  `ow-tank::bundle` and verified as `fn/BundleLookup` (364 cases, 100% branch
  coverage, 12/12 mutants). All 305 type-`0x09F` map headers open: 42 from the
  store, 263 from bundles. The per-type directory **lookup** is
  `BundleDirectoryLookup` (`0x141fd5160`), `ow_tank::bundle::{Directory,
  directory_lookup, guid_type_key}`, verified as `fn/BundleDirectoryLookup` (364
  cases, 93.3% with one named guard gap); the directory's **producer** is open and
  the install scan in `BundleIndex` remains our own.
- **Texture parsing:** `fn/TextureFormatFamilyBpp` (`0x142e372b0`, 374 cases, 12/12),
  `fn/TextureDescriptor` (`0x142e2d900`, 364 cases, 12/12) and
  `fn/TextureDescriptorSizeWalk` (`0x142e2dbb0` over `0x142e37070`, 364 cases, 11/11
  with one declared equivalent mask widening), all at 100% branch coverage. The
  format dispatch table is `0x142e373d0..0x142e37491`; the size walk's is
  `0x142e37164..0x142e37189`. The descriptor unit compares the descriptor/flags
  prefix; bookkeeping past `+0x10` is outside it. BC6H, R16G16B16A16_FLOAT and
  R16_FLOAT decode to exact half words and upload as `Rgba16Float` (a documented
  viewer substitution for DXGI 95/96/10/54); R16_UNORM keeps its exact `u16` words
  and uploads as `R16Unorm` when the device has `TEXTURE_FORMAT_16BIT_NORM`, else
  the clamped 8-bit view. Live GPU upload/readback is not tested. UINT, the BC CPU
  decode and the sampler remain open.
- **Map resolver:** `ow-tank::mapresolve` follows a header's paired mode and
  variation arrays, the variation's type-`0x002` scene map, the map asset's stored
  chunk references and the 31 synthesised chunks. The practice range requests and
  opens 34/34 chunks: 1,358 placeables (229 model-group references, 550 entity
  references), bounds pinned bit-exact. The mode entry's `m_A9253C68` is a
  `STUIdentifier` (30 identifiers across the install), and the replay header's map
  GUID is proven to be a base map, not a scene map.
- **Client:** 229 distinct models, 2,449 model-group placements, 872 draws;
  materials report 289 looks, 594 entries, 120 decoded textures, 817 textured
  submesh draws, 55 placeholders, 148 flat fills and 3 no-sRGB entries.
- **Other verified client functions:** `AnimTimeWrap`, `BuildPerspectiveMatrix`,
  `InitProjectionDescriptor`, `OrthonormalizeCameraBasis` (stateful), `MapChunkGuid`
  (`fn/ChunkGuid`, the first `ow-tank` tier-2 unit), `fn/BundleLookup` (the second:
  100% coverage, 12/12 mutants) and `fn/BundleDirectoryLookup` (the third: 93.3%
  coverage with one named guard gap, 35/35 mutants killed).
  `CurveKeySampleDual` is inconclusive at 75% coverage; the two `ow-sim` units
  could not run while `ow-sim` was parked.

## Tokens dropped with the narrative

Kept here so they stay greppable; the sentences that carried them are in git
history (`git log -p -- docs/archive/status-handoff-2026-11-17.md`).

`0x100000000`, `0x14068f1aa`, `0x140ca7650`, `0x140cc079d`, `0x14201e790`, `0x14265fb90`, `0x142cae600`, `0x142ccad80`
