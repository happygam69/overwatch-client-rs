# The texture asset (`0x004`)

The texture loader's own format: header and checks, the descriptor, the chunk header, the payload chain, the level arithmetic, the format tables and the upload rules. The model → material →
texture chain is [`materials.md`](materials.md); the texture's **not-1-to-1 edges** are in [`../not-1-to-1.md`](../not-1-to-1.md).

## Header

Read by the load callback `0x141dacf00`; the descriptor builder is `0x142e2d900`.

| offset | field | notes |
|---|---|---|
| `+0x00` | `u16 flags` | bit 2 marks a volume texture; copied into the object's flags at `+0x08` |
| `+0x02` | `u8 mip_count` | loader rejects `> 0x10` |
| `+0x03` | `u8 format` | the client's **engine enum**, not a DXGI id; loader rejects `> 0x71` |
| `+0x04` | `u8 surfaces` | array size, or depth for a volume texture |
| `+0x05` | `u8 usage` | |
| `+0x06` | `u8 payload_count` | loader rejects `>= 5` |
| `+0x07` | `u8 unknown` | value 1 adds `0x4000` to the object's flags |
| `+0x08` | `u16 width` | loader rejects 0 |
| `+0x0A` | `u16 height` | loader rejects 0 |
| `+0x0C` | `u32 total_size` | every mip, surface and depth slice; **not** a u16 |
| `+0x10` | `u8 base_mips` | loader rejects `> mip_count` |
| `+0x11` | `u8 chunk_mask` | only bit 3 is read (the streamed flag); the low bits are open |
| `+0x12` | `u8 reserved` | carried in the descriptor at bits 59..62 |
| `+0x13` | 13 bytes | unread by the loader |

Evidence: **read** for the fields, the checks and the descriptor; **install** for the values (the six pinned assets below).

The acceptance order (the callback reads the format byte `+3` first): `format <= 0x71`; `mip_count <= 0x10`; `width != 0`; `height != 0`; `payload_count < 5`; `base_mips <= mip_count`. The
0x20-byte availability guarantee is **not** in this callback — it comes from the job registration at `0x141d2ec30`. The loader rejects on neither `surfaces` nor `total_size` nor the reserved
bytes. `TextureHeader::parse` performs the same six checks in the same order and adds a Rust-side 0x20-byte bounds check before reading any field.

The descriptor is a u64:

```text
bits  0..13  width - 1        bits 39..42  mip_count (as stored)
bits 14..27  height - 1       bits 43..47  usage
bits 28..38  surfaces - 1     bits 48..50  payload_count
bits 51..54  base_mips        bits 55..58  chunk_mask
bits 59..62  byte +0x12       bit  63      clear
```

The object's flags at `+0x08` are `flags | 0x100000`, plus `0x4000` when byte `+0x07` is 1. The builder also adds `total_size` to process-wide counters and stores it at object `+0x40` —
bookkeeping, not part of the descriptor.

## total_size and the two size walks

`total_size` is the asset's on-disk byte count summed over every level and surface. A level's resource dimensions are `max(width >> mip, 1)` and `max(height >> mip, 1)` (`0x142e2db70`,
`0x142e2db50`). The renderer's block helper `0x142e36ec0` carries the block width (4, 6 or 8) and the bytes per block (8 or 16) for the ids it knows; it is **not** a universal per-format
footprint. The ids `0x47`, `0x4a`, `0x4d`, `0x50`, `0x52`, `0x53`, `0x55`, `0x5f` and `0x65` have no entry; its EAC families are 4x4 for `0x66..0x6a`, 6x6 for `0x6b..0x6d` and 8x8 for
`0x6e..0x70`. It has no zero-dimension guard — that belongs to the runtime walk below.

