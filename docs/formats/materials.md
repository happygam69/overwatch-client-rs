# Materials and textures

The texture-specific edges are in [`not-1-to-1.md`](../not-1-to-1.md). It lists
the parser edges, decode/upload substitutions and proof gaps separately from the
material chain below.

The path from a model to a textured surface:

```text
model          MDLC: an array of 64-bit material values
  material     type 008: shader group (085), shader source (088),
               unknown (03A), material data (0B3)
    data       type 0B3: STUMaterialData, holding texture references
      texture  type 004: a header and DXT/BC payload
```

## Current state

- **Chain: read and joined** on the install side. The join has an ambiguity
  decline.
- **Textures: decoded.** BC1, BC2, BC3, BC4_UNORM, BC5_UNORM and BC7 decode to
  RGBA8; BC6H decodes to half floats plus a clamped 8-bit view; BC6H,
  R16G16B16A16_FLOAT and R16_FLOAT keep their exact half words for the upload,
  and R16_UNORM keeps its exact `u16` words for an `R16Unorm` upload, while
  R8G8 and RGBA8 keep the 8-bit view. R16G16_FLOAT (DXGI 34),
  the signed BC4/BC5 variants and the BGRA/depth/video formats the client's
  tables can name are reported as unsupported, not mis-decoded. The in-tree
  BC6H and BC7 tests are derived from the published specifications (Microsoft's
  BC6H/BC7 pages and the Khronos `EXT_texture_compression_bptc` extension);
  this document has no separate BC6H or BC7 section. `dev/tex_oracle.py` is a
  cross-check against an external `texture2ddecoder` wheel that is not in the
  repository, and it refuses BC6H by default. The half-float arbiter its
  docstring describes — the decoded half words compared pixel for pixel against
  `bcdec` (iOrange's reference implementation of the specification's
  arithmetic), with the mode, field and partition tables re-derived from the
  published sources — has no script in this tree, so there is no reproducible
  `bcdec`/`bc7decomp` cross-check here.
- **Bundle-aware reads:** models, looks, materials, material data and textures
  open through `GameData::open_asset`, so bundle-hosted assets are included.
- **Practice-range result (re-measured after the record parser):** the
  `practice_launch` test prints 289 looks, 594 material entries, 120 textures
  decoded, 817 textured submesh draws, 55 placeholder draws, 148 flat fills, 3
  entries without an sRGB base colour, 0 unreadable and 0 ambiguous. These
  counts are **printed, not asserted**: the test asserts
  `draws.len() == 872` (the 817 + 55 split) and `textures.len() > 1`. Accepting
  the `0x0F1` aliases did not move these counts on this install; they match the
  pre-record-parse measurement. Printed with
  `cargo test --release -p ow-scene --test practice_launch -- --nocapture`.
- **Material-data textures:** read at the record/binding layer. The count is
  the byte at `+0x3C`, records are 16 bytes (GUID, zlib-CRC32 input hash, four
  flag bytes), and the client's consumer selects them by hash. The full registry
  census is 121,035 type-`0B3` assets: 11 unreadable, 1,817 empty, 119,207 with
  records and 693,111 records — 693,028 type `0x004` and **83 type `0x0F1`
  aliases in 73 payloads**. The generic material → shader join and the albedo
  name are open.
- **Runtime material structure:** open. The texture-record layer is read
  (count byte, 16-byte records, name-hash comparison); how a material instance
  is built from it is not.

## The model's MDLC chunk

The payload has `MaterialOffset` (i64 at +8, relative to the payload) and
`MaterialCount` (u16 at +104), then `count` 64-bit values at that offset. A
second offset/pointer at payload+0 has its count as the byte at +106; on most
models it is zero.

The u64 values recur across models that share a material: 6,598 distinct
across 52,626 values (~8x reuse). They are **not asset GUIDs**: decoding each
value with the GUID type/index split gives random type fields, and 0 of 52,626
values resolve as assets.

The model also ships a **u32 array**, separate from the u64 values. It is
present in a minority of models, holds small slot ids, and never equals the
low 32 bits of the paired u64 values. Its count is the byte at +106.

`mskl` exists in the files (lowercase tag). Its u32 arrays hold small ids, its
u16 array is index-like with `0xffff` sentinels, and its u64 array ships as all
`0xffffffffffffffff` — a placeholder table the runtime fills.

