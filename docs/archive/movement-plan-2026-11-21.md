# Movement: the implementation plan for `ow-client`

What it will take to put a read, 1-to-1 movement step into the client. Every
address is a current-image address (`0x140000000` + RVA). The stage table is the
honest status; the plan is the order the remaining reads and the code have to
happen in.

**Thinned on doc passes 2-3 (no new claim).** The read per-frame pipeline and every
stage's verdict are kept; each stage's long evidence paragraph is cut to its state
plus the facts a later session needs. Detail lives in
`docs/formats/character-controller.md`.

## The read per-frame pipeline

The client's live path, in order. Each line is a read expression or a call with its
address; the arrows are the data flow.

```text
1. input            view object (vtable 0x142f87810, slot +0x250 = 0x140654530)
                    -> 0x140654730 writes the 0x14-byte usercmd at actor+0x1210
                       (yaw +0x04, pitch +0x06, buttons +0x0c, flags +0x10)
                    -> 0x140689930 (probable) -> 0x14068cf10 -> body+0xd0/+0xe0
                    -> body+0xf0 records / FUN_140cc1060 (fallback)

2. wish source      FUN_140cb63c0 / the input builder 0x140cba3d0
                    -> FUN_140cb86c0 (the fan solver)
                         seed  = dot(pos - M*wish, body+0xc0)
                                 (+ dot(query - (pos - ramp), dir) when the
                                  state id is not the sentinel)
                         speed = ((min(|body[0x1150].xyz|, max3(cap)) * 1.1)
                                  * (body[0xe8]*1e-6 * E)) floored by body[0x5cc]
                         radius = max(body[0x65c], 0.35) * body[0x5b8] - 0.015
                         three passes: 5-way at 72°, 5-way at 72°, N-way at 2π/N
                         each candidate tested by 0x1420328c0 -> 0x14203dae0
                         -> 0x142cc45a0 -> 0x142cbd510 (collision)
                         -> source+0x00 (wish), +0x40 (gate), u16 index

3. input object     input+0x60 = source+0x00, input+0x98 = source+0x40

4. wish spring      FUN_140cc0dc0: body+0x1140 = input+0x60 (gated), then the
                    +0x10fc/+0x1100 spring against +0x5c0/+0x5c4, the
                    +0x688/+0x68c clamps and the 1/1024 quantiser

5. state vector     FUN_140ca5c50: body+0x1140 through the state record's 4x4
                    (FUN_140cb5510); unchanged on the sentinel

6. ramp vector      FUN_140ca75b0: (minss(body[0x10ec], 1) * scale
                    + body[0x10fc]) * body[0xc0..0xcc]

7. publish          v = addps(state, ramp); SetCharacterControllerVelocity
                    ([body+0x1ad8], &v) -> 0x142cf5810 -> 0x142cd5370
                    -> 0x142cd4bc0: entry+0x10 = v, entry+0x00 = normalised
                    quat, record+0x190 = 1

8. world            the Domino step / broadphase refit consumes record+0x190
```

`MoverUpdateCommand` (`0x140cb5760`) is the second path: steps 5-7 with the
`ADDPS` operands swapped, gated on `input+0x4c != 0`. `MoverStateMachine`
(`0x140cbacc0`) stops at the physics command and never publishes.
`MoverAdvance` (`0x140ca7f30`) is only reachable from `MoverInvoker`
(`0x1407ffc50`), which has no code caller, so its integrator is not on the live
path.

