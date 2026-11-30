# The two open narrowphase primitives: type 2 and type 4+

Evidence class: **read** (instruction stream of the current image,
`dev/data/offline_recover/module_offline.bin`, map VA = 0x140000000 + offset).
No differential verification exists for either yet, so nothing here is
"verified". Addresses are current-image addresses.

Both primitives are leaf calls from `ShapeNarrowphase` `0x142cc1610` through
the type dispatcher `0x142cb8d60`. Calling convention, in every case:

    rcx = pool element (record)
    rdx = the 0x50-byte answer record ("packed"), initialised by the wrapper
    r8  = the 0x78-byte query block built by the dispatcher
    r9  = the 0x20-byte shape world transform {position +0x00, quaternion +0x10}

Both return **AL** only: `AL = 1` hit, `AL = 0` miss. Neither writes anything
into `packed` on a miss, and neither invokes the hit callback - the wrapper
does that (`formats/shape-narrowphase.md`). The upper bits of EAX are not
defined on return; the callers only read `test al, al`.

The query block both of them share (read from the type-3 path and confirmed
identical here):

| block offset | meaning |
|---|---|
| `+0x00` | start, world |
| `+0x10` | end, world |
| `+0x20` | motion / fraction budget quad |
| `+0x30` | the caller's support-point array (stride `0x10`) |
| `+0x38` | support-point count (i32) |
| `+0x40` | a quaternion (the query's own rotation) |
| `+0x50` | expansion quad (the "margin") |
| `+0x60` | a quad the primitives forward untouched |
| `+0x70` | u16 layer mask |
| `+0x72` | u8 "hit while already inside" flag |

---

# TASK A - type 2, `0x142cd3c80`

## Stored extent is truncated

The `.pdata` root entry (`unwind 0x382b4a8`, `UNW_FLAG_CHAININFO`) covers
**0x142cd3c80-0x142cd3ce4 (0x64 bytes)** - the prologue only. The chain is:

| fragment | size |
|---|---|
| `0x142cd3c80-0x142cd3ce4` (root) | 0x64 |
| `0x142cd3ce4-0x142cd3ec6` | 0x1e2 |
| `0x142cd3ee1-0x142cd404b` | 0x16a |
| `0x142cd404b-0x142cd4151` | 0x106 |

The **true extent is `0x142cd3c80-0x142cd4151` (0x4d1 bytes)**; the epilogue
`0x142cd3ec6-0x142cd3ee1` sits outside the chain. Everything below was read
from the instruction stream past the stored 0x64 bytes.

Layer: the answer's `+0x38` is 0xffff both on the hit path and on the
"already inside" path; `+0x30` is -1; `+0x34` and `+0x3c..0x44` are zero.

## The element (pool `record+0x300`, stride 0x50)

Created by `ShapePoolAllocType2` `0x142cb6100`, filled by **`ShapeFillType2`
`0x142cd31f0`**, destroyed by `0x142cd35d0`, which frees the four arrays with
sizes `count0*16`, `count1*16`, `count1`, `count2*4` and nulls the four
pointers - an independent confirmation of the sizes below. `0x142cd35a0` is a
one-call wrapper that passes an identity transform (`0x14349aba0`) and
`scale = 1.0`.

`ShapeFillType2(dest, src, xform, scale = xmm3, allocator = [rsp+0x20])` reads
a *source* struct (`ShapeEntryFromDescriptor` `0x142cb7f10` passes
`src = [descriptor+0x68]`, `xform = descriptor+0x70`, `scale = entry+0x90`,
`allocator = world+8`) and writes:

| offset | type | meaning | where it comes from |
|---|---|---|---|
| `+0x00` | quad | the shape centre, world | `rotate_to_world(q, src[0x20..0x2c] * scale) + xform.position`. **Not read by the narrowphase.** |
| `+0x10` | ptr | `count0` world points, stride `0x10` | each = `rotate_to_world(q, src_point * scale) + position`; source `[src+0x00]`, 3 floats per point |
| `+0x18` | ptr | `count1` planes, stride `0x10` | each = `(R * n, d*scale + dot(R*n, position))`; source `[src+0x08]`, 4 floats per plane |
| `+0x20` | ptr | `count1` bytes | verbatim copy of `[src+0x18]` |
| `+0x28` | ptr | `count2` dwords | verbatim copy of `[src+0x10]` |
| `+0x30` | i32 | `count0`, vertex count | `src[0x2c]` |
| `+0x34` | i32 | `count1`, plane count | `src[0x30]` |
| `+0x38` | i32 | `count2` | `src[0x34]` |
| `+0x3c` | f32 | `scale^3 * src[0x38]` (a volume) | |
| `+0x40` | f32 | `scale^2 * src[0x3c]` (an area) | |
| `+0x44` | f32 | `powf(0.238732398 * scale^3 * src[0x38], 1/3)` - the equal-volume sphere radius | CRT `powf` `0x1426cea00`, exponent `1/3` at `0x14305ad70`, constant `3/(4*pi)` at `0x1435ecf30` |
| `+0x48` | - | not written | |
| `+0x4c` | i32 | the pool free-chain link | `DmWorldConstruct` |

So the source is a convex-primitive description: vertices (`+0x00`), face
planes (`+0x08`), a dword array (`+0x10`), a byte array (`+0x18`), an
untransformed centre at `+0x20`, three counts at `+0x2c/0x30/0x34`, a volume at
`+0x38` and an area at `+0x3c`. The narrowphase reads **only** `+0x10`,
`+0x18`, `+0x30`, `+0x34`; the byte array and the dword array have no reader in
this primitive.

## The gate

Two tests, in this order, both must hold for the analytic path:

1. `expansion = block[+0x50]`; every one of the four lanes must compare
   `<= 0.005` (`CMPLEPS` against the splat at **`0x1435ecf20`**, then
   `MOVMSKPS` == 0xf; an ordered compare, so a NaN lane fails).
2. `dword [block+0x38] == 0`.

Otherwise the primitive takes the GJK path. This is the same gate, with the
same constant value, that the type-3 triangle test `0x142cce430` applies (its
own copy of the splat is at `0x1435ecda0`).

## Path A - a segment against a convex given by its face planes

Transform both ends into the shape's local frame (the rotation is linear in all
four lanes; the client rotates each end *after* subtracting the position):

    S = R(start - xform.position)
    E = R(end   - xform.position)
    D = E - S        a difference of two rotations, not a rotation of the
                     difference - the two differ in the last bit