## The material asset (`0x008`)

A plain 32-byte header with four GUIDs, not an STU:

| offset | reference | type |
|---|---|---|
| `+0x00` | shader group | `0x085` |
| `+0x08` | shader source | `0x088` |
| `+0x10` | unknown | `0x03A` |
| `+0x18` | material data | `0x0B3` |

The GUIDs are not obfuscated. The model's own `MSTU` does not repeat the MDLC
values; its reference fields do not deobfuscate to material GUIDs under the STU
scheme with any tested field hash.

## The material data (`0x0B3`)

The `MATERIAL DATA` asset is job 28: the type registry at `0x143a7c3a0`
maps type `0x0B3` to 28 (`FUN_141fd8300` reads it), and `FUN_141b19160`
registers the job. Its load callback is `FUN_141b1a7b0` and its finalize
callback `FUN_141b1a790`. The material asset (`0x008`, job 2, loader
`FUN_141b1a8e0`) names the material data at `+0x18`.

**The job table is now read**, so those three addresses are the image's own
values rather than an inference: the descriptor `0x141b19160` fills for job 28
holds the job id at `+8`, the load callback `FUN_141b1a7b0` at `+0x48` and the
release callback `FUN_141b1a790` at `+0x78`; job 2's descriptor holds
`FUN_141b1a8e0` the same way. `docs/formats/asset-types.md` section 1b has
the whole table.

The load callback rewrites seven base-relative `i64` fields at `+0x00` through
`+0x30` to `payload + value`; a stored `0` stays null. The file therefore
holds offsets and the resident image holds pointers:

| offset | field | notes |
|---|---|---|
| `+0x00` | `i64` parameter-array offset | `0x48` on every sampled asset |
| `+0x08` | `i64` base-relative field | non-zero in 208 of 4,000 sampled payloads; meaning open |
| `+0x10` | `i64` texture-array offset | read by the loader |
| `+0x18` | `i64` pointer-array D offset | `0x10`-byte records; first qword relative; non-zero in 263 of 4,000 |
| `+0x20` | `i64` pointer-array E offset | `0x10`-byte records; second qword relative; zero in the sample |
| `+0x28` | `i64` field | zero in the sample |
| `+0x30` | `i64` field | zero in the sample |
| `+0x38` | packed parameter counts | loader does not read it; `0x10011` observed. Parameters are **not** implemented. |
| `+0x3C` | packed counts | byte 0 texture count, byte 1 array-D count, byte 2 array-E count, byte 3 zero |
| `+0x40` | `i64` field | zero |

The loader reads the **bytes** at `+0x3D` and `+0x3E` for arrays D and E. The
texture count is the **byte** at `+0x3C`, not the whole `u32`: the texture-set
consumer `FUN_141f1ca80` reads `byte [payload+0x3C]` and walks
`payload + [payload+0x10] + i*16`. On `0x04D000000000358E` the packed word is
`0x106` (6 textures, 1 array-D record); reading it as a u32 would ask for 262
records and run past EOF. The array does **not** always end at EOF: trailing
parameter values and other data follow it, so the invariant is
`offset + 16*count <= length`, not equality.

A texture record is 16 bytes:

| offset | field | notes |
|---|---|---|
| `+0x00` | `u64` texture GUID | normally type `0x004`; 83 type-`0x0F1` alias records observed in 693,111; the consumer copies either without a type test |
| `+0x08` | `u32` input-name hash | zlib CRC32, below |
| `+0x0C` | four flag bytes | consumer does not read them. Install: `0` or `0x0000_8000` (the `0x80` is at `+0x0D`, so the old “flag byte at +12” wording named the wrong byte). |

### The name hash

The client's hash is the standard reflected **zlib CRC32**:
`FUN_141b52ca0(ptr, len, initial)` with polynomial `0xEDB88320` and the table
at `0x143283ce0`, `~initial` on entry and the final complement on return.
`FUN_141bb9810` is the lazy string wrapper that calls it with initial 0 over
exactly `len` bytes. There is no NUL terminator in the hash and the name is
case-sensitive: `CRC32("basecolor") = 0xAD10F602`, `CRC32("BaseColor") =
0xEE205BA5`. Evidence class: **read** for the function and the byte range;
**install** for the record values. The `dev/verify_harness` unit
`fn/Crc32NameHash` compares the Rust leaf against `FUN_141b52ca0` (364 cases,
100% branch coverage, 5/5 mutants).

