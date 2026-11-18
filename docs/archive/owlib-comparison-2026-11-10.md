# OWLib comparison (archived 2026-11-12)

A one-time side-by-side of `overwatch-client-rs` and the OWLib tree, written
against commit `ce9dacd` and never linked from the docs index. Kept as the record of
that comparison; the live state is `docs/systems-coverage.md` and the open items are
`docs/open-questions.md`.

Companion to `docs/systems-coverage.md`, `docs/deviations.md` and
`docs/open-questions.md`. Written from a read of both trees (file lists,
source, tests). Scope of comparison: **data and content layer only** — OWLib is
a data-extraction library and has no gameplay, so mover/camera/weapons are out
of scope here and are tracked separately in `systems-coverage.md`.

Evidence basis:
- Rust: `E:\overwatch-client-rs` (`crates/`, `docs/`, `tests/`), commit `ce9dacd`.
- OWLib: `E:\OWLib` (`TACTLib`, `TankLib`, `DataTool`, `owm-formats`).

**Thinned on doc passes 2-3 (no new claim).** The per-system prose walkthroughs are
gone; each system's verdict is one row below, and §12's gap tables and §13's
recommendation are kept whole, because they are the part a later session acts on.

## 0. Identity and scope

| | overwatch-client-rs | OWLib |
|---|---|---|
| Language | Rust (2024), Bevy + wgpu | C# (.NET 9) |
| Purpose | Clean-room **gameplay** client (movement, combat, view model, camera) with a viewer | Data-extraction **toolchain** (DataTool, TankView, TankTonka) + libraries |
| Behaviour source | `Overwatch.exe` Ghidra image, operation-for-operation | Reverse-engineered formats, published reconstruction |
| Data source | operator's install, read in place | operator's install |
| Hard rule | "1 to 1 or not at all"; `FIT-*` markers forbidden new | none stated; pragmatic extraction |
| Rendered output | wgpu viewer (practice range) | Blender addon (`io_scene_owm`), export formats |
| Audio decode | none (explicit handoff to external tool) | yes (Wwise BNK/WEM → RIFF via ZstdNet + codebooks) |
| Network/UI | out of scope | out of scope (tooling) |

**Honest framing.** OWLib is a broader, older, more complete *content* toolchain.
Rust is a narrower but stricter *behaviour* project: every read path is anchored
to a Ghidra address and has a differential test. Comparing them is comparing a
measurement instrument to a workshop — different jobs, overlapping data layer.

## 1-10. Per-system verdicts

| system | verdict | gaps in Rust | gaps in OWLib |
|---|---|---|---|
| CASC / TACT (§1) | same ground covered: install discovery, build/cdn config, keyring (both spellings), dynamic 16-bucket index, BLTE N/Z/E, Salsa20, encoding pages, CDN footer/pages, HTTP fetch, page cache. Rust adds LZ4 `4` blocks (synthetic only), the key-state interval machinery, sink kinds 1-7, the page-index miss rule, `SectionLayout` wrapping arithmetic and CDN `fetch_index_page`/`fetch_index_tail` | VFS manifest, static/Steam container, client patch manifest, page-table writer (documented, no read-path caller) | no client-byte anchoring: constants and edges (corrupt headers, page-count gate, key-state normalize) found empirically |
| Tank format and chunks (§2) | near-parity on the container (`0xF123456F`, same sentinel and nested-children rule); Rust's descriptor layer is the one with differential proof (`fn/MrnmFixup`, `fn/MrnmRuntimeSize`, `fn/MrnmHandler`) | LOD selection rule (bit-mask vs equality, neither read), cloth driver solving (data parsed, physics not run), no Blender export | no differential verification, no gameplay use, narrower element-format table (its table lacks the client's `0x13` and cannot prove value conversion) |
| STU (§3) | format parity: V1 and V2 with the same header, bags, dynamic block, asset-ref deobfuscation (field hash doubled, XOR header checksum, byte swaps), CRC64, inline arrays | no per-type named field structs for the ~thousands of types (registry-driven by design) | 467 generated classes are a *published reconstruction*, sometimes wrong (OWLib itself notes "please tell zingy" on variant bitmasks) |
| Maps (§4) | high parity on parsing; Rust ported the placeable structs field for field with one measured correction on the model placeable offset (resolves assets on 16,357 placeables), and adds the map-to-chunk link (`mapguid`), the header variation logic (`mapresolve`) and the bundle path | the level-load message producer, bundle directory producer, streaming policy | no behaviour claim, no differential verification; its variant bitmask path throws instead of handling |
| Textures (§5) | deep parity on the 32-byte header, 16-byte payload header, the OW2 format adjustment and payload-GUID derivation (`0x4D`); Rust verified the format-family/bpp switch, descriptor builder and size walk against client bytes and keeps exact 16-bit/HDR values | client material application, 1D/cube SRV views, sampler, volume depth, live R16 upload proof, UINT/BGRA decode, 55 placeholder draws | colour parsing is dead code (commented out); DDS export passes the DXGI index through unchanged |
| Materials (§6) | full parity on layout: four-GUID header, 64-byte data header, 16-byte texture record (GUID + CRC32 name hash + flags); texture offset `+0x10`, count `+0x3C`; Rust adds the model → look → material → data → texture join and verified CRC32 vectors | client material application (which input is albedo by name hash), 55 placeholder draws | no client-byte verification; extraction-only |
| Animation (§7) | different decomposition: OWLib is one file (`teAnimation.cs`), Rust splits `clip.rs` (31 kind cases), `skeleton.rs` and `blendtree.rs`; Rust is far deeper on the sampler (kind dispatch, section table, reciprocals) | Pose2d VM, reference-skeleton retarget, per-frame look consumer | `AnimFlags` empty, `NewScaleCompression` todo, `SomeTableOffset` not read, no interpolation, no retarget |
| Replay (§8) | near-parity on container layout (magic, fields, hero roster, highlight info); Rust adds bounds checking, named errors and a length-prefix check (`find_replay`) | no SHA-2/HMAC (checksum bytes exposed only), tail from `+0x18` unverified — `params_block_length` reads zero in every file measured, so `Replay::parse` usually fails honestly rather than returning a plausible roster; Zstd payload undecoded | parses the same bytes and would return a roster without flagging the mismatch; decompression commented out |
| Sound (§9) | Rust is metadata-only by design (WEM headers, manifests; audio decode handed to an external tool, per the 1:1 rule); OWLib has a complete Wwise bank/WEM → RIFF pipeline | audio decode (by design) | no client-byte verification of sound STU layouts |
| Math, helpers, export (§10) | OWLib is far ahead on tooling (Blender, SMD, SEAnim, owanimclip, owmdl with full vertex data); Rust has no export formats — it is a runtime, not an extractor, and is ahead only on verified hash constants | export formats, Blender integration | - |

