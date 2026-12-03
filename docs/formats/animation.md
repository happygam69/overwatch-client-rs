# Animation and the view model

Skeleton, clip format, runtime pose path, first-person blend tree, the retarget
stages and the view-model attachments. Addresses are `0x140000000` + RVA.

**State.** The **file format is solved** (type-`0x006`: family-tagged header,
32-byte metadata rows, packed-u16 rotations, position/scale tracks); the
**runtime consumer is read** (rows sampled per tick, no load-time expansion; the
pose slot has rotation and two vector lanes); the **FP blend tree is read**
(item 3 selects the idle clips, `--anim auto` evaluates it); the **FP retarget is
partly read** (rigs and the dropped-ancestor fold measured; the
reference-skeleton stage open); the **FP camera path** is in
[`camera.md`](camera.md). Open: the Pose2d dataflow VM, the reference retarget
body, the per-frame component consumer.

## Skeleton and rigs

hero asset → gameplay entity; `STUModelComponent` (`0x191835F9`), field
`0x2D124BE2` → character model (`0x00C`) and its skeleton;
`STUFirstPersonComponent` (`0x9D28963F`), field `0xA83C2C26` → a separate
view-model entity whose own `STUModelComponent` names the FP model through the
same field. The view model is a **parallel entity with its own model**, not a
flag. `STUModelComponent` also carries `m_animBlendTreeSet` (`0x523339C1`), the
join to the FP animation set.

`mskl` is the model skeleton: thirteen `i64` section offsets (hierarchy,
matrices, inverse matrices, bind pose, deltas, ids, names, remap, a second
hierarchy), an `i32`, five `u16` counts. Hierarchy entries are 6 bytes (`i16`
parent, `-1` at the root); bind pose records are 48 bytes; bone ids are `u32`
hashes. Measured: Reaper 229 bones / 71 FP; Tracer 200 / 79. The FP rig's neck
sits at the same `y = 1.7104 m` as the character's.

`MrnmHandler` (`0x141b88f10`) builds the render-mesh runtime block from the model
payload (`0xA0` submesh, `0xF8` vertex-buffer, `0x18` index-buffer strides) and
is verified as `fn/MrnmHandler` ([`model.md`](model.md)). It is **not** a
skinning hierarchy — the earlier "parent-indexed tables / used-bone mask" reading
does not survive the verified offsets. `mskl` is the skeleton; how its tables
relate to `MRNM`'s block is unread.

## Bone indices

Three steps: a raw **blend index** in the vertex stream, a **Lookup** table in
`mskl`, and a bone index in `[0, bones_abs)`. The earlier "the Lookup maps the
model's bones to the clip's bone set" was wrong.

**File side.** A vertex element with semantic 4 is the four blend indices
(format `0x07`, four `u16`); semantic 5 is the four weights (u8, summing to
`255`). A census over all 32,280 model assets finds 8,761 semantic-4 records:
8,307 at `index 0` and **454 at `index 1`** — a second four-wide set, always
format `0x07`; on those models the eight weights still sum to exactly `255` on
every vertex and the second set's raw indices are inside the Lookup. No other
semantic index occurs.

**`MsklTableBuild` (`0x141b894d0`)**, called by `ModelChunkLoad` (`0x141b5df70`)
for the `mskl` chunk (version `0x20`), stores the block at **model `+0x08`**.
Runtime `+0x00`, `+0x08`, `+0x10`, `+0x18`, `+0x20`, `+0x28`, `+0x30` are the
files' `mskl` section 0..6 with counts `bones_abs` (108) — chain records 6 B,
matrices 64 B, inverse matrices 64 B, bind pose 48 B, deltas 48 B, then a 32 B and
a 4 B-or-null section; `+0x38` is the 4 B **id** array with count `bones_simple`
(110); `+0x40` a 2 B array with count payload `+130`; `+0x48` a 2 B array with
count `remap_count` (114) at offset 80 — **the Lookup**; `+0x50` a 2 B array of
`bones_abs`; `+0x58` an 8 B array of `remap_count`. Counts also land at `+0x64`
(`bones_abs`), `+0x66` (`bones_simple`), `+0x68` (`bones_cloth`), `+0x6a`
(`remap_count`), and payload `116..130` (seven `u16`s the client never reads
again) is copied to `+0x6c`. Three consequences: the **id array is
`bones_simple` long**, the **Lookup is `remap_count` `u16`s at offset 80**, and
the array at offset 88 is a *second* table of `bones_abs` `u16`s.