### The binding

The texture records are selected **by input-name hash**, not by slot index.
`FUN_141f1ca80` (the texture-set consumer) reads the count byte at `+0x3C`,
walks the 16-byte records, and compares the low `u32` at `record+8` with a
fixed expected-hash table at `0x143359748` (eight `u32`s in that consumer).
On a match it copies the record's GUID and resolves it as an asset. The same
shape appears in `FUN_141f1db80` (record hash `0xD9987936`) and
`FUN_141f1e2e0` (record hash `0x0CDA8A9E`, fallback texture
`0x0C000000000001EE`). The expected list belongs to the consumer/material
class, not to the record.

The hash namespace appears to be shared with the shader's **reflection data**
(`0x040`, job 24, `SHADER REFLECTION DATA`): it is registered in
`FUN_141e05cb0` and its loader is `FUN_141e74360`. Its resource records are
`{u32 name_hash, u8 slot, u8 flags, u8 register, u8 space}`. `FUN_141dfea90`
scans them for a name hash, requires flag bit 1 at `+5`, and returns the slot
byte at `+4`. A real reflection asset (`0x0FC08002A9997C7F`) carries
`0xAD10F602` as a resource name. That a material record hash and a shader
resource name hash coincide is **install/inference**, not a read expression:
the reflection loader's shape is read, but the generic function that joins a
material's data to a particular shader's expected list is not, and neither is
which input name (if any) the client treats as albedo.

## The texture (`0x004`)

The loader, the descriptor, the chunk header, the payload chain, the per-level
format arithmetic, the format tables and the upload rules are in
[`texture.md`](texture.md). This page owns the chain that reaches them: the
model's `MDLC` list, the material asset (`0x008`), the material data (`0x0B3`)
and the name-hash binding.

`0x141e296a0` and the per-level size helper `0x142e36ec0` are read and
install-checked, but no oracle unit drives them.

## The id join

A model placement carries a second reference. A scan over 16,357 model
placeables in 41 map chunks finds exactly two resolving qword offsets:

| offset in placeable | value | type |
|---|---|---|
| `+0x00` | the model | `0x00C` |
| `+0x20` | the model's **look** | `0x01A` |

Every one of 14,093 placements in a 40-chunk census names a look, and all 8,331
distinct looks resolve. A look is a `STUModelLook` (`0x5207484B`); its first
field (`0xBAFDAFBA`) is an inline array of `STUModelMaterial` (`0x494B66C1`):

| element field | meaning |
|---|---|
| `0x33E51FDC` | `m_material` — the material asset |
| `0xDC05EA3B` | `MaterialID` — the id the model names it by |

The join is the model's value against the look's id. The practice-range scene
resolves 289 looks and 594 material entries through `GameData::open_asset`;
the earlier store-only samples undercounted the family and are superseded.

`ow_tank::material::base_texture_of_id` implements the join. An id naming two
materials is declined; the scene leaves those submeshes on the placeholder and
names the id.

## Client-side read

`MdlcMaterialRead` (`0x141b88cb0`) copies the MDLC values verbatim into the
tail buffer at `+0xb8` (`count * 8` bytes); the u32 array is copied right after
it, and `+0x38` / `+0x30` hold the two array pointers. `MsklTableBuild`
(`0x141b894d0`) repacks the payload-relative offsets with no transform.

The current-image functions work with 32-bit keys, not the 64-bit values:

- `MaterialAssetLookup` (`0x141b7b9d0`) answers a key from a packed-u64 key
  array and returns a 0x38-byte entry; a miss is a no-return assert.
- `MaterialKeyBind` (`0x141b839b0`) resolves keys and clamps by the u64-value
  count.
- `MaterialSlotBind` (`0x141b8a1d0`) sets the slot count and binds each
  material through the record's u16 at +4.
- `MaterialParamApply` (`0x141b8ca70`) resolves the material descriptor, scans
  the model's key/value records, and stores the min/max times.

How the runtime arrays are built at load time is open. The shipped u64 values
are the loader's input; the runtime record shape is not read.

## Where the store-only read stopped

