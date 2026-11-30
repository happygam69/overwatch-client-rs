# MoverWishWriter `0x140cb86c0` - exact stage map

Read from the flat image `dev/data/offline_recover/module_offline.bin`
(VA = 0x140000000 + file offset), 2026-11-08. Addresses and conclusions only;
no listing is reproduced here.

## 0. Extent and entry contract

- `.pdata` entry `0x140cb86c0-0x140cba02b` (0x196b bytes), unwind `0x36b39dc`.
- `python dev/fn_extent.py 0x140cb86c0 --group` -> **one** root entry, chain 1,
  one fragment, span == the entry. **There are no chained fragments.** The
  "true extent incl. fragments" question is settled: the whole function is the
  single `.pdata` record, and `dev/data/corpus/asm/0140cb86c0_FUN_140cb86c0.asm`
  (1448 instructions) is the complete body.
- Arguments: `rcx = body`, `rdx = source` (the output record), `r8 = &u16 index`
  (stored to `[rbp+0x30]`), `xmm3 = dt` (stored to `[rbp]`, `xmm10`), `r9` is
  **not read** on any path.
- `rbp = rsp + 0x100` (prologue: `lea rbp,[rax-0xbd8]`, `sub rsp,0xca0`,
  7 pushes), which is why the two halves of the answer are addressed through
  different bases:
  - **`record0` = `rbp-0x90` = `rsp+0x70`** - the 0x50-byte answer record
    (`+0x00` quad, `+0x10` quad, `+0x20` qword, `+0x28` qword, `+0x30` f32,
    `+0x34` dword, `+0x38`/`+0x3a`/`+0x3c`/`+0x3e` u16, `+0x40` qword,
    `+0x48` byte). Confirmed independently by `0x140cc1870`, which writes
    every one of those fields at `0x140cc1bcf..0x140cc1c69`.
  - **`block0` = `rbp+0x100`** - the collision query block (>= 0x4b8 bytes):
    `+0x000` u16 shape pair, `+0x002` u16 set tag, `+0x004` u16 layer mask,
    `+0x006` u16 0xf, `+0x008` qword `0x0003_0000_0000_0000`, `+0x010` qword 0,
    `+0x018` byte 0, `+0x01a` u16 0x30e0, `+0x01c` byte 0, three inline
    containers at `+0x020`/`+0x130`/`+0x240` (each `{ptr -> inline array one
    0x110 stride later, count 0, 0x80000020}`), then
    **`+0x450` = sweep start A, `+0x460` = sweep end B**, `+0x480` = expansion
    vec4, `+0x490` qword = point-list pointer, `+0x498` u32 = point-list count,
    `+0x49c` f32 = 1.0, `+0x4a4` byte = 0.
- Evaluator `0x1420328c0` is called as `(rcx = world = body[0x240],
  rdx = &record, r8 = &block)`. It answers in `al`; the record is the answer.
- Two **obfuscated junk runs** sit inside the address range and must be skipped
  when walking it: `0x140cb8a70..0x140cb8ab1` and `0x140cb9ec2..0x140cb9ef7`.
  Both are entered by a `call`/`jae` whose target is the real continuation
  (`0x140cb8aac` and `0x140cb9efe` respectively).

## 1. Stage map in EXECUTION order

Stages are numbered in the order they run, which is **not** address order after
S16. Every address below is the first instruction of the stage.

**S1 `0x140cb86c0` prologue.** Saves xmm6-xmm15, puts the stack cookie at
`[rbp+0xaf0]`, `rsi = source`, `rdi = body`, `[rbp+0x30] = r8`, `[rbp] = dt`,
`xmm10 = dt`.

**S2 `0x140cb8747` turn limit.** `xmm8 = 0x140ca7400(body)`
= `clamp(body[0x5c8] * 0.017453292, 0, 1.5707844)` (radians).

**S3 `0x140cb8750` facing threshold.** `[rbp-0x40] = 0x1426cd3d0(xmm8)` = the
cosine of the turn limit. This single scalar is the threshold of *every*
facing test in the function.

**S4 `0x140cb8755` position and local wish.**
`xmm6 = 0x142cbcec0(body[0x1ad8])` (the controller position);
`0x140ca7700(body, &[rbp+0x40], body[0x1140])` (MoverWishCopy of the local
wish into `[rbp+0x40]`); `test dword[body+0x10d0], 0x80000c`.

**S5 `0x140cb878e` seed projection (always runs).**
`m = (pos - [rbp+0x40]) * body[0xc0..0xcc]`;
`seed = (m.y + m.x) + m.z` (shufps 0x55, 0x00, then addps, addps);
`[rbp+0x20] = splat(seed)`.