with `R(v)` the client's world->local rotation by `xform.quaternion`. Nothing
on this path uses the element's `+0x00` centre.

Initial state: `tmax = 0` (the splat at `0x142f84a00`), `tmin = block[+0x20]`
(the motion quad, four independent lanes), `best = -1`,
`nplanes = element[0x34]`. If `nplanes <= 0` the loop is skipped and the
"already inside" path runs.

Per plane `i`, with `plane = *(vec4*)(element[0x18] + 0x10*i)`, `n = plane.xyz`,
`d = plane.w`, in the client's own association:

    A    = (n0*S0 + n1*S1) + n2*S2      dot3(n, S), x+y then +z, splatted
    B    = (n0*D0 + n1*D1) + n2*D2      dot3(n, D), x+y then +z, splatted
    dist = splat(d) - splat(A)          signed distance of the start to the plane
    q    = (B0*B0 + B1*B1) + B2*B2      = 3*B*B, because B is splatted

`q` is compared with `COMISS q, eps` and the `JA` edge taken when `q > eps`,
`eps = 0x057A0000` at `0x143110818` (as an f32 `1.1754944e-35`; the effective
threshold is `sqrt(eps/3) = 1.98e-18`, i.e. "B is zero modulo denormals";
unordered also falls through to the zero branch).

**B non-zero:**

- `B < 0` in all four lanes (the point moves into the halfspace `n.p <= d`):
  update only when `dist < B*tmax` holds in all four lanes, then
  `tmax = dist / B` **and** `best = i`. That guard is exactly `dist/B > tmax`,
  so `tmax` is the running **maximum of the entry crossings**.
