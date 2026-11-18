# Open questions: the record, 2026-11-21 (archived)

The per-system question records that used to sit in `docs/open-questions.md`,
moved here on 2026-11-21 when that page became a one-line-per-question index.
**Every number and verdict here is frozen at 2026-11-21**, the date this
snapshot carries; the live state is
[`systems-coverage.md`](../systems-coverage.md), the live queue is
`python dev/queue.py --next`, and each system's findings are in `docs/formats/`.

**Thinned on doc passes 2-3 (no new claim).** Each section is now its status
block plus its open items in blocking order with their addresses. The narrative of
what is already read and shipped - with its addresses, units and measured values -
lives in `docs/formats/<system>.md` and `systems-coverage.md`, which are the live
pages; where a cut narrative said something that appears nowhere else, its
conclusion survives here as one line. The round-by-round character-collision log
stays in [`open-questions-2026-11-19.md`](open-questions-2026-11-19.md).

Sections: the tier-B pool measurement, the gate's wall time, then sections 0-19
(engine object, the fan's refinement, the mover's control law, the live walk's
missing stages, the first-person camera consumer, the reference retarget, Pose2d,
the weapon fire loop, character collision, Domino, the view-model spring, camera
modes, bots, map/bundle producers, material and texture resolution, v1 STU /
replay / audio, CASC, the renderer, the model render-mesh consumer, effects, the
frontend pipeline, the asset-type registry).

## How this page is read

- Every item names its **tier** - A, feel; B, translation; C, structure - and,
  where it is a function, that function's address. The tier decides the
  instrument, never whether the code was read ([`tiers.md`](../provenance.md)).
- An item proved at tier B (a green `*_real.rs` over the install) is marked
  **resolved** in place: `proved` is a done state.
- An entry is closed when (1) the answer has an address or a value in
  `Overwatch.exe` or the install, (2) the finding is written into
  `docs/formats/<system>.md`, (3) the code that uses it has a test, and (4) the
  entry is removed here. Items are never renumbered; an address is never changed.

---

## Tier B's uncredited pool is mostly not install-data work (measured 2026-11-20)

`queue.py` was read for the **549 tier-B functions in the triage scope that no proof
credits**:

| size | count | what they are |
|---|---:|---|
| <= 64 B | 66 | thunks: `0x142696ba0` (17 B) is one import call and `mov al,1`; `0x141c6b720` (29 B, tag `model`) is `call [rax+8]` with a fixed third argument; `0x140bc9d20` (27 B) dispatches through a slot |
| <= 128 B | 168 | wrappers around one callee, same shape |
| > 512 B | 128 | engine code, not format code: `ConstructEngineSubsystems` `0x140554220` (6,041 B), `FpViewmodelEventSort` `0x140d27410` (6,322 B), `BuildModelRuntimeRecord` `0x14210c450` (4,536 B), `GeometryFinalize` `0x14213d0b0` (3,119 B) |

By tag the pool is `map` 465, `anim` 46, `model` 37, `anim,model` 1 - tags that do
double duty (`map` = the map **format** and the map **engine**; `model` = the format and
the runtime record builder; `anim` = the clip format and the clip runtime). Nothing in
a thunk is a property of the install's data, so no `*_real.rs` can prove one: they are
tier C (`call [rax+8]` is a vtable dispatch) or A work misfiled under a data tag.

**Consequence for the queue.** "Take the next tier-B function" cannot mean the 549; it
means the ones a crate's own reading already named:
`python dev/crate_coverage.py ow-casc --queue` (48 entries) and `... ow-tank --queue`
(106 entries), each a format rule plus an exhaustive install proof - an hour or more,
not the six seconds a tier-A unit costs.

1. **Re-tag, don't count.** Move the thunks and engine pieces out of the B pool
   (`map`/`anim`/`model` -> `engine`/`world` for builders, C for anything behind a
   slot). A proposal, not an edit made here.
2. **Then port the named format functions.** The cheapest with external ground truth is
   `EncodingResolve` `0x142498700` (371 B, 4 `.pdata` pieces): the port exists
   (`ow_casc::encoding::EncodingFile`, sizes and `ekeys_for_ckey`) and
   `crates/ow-casc/tests/encoding_real.rs` walks every page of the install's encoding
   file but claims only `0x1424d1c60` and `0x142498880`. The missing proof is a
   cross-check between two install structures: for every ckey the encoding file
   resolves, the ekey's CDN-index entry must carry the same encoded size, and the
   decoded size must match.

Do not add `proof-covers` headers to the 15 headerless `*_real.rs` tests wholesale:
`chunks_real` samples (`.take(40)`), `hero_pick_real` proves a *schema* and not the four
registration stubs `0x1402dc690`..`0x1402dc990`, and `sound_real` samples too.

## The gate's wall time: seven install suites were 98% of it (2026-11-19)

**Closed 2026-11-11: the seven suites are now seconds.** The whole gate runs in
**99.6 s**, green, slowest test binary 13.2 s (was `index_find_real` at 935 s).
Measured on 12 cores, sequential `cargo test --release --workspace`: of 56 binaries,
**2246 s of test time**, seven suites 2218 s of it:

| suite | wall (before) | wall (now) |
|---|---:|---:|
| `ow-casc` `index_find_real` | 935.2 s | 1.5 s |
| `ow-scene` `skin_pose_gate` | 428.3 s | 4.4 s |
| `ow-tank` `effect_real` | 222.8 s | 4.0 s |
| `ow-scene` `practice_launch` | 185.5 s | 5.2 s |
| `ow-scene` `hero_draws` | 158.6 s | 2.8 s |
| `ow-tank` `hero_pick_real` | 151.9 s | 2.8 s |
| `ow-tank` `brush_real` | 134.5 s | 2.7 s |

Everything else is under 16 s per binary; a warm unit is now ~6 s. The pool
(`crates/xtask/src/{json,test_runner,main}.rs`) builds every binary once and runs
`min(4, cpus)` at a time, paying the **max** of the suites, not their sum. Both costs
it fixed were pure functions of the install recomputed per call:
`SegmentEntries::key_state`'s 18-byte buffer (`index_find_real` **1154 s -> 1.5 s**) and
`Store::open_ckey`'s re-parsed espec string index (`effect_real` **213 s -> 4.0 s**);
the other five paid the same two (`skin_pose_gate` 428 -> 4.4, `practice_launch` 186 ->
5.2, `hero_draws` 159 -> 2.8, `hero_pick_real` 152 -> 2.8, `brush_real` 134 -> 2.7).
Every assertion is unchanged - the effect census is the same 7,342 assets and 419,488
chunks.

**The gate is the library half (2026-11-18) and every switch is gone.** `--fast`,
`--fail-fast`, `-p/--package`, `--skip` and `--test-jobs` are deleted, the doc-test
stage with them (every crate has **zero** doc tests), and so is the pool (8 library
binaries, 2 s). `cargo xtask verify` = fmt, the four doc checks,
`clippy --all-targets` and the library tests: **5 s warm**, 41 s from cold. The
integration suites are a separate act, `cargo test --release --workspace --tests`: 87
targets, **2 m 23 s**, green. A suite the gate did not run has not been run. Two
defects surfaced while measuring, both fixed: `Sources::discover` walked up only three
levels (so `cargo test`, which runs a binary from its crate directory, found no
TACTLib/OWLib checkout and six `ow-tank` suites failed - the old pool hid it), and the
summary printed the sum of durations next to the wall clock.

## 0. The engine object and its subsystem schedule

**Tier C (structure)** - proved by a recorded run vs first divergence; done is
`linked`.

**Status: the object, both constructors, its interface registry and the subsystem
schedule are read and shipped in `crates/ow-engine`; the creation step's five callees,
the meaning of the 65 subsystem rows and the 20 dropped constructions are open.**
Shipped: `WorldBaseCtor` `0x141c507c0` / `WorldCtor` `0x1405838c0` field for field
(`0x470` bytes at `[0x143b7f410]`, published by `0x140585220`);
`RegisterWorldInterface` `0x141c52d10`; `ConstructEngineSubsystems` `0x140554220`'s 65
rows + 21-entry tail attach list (`dev/eng_verify_schedule.py`, reconciled on 1531
instructions); the **35 constructors / 96 vtable installs** (70 constructor-installed +
47 block-stored, disjoint at 117, all 31 stub slots overwritten, 44 tables exactly 15
entries). Detail: `docs/formats/engine.md`.

