# What is not 1 to 1

Every `ow-casc`, `ow-tank` and texture area that is **not** proven identical to
the client, and what would close it. [`deviations.md`](deviations.md) is the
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
| Animation-to-skin join | `FIT-ANI-07` drops ids not on the skin | legacy deviation, still in `src/clip.rs` | `deviations.md` |
| STU class/field layouts | typed readers work against an OWLib/TankLib checkout | layouts come from a reference library at runtime, not from the client | `src/classreg.rs` |
| Hero health pools | read from the install, compared to a published source | no client read; no test pins the values | `src/entity.rs` |
| Weapon/graph/volley semantics | records, slots, graph links parse | no address for slot behaviour, per-node dispatch, fire loop or damage | `src/weapons.rs`, `src/graph.rs` |
| Shader instance `0x086` | reference-derived 108-byte header | this build registers **no loader** for the type (`0x143a7c3a0` maps `0x086` to 0); no type-`0x086` asset exists | `formats/shaders.md` |
| LOD selection | `finest_level` takes the union of submesh LOD bytes | the client picks per instance from distance and quality (`0x141b3ce00`); the consumer of the draw record's LOD byte (`+0x134`) is unread | `src/model.rs` |
| Vertex-element decode | `MRNM` element array to positions/UVs/colours/joints | the element record is read (`{semantic, index, format, stream}`, packed `stride << 22 \| offset << 12`); the format-byte → engine-enum join (`0x1434965d0`) is open | `src/model.rs` |

### Read and implemented, not fully proven

| area | client addresses | proven | missing |
|---|---|---|---|
| Map resolver | `0x14143b5c0`, `0x141ff5c80` | 34/34 chunks, 1,358 placeables, 229 models; bit-exact bounds; 63-variation pairing | counts are regression pins, not a client trace; the level-load GUID producer is unread |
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