- `B > 0` in all four lanes: update only when `dist < B*tmin` holds in all
  four lanes, then `tmin = dist / B`. That guard is `dist/B < tmin`, so `tmin`
  is the running **minimum of the exit crossings**.
- any other lane pattern (mixed signs, or a NaN): no update.

**B zero (or NaN):** the sweep is parallel to the plane. If `dist < 0` holds in
all four lanes the start is strictly behind the plane and the query is
**rejected at once** (`AL = 0`, `packed` untouched, no further plane is
examined). Otherwise the plane is ignored.

After every plane, including the first: if `tmin < tmax` holds in all four
lanes the interval is empty and the query is **rejected at once** (`AL = 0`).
Because `tmax` starts at 0 and `tmin` starts at the motion quad, this single
test is also what bounds the entry above by the budget and the exit below by 0.

The convention this implies: the reported plane is the **entry** face, its
stored normal is the outward face normal, and the interior is `n.p <= d`.

### Path A hit (`best >= 0`)

    packed[+0x20] = tmax                                  the fraction quad
    packed[+0x00] = start + (end - start) * tmax          world point
    packed[+0x10] = rotate_to_world(xform.quaternion, plane[best].xyz)
    packed[+0x30] = -1 ; word[+0x38] = 0xffff ; dword[+0x34] = 0
    qword[+0x3c] = 0 ; AL = 1

The rotation of the normal uses the client's *mixed* operand order and must be
transcribed exactly (`rot3(v) = SHUFPS v,v,0xc9 = (y,z,x,w)`):

    cross  = rot3(v)*q  -  v*rot3(q)
    spin   = qw * v
    s      = spin + rot3(cross)
    cross2 = rot3(s)*q  -  s*rot3(q)
    out    = (rot3(cross2) + rot3(cross2)) + v

It is neither `rotate_to_world_point` (which writes `rot3(cross) + spin`) nor
`rotate_to_world_normal` (which computes `rot3(v)*q - rot3(q)*v`): a bit-exact
port needs this third form.

### Path A "no entry plane" (`best < 0`)

Reached when no plane ever raised `tmax`, or when `nplanes <= 0`:

- `block[+0x72] == 0` -> reject, `AL = 0`, `packed` untouched;
- otherwise the "hit while already inside" answer:
  `packed[+0x00] = block[+0x00]` (the start, unchanged); `n = start - end`; if
  `dot3(n,n)[0] > eps` then `n *= splat(1/sqrt(dot))`; `packed[+0x10] = n`,
  `packed[+0x20] = 0`, then the same `+0x30/-1`, `+0x38/0xffff`, `+0x34/0`,
  `+0x3c..0x44/0` tail and `AL = 1`.

Note the sign: `start - end`, not `end - start` as the type-0 inside path uses,
and the normal is not negated afterwards.

## Path B - the closest-point GJK

Taken whenever the gate fails. `0x142cc9460` is called as `(out, descriptor)`
where the descriptor is built on this frame exactly as the type-3 triangle test
builds it at `0x142cce6e8` - the same construction byte for byte, with a
different shape A:

| descriptor offset | value here |
|---|---|
| `+0x00` | `element[+0x10]`, the element's world point array |
| `+0x08` | `element[+0x30]`, `count0` |
| `+0x10` | `splat(0.01)` (`0x14311e0c0`) |
| `+0x20` | `block[+0x30]` (the support array) when `block[0x38] != 0`, else the block itself with count 1 |
| `+0x28` | `block[+0x38]` when non-zero, else 1 |
| `+0x30` | `max(block[+0x50], 0.01)` lane-wise |
| `+0x40` | **shape A translation = `xform.position`** |
| `+0x50` | **shape A rotation = `xform.quaternion`** |
| `+0x60` | shape B translation: `block[+0x00]` when the count is non-zero, else the zero quad |
| `+0x70` | shape B rotation: `block[+0x40]` when the count is non-zero, else `(0,0,0,1)` (`0x14349abb0`) |
| `+0x80` | `block[+0x10] - block[+0x00]`, the direction |
| `+0x90` | `block[+0x20]`, the motion |
| `+0xa0` | `block[+0x72]` (flag0) |
| `+0xa1` | 0 (flag1) |