Open, in blocking order:

1. **What each subsystem *is*.** Producers and vtables are read, not one class named.
   The unit to name is a slot's own **15-entry table**; a name needs a method inside
   those 15 that calls a known subsystem API, or a consumer. Four tables contain a
   curated name and none is inside a slot's first 15 entries. Also start with the three
   objects whose `+0x00` table is not observable (`+0x220` decode, `+0x340`/`+0x358`
   factories) and the `+0x448` adjustor (`0x68`-byte inline object).
2. The 20 registrations whose objects never reach a slot, including the `Alloc(0x980)`
   object after `+0x220` and the anti-tamper block's garbage interface.
3. `0x140585220`'s unread callees: `0x141c57c40`, `0x141c52fc0` (runs right after
   publication), `0x141b33e20`/`0x141c61a80` (a stack "debug name" pair staging
   `0x6f`), `0x141c51cc0` (the lookup whose `+0x138` becomes `+0x468`), `0x141c56970`.
4. The pointer->index map at `+0x198` is modelled only by its effect on growth.
5. `+0x0e8..+0x1c8` and the other unwritten ranges are assumed zero because `Alloc`'s
   flag-0 path zeroes; not proven by a read for this call site.

## 1a. The fan's per-candidate refinement block

**Tier A (feel: collision)** - done is `verified`. **Status: the refinement block, pass
3 and pass 0 are read, ported and verified; the shape pass's loop, the batch-list
purpose and the tagged-hit path are open.** Verified: the back-transform `0x140cb9580`
(horizontal-plane normalize), its `-normal` sibling, the
`pentagon*0.02 + refined*0.005` offset, the acceptance `flag_bit_0x10000 || facing >
best_y`; the mesh-face refinement `0x140cc2290` as `fn/BoxTriangleOverlap` (413 cases,
12/12 mutants) and `fn/MeshGather` (330 cases, 28/28); pass 3's plane snap at
`0x140cb98fa..0x140cb99b9` (`t = (2r - r*r*s)*t0`, `r = RCPSS(s)`, skip below
`1.1920929e-7` - `0x142f7aad8` is `1.1920928955e-4`, **not** FLT_EPSILON); pass 0
`0x140cc1870` (a **miss scores `1.0`**, so a hit above `1.0` loses) as
`ow_sim::fan::pass_zero`; the incremental ring's loop body; the shape pass's corner
geometry.

Two entries closed that used to sit here: `solve` projected the query point (same for
all `n` steps) instead of candidate `A`, and "pass 3 is five candidates" is wrong - the
five-quad loop with the `out_dir.y < 0` gate is the **shape branch**. The stage order in
`0x140cb86c0` is one `.pdata` entry (`0x140cb86c0..0x140cba02b`), branching: gate
`byte[body+0x659]` -> pass 0 -> shape pass (**iff** a shape resolved and
`byte[body+0x655]` clear) -> ring, batch flavour (`byte[0x1439b07b8] != 0`) or
incremental. **The batch candidate list is a negative:** the composer fills
`+0x490`/`+0x498` with `n` quads, the pair reaches query `+0x30`/`+0x38` and is **never
read** (`0x142cbd510` reads `+0x00..+0x18`/`+0x20`/`+0x40`/`+0x48`/`+0x50..+0x7c` and
walks `domino+0x1b0+0x44`), so there is no list-shaped seam to add and
`CandidateSolver`'s one-candidate interface is the client's own shape.

Open, in blocking order:

1. Five single-function reads behind the mesh refinement: `0x142cae760` (triangle
   record), `0x142cc5bc0` (closest point), `0x142cb4a30` (point transform), the handle
   accessors `0x142cba720`/`0x142cba2a0`/`0x142cba680` and
   `0x142cb49a0`/`0x142cb48a0`.
2. The shape pass's loop registers (only its corner geometry is written in Rust).
3. The tagged-hit `MoverWishTransform` path.
4. Why the composer fills the batch list at all (watch whether `+0x498` is ever
   non-zero).

`ow-sim::fan::back_snap` carries the snap.

## 1. The mover's input->velocity control law

**Tier A (feel: mover, input)** - done is `verified`.

**Question.** `MoverInvoker` (`0x1407ffc50`, interface vtable `0x142fdbf40` slot 9)
passes eight arguments to `MoverAdvance` (`0x140ca7f30`): mover, output position, local
wish, current position, two scales, the step state, the world. Which function computes
them from the input frame?

**The call graph cannot answer it (measured 2026-11-17).** `MoverInvoker` has **zero**
inbound `call`/`jmp` edges (`dev/corpus.py index`); `call [reg+0x48]` (slot 9) has
**423** sites image-wide, some on other interfaces, so the caller is two unindexed hops
away. The function is **11 `.pdata` pieces** (`0x1407ffc50..0x14080033c`, 1,797 bytes)
whose linear listing stops at `0x1407ffce2 jle 0x14080033c`, so any read must use the
union extent.

**Read.** The live chain is `MoverUpdateFrame` (`0x140cbb260`) -> `ApplyStateModifiers`
-> `SubmitMoverPhysicsCommand` (`0x140cc03d0`) -> input-source pass (`body+0xf0` slot 8
/ `FUN_140cc1060`) -> `FUN_140cba030` (wish `+0x60`, gate `+0x98`) ->
`FUN_140cc0dc0` (wish spring) -> `FUN_140ca5c50` (state vector) / `FUN_140ca75b0`
(ramp) -> `SetCharacterControllerVelocity` (`0x142cbd1b0`); neither
`MoverStateMachine` (`0x140cbacc0`) nor `SubmitMoverPhysicsCommand` sets the velocity,
and `MoverUpdateCommand` (`0x140cb5760`) is the second path (velocity at
`0x140cb58b4`). Both publish `state_transform(wish) + ramp_vector(body)`
(`0x140cbbdc2..0x140cbbe0b`, `0x140cb5890..0x140cb58b4` gated on `input+0x4c != 0`)
with `body + 0x10d0` as the ramp's third argument - `ow-sim::frame`. Full pipeline and
addresses: [`movement-plan-2026-11-21.md`](movement-plan-2026-11-21.md).

**The wish producer is read to its last stage (2026-11-02).** `0x1420328c0` is a
collision query (wrapper at `0x14203292b` over `0x14203dae0`); the handle dispatcher
`0x142cc45a0`, query driver `0x142cbd510` and narrowphase `0x142cc1610` are read, and
the policy body `0x14202bc90` is read end to end - its `ADD`/`ROR 0x22` chain is a
**pointer decode**, and its "unread callees" were a constant-injection stub
(`0x142018990`) and a junk-prefixed in-place decode (`0x140543440`). **The "external
wish producer" route is closed:** every writer of `body+0x1140` and of `source+0x00` is
accounted for and none turns buttons into a direction - the wish is a closed loop seeded
only by the fan's collision-scored candidate. What is left is data, not code: the map's
geometry tables (`[rdi+0x80]`/`[rdi+0x110]`/`[rdi+0x250]`), so **no wish is produced**.
The transforms (`fn/MoverWishForward` on `FUN_140cb5510`, `fn/MoverWishInverse` on
`FUN_140cb5350`), `ApplyStateModifiers` (`0x140cbcbe0`), the config path
(`fn/DefaultMoverSettings` on `0x1405a87d0`, `fn/ApplyMoverSettings` on `0x140c862e0`)
and the collision leaves (world slot, tag dispatcher, both position leaves, the velocity
chain, four shape-bound leaves, `fn/ShapeDispatch`, the shape list walk, `fn/MeshSweep`
on `0x142caed30`) are verified.

Open, in blocking order:

1. **The wish producer's data** - the map's geometry tables. No code is left unread in
   the fan.
2. **The velocity->position stage.** The live position is not `MoverAdvance`; see §1b
   item 3.
3. The asset *producer* on the config path, and where the live body receives its
   settings copy.
4. The contact event (`0x142cf32d0`), the mesh support-point path (`0x142cc9460`), the
   rigid velocity path (`0x142cb5310`), the `MoverAdvance` integration and liveness, and
   the fan writer.
5. The generic helpers `0x1426cd3d0`/`0x1426de990`, the per-pass record layouts, the
   `0x141c5d780(object, byte)` query chain and the `+0x41`/`+0x42` flag slot's producer.
