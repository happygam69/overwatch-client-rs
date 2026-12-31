# What is not 1 to 1

Every `ow-casc`, `ow-tank`, `ow-render` and texture area that is **not** proven
identical to the client, and what would close it. [`deviations.md`](deviations.md) is the
enforced `FIT-*` list; this page is everything else.

Evidence classes are in [`provenance.md`](provenance.md). A row moves only
when a `dev/verify_harness/units/fn-*.json` unit names the current-image address, a
`candidateCrate` probe, passes `python dev/verify_harness/cli.py <unit>` with full
coverage and its mutation gate; a unit whose coverage stage cannot measure the body
proves behaviour but does not close the row. Each unit's declared gaps are in its
JSON (`acknowledgedGaps`), not repeated here. **Verified rows are not listed**:
the unit JSONs and `cli.py list` are the record, and the verified leaves are named
in [`systems-coverage.md`](systems-coverage.md).

## `ow-casc`

The 35-unit CASC suite is `python dev/verify_harness/cli.py casc` (about seven
minutes cold). `cargo xtask verify` does **not** run it.

### Read and install-tested, no unit (stateful / I/O)

| area | client addresses | what is proven | why no unit |
|---|---|---|---|
| `.build.info` row/bool select | `0x14248f2a0`, `0x1424aec30`, `0x1424d8800` | rules read-cited, pinned on synthetic text | no install test yet |
| keyring parse/byte order | `0x1424cebd0`, `0x14248f040`, `0x14248efd0` | read-cited; synthetic byte-order test; keyring read at runtime | — |
| bucket hash, segment/archive selection | `0x142501b40`, `0x14250e100`, `0x14250e720`, `0x14250e400` | fold matched on 1,147,132 real keys; archive is `(packed + 0x1e) >> 30` | stateful/I/O; no plain-buffer signature |
| `DynamicKeyStateLookup` | `0x142501b40` (318 B) | read in `formats/casc.md`; locks the per-bucket mutex, lazily opens the segment | allocator/mutex/segment chain outside the system |
| index entry search, key-state intervals, resolve | `0x1425111a0`, `0x142511540`, `0x1425115d0`, `0x142520590`, `0x142520700`, `0x1425208d0`, `0x142520c60`, `0x1425209a0` | lower-bound walk, equal-range expansion, sink order, interval merge, resident check; every equal group of all 1,148,620 install entries range-checked | stateful |
| page table layout/hash/lookup | `0x14250fcf0`, `0x1425111a0`, `0x1425209a0`, `0x142513230` | 21 records per 0x200 page; record is hash+key9+location5+size4+type1 | all 2,560 install pages are zero, so the branch is dormant |
| archive page cache | `0x1424f48d0`, `0x1424fcd20`, `0x1424fbf00`, `0x1424f8790` + 6 | read operation for operation: 16 slots × 0x10000, LRU, head/middle/tail plan, status 8/10 | lock/I/O state; the plan leaf left coverage at 3/6 |
| bucket segment parse/load | `0x14250fcf0`, `0x14250fc60` | header, hashes, bounds, 5/9 status split, `block_size / 18` floor; install-tested on all 16 files | frees/maps through the allocator vtable |
| encoding header/section/values | `0x142498920`, `0x1424d1c60`, `0x1424d1b40`, `0x142498700` | header verified; section arithmetic read operation for operation; 26,544 page hashes equal MD5 of the body | allocator vtable, five queued reads, container lock |
| CDN index file + page reader | `0x1424d9af0`, `0x1424d9c90`, `0x1424d9f20`, `0x1424dabb0`, `0x1424dad20`, `0x1424da4c0` | footer arithmetic, tail layout, record order; install-tested on all four config indexes, every page MD5 matching | — |
| CDN page selection | `0x1424da730`, `0x1424da590`, `0x1424b0cc0`, `0x1424da910` | `fn/CdnIndexPageSelect` verified (whole-file); streamed mode is an HTTP range read + MD5 | the streamed branch cannot run in the oracle |
| BLTE frame header, N/Z/E/4 | `0x1424a90e0`, `0x1424d61b0`, `0x1424d6e50` | parse order, records, chunk table, Salsa20, dispatch; synthetic tests cover every reject | next unit in the order is `BlteFrameHeaderParse` |

### Ported or reference-derived, not client-read

| area | source | status |
|---|---|---|
| BLTE `Z` inflate | client `0x1425233d0` (zlib 1.3) ported op-for-op in `crates/ow-casc/src/inflate.rs` | port exists but fails on some repetitive payloads, so the shipped `Z` path uses `flate2`; nothing claimed 1:1 (see `formats/casc.md`) |
| CDN routes/fetch/cache | TACTLib `HttpCDNClient.Fetch` / `ICDNClient` | port; 12 offline mock tests, no client address |
| CMF builds 154088 / 150851 | TACTLib `ProCMF_154088`; nothing for 150851 | ports; only 154504 has differential units |
| config text parse | no client address | format-derived; no test against the install's configs |