The output block sits at `[rsp+0x20]`: point `+0x00`, normal `+0x10`,
residual `+0x20`, iterations `+0x30`. It is pre-seeded with
`{zero (0x142f84a00), zero, splat(1) (0x14306ad20)}` and 0 iterations - the
same pre-seed the triangle test uses.

On `AL = 1` from the GJK:

    packed[+0x00] = out.point ; packed[+0x10] = out.normal
    packed[+0x20] = out.residual
    packed[+0x30] = -1 ; word[+0x38] = 0xffff ; dword[+0x34] = 0
    qword[+0x3c] = 0 ; AL = 1

On `AL = 0` it falls straight to the epilogue with `AL = 0` and `packed`
untouched. On this path the contact point and normal are the GJK's, and the
element's plane array is not consulted at all.

## Constants, type 2

| address | value | use |
|---|---|---|
| `0x1435ecf20` | 4x `0.00499999989` | the gate's `<=` operand |
| `0x143110818` | `0x057a0000` = `1.1754944e-35` | the "vector is non-degenerate" epsilon |
| `0x142f84a00` | 4x `0` | `tmax` seed, the GJK out pre-seed, the `packed` tail |
| `0x14311e0c0` | 4x `0.00999999978` | the shape A radius floor |
| `0x14349aba0` / `0x14349abb0` | zero quad / `(0,0,0,1)` | shape B defaults; the identity transform `0x142cd35a0` passes |
| `0x14306ad20` | 4x `1.0` | the third quad of the GJK out pre-seed |
| `0x142f7aae4` | `1.0` | the `normalise` numerator in the inside path |
| `0x1435ecf30` | `0.238732398` = `3/(4*pi)` | `ShapeFillType2` |
| `0x14305ad70` | `0.333333343` = `1/3` | `ShapeFillType2`'s `powf` exponent |
| `0x143ac5f40`, `0x1426c3d40` | - | the stack cookie and its check |

## Type 2 uncertainties

- The *source* struct's semantics (`src+0x10` dwords, `src+0x18` bytes,
  `src+0x2c/0x30/0x34` counts) are not pinned to a named class; only the
  element they produce is. `formats/shape-ingest.md` records the two routes
  into `ShapeFillType2`.
- `ShapeFillType2` bakes the element into world space with the *descriptor's*
  transform (`descriptor+0x70/0x80`), while the primitive transforms the query
  by the *entry's* current world transform. The two agree only when the shape
  entry's own pose (entry `+0x28`/`+0x38`, from `descriptor+0x00/+0x10`) is the
  identity. Not verified; it is an ingest-side question, not a primitive one.
- Path A never touches the vertex array, so a fixture whose planes and
  vertices disagree still "hits". Which one the asset guarantees is not read.
- The `tmin < tmax` early-out is a four-lane test on quads that only become
  splatted after the first update; before any update the lanes are the motion
  quad's four independent lanes. A port must keep that lane pattern.
- Path A sets only `packed[+0x30] = -1` and never a face index; the ids the
  caller sees at `packed[+0x34]` are the wrapper's own, written from
  `entry[0xaa..0xae]` (the wrapper skips that overwrite only for the type
  bytes 3 and 4, not for 2 - see `formats/shape-narrowphase.md`).

---

# TASK B - type 4+, `0x142cd0ae0`

## One shape kind, not a family

**It is one kind.** Type 4+ is a **height-field grid**: the element is a
rectangular grid of corner heights with a per-cell tag, and every cell is
tested as one or two triangles through the *same* triangle leaf the type-3 mesh
walk uses (`0x142cce430`). There is no second dispatch inside the primitive:
the only discriminator it reads is the 8-bit tag in the cell entry
(bits 56..63), and that tag only chooses "empty" (`4`) versus one of four
diagonal splits (`0`..`3`). No sub-record offsets differ per value - every
value from 4 up (and every negative value) uses the same pool
`record+0x330`, the same stride `0x50`, the same filler and the same primitive.