6. The `R15` wish source (`+0x1210`, `+0x1220`, `+0x1228/+0x122a`, `+0xe14`),
   `FUN_140cb63c0`'s writers, the live service object, the `FUN_140ca5c50` state-record
   transform and the Domino dispatch.
7. The `[object+0x298]` parent path and the pose path of the state lookup.

The map-chunk ingest is unread; the Domino controller is a shape/broadphase layer, not
the integrator - `MoverAdvance` (`0x140ca7f30`) is. `body+0x1ad8` is a **slot**;
`[slot]` is the variant object, whose tag selects a generation-checked handle. A
per-case state overlay is the remaining fixture limitation (the inverse matrix is
fixed). The invoker caller is still wanted; the 2026-11-01 scan found only its own
vtable slot - likely dead, not proven dead. Where: `formats/character-controller.md`,
`dev/verify_harness/units/fn-MoverWish*.json`, `crates/ow-sim/src/movement.rs`.

## 1b. The live walk in `ow-client`: the four stages it does not have

**Tier A (feel: movement, collision)** - done is `verified`.

**State.** The client walks (MODLOG 2026-11-08) and jumps (MODLOG 2026-11-16). The
world is `ow_tank::range_world` + `ow_sim::walk`, the step is the verified mesh leaf, the
frame is the read law, the airborne arc is the read vertical law (`ow_sim::air`).
Proven: `range_world_real` (272 shapes, 3,017 placed instances, 32/32 downward sweeps),
`walk`'s 13 units, and `ow-client --walk-test` (5.5 m in one second at 5.5 m/s, no idle
drift, 5.5 m strafe, finite body). Four stages are open, each declared rather than
substituted:

- **The input stage.** No read path turns buttons into a local wish vector; the read
  chain begins at `body+0x1140`. The client's WASD input *is* the input source, magnitude
  in m/s (`--speed`), default the mover component's forward base speed (hash
  `0x19452F15`, install-wide common value 5.5), replaced by the picked hero's row
  (2026-11-14). Next anchor: the mover component's input publish path
  (`MoverUpdateCommand` `0x140cb5760` and `0x140cb86c0` were read; neither builds the
  local wish).
- **The walk's world (2026-11-15).** The walk collides with the map's own
  `MAP_CHUNK_COLLISION` bodies only (`RangeWorld::level`, `ow-client::walk_world`). The
  per-model `STU_537E56E4` holder meshes are not the static collision: their read
  consumer is a query that writes nothing (`FUN_14210bac0` -> `0x142caf6c0`), their
  Domino body route hangs off the collision component whose attach is unread, and adding
  them cost `0.31` m of a `5.5` m walk, `0.461` m of drift and a `0.78` m climb in the
  flat spawn room. Open: the *entity* route - which nodes carry the component.
- **The vertical stage (2026-11-15; resolve read 2026-11-12).** The floor snap is a
  measured stand-in: its "only down" guard was taken from the probe origin
  (`body + 0.2`), so it lifted the body up to `0.2` m per frame (`+0.118`, `+0.229`,
  `+0.165`, `0.78` m total) and teleports down by up to the `2.5` m reach in one frame;
  it is load-bearing for the landing because the verified leaf reports nothing for a
  sweep that starts on or inside a surface. The corner clip is fixed inside the stand-in
  (`World::overlap` asks the leaf's "already inside" mode `block+0x72` at
  `radius - CONTACT_SKIN`, `depenetrate` pushes the body out; `--wall-audit`'s
  near-vertical tunnelled frames `174 -> 27` of 8,741). **The client's resolve is read**
  and ported to `ow_sim::controller`: the step stage `0x142cf5020` pushes the *target*
  out of the contact planes - **verified** as `fn/CharacterStepStage` - the resolve
  `0x142cd4610` scales the motion by the smallest contact factor, and the solver
  `0x142cf3f80` iterates to a `0.005` fixed point with the cap at the sweep block's
  `+0x2c`. The factor is a **fraction** of the motion, not a depth; the client's resolve
  has no residual slide - the slide is the step stage's. **The contact source is
  shipped**: the capsule narrowphase `0x142cfc090` is
  `ow_sim::collide::capsule_narrowphase` (`fn/CapsuleNarrowphase`); it passes the GJK the
  second flag `+0xa1 = 1`, so it carries a shape already inside the other's radius.
  **Open: the wiring** - the walk's contact source is still the mesh leaf, which refuses
  that case. And two values the walk does not have: the push limit (mover body `+0x628`,
  a state-modifier parameter times the frame duration) and the round cap
  (`step_state[0x94]`). Measured: with the limit at zero the step stage cannot push and
  the body ends 1.5 cm inside after four rounds; with the leaf's own flags it goes
  through a wall on the second round.
- **The sweep's aftermath.** `RunCharacterControllerSweep` (`0x142cbcee0`) is a thunk to
  `0x142cf3f80`, read in full (shape-pool walk on `world+0x08`, the `+0x24`/`+0x28`
  layer/mask test, a transform test against `+0x10..+0x1c`, a dispatch on `+0x50`). Not
  ported: the Domino bookkeeping that writes the character's shape transform and the
  pair contact lanes. The client's slide is **not** a residual projection, and the
  walk's stand-in projects the residual, so the two do not agree.
- **The movement asset.** Per-hero rows are read (forward/side/back/crouch speeds,
  terminal fall `0xB74245E8 = 30.0`, take-off lane `0xEC289987`, the jump struct
  `STU_97288E54`'s six defaults); the walk uses the terminal fall as its clamp.
  Missing: the gravity (read 2026-11-16: `-17.5 m/s^2` for the install's `1.75`) and the
  per-frame vertical record table. Next anchor: the component that applies the rows
  (`0x140c862e0`) and the producer of the five inline record vectors at `0x140ca37d0`.
- **The jump law (read 2026-11-16; shipped).** The earlier record ("`FUN_140cc1440` is
  control-flow-flattened, the impulse is unknown") is **withdrawn**: it is the
  jump/crouch stage, not a vertical integrator. `ow_sim::jump` (16 tests) with six
  differential units covers the button split (`MoverUpdateFrame`
  `0x140cbb627`/`0x140cbb63c`: bit 6 `0x40` jump, bit 7 `0x80` crouch), the handler chain
  `FUN_140cc1060` -> `FUN_140cc1440`, the state word `body+0x10d0` and its five
  transitions (`MoverSetCrouch` `0x140ca9100`, `MoverOnLanding` `0x140ca9120`,
  `MoverEnterAir` `0x140ca9150`, `MoverOnTakeoff` `0x140ca9190`, `MoverOnGround`
  `0x140ca91e0`) with gate mask `0x80000c` = bits 2, 3 and 23 (bit 19 is **not** in it),
  the gate, the impulse (`target = sum_i body[0x1150][i]*row_i + body[0x1510]`, `rise`
  along `body+0xc0`, two branches on `(flags & 0x80000c) != 0 && along > 0`, the anchor
  never written in `.text`), the magnitude (`body+0x60c` = class `+0xe4` = hash
  `EC289987` = `6.0` roster-wide), the airborne prologue `0x140cc148f..0x140cc155b` and
  the record appliers `FUN_140cb3990` (0x38-byte) / `FUN_140cb3b10` (0x40-byte) in
  `ow_sim::modifiers`. Units: `fn/MoverOnTakeoff`, `fn/MoverOnLanding`,
  `fn/MoverOnGround`, `fn/MoverEnterAir`, `fn/MoverPropertyRecords`,
  `fn/MoverVectorRecords` - all branch-complete and mutation-clean; they found two real
  defects in the first cut (the mask bit, the uncleared bit 10).

  Still open:
  1. **`FUN_140cb2220`, the per-frame consumer of `body+0x1150`, is read end to end and
     is *not* a gravity integrator.** Phases 1-4 scale by properties `0x22` and `0x23`,
     apply `0x24` to the y lane alone, then divide y by `body+0x60c` and let `0x25` act
     before multiplying back; phase 5 runs the 0x40-byte record passes (mode 1 then 0,
     both behind `(*body->vtable)[0xa8](body) != 2`), and the tail calls `MoverOnLanding`
     when the world lane rose by more than `0.004`. **No gravity term anywhere.**
     `RSQRTSS` is `f32(1.0 / f32_sqrt(x))` in this image's oracle (220/220 sampled; the
     double-precision forms miss 44/220), so phases 1-4 are implemented
     (`ow_sim::resolve`) and verified (`fn/MoverResolveVector`, 7/7 mutants) - the
     differential corrected the reading: phase 2 masks the y lane out of both the length
     and the scaling. Left: phase 5 and the bit-24-clear transform path.
  2. **The 0x40-byte records' producer is runtime data.** The five parallel inline record
     vectors are built at `0x140ca37d0` (`count = ctor arg`, capacity 4, `0x80000004`);
     the constructor's only callers are `0x1407ff1f0` and a factory `0x1407ff1b0`
     referenced **only** from a data pointer at `0x142fdbee8`. Phase 5's `kind == 3`/`4`
     plane projections (hit path `0x140cb26a2`, five-way dispatch on `record[0x2c]`) are
     read only at skeleton level.
  3. **The live position is not `MoverAdvance`.** Its only caller is `MoverInvoker`
     `0x1407ffc50`, which has no code caller; the live position comes from the swept
     solve (`0x142cbcee0` -> `0x142cf3f80`), whose contact-to-position rule is unread.
  4. `MoverStateBlockMatrix`'s **copy order against the settings object** (`0x1405a87d0`
     writes `1.0` to `+0x5a8`/`+0x5b4`; the component copy puts the capsule floats
     `0.5`/`0.25` there). One writer runs last and it is not read; the ramp unit and the
     capsule page disagree because of it. `body+0x60c` is not a settings field, so the
     take-off magnitude is unaffected.

  Next anchor, in order: (a) the writer of the five record vectors (`body+0x970`,
  `body+0x880`, `body+0x770`, `body+0x6a0`, `body+0xa80`); (b) diff `FUN_140cb2220` into
  a unit once the records can be synthesised; (c) the sweep's position resolve.
- **The level collider's consumer (the walk's only world).** The `MAP_CHUNK_COLLISION`
  body is the walk's ground (`ow_tank::collision_level`): its tail element names vertex,
  node and triangle arrays in the client's mesh record layout, tiling the payload
  exactly. Not read: the function that turns those arrays into a shape - `BuildBvh`
  (`0x142ccb1b0`, five call sites) is the likely one. Next anchor: the five `BuildBvh`
  call sites' real reachability.