**S6 `0x140cb87ce` fan speed (skipped when the S4 flag is set).**
`cap = 0x140ca7430(body)` = max3 of `body[0x5d0]`, `body[0x5d4]`, `body[0x5d8]`
(or `+0x5dc..+0x5e4` when body flags bit 1 is set);
`len2 = (body[0x1150].y^2 + .x^2) + .z^2`;
`len = len2 > 1.17549435e-36 ? len2 * ((3 - len2*rcp*rcp) * (rcp*0.5)) : 0`,
`rcp = rsqrtss(len2)` (the `3` and `0.5` are the `0x1431107e0`/`0x143110800`
splats);
`speed = (minss(len, cap) * 1.1f) * (0x140ca72b0(body) * 0x1426de990(xmm8))`
where `0x140ca72b0` = `(f32)(i64)body[0xe8] * 1e-6` and `0x1426de990` is the
unread generic helper; then
`speed = maxss(speed, body[0x5cc])`.
Flag path: `xmm12 = 0`.

**S7 `0x140cb888c` speed bias.** `speed += dt` (`xmm12 += xmm10`), on both
paths. The doc's "`s += 0.1` at `0x140cb888c`" is wrong - see section 8.

**S8 `0x140cb8891` query point.** `0x140c9e670(&body[0x10d0], &[rbp+0x10])`
writes the mover's query point quad at `[rbp+0x10]`.

**S9 `0x140cb8896` state block.** `[rbp+0xd0] = {0,0,0,0, 0,0,0,0, 0}` with
`dword[rbp+0xf4] = -1`, then `0x142cbcea0(body[0x1ad8], &[rbp+0xd0])`, then
`pos2 = 0x142cbcec0(body[0x1ad8])`.

**S10 `0x140cb88e7` ramp term.** If `dword[body+0x1520] != dword[0x1441880e8]`:
`ramp = 0x140ca75b0(body, &[rbp+0x20], &body[0x10d0])` written at
`[rbp+0x20]`; `xmm6 = pos2 - ramp`;
`t = hsum(([rbp+0x10] - xmm6) * body[0xc0..0xcc])`;
`seed += t`; `[rbp+0x20] = splat(seed)`.

**S11 `0x140cb8936` seed bias.** `xmm10 = (f32[rbp+0xf0] + seed) + 0.1f`
(`[rbp+0xf0]` is 0, set at `0x140cb88b9`; the 0.1 is the `0x142f8a554` float).
So **seed = projection + ramp projection + 0.1**.

**S12 `0x140cb8944` mover shape record.** Decode `body[8]`
(`+0x1e2421a4798a328`, `ror 0x22`, `^0xe1379e3cb308170d`, `ror 0x2b`) = the
world service object; `0x140d4d010(&[rbp-0x30], &[rbp-0x20], &[rsp+0x60])`
fills two qwords and a dword; the handle table is
`[service+0x80][popcount] + byte[service+0x130]`, entry decoded
(`ror 0x38`, `+0x4d79452d486f9431`, `^[Q+0x198]`, `^0xec99e783d64e4c83`,
`-0x327aecc3f519246f`, `^byte[0x1438480f3]`) and stored at `[rbp-0x10]`.
Then `r14 = ((h << 0x2b) | (h >> 0x15)) & (u64)(i64)(-(i32)r12d)` - **zero when
the mask bit is clear, otherwise the shape/chunk object pointer.** (The same
`[rbx+0x110]` table + popcount idiom recurs at `0x140cb9de3`.)

**S13 `0x140cb8ab9` extrapolation, flags, seed floor.**
`0x140c9f110(&body[0x10d0], &[rbp+0xa0])` returns a **zero** quad, so
`point = [rbp+0x10] + (splat((f32)(i64)body[0xe8]*1e-6) * 0) * splat(1.0f)`
= `[rbp+0x10]` exactly (the "extrapolation" is dead but the code still runs).
`r13 = byte[body+0x655]`, forced to 0 when `byte[0x1439b0b50] != 0`.
Seed floor `0x140cb8b29`: if `r14 != 0 && r13b == 0` then
`shape = 0x142030030(body[0x240], 0x140d4c510(r14))`; if non-null
`seed = maxss(seed, 2 * [shape+0x2d2c])`.

**S14 `0x140cb8b77` block0 fields and the two base endpoints.**
`A = point + splat(seed)*body[0xc0..0xcc]` -> `block0+0x450` (`0x140cb8c19`);
`B = point - splat(speed)*body[0xc0..0xcc]` -> `block0+0x460` (`0x140cb8c4d`).
`block0+0x480..+0x48f = 0`, `+0x490 = 0`, `+0x498 = 0`, `+0x49c = 1.0f`,
`+0x4a4 = 0`, plus the shape-set pair at `+0x000/+0x002` and
`word[body+0x23c]` at `+0x004` (set in S16, see below).
**These two writes happen on every call** - they are the fallback endpoints.

