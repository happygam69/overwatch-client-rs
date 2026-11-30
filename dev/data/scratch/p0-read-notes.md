# P0 read notes (audit-ow-tank P0-6, P0-7, P0-8, P0-13)

Worker notes for the audit's remaining P0 rows. Addresses are current-image
(`0x140000000` base). Nothing here is disassembly/decompilation: addresses and
conclusions only, per `AGENTS.md` rule 7. Decompiler output stays in
`dev/data/scratch/` (gitignored).

Image used for the byte reads: `dev/data/offline_recover/module_offline.bin`
(flat map at base `0x140000000`; verified byte-identical to the open Ghidra
program `Overwatch.exe` at `0x140b91ef0`).

---

## P0-13 — the client's kind table (read and verified)

### The table

`0x1439aa320`, 0x24 entries of 0x20 bytes. Read directly from the image
(`pe_layout.py --addr 0x1439aa320` → `raw .data`):

| entry | `+0x00` | `+0x08` | `+0x10` | `+0x14` | `+0x18` |
|---|---|---|---|---|---|
| 0x00 | 0x00 | 0x00 | 0 | 0 | name blob |
| 0x01 | 0x01 | 0x01 | 0 | 3 | `MAP_PLACEABLE_MODEL_GROUP` |
| 0x02 | 0x02 | 0x03 | 0 | 3 | `MAP_PLACEABLE_OCCLUDER` |
| 0x03 | 0x03 | 0x04 | 0 | 3 | `MAP_PLACEABLE_REFLECTIONPOINT` |
| 0x04 | 0x04 | 0x06 | 0 | 3 | `MAP_PLACEABLE_LABEL` |
| 0x05 | 0x05 | 0x07 | 0 | 3 | `MAP_PLACEABLE_TEXT` |
| 0x06 | 0x06 | 0x09 | 1 | 3 | `MAP_PLACEABLE_LIGHT` |
| 0x07 | 0x07 | 0x0A | 1 | 3 | `MAP_PLACEABLE_AREA` |
| 0x08 | 0x08 | 0x0B | 1 | 3 | `MAP_PLACEABLE_ENTITY` |
| 0x09 | 0x09 | 0x0C | 1 | 3 | `MAP_PLACEABLE_SOUND` |
| 0x0A | 0x0A | 0x0D | 1 | 3 | `MAP_PLACEABLE_EFFECT` |
| 0x0B | 0x0B | 0x0E | 1 | 3 | `MAP_PLACEABLE_FOG` |
| 0x0C | 0x0C | 0x0F | 1 | 3 | `MAP_PLACEABLE_INDOORBOX` |
| 0x0D | 0x0D | 0x15 | 0 | 3 | `MAP_PLACEABLE_TYPE_MAP_REGION` |
| 0x0E | 0x0E | 0x16 | 1 | 3 | `MAP_PLACEABLE_TYPE_SPAWN_GROUP` |
| 0x0F | 0x0F | 0x17 | 1 | 3 | `teMAP_PLACEABLE_TYPE_TRIGGER_VOLUME` |
| 0x10 | 0x10 | 0x18 | 1 | 3 | `MAP_PLACEABLE_SEQUENCE` |
| 0x11 | 0x11 | 0x19 | 1 | 3 | `MAP_PLACEABLE_SPAWN_VOLUME` |
| 0x12 | 0x12 | 0x1A | 0 | 3 | `MAP_PLACEABLE_LENSFLARE` |
| 0x13 | 0x13 | 0x1C | 1 | 3 | `MAP_PLACEABLE_GLOBAL_SHADOW_REGION` |
| 0x14 | 0x14 | 0x1D | 1 | 3 | `MAP_PLACEABLE_TYPE_EFFECTVOLUME` |
| 0x15 | 0x15 | 0x1E | 1 | 3 | `MAP_PLACEABLE_TYPE_DYNAMIC_SPAWN_POINT` |
| 0x16 | 0x16 | 0x20 | 1 | 3 | `MAP_PLACEABLE_TYPE_AI_HINT_VOLUME` |
| 0x17 | 0x17 | 0x21 | 1 | 3 | `MAP_PLACEABLE_TYPE_CLOWN_CAR` |
| 0x18 | 0x18 | 0x22 | 1 | 3 | `MAP_PLACEABLE_TYPE_WATER` |
| 0x19 | 0x19 | 0x24 | 1 | 3 | `MAP_PLACEABLE_DEPLOYMENT_ZONE_VOLUME` |
| 0x1A | 0x1A | 0x25 | 1 | 3 | `teMAP_PLACEABLE_TYPE_FRACTURABLE_CHILD_BREAKABLE` |
| 0x1B | 0x1B | 0x26 | 0 | 3 | `teMAP_PLACEABLE_TYPE_SH_PROXY_VOLUME` |
| 0x1C | 0x1C | 0x28 | 0 | 3 | `teMAP_PLACEABLE_TYPE_DIFFUSE_GI_VOLUME` |
| 0x1D | 0x1D | 0x11 | 2 | 1 | `MAP_CHUNK_COLLISION` |
| 0x1E | 0x1E | 0x12 | 2 | 1 | `MAP_CHUNK_PATHING` |
| 0x1F | 0x1F | 0x13 | 2 | 3 | `MAP_CHUNK_SOUNDAREA` |
| 0x20 | 0x20 | 0x1B | 2 | 3 | `MAP_CHUNK_DYNAMIC_SPAWN_GROUPS` |
| 0x21 | 0x21 | 0x10 | 2 | 0 | `teMAP_CHUNK_ADDITIVE_COLLISION` |
| 0x22 | 0x22 | 0x23 | 2 | 2 | `teMAP_CHUNK_ADDITIVE_PATHING` |
| 0x23 | 0x23 | 0x27 | 2 | 3 | `teMAP_CHUNK_STREAMING` |