**What the tables are.** The Lookup at `+80` is the **mesh slot → bone** map: a
vertex's raw blend index names a slot, not a bone. The array at `+88` is its
**exact inverse** (the slot that names each bone, `0xFFFF` for a bone no slot
names). The array at `+96` is `remap_count` 8-byte records, all `0xFFFFFFFF` on
the four pinned rigs; nothing consumes it.

**Measured over every model asset** (`ow-tank --example bonemap_probe -- --all`;
32,280 assets, 7,359 parsed, 7,328 with skinned meshes and a Lookup):

- the Lookup is a **permutation** on all 7,328 — distinct, in range, no `0xFFFF`;
  815 are the identity;
- `remap_count` is the largest raw blend index over every weighted lane plus one
  on 7,308 models (the other 20 sit lower, spare slots at the end, none
  overflowing), so **no raw index falls past the table**: over 96,140,954
  dominant-influence vertices, `0` name no bone through the raw index and `0`
  through the Lookup;
- the inverse table is the **exact inverse** on all 7,328 and holds `0xFFFF`
  exactly on the `bones_abs - remap_count` bones no slot names (Tracer: 30 of
  229); `0xFFFF` appears there and in no Lookup;
- every submesh of every model carries **`BoneIdOffset` = 0** (payload `+0x6a`,
  runtime `+0x82`), so `raw + BoneIdOffset` and a bare `raw` are
  indistinguishable in this install;
- geometry agrees: the dominant bone sits a median `0.122 m` from its vertices
  through the Lookup versus `0.591 m` through the raw index on Tracer's character
  mesh (`0.0529` vs `0.3417` FP, `0.0511` vs `0.4040` on a view model, and
  `0.0743` vs `0.0828` on the 10-bone pistol where the permutation is nearly
  identity).

**Still open.** No client function that joins a mesh index to a bone (CPU-side or
as an uploaded remap buffer) has been found, so whether it adds `BoneIdOffset`,
how it bounds the index and whether `0xFFFF` means "unbound" stay the reference's
rules — all three unexercisable here. The viewer reads only the **first**
four-wide set, so the 454 models with a second `semantic 4 / index 1` element
lose four influences ([`../not-1-to-1.md`](../not-1-to-1.md)).

## Clip container

Type `0x006`. Header: `+0x00` u64 family word (low 32 bits select the reader);
`+0x0c` u16 frames; `+0x0e` u16 fps; `+0x14` f32 duration = frames / fps;
`+0x18` 1/duration; `+0x1c` fps as float; `+0x20` 1/fps; `+0x24` u32 clip id;
`+0x28` u32 slot/index within the family; `+0x30` 10 × u64 section offsets
(`-1`/`0` = absent). Section 1 begins at `0x80` on the measured families: one
`u32` per record (bone id) plus a size annotation. Families seen: `0x00533C00`,
`0x00532400` (FP blend cards), `0x006D2000` (object/prop idle), `0x00020400`
(two-table FP camera bob), plus the walk, trio and zone families.

**File row, 32 bytes:** `{u16 scale_count, position_count, rotation_count, flags;
u32 scale/position/rotation_key_land; u32 scale/position/rotation_data_land}`.
All six lands are cursor words; data lands are relative to the row's own address,
`rec_at + land * 4`. Keys are frame numbers: `frame = abs(index) % InfoTableSize`,
`InfoTableSize = int(fps * duration) + 1`; index width is `u8` while
`InfoTableSize <= 255`, else `i16`. Rotation tracks: old form 6 bytes (three
`u16`, top bits axis order, low 15 bits scale by `sqrt(2)`, `w` derived); new
form (`flags & 0x400`) 8 bytes with bit-packed mantissa fragments. Position:
legacy `3 x f32` when `flags & 0x200`, otherwise `3 x f16 / 32`. Scale: `u16 /
1024`.