Earlier samples used `Store::open_ckey` only. That path skips bundle-hosted
assets, so it made the look/material/material-data family look far smaller than
it is. `GameData::open_asset` now follows the client's CMF record flag and reads
the encoded store or the bundle entry. The practice scene is the current check:
289 looks, 594 material entries and 120 decoded textures resolve. The 55
placeholders are named per submesh (ambiguous material id, no sRGB base colour
or a flat fill), not assumed to be missing install content.

## The hero route

A hero's textures are named directly on the hero asset, so a textured model
does not depend on the material chain above. The gameplay entity's
`STUModelComponent` (`0x191835F9`) carries `0x9297ADB4`, a `STUModelLook`
(`0x01A`); hero 3 resolves to look `0x098000000000028D`, which names 8
materials for 9 submeshes. `ow_tank::entity::hero_parts` reads it.

The viewer's base-colour rule is "the material's first **sRGB** texture" plus
"it must have structure in at least two channels". Several readable textures
are normal/mask or flat fills and are rejected; the practice-range launch names
each remaining placeholder per submesh. This is not the client's rule: the
client selects a texture by the input-name hash in its record, and which name
is albedo for a given material class is not read.

## Open

- The client's runtime material pointer structure and material application are
  not read; the viewer is not the client's renderer.
- The generic material-data → shader join is not read. The records and their
  input-name hashes are read (`FUN_141f1ca80` and its siblings), and the
  shader reflection data uses the same hash namespace, but the function that
  chooses a material's expected input list is not. `FUN_141f1ca80`'s expected
  list is eight ordered `u32` hashes at `0x143359748`; the viewer does not walk
  that order, so the base-colour choice is still its first-sRGB heuristic (see
  above), not 1:1.
- The full census leaves 11 registered type-`0B3` assets that do not open
  through `GameData::open_asset`; their records are not in the 693,111 total.
- The record flag word at `+0x0C` is not read by the texture-set consumer.
  Install shows `0` or `0x0000_8000`; bit 15's meaning is open.
- The parameter array (`+0x00` offset, packed counts at `+0x38`) is not
  implemented; only its offset and the packed count word are noted.
- The base-colour rule still leaves 55 placeholder draws, 148 flat fills and 3
  no-sRGB entries on the practice range. Each needs a per-submesh reason.
- The model's `MSTU` field hashes are the install-local route to texture
  references inside the model, skipping the material wrapper.
- The texture sampler path is not read, and the viewer's upload is not the
  client's D3D12 call: it writes RGBA8 through wgpu, `Rgba16Float` for the
  exact-half formats (the substitution documented above), and `R16Unorm` for
  exact R16_UNORM when the device has the optional 16-bit-norm feature. The
  uploaded subresources/levels now follow the client's copy order
  (surface-major, mip ascending) and the resource shape (`mip_count` levels,
  `surfaces` layers), but the client samples a DXGI-format resource through its
  own sampler, so rendering is not 1:1.
- The SRV view dimension (`TEXTURECUBE` vs `TEXTURE2D_ARRAY`) and the cube-face
  direction order are not read. The resource is a 2D array of 6·N layers
  (`0x1426545d0`); the viewer binds a 2D view of layer 0 with the full mip
  chain.
- The `TEXTURE1D` resource and SRV dimension are not implemented. The kind chain
  ends in D3D12 dimension 2 for resource kinds 0/1 (`0x1426545d0`), and
  `0x0C0000000003B039` (flags `0x0001`, 1024×1, one mip, one surface) is a 1D
  texture in the client. The viewer always creates a `TextureDimension::D2`
  texture and binds a 2D view, so it uploads that asset as a 1-row 2D image.
  Open.
- The alternate copy path `0x141f11f90` is not read: it is selected by the
  record-array flag bit 0 (`0x141f0a4e6`), with object flags bit 11 (`0x800`)
  on the same object. Its body is an unresolved `__chkstk` stub in this image,
  and no sampled record array sets bit 0.
- A header `mip_count == 0` is accepted by the loader (it rejects only
  `> 0x10`), but the decoder returns `NoData`; the record builder would produce
  zero levels and a zero-mip D3D12 resource. No sampled asset has it.
- The volume depth axis is not implemented: for `flags & 4` the client creates a
  3D resource and one subresource per mip over the depth slices; the decoder
  returns `UnsupportedLayout("volume")`, and the 3D SRV view dimension is not
  read. No volume asset appears in the 400-asset sample.