The extent is a single `.pdata` entry `0x382b21c` covering
`0x142cd0ae0-0x142cd16e0` (0xc00 bytes), complete: the last instruction is the
`ret` at `0x142cd16df`.

## The element (pool `record+0x330`, stride 0x50)

Created by `ShapePoolAllocType4` `0x142cb5fc0`, filled by **`ShapeFillType4`
`0x142ccf330(dest, src, u16)`** at the call site `0x142cb809b` with
`src = [descriptor+0x68]` and `u16 = word[descriptor+0x60]`.

| offset | type | meaning | source |
|---|---|---|---|
| `+0x00` | i32 | `count0` - grid **points** along axis 0 | `src+0x00` |
| `+0x04` | i32 | `count1` - grid points along axis 1 | `src+0x04` |
| `+0x08` | f32 | the cell size | `src+0x08` |
| `+0x0c` | i32 | `(2*count0 - 2) * (count1 - 1)` = `2*(count0-1)*(count1-1)`, the triangle count | computed |
| `+0x10` | quad | the local AABB min | `src+0x10`, or recomputed from the grid |
| `+0x20` | quad | the local AABB max | `src+0x20`, or recomputed from the grid |
| `+0x30` | u16 | a default surface id | the filler's third argument |
| `+0x38` | ptr | the grid: `count0*count1` entries of 8 bytes | `src+0x30` |
| `+0x40` | ptr | an optional per-cell **callback**; zero by the filler | |
| `+0x48` | - | not written | |
| `+0x4c` | i32 | the pool free-chain link | `DmWorldConstruct` |

The AABB recompute runs only when at least one of lanes 0..2 has
`src[0x20] <= src[0x10]` (an invalid box). It walks every grid point
`(i*cell, j*cell, h)` with `h` = the low f32 of the entry, folding `min` from a
`FLT_MAX` splat (`0x1431102f0`) and `max` from a **`FLT_MIN`** splat
(`0x14331d1c0`, `0x00800000` - so a box whose points are all negative is wrong;
this is the client's own seed), then stores `min - delta` and `max + delta`
with `delta = (0.005, 0.005, 0.005, 0)` at `0x1435ecde0`.

**Grid entry (8 bytes, little endian, index `i*count1 + j`, i.e. axis 0 is the
outer/column index):**

| bits | field |
|---|---|
| `0..31` | f32 - the corner height (read as `movss`, so only these 4 bytes) |
| `32..47` | u16 - a surface id, forwarded to `packed[+0x34]` |
| `48..55` | u8 - forwarded to the per-cell callback as its third argument |
| `56..63` | u8 - the tag: `0`..`3` = solid with a diagonal choice, `4` = empty |

Cells are `(count0-1) x (count1-1)`; a cell index is out of range when
`i >= count0-1` or `j >= count1-1`, which the cell leaf checks itself.

## The primitive

### 1. Build the swept hull from the block's support points

`block[+0x38]` points and `block[+0x38]`'s count drive this. The transform is
the client's `support_hull_affine` inlined (the same code as
`0x142caef15..0x142caf055` in the type-3 walk) with
`q = xform.quaternion`, `b = block[+0x40]`, `v = R(start - xform.position)`:

    c        = conj(q)                         xor with 0x143110d50
    composed = (rot3(c)^mz)*b0 + b3*c + (rot3(c)^mx)*b1 + (rot3(c)^my)*b2
                                               masks 0x143110d70 / 0x143110d60 / 0x142f860e0
    cross    = rot3(rot3(v)*c - rot3(c)*v)
    spin     = c.w*v + cross
    cross2   = rot3(rot3(spin)*c - spin*rot3(c))
    T        = (cross2 + cross2) + v
    rows     = the rotation matrix of `composed`, built exactly as
               `rotation_rows`/`support_hull_affine` builds it
               (diagonal base (1,1,1,0) at 0x1430a4bf0, keep-low-three
               mask 0x1430a4b40, SHUFPS 0xc1/0xda/0xe6/0xd0/0x4c/0xed/
               0x72/0x49/0x78/0xa0/0x88/0xe4)