### Open

| area | state | next |
|---|---|---|
| CDN index batch wrappers | `0x1424b0e50` / `0x1424b0ef0` are not Ghidra functions; expression level only | promote and read |
| CDN HTTP transport | page request shape read; transport still a TACTLib port | `crates/ow-casc/src/cdn.rs` |
| config-to-slot wiring | which writer fills `client+0xf0..+0x110` and `+0x1c0..+0x1e0` | `0x1424b0970` |
| page-table writer | `0x142511d20`, `0x142511c90`, `0x142520cc0`, `0x1426a8ce0` read operation for operation; **not implemented**: every type-3 call site passes a null range and uninitialised stack slots, and the read path never calls it | stays read |
| content key = MD5(decoded) | measured 300/300; no code or test | `blte` has MD5 now |

**Unreadable on this install:** the 63-key keyring lacks the `E` keys, so
22,506 records (1.96%) cannot be decoded; no BLTE `0x10` or outer `4` block was
observed, so LZ4 is synthetic-only; build-154504 key/IV are
differential-only (coverage gap).

## `ow-tank`

### Implemented, but not the client's own behaviour

| area | what the tree does | why it is not 1 to 1 | where |
|---|---|---|---|
| Bundle directory producer | builds the bundle index by scanning the manifest's type-`0x09C` records | the client builds a directory blob in its content database (`0x141fd53a0`) | `src/bundle.rs` |
| Map variation selector | queries the install for `m_mapName` + mode display name, takes the first variation | the client has **no** mode→variation selector; the map arrives as type-`0x002` GUIDs in the level-load message | `formats/maps.md` |
| Map chunk bodies | model and entity bodies at real offsets; nine others are a `teMapChunk.cs` port, measured on real chunks | the nine layouts are the reference's, not the client's: no address is cited for a body, the reflection-point body is not a fixed 168 B, entity references resolve 0 of 39,156 | `src/mapchunk.rs` |
| Clip record layout and kind dispatch | file walk and 31-kind table derived from captures | captures are not the current image; kinds 1,4,5,7,8,15,19,31 cold-unverified | `src/clip.rs` |
| Skin evaluation | weights, bind pose, palette implemented | evaluator known only from a capture; install check is a tolerance | `src/skin.rs` |
| Bone-index join | `mskl` Lookup parsed; vertex index remapped | the *consumer* is unread: whether the client adds `BoneIdOffset`, how it bounds the index, whether `0xFFFF` means unbound | `src/skeleton.rs` |
| STU class/field layouts | typed readers work against an OWLib/TankLib checkout | layouts come from a reference library at runtime, not from the client | `src/classreg.rs` |
| Hero health pools | read from the install, compared to a published source | no client read; no test pins the values | `src/entity.rs` |
| Weapon/graph/volley semantics | records, slots, graph links parse | no address for slot behaviour, per-node dispatch, fire loop or damage | `src/weapons.rs`, `src/graph.rs` |
| Shader instance `0x086` | reference-derived 108-byte header | this build registers **no loader** for the type (`0x143a7c3a0` maps `0x086` to 0); no type-`0x086` asset exists | `formats/shaders.md` |
| LOD selection | `finest_level` takes the union of submesh LOD bytes | the client picks per instance from distance and quality (`0x141b3ce00`); the consumer of the draw record's LOD byte (`+0x134`) is unread | `src/model.rs` |
| Vertex-element decode | `MRNM` element array to positions/UVs/colours/joints | the element record is read (`{semantic, index, format, stream}`, packed `stride << 22 \| offset << 12`); the format-byte → engine-enum join (`0x1434965d0`) is open | `src/model.rs` |

### Read and implemented, not fully proven

| area | client addresses | proven | missing |
|---|---|---|---|
| Map resolver | `0x14143b5c0`, `0x141ff5c80` | 34/34 chunks, 1,358 placeables, 229 models; bit-exact bounds; 63-variation pairing | counts are regression pins, not a client trace; the level-load GUID lists have no client producer (received from the server) |
| Manifest build 154504 | `0x142e48a20`, `0x142e48700`, table `0x1436100c0` | `fn/CmfKey154504` / `fn/CmfIv154504`, 364 cases each; install manifest decrypts to 1,301,598 records | coverage stage cannot measure the body (overlapping-instruction prologue); builds 154088/150851 untested |
| Material data join | `0x141b88cb0`, `0x141b894d0`, `0x141b7b9d0` | model → look → material → data → texture opens on the install | runtime material application and sampler unread |
| Model chunk table, `MRNM` block | `0x141b5e1e0`, `0x141b5df70`, `0x141b893e0`, `0x141b89390`, `0x141b88f10` | per-tag version gate, fixup, size formula, runtime block; `fn/MrnmFixup`/`MrnmRuntimeSize`/`MrnmHandler` pass every channel; 60/60 MSTU chunks parse | MDLC has no unit (`0x141b88e30` has no Ghidra entry); MESD/CLTH/MOCL/mskl unparsed |
| Effect chunks | `0x143610490`, `0x142e4a780`, `0x142e4e8e0` | 0x34 kinds read; builder's per-tag copies implemented; seven components typed | no unit (the builder allocates through a vtable); runtime record and array consumers unread |
| Wwise bank container | `0x1428fc300`, `0x1428fa3a0` | `BKHD` header, version window, section table, `DIDX` records; all 1,045 readable banks parse | no unit; the header XOR key is zero-fill with no writer; no bank carries `DIDX`/`DATA` |