The id list is exactly:
`00,01,03,04,06,07,09,0A,0B,0C,0D,0E,0F,15,16,17,18,19,1A,1C,1D,1E,20,21,22,24,25,26,28,11,12,13,1B,10,23,27`.
**There is no `0x02` and no `0x08`.** The only model placeable is
`MAP_PLACEABLE_MODEL_GROUP` (slot 0x01, id 0x01).

### The lookup

`ChunkSlotForGuid` (`0x141b32e70`), disassembled from the image:

```
shr  rcx, 0x20          ; bits 32..39 of the GUID
movzx edx, cl
xor  eax, eax
lea  rcx, [rip+0x1e774a8]   ; -> 0x1439aa328 = table + 8
loop:
cmp  qword ptr [rcx], rdx   ; compare the ID at entry+8
je   found
inc  eax
add  rcx, 0x20
cmp  eax, 0x24
jb   loop
xor  eax, eax           ; not found -> 0
ret
found:
shl  rax, 5
lea  rcx, [rip+0x1e77482]   ; -> 0x1439aa320 = table base
mov  eax, dword ptr [rax+rcx]  ; return the SLOT at entry+0
ret
```

So: the scan key is the **id** at `entry+8`, the return value is the **slot**
(`dword [entry+0]`), stride `0x20`, count `0x24`, miss → 0 (which is also
slot 0's value, i.e. `MAP_PLACEABLE_UNKNOWN`).

`MapChunkGuid` (`0x141b32e20`) is the inverse: it loads the qword at
`table + index*0x20 + 8` (the id) and places it in bits 32..39 of the built
chunk GUID (`| (id << 32) | map | 0x0DD0000000000000`). So the GUID byte at
bits 32..39 **is** the table's id, confirming the field split.

Callers, both comparing the returned **slot** with 8 (entity):

```
0x141ff5408: call 0x141b32e70 ; cmp eax, 8 ; jne ...
0x141ff5507: call 0x141b32e70 ; ... mov esi, eax ; ... cmp esi, 8 ; jne ...
```

### Conclusion for P0-13

The client has **no plain-model placeable** distinct from
`MAP_PLACEABLE_MODEL_GROUP` (id `0x01`). `Kind::Model = 0x08` and
`Kind::SingleModel = 0x02` are the reference library's `teMAP_PLACEABLE_TYPE`
values, not the client's; the client's table has neither id, and the client's
dispatch is by **slot**, not by id (`0x141b32e70`). A real chunk whose GUID
carries `0x08` resolves to slot 0 (`MAP_PLACEABLE_UNKNOWN`) in the client.

---

## P0-6 — the time wrap (read and verified)

### The verified unit

`fn/AnimTimeWrap`, entry `FUN_140b91ef0`, args `(float *range, float t)`,
returns `float`. The decompile (`dev/decompiles/AnimTimeWrap_0x140b91ef0.c`)
and the harness fixture (`dev/verify_harness/anim_time_wrap_fixture.py`) and
the tier-2 Rust comparison (`dev/verify_harness/rust_probe.rs::anim_time_wrap`)
all agree:

```
range = float[4] = [min, max/period, slot2, flag-as-bits]
if (flag & 1) != 0:   return t - (float)(int)(t / max) * max     // truncating wrap
else:                 return maxss(minss(t, max), min)          // SSE clamp
```

* `(int)` is x86 `cvttss2si`: truncate toward zero; NaN / ±inf / out of i32
  range → `0x80000000` (integer indeterminate).
* `minss(a,b) = (a < b) ? a : b`, `maxss(a,b) = (a > b) ? a : b` — i.e. NaN
  falls through to the **second** source. This is the point the harness caught:
  the decompile's original IEEE-ordered sequential ifs propagated NaN and the
  unit failed until it was fixed.
* The fixture pins the flag-bit sweep at the front of the corpus
  (`specials`, 16 cases) precisely so a `& 1` → `& 3` mask-widen mutant is
  discriminated (bit 1 set, bit 0 clear: real clamps, mutant wraps).

### Where the range comes from (the sampler)

The only direct caller of `0x140b91ef0` in the image is `0x140b9a9cb`, inside
`FUN_140b9a790` (the animation-node sampler; ~6.3 KB, body
`0x140b9a790..0x140bd8935` incl. chained continuations).

In that function the node record pointer is loaded and passed straight to the
wrap:

```
lVar11 = *(longlong *)(puVar23 + 0x68);      // the node record
uVar28 = func_0x000140b91ef0(lVar11);        // AnimTimeWrap(node, t)
uVar1  = *(ushort *)(lVar11 + 0xc);          // the node's flag word
```

So **the range is the node record's own first 16 bytes**:

| node offset | meaning |
|---|---|
| `+0x00` | min (`f32`) |
| `+0x04` | max / period (`f32`) |
| `+0x08` | `slot2`; the low `u16` is the noise index (the sampler adds `noise_table[((u16)(node+8) + (int)t) & 0x3ff]`) |
| `+0x0c` | flag **dword**: bit 0 = modular wrap; bits 12..15 are the node's own flags (`0x1000` vec4, `0x2000` replace, `0x4000` blend, `0x8000` scalar) |
| `+0x0e` | the node's kind byte (the 31-entry dispatch) |

The node record is **runtime state**, resolved by the sampler from its object
(`*(longlong *)(param_1 + 0x30)` → a `u32` table at `+8`, indexed by the
`u16` at `node + 0xa`). It is not a field of the clip header, and `ow-tank`'s
clip decoders do not carry it.

### The wrap shaping at node `+0x24`

`animation.md:211` records "Wrap shaping at `+0x24`: 0 none, 2 mirror,
3 ping-pong, 4 square, 5 inverse". **Not located.** The sampler
`FUN_140b9a790` does not read `+0x24` at all (its decompile has no `+0x24`
node read; the only `+0x24` in it is an unrelated local). The keyframe-search
helper it calls (`0x140b90c00`) takes only `(out, keys, time)` — no node — so
it cannot apply a node-relative shaping either. The read that produced the
`+0x24` claim was not reproduced in this session; treat the shaping as **open**
until the function that reads it is named.

### What this means for the repo

`crates/ow-tank/src/clip.rs` has no node struct, so `frame_at` cannot supply a
read range/flag. The verified reconstruction can still be shipped and pinned:
implement `anim_time_wrap(range, t)` operation-for-operation and route
`frame_at` through it with the clip's own range `[0, frames]` and flag bit 0
**clear** (the read's clamp branch — inventing a wrap flag would be worse than
clamping). The wrap branch and the shaping stay available on the public helper
and are pinned by tests taken from the harness fixture.

---

## P0-7 / P0-8 — the pose path

(Notes appended below.)
