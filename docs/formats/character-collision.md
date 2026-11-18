# The character's collision path

What happens between "the mover wants to move to P" and "the body is at Q": the
sweep, the solver's pair walk, the per-plane resolve, the narrowphase, the hit
policy and the shape pools. The world those queries read is
[`static-collision.md`](static-collision.md); the wrapper's dispatch table is
[`shape-narrowphase.md`](shape-narrowphase.md); the mover itself is
[`character-controller.md`](character-controller.md).

The session research that derived this page is in the history of
`docs/formats/character-controller.md` and `static-collision.md`.

## The sweep

```text
RunCharacterControllerSweep 0x142cbcee0
  -> thunk 0x142cf5660
  -> CollisionSolver 0x142cf3f80
```

`RunCharacterControllerSweep` `0x142cbcee0..0x142cbcf6f` takes the world handle
and the frame's displacement; the solver's body is `0x142cf3f80`
(`0x142cf3f80..0x142cf42da`, four `.pdata` pieces). There is no vtable dispatch
and no call into the scene-side model-mesh query.

## The solver's pair walk

The walk branches at `0x142cf3fa6` (rigid path) / `0x142cf3fc1` (character path).
The rigid path builds a pair list with `0x142cb5260` and queries with
`0x142cc4cd0`; the character path runs the pair loop:

- the pair array is allocated at `0x142cf43c9` through the runtime allocator
  `0x142cadee0` and stored in the body;
- the loop is at `0x142cf43f0`: for each pair, the pair getter `0x142cbb260`
  returns a byte, the fixture's handle is decoded with `0x142cb9d60`, an empty
  world slot (`shr rcx, 0x30` against `0xffff`) or an invalid body is rejected,
  and the body is looked up with `0x142cc5730`;
- per shape, `0x142cc5890` iterates the body's shape records and
  `0x142cc5600` produces the contact plane and the triangle fold;
- `0x142cd4610` rebuilds the body's broadphase entry at the new position.

## The resolve

The resolve loop accumulates a factor over the contacts (`0x142cd4a79`), then
pushes the target out of each plane (`0x142cf50f0..0x142cf52b6`):

- `requested = old + block[0x00..0x10]` (`0x142cf4229`, `0x142cf422d`). The
  block's `+0x10` is zero, so the `dt * block[+0x10]` term is a test, not a push
  (`0x142cf41ba..0x142cf41ce`);
- the result record is written at `0x142cf46dd` (normal quad), `0x142cf46e2`
  (limit), `0x142cf46e7` (accumulated push, zeroed) and `0x142cf46ec` (body);
- the offset is `0x142cf451c`, signed by the direction of the pair, and is the
  record's `+0x18` distance (`0x142cf4524`) reduced by the minimum over the
  record's faces — the face count at `+0xf6` (`0x142cf4514`);
- the plane loop's epsilon is `0.005`; the correction is measured against the
  **stepped** position (`0x142cf49bb`, `0x142cf49d8`) and applied as
  `body[0x10] + motion * factor` (`0x142cd4b0a`);
- an infinite or NaN position (`0x142cd4ac0`, the exponent field) discards the
  whole update and keeps the old one;
- `0x142cf49f9` projects `resolved - old` onto the block's `+0x20` byte.

`MeshSweep` (`0x142caed30`) has the opposite convention for a touching contact:
it reports nothing. The solver reports it. That difference is in the client, and
`ow-sim` reproduces both.

## The narrowphase

`0x142cfc090` writes the contact record:

| offset | content |
|---|---|
| `+0x00` | the point |
| `+0x10` | the normal |
| `+0x20` | the shape's head (`0x142cc9f76` copies it) |
| `+0x80` | the seventh argument (`0x142cfc219`, stored at `0x142cfc223`) |

The candidate budget starts at `1.0` (`0x14306ad20`) and shrinks:
`cmpltps` against `[rbp+0xc0]` at `0x142cfc3f8` with `movmskps`/`cmp`, then
`movaps [rbp+0xc0], xmm2` at `0x142cfc429`. The sweep continues past the
touching contact at `0x142cc9d51`.

`CapsuleNarrowphase` (`0x142cfc090`) is shipped as
`ow_sim::collide::capsule_narrowphase` with its gather `0x142cfcba0` and the
runtime's height-field gather `0x142cd0180`. **Its ledger verdict is
`inconclusive`** (85.7% of a 100% coverage gate, one missed block), so the
2026-11-12 verdict does not stand as written.