**S15 `0x140cb8cfc` record0 template.** `+0x00` and `+0x10` = `pos` (the
controller position), `+0x20` = 0, `+0x28` = `0xffff0000ffffffff`
(`0x143110810`), `+0x30` = 1.0f, `+0x34` = -1, `+0x38`..`+0x3e` = 0,
`+0x40` = 0, `+0x48` = 0. Then the block's shape-set pair
(`0x140cb8c88..0x140cb8cf5`):
`byte[body+0x1a75] != 0` -> `dword[block0+0x000] = 0x10a10002`;
otherwise `dword[body+0x1a60]` selects the low u16 (`0x00` -> `r8w`,
`1` -> `0x10`, else `0x18`) and the high u16 is `0x10a1` (`0x10b1`/`0x10a9`/
`0x10b9` when the obfuscated selector
`(((byte[body+0x1a79] + 0x59) ^ 0x71) + 0x14) ror 1` is non-zero).
`block0+0x004 = word[body+0x23c]` (`0x140cb8d0d`).

**S16 `0x140cb8d4a` PASS 0 - the memoised query.** Gate:
`byte[body+0x659] != 0`. Call `0x140cc1870(body, &record0, &block0)`.
  - returns 0 -> continue at `0x140cb8ddc` with `r12b = 0`, nothing written.
  - returns 1 -> `flags = byte[record0+0x3e]`;
    if `(~flags & 1) != 0` then `v = hsum(record0+0x10 * dir)` (`(y+x)+z`) and
    `r12b = (v > [rbp-0x40])`; `out+0x41 = (~flags & 1)` (**plain store**,
    `0x140cb8dc2`), `out+0x42 = ((flags >> 2) & 1)` (`0x140cb8dc9`),
    `*index = word[record0+0x3c]` (`0x140cb8dd0`);
    otherwise `r12b = 0` and nothing is stored.

**S17 `0x140cb8df5` cache book-keeping.** If `r14 != 0 && r13b == 0`:
`byte[r14+0x1016] = r12b`; and if `byte[body+0x1a82] == 0 && byte[r14+0xd42] == 0`
the cache's verdict is **thrown away** (`r12b = 0`, `0x140cb8e18`) and the
shape pass is entered.

**S18 `0x140cb8e26` early exits.** `r12b != 0` -> `0x140cb9d42` (write-out).
`byte[body+0x659] == 0` -> `0x140cb9d42` (**no search at all**).

**S19 `0x140cb8e3c` which search runs.** `r14 == 0 || r13b != 0` -> S23 (the
ring). Otherwise S20/S21 (the shape-corner pass) **first**.

**S20 `0x140cb8e4e` shape corner/extent.** `shape = 0x142030030(body[0x240],
0x140d4c510(r14))`; null -> `0x140cb9255` -> exit.
`xform = byte[r14+0x10c0] ? [r14+0xf60] : 0x140c3c120(r14, &[rbp+0x40])`;
`0x141af0070(&[rbp+0x50], shape, &[rbp+0x40])` = the shape position;
`0x141ae3eb0(shape, &[rbp+0x50], &[rbp+0xa0])` writes the **low corner** quad
at `[rbp+0xa0]` and the **extent** quad at `[rbp+0xb0]` (corner = point -
(half,0,half,0) with `half = [shape+0x2d28]*0.5` and -0.004 on y; extent =
`([shape+0x2d28],[shape+0x2d2c],[shape+0x2d28],0)`). The mover quad is taken
again the same way into `xmm0`.

**S21 `0x140cb8f59` the five corner probes, loop `0x140cb9020..0x140cb9206`.**
Five probe quads are laid down consecutively at `rbp+0x5b0`
(`r14 = &[rbp+0x5b0]`, `r13d = 5`, `add r14,0x10` per iteration):

```
q1 = the mover transform quad
q2 = the corner quad (= [rbp+0xa0])
q3 = (corner.x, corner.y, extent.y, 0)
q4 = (extent.x, corner.y, corner.z, 0)
q5 = (extent.x, corner.y, extent.y, 0)
```

Per probe: `s = hsum((point - q_i) * dir)`; `base = splat(s)*dir + q_i`;
`A = base + splat(seed)*dir` -> `block0+0x450` (`0x140cb906e`);
`B = base - splat(speed)*dir` -> `block0+0x460` (`0x140cb907f`); evaluator at
`0x140cb9086`. On 1: `out+0x41 |= (~flags & 1)` (`0x140cb90e0` - an **OR**
here, unlike S16), `out+0x42 = (flags >> 2) & 1`,
`*index = word[record0+0x3c]`, then
`g = (~flags & 1) != 0 && hsum(record0+0x10 * dir) > [rbp-0x40]`;
if `g`: `v = hsum((point - record0+0x00) * dir)` and accept when
`|v| < best` (`andps 0x7fffffff`) **and** `record0+0x00.y > -3.40282347e38`;
accepting copies the whole record into the `rbp-0x90` slots
(`0x140cb9141..0x140cb91d8`), sets `best = |v|` and `r12b = 1`.
After five probes: `r12b == 0` -> exit; else commit and exit
(`0x140cb920c..0x140cb9250`). **This pass never falls through to the pentagon.**