- **Spawn choice.** The map's own player spawn is unread. The practice map ships no
  `MAP_PLACEABLE_SPAWN_VOLUME` (kind `0x19`), dynamic spawn point or dynamic spawn group
  placeables; its only spawn records are the 25 AI bot spawn groups (kind `0x16`). Its
  two `MAP_PLACEABLE_TYPE_TRIGGER_VOLUME` (kind `0x17`) boxes are readable (`+0xA0` yaw
  axis, `+0xAC` centre, `+0xB8` half extents); the one whose centre lies inside a
  `MAP_PLACEABLE_AREA` box is the hero-select room at centre `(71.169, 0.948, 53.110)`,
  half extents `(11.861, 5.179, 7.608)`, floor `y = -4.231` - `ow-client`'s **declared
  viewer default** (`--spawn` overrides; `find_spawn` snaps to the floor). Next anchor:
  the function that selects a player spawn from the mode's spawn-room volume.

## 2. The first-person camera consumer and per-frame look

**Tier A (feel: camera)** - done is `verified`. **Question.** `STUFirstPersonComponent`
(type `0x35`) carries `m_position` and four scalars. `FpViewmodelConsumer`
(`0x140d2f060`) and `FpViewmodelBind` (`0x140d2faa0`) store the view-model
entity/model references but do not read them. Which system applies the offset and
scalars, and which consumes the five `*InterpolationSpeedInverse` vars and four
`*Speed` rates per frame?

**What is known.** The consumer is a system keyed by type or entity offset, not a
vtable method; `ApplyFirstPersonCamera` (`0x14096c5b0`) and
`UpdateFirstPersonCameraPose` (`0x140997b90`) build the pose from the FP animation
entity. The config vars and defaults are read; their per-frame reader is not.
**Next anchor.** `formats/camera.md`, `formats/animation.md`.

## 3. The reference-skeleton retarget

**Tier B (translation: `anim`)** - done is `proved`.

**Question.** The client registers `anim.EnableProxyRetarget` and
`anim.EnableFinalRetarget` ("proxy pose re-target between (inherited) blend trees
with different reference skeletons" / "final pose re-target between reference
skeleton and model skeleton"). The clip's P lane is a reference-rig local. Where is
the reference->model stage?

**What is known.** Character rig 200 bones, FP rig 79, 64 shared ids with identical
binds; the card's shoulder rows carry `2.395x` the model bind, so direct application
is wrong by construction at the shoulders. Both switches are located (2026-11-21);
XOR-obfuscated: `anim.EnableProxyRetarget` ciphertext at `0x1439a82ac`,
`anim.EnableFinalRetarget` at `0x1439a834c`, both registered by `FUN_141b21600`
(kinds `2` and `1`). The pose record the stage must emit is read from the bind-pose
generator `FUN_14194a2f0` (`0x30` bytes: quaternion, uniform scale, translation,
built from `0x20`-byte bind records). See `formats/animation.md` § "The retarget
switches".

**What would settle it.** The pose evaluator `FUN_140d41750` **does decompile
cleanly** - `fn.py`'s `opaque` flag covers only the linear listing - and its case map
is recorded. Read it case by case; nothing may be guessed. **Next anchor.**
`formats/animation.md`, `FUN_140d41750`, `crates/ow-tank/src/blendtree.rs`.

## 4. The Pose2d dataflow VM

**Question.** What drives the FP blend tree: the branch category, the x/y driver
inputs and the LayerChild weight? At the authored defaults the tree output is the
base clip (c71). **What is known.** The tree structure, item slots and sampler gate
are read; the per-tick VM that produces their inputs is not. **Next anchor.**
`formats/animation.md`, `crates/ow-tank/src/blendtree.rs`.

## 5. The weapon fire loop and damage application

**Tier A (feel: weapon, statescript)** - done is `verified`. **Question.** How does a
volley fire, and where does per-shot damage come from? The volley runtime carries
`numShotsPerSecond` at `+0x1c8`, `numProjectilesPerShot` at `+0x1c0`,
`projectileSpeed`, `projectileLifetime`, `castLength` and the typed projectile
motions; the graph data carries `STUStatescriptModifyHealth.m_amount` literals on 627
graphs. The join from weapon -> fire -> hit -> damage is open. **What is known.**
Firing runs through the statescript executor, not the volley class's vtable;
`StatescriptDriveWalk` (`0x140a264c0`), `StatescriptNodePush` (`0x142141f70`) and
`StatescriptSlot43Executor` (`0x140a9ba70`) are read. The per-node implementation
behind the type index is not. **Next anchor.** `formats/weapons.md`,
`crates/ow-tank/src/graph.rs`.

## 6. Character collision: the contact source is the open stage

**Tier A (feel: collision, physics)** - done is `verified`.

**Read and implemented.** The sweep, the capsule values, the pair walk and the
resolve loop are read and implemented, and the walk in `ow-client` runs on the map's
level collider. The round-by-round log is
[`open-questions-2026-11-19.md`](open-questions-2026-11-19.md); the findings are in
`formats/character-controller.md`. **The narrowphase** `0x142cfc090` is read
instruction for instruction (2026-11-19) and shipped (2026-11-12) as
`ow_sim::collide::capsule_narrowphase`, unit `fn/CapsuleNarrowphase` (whole `0x40`-byte
contact record, candidate count, return flag, both shape paths, 100% branch
coverage), with four leaves verified before it: `0x142cd5c80`
(`fn/CollisionShapeBox`), `0x142cb8950` (`fn/CollisionShapeHead`), `0x142cae760`
(`fn/CollisionMeshTriangle`) and `0x142ccf540` (`fn/CollisionRuntimeTriangle`). Its
descriptor is pinned field by field: the second shape's rotation quad is the other
shape's own quaternion, and the motion budget slot doubles as the running minimum.

**What is still open.** `0x142cf3f80` is read on the shape side and on the resolve
loop; not ported are the runtime's own depenetration (`0x142cd4610` and the contact
collection behind it) and the pair build's world structures (fixture list, handle
encoding, body records). So the walk's `8 m` grid, its slide and its floor stage
remain declared deviations - and the slide is now known to be the *wrong* rule, not
just a different one. **Next anchor.** `0x142cd4610` and the pair build
`0x142cd4d90`.