## Runtime pose path

`AnimSamplerRule` (`0x1420feca0`) reads 0x18-stride `{child, weight}` entries.
Child 0 is copied unconditionally; for each later child, each present
rotation/translation/scale lane is replaced only when that child's weight is
`> 0.5`; four scalars are lerped at any weight; absent lanes keep the previous
value.

The pose slot is three 16-byte lanes: rotation at `+0x00` (nlerp, shortest-path
negation when `dot ≤ -1.19e-7`, normalised by `rsqrtps`), then two vector lanes at
`+0x10` and `+0x20` (weighted sum `+= w·src`, `×= 1/total` — the division by the
total happens once at the end, over both lanes). The functions are
`0x141b812c0` (blender), `0x141b82d70` (normaliser) and `0x141b81240` (slot
allocator; scale rests at 1, third lane at 0).

Skinning: a pose replaces the bind's **local** matrix
(`local' = T(pose_t) * R(pose_r) * S(local_s)`), for both the rotation-only
(`Skin::posed_world`) and full (`Skin::posed_world_full`) cases. Measured on the
install: the blend-card clips' *position* tracks land on `skin.local`'s
translations (`crates/ow-tank/tests/blend_bind_check.rs`). The earlier
absolute-rotation formulation is **wrong** (for an unposed child of a posed
parent it computes `inverse(absolute'(p)) · absolute(c)`, so the parent's pose
cancels and a posed bone's children did not follow).

## Kind dispatch

The kind byte at record `+0x0e` has 31 entries. Kinds 2, 3 and 10 have real
handlers; several others land on a default returning 0. Kind 2 resolves the node,
branches on its kind byte, then runs time wrap/clamp, keyframe search + lerp,
dual sample, and optional noise from a static table. Flags at node `+0xc`:
`0x8000` scalar, `0x4000` blend, `0x2000` replace, `0x1000` vec4.

The wrap is read and shipped: `AnimTimeWrap` (`0x140b91ef0`) is a min/max clamp
(`maxss(minss(t, max), min)`) when the node flag dword's bit 0 is clear, and a
truncating modular wrap (`t - (float)(int)(t / max) * max`) when it is set; the
range is the node record's first 16 bytes (`+0x00` min, `+0x04` max, `+0x08`
slot2/noise index, `+0x0c` the flag dword). Wrap *shaping* at `+0x24` (0 none,
2 mirror, 3 ping-pong, 4 square, 5 inverse) is **open**: `FUN_140b9a790` (the
only direct caller of `AnimTimeWrap`) does not read `+0x24`, and the keyframe
helper it calls (`0x140b90c00`) takes only `(out, keys, time)`.

## FP blend tree

Join: `STUModelComponent.m_animBlendTreeSet` (`0x523339C1`) → Tracer's set
`0x0040000000000004` (type `0x021`, 10,517 B, 47 instances). The true items are
`STUAnimBlendTreeSet_BlendTreeItem` (`0xDDD18945`); the `0x3B150012` rows are
embedded payloads. Item 3 is the idle group: clips `c71, c50, d4, bc, 680`; 19
floats, vec2 `(-0.4, 0.4)`, three u8 flags.

- Its graph is `0x0F8000000000000F` (`STUAnimBlendTree`, 28 instances), bound to
  item 3 by CRC. Root → branch-by-category → layer children; Pose2d nodes 3/8
  drive d4/bc; animation nodes 19/23/10 drive c71/c50/680.
- Category 5 → c71 (base idle); category 9 → c50. The layer weight's file default
  is 0.0, so the tree output at defaults is c71; its runtime writer is open.
- `m_63DEDAC0` is a 1-based slot id: on an animation wrapper it indexes the item's
  clip list; on a parameter object it indexes the item's float array.
