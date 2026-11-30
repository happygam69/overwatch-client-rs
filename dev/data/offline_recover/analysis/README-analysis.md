# Analysis of `module_offline.bin` — index and headline findings

Artifact: `E:\overwatch-client-rs\dev\data\offline_recover\module_offline.bin`,
75,726,848 bytes (`0x4838000`), PE32+ x86-64, image base `0x140000000`,
**RVA-flat** (file offset == RVA), sha256 `12acfd1126c2fe2464f5e29892523bd2
58412fac8b11449dc9bb3fed22eb6300`.

Everything below was measured from these bytes (plus the sibling
`Overwatch_clean.exe` only where a comparison is named). Nothing is quoted from
disassembly. Every document says which parts are observed and which are
inferred; delegate reports are marked A–E, lead-agent syntheses F/S, REA results
S5.

## Documents

| file | what it holds |
|---|---|
| `00-artifact-facts.md` | the recovery pass's own notes: file layout, the RVA-flat rule, what was measured during decryption (`../REPORT.md` is the authoritative record of the decryption itself) |
| `F0-artifact-forensics.md` | structure brought together: section map, `.pdata` census, the unwind-less-gap census, pointer coherence, export/import/entry-point shape |
| `F1-what-it-is.md` | identity and startup: signed 2.25.0 Blizzard build, the two-stage loader, why the export table is a vendor-SDK surface, which middleware is linked in |
| `A-pe-metadata.md` | PE metadata in full: headers, Rich, exports, imports (1), delay imports (2), residual IAT (681 slots, 624 names wiped), TLS, 3 debug entries incl. PDB path, load config, 348,314 relocations, `.pdata` |
| `B-resources-signature.md` | `.rsrc` tree (9 icons, 1 VERSIONINFO, 1 manifest), version info, Authenticode/X.509 chain |
| `C-rtti-vtables.md` | RTTI: 79 TypeDescriptors, 67 COLs, 67 vtables, 774 slots, all third-party; `/GR-` proof for game code; 2,551 pointer runs |
| `D-code-census.md` | 12,989,761 instructions, mnemonics, function sizes, call graph (648,470 sites), in/out-degree, thunks, gap classification |
| `E-strings.md` | string corpus: 13,340 NUL-terminated ASCII literals, 93,836 raw runs, the `.text`-ASCII trap, 136 fingerprints, UTF-16 corpus |
| `S1-project-crosscheck.md` | `docs/function-names.csv` (555 rows) against this file: 473 real starts, 78 gap leaves, 4 continuation starts that need re-anchoring |
| `S2-loading-the-artifact.md` | how to get this file into Ghidra/REA at all (the RVA-flat header trap), and what a disassembler adds |
| `S3-code.md` | the code census in one place, the 114,977 gap regions are code (228 k call sites prove it), string→function attribution per subsystem, build paths |
| `S4-tables.md` | the IAT (≈6,000 call references), the 39,016-entry redirect table (33 references), 2,012 `.rdata` vtable runs (1,813 referenced) |
| `S5-rea-ghidra.md` | the Ghidra 12.1.4 / REA session: **138,124 procedures** and 14,064 strings created from the artifact, plus per-function dossiers (see the file for what completed and what did not) |
| `X-hits.tsv`, `X-family-census.txt`, `X-vtable-refs.tsv` | raw outputs of the new scans (string refs, family census, vtable refs) |
| **`graph/`** | **the relationship map**: `architecture.html` (interactive), `architecture-heatmap.png`, `architecture-backbone.png`, GraphML/DOT exports and the scripts' JSON; see `graph/README.md` |
| `scripts/`, `tools/` | every script used, so each number can be re-derived |

## Headline findings

1. **It is the shipped client, and it is one module.** The image it was rebuilt
   from is an Authenticode EV-signed Blizzard Entertainment build with a 2026
   DigiCert timestamp, version `2.25.0.23432`, `VS_FF_PRERELEASE`, PDB
   `D:\Madness\production\Worker\2_25_0_1\_Bin\Overwatch.pdb`. Two caveats that
   matter: the certificate blob is **not** in the flat artifact (it sits past
   `SizeOfImage` in the sibling `Overwatch_clean.exe`), and its embedded image
   digest matches neither file — the bytes were modified after signing, which is
   what the decryption pass did (`B-resources-signature.md` §4).
   The engine directory is `Tank` (visible in the one Tank source path that
   survived into code, `Tank\Render\Enlighten\teEnlightenSystem.cpp`).