## 7. Domino schema and integration in the current image

**Tier A (feel: `domino`, physics)** - done is `verified`. **Question.** The image
has `DmWorldConstruct` (`0x142cbeb70`), `DmWorldInvDt0Writer` (`0x142cc3050`),
`DmWorldSubstepDriver` (`0x142cc3630`), `DmBroadphaseReinit` (`0x142cbdc60`),
`ConstraintDispatch` (`0x142cd9c90`), `RotationInertiaSolve` (`0x142d07170`),
`DmResidualQuery` (`0x142cdf710`) and `DmTickKeeper` (`0x14208c070`). Which fields,
offsets and operation order hold in this build? **What would settle it.** Read the
world/body constructors and the island solve; write the schema and the arithmetic
with addresses. **Next anchor.** `formats/domino.md`.

## 8. The view-model spring target

**Tier A (feel: the view model)** - done is `verified`. **Question.** The per-frame
spring is on animation `+0x1350` toward `+0x1370` with coefficients `0.235`/`0.48`, a
k ramp of `600.0/s` and a settle threshold of `0.004 m`. Who writes the target, and
in what space? **Next anchor.** `formats/animation.md`,
`crates/ow-tank/src/firstperson.rs`.

## 9. Camera modes, 3P camera and shake / 10. Bots and abilities

**Tier A (feel: camera)** - done is `verified`. **Question.** Read the
first/third/spectator mode selection, the 3P camera consumer
(`camera.3PPositionOffsetY.*`, `camera.3PDistanceSmoothing.chaseRate`) and the shake
math behind `localhiteffects.3PcameraShake`. **Next anchor.** `formats/camera.md`,
`UpdateCameraSystem` (`0x14203c4e0`), `BuildThirdPersonCameraPose` (`0x14206e400`).

**10. Bots and abilities.** The practice-range bots are boxes and markers. What is
the client's bot controller and ability activation? **Next anchor.**
`formats/weapons.md` (bot/entity spawning path, ability graph activation).

---

## 11. The map request producer and the bundle directory producer

**Tier B (translation: `map`, `asset`)** - done is `proved`.

1. **The map request producer.** A `STUMapHeader` pairs `m_D97BC44F` mode entries with
   `m_78715D57` variations by index, and each variation's `m_BF231F12` names its
   registered type-`0x002` scene map. The client has **no selector**: it does not read
   either array at runtime. The map arrives as type-`0x002` GUIDs in the level-load
   message (Jam `0x501B`, `0x14063b3f0` dispatch, `0x140618b30` handler, `0x14077b7d0`
   preload; four GUID vectors at `+0x78`, `+0x90`, `+0xA8`, `+0xC0`). Open: **who builds
   that message** - the server, or the local-session setup for an offline map, and which
   input (a variation index, a scene-map GUID, or the mode plus a variant identifier).
   The client's replay header records a base-map GUID, not a scene map.
2. **The bundle directory producer.** The client keeps a per-type directory blob and
   binary-searches it in `FUN_141fd5160`; the blob is handed to the job at
   `FUN_141fd53a0` from the content database (`FUN_141fcbb10` -> `FUN_141fe81d0`,
   fields `+0x70`/`+0x264`). Where that blob is produced is not read. `ow-tank` builds
   the same relation by scanning the manifest's type-`0x09C` records.

**What is known.** The bundle flag, entry table and all 305 type-`0x09F` headers are
read; the practice header `0x0790000000000688` opens from bundle
`0x0d90968e484f8c33` at offset 3593 (`Maps\TrainingRoom\Training Room - Practice`).
The lookup *consumer* of the directory blob is verified (`fn/BundleDirectoryLookup`,
`0x141fd5160`), but the blob's origin is our own scan. The mode entry's `m_A9253C68` is
a `STUIdentifier` (`0xD800000000000000 | u32`, class `0x9CADF2EC`), not an asset; 305
headers / 1,612 entries carry 30 distinct identifiers, and neither a mode nor a
`(mode, identifier)` pair identifies one scene map. **The static proof of "no client
selector":** the field hashes `0xD97BC44F`/`0x78715D57` occur in `.text` only at the
registration sites (`0x14143ba49`, `0x14143bc95`); the class hash `0x02514B6A` only at
`RegisterStuMapHeader` (`0x14031c5e2`) and the asset-type descriptor init
(`0x1403216a0`, storing type `0x09F` / class `0x02514B6A` at
`0x143ed6948`/`0x143ed694c`). No differential unit can be written for (1): there is no
client function to mirror.

**Next anchor.** `formats/maps.md` ("Who chooses a variation"),
`crates/ow-tank/src/mapresolve.rs`, `crates/ow-tank/src/bundle.rs`, `FUN_14063b3f0`,
`FUN_140618b30`, `FUN_14077b7d0`, `FUN_141fcbb10`, `FUN_141fe81d0`, `FUN_141ff5c80`.

## 12. Material and texture resolution on the practice range

**Question.** The viewer's practice-range scene reports 55 placeholder draws, 148 flat
fills and 3 material entries with no sRGB base colour. Which stage of the client's
material/texture path is not reproduced, and is each case an unresolved reference or an
unread renderer rule?

**What is known.** Models, looks, materials and textures open through
`GameData::open_asset`; 289 looks, 594 material entries and 120 textures decode. The
texture format switch (`0x142e372b0`), descriptor builder (`0x142e2d900`) and size walk
(`0x142e2dbb0` over `0x142e37070`) are verified units (`fn/TextureFormatFamilyBpp`,
`fn/TextureDescriptor`, `fn/TextureDescriptorSizeWalk`) at 100% branch coverage.
**Still open:** the loader `0x141dacf00` is read but not oracle-emulated, the chunk
accessors are install-checked rather than unit-verified, the R16 upload has no live GPU
readback test, and **the material application and sampler path**. The descriptor size
walk's hazard (2026-11-06): the mip count is `field - bias` in 32-bit wrapping
arithmetic, so a 16-mip chain plus `bias > 0` asks for `2^32 - bias` levels; no caller
passes such a bias, so `verify_probe` refuses `bias > field` rather than generating a
case no client can complete. **Next anchor.** `formats/materials.md`,
`crates/ow-tank/src/material.rs`, `crates/ow-scene/src/lib.rs`.

## 13. v1 STU, replay payload, audio decode

**Question.** v1 STU has a synthetic unit only, and the twenty readable type-`0x063`
catalogs have no field layout the raw reader can use. The replay frame payload is Zstd
and is not decoded. Wwise audio metadata is read, no waveform.

**v1 does ship here (2026-11-20).** `ow-tank-content types` measures twenty readable
catalogs, all version 1, 176 instances. A v1 asset has no per-instance field bags, so
its offsets come from the class declaration - which the raw reader lacks, hence
`assets=0 longs=0` while the typed layer reads 2,918 GUIDs from
`0x0460000000000001`. The client's own v1 class schema is the next anchor. **Sound bank
container read (2026-11-20):** `WwiseBankHeaderParse` (`0x1428fc300`) and
`WwiseBankLoad` (`0x1428fa3a0`) are `ow_tank::wwise_bank`, and all 1,045 readable
type-`0x043` assets parse (version `0x91`, `BKHD+HIRC`); the header XOR key table at
`0x144293db8` is zero-fill with no writer, so the XOR is the identity here. Remaining:
the `HIRC` object graph, the `STID`/`STMG`/`ENVS`/`PLAT`/`INIT` bodies, and no bank here
carries `DIDX`/`DATA`. **Next anchor.** `formats/stu.md`, `formats/replay.md`,
`formats/sound.md`.

## 14. CASC: the container path after the eleven verified leaves

**Question.** The eleven leaf units (`Salsa20Xor`, `Salsa20StateInit`, `Md5Transform`,
`DynamicIndexHash`, `DynamicIndexKeyHash`, `EncodingHeaderParse`, `EncodingFindCKey`,
`EncodingFindEKey`, `EncodingPageIndexSearch`, `CdnIndexPageSelect`,
`CdnIndexFooterParse`) are verified, and the bucket hash, segment/archive selection,
entry search, key-state intervals, resident resolve and CDN index layout are read and
install-tested. Which client functions remain?