- The 0.5 sampler gate applies after the tree.

The Pose2d dataflow sources do not resolve as STU assets; the per-tick VM that
produces x/y and the branch category is open.

## FP retarget and attachments

Measured on hero 3: character rig 200 bones, FP rig 79, 64 common ids; every
common bone's bind world matches (worst translation delta `0.0059 m`; arm chain
`0.000 m` / `0.0°`, ids 13/14/44/54/55/74); copying local transforms is exact for
shared bones. Weapon hooks: character 44/74 have dropped intermediate ancestors,
the FP hooks are the composed chain, and
`bind_fp(44) = bind_char(284) * bind_char(44)` (and 285 → 74) holds to
`0.00000 m` / `0.00°`.

Weapon attachments: FP entity child `0x0400000000000017` names the pistol twice at
hardpoints `0x0A`/`0x0B`; on the FP model those are skeleton weapon bones 44/74
(bind `(+/-0.4396, 0.9283, -0.0160)`), origin/identity. Pistol model
`0x0d00000000000413` (10 bones, 5,366 weighted vertices, two textured submeshes)
is drawn rigid in its own bind at palette slot 0.

The unresolved stage is the **reference skeleton**. The card's shoulder rows
(ids 13/54) carry `P = 2.395x` the model bind in the same direction in c50, c65
and c71; every other row is within 1% of bind. No installed model carries the
clip's 83-id set (best coverage 50/83). Direct local application is therefore
wrong by construction at the shoulders; the reference rig is carried by the
clip/asset side or built by retarget code. The clip speaks the **character-rig id
space**, not the FP rig's: of 83 record ids, 71 resolve to the FP skin, 11 are
character-rig extras and one is the section-size word. Do not filter the 11.

### Hardpoints: the class, not the chunk, and no consumer

**There is no `MHRP` chunk in this image, and the model load would refuse one.**
`ModelChunkLoad` (`0x141b5df70`) gates exactly seven tags (`MDLC` `0x165`, `MRNM`
`0x1f`, `mskl` `0x20`, `MOCL` `0x14`, `MESD` `2`, `CLTH` `0x18`, `MSTU` `2`);
`ModelChunkSize` (`0x141b5e1e0`) returns `6` for any other tag and `7` on a
version mismatch, and the load pass runs only when the size pass returns `0`, so
a model carrying an `MHRP` chunk fails to load. The literal `MHRP` occurs **zero**
times in the 75,726,848-byte image in either byte order, while the control tags
occur 2-3 times ([`model.md`](model.md)).

A hardpoint is a `STUModel` instance-array element. Class `0xBE9DDFDF` registers
at `0x14034ba50` through `RegisterComponentTypeDescriptor` (`0x1421cd360`) with
size `0x58`, align `8`, parent `0xF0E34581` (the class descriptor's `+0x20` set
to the base descriptor by `0x1403501f0`; the base registers at `0x14034d940` with
the same size, the same five fields and a 16-byte `m_name` at `+0x08`). The five
own fields are registered by the block at `0x14150d6b0`, each `0x1421d4f30` call
carrying the hash in `r8d` and the runtime offset on the stack:
`0x888BCD8B` → `+0x18` bone-label asset ref (16 B), `0xEDF0511C` → `+0x28` id
(`u64`), `0xFF592924` → `+0x30` bone guid (`u64`), `0xAF9D3A0C` → `+0x38`
rotation (quat, 16 B), `0x7DC1550F` → `+0x48` position (vec3, 12 B).

The setter `0x14151e580` writes `(0, 0, 0, 1)` for `0xAF9D3A0C` and the getter
`0x14151a160` compares against it, so identity is the client's own default.
`STUModel` (`0x871BD3D0`) registers `m_hardPoints` `0xC45F5F6F` at `+0x130` with
**no type argument**, while its `0xFD232466` array is typed `STU_F0E34581[]`;
the element class is not declared. Sibling `0xCB79EE74` (size `0x60`, same
parent, one extra field) is a second subclass.