2. **The PE is a loader shell.** Exactly one static import —
   `Overwatch_loader.dll` ordinal 1 — with one call site: the entry point
   (`0x140540fd0`) reads a `.data` slot (`0x143b79570`) that is **zero in the
   file** and tail-calls whatever installed there. The original 658-entry import
   table survives as a residual IAT with **624 name RVAs permanently blanked**,
   and the API surface the code calls is that table: ≈6,000 instruction
   references. The 94 exports are the NGX/DLSS/AGS/XeSS/Wwise SDK surface, not
   a game API.
3. **The recovered `.text` is intact code, not an approximation.** The sweep is
   SSE-width codegen — 1.18 M `xmm`, 23,863 `ymm`, **zero `zmm`** — which matters
   for any reconstruction. 99.962 % of
   the 49.46 MB decodes cleanly as 12,989,761 instructions; prologues are
   textbook MSVC; 5,499 exception handlers all land on `.pdata` starts; the call
   graph is coherent (648,470 direct calls, 71,987 distinct callees); zero
   `syscall`, 84 AVX-512 instructions. A stock Ghidra 12.1.4 analysis of the
   same bytes independently creates **138,124 procedures** (119,802 table
   functions + 18,322 it found in the unwind-less gaps on its own). What remains
   is 18,663 undecodable bytes (0.038 %) in 2,520 small clusters, 2,138 of them
   in the gaps.
4. **The exception directory describes 119,802 functions, not 201,246.** 81,444
   of the records are `UNW_FLAG_CHAININFO` continuations (chains up to 45 hops).
   A further **72,789 functions live in the unwind-less holes** and are provably
   code: 35.2 % of all direct call sites (228,355) target an address with no
   `.pdata` record. Any tool that treats the 201,246 records as 201,246
   functions — or the 4.89 MB of holes as data — is wrong about this image.
5. **RTTI covers 3.7 % of the polymorphic surface.** 67 COLs / 774 slots, all
   third-party (Enlighten 48 classes, Geo 10, Wwise 5, `std` 4). The game is
   `/GR-`. The whole RTTI database is **one 5,884-byte allocation** (305
   structures) sitting right after the TLS directory, and 774/774 slots are code.
   Two evidence traps worth knowing: the four `std::` exception vtables are
   **byte-identical** (do not read them as layout evidence), and
   `IUpdateManagerWorker` is 51 slots with 50 `_purecall` — the shape of a pure
   interface, not of a class. The real game-side class structure is visible as
   **2,012 `.rdata` vtable runs, 1,813 of them installed by named constructors** —
   the class↔constructor edge is recoverable from data without RTTI.
6. **Nothing in the code is protected.** No anti-cheat, no VM, no obfuscation,
   no `syscall`, and **zero** occurrences of `IsDebuggerPresent`,
   `NtQueryInformationProcess`, `CreateToolhelp32Snapshot`, `VirtualProtect`,
   `EtwEventWrite` or `SetUnhandledExceptionFilter` anywhere in `.rdata`. The
   three TLS callbacks all point at a bare `ret 0` (`0x53A420`), and that same
   address is `__guard_check_icall_fptr` — even CFG's per-call check is inert
   (`GuardFlags = 0x100`, CF table null, `GUARD_CF` clear). The protection is
   entirely the loader's encryption of `.text` on disk, which the recovery
   project already undid. The remaining 0.038 % of undecodable bytes is
   ordinary data-in-code decay, not encryption.