### Open, with no implementation

| area | state | next |
|---|---|---|
| Streaming policy | which chunks load when is unread | `formats/maps.md` |
| Kind-`0x12` cell-to-shape | container and 17-pointer fixup verified; the arrays are not turned into shapes | `formats/maps.md`, `formats/domino.md` |
| Replay frame payload | container prefix read; the bitstream tier's constants ported from the research records (demo magic, record-type dispatch, the 26-key FourCC vocabulary, the playback command model, the highlight file layer) in `replay_demo.rs`/`highlight.rs`; the per-record field layouts behind the FourCCs are not recorded, and the Zstd decompression stays out of the crate by policy | `formats/replay.md`, `replay_demo.rs` |
| Audio decode | Wwise metadata and WEM headers only | `formats/sound.md` |

## Textures

### Parser edges that are not 1 to 1

| finding | tree | client | next anchor |
|---|---|---|---|
| ~~`image_size` as an exact stride~~ **closed** | `build_texture` now derives the per-surface stride from the summed per-level sizes (the `0x141f11b60` upload helper's source advance, `param_4 += uVar4` per row), with the even division as the accepted fallback | `0x141e296a0` advances by each level's own `0x142e36ec0` size | the stride is the sum; a run whose surfaces hold unequal level sets is refused as malformed |
| ~~EAC/mobile block sizes~~ **closed** | `block_dims` gives `0x6b..0x6d` a 6x6 edge and `0x6e..0x70` an 8x8 edge; `cooked_size` uses each format's own footprint | `0x142e371c0` is 6x6 for `0x6b..0x6d`, 8x8 for `0x6e..0x70`; `0x142e37260` returns 0 for nine ids | decode paths still refuse the EAC families (sizing and decoding are separate) |
| Descriptor field truncation | layout uses u16 width/height, u8 mips | descriptor stores 14-bit width/height and 4-bit mips | test 20000×20000 and `mip_count == 16` |
| Eager all-payload decode | decodes every payload the header names | requests `1..=requests` immediately, streamed highest lazily | read the arrival bookkeeping; model the resident tail |
| Header shorter than 0x20 | rejected | the callback reads `+3` first; 0x20 is a job-registration guarantee | policy, not a client check |
| ~~Request leaf width~~ **closed** | `TextureHeader::request_count` passes the descriptor's 3-bit payload field (`& 7`) | passes the descriptor's 3-bit field | the header byte above 7 truncates exactly as the client's read does |
| `surfaces == 0` | decoder builds 2048 layers, `Texture.surfaces` stays 0 | descriptor yields 2048 too | unit on one mip |

### Decode and upload: viewer substitutions

The client creates a DXGI resource and lets the GPU decode; the tree's CPU
decode exists so the viewer can draw. Its output is not the client's bytes.

| area | state |
|---|---|
| BC1–BC5 CPU decode | resource is BC1/2/3/4/5; a CPU RGBA8 view is one allowed implementation |
| BC7/BC6H | exact half words; the resource format is a viewer substitution |
| UINT (DXGI 30/50) | uploaded as `Rgba8Unorm`, so 0..255 becomes 0..1; 19 install assets use stored `0x33` |
| R16_UNORM | exact words, uploaded as `R16Unorm` when the adapter has `TEXTURE_FORMAT_16BIT_NORM`; the fallback clamped 8-bit view is **not** exact |
| HDR | no HDR target or tonemap; the swapchain is `Bgra8UnormSrgb`, so values above 1.0 clamp |
| BGRA / signed BC / depth / video / EAC | refused (honest, but not coverage) |
| 1D / cube / volume | viewer always binds a D2 view of layer 0; a six-layer cube is sampled as face 0 |
| Sampler | repeat + linear min/mag; the client's state is unread |
| DDS export | viewer artifact; float and sRGB export is lossy |

### Material selection

The client's texture-set consumer `0x141f1ca80` fills an **8-slot array in table
order** from the expected table at `0x143359748`:

`0x4B9F2A16 0x3C981A80 0xA5914B3A 0xD2967BAC 0x4CF2EE0F 0x3BF5DE99 0xA2FC8F23 0xD5FBBFB5`

The table-ordered fill, the `0x0CDA8A9E` fallback (`0x0C000000000001EE`,
`0x141f1e2e0`) and the sibling `0x166D2120`/`0xD9987936` scan pair
(`0x141f1db80`) are implemented in `ow-tank::material`
(`texture_set_of_data`, `texture_of_input_cd_a8a9e`,
`texture_of_input_d9987936`), read from the corpus bodies of all three
consumers. The eight input names are not recovered (only their CRC32s are
known), so a caller cannot yet ask for "albedo" by name; the lookup is by
slot. Still open: the `0x0F1` alias indirection (the consumer copies either
GUID without a type test, but the alias's own resolution is unread), and the
material-data → shader join key (the viewer matches the full u64 MDLC value;
the runtime uses 32-bit keys).

On the practice range: 289 looks, 594 material entries, 120 decoded textures,
872 draws, 55 placeholders, 148 flat fills. Printed, not asserted.

### Next anchors, in order

1. R16_UNORM live upload on a device with and without `TEXTURE_FORMAT_16BIT_NORM`.
2. View dimensions: pin the `0x14264be60` SRV-dimension switch and bind 1D, array, cube and 3D views; read the cube-face order.
3. UINT path: a separate integer bind layout, or an explicit unsupported report.
4. Material selection: ~~implement the ordered 8-hash fill~~ done — recover the eight input names (only the CRC32s are known), and read the `0x0F1` alias indirection.
5. Parser edges: ~~per-level bound~~ done — model the EAC decode paths (sizing now uses each format's own block edge; decoding still refuses those families).
6. Sampler: read the client's sampler state.
7. Units for the loader `0x141dacf00`, the chunk accessors `0x142e38730/40/50`, the record builder `0x141e296a0`, the per-level size `0x142e36ec0` and the material consumer `0x141f1ca80`.

## `ow-render`

Verified 2026-12-30 against the complete flood corpus (pass 276). The per-unit
state is [`../dev/data/render_units.csv`](../dev/data/render_units.csv): 535
rows — 390 `match`, 129 `mismatch`, 8 `unread`, 7 `no-claim`, 1 `harness`.
`cargo test -p ow-render --lib` passes (195 tests), but several tests pin the
wrong client values (noted below). The client bodies/bytes in flood are the
truth; the crate comments and `formats/renderer.md` were treated as claims.

### Behaviour and values that are not the client's

| module | what is not the client's | client evidence | close |
|---|---|---|---|
| `device` | `fmix64` returns `low32(x) ^ high32(x)`; the client returns `low32(l) ^ low32(l >> 33)` (no high-32 fold) | `0x142673687..695`, `0x142668ad3..ae1` | drop the `^ (x >> 32)` term; fix `device_hashes` test |
| `device` | `depth_stencil_key` sets bit 31 when `format == 0`; the client tests `(descriptor flags & 3) == 0` | `0x1426689e4..9fa`, `0x142668b21..b28` | pass `flags` and test `flags & 3 == 0` |
| `device` | `plane_format` maps `(0x85, plane 1) -> 47` and `plane >= 2 -> 45`; the client returns 46 for **every** plane of `0x85` (only `0x86` is plane-dependent: 46/47/default 45) | `0x142653b90`, jump table `0x142653c08` | split the `0x85`/`0x86` arms |
| `device` | `BLEND_FACTOR_TABLE` has 12 entries; the image table has 17 before terminator (`15..19` = `INV_BLEND_FACTOR`, `SRC1_COLOR..INV_SRC1_ALPHA`) | `0x143496aa0..ae4` | add entries 12..16 |
| `device` | `FORMAT_FLAG_TABLE` bytes `0x80..0x82` are `11,91,11`; the client low bytes are `91,11,91` | `0x143357d60 + idx*4` | fix the three bytes (bit `0x80` only) |
| `device` | `texture_word` shifts unmasked `sample_log2 << 27`; the client masks `0x38000000` (3 bits) | `0x1426553a3..b2` | mask with `7` / `0x38000000` |
| `device` | `sync_buffer_for_usage` frame reset does `word_10 &= !1`; the client does `word_10 += 0x100` (bumps write epoch, preserves bit 0) | `0x142678200..214` | add `0x100` |
| `device` | `upload_constants` aligns the range `ByteWidth` to 16, recreates on a larger upload, and clamps box/memcpy to the buffer width; the client creates only when the row is null with `ByteWidth = size` (never recreates) and copies `size` | `0x1426799c3..a06`, `0x142679abe`, `0x142679b04..4f` | match null-only creation and `size` box (this hunk is an uncommitted tree edit) |
| `device` | `create_render_target_view` accepts a null texture and emits a record; the client dereferences `[texture+0x14]` unconditionally | `0x142668934` | reject null or label the path as a host extension/panic precondition |
| `request` | `swap_chain_format` applies the six view-only specials (`0x83..0x88`) to the swap-chain buffer format; the swap-chain builders only have `0x20 -> 28`, `0x25 -> 87`, then table `0x14348bf10` (whose `0x83..0x88` entries are `37,28,2d,2d,14,67`) | `0x14262fb0d..32`, `0x142632215..22`, `0x14262fde6..e0e` | use the table directly after the two buffer specials |
| `request` | `SWAP_EFFECT_DEFAULT` comment says `+0x28` bit 0 selects SwapEffect 0/2; DESC1 SwapEffect is 0/4 (`0x14262fae7/fb66`), bit 0 sets `Flags = 2` (`0x14262fb3b..4c`); 0/2 is the old DESC path | same | correct the comment; only the new path is implemented |
| `request` | `FRAME_LATENCY_WAITABLE_OBJECT` (`0x40`) gate documented as the tearing path; the client condition is `[inst+0x80] != 0 && [present+0x49] != 0 && [req+0x45] != 0` | `0x14262faa4..fb6f` | correct the condition/comment |
| `request` | `SwapChainViewRequest` says usage bits other than 0/1 are not read; the client loads the full dword and packs bits 0..5 into `device+0xb8` (`& 0x3f`) | `0x14266a24e`, `0x14266a2e5..f5` | carry/document the full byte |
| `d3d11` | `InitGpus` citation `0x14262f0e9` is an interior stamp; rule out entry `0x14262edc0` | `0x14262edc0..0x14262f9c5` | cite the entry |
| `d3d11` | Vendor wrapper: AMD create slot is `0x14267d450` (vtable `0x143498b28`), Intel vtable `0x143498ba0`, not all four `0x143496c78`/`0x14267d270` | `0x142661a90`, `0x14267d400`, `0x14267d8a0` | correct the doc/claim |
| `replay` + `d3d11_sink` | Opcode `0x02` omits depth at `+0x48` and the sink hardcodes a 2-D box (`top/front/bottom/back`); the client builds `right=left+rounded(width)`, `bottom=top+rounded(height)`, `back=front+depth` and still calls `CopySubresourceRegion` for block formats after the two extent helpers | `0x14266ca9d..cb9a`, `0x14266cabe..cbac`, `0x14266cbf5` | add `depth`; build the full box; do not skip block formats as staging |
| `replay` + `d3d11_sink` | Opcodes `0x03`/`0x04` read `width/height/depth` at `+0x30/+0x34/+0x38`; the client reads `+0x34/+0x38/+0x3c` (`0x04` also uses `+0x30` as front) and block-rounds with `ceil(height/block_h)*row_pitch` | `0x14266cc1a..cd89`, `0x14266ce03..cf0a` | shift the fields and add the block pitch path |
| `replay` + `d3d11_sink` | Opcodes `0x09`/`0x0a` lack the sync `usage` word at record `+0x28`; the sink hardcodes `0x3fff` and `Some(ctx)`; the client passes `[rec+0x28]` with a NULL context | `0x14266d232..d267`, `0x14266d298..d2b3` | parse `usage`; propagate the null/usage policy |
| `replay` + `d3d11_sink` | Opcode `0x22`: format is read from `+0x14` and `+0x18` treated as `tracked`; the client passes `+0x18` (`0x2a`/`0x39`) as `Format`, `+0x10` as `Offset`; `+0x14` is never read by the handler | `0x14266f730..f76b`, writer `0x1426772b0` | swap fields / drop `tracked` |
| `replay` + `d3d11_sink` | Opcode `0x2a` scissor `+0x10/+0x14` are width/height deltas; the client computes `right=left+width`, `bottom=top+height`; the sink passes them raw | `0x142670538..583` | add `left`/`top` in the sink |
| `replay` + `d3d11_sink` | Opcode `0x01` CPU readback writes at `offset`; the client copies to `cpu+0x28+x` (`+0x1c`); the GPU path always passes `&box` (not `None`) and syncs with a null context when whole | `0x14266c956..963`, `0x14266ca36..ca52` | use `x` for the CPU index; match the null/box policy |
| `replay` + `d3d11_sink` | Opcode `0x20` ignores the offset at record `+0x18`; the client passes `P+0x18` as offset and `P+0x1c` (rounded to 16) as size | `0x14266f5a6..f60a` | parse/pass `offset` |
| `replay` + `d3d11_sink` | Opcode `0x23` aborts on a null vertex-buffer slot; the client keeps native 0 and continues, still calling `IASetVertexBuffers` over the full count | `0x14266f85a..8d1` | push `None` and continue |
| `replay` + `d3d11_sink` | Opcodes `0x30`/`0x31` omit the per-dispatch `FUN_142674580` flush (CS masks from `sc+0xf280/+0xf288/+0xf290/+0xf2f0` and graphics SRV/UAV flushes) | `0x14267073a..74a`, `0x1426707c3..d4`, `0x143497b78+0x10` | model/call the flush before Dispatch and DispatchIndirect |
| `replay` + `d3d11_sink` | Opcode `0x38` drops the query prepend (client copies `count` qwords from `*(Q+0x40)+first_sub*8`); opcode `0x39` calls an extra `End` (only `0x3a` ends the second query); `0x0d` with no pending target errors instead of the unconditional `OMSetRenderTargets(0,NULL,NULL)` | `0x142670bc5..c1b`, `0x142670c3a..cf1`, `0x14266e6ab..6ba` | copy/store the query list; remove the extra `End`; always unbind |
| `replay` + `d3d11_sink` | Sink `sync()` turns the client's null result into a fatal error and always passes `Some(ctx)`; the client handlers test zero and skip (and pass NULL in some paths) | `0x14266f73f..745`, `0x14266f8bf..8c2` | return 0 and let handlers apply their own null policy |
| `replay` + `d3d11_sink` | `0x22`/`0x23` "dirty-cache note" is real `OMSetRenderTargetsAndUnorderedAccessViews` (`FUN_1426608a0`, vtable `+0x110`) and is skipped; `0x04` `FUN_142669b10` staging create exists in the image/body and the whole readback is a no-op; `0x02` is mislabelled as staging create | `0x1426608a0`, `0x142669b10`, `0x14266cbf5` | implement the unbind/readback or report them as explicit missing context calls |
| `state` + `pm` | `REQUEUE_MASK_INDEX` / `REQUEUE_STAGE_INDEX` are `[0,2,4,5,6]`; the client loads HS/DS/GS masks at `0x50/0x60/0x70` = indices `5/7/9` | `0x14266d7c0..dd17`, `FUN_142662aa0` | use `[0,2,5,7,9]`; fix pinned test |
| `state` | The `0x2f`/`0x2e` compute blocks are treated as never read; `FUN_142674580` reads them from `sc+0xf280..f2f0` | as row above | consume them in the dispatch pre-flush |
| `state` | `RenderTargetEntry::from_row` / `DepthStencilEntry::from_block` decode the alias descriptor from row/block `+0/+8/+0c`; the client copies it from the pm view record (`[row]+0x10`, `[block]+0x20`); row/block `+8/+0c` are never read | `0x14266d3c0..3e0`, `0x14266d443..47a` | decode from the view-record table or mark that table as an open side dependency |
| `state` | `row_resolve` maps action 0 (release-only) to `None`, so release-only RTV/DSV entries are never released; the client releases action 0/2 | `0x14266e5d5..5f5`, `0x14266e67d..6a5` | keep an entry for action 0 and release it |
| `pm` | `QuerySet` treats `+0x40` as inline `last_begun`; the client loads `+0x40` as a base pointer and writes `[ptr+sub*8]`; third `Vec` at `0x10+2*0x18` overlaps it | `0x142670ade..aee`, `0x142670bc5` | use a pointer or only two slots |
| `pm` | `BindDescriptor` prose describes one field layout; CB bind syncs `*P` with usage 4 and ignores `+0x10/+0x18`, while SRV/UAV syncs `+0x10` with usage `+0x18`; `table_index` is a pointer not a byte; `compute_masks` are produced non-zero by `FUN_142668d40`; trace flags are indices `0,2,5,7,9` not odd rows | `0x142676130`, `0x14266eb30`, `0x1426600c0`, `0x142668d40`, `0x14267549a` | correct the comments/models |
| `record` | Opcodes `0x38`/`0x3b` payload is wrong: client writes `q +0x10`, `d +0x18`, `d +0x1c`, `d +0x20`; crate writes `w0 +0x10, w1 +0x14, q +0x18`; test pins wrong bytes | `0x1426760da..f4` | fix writer + test |
| `record` | `0x20`/`0x21` "no producer" is false: `FUN_142668d40` builds `0x20|((device[0x390]>>29)&1)` and `FUN_142677570/600` emit them | `0x142668f1d..f32`, `0x1426775b7..5c3`, `0x14267763f..64b` | add writers or record the real exclusion |
| `record` | Six per-type bind emitters (`FUN_1426600c0/1a0/290/370/450/530`) have different S2 element layouts; only the `0c0` layout is modelled and `bind_table` wording is wrong | range `0x142648010-0x14266c690.md:390`, each emitter | model per bind family/label the unmodelled layouts |
| `record` | `0x01`/`0x05` table labels swap src/dst; `0x05` reads class from destination `+0x1c` and size from source `+0x20`; `0x33`/`0x35` name formatter truncates to `0x3ff` while the crate refuses `NameTooLong` | `0x1426654c0`, `0x1426656c0`, `0x142693640`/`0x1426a09c0` | fix labels/params and truncation policy |
| `frame` | `Step::ScenePrepare` cites `FUN_141ef8140`, which is `teVidDevice_Prism::DestroyWindow`/teardown (only caller failure branch of `InitializeWindow`), not per-frame prep | `FUN_141efd5d0` failure branch `0x141efef24` calls it, range `0x141eec400-0x141f1ae80.md:342` | remove/replace the step |
| `frame` | `Step::UploadFlush` cites `FUN_142650340 -> FUN_142650430`, whose literal is `pm_dx12::CmdQueueImpl<pm_dx12::CmdQueueTraits>::FinishInternal` and whose only caller is the teardown function | `0x142650430`, `0x143493CD0`, crossref `FUN_142650340` | remove or re-cite the real per-frame flush |
| `frame` | The flat order `FenceWait -> PerViewSubmit -> FrameEnd -> Present` is not the client nesting: `FUN_14265adf0` is called inside `FUN_141f0caa0`/`FUN_141ef0800`/`FUN_141efa380`; `FUN_141f0caa0` is called from `FUN_141ef0600`; `FUN_14265e8f0` from `FUN_141ef0800` | `0x141f0cc1d`, `0x141ef0e55`, `0x141ef0fac`, `0x141ef0687` | describe nesting or mark model-only |
| `batch` | `upload_a` copies item -> slot; the client copies mapped GPU slot -> item (`mov r8,[r11+r9*8]; mov [r10],r8; ... state=-3`) | `0x141f0ee56..ee69` | reverse the copy and test |
| `batch` | `0x352` leaf entry is `FUN_141f99db0`, not the interior `0x141f99dd0`; `0x387`/`0x352` consumer is read in `FUN_141fa8250` (not open); `0x60` has 56 callers, tag `+0x10`/kind `+0x11` swapped in prose, 2-byte padding at `+0x12` | `0x141f99db0`, `0x141fa8250`, `0x141f03a80`, `0x141ef0800` | correct docs/citations |
| `passes` | `FAMILY_SLOT_APPENDS` family `0x11` has `WaterDecal` and omits `AfterDofTranslucency`/wrong order; client appends `AfterDofUnsortedTranslucency, AfterDofTransparentDecals, AfterDofTranslucency, LensFlares`; the unit test pins the wrong list | `0x141e6ba70` tail `0x141e6d66d..6be` | fix table + test |
| `passes` | `+0x9fc` base model is wrong: `FUN_141f529b0` zeroes `+0x9f8..0xa0f` and always returns 1 (a base initializer, not an open gate), so the base is always 0 | `0x141f529b0` (`0x141f529d1`, `0x141f529f9`) | drop `base`/open gate items, fix test |
| `passes` | Variant `== 2` doc says neither Opaque Forward pass is created; only `== 1` skips them; dispatch doc cites wrong addresses; `MasterGuard::Ok` range wrong; `0x141e60856` guard inverted; HDR tmp offsets off by `0x30`; ctor/vtable doc wrong for OutlineHQ/ScreenParticles; 7 guarded family appends not 3; `target_bind` copy/order-10 call omitted; begin args are f32 not u32; grid A consumer is `FUN_141e66ae0` | see ledger `passes` mismatch rows | fix claims |
| `drawlist` | Light quick phase uses the qsort NaN-true comparator for median/right scan; client uses ordered `jbe/ja` at `0x141e642a4/b0` and `0x141e64b4a/51/72` (NaN skipped/entered differently) | as cited | use ordered predicates for the light sort; add NaN test `n > 30` |
| `drawlist` | `0x141e56934` is mid-instruction (use `0x141e5692f`); module says `+0xc4..+0xcf` never written but the box-light path writes `+0xcc`; stale `work/specs/...` path | `0x141e5692f`, `0x141e5694b` | fix citation/claim |

### Claim / stale-open / citation mismatches (no or minimal behaviour change)

| module | wrong claim | client truth |
|---|---|---|
| `device` | `OpenStreamOutput` "entries are 16 B / offsets unread"; `OpenDirectMap` producers unread; `ViewRecord` field offsets; `FORMAT_TABLE_LEN` arithmetic; blend target stride/range; `buffer_desc` stride doc; `view_resource_hash!` order; `create_buffer` failure range, `CreateInputLayout` call address | stream-output entry is 0x18 B `D3D11_SO_DECLARATION_ENTRY` (`0x142667f50..f94`, call `0x142667feb`); `FUN_142673810` sets `+0x3ec/+0x3ed/+0x3a0`; view records differ per kind; table is 0x8a dwords with 8-byte pad; blend target stride 8, read through `+0x49`; buffer stride is full `+0x10` on CreateBuffer; hash after release; release loop `0x142665c5a..cc9`; call `0x142667dbf` |
| `state` | `CbDesc` comparison address `0x1426761a6`; spare scanned last-to-first; `ResolveSubresource` arg named `format`; `0x2c` factor `P+0x10`; `0x2d` store `0x14267065a`; `0x16..0x1b` "byte-identical"; caller attributions; stale-open `ViewDesc.key` and `UploadConstants` body | compare at `0x1426761ec/1f5/1fe`; spare scans forward (`0x142674d70`); third arg is source subresource; factor at `P+0x18..0x28`; stores `0x142670654/65c`; blocks differ by cache offsets; `FUN_142673600` writes the descriptor; `FUN_1426798c0` in corpus |
| `pm` | `TextureWord` citation `0x14266d326`; `table_index` is a byte; masks inferred; `RenderState` "odd rows" | word read at `0x14266ca87/ce18/6708a5`; `X+0x10` is a pointer; masks written non-zero by `FUN_142668d40`; trace flags `0,2,5,7,9` |
| `record` / `stream` | `0x39`/`0x3a` descriptions; host vtable receiver/args; `End` output zeroing; `0x10..0x15` docs offsets; `bind_table` wording | `0x39` begins occlusion / ends index×2; `0x3a` ends index×2+1 and occlusion; receiver is `*(host)`; `End` clears word@0/dword@4; bind offsets `+8/+0xc/+0x10/+0x18` |
| `replay` | `0x21` description; `0x24` length `0x2b0`; `0x2d`/`0x3c..0x3f` receiver `[device+0xa0]`; `0x04` body not read; docs rows `0x10..0x1f` offsets, `0x20` size, `0x01` GPU call, `0x02` block path, `0x0d` signature | `0x21` = ranged CB `SetConstantBuffers1` table `0x143496c30`; `0x24` = `0x8b0` bytes; receiver `[this+0x38]`; `FUN_142669b10` exists; stage `+8`, start `+0xc`, count `+0x10`, array `+0x18`; `0x20` size `+0x1c`; `0x01` uses `CopySubresourceRegion`; `0x02` block helpers `0x14265b2c0`/`0x141f122f0`; resolve sets 5 args |
| `frame` | `GpuWait` open reason says pm fence | body is CAS spin on `+0x486d8` plus pacing ring; pm fence is `FUN_14265adf0` |
| `passes` | doc addresses/as described above | see ledger |
| `docs-renderer` | `renderer.md` drift: `InitGpus` entry, AMD vtable/`0x14267d450`, `ags` entry `0x142c0a000`, `FUN_141ef6960` entry, D2 failure strings (`GetBuffer Failed` `0x143494248`, SRV `0x143497cf0`, UAV `0x143497f88`), `Device::Init` "debug name" (actually a `QueryInterface` for `IID_ID3DUserDefinedAnnotation` at `0x143497c48`), draw-list builder `FUN_141e60a00` (real `FUN_141f5ea30`), and repeated replay table offsets | cf. `../dev/data/render_units.csv` `docs-renderer` rows |

`unread` rows in the ledger are runtime-only objects or gap leaves with no
corpus body (host vtable/fresh-segment zero-init, outer frame-slot caller,
etc.); they are not claimed as matches.

## Regular expressions (PCRE): identified, not ported

Middleware the client statically links (**PCRE 1**, the 8-bit non-JIT 8.3x/8.4x
line), behind a ~2.2 KB game-side binding — same rule as Wwise in
[`formats/sound.md`](formats/sound.md). No gameplay system owns a pattern; the
binding is used from input, the camera, the mover and Statescript as a general
string predicate. This is recorded here because the image's largest function is
part of it:

| area | client addresses | state | next |
|---|---|---|---|
| the PCRE core (`PcreExec`, `PcreMatch`, `PcreCompile2`, `PcreFullinfo`, `PcreValidUtf8`) | `0x1423bc3c0`, `0x1423add80` (58,068 B, the image's largest function), `0x1423aca10`, `0x1423bd1c0`, `0x1423bf290` | identified by five independent reads (magic checks, `PCRE_INFO_*` switch, the compile-error text table at `0x14344c3c0`); the exact release is not pinned (no version string in the image) and the JIT question is open | nothing to port: a Rust crate reproduces only the *binding's* contract |
| the game-side binding (11 functions) | `RegexCompile` `0x141b39f70` (caseless+UTF-8+UCP by default, no auto capture unless the caller asks), `RegexCaptureSpans` `0x141b39d10`, `RegexTest` `0x141b3a000`, `RegexScanCaptures` `0x141b3a040`, `RegexScanAll` `0x141b3a120`, `RegexTestCaptures` `0x141b3a240` (30-int ovector), `RegexTestCapturesNamed` `0x141b3a2e0`, `RegexAnyTest`/`AnyScanCaptures`/`AnyScanAll`/`AnyCapturesNamed` `0x141b428c0`..`0x141b42a90` | read: the holder layout (pattern `+0x00`, code `+0x20`, study `+0x28`, always null), the caller flag bits → option word, the capture-record shape, the name-table path | the ~14 call sites' patterns are built at runtime; nothing in the install says what they encode |
| latent overrun | `RegexTestCapturesNamed` `0x141b3a2e0` | loops over `PCRE_INFO_CAPTURECOUNT` groups but reads pairs from a 30-int ovector: >15 groups reads past the buffer | a port must clamp; a 1:1 copy would copy the overrun |
| unread neighbours | `0x1423bc060` (858 B) and `0x1423bd1c0..0x1423c0000` | presumably `pcre_get_substring`/`pcre_config` | read on demand |

The binding is a **call, not a reimplementation**: the Rust side takes a crate
and reproduces the binding's contract — the option word, the `{offset, length}`
capture records, the named-group resolution, and "match any holder in this
array". The original long-form page is in git history
(`git log -p -- docs/formats/regex.md`).