Each support point `p` maps to `((p.x*row0 + T) + p.y*row1) + p.z*row2` (that
sum order), i.e. `|v|` is not involved - `T` already carries `v`. The points go
into a **stack buffer of 0x40 quads** at `rbp+0xb0`; a larger count allocates
`count*16` bytes through `0x142cadee0` and frees it through `0x142cadf00` on
the way out. Nothing is scaled by an inverse here (unlike the mesh path).

`expansion = block[+0x50]`; `if all four lanes (0 < expansion) then
expansion += 0.02` (splat at `0x1435ec2c0`).

Then the fold, over `count` points, starting from the first point (so a
`count <= 0` leaves `low = high = 0`):

    centre = (high + low) * 0.5                                 splat 0.5 at 0x142f844e0
    step   = ((high - low) * 0.5 + expansion) + 0.02            only when count > 0
    end    = E + (centre - 0)                                   E = R(end - position)
    every point -= centre                                       in place, the
                                                                array the cells
                                                                receive

`step` is the hull's inflation. Note the quirk: on the `count <= 0` branch the
code jumps past the `step` store, so the box-inflation quad it hands the cell
leaf is whatever the frame holds.

### 2. The cell range and the 2D DDA

    delta  = end (local)                       (end - centre) after the shift
    |delta| = andp(delta, FLT_MAX splat 0x142f7aaf0)
    box    = [min(centre, centre + motion*delta), max(centre, centre + motion*delta)]

Per axis (X first, then Y), the hull is expanded by `step` toward the direction
of travel: if `(end - centre).axis >= 0` then `hi = centre + step`,
`ei = end + step` and the axis width is `+2*step`; otherwise `-`, `-`, and
`-2*step` (`-2.0f` at `0x143058fd8`). Cell indices are

    index = floor(v * (1/cell_size))       the MSVC floor idiom: cvttss2si, then
                                           one is subtracted when the truncated
                                           value came out above the input

giving an axis-0 range `[floor(hi0/cell), floor(ei0/cell)]` and an axis-1 range
`[floor(hi1/cell), floor(ei1/cell)]`.

The traversal is then a **2D DDA** (Amanatides-Woo shape): a per-axis parameter
`t` and increment `dt` are precomputed from the axis span
`|(end+-step) - (centre+-step)|`,

    dt        = cell_size / |span|
    t_first   = ((index+1)*cell - start_axis) / |span|      ascending
    t_first   = (start_axis - index*cell)     / |span|      descending
    step_dir  = +1 / -1 / 0                                 (0 when the two
                                                             indices are equal,
                                                             where t = FLT_MAX)

and the first stage is a **rectangle scan**: both index ranges are ordered
(`min`/`max` via `cmovg`/`cmovl`) and the cell leaf is called for every pair in
the rectangle.

Per cell, in scan order:

1. `cell_leaf(element, out, blockcopy, box, i, j)` (see below).
2. On a hit the local hit point `centre + out.fraction * |delta|` replaces the
   box: `box.lo = min(centre, hp)`, `box.hi = max(centre, hp)` - so the box
   collapses to the already-swept piece, and later cells must still overlap it.
3. `packed` is filled and `hit_cells += 1`, `tested_cells += 1`.

After the rectangle, the DDA advances: stop when **both** axes'
`t > last_hit_fraction + 0.01` (`0.01` at `0x142f85114`); otherwise advance the
axis with the smaller `t` (index += `step_dir`, `t += dt`, and the index is
re-derived from the crossing with the same floor idiom), and the cell leaf runs
again. The loop also stops when the index reaches its range end.

### 3. The query-block copy the cells receive

Built at `rbp+0x30`, 0x78 bytes, from the caller's block:

| copy offset | value |
|---|---|
| `+0x00` | the hull centre (local) |
| `+0x10` | `E + (centre - 0)`, the hull end (local) |
| `+0x20` | `(1,1,1,1)` - a **constant** motion budget for the cells |
| `+0x30` | the recentred support array |
| `+0x38` | the support count |
| `+0x40` | `(0,0,0,1)` - identity, since `block[0x40]` was already folded |
| `+0x50` | `expansion` |
| `+0x60` | `block[+0x60]` |
| `+0x70` | `0xffff` |
| `+0x72` | `block[+0x72]` |