For the canonical 4x4 block ids: round width and height up to whole 4x4 blocks, multiply by the block bytes, then by the depth. `row_pitch` is the rounded width times the block bytes,
`slice_pitch` is `row_pitch` times the rounded height, and the level size is `slice_pitch` times the depth; the rounding stores one whole block even at 2x2 or 1x1.
`crate::texture::level_dimensions` is the dimension half and `level_byte_size` the stored-size half — exact for those canonical 4x4 BC ids, and an **extrapolation** for the 6x6/8x8 EAC
families and the remaining mobile ids. The recorded `total_size` equals the sum over all levels and surfaces on all 400 sampled assets (the sum the chunk's `image_size` uses), but every
sampled format is a 4x4 BC id, so that equality is not evidence for the extrapolated ones. The client's `0x142e37260` likewise returns 8 or 16 for a subset of ids and 0 for several accepted
ids: not a universal cooked-size formula either.

The **runtime** size walk `0x142e37070`:

```text
total = 0
for each of mip_count levels:
    total += width * height * depth
    width  = max(width  >> 1, min)     min = 4 for block formats, else 1
    height = max(height >> 1, min)
    depth  = max(depth  >> 1, 1)
size = bpp * surfaces * total >> 3
```

The two agree whenever every halved dimension stays a multiple of 4 — a power-of-two block texture at least 4x4, and the six pinned assets. They differ for a non-power-of-two block texture
and for one below 4x4 (2x2/1x1), where the runtime walk multiplies pixels while the recorded sum carries the 4x4 ceil: 5 of a 400-asset sample are non-power-of-two and their recorded
`total_size` is 20 to 84 bytes larger than the walk. Both are client expressions; on the sampled 4x4 assets the field follows the recorded-sum arithmetic.

`bpp` comes from the format switch `0x142e372b0`: 128/96/64/32/16/8/4/2/1/12 bits per pixel for the linear families, 4 or 8 for the block families. The walk's "is block" list is BC1..BC5,
BC6H and BC7 only — the mobile ids `0x65..0x71` are not in it, so the walk clamps them at 1, exactly as the client does. A zero width, height, depth, mip count or surface count gives zero.

Both switches read their cases from tables in `.text`, not globals: the format switch's dword jump offsets at `0x142e373d0..0x142e3741c` and its byte case table at
`0x142e37420..0x142e37491`; the size walk's dispatch block at `0x142e37164..0x142e37189` (current-image addresses, not `0x143e…`).

For a volume texture (`flags & 4`) the header's `surfaces` byte is the depth and the surface count is 1; both formulas are called with those values (`0x142e2dbb0`).

## The payload chain

`payload_count == 0` means no chunk header: the block run starts at `+0x20` and is `total_size` bytes. `0x142e2d900` stores that pointer at object `+0x38` and `total_size` at `+0x40`, and
the no-payload branch of the renderer setup `0x141e29210` builds the whole subresource list from those two values, first mip 0, last mip `mip_count - 1`.

`payload_count >= 1` means a 16-byte chunk header at `+0x20` (`0x142e2d900` stores `header+0x20` at object `+0x38`):

| offset | field | read at |
|---|---|---|
| `+0x00` | `u32 first_from_smallest` | `0x142e38740` |
| `+0x04` | `u32 level_count` | `0x142255e10` |
| `+0x08` | `u32 image_size` (block bytes in this chunk, all surfaces) | `0x142e38750` |
| `+0x0C` | `u32 header_size` (`0x10` on this install) | `0x142e38730` adds it to the chunk pointer |

Evidence: **read** for all four fields and offsets; **install** for the values (the six pinned assets and the bundle-aware 400-asset scan: every sampled chunk has `header_size == 0x10` and
an `image_size` equal to the per-level sum of the levels it claims).

Data starts at `+0x20 + header_size`. `first_from_smallest` counts back from the smallest mip, so the chunk's first level is `mip_count - 1 - first_from_smallest`; the embedded chunk holds
level 0 exactly when that is 0. Otherwise the missing levels are separate payload assets (type `0x04D`), each with the same 16-byte chunk header at its own `+0x00` and data at `header_size`.
Which levels a payload holds is its **own header**, not its index. The payload GUID (`0x142e37520`):

```text
parent & 0xF0FFFFFFFF
  | (index & 0xF) << 32
  | (base & 3) << 40        base = 0 for a texture parent
  | 0x0320000000000000      type 0x04D
```

`chunk_mask`'s low bits are **not read**; only bit 3 is the streamed flag. The install relation `payload_count == popcount(chunk_mask)` (all 400 sampled) is an observation, not a per-bit
meaning: `0x0C000000000470E8` has mask `0x0B` with payloads 1 and 2, `0x0C000000000064D2` mask `0x05` with payload 1.

Requests and residency use the **descriptor fields** (mip_count, base_mips and chunk_mask are 4 bits there):

```text
streamed = popcount((chunk_mask & 0xF) >> 3)          # only bit 3 survives
resident = if payload_count > 1 { streamed } else { 0 }   # object +0x0C
requests = if payload_count > 1
             and (mip_count & 0xF) - (base_mips & 0xF) > streamed
           then max(1, payload_count - streamed - 1)
           else 0
```

The 4-bit truncation is reachable: the loader accepts `mip_count == 16`, which the descriptor stores as 0. The requests are payload indices `1..=requests`; the highest index (`payload_count
- 1`) is the streamed chunk when mask bit 3 is set. The build's alternative residency branch — `mip_count - chunk.level_count`, through `DAT_14414ce69` at `0x141dacf00` — is not taken: that
byte is 0 here.

The two arrival paths differ. `0x141dabee0` reads the chunk accessors (`0x142e38730`/`40`/`50`, `0x142255e10`) and copies the chunk's own `level_count` levels; the rebase path `0x141dac720`
calls no chunk accessor and copies from the new base to `mip_count`. The loader requests `1..=requests` immediately and fetches the highest index lazily when bit 3 marks it streamed. On the
six pinned assets the highest index happens to hold level 0 (`0x0C000000000009C1`: payload 2 is level 0, payload 1 level 1; `0x0C0000000003A505`: payload 1 is level 0 and streamed) — an
**install** observation, not the selection rule. The decoder reads every payload the header names (`1..=payload_count-1`) and places each by its chunk header; a payload that does not open is
reported, not skipped.

The byte order inside one run is **read** from the subresource-record builder `0x141e296a0`: the outer loop is the array element and, for a cube, the six faces; the inner loop is the mip
levels from the run's first level upwards (largest first); the pointer advances by each level's own size (`0x142e36ec0`). So a run is **surface-major, mip 0 first within a surface**. The
record index is the D3D12 subresource number `(array * faces + face) * mip_count + mip` (`0x142e36e80`; `faces` is 6 for renderer types 4/7, else 1). The upload/copy path `0x141f0a000` walks
those records with its record-array bit 1 set (`0x141f0a53a`), giving `mip + surface * mip_count` — the same order. The embedded tail is uploaded at creation (`0x141dac400` → `0x141e29210`);
a payload when it arrives.

The resource shape comes from the kind chain `0x142e2dc70` (descriptor flags → kind 0..6) → `0x141e7ba50` (kind → renderer type 1..7) → `0x143357d40[type]` (type → resource kind 0..8) →
`0x1426545d0` (resource kind → D3D12 dimension): **kinds 0/1 = `TEXTURE1D`** (dimension 2), **kinds 2..7 = `TEXTURE2D`** (3), **kind 8 = `TEXTURE3D`** (4). The cube kinds 6/7 set
`DepthOrArraySize = array_count * 6`; `MipLevels` comes from the renderer descriptor's mip field. So a cube is a 2D array with six layers, and a `flags & 1` 1-row image is a **1D** resource:
`0x0C0000000003B039` has flags `0x0001`, 1024×1, 1 mip, 1 surface → kind 0 → type 1 → resource kind 0 → `TEXTURE1D`. The viewer always creates a `TextureDimension::D2` texture and a 2D view
of layer 0, so it uploads that asset as a 1-row 2D texture; the 1D resource/SRV dimension is **not read** and is open, as are the cube-vs-array view dimension and the cube-face order.

When the embedded chunk does not start at level 0, the **resident base** (`resident_mips`, descriptor `+0x0c`) is subtracted from the level index: `0x141e7ba50` builds the initial texture
with `mip_count - resident` levels and the chunk's levels are copied at `first_level - resident`. A streamed payload's arrival places its own `level_count` levels; the rebase path then
creates the resource at the new base and copies the existing tail down, so the final resource is the full chain. The decoder reads that final chain: the union of the embedded chunk and every
payload, each at its own absolute level.

## Format mapping

The stored byte is the engine enum. Two client tables resolve it: `ENGINE_TO_PM[stored] = pm` from `0x143356f50` (0x72 8-byte records, byte 0) and `PM_TO_DXGI[pm]` from `0x14348f500` (u32).
The composition is `ow_tank::texture::dxgi_of`, and the full stored-byte → DXGI table lives in `crates/ow-tank/src/texture.rs` (`ENGINE_TO_PM`, `PM_TO_DXGI`) — the doc keeps only the rows
that a conclusion rests on.

Points that are easy to get wrong:

- **Stored `0x33` is `R8G8_UINT`** (DXGI 50), not R16_UNORM — the old repo
  mapping was wrong, and the census's 19 assets with that byte carry two 8-bit
  channels.
- Every other byte the loader accepts — 0x00, 0x13, 0x15, 0x16, 0x19, 0x26,
  0x30, 0x43, 0x45, 0x46, 0x57, 0x65..0x70 — maps to no DXGI format (`0`). The
  `0x65..0x70` group still has a renderer family and block size (`0x65..0x67`
  family 1 at 4 bpp; `0x68..0x70` families 8/9/10 at 8/4/2 bpp, `0x142e371c0`
  giving 4x4, 6x6 and 8x8) but no DXGI entry: they are the mobile
  block-compression families with no D3D equivalent, so a decoder that cannot
  render them must say unsupported.
- **sRGB is the DXGI id, with no separate client predicate**:
  `R8G8B8A8_UNORM_SRGB` (29), `BC1/BC2/BC3_UNORM_SRGB` (72/75/78),
  `B8G8R8A8_UNORM_SRGB` (91) and `BC7_UNORM_SRGB` (99).
  `ow_tank::texture::is_srgb_format` is that predicate; `is_srgb_dxgi` is the id
  set.
- **BC2 and BC3 decode the colour half with the four-colour block** even when
  `c0 <= c1`; BC1 keeps its three-colour branch (index 2 the integer average,
  index 3 transparent black). Evidence: the client uploads BC2/BC3 as DXGI
  74/75/77/78 through `0x143356f50` and `0x14348f500` — `0x4A`/`0x4B` → PM `0x3B`
  → 74, `0x4C` → `0x3C` → 75, `0x4D`/`0x4E` → `0x3D` → 77, `0x4F` → `0x3E` → 78
  — and D3D's rule for those formats is a four-colour colour block plus a
  separate alpha half. The resource builder `0x1426545d0` writes that id into
  the resource `Format`, the SRV helper `0x142653b90` uses it for the colour
  view, and the copy path `0x141f0a000` moves 16-byte block records with no CPU
  expansion. The image contains **no client palette function** for BC1/BC2/BC3:
  the format identity is **read**, the palette arithmetic is **specification**.

## sRGB and the upload colour space

The client uses the same table on both sides of the upload:

- the resource-descriptor builder `0x1426545d0` writes `0x14348f500[pm]` into
  the descriptor's `Format`. It switches to the typeless table `0x14348f730`
  when the texture object's `+0x3c` byte is set, or for a depth format whose `+4`
  bit 0 is set — which makes the **resource** typeless, not a different colour
  space;
- the SRV builder `0x14264be60` writes the format returned by `0x142653b90` into
  the view descriptor (the `Format` store at `0x14264c09b`, past the
  auto-detected body end at `0x14264c012`, so it is in the unanalysed tail
  rather than absent). For every colour format that is again `0x14348f500[pm]`;
  the only overrides are the depth/video plane ids (renderer formats 131..136 →
  plane views), never an sRGB retag.

So the asset's own DXGI id is the rule: the client neither promotes a linear texture to sRGB nor drops an sRGB one at the view. The viewer carries the predicate through `SceneTexture::srgb`
and, on the 8-bit path, uploads `Rgba8UnormSrgb` when true and `Rgba8Unorm` when false (`ow-client/src/surface.rs::upload_format`); exact-half formats take the `Rgba16Float` substitution
below. The 1×1 white slot and the UV checker are viewer-generated and stay sRGB so the grey checker does not shift. The viewer's upload is **not** the client's D3D12 call — it writes RGBA8,
or `Rgba16Float` for the exact-half formats, through wgpu with no client sampler — but it uploads every decoded subresource (mip levels, array layers) in the client's copy order.

For the install's material lists the stored bytes used are 30, 73, 76, 79 and 100 (the five non-BGRA ones); the predicate also accepts 0x5C/0x5E, which no sampled material texture uses. The
material side derives its colour-format test through this mapping instead of keeping a second list.

## 16-bit, HDR and the pinned assets

The client's resource keeps the DXGI format; it never expands 16-bit or HDR values to bytes on the CPU:

| stored byte | `0x143356f50[stored]` (PM) | `0x14348f500[PM]` (DXGI) | format |
|---|---|---|---|
| 0x0A | 0x32 | 10 | R16G16B16A16_FLOAT |
| 0x37 | 0x0B | 54 | R16_FLOAT |
| 0x39 | 0x07 | 56 | R16_UNORM |
| 0x60 | 0x44 | 95 | BC6H_UF16 |
| 0x61 | 0x43 | 96 | BC6H_SF16 |

`0x1426545d0` writes `0x14348f500[pm]` into the resource descriptor's Format (`param_1[8]`), and `0x141f0a000` copies the stored block records with no CPU expansion. For stored `0x39` the
path is fully typed: PM `7`, DXGI 56, and the typeless companion `0x14348f730[7]` (53, `R16_TYPELESS`) is **not** selected for an ordinary colour texture (`0x1426545d0` uses it only when
object `+0x3c` is non-zero, or when `0x143357d60`'s row has bit `0x20` set and the object's flags have bit 0 — `0x143357d60[7]` is `1`, so the second gate is false). `0x142653b90` uses
`0x14348f500[pm]` for the default colour SRV too, with special cases only for PM `0x83..0x88`. `0x142e372b0` maps PM 7 to family 0 at 16 bpp, and `0x142e36ec0` sizes each level as `(width *
16 >> 3) * height`. The copy path is a byte copy: no CPU R16 conversion or format switch was found.

Decoding and the upload resource are the viewer's: BC6H (95/96), R16G16B16A16_FLOAT (10) and R16_FLOAT (54) decode to exact half words, four per pixel in `r, g, b, a` order
(`Texture::rgba16`), R16_FLOAT padded `(r, 0, 0, 1.0)` (`0x0C000000000009C1`) — a D3D one-channel float view supplies exactly that; no value is rounded or clamped. `ow-client/src/surface.rs`
uploads those levels as `Rgba16Float` (eight bytes per pixel, 256-byte row pitch) — a **viewer substitution** for DXGI 10/54/95/96, not a claim the client creates that resource; it has the
same four 16-bit float channels and is filterable without an optional feature. R16_UNORM (56) keeps the stored words exactly as well as the rounded 8-bit view, uploaded unchanged as
`R16Unorm` when the device has `TEXTURE_FORMAT_16BIT_NORM`; absent the feature the uploader keeps the clamped `Rgba8Unorm` view. The single channel is not splatted: the client's D3D view
returns `(r, 0, 0, 1)` and WebGPU's `R16Unorm` sampling has the same defaults. The staged bytes are tested; **no test performs a live GPU upload or readback**.

| GUID | format (stored → DXGI) | mips × surfaces | total_size | descriptor | chunk |
|---|---|---|---|---|---|
| `0x0C000000000009C1` | 0x49 → 72 BC1_SRGB | 11 × 1 | 699064 | `0x03CB158000FFC3FF` | `[8, 9, 43704, 16]` |
| `0x0C0000000006A2C6` | 0x60 → 95 BC6H_UF16 | 8 × 6 | 131232 | `0x00C18400501FC07F` | `[7, 8, 131232, 16]` |
| `0x0C0000000003A505` | 0x64 → 99 BC7_SRGB | 10 × 1 | 349552 | `0x04CA2500007FC1FF` | `[8, 9, 87408, 16]` |
| `0x0C000000000064D2` | 0x51 → 80 BC4_UNORM | 8 × 1 | 174760 | `0x02BA2400007FC1FF` | `[6, 7, 43688, 16]` |
| `0x0C000000000470E8` | 0x51 → 80 BC4_UNORM | 9 × 1 | 699048 | `0x05BB248000FFC3FF` | `[6, 7, 43688, 16]` |
| `0x0C000000000470D8` | 0x51 → 80 BC4_UNORM | 8 × 1 | 174760 | `0x04BA2400007FC1FF` | `[6, 7, 43688, 16]` |

The cubemap embeds all eight levels. The other five keep level 0 in a separate payload whose own chunk header names the level: on `9C1` payload 2 is level 0 and payload 1 level 1; on `3A505`
payload 1 is level 0 and streamed (bit 3); on `64D2` payload 1 is level 0; on `470E8` payload 2 is level 0 and payload 1 level 1; on `470D8` payload 1 is level 0. Requests are `[1, 2]`,
none, none, `[1]`, `[1]` and none.

## Tests and units

`ow-tank::texture` pins the header bytes, descriptors, chunk fields, size walks, payload GUIDs and the synthetic surface-major/mip-ascending layout. `tests/texture_real.rs` re-reads the six
headers from the install and scans 400 live assets for the invariants; `tests/texture_levels_real.rs` pins the cubemap and the two multi-mip assets at offsets derived from their headers,
plus one raw `payload_count == 0` six-surface asset (`0x0C000000000117C3`) at independently computed offsets, and its 400-asset scan checks that every decoded level is present, in D3D12
subresource order, at its own dimensions and byte size, and contiguous in the source run. The scan compares each level to the source at the offset the decoder computed, so it proves
completeness, order, sizes and source contiguity; the offset formulas themselves are pinned by the four assets and the synthetic layout test.

The oracle is the recovery image `dev/data/offline_recover/module_offline.bin` (75,726,848 bytes); its bytes at `0x142e2d900`, `0x142e36ec0` and `0x143356f50` were compared with the Ghidra
image and agree at all three.

| unit | client function | cases | coverage | mutants |
|---|---|---|---|---|
| `fn/TextureDescriptor` | `0x142e2d900` descriptor builder | 364 | 100% (1/1) | 12/12 |
| `fn/TextureDescriptorSizeWalk` | `0x142e2dbb0` wrapper (the callee `0x142e37070` is not separately measured) | 364 | 100% (1/1) | 11/11, one declared equivalent |
| `fn/TextureFormatFamilyBpp` | `0x142e372b0` format switch | 374 | 100% (1/1) | 12/12 |

`fn/TexturePayloadGuid`, `fn/TextureRequestCount` and `fn/TextureCountBitsShifted` are also verified (12/12, 1/1, 2/2). The descriptor unit compares only the 16-byte result prefix
(descriptor qword and flags dword); the builder's sentinels, pointers and `total_size` bookkeeping past `+0x10` are not part of its result. The size unit measures the wrapper, not the callee
walk, and keeps `bias <= mip_count` because the client's 32-bit subtraction otherwise makes the walk run almost 2^32 times. The format unit sweeps `0..=0xff`, wider than the loader's
`0..=0x71` domain. `fn/TextureCountBitsShifted` has no branches, so its 100% branch coverage is vacuous.

## Open

- The loader `0x141dacf00`, the chunk accessors (`0x142e38730`/`40`/`50`,
  `0x142255e10`), the record builder `0x141e296a0` and the per-level size
  `0x142e36ec0` are read but have no unit.
- The client's sampler state; the plane selection; the cube-vs-array view
  dimension and the cube-face order; the 1D resource/SRV dimension.
- The UINT path (DXGI 30/50) and the nine EAC/mobile ids with no DXGI entry need
  an explicit unsupported report rather than a decode.
- `chunk_mask`'s low three bits, `usage`, `surfaces == 0` and the reserved bytes
  have no read meaning yet.
- The viewer's CPU decode of BC1–BC5/BC7 and of 16-bit values is a substitution
  for the GPU's; [`../not-1-to-1.md`](../not-1-to-1.md) lists each edge.
