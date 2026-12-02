# The character mover

The mover is the client's first-person character controller: a component that
configures a larger character object, and an advance/invoker pair that
integrates the per-frame step. This page is the specification; the session
research that derived it is in the history of this file (`git log -p --
docs/formats/character-controller.md`), and the per-function state is in
[`../systems-coverage.md`](../systems-coverage.md).

Evidence class is **read** unless a line says otherwise. The per-frame collision
path is [`character-collision.md`](character-collision.md); the Domino world it
sweeps is [`domino.md`](domino.md).

## Current state

**Verified** (differential units, `ow_sim`): the ramp (`MoverRampVector`,
`MoverRampScalar`, `MoverRampScalarOffset`), the command (`BuildMoverPhysicsCommand`),
the wish spring and its transforms (`MoverWishSpring`, `MoverWishForward`,
`MoverWishInverse`, `MoverWishCopy`), `StateTransform`, `MoverStateVector`,
`DefaultMoverSettings`, `ApplyMoverSettings`, the 37-kind modifier evaluator
`ApplyStateModifiers`, `MoverGate`, the four position accessors, the controller
move (`MoveCharacterController`, `ApplyCharacterControllerMove`,
`SetCharacterControllerVelocity`), shape dispatch, the four bit-stream readers,
and the jump/land/take-off/ground/air hooks.

**Read, not verified**: the component schema, the update path, the velocity law,
the wish source, the config path.

**Open**: the state record's parent/pose (`[object+0x298]`, `FUN_140c71e10`
param 3), the config path's asset producer, the body's copy of the config block.

The viewer's walk is [`../systems-coverage.md`](../systems-coverage.md) row 27.

## The component

`RegisterMoverComponent` (`0x14017a680`) registers `STUCharacterMoverComponent`
(hash `0x6EFDBD73`, id `0x26`, size `0x130`, 52 fields); the constructor is
`0x14111b120` and installs the three vtables. Per-hero rows are typed as
`ow_tank::entity::MoverRow` (forward `19452F15`, side `CFD3E635`, back `61D6B4E9`,
crouch `0DDD18C3`, terminal fall `B74245E8`).

The component configures the `0x1c00`-byte character object. The fields this page
depends on:

| offset | meaning |
|---|---|
| `+0x10` | position |
| `+0xc0..0xcc` | the base axis: `(0,1,0,0)` at `0x14328cdd0`, written by `ConstructMoverBase` at `0x140ca3acc` |
| `+0xd0`, `+0xe0`, `+0xf0` | the state transform's rows (state record) |
| `+0x628` | the push-limit scale |
| `+0x650` | the per-frame rebuild argument (open) |
| `+0x10d0` | the ramp block |
| `+0x10fc`, `+0x1100` | the wish spring's state |
| `+0x1140` | the wish vector after the gate |
| `+0x1150` | the state-local basis rows |
| `+0x1510` | the state-local translation |
| `+0x1a88` | the iteration cap's other bound |
| `+0x1ad0` | `ceil(500000 / (double)[0x143871e08])` |
| `+0x1ad8` | the world record |

## The collision capsule

`ConstructMoverBody` (`0x140ca9730`) maxes the extent at construction; `0x140ca5db0`
writes `[+0x2e0] = max([+0x2e0], 2.1 * [+0x2e4] + [+0x2e8])`. `0x140cb7700` writes
`min(0.5, class radius)` into the capsule slot, and `ApplyStateModifiers`
(`0x140cbcbe0`) carries the same clamp on its guarded path. The reader's capsule is
`radius 0.5`, height `1.5`.

The walk sweeps this capsule; the sweep's bounds are `CollisionSweepBounds`
(`0x142cd5540`, verified as `fn/CollisionSweepBounds`), so a capsule contact
differs from a sphere contact at the caps. `ow-sim::walk` still sweeps a `0.35` m
sphere proxy for the viewer's own step; that is a viewer detail, not the client's
query.

