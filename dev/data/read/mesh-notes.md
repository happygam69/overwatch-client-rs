# Type-3 mesh narrowphase — read spec (current image, base 0x140000000)

Source of behaviour: Ghidra project `dev/ghidra_run/owmod_clean`, program `Overwatch.exe`
(addresses: `docs/function-names.csv`). Local disassembly: `dev/rdc.py` (resolves
`rip + X` constants to their float quads) over `dev/data/offline_recover/module_offline.bin`
(flat map, `offset = VA - 0x140000000`).

## Call convention (settled)

]`0x142cb8d60` (the shape dispatcher, not a defined function) rewrites
`(shape entry, out, block, xform, cb, cb_ctx)` into the primitive's
`(pool_elem, out, block, xform, cb, cb_ctx)` and tail-jumps. Registration order
confirmed: `rcx` = pool element (`r14`), `rdx` = out (`rsi`), `r8` = block
(`rbx`), `r9` = xform (`[rsp+0x40]`), `[rbp+0xa20]` = cb (`r13`),
`[rbp+0xa28]` = cb_ctx (`[rsp+0x48]`). The type-3 wrapper `0x142caed10` passes
`cb = cb_ctx = 0`, so the walk never stops early.

## Pool element (type 3, stride 0x50)

`+0x00` scale (4 lanes) · `+0x10` 1/scale (4 lanes) · `+0x20` BVH root (u64) ·
`+0x28` vertex base (u64) · `+0x30` triangle base (u64).

## Body `0x142caed30` (extent to `0x142caf6a7`)

```
if pool[0x20] == 0 -> return 0, out untouched (no counter writes)
S = rotate_to_local(q, block[0x00] - xform.pos) * inv
E = rotate_to_local(q, block[0x10] - xform.pos) * inv
exp = block[0x50] * inv                       // scaled, NOT the raw block value
step = exp + 0.02  iff ALL FOUR lanes 0.0 < exp   (K = 0.0 at 0x142f84a00)
d = E - S
far = block[0x20] * d + S
lo = minps(S, far) ; hi = maxps(S, far) ; abs_d = |d|
```

Stack `[root]`, depth limit 64 (`0x142cadee0` realloc is not modelled);
`internals`/`leaves` counters at `[rsp+0x34]`/`[rsp+0x38]`.

### Per node (stride 0x20)

`+0x00` min xyz · `+0x0c` max xyz (the quad read at `+0x0c` overlaps the dword at
`+0x18` in lane 3; lane 3 never reaches a test) · `+0x18` i32 second-child or
triangle base · `+0x1c` u16 layer mask · `+0x1e` u8 axis · `+0x1f` u8 leaf count.

1. `(u16 node[0x1c] & block[0x70]) == 0` → skip.
2. `pmax = node_max + step`, `mmin = node_min - step`;
   skip when `sign(pmax[i] - lo[i]) | sign(hi[i] - mmin[i])` on any lane 0..2
   (`ORPS` then `MOVMSKPS & 7`; `-0.0` counts as a sign).
3. `sum = pmax + mmin`, `dif = pmax - mmin`, `c = S - sum*0.5`, `h = dif*0.5`;
   `t1 = rot3(d)*c - rot3(c)*d`; `t2 = rot3(abs_d)*h + rot3(h)*abs_d`;
   skip when `0 < (|rot3(t1)| - rot3(t2))[i]` on any lane 0..2.
4. Leaf: `leaves += 1`; triangles at `tri_base + i32(node[0x18])*0x20`, `node[0x1f]`
   of them. Per triangle: `(u16 tri[0x1c] & mask) == 0` → next; reset the scratch
   out (`+0x00/0x10/0x20` = 0, `+0x30` = -1, `+0x34/+0x36` = 0, `+0x38` = 0xffff,
   `+0x3c/+0x40` = 0) then test. A miss leaves the *scratch* reset; the published
   out buffer is only written on a hit, so **the last hit wins and an earlier hit
   survives a later miss**.
5. Internal: `internals += 1`; first child `node + 0x20`, second
   `node + i32(node[0x18])*0x20`. Visit **second first** iff `0 < d[axis]` on all
   four lanes (axis 0 → `splat(d.x)`, axis 1 → `splat(d.y)`); else first first.
   Image no longer contains the `axis_table` initialiser and the slot for axis 2
   (`[rsp+0x80]`) is never written, so axis ≥ 2 is **open**.