**S22 `0x140cb9263` the ring.** `n = body[0x5bc]`; `n <= 0` -> exit.
`r = maxss(body[0x65c], 0.35f) * body[0x5b8]` (the same value as
`ow-sim::fan::fan_radius`). Then the flavour gate **`0x140cb9273`:
`byte[0x1439b07b8] != 0` -> the batch ring (S23..S26); `== 0` -> the
incremental ring (S28).**

**S23 `0x140cb929b` batch-ring pre-init.** `block0+0x450 = point + FLT_MAX*dir`
(dead), `block0+0x460 = point - speed*dir` (live), at `0x140cb92f3` /
`0x140cb92fa`. Container at `[rbp+0x5b0]` = `&[rbp+0x5c0]`, count 0,
`0x1405c6a00` reserve when `n > 8`. `step = 0x1426c40f0(6.2831855f / (f32)n)`
(`sin` low lane, `cos` high lane). `r' = r - 0.015f`.

**S24 `0x140cb9360` the n-quad point list, n iterations.**
`quad = (B*r', 0.015f, A*r', 0)` pushed at `[data + 0x10*i]`; the pair rotates
per step: `A' = A*p1 + B*p0`, `B' = A*p0 - B*p1` with `p1` = the sine lane and
`p0` = the cosine lane of the step. The list is a circle of radius `r'` at
height 0.015: the "shape ring" is a **point set handed to one query**, not a
candidate loop.

**S25 `0x140cb93c0` list tail.** One further zero quad is appended and the
count incremented; `block0+0x480 = 0.015f` splat (`0x143110850`),
`block0+0x490` = the list pointer, `block0+0x498` = the count.

**S26 `0x140cb949b` the batch evaluator call** (one call). On 0 -> exit with no
result (`0x140cb99dd`). On 1: `*index = word[record0+0x3c]`,
`block0+0x490 = 0`, `block0+0x498 = 0`; if `word[record0+0x3c] == 0xffff &&
dword[record0+0x28] == -1 && word[record0+0x3a] == 0` -> `r12b = 0xff` and go
to S29; else `k = 0x142cba720(record0+0x28)` (the shape-kind probe) and
**`k <= 1` -> the snap (S32)**; `k >= 2` -> S29.

**S28 `0x140cb9a32` setup + `0x140cb9ae0` loop: the incremental `2*pi/n` ring,
n iterations.** `step = 0x1426c40f0(6.2831855f/n)`, `[rbp+0xc0] = shufps(step,1)`,
`xmm15 = step`; the pair starts as `(A,B) = (xmm14, xmm11)` =
(`cos(turn_limit)`, the quad in `xmm8`); `[rbp+0x40] = record0+0x10`;
`best = FLT_MAX`. Per candidate:
`off = (B*r, carry1, A*r, carry3)` (lane 0 and lane 2 only; lanes 1 and 3 are
carried from `[rbp-0x20]` - see U2);
`A = point + splat(seed)*dir + off` -> `block0+0x450` (`0x140cb9b5f`);
`B = point - splat(speed)*dir + off` -> `block0+0x460` (`0x140cb9b66`);
evaluator at `0x140cb9b6e`. On 1: `out+0x41 |= (flags & 1)` (`0x140cb9bc9`),
`out+0x42 = (flags>>2)&1`, `*index = word[record0+0x3c]`; if
`(flags & 1) == 0` skip; `v = hsum((point - record0+0x00) * dir)`, accept when
`|v| < best` (`andps 0x7fffffff`); accepting commits the record and sets
`best = |v|`. The pair rotates by `2*pi/n` per step
(`0x140cb9cb5..0x140cb9cee`). `r12b == 0` at the end -> no result.
**This path never reaches the pentagon or the snap.**

**S29 `0x140cb9513` pentagon direction (batch path only).**
`n1 = normalize2D(record0+0x00 - block0+0x450)` - the z lane is forced to 0
before the length (`x*x + y*y`), `rsqrtss` plus one Newton step
(`(3 - l2*rcp*rcp) * (rcp*0.5)`), and the normalised quad keeps z = 0;
fallback is the zero quad when `l2 < FLT_MIN`, and again when the computed
length is `< xmm8` (U3). `n2 = normalize2D(-(record0+0x10))` with the same
guards, and `n2 = n1` when its own length test fails.
`dir_step = 0.005f * n2` (`0x143110840`).
`block2 = copy of block0` at `rbp+0x640` (`0x140a01560(&[rbp+0x640],
&[rbp+0x100])`). `record2 = rbp+0x50` is templated exactly like `record0`
(`+0x00`/`+0x10` = the zero quad, `+0x28` = `0xffff0000ffffffff`, `+0x30` = 1.0,
`+0x34` = -1, `+0x3c` = 1, `+0x40` = 0, `+0x48` = 0).