7. **Content is hash-addressed, not name-addressed — but the archive mount point is named.**
   **Zero** occurrences of `.dds`, `.png`, `.mesh`, `.model`, `.blk`, `.asset`,
   `.wem`, `.bnk`, `.bik`, `.mp4`, `.lua`, `.xml`, `.casc`, `BLTE`, any CDN URL or
   any locale code exist in the string corpus, so no asset is ever named by path
   or extension. What *is* identified: the archive file-name builder
   `%s/data.%03d` → `0x14050c8b0` and `0x14050c8f0` (exactly two functions), plus
   the FNV-1a 32-bit basis `0x811C9DC5` at `0x2F7D228` — 32-bit hashed names are
   the identity currency. `.build.info` (`0x3471600`) and `CASCRepair.mrk`
   (`0x3472d00`) exist as literals but have no `.text` reference. Start a content
   port from the two `data.%03d` consumers, not from string search.
   Everything else in the engine *is* string-anchored: Wwise 253 functions,
   Enlighten 184, Oodle 132, protobuf 477, Battle.net 398, D3D 142, SQLite 109,
   Domino 65, NGX/DLSS 28, Steam 11.
8. **The engine's own vocabulary is in the strings, and it is worth mining.**
   `Domino` physics is named field by field at `0x35EC2D8…0x35ECEB8` (≈130:
   `dmBody`, `m_gravity`, `linearVelocity`, `invMass`, `characterMover`, `dmSweep`,
   `dmFixture`, `categoryBits/includeMask/groupIndex`, `dmDynamicTree`, …); the
   renderer is `pm_dx12::Device::CreateRootSignature` (`0x3493198`); the entity
   layer is `teVec3`/`teMtx43A` (4×3!)/`teQuat`/`teUUID`/`teEntityID`
   (`0x33A2928…`); the replication layer is `NetworkEventSystem_C::` /
   `ClientLobbyMessageSystem_C::` (`0x2F87…`); the script VM is `Statescript`.
   Codenames: **Tank** (engine), **Prometheus** (asset root), **Madness** (build
   farm), **Domino** (physics), **Statescript** (VM), **Jam** (message bus),
   **BNL** (browser shell), `pm_dx*` (renderer). Camera state has **no field
   names at all** (no `pitch`/`yaw`/`fov`), and weapon/ability keyword hits are
   all false positives — those systems are code-only (`E-strings.md`).
9. **The artifact is code-equivalent to the project's own image.** Ghidra was
   pointed at this file with no knowledge of the project's notes, and decompiled
   `0x142697ac0` — `SegmentAabbTransform` — into exactly the function the project
   documents: same arguments, same centre/half-extent split, same `|M|`-scaled
   extent, same two-corner write, same return (`S5` §4.1). Every address in
   `docs/function-names.csv` can therefore be read from this file.
10. **`.data` holds no constructed objects.** The initialised `.data` has zero
   pointers to a vtable, COL or TypeDescriptor, and the 10.03 MB BSS tail is
   all zero. Every global object is built at startup by a registrar; the file
   can only show the writer, never the object.


## Visualisation

`graph/architecture.html` is self-contained (open with a double-click, no server,
no internet). Three views: **force** (who calls whom; slider cuts weak edges),
**address map** (slices on a circle in RVA order with chords) and **subsystems**.
Hover gives RVA span, function count, call counts and the top functions; click
isolates a neighbourhood.

| static view | what it shows |
|---|---|
| `graph/architecture-heatmap.png` | the adjacency matrix in address order — diagonal blocks are self-contained subsystems, the two bright crosses are the hub slices |
| `graph/architecture-backbone.png` | 56 busiest slices, edges ≥ 120 calls: subsystem islands hanging off a dense engine core |

Three measured facts the map makes visible:

* **The image is laid out subsystem by subsystem** (linker object order): Wwise
  `0x27C0000–0x2AC0000`, SQLite `0x24C0000–0x2640000`, Oodle `0x2700000`,
  ImGui `0x1C80000`, Statescript `0x1680000`, protobuf `0x2400000`/`0x2C40000`,
  Battle.net `0x1BC0000`/`0x2280000`/`0x2E80000`, D3D `0x1E00000`/`0x2640000`.
  An address therefore identifies the subsystem.
* **17.5 % of direct calls stay inside the caller's own 768 KiB slice** (random
  calling would give 1.6 %), and self-containment is very uneven: **Oodle 64 %,
  Wwise 61 %, SQLite 42 %** versus **engine 10 %**. Audio, compression and the
  SQL store are libraries with thin host interfaces.