**No consumer.** Every occurrence of `0xC45F5F6F`, `0xEDF0511C`, `0xFF592924`,
`0xAF9D3A0C` or `0x7DC1550F` in `.text` is a field registration (`mov r8d,
imm32`) or a `cmp edx/ecx, imm32` inside the two shared accessors; the class
hashes occur only in their registrations and descriptor plumbing. So this image
never reads a hardpoint: the composition (rotation then translation, then the
bone's world, then decompose) and the bone rule (match the guid's low 32 bits
against the skeleton ids, `0` = unbound) are the reference tooling's conventions,
consistent with the install but **not** client behaviour.

Install census: FP model `0x0d000000000000f1` carries 135 instances (`0xBE9DDFDF`
44, `0xCB79EE74` 90), Tracer's character model `0x0d000000000002b1` carries 384
(`0xBE9DDFDF` 50, `0xCB79EE74` 215); the base class never appears.
`ow-tank::hardpoint` collects by class, so it sees the 44/50 and not the
siblings; the reference reads the array, so the two readers differ on everything
outside `0xBE9DDFDF`.

### The retarget switches and the bind-pose generator

Both switches are config variables and, like every config name in this image,
**XOR-obfuscated**, so a plain string search cannot find them
([`../tools.md`](../tools.md), `dev/strscan.py`): `anim.EnableProxyRetarget`
(`0x1439a82ac`, kind `2`) and `anim.EnableFinalRetarget` (`0x1439a834c`, kind
`1`). Both are registered by **`FUN_141b21600`** (11,028 bytes) — the one
function that registers the whole `anim.*` surface — at `0x141b22c9a` and
`0x141b22d8a`, each through `FUN_141c285e0(name, description, category, &count,
&kind)` with `count = 0`. The descriptions (`0x1439a82dc`, `0x1439a837c`) decode
to what the names promise.

What is still missing is the **body** of the final stage. `FUN_140d41750` was
recorded as opaque; it is **not** (`fn.py`'s `opaque` flag describes only the
*linear* listing, and this function decompiles cleanly). It is 6,087 bytes and it
is the **pose evaluator**: `pose_state + 0x9f8` the pose buffer of `0x30`-byte
records, `+0x9d0` the `AnimGameData` the bind generator reads, `+0xa60`/`+0xa68` a
zeroed dword array and its count, `+0x9c0` a float set to 1.0 on entry. For each
node, `switch (*(u16 *)(node + 0xa2))`:

| kind | what it does |
|---|---|
| `1` | a blend child: resolves the sub-node (0xa0-byte stride), calls `FUN_140d41610` (`0x140d41610`), then reads a per-node blend weight and a flag byte, and can search the node's 0x18-byte entry table for the id `0xd80000000000668` to take a float from `+0x10` into `pose_state + 0x9c0` |
| `2` | `FUN_14194a2f0(pose_state + 0x9d0, &view, flag, 0)` — **a bind-pose build over the pose buffer** |
| `3`, `4`, `5` | blend accumulation: `func_0x000140678cd0` is a slerp, then `(src - dst) * w + dst` per lane. `w < 0.004` skips the node, `w > 0.996` copies it outright, and `(1.0 - w) * w0 + w0` is the per-bone variant |
| `6` | writes a quad into `pose[(short)(index - 1)].quat` — `+0x00`, 0x30 stride |
| `7` | adds a vec3 into `pose[(short)(index - 1)].translation` — `+0x20`, 0x30 stride |

Two bit flags on a node, `*(byte *)(node + 0x98) & 1` and `& 2`, gate the blend
path. The `& 1` bit was recorded as a candidate for the retarget enables; it is
not — it selects the sampling path (§4 below), and the candidate is withdrawn. The `& 2` test is still untraced.

`FUN_14194a2f0` (639 bytes, one `.pdata` piece) is the bind-pose generator,
`bool build(longlong *src, longlong *dst, char identity, error *err)`:

```text
if src == 0 or dst.count == 0        -> error, false
n = dst.count                        ; param_2[1]
container = *(void**)(src + 0x28)    ; src+0x30 picks which half of the pair
count = (src+0x30 == 1) ? container[8] : container[0]
data  = (src+0x30 == 1) ? container[0] : container[8]
if count != n * 2                   -> "Invalid bone count between dst pose and skeleton", false
if identity == 0:
    for i in 0..n:
        dst[i].quat        = src32[i][0x00..0x10)      ; four floats, copied
        dst[i].translation = src32[i][0x10..0x1c)      ; three floats, copied
        dst[i].scale       = s, s, s, s                ; s = src32[i][0x1c], 1.0 if s < FLT_EPSILON
        src32[i] += 32 bytes ; dst[i] += 48 bytes
else:
    for i in 0..n: dst[i] = identity           ; quat (0,0,0,1), scale (1,1,1,1), translation 0
```

The client's vocabulary slips here: the zero check on `param_2[1]` reports "no dst
frames" while `count != n * 2` reports "Invalid **bone** count between dst pose
and skeleton", both reading the same field — treat it as "the destination pose's
element count". Two layouts fall out: **bind** (source) `0x20` — quat
`+0x00..0x0f`, translation `+0x10..0x1b`, scale `+0x1c`, two quads, which is why
the count check is `n * 2`; **pose** (destination) `0x30` — quat `+0x00..0x0f`,
uniform scale `+0x10..0x1f` (four lanes), translation `+0x20..0x2b`, zero at
`+0x2c`. The three error strings are at `0x14398f83c` (NULL skeleton),
`0x14398f88c` ("no dst frames") and `0x14398f8dc` (the count check) — also
obfuscated, which is why the earlier search for "bind pose" found nothing.

### The pose pipeline: bind → evaluate → compose

Four stages, all decompiling cleanly (`fn.py` prints `listing opaque` for two,
which is about the linear disassembly only).

**1. The entry — `FUN_140d42f40` (130 B).** If `state + 0xaf8` is set, return 1
(already built); zero the node count at `state[0x130]`; `FUN_140d3fa50(state,
state + 0x130, arg)` collects the nodes and returns 0 on failure; `FUN_140d41750`
evaluates into the pose buffer at `state + 0x9f8`; `FUN_140d42fd0(state[0x9d0],
state[0x9f8], state[0xa00])` composes and writes the count at `state + 0xa00`;
set `state[0xaf8] = 1`.

**2. Evaluate — `FUN_140d41750` (6,087 B):** the case map above.

**3. Compose — `FUN_140d42fd0`.** For every pose slot `i`, **in index order**:
`table = pick(anim + 0x18, anim + 0x20)` (an int8 array, one entry per slot),
`p = (int8)table[i]`; if `p < 0` skip (a negative entry is a root); else
`q[i] = q[p] * q[i]`, `s[i] = s[p] * s[i]` componentwise,
`t[i] = rotate(q[p], t[i]) * s[i] + t[p]`, `normalise q[i]` (Newton rsqrt;
`|q|^2 < 1.17549435e-36 → (0,0,0,1)`), `s[i] = (s[0] + s[1] + s[2]) / 3` into all
four lanes, `s[i] = max(s[i], FLT_EPSILON)` (`_DAT_1431162a0` is four
`0x34000000`).

Four consequences the port obeys: the pose is an **array indexed by animation
slot** whose topology is that `int8` parent table, not bone ids (a negative entry
is a root); the table is walked in index order, so parents precede children and
one pass is the whole hierarchy; the scale is **re-uniformed every compose** (the
mean of three lanes), so a non-uniform scale cannot survive even if a clip
authored one; and the floor is `FLT_EPSILON`, the same value the bind generator
compares against.

The `pick(...)` selector: the object holds `+0x28` as a pointer `B` and `+0x30` as
a selector `S`, and the two cases read the **same 16-byte header in two layouts**
— `S == 1`: count `*(u32 *)(B + 8)`, data `*(void **)B`; else: count `*(u32 *)B`,
data `*(void **)(B + 8)`. `FUN_140d41750` does exactly the same on `node + 0x80`
/ `+ 0x88`. So it is **one container with two layouts behind a flag** — an
inline-or-heap buffer idiom — not two rigs on one object. The earlier claim that
`AnimGameData` holds "two of each container" and that this was "the strongest lead
on where the reference-rig half lives" is **withdrawn**.