## The vertical step limits

Two independent limits gate a step: the step height and the snap-down distance,
both read from the component's per-hero row. The viewer applies the same two
values; the difference is that the viewer's floor snap is its own code
(`ow_sim::walk::snap_to_floor`), not a port of the client's stage.

## The jump

`MoverUpdateFrame` `0x140cbb260` decomposes the usercmd's button word:

```text
jump   = (buttons >> 6) & 1        bit 6, 0x40    (0x140cbb630)
crouch = (buttons & 0x80) != 0     bit 7, 0x80    (0x140cbb63c)
```

and calls `FUN_140cc1060(body, &wish, jump, crouch)` at `0x140cbb6d8`. That
function is the command record's default handler: it computes the target as
`0x140c9e670(...)` minus `VariantPosition(world)` minus the ramp, then calls the
jump stage. Its body continues at `0x140cc10bd` (the `.pdata` entry stops at
`0x140cc10bc`); the argument setup for `FUN_140cc1440` is at
`0x140cc119b..0x140cc11b8`.

The state bits it drives:

| bit | mask | name | writer |
|---|---|---|---|
| 1 | `0x2` | crouched | `MoverSetCrouch` `0x140ca9100` |
| 2 | `0x4` | airborne | `MoverOnTakeoff` `0x140ca9190` |
| 3 | `0x8` | landing being resolved | `MoverOnLanding` `0x140ca9120` |
| 23 | `0x800000` | "in the air" | `MoverEnterAir` `0x140ca9150` |

`MoverOnGround` `0x140ca91e0` clears all three low bits at once. All three go
through `FUN_140cb3990`, the single-property query path.

**The law, read 2026-11-16.** The airborne prologue is `0x140cc148f..0x140cc155b`
and selects its arm on the `0x80000c` mask. The timer is
`body+0x1ad0 = ceil(500000 / (double)[0x143871e08])`. The gate is
`0x140cc1581..0x140cc15dc`. The impulse is `0x140cc15d5..0x140cc166a`, with
`axis` = `body+0xc0..0xcc`. The magnitude is `body+0x60c`. The vertical law
(`0x140cc1631`) skips the impulse while airborne and rising.

The target/local transform pair is exact:

```text
state_target(body, local)   0x140c9f300 : sum_i body[0x1150][i] * row_i + body[0x1510]
state_local(body, target)   0x140ca2740 : body[0x1150] = (dot3(d,r0), dot3(d,r1), dot3(d,r2), ...)
```

Both skip the transform when the matrix provider `0x140c9e740` returns false.
The provider reads a runtime slot (`[0x1441880e8]`, zero in the image, and
`0x1fffffff`), resolves the record through `0x140c9f000` and writes three 16-byte
rows plus a fourth at `0x140c9f110`; `0x140ca2740` subtracts the translation and
applies the inverse.

`ow_sim::jump` and `ow_sim::air` are the shipped ports; their unit list is in
[`../systems-coverage.md`](../systems-coverage.md) row 2.

## The update path

```text
MoverUpdateFrame 0x140cbb260
  -> state modifiers (ApplyStateModifiers 0x140cbcbe0)
  -> submit the physics command
  -> input build
  -> wish spring 0x140cc0dc0
  -> state vector 0x140ca5c50
  -> ramp (MoverRampVector 0x140ca75b0)
  -> SetCharacterControllerVelocity 0x142cbd1b0
  -> MoveCharacterController 0x142cd4bc0
```

`MoverAdvance` `0x140ca7f30` composes the target position and calls
`RunCharacterControllerSweep` (`0x142cbcee0` -> `0x142cf5660` -> ...); the
position comes back through `0x142cd5270`. The frame block it writes:

| block | solver | meaning | writer |
|---|---|---|---|
| `+0x00` | `+0x00` | the frame's displacement (four lanes) | `MoverAdvance`, the state transform |
| `+0x10` | `+0x20` | the frame duration | `0x140ca82d6` area |
| `+0x14` | `+0x24` | the push limit: `1.0 * body+0x628 * dt` | `MoverAdvance` |
| `+0x18` | `+0x28` | the epsilon, `0.005` (`0x3ba3d70a`) | `0x140ca831c` |
| `+0x1c` | `+0x2c` | the iteration cap: `min(step_state[0x94], body+0x1a88)` | `0x140ca830c` |
| `+0x20` | `+0x30` | one byte from `step_state[0x9a]` | `0x140ca8319` |

## The velocity law

Both update paths hand `state_transform(wish) + ramp_vector(body)` to the
controller: `0x140cbbdc2..0x140cbbe0b` adds `state + ramp`, and
`0x140cb5890..0x140cb58b4` adds `ramp + state`; both pass `body+0x10d0` as the
ramp block. The published value is re-imported as a world vector and converted
back into the wish space (`0x140cbf950`).

`ow_sim::frame` implements the law and is covered by differential units; there is
no live walker in this tree.

## The wish source and the fan

The input stage writes the `0x14`-byte usercmd; the wish source
(`0x140cb63c0` / the input builder `0x140cba3d0`) produces the wish by calling
the fan solver `0x140cb86c0`. The fan's expression:

```text
seed   = dot(pos - M*wish, body+0xc0)
         (+ dot(query - (pos - ramp), dir) when the state id is not the sentinel)
speed  = ((min(|body[0x1150].xyz|, max3(cap)) * 1.1) * (body[0xe8]*1e-6 * E))
         floored by body[0x5cc]
radius = max(body[0x65c], 0.35) * body[0x5b8] - 0.015
passes = 5-way at 72deg, 5-way at 72deg, N-way at 2pi/N
```

Each candidate is tested by `0x1420328c0` -> `0x14203dae0` -> `0x142cc45a0` ->
`0x142cbd510` (the collision query); an accepted candidate writes
`source+0x00` (wish) and `source+0x40` (gate) plus the `u16` index.

The fan's mesh-face refinement `0x140cc2290` has one caller, `MoverWishWriter`.
Gate: `0x142cba720(query+0x28) == 3`, so the ring runs only for a type-3 mesh. It
keeps the nearest candidate triangle within the running best with a
`1.1920929e-05` epsilon whose sign flips with the previous acceptance, and
re-tests the normal against the query's basis row unless bit 0 of the resolved
sub-shape `u16` is set. An accepted candidate writes `query+0x10..0x1f` (normal)
and `query+0x3e` (the `u16`) and returns a `bool`.

**The batch ring is not a candidate list** (closed as a negative): the ring at
`0x143c03a3d` is a visualiser gate, and the five-candidate loop with the
`out_dir.y < 0` gate is the fan's shape branch, not a third pass. The
back-transform snap is one snap of the accepted direction's `y` lane:
`s = -dot(n, end-start)`, `t0 = dot(start,n) - dot(out,n)`,
`t = (2r - r*r*s)*t0` with `r = RCPSS(s)`, `out.y = (start + t*delta).y`.

`ow_sim::fan` is the shipped port (both seed terms, the `+0.1` bias, the speed,
the radius, the 72°/`2π/N` rotations, both acceptance rules, the gate and the
three exits). MoverWishWriter's exact stage map — the extent, the entry contract
and every stage in execution order — is in
[`../../dev/data/notes/fan_stage_map.md`](../../dev/data/notes/fan_stage_map.md).

## The configuration path

The config block is read at the value level; both of its writing leaves are
verified. The asset producer, and the body's copy of the block, are open.

## Verification

`ow-sim`'s units are listed in [`../systems-coverage.md`](../systems-coverage.md)
row 2 and in `dev/verify_harness/units/`. Run one with
`python dev/verify_harness/cli.py fn/<Name>`; the verdict is bound to the bytes,
the source and the harness version, so editing either turns it stale instead of
leaving a green lie behind.