* **Six slices carry most of the traffic**: `0x2640000` (`pm_dx12` device layer +
  CRT guard helpers, 86,410 calls), `0x21C0000` (shader/pipeline, 42,208),
  `0x1B00000` (allocator, 30,007), `0x0540000` (client layer starts here right
  after the entry point: `ClntLive`/`ClntReplay`/`ClntGlobal`, 21,533),
  `0x0F00000` (protobuf/telemetry, 16,602), `0x1BC0000` (BGS, 15,195).

Caveat that must travel with the map: it contains **direct calls only**
(648,436 sites); the 7,134 `call [rip+qword]` and 48,252 other indirect calls are
not in it, so no virtual dispatch is represented.

## Which file to open

| need | file |
|---|---|
| bytes, structures, counts | **`module_offline.bin`** — the single source of truth, `file offset == RVA` |
| a Ghidra / REA / IDA import | **`Overwatch_clean.exe`** — the project's own import artifact (`dev/patch_clean_pe.py`): genuine PE headers plus the recovered `.text`. Its `.text` is byte-identical to the artifact's (sha256 `cafb4561…`). |
| nothing | `analysis/rea/module_offline_pe.bin` — a throwaway copy used for the REA session, **deleted** after it served that purpose |

`module_offline.bin` cannot be imported directly (its section headers still
describe the encrypted disk layout), which is the trap `S2` records — and which
the project had already solved before this analysis started.

## How to re-derive every number

All scripts are in `scripts/` and read only `../module_offline.bin`
(file offset == RVA throughout).

```sh
cd dev/data/offline_recover/analysis
python scripts/xref_strings.py       # string -> function map   (~2 min)  -> X-hits.tsv, X-func-to-strings.json
python scripts/family_census.py      # subsystem families, build paths      -> stdout (also X-family-census.txt)
python scripts/xref_vtables.py       # which .rdata pointer runs code uses   -> X-vtable-refs.tsv
```

Delegate D's census (`D-code-census.md`) and delegate C's RTTI pass
(`C-rtti-vtables.md`) ship their own `d_*.py` / `s*.py` scripts; delegate A's PE
pass ships `tools/pe*.py`.

The relationship map is four short steps (all read-only, ~50 s total):

```sh
python scripts/callgraph.py    # 648k call sites -> analysis/graph_call_edges.csv (23 s)
python scripts/build_viz.py    # slices + labels      -> analysis/graph/*.json     (2 s)
python scripts/make_viz.py     # interactive page     -> analysis/graph/architecture.html (3 s)
python scripts/make_png.py     # static renders       -> analysis/graph/*.png      (20 s)
```

The Ghidra/REA route is `S2` + `S5`: `rea/run_analyze.bat` (~30 min, against
`Overwatch_clean.exe`) then `rea/run_function.bat <address> <label>` for one
dossier at a time.

For a quick structural sanity check without any of the above:

```sh
python -c "import struct;b=open('module_offline.bin','rb').read();print(len(b), struct.unpack_from('<H',b,0x1b8)[0]==0x8664)"
```

## What is still unknown (honest list)

* Who writes `0x143b79570`, and what exactly `Overwatch_loader.dll` does
  (decrypt, relocate, patch, validate). Not in this image; needs the loader.
* Why `.pdata` is missing 72,789 functions (stripped after linking, or a
  protector filter). Not decidable from bytes alone; a warm-process comparison
  would decide it.
* What reads the 39,016-entry redirect table (31 functions, all in the `0x6A…`
  band — subsystem unidentified).
* Whether the 18,663 undecodable bytes hide anything: 16,525 are inside
  `.pdata`-described functions, which is the classic signature of data embedded
  in code (jump tables, literal pools), not of lost code. Delegate D's per-page
  audit says the damage is negligible: 10,844 of 12,076 pages (89.8 %) have no
  undecodable byte at all, the other 1,232 lose a mean 15 bytes each, and
  **118,792 of 119,802 functions (99.16 %) decode exactly to their declared
  end**. The 16 bytes at `0x540ff0` are unrecovered `int3` padding inside a
  23-byte padding run that nothing references or depends on — the older
  "jmp thunk + padding" reading of them is wrong, and changing them alters no
  function extent.
* The 624 wiped import names: not recoverable from either copy of the image.
* Vivox: the string `VivoxSDK` exists but **no code references it**, so the
  voice SDK is reached through something other than a literal (consistent with a
  runtime-loaded plugin).