**S30 `0x140cb96c1` the pentagon, five iterations (`ebx < 5`).**
`off = (0.02f*pair_c + 0.005f*n2.x, carry1 + 0.005f*n2.y,
0.02f*pair_s + 0.005f*n2.z, carry3 + 0.005f*n2.w)` (0.02f = `0x142f89420`); the
lane chain reuses previous-iteration lanes (U2). The endpoints are
`A = (record0+0x00.x, block2+0x450.y, record0+0x10.x, ...) + off` and
`B = (record0+0x00.x, (record0+0x00.y - 0.04f), record0+0x10.x, ...) + off`
(0.04f = `0x14304e5a8`), written to **block2's** `+0x450`/`+0x460`
(`0x140cb974c` / `0x140cb9769`, i.e. `rbp+0xa90` / `rbp+0xaa0`), and the
evaluator is called at `0x140cb9770` with `(&record2, &block2)`.
Acceptance `0x140cb977d`: `g = (~flags & 1) != 0 && hsum(record2+0x10 * dir) >
[rbp-0x40]`; if a hit is already held and `!g` -> next iteration; otherwise
`record2` is copied into `record0` (all fields, `0x140cb97c1..0x140cb9834`) and
`r14b = 1`; if `g` -> break. Pair rotation `0x140cb983c`:
`(c,s) -> (0.95105654*c + 0.30901697*s, 0.30901697*s - 0.95105654*c)`
(-72 degrees per step; the constants are `0x143110828` / `0x143110824`).

**S31 `0x140cb986f`.** `r14b == 0` -> no result (`0x140cb99dd`).
`0x140599670(&[rbp+0x640])` destroys block2.

**S32 `0x140cb988d` the back-transform snap (batch path only).**
`flags = byte[record0+0x3e]`; `facing = (~flags & 1) && hsum(record0+0x10*dir)
> [rbp-0x40]` -> `r12b`; `out+0x41 |= (flags & 1)` (`0x140cb98e2`),
`out+0x42 = (flags>>2)&1`, `*index = word[record0+0x3c]`.
`n = record0+0x10`; `delta = block0+0x460 - block0+0x450`
(`0x140cb98ce` / `0x140cb98e5` - the **S23** endpoints);
`s = -hsum(n * delta)`; skip when `s < 1.1920928955e-4` (`0x142f7aad8`);
`t0 = hsum(n * block0+0x450) - hsum4(record0+0x00)` (the second term is a
plain four-lane sum, **not** a dot with `n` - section 8);
`r = rcpss(s)`; `t = (2.0f*r - r*r*s) * t0` (2.0f = `0x1431107f0`);
skip when `t < 0` or `t > 1.0f`;
`record0+0x04 = (block0+0x450 + t*delta).y` (`0x140cb99b9` - only lane 1 of the
record's first quad is written).

**S33 `0x140cb99c5` point splice (every path that reached S32).**
`record0+0x00 = [rbp+0x10]` and `record0+0x08 = [rbp+0x18]`: lanes 0 and 2 of
the record's first quad are overwritten with the query point's x and z by
single-lane stores; the other lanes survive.

**S34 `0x140cb99dd` no-result cleanup.** `xmm6 = record0+0x10`, `r12b = 0`;
if `[rbp+0x5b0] != 0 && ([rbp+0x5bc] & 0x80000000) == 0` the temporary
container is released (`0x140578190`).

**S35 `0x140cb9d46` the speed gate.** `comiss xmm9, [body+0x610]`; if
`xmm9 < body[0x610]` -> write-out; else `comiss dt, xmm9`; if `dt <= xmm9` ->
**no result** (`0x140cb9f9e`). `xmm9` is zeroed at `0x140cb9d42`,
`0x140cb99e1` and `0x140cb99c1`, and every path that reaches the gate goes
through one of those, so in practice the gate is `0 < body[0x610] || dt > 0`
(U4).

**S36 `0x140cb9d5f` the write-out.** `r12b == 0` -> no result.
`obj = record0+0x20`; if null -> the plain write. Otherwise five tag probes
`0x141c5d780(obj, 0x55 / 0x23 / 0x2e / 0x22 / 0x68)`; when one answers, the
variant path runs `0x142018990(&[rbp-0x20], &[rsp+0x60], &[rbp-0x30], &[rbp],
dword[obj+0x138])`, then the S12 handle decode, then `0x142010350(word
[record0+0x38])` -> `r15 = the resolved id`, then
`0x140ca5b90(body, &dir, &[rsp+0x50], r15)` transforms `record0+0x00` in place
at `[rbp+0x20]`; `out+0x00..0x0f` = that transformed quad,
`out+0x10..0x1f` = `record0+0x10`, `out+0x38` = `record0+0x28`,
`out+0x30` = `dword[rsp+0x50]`. Plain write (`0x140cb9f68` / `0x140cb9f71`):
`out+0x00` = `record0+0x00`, `out+0x10` = `record0+0x10`,
`out+0x38` = `record0+0x28`, `out+0x30` = `dword[0x1441880e8]` (0).
Common tail `0x140cb9f86`: `out+0x34 = r15d`, `out+0x40 = 1`,
`*index = word[record0+0x3c]`.

**S37 `0x140cb9f9e` the no-result write.** `out+0x00 = out+0x10 = 0`,
`out+0x30 = dword[0x1441880e8]` (0), `out+0x34 = r15d` (0), `out+0x40 = 0`,
`out+0x38 = 0xffff0000ffffffff`; **the u16 index is not written**.

**S38 `0x140cb9fbd` epilogue.** `0x140599670(&[rbp+0x100])` destroys block0,
stack-cookie check `0x1426c3d40`, restore xmm6-xmm15, `ret`. There is no
return value a caller can use; the verdict is `out+0x40`.

## 2. The four evaluator call sites

`0x1420328c0` is always called `(rcx = body[0x240], rdx = &record,
r8 = &block)` and answers in `al`.

| # | site | record | block | start A | end B | expansion | repeats |
|---|---|---|---|---|---|---|---|
| E1 | `0x140cb9086` | record0 | block0 | `base + seed*dir` | `base - speed*dir` | +0x480 = 0 | 5 |
| E2 | `0x140cb949b` | record0 | block0 | `point + FLT_MAX*dir` | `point - speed*dir` | +0x480 = 0.015 splat | 1 |
| E3 | `0x140cb9770` | record2 | block2 | block2+0x450 | block2+0x460 | +0x480 = 0 (copied) | 5 |
| E4 | `0x140cb9b6e` | record0 | block0 | `point + seed*dir + off` | `point - speed*dir + off` | +0x480 = 0 | n = body[0x5bc] |

All four write their endpoints into the block's `+0x450`/`+0x460` first (the
table above names block0's slots; E3's live at `rbp+0xa90`/`rbp+0xaa0`).
Shared query fields: mask `word[body+0x23c]` at `block+0x004`, the shape pair at
`+0x000`/`+0x002`, the point list at `+0x490`/`+0x498` (E2 only), `+0x49c` =
1.0, `+0x4a4` = 0. `A` and `B` are 16-byte `movaps` quads, so the `w` lane goes
into the sweep too.