**Status.** The path is read and install-tested end to end; the CASC suite is **35/35
verified** (35 unit descriptors). Pinning measurements: 1,147,132 real keys at salt 0
and 1,488 archive-header placeholders at salt 1, no unmatched entry, all 806 duplicate
pairs resolving to the header entry; the encoding walk over all 16,025 + 10,519 pages
(1,714,571 ckey entries, 1,714,573 ekeys and espec entries, 29,694 strings, 26,544 page
hashes equal to MD5 of the page body); all 2,560 index pages (53,760 slots) with zero
hashes, so the positive page path is synthetic-only here; 1,146,326 unique salt-0 keys
yielding 1,146,325 type-`0x0F` BLTE containers, one non-BLTE orphan and 1,714,597 chunks
(`N` 284,878, `Z` 1,386,658, `E` 43,061) with no `0x10`, no direct container and no
outer `4` block; the four CDN indexes matching the footer formula exactly (260,173,908 /
48,616,028 / 576,828 / 90,668 B; 63,149 / 11,800 / 140 / 22 pages); the page cache
proving a small record (33,885 stored / 33,855 payload) is one page read then a hit and
a large one (248,182 / 248,152) is head + one direct whole-page run + tail, 17 distinct
pages leaving 16 resident. Documentation: `docs/casc-1to1.md`, `formats/casc.md`.

Open, in blocking order:

1. **The CDN transport + index fetch queue.** The oracle supplies no OS services, so
   these cannot become five-stage units: each reaches an IAT slot (`WinHttpReadData`
   `0x142521d70` calls `[rip+...]` at `0x142521da2`/`0x142521dac`/`0x142521dd8`;
   `CdnIndexFooterLoad` `0x1424dabb0`, `CdnIndexFileLoad` `0x1424dad20`,
   `CdnIndexBufferAdopt` `0x1424db020`, `CdnIndexFetchState` `0x1424e8f20` reach
   `0x142521c70` or `0x1424d9800`), a virtual slot (`CdnClientDtor` `0x1424b0a90`
   `call [rax+0x30]`; `CdnIndexBufferStore` `0x1424da4c0` `call rax`), or a runtime lock
   global (`CdnResolveComplete` `0x1424b0c50` -> `0x142694c20`/`0x142694c50`,
   `CdnClientCtor` `0x1424b0970` -> `0x142694c30`, `CdnResolveLocation` `0x1424b0cc0` ->
   `0x1424b0be0`). Each faults in the emulator; unlocking the set needs an IAT-stub
   feature (fake handle table and a read callback), which does not exist today. Two
   neighbours are not blocked and are the next candidates: `CdnConfigParse`
   (`0x1424ce680`, calling only direct in-image functions) and `CdnIndexInit`
   (`0x1424da340`, 125 B) - the latter has no shipped 0xa4-byte object, so it would prove
   state no shipped code uses and stays open.
2. **`CdnIndexPageResident` (`0x1424da590`, 401 B)** is read but cannot be a five-stage
   unit: the streamed branch starts an HTTP range read (`0x142522870`), waits on it
   (`0x142522380`), requires the full page and hashes `checksumSize` bytes against
   `index+0x88 + index+0x7c + checksumSize*page`. Those branches need the network stack;
   the whole-file branch is already exercised through `fn/CdnIndexPageSelect`.
3. **Two remaining walls:** `BlteFrameHeaderParse`'s (`0x1424a90e0`) three IAT
   allocations, and the four page-cache entry points that take the client's mutex
   (`PageCacheInvalidateAll`/`PageCacheInvalidateRange`/`PageCacheClose`/`PageCacheInit`
   -> `0x142694c20`/`0x142694c50`). `PageCacheRead` (`0x1424fb1c0`) is unread, which is
   why the typed `PageCache::find` + `claim` split stays: the client hands back a
   *matching busy* slot with usable 0.
4. **The page-table writer** (`DynamicIndexPageInsert`, `0x142511d20`) is read but not
   implemented: all five type-3 call sites pass a null range (e.g. `FUN_142500430` at
   `0x142500541`), so the record's location and size come from uninitialised stack
   slots, and the writer is allocator/I/O state the read path never calls.
5. **The batch wrappers** `0x1424b0e50`/`0x1424b0ef0` are read only at expression level,
   and the config-to-slot wiring is an inference.
6. **Unmodelled edges:** the `E` inner modes are unreadable with this 63-key keyring (six
   distinct ids in the 32nd-key sample), so LZ4's proof is synthetic only and an inner
   `4` cannot be ruled out; `EncodingSectionsRead` (`0x1424d1c60`) has no harness unit
   because it allocates through a vtable and submits/reaps five reads through the
   container's I/O engine and lock; writable empty-file creation, the >4 GiB and mode-2
   zero-size edges and the short-read continuation are not modelled; type `0x10` is
   absent from the install; the CDN HTTP transport remains a TACTLib port with no real
   endpoint test.
7. **The `guardedBy` harness form** is still open: it changes harness verdict behaviour,
   so it takes a `HARNESS_VERSION` bump and re-proves everything. (The gap it would close
   - a conditional branch inside a block a declared dead guard skips has zero observed
   edges - is already handled by the measured ceiling: `fn/DescriptorVisitFields`
   measures 4 of 5 countable sites (80%) and its gate is 80, the convention
   `fn/DynamicIndexFindEntry` and `fn/MeshSweep` use.)

**A virtual slot is not the blocker it was assumed to be (2026-11-21).** Measured on the
descriptor walk `0x1421cdfd0` (`call [rax+0x48]`): the emulator executes the dispatch,
three entries giving three calls and no fault (`python dev/vtable_dispatch_probe.py`).
What faults is a slot holding a `0x140000000`-based address - the frame the shipped
`.rdata` vtables are written in - while the oracle maps the image at `v2b`. A unit can
prove such a function by supplying a slot whose address is in the oracle's frame (as
`fn/DescriptorVisitFields` does with the image's own `mov [rdx],rcx; ret` at
`0x142142cee`). The remaining tier-C question is **provenance**.

**Next anchor.** `docs/casc-1to1.md`, `formats/casc.md`,
`crates/ow-casc/src/pagecache.rs`, `crates/ow-casc/src/container.rs`,
`crates/ow-casc/src/encoding.rs`.

## 15. The renderer: D3D11 production path, pass list, draw list and pipeline selection

**Question.** What is the client's per-frame pass sequence on its **D3D11 production
path**, how is the world draw list built (visibility, sorting, instancing, per-object
constants), how does a material's shader group pick a code GUID/tier and a pipeline
state, and what layout does the input assembler consume? The D3D12 backend is the
**beta** path ([`renderer-d3d12-plan-2026-11.md`](renderer-d3d12-plan-2026-11.md)).

**Status.** 2026-10-31 fixes D3D11 as the 1:1 target. Read (`formats/renderer.md`): the
device, swap chain, back-buffer texture and RTV/SRV/UAV, frame step order, shader
object, pipeline create, constant-buffer allocation and the 64-opcode replay (opcode
table `0x142671154`, record opcode `+0x10` / size `+0x14`), plus the D3D12 beta device
(`0x1434904a8`, `CreateDevice` `0x14267b5b0`, `0x142654160`, the `0xb000` flags,
`CreateGraphicsPipelineState` `0x14265bed0`, pipeline library `0x14265c720`). Not read:
the engine-side pass sequence, the draw-list builder and the material->pipeline join.
D4's executor and D5's nine context handlers are implemented and synthetically tested
(`crates/ow-render::replay`, `0x0c`/`0x0d` in `ow-render::state`). Corrections that
matter: `0x04` is Map/Unmap and the depth clear is `0x08`; `0x0c`/`0x0d` are the RTV
bind/unbind pair (`OMSetRenderTargets` at `0x14266e54d`/`0x14266e6ba`); `0x387` is a
batch submission, not a draw. D3D12 negatives: no pass-name or render-graph strings
(`GBuffer.*` are DLSS parameters), `d3dcompiler` absent, no `0x086` shader-instance
asset.

Open, in blocking order:

1. **The 53 open opcodes**, chiefly the deferred constant-buffer/shader-resource caches,
   the per-draw `FUN_142674980` state flush and the query/annotation path. The
   `0x0c..0x1b` batch is read: the other fourteen each dereference an out-of-band state
   block or descriptor array, and the six constant-buffer / six shader-resource binds
   defer to the end-record flush. Anchors: alias-unbind test `FUN_14265fb90`; stage cache
   populate paths `FUN_1426781b0` (SRV) and `FUN_142676130` (constant buffers); per-stage
   flushes `0x142678bf0`/`0x142678570`/`0x142678710`/`0x142678d90`/`0x142678a50`/
   `0x1426788b0`; CB flush `0x142660620`. The population path is open: `0x16..0x1b`
   compare the cache slot with the element's first qword and enqueue the descriptor but
   do not write the slot; the binder that writes it and issues `*SetShaderResources` is
   not read.
2. **The engine-ring consumer** and the writer of `renderer+0x1c0`/`+0xc1f0`. The batch
   A/B record layout and the CPU->GPU / GPU->CPU transfers are modelled in
   `ow-render::batch`; the item arrays and the consumer that turns them into draws are
   open.
3. **The engine pipeline-cache caller** and the material group's parallel code/source
   index rule.
4. **The model render-mesh loader's input elements** and the stream-list builder
   (item 16).
5. **The outer caller** that orders the three shared frame slots, the D3D11 fence/query
   wait body, the engine pass writer and the swap-chain RTV bind.
6. **Proof:** a memory capture is possible and was done (50+ cold-page captures, merged,
   recovered the image this repository emulates) but **live hooking is not** - observing
   the client's own D3D11 call sequence means instrumenting the running executable, which
   the anti-cheat stops. So there is no API call trace; a handler is proved by its read
   expression plus synthetic record streams. D1-D4 and the D5 clear/viewport/`0x0c`/`0x0d`
   handlers are implemented and synthetically tested; they are not capture-compared, and
   D10 is not provable.

**Next anchor.** `formats/renderer.md` ("D3D11 staged plan"), `FUN_14266c690`,
`0x142671154`, `FUN_141ef8140`, `FUN_141f0caa0`, `FUN_142667be0`, `MrnmHandler`
(`0x141b88f10`), `crates/ow-render/src/{batch,state,replay}.rs`, `FUN_14265fb90`,
`FUN_1426781b0`, `FUN_142676130`.

## 16. The model render-mesh consumer: elements to input layout

**What is read and verified.** The model chunk table (`0x141b5e1e0` sizing,
`0x141b5df70` load) with its per-tag version gate; `MDLC`'s material list
(`MdlcMaterialRead` `0x141b88cb0`); `MSTU`'s `{u64 offset; u32 size}` header
(`0x141b88df0` -> `FUN_1421d88c0`); and `MRNM` end to end - `FUN_141b893e0`,
`FUN_141b89390`, `MrnmHandler` `0x141b88f10`, each a differential unit against
`crates/ow-tank/src/mrnm.rs`. Page: `formats/model.md`.

**What is open.**

1. **The element record is read; the value decode is not.** The record is
   `{u8 semantic, u8 index, u8 format, u8 stream, u32 packed}` with
   `offset << 12 | stride << 22`, both packings read from `FUN_14210c450` and the
   per-format byte sizes checked over 637 records on 68 models with zero disagreements.
   Not read: the **value conversion** - the image contains no CPU half-float conversion
   instruction, so D3D11 converts. `ow-tank`'s floats are the viewer's reading; its SNORM
   follows the GPU rule `max(x/127, -1)`. The writer's format bytes are `0x02`, `0x03`,
   `0x04`, `0x09`, `0x0c`, `0x13`; `0x13` occurs in no model file and stays undecoded
   rather than guessed.
2. **The input-layout builder.** `CreateRenderPipeline` (`0x142667be0`) builds the
   `D3D11_INPUT_ELEMENT_DESC` array from a **prebuilt** list (element 0x20 bytes,
   semantic `+0x10` defaulting to `"Attr"`, engine-format byte `+0x04` through the
   64-entry table `0x1434965d0`, offset `+0x08`, index `+0x00`/`+0x18`); it builds none
   itself. The list's builder is not found and is the only missing piece between the
   file's format byte and the engine enum. Empty searches: no 13-entry model-format ->
   engine-format table; no code outside the renderer shifts `packed >> 12`; the
   descriptor arrives through `param_3+0xb8` already filled.
3. **The runtime block's non-geometry fields.** The `+0x00` qword (OR of each submesh's
   `+0x28`, skipping `-1`), the five `0x1c`-byte header blocks and the `-1` initialisers
   are copied by the verified handler but nothing read consumes them.
4. **The MDLC differential unit.** The material extraction is a 1:1 copy of
   `MdlcMaterialRead`'s loop and pinned by a synthetic offset test, but has no harness
   unit: the function writes a model object whose tail size is computed by a function
   with no Ghidra entry (`0x141b88e30`), and its two source pointers are absolute, which
   the harness's relocation model cannot express.
5. **The LOD pick's last link.** Runtime `+0x92` is a level set: `0x141b40be0` unions it
   (skipping `0` and `0x7f`), `0x141b3def0` masks by availability, the lowest/highest
   bits become `+0x20e`/`+0x20f`, and `0x141b3ce00` picks the level per instance from
   distance and quality. `Model::finest_level` implements the bit test. Open: the
   **inclusion predicate** - the draw path passes the byte into the draw record at
   `+0x134` (`0x141e20d10`) and no byte reader of that field was found, so `bit i` versus
   `== 1 << i` is inferred. Anchors: the consumers of `+0x134` and the sort comparing the
   per-item float in `0x141f55f60`.
6. **The bone-index join.** `MsklTableBuild` (`0x141b894d0`) is read (table sizes;
   `ModelChunkLoad` stores the block at model `+0x08`), and the install proves what the
   tables *are*: on all 7,328 skinned model assets the Lookup is a permutation of bone
   indices, `remap_count` is the largest raw blend index plus one, the inverse table maps
   every slot back exactly, and the geometry puts the dominant influence a median 0.122 m
   from its vertices through the Lookup versus 0.591 m through the raw index
   (`bonemap_probe`). **Open: the consumer** - no client function joins a vertex's blend
   index to a bone, so three things stay the reference's: the submesh `BoneIdOffset`
   addition (`raw + +0x82`; `0` on every install submesh), the index bound, and `0xFFFF` =
   "unbound". Anchors: a reader of the runtime skeleton's `+0x48` (Lookup) or `+0x50`
   (inverse), or the buffer upload that hands the remap to the vertex shader. Empty
   searches: a u16 load at `+0x6a` occurs in seven functions and none builds a palette;
   `word ptr [reg + reg*2]` against a `+0x48` pointer load gives 106 functions, none in
   the model path.

**Next anchor.** The pipeline descriptor's builder: walk back from
`CreateRenderPipeline` (`0x142667be0`, through the device vtable at `0x143497040`) and
find who fills `param_3+0xb8`'s element lists - the join between a model's element record
and the engine format table at `0x1434965d0`. Also that vtable slot's caller and the
0x20-byte element-list allocator (count `+0xc`, array `+0x10`). `formats/model.md`,
`formats/renderer.md` R10.

## 17. Effects: the runtime record and the array sub-chunks

**Question.** The effect layer is read on the payload side - the `EFCT` root, the
0x34-kind table at `0x143610490`, the per-tag payload copies in `FUN_142e4a780` and the
seven components with a GUID (`docs/formats/effects.md`). Not read: the destination -
the runtime record the builder fills, its fields' meaning, and the consumers of the
four array sub-chunks. **What is known.** The builder allocates its record through
`[param_1+0xa8]+0x30` and fills it per kind; `FUN_142e4fbe0` copies five arrays and
`FUN_142e50110` a `u16` array plus a byte array; the fixup `FUN_142e4e8e0` converts
stored offsets to pointers first. Five tags (`ECMP`, `ECSS`, `ECAT`, `ESHT`, `ECCV`)
have no read site in the image - editor-side data. **What would settle it.** A caller
of `FUN_142e4a780` that consumes the runtime record (its `+0xb8` kind is what the
system switches on) and the consumer of `+0x1c`-style array fields. **Next anchor.**
`docs/formats/effects.md`, `crates/ow-tank/src/effect.rs`,
`crates/ow-tank/tests/effect_real.rs`, `FUN_142e4a780`, `FUN_142e4e8e0`.

## 18. The frontend pipeline: menu, mode, map, character select, spawn