**What the published value is.** `entry+0x10` is read back by `0x142cbcec0` ->
`0x142cf5630` (the value the fan calls "position"), and the fan's seed is
`dot(pos - M*wish, dir)`, so it treats `M*wish` as a **position**. The live path
publishes a position: the fan chooses a reachable target, the spring smooths it,
the state transform maps it to world space and the ramp adds the per-frame offset.
That is consistent with `MoverAdvance`'s dead path but **not proven by a consumer
read of the Domino step**, so it stays *read, not proven*: "position publish" (all
the evidence) versus "velocity publish" (the function's name).

## The blocking reads, in order

1. **The narrowphase primitives.** `0x142cbd510`'s four per-type dispatches:
   `0x142ccdf40` (0, analytic path verified as `fn/CollisionSphere`), `0x142ccd7b0` (1,
   verified `fn/CollisionCapsule`), `0x142cd3c80` (2), `0x142caed10` (3), `0x142cd0ae0`
   (4+) - plus type 0's support-point path (`0x142cc9460`) and the transform's dynamic
   branch.
2. **The geometry the query reads** (`world+0x620`, `[geometry+0x31f8]` as a `u16` handle
   into `0x1442a0bc0`, shape entries at `[record+0x2b8]` stride `0xc0`, per-type pools at
   `[record+0x2d0]..[record+0x330]`). The pool side is read (`DmWorldConstruct`,
   `ShapePoolAlloc` `0x142cb00c0`, `ShapeEntryFromDescriptor` `0x142cb7f10` dispatching on
   `source+0x67`, `ShapeAddToBody` `0x142cb3940` / `ShapeAddToOwner` `0x142cd4ef0`);
   missing is the **descriptor producer** from the map's collision chunk.
   `0x140d24b60` is the query's own worklist push, not a broadphase grow.
3. **The wish's seed - there is none (2026-11-01).** The packer is read exactly and so is
   the state-record pass, but "an external producer writes the wish from the buttons" is
   **closed**: `source+0x00` has one writer (the fan), and `body+0x1140` has the spring
   plus `0x140cbf950` (a world vector converted *back* through the inverse transform). The
   direction exists only as a fan candidate scored against collision, which is why item 2
   cannot be skipped.
4. **The settings/asset producer:** which install asset builds the object `0x140c862e0`
   applies, and where the live body receives its copy of the `+0x5d0..+0x67c` block.

## The stage table

| stage | state | evidence |
|---|---|---|
| usercmd writer (`0x140654730`) | read | fields and clamps in `formats/camera.md` |
| command packer (`0x14068cf10` tail) | read + implemented | current record with the next record's yaw/pitch overlaid (`ow_sim::frame::pack_command`); the `0x140689930` driver is open |
| state-record pass (`0x140cb63c0`) | read | state id from `[state_object+0xbc]` (default 1), the `0x800000` skip, the fan call with `dt=0`, the service `+0x58/+0x60/+0x68` hooks |
| fan seed, speed, radius, rotations, acceptance | read + implemented | `ow-sim::fan`, 19 tests |
| fan pass 3, the back-transform snap | read + implemented, **not wired** | `ow-sim::fan::back_snap`: one snap of the accepted direction's `y`, `s = -dot(n, end-start)`, `t0 = dot(start,n) - dot(out,n)`, `t = (2r - r*r*s)*t0` with `r = RCPSS(s)`. Not a five-candidate loop - the five-quad loop with the `out_dir.y < 0` gate is the shape branch |
| fan mesh-face refinement (`0x140cc2290`) | read | one caller (`MoverWishWriter`); gate `0x142cba720(query+0x28) == 3`; closest point per triangle (`0x142cc5bc0`), nearest within best at a `1.1920929e-05` epsilon whose sign flips with the previous acceptance, plus the normal re-test unless bit 0 of the resolved sub-shape `u16`; writes `query+0x10..0x1f` and `query+0x3e`, returns `bool`; body repaired from 125 bytes to `0x140cc2290..0x140ce0ad0` (the cookie check `0x1426c3d40` was wrongly non-returning). Open: six single-function reads |
| fan evaluator body (`0x14203dae0`) | read | result record + query struct layouts |
| handle dispatcher (`0x142cc45a0`) | read | handle decode, driver context, the 0xaa0-byte observation ring (gated on `request+0x71`, writer unread) |
| collision query driver (`0x142cbd510`) | verified | `fn/QueryDriver`, 208 cases, 10/10 reachable of 11 sites with one declared dead edge, 11/12 mutants; `ow-sim::collide::query_driver` behind a `QueryWorld` seam. Two corrections: the return is the folded **motion quad** (no hit counter) and the fold is **two** quads. Open: the worklist's realloc through `0x144188200` (zero offline), so its copy and free are unproven |
| sweep bounds (`0x142cd5540`) | verified | `fn/CollisionSweepBounds` |
| narrowphase wrapper (`0x142cc1610`) | verified | `fn/ShapeNarrowphase`, 264 cases, 3/3 reachable of 7 sites, 11/12 mutants |
| layer filter (`0x142cbb350`) | verified | `fn/CollisionShapeFilter` |
| shape world transform (`0x142cb8b80`) | verified | `fn/ShapeWorldTransform`, 328 cases, 100%, 9/9 mutants: pool copy + normalised pose quaternion, returning `[position, quaternion]` |
| type-0 narrowphase (`0x142ccdf40`, 0x4ec) | analytic path verified | `fn/CollisionSphere`; support-point path open |
| type-1 capsule (`0x142ccd7b0`, 0x78a) | verified | `fn/CollisionCapsule`; support-point path open |
| narrowphases `0x142cd3c80` (0x3f0), `0x142caed10` (0x1a thunk), `0x142cd0ae0` (0xc00) | **open** | inventoried, two-path shape known |
| hit policy (`0x14202c580` -> `0x14202bc90`) | **read** | contract `(hit, packed, ctx)` -> 1/2/3; world gate, `0x1420af950` filter, decoded geometry-key dedupe, 0x50-byte record fill for mode 1, classifier `hit[0]` for mode >= 2; only the map-data tables it reads are missing |
| geometry ingest (map chunks -> descriptors) | **collision container read; consumer open** | `0x11` = `MAP_CHUNK_COLLISION` (container read in `ow_tank::chunkkind`, 7 tests), `0x12` = `MAP_CHUNK_PATHING` (the 220-cell container, verified as a container, consumer not found - expected for pathing); the open link is who fills the Domino shape-entry pool at `[record+0x2b8]` |
| brush route (node type 2 -> descriptor -> brush -> mesh) | **read and implemented; meshes exact** | `ow_tank::brush` + `brush_mesh` + `brush_convert` (25 tests; hull stage, status tree, six ops, ear predicate, clipping, face writer), all four pinned meshes bit-exact (the arrow's divergence was ops 2/5 reading `+0x28` vs `+0x30`). `C` is named (class `0x564B1018`, size `0x198`, vtable `0x1431dd118`) and encoded in `ow_tank::model_collision`, but **no model carries it** (32,278 scanned) - it is an entity/fracturable descriptor (`FRAC`). The static route is the **model mesh**: 161 of the range's 229 models carry `STU_537E56E4` (272 instances) via holder `0x2DD96D6D` at `STUModel+0x118`. Its consumer `FUN_14210bac0` hands the mesh by pointer and calls no shape-add; `0x142caf6c0` writes nothing persistent, so the path is **query-only**. The map's static collision **is** filled per model instance: `0x14201ae60..0x14201c887` walks `[model+0x140]`, filters the holders and emits one Domino shape each (`ow_tank::model_body`, 8 unit tests, install test) - 272 mesh holders become type-3 shapes over 161 models. The owner id is a Domino world slot (`0x14202f800` -> `[[node+0x620]+0x31f8]`, `ow_tank::domino_world`, 7 tests) and the character's world slot is the **node's** slot (mover descriptor `+0x46`), so per-model bodies and the character share it. Open: whether a placed node passes the node gate (`[node+0x454]` bit `0x200` from the creation record's `+0x10`; entry `WorldBase` slot 8, vtable `0x143367630`, `0x910` bytes, reached via `call [reg+disp]` and visible only in the disp8 form `FF 5x 40` - 485 register-slot sites, 434 on `rax`, none passing a creation record) |

The harness unit `fn/CandidateHitPolicy` is still pending - it needs a seeded
geometry object, so it comes after item 5.

## The implementation checklist

1. **`crates/ow-sim/src/policy.rs` - the hit policy. DONE.** `NO_HIT = 1`,
   `ACCEPTED = 2`, `REJECTED = 3`; `PackedShape`, a 0x50-byte `HitRecord`,
   `HitFilter {required +0x08, forbidden +0x10, excluded +0x20/+0x28, arg470}`,
   `Hit`, `World {layer_mask +0x280, identity, geometry}`, the `Geometry` and
   `VariantLookup` traits, `candidate_hit_policy`. The world is `Option` because the
   client's null-world `je` skips the geometry decode and the optional filter; the
   geometry is a trait so the policy runs without a map. Reproduced obfuscation:
   `decode_geometry_pointer` (`0x14202beba`) with constants pinned by a round-trip
   test, and the entry/key chain including the two anti-tamper globals
   (`[0x143b79598+0x198]`, `byte[0x1438480f3]`) as `key_mix`/`key_salt`.
   `dead_presence_term`/`dead_key` keep the **first** call site's binding, whose
   presence mask `(word & 0x0f) >> 4` is always zero - why the dedupe scan over
   `[world+0x240]` is unreachable in this build, asserted over all 65536 slot
   words; the live binding (mode `1`) takes the presence bit from `0x10`. One value
   is not bit-identical by construction: with no world the client never executes
   the decode's load, so `rec+0x20` gets a stale register; Rust writes `0`
   (documented on `HitRecord::geometry`; unreachable from `0x1420328c0`).
2. **`crates/ow-sim/src/fan.rs` - the seam and the refinement. DONE, minus the
   outer walk.** Landed: `CandidateSolver` (`evaluate(a,b) -> Option<SweepHit>`),
   `SweepHit {score, normal}`, `facing(dir, normal)` (site `0x140cb9770`: `y`, `x`,
   `z`, summed left to right) and the refinement pass (`horizontal_unit`,
   `back_direction`, `refine_direction`, `refined_offset`, `refined_sweep`,
   `accepts_refine`, `refine_pentagon`); `policy::PolicySolver` implements the
   trait. Unwritten: `fan::solve`, the **outer** walk over the writer's four
   evaluator call sites - its pieces are read and tested, the composition is not.
3. **`crates/ow-sim/src/frame.rs` - compose.** Already implemented; no change.
   End-to-end test: a synthetic body plus a synthetic world must produce the same
   velocity the two client call sites compute, bit-for-bit.
4. **`crates/ow-client/` - live wiring.** Order from `MoverUpdateFrame`:
   `ApplyStateModifiers` -> `SubmitMoverPhysicsCommand` -> input-source pass ->
   `FUN_140cc0dc0` -> state vector -> ramp -> `SetCharacterControllerVelocity`.
   Needs a body record (`ow-sim::body`) and a world; nothing here is a read, so it
   lands last.
5. **Cells -> shapes: OPEN (2026-11-02; first census corrected).** Three of four
   parts are done: `ow-tank::collision` parses the 220 cells,
   `fn/MapChunkCellBytesFixup` proves the pointer fixup, and the component's three
   array fields are decoded structurally (`ow_tank::collision::tables`: the arrays
   at container `0x98`/`0x2358`/`0x2428` tile the blob with no gap, so their
   `0x28`/`0x20`/`0x10` strides follow by exact division). The fourth is open: no
   client code that reads a cell has been found. The first version of this item
   overstated that as "the reader is not in this image" - a claim resting on
   Ghidra's caller metadata, which is incomplete here (Ghidra reported 3 callers
   for `ShapeAddToBody` where a verified `E8` scan finds 27 sites in 13
   functions). The corrected census of all 28 shape producers is in
   `formats/maps.md`, "The cell path's consumer: open": none calls
   `StuLoadSubAssets`, none reads the chunk work record's payload at `+0x60`, none
   reads the component's `{pointer, mode}` headers. The three named anchors
   (`0x1420c63b0`'s input, the `MeshShapeFill` sites
   `0x140c2813f`/`0x142078562`/`0x1420a02f6`, the body filler `0x142cdf9f2`) are
   Domino/brush-side and **none is reachable from any code in the image** - no
   call, no tail jump, no immediate, no pointer, no encoded pointer. The one next
   reader is the producer of the owner's `+0x140` mesh-descriptor container.
