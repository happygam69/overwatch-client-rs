# Status in depth (archived 2026-11-12)

The long-form status that used to open the README, moved out of `docs/` when
the per-system ledger became the one owner of the state. It duplicates
`docs/systems-coverage.md` and its numbers are frozen at its snapshot; it is kept
because a snapshot is a record, not a page to maintain.

The one mechanical change: three relative links were re-pointed one
directory up, because the file now sits in `docs/history/`.

**Thinned on doc passes 2-3 (no new claim).** The prose that duplicated
`systems-coverage.md` is gone. What is kept is the address roster - the verified
movement and collision units with their addresses - plus the measured counts and
the open list in one paragraph each.

## Working today (measured at the snapshot)

The client launches the real practice range - header `0x0790000000000688`, the first
variation whose paired mode is exactly `Practice Range`, scene map
`0x080000000f69002e` - and requests and opens **34/34 chunks**, walking **1,358
placeables** (229 model-group + 550 entity references) and placing **2,449 model
instances** from 304 groups. The character walks on the map's own level collider
(`MAP_CHUNK_COLLISION`: **203,999 vertices, 236,957 BVH nodes, 343,474 triangles**, world
coordinates, `ow-tank::collision_level`) swept by the verified type-3 mesh leaf under the
read per-frame velocity law; the per-model blocking volumes are not in the walk world
(their consumer is a query, and adding them was measured to drift and climb). Walls stop
the walk: the slide cannot climb steeper than 45.6 degrees and the floor snap only ever
lowers the body (`--walk-test`, `--wall-audit`). Jump works (`ow_sim::jump`) and so does
the arc (`ow_sim::air`: `-17.5 m/s^2` from the read gravity scale `1.75`); the **ground**
vector resolve through the `body+0x960` record table is open. The placeable transform is
read (slot `0x142003720` -> `0x142000620`), so the offline probe places all **3,017**
model-group instances and the client's own query returns the same answer record byte for
byte. The fan solver is implemented (`ow-sim::fan`) but its evaluator `0x1420328c0` is
open, so no wish is produced; its five per-type primitives are open.

## The address roster

Differential units against the client's bytes:

| unit | address |
|---|---|
| `fn/MoverRampVector` | `0x140ca75b0` |
| `fn/MoverRampScalar` | `0x140ca75f0` |
| `fn/MoverRampScalarOffset` | `0x140ca7570` |
| `fn/BuildMoverPhysicsCommand` | `0x140cb74a0` |
| `fn/MoverWishSpring` | `0x140cc0dc0` |
| `fn/MoverWishForward` | `0x140cb5510` |
| `fn/MoverWishInverse` | `0x140cb5350` |
| `fn/MoverWishCopy` | `0x140ca7700` |
| `fn/StateTransform` | `0x140cb83b0` + `FUN_140c71e10` |
| `fn/MoverStateVector` | `0x140ca5c50` |
| `fn/DefaultMoverSettings` | `0x1405a87d0` |
| `fn/ApplyMoverSettings` | `0x140c862e0` |
| `fn/ApplyStateModifiers` | `0x140cbcbe0` |
| `fn/MoverGate` | `0x140ca7d80` |
| `fn/CharacterPosition` | `0x142cd4ff0` |
| `fn/RigidPosition` | `0x142cb4770` |
| `fn/VariantPosition` | `0x142cf5630` |
| `fn/WorldPosition` | `0x142cbcec0` |
| `fn/MoveCharacterController` | `0x142cd4bc0` |
| `fn/ApplyCharacterControllerMove` | `0x142cd5370` |
| `fn/SetCharacterControllerVelocity` | `0x142cbd1b0` |
| `fn/ShapeSphere` (shape-bound leaf) | `0x142ccd410` |
| `fn/ShapeCapsule` (shape-bound leaf) | `0x142ccd380` |
| `fn/ShapeBox` (shape-bound leaf) | `0x142ccf460` |
| `fn/ShapePoints` (shape-bound leaf) | `0x142cd3720` |
| `fn/ShapeDispatch` (dispatcher) | `0x142cb9030` |
| `fn/MoveCharacterControllerShape` (shape-list walk) | `0x142cd4bc0` shape path |
| `fn/CollisionSweepBounds` (sweep bounds) | `0x142cd5540` |
| `fn/CollisionSphere` (type-0 analytic) | `0x142ccdf40` |
| `fn/CollisionShapeFilter` (layer filter) | `0x142cbb350` |
| `fn/CollisionCapsule` (type-1) | `0x142ccd7b0` |
| `fn/MeshSweep` (type-3 mesh) | `0x142caed30` |
| `fn/BoxTriangleOverlap` (mesh gather's accept) | `0x142cd58a0` |
| `fn/MeshGather` (box-BVH gather) | `0x142caea70` |
| `fn/ClosestPointGjk` (closest-point solver) | `0x142cc9460` |
| `fn/MapChunkCellBytesFixup` (17-pointer cell fixup) | `0x141ff51a0` |

The chunk's container (220 cells, 17 arrays each) is parsed and pinned on the
install (`ow-tank::collision`, `collision_cells_real`). What the units prove, in
one line: the wish spring's input copy, the `+0x10fc`/`+0x1100` spring and the
1/1024 quantiser; the 4x4 column-major transform including the `rcpps` + Newton
step; the wrappers against a synthetic state record; the record lookup in Rust;
the default constructor and the movement-asset apply; the 37-kind evaluator; the
movement predicate; both handle kinds resolved to their positions, the character
velocity on the no-shape path, the four shape bounds plus the type-0/1/2/4
dispatch, and the shape list on the contact-id `-1` path. The live per-frame law is
`ow-sim::frame`: both update paths publish `state_transform(wish) +
ramp_vector(body)` to the controller, and the two `ADDPS` operand orders are
pinned. With the range's collision assembled from its own model meshes, this law
**is** the live walk in `ow-client`.

## Open at this snapshot

- The producer of the level-load GUID lists (the client has no mode→variation
  selector; the map arrives as type-`0x002` GUIDs, so the practice-range launch is
  a viewer default, not a claim that a client caller is read), the streaming
  policy, the client's producer of the bundle directory.
- The wish producer's binding (`FUN_140654730`/`FUN_140cb86c0`), the live service
  object, the state-record transform, the Domino velocity dispatch, the character
  sweep's Domino aftermath, the movement asset (speed, jump, gravity), the player
  spawn selector, and the hero pick's binding (runtime variable 940) with the spawn
  write that consumes it.
- The per-frame camera look, the FP retarget, the Pose2d VM, the weapon fire loop,
  damage application, and the client material application (55 placeholder draws
  remain diagnostics).

**Data-side reads:** CASC/BLTE, the CDN index footer, page layout, page selection
and per-page read, the install-wide chunk-mode byte census, STU v2, entities and
health pools, the model chunk table and its version gate, `MDLC`'s material list,
`MRNM`'s descriptor layer (fixup, runtime size and runtime-block load are three
differential units), `MSTU`'s header, skeleton and clip decoding (the `mskl` Lookup
is the mesh slot → bone map: proven on all 7,328 skinned install models, with the
client's own table sizes read from `MsklTableBuild`; the join's client consumer and
the 454 models with a second blend-index set stay open), weapon graphs, map chunks,
effect chunks (the `EFCT` root, the client's 0x34-entry kind table at `0x143610490`
and the per-tag component layouts the builder `FUN_142e4a780` copies; the
reference's effect structs are pre-2.x and every one of them is short), and the
bundle-aware material/texture chain (the texture format switch, descriptor builder
and descriptor size walk are differential-verified against the current image;
R16_UNORM keeps its exact words and uploads as `R16Unorm` where the adapter exposes
`TEXTURE_FORMAT_16BIT_NORM`). All 305 map headers are readable: 42 from the encoded
store and 263 from bundles, as the client reads them. The model *vertex-element
decode* and mesh assembly are the viewer's own reading; they are listed as open,
not as client behaviour.

The rebuild order is [`rebuild-plan.md`](../roadmap.md).

## Tokens dropped with the narrative

Kept here so they stay greppable; the sentences that carried them are in git
history (`git log -p -- docs/archive/status-in-depth-2026-11-12.md`).

`0x14212db80`