**4. Sample one node — `FUN_140d408f0` (969 B).** The per-clip sampler, with
**two paths selected by `*(byte *)(node + 0x98) & 1`**: clear — reset, then
`FUN_140d41610(state, 0, node, frames, &weights, 0)` samples the hierarchy in one
call, then compose; set — build a **one-node list by hand**, then evaluate and
compose. The hand-built list pins the node structure `FUN_140d41750` iterates:
`state + 0x130` u16 node count (the evaluator's `*param_2`), `state + 0x132` u16
next free offset into the 0x800-byte node blob at `+0x1c0`, `state + 0x134` u16
entries of 4 bytes each `{kind at +0x00, offset at +0x02}`. It pushes kinds `2`,
then `4` (32-byte payload aligned to 16), then `1` (48-byte payload, filled by
`FUN_14194b1e0`, its `+0x20` set to the current time `state + 0x9c8`), then `5`;
payload offsets are aligned to 4, 16 and 32 bytes and the blob budget is `0x801`.

Frame blending, read exactly:

```text
n = node[0x9c] - 1                       ; node[0x9c] is a u16 frame count
if n <= 1: one frame, weight 1.0
t = n * state[0x9c8]                     ; the current time
t = min(t, n - 2^-13)                    ; 0.00011920929
if t < 0: t = 0
frames = ((int)t, (int)t + 1)
weights = (t - (int)t, 1 - (t - (int)t))
```

## View model and FP camera

- `HorizontalFOV` 103.0°, vertical 70.53° at 16:9; FP near/far `0.01 / 1638.4 m`.
- `STUFirstPersonComponent` hero 3: `m_4B75D84E` 50, `m_E29993A5` 1.25,
  `m_816B830F` 0.875, `m_CF5055F1` 0.8, offset `(0.1375, 0.23375, 0.20625)`; the
  consumer semantics are open.
- Drag spring `m_F486DCF2` (`STU_6AE5A305`): 64 / 16 / -1. The client's per-frame
  spring is on animation `+0x1350` toward `+0x1370`; its target writer is open.
  The 64/16/-1 form is not applied as client behaviour.
- The view model is placed at the character's own transform — same origin,
  same yaw — because every `firstPerson.*` offset defaults to `0.0`; the
  camera path applies no pitch of its own (see [`camera.md`](camera.md)), and
  the rig's pitch split is inside the FP clip, which is unread, so none is
  invented. The view model's **weapons are not placed** while the attachment
  path is unread: the type-`0x35` component stores the refs and reads
  nothing, the image has no hardpoint consumer, and the retarget stage that
  would name the rig the clip speaks is open (§ "FP retarget and attachments"
  above).
- The hero's two `0x00020400` clips are `c15a` (installed) and `c2ef` (not
  installed). `c15a` is a 170-frame camera bob: table 0 has 169 position keys, 13
  rotation keys; table 1 is static. It is not a body animation.

### The character blend set: which clip is a pose, which an animation

Tracer (`0x02E0000000000003`, character model `0x0D000000000002B1`, character set
`0x0040000000000002`) was walked item by item with
`ow-tank::blendtree::read_set_item` / `read_tree`, and every clip the items name
was decoded and **counted by how many of its keyed tracks carry more than one
key**. A track with one key is a constant channel, so a clip whose every track has
one key is a **pose**, not an animation — that is how a frozen hero is told from
a broken evaluator, by data.