Tail: `out[0x3c] = internals`, `out[0x40] = leaves` (raw i32), return `al` =
found-or-callback-1.

### On a hit (caller)

```
local  = t_quad? no: local = scratch_point * pool.scale
world  = rotate_to_world_point(q, local) + xform.pos
normal = rotate_to_world_normal(q, scratch_normal)
out[0x00] = world ; out[0x10] = normal ; out[0x20] = fraction
out[0x30] = i32(base index + loop index)     // raw bits, -1 when no hit
out[0x34] = u16 tri[0x18] ; out[0x36] = u16 tri[0x1a] ; out[0x38] = 0xffff
```

## Triangle test `0x142cce430` (fast branch)

Gate: `ALL lanes exp <= 0.005` (0x1435ecda0) **or** `info[0x38] != 0` → the slow
path `0x142cc9460` (unread). `info` = `{S @0x00, E @0x10, motion @0x20, support
ptr @0x30, count @0x38, quat @0x40, exp @0x50, +0x60, +0x70}`; the body copies
the block's `+0x30` quad verbatim into `info+0x30` so `info+0x38` **is** the
block's support-point count.

```
P = v0 - S ; Q = v1 - S ; R = v2 - S ; d = E - S
A = dot3(cross(R,Q), d) ; B = dot3(cross(P,R), d) ; C = dot3(cross(Q,P), d)
miss if ALL lanes minps(minps(A,B),C) < 0        // NaN lane passes
e0 = v1 - v0 ; e1 = v2 - v0 ; n = cross(e0, e1)
det = -(n . d)
miss if ALL lanes det < 1.1920929e-07            // 0x1435ecd80
t = (-(n . P)) / det                              // divps
miss unless ALL lanes 0 <= t and ALL lanes t <= motion
point = t*d + S ; normal = n * (1 / sqrt(n.n))    // sqrtss + divss of 1.0
```

`cross(a,b) = rot3(a)*rot3_inv(b) - rot3_inv(a)*rot3(b)` with
`rot3 = SHUFPS 0xc9` = `(y,z,x,w)`, `rot3_inv = SHUFPS 0xd2` = `(z,x,y,w)`;
`dot3` = `(x+y)+z` fold after the product, splatted. The client folds A/B/C with
`minps` chained in the order `(A,B)` then `C`; `minps`/`maxps` return the second
operand on NaN.

The test also writes `out[0x34] = u16(v2.x bits)` and `out[0x36] = u16(v2.x bits
>> 16)` (it reads `[rcx+0x80]`/`[rcx+0x82]`, i.e. the third vertex quad), but the
caller overwrites `+0x34/+0x36` with the triangle record's ids, so those two
writes are invisible in the published output.

## Constants (all verified in the flat map)

| value | address | used for |
|---|---|---|
| 0.0 splat | `0x142f84a00` | body `step` threshold; triangle gate zero; walk predicate seed |
| 0.5 splat | `0x142f844e0` | node centre/half |
| 0x7fffffff splat | `0x142f7aaf0` | node `abs` mask; triangle `|rot3(t1)|` |
| (0,0,0,1) | `0x142f8cd50` | info quat (slow path only) |
| 1.1920929e-07 splat | `0x1435ecd80` | `det` epsilon |
| 0.005 splat | `0x1435ecda0` | triangle gate |
| -0.0 splat | `0x142f817a0` | `det` negation |
| 1.0 scalar | `0x142f7aae4` | normal reciprocal |
| 0.02 splat | (count>0 path only) | — |

## Open

1. The count `> 0` support-point path (folds centre/half-extent then `0x142cc9460`).
2. `0x142cc9460` itself (convex/support query, also the type-0/1 support path).
3. The slow path of `0x142cce430` (expansion `<= 0.005`, or count != 0).
4. BVH axis ≥ 2 (uninitialised stack slot).
5. The stack realloc at `0x142cadee0` for depth > 64.
6. The BVH builder `0x142cca460` — fixtures hand-build nodes.