Verified leaves around it:

| function | address | unit |
|---|---|---|
| shape box transform | `0x142cd5c80` | `fn/CollisionShapeBox` — 264 cases, 9/9 mutants |
| shape head | `0x142cb8950` | `fn/CollisionShapeHead` — 120 cases, 6/6 mutants |
| mesh shape record | `0x142cae540` (`MeshShapeFill`) | dword-for-dword test in `mesh_shape.rs` |
| narrowphase wrapper | `0x142cc1610` | `fn/ShapeNarrowphase` — 264 cases, 11/12 |
| GJK closest point | `0x142cc9460` | `fn/ClosestPointGjk` — 264 cases, 12/12 |
| shape dispatch | — | `fn/ShapeDispatch`, `fn/MoveCharacterControllerShape` |

The four gather/appender leaves `0x142cfcba0` (mesh gather, 384 B),
`0x142cd0180` (height-field gather, 288 B) and `0x142cd00c0` (candidate append,
38 B) are read, not separately ported; the first two are inside the capsule
unit.

## The query driver

`0x142cbd510` (`fn/QueryDriver`, 208 cases, coverage 10/10 reachable of 11 sites
with one declared dead edge, 11/12 mutants) is the collision query:

- four passes over a sweep AABB, then the moving-box test, the worklist and the
  leaf call;
- the return is the folded **motion quad**, not a hit counter, and the fold is
  **two** quads: `XMM6` is the per-lane `minps` that is returned, `[rbp-0x40]`
  the comparison operand rewritten only on an all-lane hit;
- the pass's reach is scaled by `fold_cmp`, not by the block's motion
  (`0x142cbd643`);
- the worklist grows through the global allocator object at `0x144188200`, which
  is zero in the offline image, so the realloc's copy and the free are unproven.

`ow-sim::collide::query_driver` implements it behind a `QueryWorld` seam.

## The hit policy

`0x14202c580` -> `0x14202bc90` decides what a hit means; the contract is
`(hit, packed, ctx) -> 1/2/3` (`NO_HIT`, `ACCEPTED`, `REJECTED`). It runs the
world gate, the layer/exclusion filter `0x1420af950`, the decoded geometry-key
dedupe, and a `0x50`-byte record fill for mode 1; mode >= 2 classifies on
`hit[0]`.

The world is `Option` because the client's null-world branch skips both the
geometry decode and the optional filter. Two obfuscation details are reproduced,
not simplified away: `decode_geometry_pointer` (`0x14202beba`) with constants
pinned by a round-trip test, and the entry/key chain including the two
anti-tamper globals (`[0x143b79598+0x198]`, `byte[0x1438480f3]`) taken as
`key_mix`/`key_salt`.

`ow_sim::policy` implements it (12 tests). The harness unit
`fn/CandidateHitPolicy` is still pending: it needs a seeded geometry object.

## The shape pools

| function | address |
|---|---|
| `DmWorldConstruct` | `0x142cbeb70` |
| `ShapePoolAlloc` (+ types 1..4) | `0x142cb00c0` |
| `ShapeEntryFromDescriptor` | `0x142cb7f10` |
| `ShapeAddToBody` | `0x142cb3940` |
| `ShapeAddToOwner` | `0x142cd4ef0` |

Who fills them is [`shape-ingest.md`](shape-ingest.md).

## The character's own record

The record is built by `0x142cbcd40` (six callers, all mover/AI — one at
`0x140ca6123` inside `MoverAdvance`), whose second argument is the record
(`0x142cf35a0`). Its shape descriptor's constants and the world slot it lands in
are in [`static-collision.md`](static-collision.md) checks 11–12.

The world accessor is `0x14202f800`: it reads the `u16` at
`[node+0x620]+0x31f8` and returns `0xffff` when the node has no `+0x620` record.
`OwnerCreateBody` and `0x142cc3f50` both reject `0xffff`, so one gate
(`[node+0x454]` bit `0x200`) covers both the per-model bodies and the character.

## Open

- the state record's parent/pose (`[object+0x298]`, `FUN_140c71e10` param 3);
- the contact buffer's consumer and the step/ledge/slope path;
- `0x142cbd190(holder, [mover+0x650])`, called right after the sweep record is
  created — the per-frame rebuild question;
- the two unread narrowphase primitives (types 2 and 4+) and the sink push
  `0x142cc1450`;
- the capsule unit's missed coverage block.