### Testing and verification culture (§11)

| | Rust | OWLib |
|---|---|---|
| Unit tests | ow-casc 132, ow-tank 254, ow-stu 7 (+ integration 87 in ow-tank, 11 in ow-casc) | `TACTLibTest/Program.cs` (manual harness), `TankLib.Test` (separate project, not counted here) |
| Differential vs client | `dev/verify_harness/` units (fn-*.json) with first-divergence | none |
| Gate | `cargo xtask verify` (fmt, clippy -D warnings, tests, tool index, deviation check) | dotnet build/test |
| Provenance | `docs/provenance.md` evidence classes; addresses in `function-names.csv` | none documented |
| Honesty markers | `FIT-*` (legacy, forbidden new), open questions queue | TODO comments |

Rust has a *gate* that fails on unverified `FIT-*` markers and on clippy warnings;
OWLib has no equivalent. Rust's tests are synthetic + real-install integration;
OWLib's are lighter. **Caveat.** OWLib is far more broadly exercised by real users
(DataTool extraction of whole installs), so its bugs are found in practice even
without a formal gate. Rust's strictness is a different kind of quality.

---

## 12. Summary table of gaps

### Rust gaps vs OWLib (content/tooling breadth)
- No VFS manifest reader, no static/Steam container, no client patch manifest.
- No render-mesh vertex/submesh/LOD aggregation (viewer-only).
- No cloth driver solving (data parsed only).
- No audio decode (by design).
- No export formats / Blender integration.
- No per-type named STU classes for all ~thousands of types (registry-driven
  by design).
- CDN page *selection* (last-key search) open.
- TLS not supported (http only).

### OWLib gaps vs Rust (verification/behaviour discipline)
- No differential verification against client bytes.
- No 1:1 operation-for-operation claim; layouts are reconstructed.
- Map variant bitmask path throws instead of handling.
- Texture color parsing dead code; invalid-size workaround.
- Animation `AnimFlags` empty, `NewScaleCompression` todo, `SomeTableOffset`
  not read, no interpolation.
- Replay layout not verified against real files; filler over-read noted.
- No key-state interval normalize, no page-table writer doc.
- Effect component structs are pre-2.x and short on every tag (see the table in
  §2); its `ECMP`/`ECSS`/`ECAT`/`ESHT` readers describe tags the client has no
  code for.
- No gameplay at all (out of scope for OWLib).

### Shared open edges
- Neither decodes BLTE `F` blocks meaningfully (OWLib: not implemented;
  Rust: no outer `4` observed).
- Neither decodes replay Zstd payload.
- Neither has a verified "which texture input is albedo" rule (Rust marks open;
  OWLib leaves it to the user).

---

## 13. Recommendation

The two projects are **complementary, not competitors.** OWLib is the right
reference for *breadth* (which types exist, which chunks exist, how to export).
Rust is the right reference for *depth* (exact bytes, verified offsets, honest
open markers). The Rust project already cites OWLib's generated STU classes as
a published reconstruction and warns against treating them as measurements —
that posture should be preserved. Where Rust's open questions need a layout
hint (e.g. map placeable kinds, sound types), OWLib's structs are a good
starting point, but every adoption must be re-verified against the install and
recorded with an address before it lands.

**Do not** import OWLib code into Rust (different language, different license
posture, and it would violate the 1:1 rule's "read the client's own code"
requirement). Use OWLib as a *pointer*, then measure.