| set `0x0040000000000002` | tree | clips | what the clips are |
|---|---|---|---|
| item 0 | `0x0F80000000000071` | 0 | 141 nodes, 14 slots; `layer(add)`/`branch-child` (categories `0x4`, `0x0`), `anim[0]` nodes whose clip array is **empty**, 19 nodes of a recognised class |
| item 1 | `0x0F80000000000004` | 1: `0x0A00000000000053` | **198 records, 0 animated tracks, longest key list 1** — a pose |
| item 2 | `0x0F80000000000072` | 0 | 44 nodes, categories `0x5`, `0x6`, `0x65`, `0x66` |
| item 3 | `0x0F80000000000005` | 36 | every clip 21-206 records with 27-248 animated tracks; 304 nodes, 91 recognised |
| item 4 | `0x0F80000000000A74` | 0 | 43 nodes, none of a recognised class |
| item 5 | `0x0F80000000000AAB` | 0 | 19 nodes, `layer(add)` pairs |
| item 6 | `0x0F80000000000002` | 16 | e.g. `0x0A000000000000C8` 114 records / 76 animated tracks / 16 frames |

So the character body's **item 1 is the rig's pose clip**, not a standing idle:
`item_idle`'s single-animation rule names `0x0A00000000000053` correctly, and that
clip cannot move — rendering it reproduces the bind pose exactly (palette sum
`738.6308` at every sample time). The animated material is in items 3 and 6.

**Direct application to the model rig collapses the character too.** c71
(`0x0A00000000000071`, 83 records, 22 animated tracks) and item 3's
`0x0A000000000000BE` and item 6's `0x0A000000000000C8` each render Tracer as a
folded heap when their records are applied to `0x0D000000000002B1` by the `ids`
join — the same conclusion the FP rig reached, now measured on the character rig,
and what the missing reference-skeleton stage predicts. Evidence class
*observed*; the numbers (`0 animated track(s)` vs `76`) are the read part.

Two consequences: `ow-scene`'s `--anim` plays the clip the data names and prints
`N animated track(s) (longest K key(s))`, so a pose clip says so instead of
looking like a bug (`--anim-seek <s>` poses one instant, `--anim-log` prints the
clock per frame, `--selector` picks the character body over the first-person view
model); and a **selector animation cannot be finished before the
reference-skeleton stage is read** (`anim.EnableFinalRetarget`, `FUN_140d41750`'s
retarget case, and the bone-set asset `0xC76044CD` that names the reference rig).
Playing an animation clip into a selector today would be a stand-in, and
the project rules forbid adding one ([`CONTRIBUTING.md`](../../CONTRIBUTING.md)).

## Open

1. **Bone-index consumer** — the `mskl` Lookup is the mesh slot → bone map and the
   install proves it (permutation, size fit, stored inverse, geometry), but the
   client code that joins a vertex's blend index to a bone is not read: whether it
   adds `BoneIdOffset`, how it bounds the index and whether `0xFFFF` means
   "unbound" are the reference's rules, all three unexercisable here.
2. **Second blend-index set** — 454 model assets declare `semantic 4 / index 1` as
   well as `index 0`; `ow-tank::model` reads only the first set, so the viewer
   drops those influences ([`../not-1-to-1.md`](../not-1-to-1.md)).
3. **Reference-skeleton retarget** — both switches are located, the pose and bind
   records are read, and `FUN_140d41750` decompiles cleanly with its case map
   recorded; what remains is the case-by-case read saying which case is the
   reference→model stage. The shoulders are wrong by `2.395x` under direct local
   application, so the transform is load-bearing.
4. **Pose2d dataflow VM** — read the driver inputs, category and layer weights.
5. **FP component consumer** — the type-`0x35` system that applies `m_position`
   and the four scalars.
6. **FP spring target** — the writer of the `+0x1350`/`+0x1370` target.
7. **View-model event timelines** — the six `0x110` slots are event/state
   timelines; the viewer has no events. They do not write bone transforms.

## Verification

```text
cargo test --release -p ow-tank
cargo run -p ow-tank --example blendset_probe -- 3
cargo run -p ow-tank --example bonemap_probe              # the four pinned rigs
cargo run -p ow-tank --example bonemap_probe -- --all     # every model asset
```

The retired `ow-client` viewer drew the resolved practice range; it never claimed
the client's animation runtime. The paths above remain read or open as marked,
not a posed-character result.