**The answer (2026-11-08).** The front end is not native UI: the menu, mode selector,
character selector and custom-game browser are web pages in an **embedded CEF browser
inside the game process**, talking to the engine through a JSON callback bridge whose
vocabulary the client names itself (`onConnected`, `onDataPost`,
`onRegisteredFunctionCalled`, `onPageLoadBegin`/`Completed`, `onJavascriptDialog`, at
`.rdata 0x143616040..0x143616640`; validator `0x142ec6cb0`). The page's content comes
over bnet (API-gateway protos `0x143146e60`), and the mode/hero rules are the custom-game
descriptor (`CustomGame.proto`, `0x1435f1767`). The router `RouteBrowserMessage`
(`0x142ed1be0`, 4092 bytes over three `.pdata` fragments) is read in full: it parses the
JSON envelope, requires the integer `type` field (`0x143437678`) and dispatches **50
numbered messages** (service `0x00..0x1a`, client `0x1b..0x31` incl. `OnDataPost`
`0x21`, `OnRegisteredFunctionCalled` `0x23`, `OnJavascriptDialog` `0x2e`,
`OnJavascriptConsoleMessage` `0x2f`, `OnSchemeLoadBegin` `0x30`); the table is in
`formats/frontend-pipeline.md`. The developer overlay is **Dear ImGui, docking branch**,
compiled in (`.rdata 0x14328fa10..0x143290b30`), its label text encoded in the CVar name
table. Also read: the map-start sequence `0x14054fbe0` -> `RunMapLoadEntry 0x14055a0f0`
-> `0x14055abc0` / `0x14055a8c0` -> `[[0x143b796a8]+0x240]` -> `0x1406c1bc0`; and
`GetPlayerComponentByIndex 0x14214dcc0` (640 call sites).

**The rules are read as data.** Each team of a mode carries `m_availableHeroes`
(`0x59C86C8D`) - the empty marker `STU_D1DC7C55` (every hero) or a whitelist
`STU_3C14F504`/`STU_C45DE560` whose `m_heroes` (`0x056D3E39`) names them; all four pool
classes are runtime component types (stub block `0x1402dc690`..`0x1402dc990`). Measured:
Practice Range = empty marker, Mei's Snowball Offensive = a one-hero whitelist, Stadium =
one whitelisted team and one open team - read and tested in `ow_tank::hero_select` and
written up in section 4a. **The mode's applied hero:** each team's controller graph
(`m_controllerScript` `0xA2781AA4`) carries one `STUStatescriptStateHero` (`0x91428992`)
whose `hero` input is `STUConfigVarDynamic` (`0x4B093107`) `m_identifier` **940**.
**Per-mode count (2026-11-15): 88 modes with a hero rule (87 reading 940, 1 literal, 49
with none)**, pinned by `hero_pick_real::every_mode_reports_one_hero_rule`;
`ow-client --list-modes` / `--mode` read a chosen mode's roster, rules and applied hero.
The state's component type is stub `0x140402690`, size `0xF0`, interface `0x14404EEC0`.
**The hero asset's own selector fields:** display name (`m_0EDCE350`, type-`0x07C`),
playable marker (`m_64DC571F`; the practice roster is 135 hero assets, 54 playable and 81
NPC) and the movement row (`ow_tank::entity::MoverRow`). **The variable pool**
([`formats/statescript-vars.md`](../formats/statescript-vars.md)): a 16-bucket table keyed
by `identifier & 0xF` with one `0x10`-byte entry per identifier,
`StatescriptSlotResolve 0x142157910` inserting on a miss, ten getters and `0x142153770`
writing a *prioritised binding*. That closes "which table and which accessor" and **kills
the immediate-scan method**: 940 is **never an immediate in the code** (all 70 `0x3AC`
sites are displacements or unrelated constants), so `dev/data/rea/imm940.json`'s 154
candidates cannot contain the writer. **Anchors added 2026-11-15** (seams only): the hero
state's registration `0x140402690` (class `0x91428992`, ctor `0x1417AFC20`, field adapter
`0x1417B0250`, interface-fill `0x1417ADE10`, callbacks `0x14176B3C0`/`0x14174A2E0`,
vtable `0x143247B80`, interface table `0x14404EEC0` in BSS), its **23** interface ids, and
the dynamic-variable class's registration `0x140184AA0` (`0x4B093107`, ctor `0x1411358F0`,
vtable `0x143177FA8`); the pool is `StatescriptVarPoolConstruct 0x1421530B0`.

**The selector's animation is blocked on one stage.** The character body's idle is *not*
one clip: Tracer's character set `0x0040000000000002` item 1 names `0x0A00000000000053`, a
**pose** (198 records, zero tracks with more than one key), and the animated clips live in
items 3 and 6, where applying them directly folds the rig - the missing **reference
skeleton + final retarget** stage, as on the FP rig. Order: (a) the `0xC76044CD` bone set
naming the reference rig, (b) `FUN_140d41750`'s retarget case, (c) "which item is the
standing idle". Detail: `formats/animation.md`.

**What is open, in blocking order.**

1. **The host's two doors.** `onDataPost` (`+0x218`) and
   `onRegisteredFunctionCalled` (`+0x238`) are the only ways a page click reaches the
   game; whoever fills those two slots of the browser host object is the front end's
   gameplay entry, and that producer is not found. The validator `0x142ec6cb0` only reads
   the config it is handed. This is the cheapest next read.
2. **The map-start tail.** `0x14055abc0` and `0x14055a8c0` (452 and 754 bytes) are read
   only by their callees; the tail is obfuscated.
3. **The spawn write.** The write side of the player component array - who sets a player's
   position and hero - is not found; the accessor is inlined at 640 sites, so the work is
   a store census that closes by reading the spawn message's consumer.
4. **The 940 executor and the hero state component's consumer.** `spawn`, `heroselect`,
   `modeselect`, `practice`, `training`, `workshop` are 0 hits in the whole module image.
   Item 4's roster, names, marker and movement row are read and `ow-client` applies them
   as a declared viewer default; its other half closes by reading what the spawn does with
   the hero id.

The queue and the four reads in order:
[`hero-plan-2026-11-21.md`](hero-plan-2026-11-21.md).

## 19. The asset-type registry: job id -> the loader that fills it

**Answered 2026-11-11.** `JobForType` (`0x141fd8300`) indexes the u32 type table at
`0x143a7c3a0` (403 types, `0x00..0x192`) and returns the qword in the job table at
`0x1441b3cb0`. The job table is zero-fill, so the job object behind a slot exists only at
runtime - but `0x141fd89f0` is the call that *fills* a slot, so its callers are the
registration functions, and the descriptor each passes holds the job id at `+8`, the
**load** callback at `+0x48` and the **release** callback at `+0x78`. 32 of the 33 jobs are
resolved (whole table in `docs/formats/asset-types.md` 1b, printed by
`python dev/fn.py jobs`); the write was invisible to a displacement scan because the slot
address is computed with a `lea`. 33 job ids are used (`0..39`, with gaps); job 10 serves
194 of the 403 types; 163 types map to job 0 (no loader). Two inferred claims are
confirmed: the material asset (type `0x008`) is job 2 with loader `0x141b1a8e0`, and the
material data (type `0x0B3`) is job 28 (`0x141b1a7b0` / release `0x141b1a790`).

**Still open.** Job 4 (type `0x27`): its registration stores the job id in a way this read
does not resolve. The descriptor's other fields are not read - only `+8`, `+0x48`,
`+0x78`. The registration functions also deobfuscate the asset's **name** with the
XOR-with-a-key loop `formats/chunk-kinds.md` documents (the first, at `0x1439a70a4`, is
`MODEL`), so every registered name is decodable - but the names are not listed yet.

**Next anchor.** `0x1441b3cb0`, `0x141fd89f0`, `0x141b19160` (one registration),
`docs/formats/asset-types.md`, `dev/fn.py jobs`.

## Tokens dropped with the narrative

Kept here so they stay greppable; the sentences that carried them are in git
history (`git log -p -- docs/archive/open-questions-2026-11-21.md`).

`0x100000000`, `0x140543480`, `0x14068f1aa`, `0x140cb92f3`, `0x140cb92fa`, `0x140cb9b5f`, `0x140cb9b66`, `0x140cc079d`, `0x140ce0863`, `0x14203dbd9`, `0x14203e0fe`, `0x14212db80`, `0x14214170e`, `0x1421ce057`, `0x1424cc390`, `0x1424cc490`, `0x14265fb90`, `0x142666980`, `0x1426a0f20`, `0x142f817a0`, `0x207ffc50`