6. **Verify.** `cargo xtask verify` gates everything above except the install
   reads; `cargo test --release -p ow-tank --test collision_cells_real` runs the
   collision cells against the install. Units that must stay green:
   `fn/MoverWishForward`, `fn/MoverWishInverse`, `fn/MoverWishCopy`,
   `fn/MoverWishSpring`, `fn/MoverStateVector`, `fn/MoverRampVector`,
   `fn/MoverRampScalar`, `fn/MoverAdvance`, `fn/MoveCharacterController`,
   `fn/CollisionShapeFilter`, `fn/CollisionSphere`, `fn/CollisionCapsule`,
   `fn/CollisionSweepBounds`, `fn/MapChunkCellBytesFixup`, the walk's own
   `a_wall_stops_the_normal_and_keeps_the_tangent`,
   `a_downward_step_lands_grounded`,
   `the_shape_transform_rotates_the_query_into_the_shape`, and `range_world_real`.

**Implementable now, and implemented:** items 1-3 run against the range's own
collision. **What is still not:** the wish producer's scored candidate on a real
map (item 5) and the character sweep's Domino aftermath. Two further stages are
read but blocked on data, not code - the brush route (its six op bodies in
`BrushTreeToMesh` `0x142cf23c0` and `C`'s `+0x98`/`+0xa0` encoding are unread, and
the install opens **0** assets of the brush driver's GUID type `0x00A`, 0 of
1,425,794 records) and the chunk inversion: kind `0x11` is `MAP_CHUNK_COLLISION`
(the 21.8 MB `0x0DD0001100000688`), kind `0x12` is `MAP_CHUNK_PATHING` (the
220-cell container this project had been calling the collision chunk), `0x10` and
`0x23` the additive pair - from the kind table `0x1439aa320` plus the name decoder
`0x1404c19b0` (all 36 names decode). Its container is implemented
(`ow_tank::chunkkind`, 7 tests: counts 36/1, array A `0x58`-stride at `0x14D3810`,
array B `0x38`-stride at `0x14D8948`, fixup `FUN_142e492a0`, four-run tiling for
all 36 sectors), but **the consumer is not the shape pool**: the world's pools are
filled only through the shape-add paths and every caller that appends collision
material is a brush producer (`formats/shape-ingest.md`). `BuildBvh`
(`0x142ccb1b0`)'s five call sites are split wrappers over the collider-face array
and all unreachable.