Read back after a call: `al`; `byte[record+0x3e]` (bit 0 -> `~flags & 1` in the
facing test, bit 2 -> `out+0x42`); `word[record+0x3c]` (the index written to
the caller's `u16`); `record+0x00`/`+0x10` (the facing dot, the snap's plane);
`record+0x28` + `word[record+0x3a]` (S26's sentinel test); `record+0x20` (the
object pointer); `word[record+0x38]` (S36).

## 3. Pass 0 - `MoverWishQueryCached` `0x140cc1870`

- Extent `0x140cc1870-0x140cc18b1`, plus a `.pdata` **group of 3 entries** out to
  `0x140cc1cae`.
- Called as `(rcx = body, rdx = &record0, r8 = &block0)`; returns `bool` in
  `al`.
- **Key**: `dword[body+0x1a60] == dword[body+0x1b00]` (`0x140cc18fe`), plus six
  per-lane `|delta|` comparisons of `block0+0x450..+0x464` against
  `body+0x1ae0..+0x1af4` (`0x140cc194b..0x140cc19bf`, threshold armed at
  `0x140cc1923` with the mask at `0x142f7ab28`'s neighbour block).
- **Store side** `0x140cc1aed..0x140cc1b0e`: `body+0x1b00 = body+0x1a60`,
  `body+0x1ae0 = block0+0x450`, `body+0x1af0 = block0+0x460`. A record pointer
  is cached at `body+0x1b08`.
- **Miss path** runs the evaluator twice itself (`0x140cc1a62`, `0x140cc1b8a`)
  on a local copy of the block (`0x140a01560`) and writes the answer into `out`
  field by field (`0x140cc1bcf..0x140cc1c69`).
- **Hit path** (`0x140cc19d3`) copies `[[body+0x1b08]]+0x00/+0x10` into `out`
  and jumps to the shared tail `0x140cc1b25`.
- **What the writer does with it** (S16): a non-zero return whose
  `(~flags & 1) != 0` and `hsum(record0+0x10*dir) > cos(turn_limit)` sets
  `r12b`, assigns `out+0x41`, `out+0x42` and the index word; S18 then **skips
  the whole search** and goes to the write-out. A non-zero return that fails
  the facing test is discarded (S17 can discard it too); a zero return means
  "no memo".
- The three fields the task asks about are written by the **cache**, not the
  writer: `body+0x1a60` is only *read* by the writer (the shape-set selector at
  `0x140cb8ca4`); `body+0x1ae0`/`+0x1af0`/`+0x1b00` are written at
  `0x140cc1b00`/`0x140cc1b0e`/`0x140cc1af3`.

## 4. The shape-corner pass and the ring-flavour gate

- `0x141ae3eb0` is **not** gated on `_DAT_1439b07b8`. It sits in the branch
  entered from S19 (`r14 != 0 && (byte[body+0x655] == 0 || byte[0x1439b0b50]
  != 0)`), a different condition from the ring-flavour gate.
- Its outputs: the low corner `[rbp+0xa0]` and the extent `[rbp+0xb0]`; the five
  probes are built from them exactly as in S21 and evaluated by E1 - **five
  candidate sweeps, before the ring, whose result leaves the function without
  ever reaching the pentagon or the snap.**
- The `y` gate when accepting a probe is `record0+0x00.y > -FLT_MAX`
  (`0x140cb9137`, `xmm9 = 0xff7fffff`), i.e. "the record's point is not the
  sentinel" - **not** an `out_dir.y < 0` test.
- `_DAT_1439b07b8` (byte at `0x1439b07b8`) is read once, at `0x140cb9273`, and
  chooses the ring flavour: non-zero -> the batch container ring with expansion
  0.015 and `n+1` points (S23-S26, then the pentagon and the snap); zero -> the
  incremental `2*pi/n` loop (S28, no pentagon, no snap).
- `byte[0x1439b0b50]` (read at `0x140cb8af0`) only overrides `body+0x655`;
  `byte[0x1439b08d0]` (read at `0x140cb9654`) gates the mesh-face refinement.

## 5. Mesh-face refinement `0x140cc2290`

Call site `0x140cb9680`, reached only when the shape kind from
`0x142cba720` (S26) is `3` **and** `byte[0x1439b08d0] != 0` (and the registry
sentinel test at `0x140cb94d7` did not short-circuit). Arguments as loaded:
`rcx = rbx` = the shape object taken from `record0+0x28`,
`rdx = &record0`, `r9d = word[block0+0x000]` (the shape pair's low u16),
`xmm2 = 0.04f` (`0x143872cec` = the radius), and `[rsp+0x20] = [rbp-0x40]`
(`cos(turn_limit)`) as the fifth (stack) argument.
Returns `bool` in `al` -> `r14b` (`0x140cb9685`), which is then consumed
exactly like the pentagon's "have a hit" flag; the record it leaves
(`+0x00`/`+0x10` quads, `+0x3e` flags) is read by the ordinary S32/S36 path,
so `query+0x3e` is the same word the acceptance tests read at `record+0x3e`,
and `query+0x10..0x1f` is the normal that reaches `out+0x10`. It **replaces**
the pentagon: `0x140cb9689` jumps straight to the post-loop point
`0x140cb9878`, so the five pentagon candidates never run when it does.

## 6. Final writes and gates

`out` = `source`:

| byte(s) | write path | no-result path |
|---|---|---|
| `+0x00..0x0f` | `record0+0x00` (or the variant-transformed quad) | 0 |
| `+0x10..0x1f` | `record0+0x10` | 0 |
| `+0x30` (dword) | the tag `dword[rsp+0x50]` (variant) or `dword[0x1441880e8]` = 0 | `dword[0x1441880e8]` = 0 |
| `+0x34` (dword) | `r15` = the resolved id (0 unless `0x142010350` ran) | `r15` |
| `+0x38` (qword) | `record0+0x28` | `0xffff0000ffffffff` |
| `+0x40` (byte) | **1** | **0** |
| `*index` (u16) | `word[record0+0x3c]` | **not written** |

`out+0x41`/`+0x42` are written only by sites that got a hit: S16 **assigns**
`+0x41 = (~flags & 1)`; S21 ORs `~flags & 1`; S28 and S32 OR `flags & 1`;
`out+0x42 = (flags >> 2) & 1` everywhere (S16 assigns it before the search, the
others write it after their call).

## 7. Who writes `[rbp+0x550]`/`[rbp+0x560]` (= block0+0x450/+0x460)

| address | owner | value |
|---|---|---|
| `0x140cb8c19` / `0x140cb8c4d` | S14, every call | `point + seed*dir` / `point - speed*dir` |
| `0x140cb906e` / `0x140cb907f` | S21, per probe (5x) | `base_i + seed*dir` / `base_i - speed*dir` |
| `0x140cb92f3` / `0x140cb92fa` | S23, batch ring, once | `point + FLT_MAX*dir` (dead) / `point - speed*dir` |
| `0x140cb9b5f` / `0x140cb9b66` | S28, per candidate (n x) | `point + seed*dir + off` / `point - speed*dir + off` |

The read at `0x140cb9518` is S29's `n1 = normalize2D(record0+0x00 -
block0+0x450)`, the pentagon's direction source; it sees the **S23** values
because it runs immediately after the batch call.

## 8. What the earlier notes get wrong

1. **`_DAT_1439b07b8` does not gate `0x141ae3eb0`.** It gates the ring
   *flavour* (`0x140cb9273`). The corner/extent call belongs to the
   `r14` / `body[0x655]` branch and feeds five candidate sweeps (E1) that run
   before the ring and exit the function on success.
2. **The `out_dir.y < 0` gate does not exist.** The shape pass's extra gate is
   `record0+0x00.y > -FLT_MAX` (a sentinel test); the rings and the pentagon
   have no `y` gate at all.
3. **`s += 0.1` is at `0x140cb8975`,** applied to the *seed*
   (`xmm10 = (0 + seed) + 0.1`). `0x140cb888c` is `speed += dt`.
4. **The snap's endpoints are the S23 pair** (`0x140cb92f3` / `0x140cb92fa`) and
   the "address-order conflict" is not a conflict: the incremental ring (S28)
   can never reach the snap block - only the batch path does. `back_snap` may
   therefore be wired to `solve` without guessing, on the batch path only.
5. **The snap's `t0` is `hsum(n*A) - hsum4(record0+0x00)`,** not
   `dot(start - out_dir, n)`; the two agree only when `record0+0x00` is the zero
   quad. The `s` epsilon is **1.1920928955e-4** (`0x38fa0000`), not `1.19e-7`.
6. **The ring's acceptance operand is `(point - record0+0x00)`,** not the
   candidate `A`. Both rings and the shape pass compute
   `v = hsum((point - record0+0x00) * body[0xc0..0xcc])` and keep the strictly
   smallest `|v|`.
7. **`out+0x41`/`+0x42` are not uniformly ORs** (see section 6).
8. **`0x140cc1870`'s key is `body[0x1a60] == body[0x1b00]` plus the endpoints,**
   and what it caches is the endpoints (`+0x1ae0`, `+0x1af0`), the id
   (`+0x1b00`) and a record pointer (`+0x1b08`) - not the answer record. The
   writer never writes any of those.
9. **The five-candidate loop with `s = dot(scale, base - cand)` is S21,** and its
   per-candidate `s` is `hsum((point - q_i) * dir)` with `E1 = base + seed*dir`
   and `E2 = base - speed*dir`.
10. `MoverWishWriter` has a fifth argument register (`r9`) that no path in the
    function reads.

## 9. Exact unknowns (do not implement these by guess)

- **U1** The *meaning* of `record+0x00` and `record+0x10` after a hit. The
  writer treats `+0x10` as the plane normal (snap) and as the facing operand and
  `+0x00` as the hit point; the evaluator pre-writes two rip constant quads and
  then fills the record through `0x14212db80`, whose value contract is not read.
  Every pentagon endpoint depends on it (`record0+0x00.x` and `record0+0x10.x`
  are the base point's x and z).
- **U2** The initial ring/pentagon pair and the carried lanes of the offset quad:
  the incremental ring starts at `(xmm14, xmm11)` = (`cos(turn_limit)`, the quad
  in `xmm8`) and the pentagon at `(xmm7, xmm6)`; both offsets carry lanes 1 and
  3 from `[rbp-0x20]`. If `record0+0x00` is the zero quad those carries are zero
  and the geometry is clean - see U1.
- **U3** `xmm8` in S29's two length comparisons holds `record0+0x00` there, so
  the test reads `length < record0+0x00.x`. That looks meaningless: either the
  register is live from a stage I mis-ordered, or it is a degenerate guard.
  **Uncertain.**
- **U4** `xmm9` in S35: zero on every path that reaches the gate, so the gate
  reduces to `0 < body[0x610] || dt > 0`; the intended `xmm9` (a hit measure?)
  is not established.
- **U5** `0x1405c6a00` (container reserve) and `0x140a01560` (block copy) are
  *inferred* from their call shape, not read.
- **U6** The cache hit path copies `[[body+0x1b08]]+0x00/+0x10`; what writes
  `body+0x1b08` and what the rest of the cached record holds is untraced.
- **U7** The meaning of `r14+0x1016`, `r14+0xd42`, `r14+0x10c0`, `r14+0xf60` and
  `body+0x1a82` (the shape/chunk object's flags used in S17/S20).
- **U8** `0x140ca75b0`'s exact output (the ramp term) and the identity of the
  `body[0x1520]` sentinel `0x1441880e8`.
- **U9** `body+0x610` (the S35 threshold), `body+0x5b8` and `body+0x65c` (the
  ring radius - the formula matches `ow-sim::fan::fan_radius`, the two source
  fields are unverified).