### 4. The answer record

On a hit (tests run in cell order, so the **last** hit wins within a
rectangle, and the DDA can overwrite it later):

    packed[+0x00] = rotate_to_world(q, out.point) + xform.position
    packed[+0x10] = rotate_to_world(q, out.normal)      (no translation)
    packed[+0x20] = out.fraction
    packed[+0x30] = out[+0x30] (dword)
    word[+0x34]   = out[+0x34] ; word[+0x36] = out[+0x36] ; word[+0x38] = 0xffff
    packed[+0x3c] = the number of cells tested so far
    packed[+0x40] = the number of cells whose test hit so far
    AL = 1

Both rotations use the same mixed operand order as type 2's normal
(`spin + rot3(cross)`). `+0x44..0x50` are never written. If nothing hit,
`AL = 0` and `packed` is untouched.

## The cell leaf `0x142cd0540`

Extent: `.pdata` root `0x142cd0540-0x142cd0604` plus chained fragments
`0x142cd0604-0x142cd076b`, `0x142cd076b-0x142cd0818`,
`0x142cd0818-0x142cd0a99`, `0x142cd0a99-0x142cd0ad4` - the real extent is
`0x142cd0540-0x142cd0ad4` (0x594 bytes); the stored root is only the prologue.
Signature `(element, out, blockcopy, box, i, j)` with the last two on the stack
(`[rsp+0x20]`, `[rsp+0x28]`).

1. Bounds: `i < 0 || i >= count0-1 || j < 0 || j >= count1-1` -> `AL = 0`.
2. `entry = grid[i*count1 + j]`; if `entry >> 56 == 4` -> `AL = 0` (empty cell).
3. Four corners: `(i*cell, j*cell, h[i][j])`,
   `((i+1)*cell, j*cell, h[i+1][j])`, `(i*cell, (j+1)*cell, h[i][j+1])`,
   `((i+1)*cell, (j+1)*cell, h[i+1][j+1])`, with `h` the entry's low f32 read
   from `grid[i*count1+j]`, `grid[(i+1)*count1+j]`, `grid[i*count1+j+1]`,
   `grid[(i+1)*count1+j+1]`.
4. AABB reject: `cell_min`/`cell_max` folded over the four corners, then
   `box.hi - (cell_min - box.step) < 0` or `(cell_max + box.step) - box.lo < 0`
   in any of lanes 0..2 -> `AL = 0`. `box.step` is the caller's `step` quad at
   `box+0x40`.
5. Segment-vs-cell separating-axis reject, using `box+0x30 = |delta|` and
   `box+0x20 = delta`:

       half = ((cell_max + step) - (cell_min - step)) * 0.5
       cc   = ((cell_max + step) + (cell_min - step)) * 0.5
       rel  = blockcopy[+0x00] - cc
       t1   = rot3(|delta|)*half + rot3(half)*|delta|
       t2   = |rot3(delta)*rel - rot3(rel)*delta| - t1
       reject when 0 < t2 in any of lanes 0..2
6. Copy the 0x78-byte block into the frame, then choose the diagonal:
   - tag `0`: compare `(i & 1)` with `(j & 1)`;
   - tag `1`: the comparison is "equal" unconditionally;
   - tag `2`, `3`: the comparison is "not equal" unconditionally.
   Equal -> `(A,B,D)` then `(A,D,C)`; not equal -> `(A,B,C)` then `(B,D,C)`,
   with `A = (i,j)`, `B = (i+1,j)`, `C = (i,j+1)`, `D = (i+1,j+1)`.
7. Each triangle goes through `0x142cce430` (the type-3 triangle leaf: the
   `0.005`/count gate, the analytic plane test, else `0x142cc9460`). The
   triangle id is `2*((count1-1)*i + j) + (0 or 1)` - the second triangle's id
   is the first's `+1`.