### What is declared open, not faked

- **The input stage.** Nothing in this image's read paths turns buttons into a local wish
  vector; the read code starts at `body+0x1140`. The `ow-client` input is therefore the
  input source, magnitude in metres per second (`--speed`, 5.5).
- **The sweep's aftermath.** `0x142cf3f80` is read (shape-pool walk, the
  `+0x24`/`+0x28` layer/mask test, the transform test and dispatch). Not ported: its
  Domino bookkeeping - the character's shape position/transform write-back and the pair
  contact lanes. The slide is the minimal projection, not the client's iterative loop.
- **The movement asset.** The walk's default speed is the read forward base speed
  (`0x19452F15`, 5.5 install-wide) and its fall is clamped by the read terminal fall
  (`0xB74245E8`, 30.0); with a picked hero both come from its `MoverRow`. The jump is
  shipped end to end (`ow_sim::jump`: bits 6/7 of `body+0xdc`, `FUN_140cc1060` ->
  `FUN_140cc1440`, state word `body+0x10d0`, `body+0x60c` = component `0xEC289987` into
  the vertical lane of `body+0x1150`) and so is the arc (`ow_sim::air`:
  `MoverApplyForces` `0x140cb1990`, the drag `MoverAirDrag` `0x140cb2010`, then
  `body+0x1150 += dt * (-10.0 * body[0x610]) * up` through
  `MoverAccumulateWorldVector` `0x140c993e0`; the `-10.0` is the image constant at
  `0x1431161f8`, so gravity is `-17.5 m/s^2` for the install's `1.75`). The free-fall
  stand-in `walk::GRAVITY = -9.80665` is gone. Still open: the **ground** vector resolve
  `FUN_140cb2220` through the 0x40-byte record table at `body+0x960`.
- **The slide's height rule (2026-11-07).** Two leaks made a wall climbable: the contact
  *plane* lifted the body (the range's walls report normals up to `0.09` off vertical), and
  `snap_to_floor` lifted the body onto any up-facing surface within reach (the probe's own
  contact can sit *above* the centre when the sphere starts inside the expansion, raising
  the body `0.15-0.19 m` in a frame on the 48-degree bevels). The fix adds no new constant:
  a contact steeper than `walk::WALKABLE_SLOPE` (`0.7`, 45.6 degrees) may not lift a walk,
  and the floor snap only ever lowers the body. Proven by
  `walk::tests::a_horizontal_walk_cannot_climb_a_tilted_wall` and by `--walk-test` at five
  flat walls: before, one wall lifted the body `0.40 m` and the walk ended `0.245 m` past
  its plane; after, the climb is `+0.01 m` and the closest approach `+0.005 m`. `0.7` is
  our number - the client's slope limit is unread, so the constant is open.
- **Spawn choice.** The client's selector is unread and the practice map ships no player
  spawn record (kind `0x19`, dynamic-point and dynamic-group chunks empty; the only
  kind-`0x16` records are AI bot groups). `walk::find_spawn` stands on the highest
  standable floor below the point given, so the viewer feeds it the map's own spawn-room
  trigger volume (kind `0x17`; centre `(71.169, 0.948, 53.110)`, floor `-4.006`), selected
  as the trigger volume whose centre lies inside a `MAP_PLACEABLE_AREA` box; `--spawn x y
  z` overrides. A declared viewer default, not the map's own spawn point.
- **The cell route.** Still open (items 5/6): movement does not depend on it, because the
  range's static collision is the per-model Domino body route.

## The client's viewer fallbacks

1. `--chunks`: one section's chunks at a time, no coherent range; the view is
   static (the eye does not move), because there is no mover to stand on.
2. `--shot`/`--tour`: the headless image dump and the camera tour.

`--free-cam` (WASD fly, no collision) was **removed** on 2026-11-16: the client has
no free camera, and an invented one is movement the client does not have. The only
movement is the read mover over the map's collision.

## Tokens dropped with the narrative

Kept here so they stay greppable; the sentences that carried them are in git
history (`git log -p -- docs/archive/movement-plan-2026-11-21.md`).

`0x140ca7650`, `0x142ceca00`, `fn/MapChunkToShapes`