- BGRA (`B8G8R8A8_UNORM`/`_SRGB`) and the signed BC4/BC5 variants are mapped by
  the client's tables but not decoded; the EAC/mobile families `0x65..0x70`
  likewise, including their 6x6/8x8 block sizes. They are reported unsupported,
  and `cooked_size`/`level_byte_size` have no exact arithmetic for them: they
  fall back to a 4x4 block or a linear size.
- R16_UNORM (DXGI 56) has an exact value and upload path, but only on devices
  that expose `TEXTURE_FORMAT_16BIT_NORM`; elsewhere the clamped `Rgba8Unorm`
  view remains, and the choice is made at device creation. The unit tests cover
  the format gate, the raw staged bytes and the sample type, not a live GPU
  upload/readback, so the rendering result is not yet proven against the
  client's DXGI 56 resource.
- BC1–BC5 and BC7 are decoded on the CPU to RGBA8 for the viewer, with the BC
  palette and block arithmetic coming from the published formats (the client
  leaves the blocks to the GPU). That CPU decode, the `Rgba16Float`
  substitution for DXGI 10/54/95/96 and the sampler path are viewer choices,
  not the client's D3D12 calls; the 8-bit formats and UINT values are therefore
  not 1:1 at the upload.
- `chunk_mask`'s low bits remain unread (only bit 3 is the streamed flag); the
  install relation `payload_count == popcount(chunk_mask)` is an observation.
- A header `mip_count == 16` is accepted by the loader, but the descriptor's
  4-bit field stores 0 and the renderer would see no levels. The descriptor's
  width field is 14 bits while the header field is a `u16`, so a width above
  16384 truncates as well. No sampled asset has either; the decoder uses the
  header bytes. Open.

### Remaining texture 1:1 gaps (audit 2026-10-29)

These are the texture-path findings that the differential units do not cover;
an item already stated above is strengthened there rather than repeated here.

- **`image_size` used as a stride:** the decoder treats the chunk's
  `image_size` as an exact per-surface run (`image_size / surfaces`). The
  client's record builder `0x141e296a0` advances by each level's own size, so a
  payload padded between surfaces would diverge. No sampled asset is padded,
  and the padded case is unread.
- **Eager all-payload decode:** `parse_asset` opens and decodes every payload
  the header names. The client keeps the immediate request set resident and
  fetches the streamed highest index lazily; the arrival path `0x141dabee0`
  places a payload's chunk levels, and `0x141dac720` rebases the resource when
  the base moves. Residency and lazy arrival are not modelled.
- **UINT formats as UNORM:** the `_UINT` ids that reach a decoder
  (`R8G8B8A8_UINT` 30 and `R8G8_UINT` 50) use the same UNORM path and upload as
  `Rgba8Unorm`; their integer values are not preserved. The other `_UINT` ids
  are reported unsupported.
- **Material fallback:** the viewer does not use the fallback texture
  `0x0C000000000001EE` that `0x141f1e2e0` substitutes when its input hash
  misses.
- **`0x0F1` aliases:** the record consumer copies a type-`0x0F1` GUID like a
  `0x004` one, but the alias asset's own layout and indirection are not read.
- **No oracle units:** the loader `0x141dacf00`, the chunk accessors
  (`0x142e38730`/`40`/`50`, `0x142255e10`), the record builder `0x141e296a0`
  and the per-level size helper `0x142e36ec0` are read and install-checked but
  not differentially driven.

## Verification

```text
cargo run -p ow-tank --bin look -- --join 400
cargo run -p ow-tank --bin tex -- --census 400
cargo test -p ow-tank material --lib
cargo test --release -p ow-tank --test material_real
cargo test --release -p ow-tank --test material_real -- --ignored --nocapture
cargo test --release -p ow-scene --test practice_launch -- --nocapture
cargo test --release -p ow-tank --test texture_real
cargo test --release -p ow-tank --test texture_levels_real -- --nocapture
cargo test --release -p ow-tank --test bc6h
python dev/verify_harness/cli.py fn/Crc32NameHash
python dev/verify_harness/cli.py fn/TexturePayloadGuid
python dev/verify_harness/cli.py fn/TextureRequestCount
python dev/verify_harness/cli.py fn/TextureCountBitsShifted
python dev/verify_harness/cli.py fn/TextureDescriptor
python dev/verify_harness/cli.py fn/TextureDescriptorSizeWalk
python dev/verify_harness/cli.py fn/TextureFormatFamilyBpp
```