8. After the first triangle hits, the copied block's `+0x20` (its motion) is
   overwritten with that hit's fraction, so the second triangle is bounded by
   the first's hit. The block copy is the source, not a fresh copy per test.
9. On a hit the five output quads are written: `out[+0x00]` point,
   `out[+0x10]` normal, `out[+0x20]` fraction, `out[+0x30]` the triangle id
   (dword) with the entry's bits 32..47 as a word at `+0x34`, `out[+0x40]`
   set to 1 and `out[+0x3c]` set to 0. Then `word[out+0x38] = 0xffff`; if
   `element+0x40` is a non-null function pointer it is called as
   `(element, triangle_id, entry bits 48..55)` and its return word becomes
   `out+0x36`, otherwise `out+0x36 = word[element+0x30]`.
10. `AL` = whether any of the two triangles hit.

## Constants, type 4+

| address | value | use |
|---|---|---|
| `0x1435ec2c0` | 4x `0.0199999996` | the `expansion += 0.02` term |
| `0x142f844e0` | 4x `0.5` | the centre/step and the cell half-extent |
| `0x142f7aaf0` | 4x `0x7f7fffff` | the abs mask |
| `0x142f7aae4` | `1.0` | the `1/cell` numerator |
| `0x143058fd8` | `-2.0` | the negative-direction axis width |
| `0x142f85114` | `0.01` | the DDA stop margin past the last hit |
| `0x142f84a00` | 4x `0` | box seeds, `out[+0x3c]`/`[+0x40]` |
| `0x14306ad20` | 4x `1.0` | the constant cell motion budget |
| `0x142f8cd50` | `(0,0,0,1)` | the identity cell quaternion |
| `0x143110d50` | `(-0,-0,-0,0)` | the conjugate mask |
| `0x143110d60`, `0x143110d70`, `0x142f860e0` | product sign masks | the composed quaternion |
| `0x1430a4bf0`, `0x1430a4b40` | `(1,1,1,0)`, keep-low-three | the rotation matrix |
| `0x1435ecda0`, `0x143110818`, `0x14311e0c0`, `0x14349aba0`, `0x14349abb0` | as type 2 | inside the triangle leaf |
| `0x1431102f0`, `0x14331d1c0` | `FLT_MAX`, `FLT_MIN` splats | the `ShapeFillType4` AABB seeds |
| `0x1435ecde0` | `(0.005,0.005,0.005,0)` | the `ShapeFillType4` AABB inflation |
| `0x143ac5f40`, `0x1426c3d40` | - | the stack cookie and its check |

## Type 4+ uncertainties

- The per-axis DDA parameter formulas above are read from the ascending and
  descending arms, but the same registers hold the X parameter, the Y
  parameter and their increments at different points in the block, so the
  transcription must be re-derived lane by lane before implementation.
  Everything up to and including the cell-index computation is settled.
- The `count <= 0` branch reaches the cell loop with the `step` quad at
  `box+0x40` never stored. Whether that state is reachable from a real asset
  is not known.
- `element+0x40` (the per-cell callback) is zeroed by `ShapeFillType4`; who
  writes a non-null value is not read here. It changes `packed[+0x36]`.
- The intent of resetting the box to `[centre, hit]` after a hit is inferred
  from the arithmetic only; with a `(1,1,1,1)` cell motion budget the cell
  fractions are already clipped to 1.
- Whether a heightfield is the only asset that fills the `record+0x330` pool is
  not proven: `ShapeFillType4`'s only E8 caller is `ShapeEntryFromDescriptor`,
  and no producer that builds a `+0x330` descriptor was traced here.
- Nesting: the cell leaf calls the *type-3* triangle leaf, so a port of type 4
  depends on `fn/MeshTriangleTest` and, through its slow path, on
  `fn/ClosestPoint` - both already transcribed. It is consistent that the
  wrapper skips its `entry[0xaa..0xae]` overwrite of `packed[+0x34]` for the
  type bytes 3 and 4 (`formats/shape-narrowphase.md`): type 4 writes its own
  id words there.
