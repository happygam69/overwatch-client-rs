# E — String corpus and library fingerprint

**Target:** `E:\overwatch-client-rs\dev\data\offline_recover\module_offline.bin`
(75,726,848 bytes, PE32+ x86-64, image base `0x140000000`, sha256
`12acfd11…eb6300`).
**Layout:** RVA-flat — file offset == RVA (see `00-artifact-facts.md`). Every
RVA below is directly a file offset; absolute address = `0x140000000 + RVA`.
**Scope:** analysis only. Nothing outside this folder was read or written.

Evidence class is labelled throughout: **[observed]** = read from the bytes;
**[inferred]** = concluded from a pattern.

---

## 0. How this was produced (repeatable)

| script | what it does |
|---|---|
| `e_extract.py` / `e_lib.py` | two-pass scan of the whole file; writes `E-corpus/ascii.txt`, `E-corpus/utf16.txt`, `E-ascii.csv`, `E-utf16.csv` |
| `e_dup.py` | exact-duplicate families (the string-pooling question) |
| `e_fmt.py` | printf specifier census |
| `e_class.py`, `e_class2.py`, `e_ext2.py` | paths/extensions, error text, UI text, locale, GPU, network |
| `e_fp.py`, `e_fp2.py`, `e_fp3.py`, `e_fp4.py`, `e_fpcsv.py` | third-party fingerprint scan; emits `E-fingerprints.csv` |
| `e_paths.py`, `e_paths2.py`, `e_ver.py` | build-machine paths, build identity |
| `e_ident.py` | identifier extraction and theme tagging (`e_ident.json`) |
| `e_anom.py` | anomaly scan (non-NUL clusters, base64/hex runs, ratio flips) |

Scan definition (both passes, whole file, no section skipping):

* **ASCII**: `[\x20-\x7e]{6,}` — i.e. a run of printable ASCII ≥ 6 bytes. Tab
  (0x09), CR (0x0d) and LF (0x0a) are *not* printable, so they terminate a run
  and are thereby "allowed only at run ends" by construction.
* **UTF-16LE**: `(?:[\x20-\x7e]\x00){6,}` — ≥ 6 printable ASCII code units.
* Each run is recorded with RVA, length, section, encoding, and a
  `NUL-terminated` flag (byte(s) immediately after the run are zero). The
  flag turns out to be the single most important discriminator (§1.2).

Commands: `python e_extract.py` (2.4 s), then the analysis scripts (each < 30 s).

---

## 1. Corpus statistics

### 1.1 Totals

| corpus | runs | bytes covered | % of 75,726,848 | unique strings | duplicate instances | mean len | max len |
|---|---:|---:|---:|---:|---:|---:|---:|
| ASCII (all runs) | 93,836 | 1,034,682 | 1.366 % | 37,751 | 56,085 | 11.03 | 11,980 |
| ASCII (NUL-terminated only) | 13,340 | 333,376 | 0.440 % | 12,914 | 426 | 24.99 | 11,980 |
| UTF-16LE (all runs) | 1,369 | 50,422 | 0.067 % | 1,106 | 263 | 18.42 | 825 chars |
| UTF-16LE (NUL-terminated only) | 482 | 17,906 | 0.024 % | 473 | 9 | 37.15 | 385 chars |

Combined coverage of both encodings, all runs: **1,085,104 bytes = 1.43 %** of
the image. That is low for a 75 MB binary and is itself a finding: the client's
bulk data (CASC index, ecs/asset tables, network deltas, shader bytecode) is
binary, not literal text. **[observed]**

### 1.2 The `.text` trap — most "strings" in `.text` are code coincidence

| section | ASCII runs | ASCII bytes | of which NUL-terminated | UTF-16 runs | UTF-16 bytes | of which NUL-terminated |
|---|---:|---:|---:|---:|---:|---:|
| `.text` | 69,878 | 563,391 | **45** | 0 | 0 | 0 |
| `.rdata` | 21,634 | 439,988 | 12,957 | 1,272 | 43,378 | 462 |
| `.data` | 2,129 | 29,058 | 320 | 67 | 6,242 | 1 |
| `.pdata` | 0 | 0 | 0 | 0 | 0 | 0 |
| `_RDATA` | 76 | 548 | 10 | 0 | 0 | 0 |
| `.rodata` | 16 | 317 | 0 | 13 | 288 | 2 |
| `.rsrc` | 95 | 1,293 | 1 | 17 | 514 | 17 |
| `Headers` | 8 | 87 | 7 | 0 | 0 | 0 |
| **total** | **93,836** | **1,034,682** | **13,340** | **1,369** | **50,422** | **482** |

Of the 45 NUL-terminated `.text` runs, most are still accidental (`D$ Ia<`,
`|$8IcU`, `t9H9{@u3L9{Hu-9sPu` are instruction byte runs that happen to end in a
zero). Only **three** are real data:

| RVA | text | what it is |
|---|---|---|
| `0x1ed5686` | `FT=ATI1t:=DXT1t-=ATI2t =DXT3t` | texture-format name table (DXT1/DXT3/DXT5/ATI1/ATI2/BC5) embedded in `.text` **[observed]** |
| `0x252c6e0` | `localhosI;` | tail of `movabs rax,"localhost"` + `;` opcode — constant folded into code **[observed]** |
| `0x1c8af10` | `Unknown` | literal in code **[observed]** |

Also in `.text`, non-terminated but real: `0x245100b` `D$8inf`, `0x245104a`
`D$8nan` (float-formatting scratch constants) and dozens of 64/128-byte
` !"#$%&'()*+,-./0123456789:;<=>?@ABCDEFGH` LUT tables (`0x2e1fecb`, `0x2e2107c`,
`0x22fdb1e`, …) that SIMD code uses for character classification. **[observed]**

> **Rule for this report: a `.text` ASCII run is noise unless it is
> NUL-terminated and longer than 20 bytes, or it is a known LUT/format table.**
> All classification below runs on the NUL-terminated set (13,340 ASCII + 482
> UTF-16) unless stated otherwise. Non-terminated `.text` noise inflates the raw
> count by 7× and must never be quoted as "the binary contains 93,836 strings".

Where strings actually live **[observed]**: 97 % of real ASCII strings are in
`.rdata` (12,957 of 13,340); `.data` holds 320 (runtime-visible writable
strings: font licence text, the ImGui layout registry, Wwise/Enlighten
globals); `_RDATA` 10 (all `?AV<class>@@` RTTI type names, e.g.
`0x3b793e0` `.?AVDolbyWwiseFX@@`); `.rsrc` 1 ASCII + 17 UTF-16 (the version
resource); `.rodata` nothing usable. UTF-16 is almost entirely `.rdata`
(1,272 of 1,369) and it is *not* translation text — §3 explains why.

### 1.3 Duplicates and string pooling (`/GF`)

Exact duplicate strings at **distinct RVAs** prove the compiler did *not* merge
them.

| family | copies | len | first RVA |
|---|---:|---:|---|
| `SV_Position` | 17 | 11 | `0x3341eb0` |
| `TEXCOORD` | 17 | 8 | `0x3341ebc` |
| `SV_Target` | 13 | 9 | `0x3a75064` |
| `real_tmp` | 6 | 8 | `0x3564f10` |
| `imag_tmp` | 6 | 8 | `0x3564f20` |
| `0123456789ABCDEF` | 5 | 16 | `0x30a3968` |
| `0123456789abcdef` | 5 | 16 | `0x343bec8` |
| `ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/` | 4 | 64 | `0x3449cc0` |
| `000102…9899` (200-byte hex table) | 4 | 200 | `0x349b300` (also `0x349b6b0`, `0x349df40`, `0x3ac6cf0`) |
| `internStaticSizeQ` / `internDynamicSizeQ` / `externStaticSizeQ` / `externStaticSizeH` | 4 each | 17–18 | `0x3557e50`–`0x3558560` |
| `Microsoft (R) HLSL Shader Compiler 9.29.952.3111` | 3 | 48 | `0x3341e08` (also `0x33420c8`, `0x3355652`) |
| `mi_metadata` / `setup_info` | 4 | 10–11 | `0x354a2d8` / `0x3558520` |
| `dynamic_container.key_state.mark_fully_nonresident` | 2 | 50 | `0x3475390` |

Biggest pooling families ranked by *bytes* pooled: the 200-byte hex table
(800 B), the 64-byte base64 alphabet (256 B), then `SV_Position` (187 B).

**Verdict: `/GF` string pooling is NOT in effect [inferred, strongly].** With
`/GF` the 17 copies of `SV_Position` would collapse to one `?str@` COMDAT.
Total duplicate instances are only 426 of 13,340 (3.2 %) and they are
almost entirely compiler-emitted name tables and LUTs, not game text. Practical
consequence for byte-level comparison work: **the same literal can and does
appear at several RVAs; never treat an RVA as the identity of a string.**

### 1.4 Longest ASCII strings (top 20, NUL-terminated)

| RVA | len | classification | text (truncated) |
|---|---:|---|---|
| `0x3290e00` | 11,980 | **anomaly** — printable blob, 85 distinct chars | `7])#######hV0qs'/###[),##/l:$#Q6>##5[n42>c-TH…` |
| `0x3293cd0` | 2,916 | **anomaly** — text-encoded bitmap (`X`,`-`,`.`,space only) | `..-         -XXXXXXX-    X    -           X…` |
| `0x347abf0` | 666 | SQLite keyword LUT (35 keywords concatenated) | `REINDEXEDESCAPEACHECKEYBEFOREIGNORE…` |
| `0x4788e54` | 602 | `.rsrc` application manifest (level `asInvoker`) | `<assembly xmlns="urn:schemas-microsoft-com:asm.v1"…` |
| `0x34f0d70` | 552 | **anomaly** — obfuscated syllable table | `yyyZntaLkerGlryCnmrArbeHbarAcrySaah…` |
| `0x33411e0` | 400 | Enlighten assertion argument list | `teEnlightenWorkerImpl (m_Properties.m_SolveType, …` |
| `0x3a2248d` | 385 | `.data` — Gnome/Bitstream font licence | `Except as contained in this notice, the names of Gnome…` |
| `0x3488300` | 352 | SQLite `pragma_quick_check` SQL | `SELECT CASE WHEN quick_check GLOB 'CHECK*' THEN raise(ABORT,…` |
| `0x3487e90` | 304 | SQLite `sqlite_rename_table` DDL | `UPDATE %Q.sqlite_master SET tbl_name = %Q, name = CASE WHEN…` |
| `0x3488010` | 264 | SQLite `sqlite_rename_test` DDL | `UPDATE sqlite_temp_schema SET sql = sqlite_rename_table(…` |
| `0x349ad50` | 235 | Battle.net `bcOsVersion` payload template | `bcOsVersion{{ .platform = {}, .hostPlatform = {}, .major = {}…` |
| `0x3463d10` | 220 | protobuf version-verification text | `).  Contact the program author for an update.  If you compiled…` |
| `0x3472040` | 218 | Battle.net updater telemetry line | `build_update\|build_key=%s\|missing_bytes=%llu\|missing_files=%u…` |
| `0x346b1f0` | 206 | `00..99` hex table + `\x%02x` | `00010203040506…98\x%02x` |
| `0x3463ba0` | 205 | protobuf version-verification text | `.  Please update your library.  If you compiled the program…` |
| `0x3a24117` | 203 | `.data` — `+` rule-of-dashes separator | `+++++++…` |
| `0x349b300` | 200 | hex table | `00010203040506070809…9899` |
| `0x349b6b0` | 200 | hex table (duplicate) | same |
| `0x349df40` | 200 | hex table (duplicate) | same |
| `0x3ac6cf0` | 200 | `.data` hex table (duplicate) | same |

### 1.5 Longest UTF-16 strings (top 12)

| RVA | chars | text |
|---|---:|---|
| `0x3a23655` | 385 | `Except as contained in this notice, the names of Gnome, the Gnome Foundation, and Bitstream Inc., …` |
| `0x34e55f0` | 130 | `buffer->content_type == HB_BUFFER_CONTENT_TYPE_UNICODE \|\| (!buffer->len && content_type == HB_BUFFER_CONTENT_TYPE_INVALID)` |
| `0x34e53d0` | 106 | `content_type == HB_BUFFER_CONTENT_TYPE_UNICODE \|\| (!len && content_type == …` |
| `0x34eaac0` | 97 | `this->start <= (char *) &obj && (char *) &obj <= this->head && …` |
| `0x34eab90` | 96 | `this->start < (char *) &obj && (char *) &obj <= this->head && …` |
| `0x34e8ea0` | 86 | `d:\code\b\3rdpartyarchive\freetype\harfbuzz-1.3.1\src\hb-ot-layout-gsubgpos-private.hh` |
| `0x328c220` | 84 | `SOFTWARE\Microsoft\Windows\CurrentVersion\Component Based Servicing\CapabilityIndex\` |
| `0x34e8fb0` | 80 | `d:\code\b\3rdpartyarchive\freetype\harfbuzz-1.3.1\src\hb-ot-layout-gpos-table.hh` |
| `0x34cffce` | 64 | `` !"#$%&'()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ[\]^_ `` |
| `0x3615190` | 60 | `(Press Retry to debug the application - JIT must be enabled)` — MSVC CRT assert dialog |
| `0x3614f20` | 57 | `SOFTWARE\Wow6432Node\Microsoft\VisualStudio\14.0\Setup\VC` |
| `0x328c150` | 56 | `SOFTWARE\Microsoft\Windows\CurrentVersion\AppModelUnlock` |

The UTF-16 corpus is **not localisation text**. It is (a) Win32 registry paths
and DLL names that the SDK declares as `LPWSTR`, (b) HarfBuzz assertion strings
compiled through a wide-char macro, (c) the `VS_VERSION_INFO` block, (d) the
font licence. **[observed]**

---

## 2. Classification

720 strings contain a slash or backslash; 347 contain a drive-letter path.
Counts are over the NUL-terminated corpus (13,340 ASCII + 482 UTF-16).

### 2.1 (a) Filesystem / asset paths, split by extension

**The headline: there is not one asset path literal in this image.**

| extension | strings | examples |
|---|---:|---|
| `.cpp` | 152 | `0x331d020` `D:\Madness\production\Worker\2_25_0_1\Tank\Render\Enlighten\teEnlightenUpdateManager.cpp` |
| `.cc` | 142 | `0x31429b0` `D:\Madness\production\Worker\2_25_0_1\ProTelemetry\generated_protos\Client\World\HotfixEvent.pb.cc` |
| `.pb` | 118 | same family (protobuf source stem) |
| `.h` | 39 | `0x31431d0` `D:\Madness\production\Worker\2_25_0_1\3rdparty\protobuf\include\google\protobuf\repeated_field.h` |
| `.dll` | 76 | `0x3497b98` `d3d11.dll`, `0x331edb0` `prism/libxell.dll`, `0x328c3c0` `PicFace64.dll` |
| `.proto` | 40 | `0x3440c38` `bgs/low/pb/client/connection_service.proto` |
| `.json` | 14 | `0x328a4c0` `matchmaking_profile_dev.json`, `0x328a6e8` `BGSServerCreds_Prod.json` |
| `.inl` | 14 | `0x331cdc0` `…\Enlighten3\EnlightenUtils.inl` |
| `.hh` | 6 | `0x34e5110` `d:\code\b\3rdpartyarchive\freetype\harfbuzz-1.3.1\src\hb-object-private.hh` |
| `.exe` | 4 | `0x3840704` `Overwatch.exe`, `0x350f8d0` `\mfpmp.exe`, `0x4788cc4`/`0x4788d80` (UTF-16 version block) |
| `.log` | 3 | `0x328b6d8` `Assert.log`, `0x35c5df8` `geomerics.log`, `0x350f458` `/nvsdk_ngx.log` |
| `.txt` | 2 | `0x3045d80` `Log-%s.txt`, `0x3290510` `imgui_log.txt` |
| `.ini` | 1 | `0x3290500` `imgui.ini` |
| `.ttf` | 1 | `0x3294888` `ProggyClean.ttf, %dpx` (ImGui's built-in font) |
| `.pdb` | 1 | `0x36478d0` `D:\Madness\production\Worker\2_25_0_1\_Bin\Overwatch.pdb` |
| **`.dds`** | **0** | — |
| **`.png`** | **0** | — |
| **`.tga`** | **0** | — |
| **`.mesh`** | **0** | — |
| **`.model`** | **0** | — |
| **`.blk`** | **0** | — |
| **`.casc`** | **0** | — |
| **`.asset`** | **0** | — |
| **`.wem`** | **0** | — |
| **`.bnk`** | **0** | — |
| **`.bik`** | **0** | — |
| **`.mp4`** | **0** | — |
| **`.lua`** | **0** | — |
| **`.xml`** | **0** | — (the only XML is the 602-byte `.rsrc` manifest at `0x4788e54`, and it is not a file path) |

Search method: `[A-Za-z0-9_\-]\.<ext>(?![A-Za-z0-9_])`, case-insensitive, over
both corpora (`e_ext2.py`). **[observed]**

Consequences (all **[inferred]** from the absence):

1. Asset identity is **not** carried as a path string. Names such as a hero
   skin mesh, a `.dds` UI atlas or a `.wem` bank are either (a) GUID/hash keys
   in CASC-resolved tables — see the 130 distinct `0x%08FHASH` strings and
   `asset_guid` / `icon_guid` / `movie_guid` / `music_guid` / `chapter_guid`
   field names at `0x2f87040`–`0x2f8d688`, or (b) assembled at runtime from a
   prefix + name. Any reader that expects to find `…\.dds` in the binary will
   find nothing; the CASC index is the only path source.
2. `Overwatch_loader.dll` (`0x3842ae0`) is the only named product module.
3. Extension strings that *do* exist are all toolchain/telemetry/audio-plugin
   artefacts, not content.

Non-path filesystem remnants worth quoting: `0x32861b0`
`c:\Prometheus\CompiledAssets` (asset build output root), `0x3472d00`
`CASCRepair.mrk`, `0x32b8d10` `\Razer Chroma SDK\bin\`, `0x2f8bd38`
`SOFTWARE`-style registry keys in UTF-16.

### 2.2 (b) Engine / console identifiers

6,111 strings are a pure identifier (`[A-Za-z_][A-Za-z0-9_]*(::[A-Za-z_][A-Za-z0-9_]*)*`);
**3,705** of those have ≥2 words or ≥12 chars. Family sizes **[observed]**:

| family | count | examples (RVA) |
|---|---:|---|
| `Blizzard.Telemetry.*` proto names | 129 | `Blizzard.Telemetry.Pro.Client.World.HotfixEvent` `0x3142af0` |
| `_INTC_D3D1x_*` (Intel GPU driver entry thunks) | 73 | `_INTC_D3D12_BuildRaytracingAccelerationStructure` `0x35e31c0` |
| `NVSDK_NGX_*` (DLSS) | 70 | `NVSDK_NGX_D3D11_Init` `0x350f478` |
| `pm_dx12::*` (render device, DX12 backend) | 61 | `pm_dx12::Device::CreateRootSignature` `0x3493198` |
| `oo2::*` (Oodle) | 59 | `oo2::OodleLZ_Decompress` `0x34b5768` |
| `pm_dx11::*` (DX11 backend) | 29 | `pm_dx11::Device::CreateBuffer` `0x3497cd0` |
| `ags*` (AMD GPU Services) | 30 | `agsDriverExtensionsDX11_CreateDevice` `0x3840e43` |
| `te*` (Tank engine types) | 29 | `teEntityID` `0x33a37c0`, `teConfigVarValue` `0x327f6f0` |
| `dm*` / `bc*` (Domino physics + `bc` core) | 25 | `dmWorld` `0x35eca58`, `bcMtx44` `0x35ec2f8` |
| `sqlite_*` | 24 | `sqlite_temp_master` `0x3478c98` |
| `sl*` (NVIDIA Streamline) | 21 | `slDLSSGetOptimalOptions` `0x3356d28` |
| `AK::*` / `Ak*::*` (Wwise) | 17 | `AK::SpatialAudio::Update` `0x3525b78`, `AkAcousticRoom::PropagateSound` `0x3525de8` |
| `xess*` (Intel XeSS) | 13 | `xessSetJitterScale` `0x335ebf8` |
| `pm_dxgi::*` | 9 | `pm_dxgi::Instance::InitSwapChain` `0x348c3c0` |
| `Steam*` interface versions | 8 | `SteamClient020` `0x2f7d188` |
| `ffx*` (AMD FidelityFX) | 5 | `ffxCreateContext` `0x335f280` |
| `*System_C::*` (Tank script-bound classes) | 55 | `StoreSystem_C::__PlaceOrderWithVirtualCurrency` `0x2f8b898` |

Cvar/console-shaped names (the closest thing to a command table that survives
as text): `0x2f8d6b8` `allowed_url_regex`, `0x328c898` `consolecommandconfig`,
`0x327f6f0` `teConfigVarValue`, `0x36167d0` `remote_debug_port`,
`0x36167e8` `enable_hardware_acceleration`, `0x2f8d320` `telemetry_id`.
The cvar *values* are not strings — the config system stores
`teConfigVarValue` (a pooled string/array type, `0x327f6f0`–`0x327f7d8`).

Script console command visible in plain text, `0x2f85f20`:
`If you're trying to clear your suspension, use player.clearChronicLeaverPenalty`
— the `player.` namespace is the client's script-entry convention.
Also `0x2f8bbd8` `Cheat Command`, `0x2f8bbf0` `BattlePass: `.

### 2.3 (c) Format strings — printf-family surface

1,189 strings contain at least one printf conversion; 42 distinct specifier
sets. Counts are per occurrence of a conversion character **[observed]**:

| conv | count | conv | count | conv | count |
|---|---:|---|---:|---|---:|
| `%s` | 866 | `%p` | 28 | `%G` | 6 |
| `%d` | 539 | `%n` | 26 | `%a` | 3 |
| `%u` | 336 | `%i` | 25 | `%o` | 3 |
| `%X` | 80 | `%f` | 20 | `%E` | 2 |
| `%x` | 72 | `%g` | 19 | `%A` | 1 |
| `%c` | 33 | | | | |

Top specifier sets: `%s` 477; `%u` 219; `%d` 218; `%d%s` 91; `%x` 32; `%X` 21;
`%s%u` 21; `%d%n` 12; `%g` 10; `%c` 8; `%f` 6; `%i` 6.

Examples by set:

| set | RVA | text |
|---|---|---|
| `%s%d` | `0x3110328` | `%s-%03d.%03d` |
| `%d%s` | `0x2f8d7f0` | `Http error (%s:%lld)` |
| `%llx` | `0x2f840d8` | `0x%016llX` (Battle.net ID formatting) |
| `%llx` | `0x33a4378` | `key:0x%016llX ->` |
| `%p` | `0x34790a8` | `memdb(%p,%lld)` |
| `%p` | `0x34e5850` | `check_range [%p..%p] (%d bytes) in [%p..%p] -> %s` |
| `%d%p%s` | `0x34e5850` | same line (HarfBuzz buffer audit) |
| `%n` | `0x32908e8` | `ID=0x%08X%n` |
| `%n` | `0x3290948` | ` SizeRef=%i,%i%n` |
| `%f` | `0x3059a70` | `(%.2f, %.2f, %.2f)` |
| `%x` | `0x2f86830` | `0x%016llx` |
| `%c%s` | `0x3116710` | `Expected '%c' at "%s"` |

Notes that matter for the port **[inferred from the counts]**:

* `%n` is used 26 times, all inside ImGui window-layout settings serialisation
  (`0x32908e8`–`0x3290980`). It requires `_set_printf_count_output`, i.e. the
  client enables `%n` in the CRT. Any re-implementation that parses these
  settings strings must handle `%n`.
* `%lld`/`%llu`/`%llx` (64-bit) dominate the Battle.net and telemetry layers;
  game-side format strings prefer `%u`/`%d`/`%s`.
* No format string at all exists in `.text` — every one is a `.rdata` literal
  referenced by pointer (verified: zero non-NUL `.text` runs match a printf
  pattern). So format-string provenance can be recovered only by referencing
  `.rdata`, never by scanning `.text`.

### 2.4 (d) Error / assert / exception text — 1,318 strings

Sub-family counts (regex
`assert|failed|invalid|cannot|unknown|fatal|error:|error|unable to|not supported|out of range|mismatch|overflow|corrupt`,
case-insensitive) **[observed]**. 15 verbatim examples:

| RVA | text |
|---|---|
| `0x2f87530` | `Unhandled JamMessage, unable to dispatch` |
| `0x2f89100` | `Unable to rename file %s: %s` |
| `0x2f89138` | `Highlight write failed for %s: %s` |
| `0x2f8a6c8` | `Stat failed to be set` |
| `0x2f8ae68` | `Invalid value.` (rapidjson) |
| `0x2f8af60` | `The surrogate pair in string is invalid.` |
| `0x2f8afb8` | `Missing a closing quotation mark in string.` |
| `0x2f8b008` | `Number too big to be stored in double.` |
| `0x2f8d7f0` | `Http error (%s:%lld)` |
| `0x31167a0` | `String decompression failed (each @ and # must be followed by a number from 2 to 9)` |
| `0x3142a20` | `CHECK failed: ::google::protobuf::internal::IsStartupProtobufLibraryStarted(): ` |
| `0x328b6d8` | `Assert.log` (the crash log file name) |
| `0x32b8e98` | `Debug:`/`Null source stream` family (`0x32b93d0`) |
| `0x3492b98` | `CreateHeap Failed` |
| `0x3615190` | `(Press Retry to debug the application - JIT must be enabled)` (UTF-16, MSVC CRT) |

Engine-specific error prefixes are a good subsystem fingerprint:
`Domino Warning: ` (`0x35ed510`), `Enlighten` assertions
(`0x35c01df` `?IsProCulled - probeId out of range`), `OODLE ERROR : `
(`0x34b50f0`), `bc… Failed` (`0x3497c90` `bcCreateThread Failed`),
`ERROR_*` SCREAMING_CASE enums from the Battle.net module
(`0x3439f48` `ERROR_NO_BATTLETAG`, `0x343ab88`
`ERROR_NETWORK_MODULE_OPENSSL_X509_OK`, 200+ of them).

### 2.5 (e) Locale / language codes and currencies — **none**

Raw byte scan, ASCII and UTF-16LE, case-insensitive, over the whole file:
`enUS enGB koKR zhCN zhTW jaJP ruRU deDE frFR esES esMX ptBR itIT plPL trTR
thTH viVN idID enSG zhSG` → **0 hits each** **[observed]**.

What *does* survive are Win32 locale API names and SQLite FTS5 locale options
— i.e. plumbing, never a locale value:

| RVA | text |
|---|---|
| `0x34ace40` | `EnumSystemLocalesEx` |
| `0x34aced0` | `GetLocaleInfoEx` |
| `0x34acf28` | `GetUserDefaultLocaleName` |
| `0x34acfb8` | `LCIDToLocaleName` |
| `0x34acfd8` | `LocaleNameToLCID` |
| `0x35eee58` | `&locale=%s` (URL query append) |
| `0x3448598` | `legal_locale` (BGS proto field) |
| `0x34cf188` | `LanguageGroup` (freetype) |
| `0x347f888` | `languageid` (SQLite FTS5) |

Currency: 1 hit — `0x3097818` `1.00 USD`. Region handling is by URL host instead
(`us.checkout.battle.net`, `eu.`, `kr.`, `checkout.battlenet.com.cn`), which is
itself the design statement: **the client switches region by endpoint, not by a
locale string.** **[inferred]**

### 2.6 (f) GPU / driver / hardware strings — 543

| RVA | text | what |
|---|---|---|
| `0x328bc70` | `Intel(R) Core(TM) i9-14900KS` | CPU name DB (`0x328bc70`–`0x328c0d0`, hundreds of entries) |
| `0x328c0d8` | `nvidia geforce g` | GPU name-prefix table |
| `0x328c0f0` | `radeon hd ` | GPU name-prefix table |
| `0x34942f0` | `AMD Radeon R9 200 / HD 7900 Series` | GPU name DB `0x3494e00`+ |
| `0x348c178` | `dxgi.dll` | adapter enumeration |
| `0x3497b98` / `0x34987e8` | `d3d11.dll` / `d3d12.dll` | both backends present |
| `0x3498f94` | `Vulkan` | backend selector entry |
| `0x350fd10` | `SOFTWARE\Khronos\Vulkan\Drivers` (UTF-16) | Vulkan ICD enumeration |
| `0x35e38a8` | `nvapi_QueryInterface` | NVAPI |
| `0x35e2458`–`0x35e25e8` | `atiadlxy.dll`,`atidxx64.dll`,`aticfx64.dll`,`amdxc64.dll` | AMD ADL/AMF |
| `0x3840e1b` | `agsDriverExtensionsDX11_BeginUAVOverlap` | AMD GPU Services |
| `0x335ebd0` | `xessGetVersion` | Intel XeSS |
| `0x3356d28` | `slDLSSGetOptimalOptions` | NVIDIA Streamline (DLSS-G/Reflex) |
| `0x335f280` | `ffxCreateContext` | AMD FidelityFX |
| `0x3341e08` | `Microsoft (R) HLSL Shader Compiler 9.29.952.3111` | shipped shader compiler build id |
| `0x349a0e0` | `Spirv10` / `Spirv13` / `Spirv14` | SPIR-V target versions |
| `0x3499348` | `BC5_RGUnorm` | texture format enum names |
| `0x1ed5686` | `FT=ATI1t:=DXT1t-=ATI2t =DXT3t` | (in `.text`) DXT/BC format table |
| `0x348c1b8` | `Streamline Init failed` | — |
| `0x3510478` | `error: failed to load %ls - will now try nvngx.dll` | DLSS loader |

### 2.7 (g) Network / URL / domain / IP — 53 URLs, 46 distinct hosts

| RVA | text |
|---|---|
| `0x30a2820` | `https://identity.battle.net/bridge/v1` |
| `0x3289b08` | `https://geo.battle.net` |
| `0x3289b60` | `https://oauth.battle.net/token` |
| `0x3289a80` | `https://toolstrayapi.prod.team4.dev.cloud.blizzard.net/api/LobbyAdvertise` |
| `0x3289ed8` | `https://kafkarestproxy.prod.t4.k8s.blizzard.net/topics/loki` |
| `0x3289f68` | `https://ow-shop-assets.necdn.leihuo.netease.com/{image}` |
| `0x3289fa0` | `https://storage.googleapis.com/gcp_overwatch_assets_online_{region}/{image}` |
| `0x328a100` | `https://oauth-us.client.blizzard.net/token` |
| `0x328a2e0` | `https://webapi-test2.blizzard.cn/ow-red-point-server/notification/get` |
| `0x328a350` | `https://blz-contentstack-images.playoverwatch.net` |
| `0x328a658` | `overwatch-media-streaming.playoverwatch.net` |
| `0x328a880` | `https://private.api.nexon.com/ngsx` |
| `0x328a8b8` | `https://partner.steam-api.com` |
| `0x328ac10` | `https://ow2-integration.faceit.com` |
| `0x328c8b0` | `http://overwatch-hotfix.cdn.blizzard.com` |
| `0x3460798` | `https://telemetry-in.battle.net` |
| `0x2f7aaa0` | `224.0.0.5:4242` (multicast probe) |
| `0x30a4050` | `us.actual.integration.battle.net:1119` |
| `0x30a4078` | `us.actual.battle.net:1119` |
| `0x328a640` | `127.0.0.1:6750` |
| `0x32b9420` | `127.0.0.1:8888` |
| `0x3611950` | `^https?:\/\/(((hidden\.)?(us\|eu\|kr\|tw)\.)?checkout\.battle\.net\|…` (URL allow-regex) |

Hosts by function **[inferred]**: auth/identity (`battle.net`, `blizzard.net`,
`battlenet.com.cn`, `identity.blzdev.cn`), commerce (`checkout*.battle.net`,
`commerce.blz.dev`, `pay` creds files), media (`playoverwatch.net`,
`blz-contentstack.com`), telemetry (`telemetry-in.battle.net`,
`kafkarestproxy`), partner/region publishing (`nexon.com`, `faceit.com`,
`steam-api.com`, `leihuo.netease.com`), and hotfix content
(`overwatch-hotfix.cdn.blizzard.com`).

### 2.8 (h) User-facing UI text (Title Case sentences) — 656

| RVA | text |
|---|---|
| `0x2f89018` | `Confirm result` |
| `0x2f89748` | `Begin Sequence capture` |
| `0x2f89760` | `Playback complete.` |
| `0x2f89790` | `End Sequence capture` |
| `0x2f8b238` | `Steam licenses updated` |
| `0x2f8bbd8` | `Cheat Command` |
| `0x3045d80` | `Log-%s.txt` |
| `0x3051020` | `Statistics` |
| `0x3051048` | `Customization` |
| `0x3051038` | `Achievements` |
| `0x3097d00` | `Test Item Name` |
| `0x3207a28` | `Damage Zone` |
| `0x3234a58` | `Unknown Statescript Event` |
| `0x3276ed8` | `FieldAttributeKey1` / `This is a field key value attribute` (`0x3276ef0`) |
| `0x33a0480` | `Master Audio Bus` |

There is **no HUD/ability/hero string table** in the image: no hero names, no
ability names, no menu labels beyond debug/tools. Localised UI and hero data are
streamed from CASC. **[inferred]**

---

## 3. Middleware / third-party fingerprint table

Method: for each term, case-insensitive substring search over **both** the ASCII
and the UTF-16LE NUL-terminated string corpora (not raw bytes — raw byte search
produces false positives from instruction encodings; §6.1 shows why). Every
anchor RVA in the table below was re-validated by re-reading the string at that
RVA (`e_fpcsv.py` asserts it; **0 validation failures**).
Machine-readable form: `E-fingerprints.csv` (67 rows, 36 HIT / 31 MISS).

### 3.1 HIT (35)

| library / engine | anchor | representative strings (verbatim) |
|---|---|---|
| **Wwise 2022.1** (Audiokinetic) | `0x3510a40` | `D:\DEV\Prometheus\3rdPartyArchive\Audiokinetic\Wwise2022\SDK\samples\Plugins\AkAudioInput\Sources\AudioEngineFX\AkFXSrcAudioInput.cpp`; `0x3510bd0` `…\SoundEngine\Plugins\Effects\AkCompressor\AkCompressorFX.cpp`; `0x3526ed0` `CAkAudioMgr::PerformPrologue`; `0x3525de8` `AkAcousticRoom::PropagateSound`; `0x3549290` `…\plugins\DolbyAtmosPlugin_v114\src\SoundEnginePlugin\DolbyWwiseFX.cpp` |
| **Domino physics** (`dm*`, `bc*`) | `0x35ec580` | `dmBody`; `0x35eca58` `dmWorld`; `0x35ed510` `Domino Warning: dmHullBuilder failed to compute a cluster normal`; `0x35ec570` `characterMover`; `0x35ec530` `isBullet` |
| **Oodle 2** (Kraken/Mermaid/Selkie/Leviathan/BitKnit) | `0x34b502c` | `Kraken`; `0x34b5038` `Mermaid`; `0x34b5048` `Selkie`; `0x34b5058` `Leviathan`; `0x34b5120` `v:\devel\projects\oodle2\core\oodlelzcompressors.cpp` |
| **Enlighten 3.10** (Geomerics) | `0x35bc008` | `Geomerics.Enlighten`; `0x331d020` `…\Tank\Render\Enlighten\teEnlightenUpdateManager.cpp`; `0x35c1a20` `c:\dev2\3rdpartyarchive\enlighten\enlightensdk-3.10.r.0_blizzard\…\meshsimpatlaschartoutput.…`; `0x35bc020` `SolveIrradiance` |
| **zlib 1.3** | `0x3477750` | ` inflate 1.3 Copyright 1995-2023 Mark Adler `; `0x3476110` ` deflate 1.3 Copyright 1995-2023 Jean-loup Gailly and Mark Adler ` |
| **protobuf** (google) | `0x3142a20` | `CHECK failed: ::google::protobuf::internal::IsStartupProtobufLibraryStarted(): `; `0x3463d10` `…make sure that your headers are from the same version of Protocol Buffers…`; `0x3464010` `…see CodedInputStream::SetTotalBytesLimit() in google/protobuf/io/coded_stream.h.` |
| **SQLite** | `0x3480008` | `INSERT OR REPLACE INTO '%q'.'%q_rowid' VALUES(?1, ?2)`; `0x3478cb0` `sqlite_master`; `0x3488300` `…raise(ABORT,'CHECK constraint failed')…` |
| **PCRE** | `0x344c7cb` | `this version of PCRE is compiled without UTF support`; `0x344c878` `PCRE does not support \L, \l, \N{name}, \U, or \u` |
| **libcurl 7.52.1** | `0x35e5018` | `libcurl/7.52.1`; `0x35e44a0` `Protocol "%s" not supported or disabled in libcurl`; `0x35e4780` `Unsupported proxy '%s', libcurl is built without the HTTPS-proxy support.` |
| **OpenSSL** | `0x343ab88` | `ERROR_NETWORK_MODULE_OPENSSL_X509_OK`; `…X509_UNABLE_TO_GET_ISSUER_CERT` (`0x343abb0`); `…X509_UNABLE_TO_GET_CRL` (`0x343abf0`) |
| **Steamworks** | `0x2f7d168` | `STEAMAPPS_INTERFACE_VERSION008`; `0x2f7d188` `SteamClient020`; `0x2f80e08` `SteamUser022`; `0x2f80ea0` `SteamFriends017`; `0x2f8b0c8` `STEAMINVENTORY_INTERFACE_V003`; `0x2f8c4b8` `STEAMSCREENSHOTS_INTERFACE_VERSION003` |
| **Battle.net client (BGS)** | `0x343c360` | `…\3rdparty\Battle.net.client\src\low\rpc\rpc_connection.cpp`; `0x3440c38` `bgs/low/pb/client/connection_service.proto`; `0x30a2820` `https://identity.battle.net/bridge/v1`; `0x30a4078` `us.actual.battle.net:1119`; `0x35ebb18` `game/BNetCommon/Protobuf/Presence.proto` |
| **Blizzard telemetry (ProTelemetry + PCL)** | `0x3142af0` | `Blizzard.Telemetry.Pro.Client.World.HotfixEvent`; `0x364789a` `PCLStatsTraceLoggingProvider`; `0x3460798` `https://telemetry-in.battle.net`; `0x3460b88` `bc.version` |
| **BattleTag** | `0x3054530` | `battleTag`; `0x3439f48` `ERROR_NO_BATTLETAG` |
| **Vivox** (voice) | `0x2f80ec0` | `VivoxSDK`; `0x2f80eb0` `BNL_Voice`; `0x33a67b0` `BNL_Voice_Telemetry` |
| **Dear ImGui** | `0x3290500` | `imgui.ini`; `0x3290510` `imgui_log.txt`; `0x331d3e0` `ImGui Platform`; `0x3294888` `ProggyClean.ttf, %dpx`; `0x32908e8` `ID=0x%08X%n` |
| **D3D11** | `0x3497b98` | `d3d11.dll`; `0x3497cd0` `pm_dx11::Device::CreateBuffer` |
| **D3D12** | `0x34987e8` | `d3d12.dll`; `0x34988a8` `D3D12GetDebugInterface`; `0x3498860` `D3D12SerializeVersionedRootSignature` |
| **DXGI** | `0x348c178` | `dxgi.dll`; `0x348c1a0` `pm_dxgi::Instance::Init`; `0x348c3c0` `pm_dxgi::Instance::InitSwapChain` |
| **Vulkan** | `0x3498f94` | `Vulkan`; `0x350fd10` `SOFTWARE\Khronos\Vulkan\Drivers` (U16); `0x348d328` `vkVersion: %u` |
| **NVAPI / nvngx** | `0x35e38a8` | `nvapi_QueryInterface`; `0x35e3890` `nvapi_Direct_GetMethod`; `0x35e38f0` `nvapi64.dll` (U16); `0x35102f0` `\nvngx.dll` |
| **NVIDIA NGX / DLSS** | `0x350f608` | `NVSDK_NGX_D3D11_GetCapabilityParameters`; `0x3356560` `DLSS.Get.Dynamic.Max.Render.Width`; `0x3356d28` `slDLSSGetOptimalOptions` |
| **Intel XeSS** | `0x335ebd0` | `xessGetVersion`; `0x335ec78` `xessD3D12Init`; `0x335ec10` `xessSetVelocityScale` |
| **AMD FidelityFX / AGS / ADL / AMF** | `0x335f280` | `ffxCreateContext`; `0x3840e1b` `agsDriverExtensionsDX11_BeginUAVOverlap`; `0x35e2458` `atiadlxy.dll`; `0x35e25e8` `amdxc64.dll` |
| **NVIDIA Streamline** | `0x348c1b8` | `Streamline Init failed`; `0x335ea08` `slIsFeatureLoaded`; `0x348c8e0` `pm_dxgi::Instance::DeferredStreamlineSetup` |
| **HLSL compiler FXC 9.29.952.3111** | `0x3341e08` | `Microsoft (R) HLSL Shader Compiler 9.29.952.3111` (also `0x33420c8`, `0x3355652`) |
| **Media Foundation** | `0x33a74e8` | `mfplat.dll`; `0x33a74f8` `mfreadwrite.dll`; `0x33a7508` `MFStartup`; `0x33a7690` `H264 Encoder MFT` (U16) |
| **libvpx (VP9)** | `0x35c6950` | `WebM Project VP9 Decoder v1.6.1`; `0x35c7d20` `WebM Project VP9 Encoder v1.6.1` |
| **HarfBuzz 1.3.1 + FreeType** | `0x34e5110` | `d:\code\b\3rdpartyarchive\freetype\harfbuzz-1.3.1\src\hb-object-private.hh` (U16); `0x34e55f0` `buffer->content_type == HB_BUFFER_CONTENT_TYPE_UNICODE …` |
| **XInput** | `0x3295db8` | `xinput9_1_0.dll`; `0x3295dc8` `XInputGetState`; `0x3295dd8` `XInputSetState` |
| **Razer Chroma SDK** | `0x3295f00` | `RzChromaSDK64.dll`; `0x32b8d10` `\Razer Chroma SDK\bin\`; `0x32b8d40` `Razer USA Ltd.` |
| **AWS SigV4** | `0x32b95a8` | `AWS4-HMAC-SHA256`; `0x32b95e0` `aws4_request`; `0x32b9678` `x-amz-content-sha256`; `0x32b9768` `Authorization` |
| **FNV-1a (32)** | `0x2f7d228` | `0x811C9DC5` — the FNV-1a 32 offset basis as a numeric literal; 130 distinct `0x%08X` hash constants follow (`0x8D745F45`, `0x79FBF111`, …) |
| **.NET hosting (mscoree)** | `0x34a8a98` | `mscoree.dll` |
| **Statescript** (Tank scripting) | `0x3234a58` | `Unknown Statescript Event` |

### 3.2 MISS (31) — and which misses are interesting

| term | verdict | note |
|---|---|---|
| PhysX, NvCloth, APEX | MISS | replaced by in-house **Domino** physics (§5.3). This is the single most consequential miss for the port: there is no NVIDIA physics middleware to reason about — the movement/collision code is Blizzard's own and its field names survived. |
| Havok | MISS | no Havok product strings, no `hk*` class names. |
| Bink / Bink2 / Smacker | MISS | video is **Media Foundation** (`mfplat.dll`, `H264 Encoder MFT`, `\mfpmp.exe`) plus **libvpx VP9**; no RAD video. |
| FMOD | MISS | only `<fmodf` (`0x34a7c4f`), a CRT symbol — a false positive worth naming because it is the single most likely mis-read. Audio is **Wwise only**. |
| CriWare (ADX/ACB) | MISS | `Cri` substring hits are all `description`/`script`. |
| Scaleform GFx | MISS | no `GFx`/`Scaleform`. UI is ImGui (dev) + the embedded JS browser (§4.3). |
| Umbra, Simplygon, Recast, Detour | MISS | visibility is solved by **Enlighten** precomputed probe data (`0x35be248` `(PrecomputedVisibilityData) Version mismatch`). |
| DirectXTex, D3DCompiler, DXBC | MISS | no `d3dcompiler_47.dll`, no `DXBC` token. Shaders arrive precompiled (HLSL FXC banner is baked into the bytecode, not a runtime compiler). |
| Eigen, Bullet, Jolt | MISS | math/physics are `teVec*`/`bcMtx44`/Domino. (`Bullet` hits are the Domino `isBullet` flag and the letter `bullet` in a font-name table.) |
| flatbuffers, msgpack | MISS | serialisation is protobuf + rapidjson + ostream. |
| libpng, libjpeg | MISS | only the MIME strings `image/jpeg` (`0x35ea560`) / `image/png` exist; no encoder libraries. |
| mbedTLS, BoringSSL, libsodium | MISS | TLS is OpenSSL (via Battle.net client) + schannel (`secur32.dll`, `ERROR_NETWORK_MODULE_SCHANNEL_HANDSHAKE_FAILURE` `0x343b4b8`). |
| WinHTTP | MISS | HTTP is **libcurl**; sockets are raw winsock (`socket_platform_dependent_winsock…` `0x343d3c0`). |
| Lua | MISS | no Lua anywhere. The 12 raw-byte hits are `Evalua…`/`slEvaluateFeature`. Scripting is **Statescript**. |
| Mono (runtime), Wren, SpiderMonkey, V8 | MISS | `mscoree.dll` is present but no Mono/JS engine strings; the embedded browser is a black box (`BNL_Browser` `0x3615ee0`) with a JSON message bus, no engine name. |
| EasyAntiCheat, BattlEye, Warden, BlizzCon | MISS | no anti-cheat product strings of any kind. `EAC` substring hits are `EACHECKEY…` (SQLite keyword LUT). |
| Denuvo, VMProtect, Themida, ASProtect, Sentinel, Enigma | MISS | also consistent with the section entropies in `00-artifact-facts.md` (`.text` 6.65, `.data` 1.40) — nothing is packed/encrypted-at-rest. |
| Nuitka, Electron, Chromium, CEF | MISS | the embedded browser is not CEF/Chromium/Electron; no `libcef`. |
| AutoIt | MISS | — |
| Qt | MISS | `Qt` substring hits are all chance (`…Qt…` in hex). `Qt5Core.dll` etc. absent. |
| MFC, ATL | MISS | **important correction**: the `MFCreate*` hits (`0x33a7528` `MFCreateAttributes`, `0x33a7540` `MFCreateMediaType`, `0x33a7578` `MFCreateAlignedMemoryBuffer`, `0x33a7650` `MFCreateDXGIDeviceManager`) are **Media Foundation**, not Microsoft Foundation Classes. There is no MFC/ATL runtime. |
| RenderDoc, PIX | MISS | no capture-layer strings; `PIX` hits are `PixelShaderRead` (`0x3499bf0`). Only DXGI/D3D12 debug interfaces are referenced. |
| ETW / TraceLogging | MISS as a log sink | the only ETW-adjacent survivor is `PCLStatsTraceLoggingProvider` (`0x364789a`); no `EventRegister`/`TraceLoggingWrite` strings. Logging is `Assert.log` + `Log-%s.txt` + ImGui log. |
| SDL, GLFW, GLEW, bgfx | MISS | raw Win32 (`TaskDialogIndirect` `0x349b5a8`, `SetupDiGetClassDevsW` `0x3510090`, `SetupDiEnumDeviceInfo` `0x35100a8`). |
| CASC / TACT (Blizzard storage) | **HIT** (added on re-read) | The product name `CASC`/`TACT`/`BLTE` is absent, but the storage *is* named by its own artifacts: `0x3471600` `.build.info` followed by its column names `Branch`, `Build Key`, `CDN Key`, `Install Key`, `CDN Path`, `CDN Hosts`, `CDN Servers`, `Armadillo`, `Last Activated`, `Version`, `KeyRing`, `Product`, `BGDL Key` (`0x3471618`–`0x34716b8`); `0x3474c40` `data.%03d` and `0x3474c30` `%s/data.%03d` (archive naming); `0x3472d00` `CASCRepair.mrk` + `0x3472d10` `RepairCommand`; `0x3474cc8` `section header`, `0x3474cd8` `file header`, `0x3474ce8` `Failed to create index mutex`. This is a **local CASC implementation inside the client**, not only a Battle.net remote API. |
| xxHash, CityHash, MurmurHash, CRC32 | MISS | but see the FNV-1a basis at `0x2f7d228`; the client's own name-hash is 32-bit and its constants are printed as `0x%08X` strings. |

Two more misses worth recording because the *feature* is plainly present:

* **localisation** — no locale codes at all (§2.5).
* **content paths** — no `.dds`/`.wem`/`.blk` anywhere (§2.1).

---

## 4. Self-identifying strings

### 4.1 The exact build

| item | value | source |
|---|---|---|
| Product name (resource) | **`Overwatch`** | `0x4788dbc` (UTF-16, `ProductName`) |
| File description (resource) | `Overwatch Application` | `0x4788c78` |
| Internal / original filename | `Overwatch.exe` | `0x4788cc4`, `0x4788d80`; ASCII `0x3840704` |
| Company (resource) | `Blizzard Entertainment` | `0x4788c20` |
| Copyright (resource) | `Copyright (C) 2026 Blizzard Entertainment` | `0x4788d04` |
| **FileVersion (VS_FIXEDFILEINFO)** | **2.25.0.23432** | 52-byte `VS_FIXEDFILEINFO` signature `0xFEEF04BD` at `0x4788b90`, `dwFileVersionMS=0x00020019`, `LS=0x00005B88` **[observed]** |
| ProductVersion (VS_FIXEDFILEINFO) | 0.0.0.0 (left zero) | same block |
| **Build tree / worker version** | **`2_25_0_1`** | 158 strings under `D:\Madness\production\Worker\2_25_0_1\…` |
| **Link timestamp string** | **`Oct  7 2026 18:35:17`** | `0x3460520` |
| PE `TimeDateStamp` | `0x6AC6F464` = 2026-10-08 01:39:48 UTC | header (consistent with the string, = 18:39 PDT) |
| PDB | **`D:\Madness\production\Worker\2_25_0_1\_Bin\Overwatch.pdb`** | `0x36478d0` |
| Component version near the date | `4,5,0,0` (and `4.5.0` at `0x3460538`, below the 6-char scan floor) | `0x3460540` |
| Module name | `Overwatch_loader.dll` | `0x3842ae0` |

So: **Overwatch 2 client, version 2.25.0.23432, worker 2_25_0_1, built
2026-10-07 18:35 Pacific on the `Madness` build farm.** The only PDB path in
the image is that one line — the build was made with `/DEBUG` but with FPO/PDB
stripping leaving just the module path, so no per-object PDB names leak.

### 4.2 Build-machine layout (verbatim, every distinct root)

| count | root path (verbatim) | machine / owner |
|---:|---|---|
| 158 | `D:\Madness\production\Worker\2_25_0_1` | Blizzard build farm `Madness`; subtree split: `3rdparty` 80, `ProTelemetry` 70, `Tank` 3, `game` 3, `_Generated` 1, `_Bin` 1 **[observed]** |
| 73 | `D:\DEV\Prometheus\3rdPartyArchive\Audiokinetic` | Blizzard dev box, project codename **Prometheus** (Wwise 2022) |
| 35 | `v:\devel\projects\oodle2\core` | Epic/RAD Oodle build machine |
| 34 | `c:\dev2\3rdpartyarchive\enlighten\enlightensdk-3.10.r.0_blizzard` | Blizzard `dev2`, Enlighten SDK 3.10 r.0, **`_blizzard` vendor branch** |
| 31 | `C:\Jenkins\ws\wwise_v2022.1\Wwise` | Audiokinetic Jenkins workspace → exactly Wwise **2022.1** |
| 6 | `d:\code\b\3rdpartyarchive\freetype\harfbuzz-1.3.1` | Blizzard `d:\code\b`, HarfBuzz 1.3.1 |
| 4 | `C:/dvs/p4/build/sw/devrel/libdev/NGX/core/rel_tot/source/…` | **NVIDIA** Perforce (`nvsdk_ngx_d3d11_lib.cpp`, `util-log.cpp`) |
| 1 | `c:\Prometheus\CompiledAssets` | asset build output root |

Examples worth keeping verbatim:

* `0x331d020` `D:\Madness\production\Worker\2_25_0_1\Tank\Render\Enlighten\teEnlightenUpdateManager.cpp` — the engine directory is **`Tank\Render`**.
* `0x35ebb40` `D:\Madness\production\Worker\2_25_0_1\game\BNetCommon\Protobuf\Presence.pb.cc`
* `0x3600540` `D:\Madness\production\Worker\2_25_0_1\ProTelemetry\generated_protos\Common\Tank\Resource\ResourcePackageLoad.pb.cc`
* `0x350f3a0` `C:/dvs/p4/build/sw/devrel/libdev/NGX/core/rel_tot/source/lib/nvsdk_ngx_d3d11_lib.cpp`
* `0x35c1a20` `c:\dev2\3rdpartyarchive\enlighten\enlightensdk-3.10.r.0_blizzard\src\enlightenapi\libsrc\enlighten3\impl\meshsimpatlaschartoutput.…`
* `0x3461730` (the single `_Generated` entry) — `…\2_25_0_1\_Generated\…`

`ProTelemetry\generated_protos\Client\<Area>\<Name>.pb.cc` gives the telemetry
taxonomy: `World`, `Engine`, `Replay`, `UX`, `Store`, `FTUE`, `Network`,
`MatchmakingQueue`, `CustomGameBrowser`, `Common\Tank\Resource` **[observed]**.

### 4.3 Internal codenames that are not the product name

| codename | evidence | meaning |
|---|---|---|
| **Tank** | `…\2_25_0_1\Tank\Render\Enlighten\…` (`0x331d020`), `Common\Tank\Resource\…` (`0x3600540`), types `teVec3`/`teEntityID`/`teConfigVarValue`/`teStructuredDataDateAndTime` (`0x33a2758`–`0x33a3998`), `teStreamingTextureBudget` (`0x333c6af`), `teVRAMOverlay` (`0x335f978`) | **the engine**. The `te` prefix = Tank Engine. |
| **Prometheus** | `D:\DEV\Prometheus\…`, `c:\Prometheus\CompiledAssets` (`0x32861b0`) | the asset/project root codename (Wwise archive + compiled asset output) |
| **Madness** | `D:\Madness\production\Worker\…` | build farm share name |
| **Worker** | `…\production\Worker\2_25_0_1\…` | per-branch build sandbox |
| **Domino** | `dmBody`/`dmWorld`/`dmPolytope` (`0x35ec580`, `0x35eca58`, `0x35ecec8`), `Domino Warning: dmHullBuilder …` (`0x35ed510`–`0x35ed628`), `bcAABB`/`bcMtx44`/`bcPQTransform` (`0x35ed1d8`, `0x35ec2f8`, `0x35ec2d8`) | **physics/collision engine** (`dm` = Domino, `bc` = base/core math) |
| **Statescript** | `Unknown Statescript Event` (`0x3234a58`) | the scripting VM |
| **Jam** | `teJamServerMonitor`/`teJamDirectoryLink`/`teJamControllerLink` (`0x32b8e98`–`0x32b8ff8`), `Unhandled JamMessage, unable to dispatch` (`0x2f87530`) | the IPC/message bus |
| **BNL** | `BNL_Voice` (`0x2f80eb0`), `BNL_Scene`/`BNL_Checkout`/`BNL_Browser` (`0x3612238`, `0x3611bd0`, `0x3615ee0`) | the embedded browser/UI shell layer |
| **pm_ / prism / libxell** | `pm_dx11::`/`pm_dx12::`/`pm_dxgi::`, `prism/libxell.dll` (`0x331edb0`), `libxell.dll` (`0x3496588`) | rendering device abstraction (`pm` = platform manager) and the xell helper library |
| **bc / bgs** | `bcOsVersion` (`0x349ad50`), `bgs/low/pb/client/*.proto` (`0x3440c38`) | Battle.net common / BGS client protocol |

`Prometheus`, `Tank`, `Domino`, `Madness`, `Jam`, `BNL`, `prism`, `libxell` are
all observed strings; the *meanings* above are inferred from where they sit.

### 4.4 Version-shaped strings

Real product versions found: `2.25.0.23432` (resource), `2_25_0_1` (paths),
`4.5.0` (`0x3460538`), `9.29.952.3111` (FXC banner), `5.27.3.34003` /
`8142f3f6` (`0x33a6470` — Wwise SDK version + build hash),
`harfbuzz-1.3.1`, `enlightensdk-3.10.r.0_blizzard`, `libcurl/7.52.1`,
`inflate 1.3`, `Mozilla/…`-style UA absent, `SimpleCheckout/5.3.0/`
(`0x3611b38`), `voice_client/4.0.9` (`0x33a6dd0`),
`VisualStudio/14.0` (UTF-16 `0x3614f20` → the toolset is **MSVC 19.0x / VS2015
generation**), `DolbyAtmosPlugin_v114`.

No changelist number (`CL 1234567`) appears anywhere; the build is identified
only by version + timestamp + PDB path. **[observed]**

---

## 5. Identifier mining — the 300 most interesting engine identifiers

Selection: pure identifiers with ≥2 words or ≥12 chars (3,705 candidates), theme
tagged by keyword, then ranked by specificity; third-party prefixes (`oo2`,
`Ak`, `hb_`, `sqlite`, `_INTC_`, `NVSDK`) are de-prioritised because they are
covered in §3. 300 total, `e_ident.json` holds 120 per theme. **The single most
valuable block in the whole image is at `0x35ec2d8`–`0x35eceb8`: the Domino
physics type/field name table, dumped in full in §5.13.**

### 5.1 Collision / rigid-body / physics — **Domino** (the goldmine)

The names are a complete, ordered description of the physics object model. What
it says about the subsystem, in the engine's own words: bodies carry
`linearVelocity`/`angularVelocity`/`invMass`/`gravityScale`, fixtures carry
`density`/`friction`/`restitution`/`rollingResistance`, the world keeps separate
stores per shape family (`m_spheres`, `m_capsules`, `m_polytopes`), broadphase
is a dynamic AABB tree, narrowphase is GJK+SAT with a cached simplex
(`dmGJKCache`, `dmSATCache`), contact resolution uses a manifold with four
impulse kinds (`normalImpulse`, `tangentImpulse`, `rollingImpulse`,
`twistImpulse`) and **soft contacts** (`softContactFrequencyHz`,
`softContactDampingRatio`) — i.e. a damped-spring contact model, not the usual
hard-constraint LCP. There is an explicit `characterMover` and `characterPush`,
and a `massStabilizationScale` field, so character-vs-world movement is a
dedicated solver path.

| RVA | identifier |
|---|---|
| `0x35ec580` | `dmBody` |
| `0x35ec360` | `linearVelocity` |
| `0x35ec370` | `angularVelocity` |
| `0x35ec3e0` | `invMass` |
| `0x35ec3e8` | `gravityScale` |
| `0x35ec3f8` | `linearDamping` |
| `0x35ec408` | `angularDamping` |
| `0x35ec418` | `inertiaScale` |
| `0x35ec470` | `massStabilizationScale` |
| `0x35ec520` | `useContinuous` |
| `0x35ec530` | `isBullet` |
| `0x35ec558` | `allowFastRotation` |
| `0x35ec570` | `characterMover` |
| `0x35ec7e0` | `characterPush` |
| `0x35ec4b8` | `toiCount` |
| `0x35ec968` | `m_gravity` |
| `0x35ec958` | `m_inv_dt0` |
| `0x35eca30` | `m_useWarmStarting` |
| `0x35eca48` | `m_useContinuous` |
| `0x35eca20` | `m_useSleep` |

### 5.2 Shapes, broadphase, contacts

| RVA | identifier |
|---|---|
| `0x35ec9a8` / `0x35ec9b8` / `0x35ec9c8` | `m_spheres` / `m_capsules` / `m_polytopes` |
| `0x35ec978` | `m_broadPhase` |
| `0x35ed1e8` | `dmBroadPhase` |
| `0x35ec930` / `0x35ec8e0` | `dmDynamicTree` / `dmDynamicTree::Node` |
| `0x35ed1d8` | `bcAABB` |
| `0x35ecd38` / `0x35ecd58` / `0x35ecd28` | `dmSphere` / `dmCapsule` / `m_radius` |
| `0x35ecec8` | `dmPolytope` |
| `0x35ece40` / `0x35ece50` / `0x35ece60` | `m_planes` / `m_faceSubEdges` / `m_subEdges` |
| `0x35ece10` / `0x35ecdf0` | `dmSubEdge` / `twinOffset` |
| `0x35ed348` / `0x35ed368` | `dmGJKCache` / `dmSATCache` |
| `0x35ed398` | `dmConvexContact` |
| `0x35ecbf8` / `0x35ecb90` | `dmManifold` / `dmManifoldPoint` |
| `0x35ecb68` / `0x35ecba8` / `0x35ecbb8` / `0x35ecbc8` | `normalImpulse` / `tangentImpulse` / `rollingImpulse` / `twistImpulse` |
| `0x35ecc78` / `0x35ecc28` | `dmContact` / `dmContact::Edge` |
| `0x35ec7f0` / `0x35ec808` | `softContactFrequencyHz` / `softContactDampingRatio` |
| `0x35ec730` / `0x35ec740` / `0x35ec750` | `friction` / `restitution` / `rollingResistance` |
| `0x35ec680` / `0x35ec690` / `0x35ec6a0` | `categoryBits` / `includeMask` / `groupIndex` |
| `0x35ec870` / `0x35ec7d0` | `isSensor` / `aabbMargin` |
| `0x35ec488` / `0x35ec498` / `0x35ec428` | `islandStamp` / `awakeIndex` / `sleepTime` |

Solver diagnostics (in the client's own words, verbatim):
`0x35ed3e0` `Not enough vertices to form simplex volume: %d < %d`;
`0x35ed420` `CreateInitialSimplex failed: points are coincident in 2-simplex -  %g < %g`;
`0x35ed470` `… coplanar in 3-simplex …`; `0x35ed4c0` `… coplanar in 4-simplex …`;
`0x35ed510`–`0x35ed628` five `Domino Warning: dmHullBuilder …` messages.

### 5.3 Camera — **thin, and that is the finding**

Only 18 strings match camera-ish keywords and **not one is a camera-controller
field** (`pitch`, `yaw`, `fov`, `viewmodel`, `thirdperson` all absent as
identifiers). The camera is evidently not described by introspection strings.
Everything camera-adjacent that does exist is post-process/upscaler plumbing:

| RVA | identifier |
|---|---|
| `0x3356918` / `0x3356888` | `MotionVectorsReflection` / `MotionVectors3D` |
| `0x350f0e0` | `FrameInterpolation` |
| `0x350f0b8` | `ImageSignalProcessing` |
| `0x35e3590` | `_INTC_D3D12_INT_RSSetViewports` |
| `0x349a220` | `NvAPI_Status` |
| `0x3616798` | `show_native_scrollbar` (browser UI, not 3-D camera) |
| `0x33a5670` | `SCREEN_READER` |

Practical reading: camera state (position, angles, projection) must be recovered
from code at the `Render`/`Camera` update sites, not from name strings.
**[inferred]**

### 5.4 Render device (`pm_dx11` / `pm_dx12` / `pm_dxgi`)

The renderer is a hand-written abstraction with **two complete backends and a
shared DXGI layer**; binding is by explicit descriptor heaps and ring-buffer
command lists, plus first-class memory-budget accounting. That is a D3D12-shaped
design that was back-ported to D3D11 (`CreateBufferView`,
`CreateRootSignature`, `CreateRWBufferView` exist in `pm_dx11::` too).

| RVA | identifier |
|---|---|
| `0x3492c70` | `pm_dx12::Device::Init` |
| `0x3492e58` | `pm_dx12::Device::CreateBuffer` |
| `0x3492ec0` | `pm_dx12::Device::CreateConstantBufferView` |
| `0x3493198` | `pm_dx12::Device::CreateRootSignature` |
| `0x3493220` | `pm_dx12::Device::CreateRWTextureView` |
| `0x34932c0` | `pm_dx12::Device::CreateTexture` |
| `0x3493390` | `pm_dx12::Device::CreateTextureFromResource` |
| `0x3493e68` / `0x3498168` | `pm_dx12::Device::RegisterMemoryBudgetChangeNotification` (and `pm_dx11::`) |
| `0x34941e8` | `pm_dx12::Device::SerializeVersionedRootSignature` |
| `0x3498a70` | `pm_dx12::BundleCmdList::AliasCommandBuffer` |
| `0x3492b77` | `QDescriptorMemoryStreamPage` |
| `0x3492bb0` | `DescriptorHeapRingBuffer::AllocatePage` |
| `0x3492bd8` | `BundleDescriptorStorage` |
| `0x348c1a0` | `pm_dxgi::Instance::Init` |
| `0x348c3c0` | `pm_dxgi::Instance::InitSwapChain` |
| `0x348c490` | `pm_dxgi::Instance::SetVideoMemoryReservation` |
| `0x348c8e0` | `pm_dxgi::Instance::DeferredStreamlineSetup` |
| `0x35e3590` | `_INTC_D3D12_INT_RSSetViewports` |

Resource-state names used by the hazard tracker:
`0x3499bf0` `PixelShaderRead`, `0x3499c00` `PixelShaderDepthRead`,
`0x3499c18` `NonPixelShaderRead`, `0x3499c48` `AnyShaderRead`,
`0x3499ca0` `ShaderReadWrite`, `0x3499cb0` `ShaderReadWriteNoDecompression`,
`0x3499df8` `StreamOut`.

### 5.5 Render features / assets / streaming

| RVA | identifier |
|---|---|
| `0x333c6af` | `teStreamingTextureBudgt LOD Recency pool` (note the truncated `Budgt` — the compiler's string is itself truncated) |
| `0x335f978` / `0x335f9f8` | `teVRAMOverlay.VRAMTable` / `teVRAMOverlay.RTHeapUsedTable` |
| `0x36100a0` | `virtual_addressing` |
| `0x33566d0` | `ExposureTexture` |
| `0x33568a8` | `AnimatedTextureMask` |
| `0x3355628` | `LinearSampler` |
| `0x3499348` | `BC5_RGUnorm` |
| `0x1ed5686` | `FT=ATI1t:=DXT1t-=ATI2t =DXT3t` (`.text`) |
| `0x333b86f` | `-Shader Creation Job` |
| `0x3493268` | `Invalid Shader Version: %u` |
| `0x36102e0` / `0x36102f8` | `Diffuse GI volumes` / `Diffuse GI volumes with scaling` |
| `0x36102c0` | `Water placement infinite edge` |
| `0x331cab0` | `ContentStackImages` |
| `0x3474c50` / `0x3474c78` | `free_space_cache.bytes_reallocated` / `…bytes_unused` |
| `0x3474c40` | `data.%03d` |
| `0x3474cc8` / `0x3474cd8` | `section header` / `file header` |
| `0x3471600` | `.build.info` |
| `0x3472d00` | `CASCRepair.mrk` |
| `0x3472040` | `build_update\|build_key=%s\|missing_bytes=%llu\|…\|patch_applied=%u\|patch_failed=%u\|` |

### 5.6 Entity / component / structured data (Tank reflection types)

`te*` is the engine's reflected type namespace, and the field names are the
serialisation keys — that is exactly what a re-implementation needs to match.

| RVA | identifier |
|---|---|
| `0x33a2758` / `0x33a2928` / `0x33a2af8` | `teVec2` / `teVec3` / `teVec3A` (A = 16-byte aligned) |
| `0x33a2cc8` / `0x33a2e98` | `teVec4` / `teMtx43A` |
| `0x33a3070` | `teQuat` |
| `0x33a31e0` / `0x33a3358` | `teColorRGB` / `teColorRGBA` |
| `0x33a35f0` | `teUUID` |
| `0x33a37c0` | `teEntityID` |
| `0x33a3998` | `teStructuredDataDateAndTime` |
| `0x33a3ee0` | `TrackedData` |
| `0x33a10bf` / `0x33a10e8` | `-teStructuredData` / `MirrorData` |
| `0x327f6f0` / `0x327f758` | `teConfigVarValue s_stringPool leak start` / `… s_arrayPool leak start` |
| `0x32b8e98` / `0x32b8f48` / `0x32b8ff8` | `teJamServerMonitor` / `teJamDirectoryLink` / `teJamControllerLink` |
| `0x335f978` | `teVRAMOverlay.VRAMTable` |
| `0x33761c8` | `teamColorGUID` |
| `0x331d390` | `teScreenShot pool` |
| `0x349a1f8` / `0x349a1e8` | `bcResult` / `AGSReturnCode` |

The `teMtx43A` name is worth flagging: a **4×3** matrix (row-major, 3 rows of 4
or 4 rows of 3) plus a 16-byte alignment qualifier means the engine's transform
convention differs from a textbook `float4x4` — any port must match the layout
exactly or every camera/instance transform will be transposed. **[inferred]**

### 5.7 Sound (Wwise usage pattern, not Wwise internals)

The client uses Wwise's **spatial audio** package with geometry, not just
playback: `AK::SpatialAudio::ListenerRayCasting` and
`AK::SpatialAudio::PortalRayCasting` imply occluded/ported propagation through
level geometry, driven from client geometry via `AkSoundGeometry::SetGeometry`.

| RVA | identifier |
|---|---|
| `0x3526ed0` | `CAkAudioMgr::PerformPrologue` |
| `0x3525af0` | `AkPerf::PostPipelineStats` |
| `0x3525b38` | `AkJobMgr::WorkerFunction` |
| `0x3525b78` / `0x3525b98` / `0x3525bb8` | `AK::SpatialAudio::Update` / `Dispatch` / `End` |
| `0x3525bf8` / `0x3525c98` | `AK::SpatialAudio::ListenerRayCasting` / `PortalRayCasting` |
| `0x3525de8` | `AkAcousticRoom::PropagateSound` |
| `0x3525e08` / `0x3525e28` | `AkSoundGeometry::SetGeometry` / `SetGeometryInstance` |
| `0x35252f8` | `SetBusConfig` |
| `0x3525030` | `PostTrigger` |
| `0x3525078` | `SetActiveControllers` |
| `0x3525368` | `MuteBackgroundMusic` |
| `0x3528d80` | `CAkLEngine::ReleaseBuffersAndFeedbackAsync` |
| `0x33a0480` / `0x33a0470` | `Master Audio Bus` / `Non_Spatial` |
| `0x33a0568` | `Communication` (a bus name) |
| `0x3511110` | `Soundbanks have been generated with convolution reverb parameters that do not match sound engine runtime conditions…` |

### 5.8 Replication / session / network

The client's own game-traffic naming survives only as **script-bound class
methods** (`*_C::`) and event names. `ClientLobbyMessageSystem_C` +
`NetworkEventSystem_C` + `LobbySystem_C` imply the triad
lobby→session→event-dispatch; `gameruleset.gameoptions.*` is a replicated
state-machine event family (sent/validated/dropped/totalsent), i.e. the client
*reports* rule-set option deltas rather than owning them.

| RVA | identifier |
|---|---|
| `0x2f87e28` / `0x2f87e58` / `0x2f87e90` | `NetworkEventSystem_C::DisconnectFromInstance` / `__HandleConnectEvent` / `__Disconnected` |
| `0x2f85e90` / `0x2f85ec0` | `LobbySystem_C::LobbyConnectHelloErrorHandler` / `LobbyDisconnectClientHandler` |
| `0x2f874f8` | `ClientLobbyMessageSystem_C::__LobbyServerConnectionUp` |
| `0x2f87530` | `Unhandled JamMessage, unable to dispatch` |
| `0x35ed9ff` / `0x35eda20` | `;gameruleset.gameoptions.sent` / `gameruleset.gameoptions.validated` |
| `0x35eda48` / `0x35eda68` | `gameruleset.gameoptions.dropped` / `…totalsent` |
| `0x2f89268` / `0x2f89278` / `0x2f89288` | `chunked` / `fastforward` / `commandframe` (replay playback modes) |
| `0x2f893f8` | `Found preferred viewtarget %s: %s` (spectator/replay camera) |
| `0x343c9c0` / `0x343ca78` | `rpc_connection_status_queue_not_empty` / `rpc_metering_queue_memory_used_negative` |
| `0x32b98f8` / `0x32b9980` / `0x32b9a60` | `circuitbreaker.state_change` / `circuitbreaker.voucher_issue` / `circuitbreaker.voucher_report` |
| `0x2f84d78` / `0x2f84d88` / `0x2f84da8` | `bnet_dbid` / `title_id` / `unique_id` |
| `0x343d488` / `0x343d4c8` / `0x343d508` | `BGSNetAddressFamilyToWinsock` / `BGSNetSocketTypeToWinsock` / `BGSNetProtocolTypeToWinsock` |
| `0x3441ab8` | `bgs/low/pb/client/rpc_config.proto` |
| `0x32b95a8` | `AWS4-HMAC-SHA256` |

### 5.9 UI (ImGui + embedded JS browser)

| RVA | identifier |
|---|---|
| `0x3290500` / `0x3290510` | `imgui.ini` / `imgui_log.txt` |
| `0x32905a8` / `0x32905b8` / `0x32905c8` | `##Background` / `##Foreground` / `Debug##Default` |
| `0x32908e8` / `0x3290938` / `0x3290948` | `ID=0x%08X%n` / ` Size=%i,%i%n` / ` SizeRef=%i,%i%n` |
| `0x3294888` | `ProggyClean.ttf, %dpx` |
| `0x331d3e0` | `ImGui Platform` |
| `0x3612238` / `0x3610fe8` | `BNL_Scene` / `BNL_Scene_Checkout` |
| `0x3615ee0` | `BNL_Browser` |
| `0x3611ca0` / `0x3611cf8` / `0x3611d10` | `windowResizeRequested` / `purchaseSubmitted` / `purchaseError` |
| `0x3616758` / `0x3616798` | `enable_javascript_console` / `show_native_scrollbar` |
| `0x3616438` | `missing optional 'onJavascriptDialog' callback` |
| `0x3616c20` / `0x3616c70` / `0x3616cb8` | `Received browser register javascript function with missing fields.` / `… variable …` / `Received call javascript callback with missing fields.` |
| `0x3611b38` | `SimpleCheckout/5.3.0/` (the web UI version string) |
| `0x33a5670` | `SCREEN_READER` |

### 5.10 Debug / console / diagnostics

| RVA | identifier |
|---|---|
| `0x328b6d8` | `Assert.log` |
| `0x3045d80` | `Log-%s.txt` |
| `0x328c898` | `consolecommandconfig` |
| `0x36167d0` | `remote_debug_port` |
| `0x35ec880` / `0x35ec4c8` | `clientDebugDraw` / `debugBin` (Domino debug serialisation) |
| `0x3460b78` | `is_debug` |
| `0x327f6f0` | `teConfigVarValue s_stringPool leak start` |
| `0x2f8bbd8` | `Cheat Command` |
| `0x364789a` | `PCLStatsTraceLoggingProvider` |
| `0x32b9308` | `statsd` |
| `0x32b8d60` | `LIUNT.IME` (IME probing: `SOGOUPY.IME` `0x32b8d70`, `SOGOUWB.IME` `0x32b8d80`) |
| `0x35c03b0` | `%s - version number of probeset data does not match run-time` |

### 5.11 Movement — what the movement sub-system actually exposes

Filtering the movement keyword set leaves only Domino fields plus one
character-controller knob in the spectral audio code
(`0x3562380` `a_release_accel_coeff`, unrelated). **All movement identifiers are
Domino identifiers** (§5.1): there is no separate "player movement" name table.
That is a strong statement about the engine: locomotion is expressed as a
physics body + `characterMover` + game-layer input, not as a bespoke
`MoveState`/`AirControl` vocabulary visible to reflection.

### 5.12 Weapon / ability — and why the group is empty

The keyword pass produced 22 "weapon" and 117 "ability" strings; **every one is
a false positive** (`Data.5.27.3…`, `DiacriticalAcute`, `AllocateBuffer`,
`Preload`, `isBullet`, `navbarReload`). Verbatim, the *only* gameplay-adjacent
strings in the image are:

| RVA | text | what it really is |
|---|---|---|
| `0x3234a58` | `Unknown Statescript Event` | Statescript VM error |
| `0x3207a28` | `Damage Zone` | a debug-draw / tool label |
| `0x3148b68` | `talentAndPerkCollections` | telemetry proto field |
| `0x2f8d490` | `ability` | patch-note CMS field (`hero_update` `0x2f8d460`, `map_update` `0x2f8d470`, `ability_name` `0x2f8d658`, `hero_name` `0x2f8d5c0`) |
| `0x2f85f20` | `…use player.clearChronicLeaverPenalty` | script console help text |

Conclusion: **hero/weapon/ability data is content, resolved through CASC and
the protobuf gameplay messages — it is not in the executable.** For the port
this means weapon/ability behaviour must be read from code (Vtables, the
Statescript event set, HUD visibility flags), never from strings. **[inferred]**

### 5.13 Full annex — the Domino name table (`0x35ec2d8`–`0x35eceb8`)

Verbatim, in file order (this is the complete run of identifier strings in that
window):

`bcPQTransform` `0x35ec2d8`, `bcMtx44` `0x35ec2f8`, `center` `0x35ec300`,
`quaternion` `0x35ec308`, `localCenter` `0x35ec318`, `center0` `0x35ec328`,
`quaternion0` `0x35ec330`, `alpha0` `0x35ec33c`, `dmSweep` `0x35ec348`,
`transform` `0x35ec350`, `linearVelocity` `0x35ec360`, `angularVelocity`
`0x35ec370`, `torque` `0x35ec39c`, `fixtureList` `0x35ec3a8`, `fixtureCount`
`0x35ec3b8`, `jointListKey` `0x35ec3c8`, `invMass` `0x35ec3e0`, `gravityScale`
`0x35ec3e8`, `linearDamping` `0x35ec3f8`, `angularDamping` `0x35ec408`,
`inertiaScale` `0x35ec418`, `sleepTime` `0x35ec428`, `minRadius` `0x35ec438`,
`maxRadius` `0x35ec448`, `approximateRadius` `0x35ec458`,
`massStabilizationScale` `0x35ec470`, `islandStamp` `0x35ec488`, `awakeIndex`
`0x35ec498`, `revision` `0x35ec4a8`, `toiCount` `0x35ec4b8`, `debugBin`
`0x35ec4c8`, `bodyType` `0x35ec4d8`, `enableSleeping` `0x35ec4e8`, `isAwake`
`0x35ec4f8`, `isEnabled` `0x35ec500`, `isStabilized` `0x35ec510`,
`useContinuous` `0x35ec520`, `isBullet` `0x35ec530`, `isSubset` `0x35ec540`,
`isFast` `0x35ec54c`, `allowFastRotation` `0x35ec558`, `characterMover`
`0x35ec570`, `dmBody` `0x35ec580`, `categoryBits` `0x35ec680`, `includeMask`
`0x35ec690`, `groupIndex` `0x35ec6a0`, `dmFilter` `0x35ec6b0`, `shapeIndex`
`0x35ec6c8`, `userData` `0x35ec6d8`, `contactListKey` `0x35ec6e8`,
`contactCount` `0x35ec6f8`, `ownerIndex` `0x35ec708`, `ownerNext` `0x35ec718`,
`density` `0x35ec728`, `friction` `0x35ec730`, `restitution` `0x35ec740`,
`rollingResistance` `0x35ec750`, `impulseFactor` `0x35ec768`, `explosionFactor`
`0x35ec778`, `explosionLiftFactor` `0x35ec788`, `windFactor` `0x35ec7a0`,
`dragFactor` `0x35ec7b0`, `liftFactor` `0x35ec7c0`, `aabbMargin` `0x35ec7d0`,
`characterPush` `0x35ec7e0`, `softContactFrequencyHz` `0x35ec7f0`,
`softContactDampingRatio` `0x35ec808`, `filter` `0x35ec820`, `proxyId`
`0x35ec828`, `materialId` `0x35ec830`, `gameFlags` `0x35ec840`, `boneIndex`
`0x35ec850`, `ownerType` `0x35ec860`, `isSensor` `0x35ec870`, `clientDebugDraw`
`0x35ec880`, `dmFixture` `0x35ec890`, `?child1` `0x35ec8cf`, `child2`
`0x35ec8d8`, `dmDynamicTree::Node` `0x35ec8e0`, `capacity` `0x35ec900`,
`freeList` `0x35ec910`, `proxyCount` `0x35ec920`, `dmDynamicTree` `0x35ec930`,
`m_index` `0x35ec950`, `m_inv_dt0` `0x35ec958`, `m_gravity` `0x35ec968`,
`m_broadPhase` `0x35ec978`, `m_bodies` `0x35ec988`, `m_fixtures` `0x35ec998`,
`m_spheres` `0x35ec9a8`, `m_capsules` `0x35ec9b8`, `m_polytopes` `0x35ec9c8`,
`m_contacts` `0x35ec9d8`, `m_convexContacts` `0x35ec9e8`, `m_awakeBodies`
`0x35eca00`, `m_awakeContacts` `0x35eca10`, `m_useSleep` `0x35eca20`,
`m_useWarmStarting` `0x35eca30`, `m_useContinuous` `0x35eca48`, `dmWorld` `0x35eca58`, `?point` `0x35ecb4f`, `separation` `0x35ecb58`,
`normalImpulse` `0x35ecb68`, `materialA` `0x35ecb78`, `dmManifoldPoint`
`0x35ecb90`, `points` `0x35ecba0`, `tangentImpulse` `0x35ecba8`,
`rollingImpulse` `0x35ecbb8`, `twistImpulse` `0x35ecbc8`, `materialIdB`
`0x35ecbd8`, `pointCount` `0x35ecbe8`, `dmManifold` `0x35ecbf8`,
`fixtureIndex` `0x35ecc08`, `prevKey` `0x35ecc18`, `nextKey` `0x35ecc20`,
`dmContact::Edge` `0x35ecc28`, `manifolds` `0x35ecc40`, `subIndex`
`0x35ecc50`, `isSolid` `0x35ecc60`, `isTouching` `0x35ecc68`, `dmContact`
`0x35ecc78`, `m_radius` `0x35ecd28`, `dmSphere` `0x35ecd38`, `dmCapsule`
`0x35ecd58`, `twinOffset` `0x35ecdf0`, `dmSubEdge` `0x35ece10`, `m_centroid`
`0x35ece20`, `m_vertices` `0x35ece30`, `m_planes` `0x35ece40`,
`m_faceSubEdges` `0x35ece50`, `m_subEdges` `0x35ece60`, `m_vertexCount`
`0x35ece70`, `m_faceCount` `0x35ece80`, `m_subEdgeCount` `0x35ece90`,
`m_volume` `0x35ecea0`, `m_area` `0x35eceac`, `m_lengthScale` `0x35eceb8`.

Then the broadphase / narrowphase cache block: `;$type` `0x35ed1af`,
`uint16` `0x35ed1d0`, `bcAABB` `0x35ed1d8`, `dmBroadPhase` `0x35ed1e8`,
`metric` `0x35ed330`, `dmGJKCache` `0x35ed348`, `indexA` `0x35ed354`,
`indexB` `0x35ed35c`, `dmSATCache` `0x35ed368`, `gjkCache` `0x35ed378`,
`satCache` `0x35ed388`, `dmConvexContact` `0x35ed398`.

---

## 6. Anomalies

### 6.1 UTF-16 "strings" outside `.rdata` are false positives — do not trust the raw count

Per-64 KB band, UTF-16 run count vs NUL-terminated count
**[observed]**:

| band | UTF-16 runs | NUL-terminated | verdict |
|---|---:|---:|---|
| `0x3450000` | 201 | **1** | noise (zero-padded numeric tables) |
| `0x3500000` | 184 | 47 | mixed: Wwise/NGX wide literals + noise |
| `0x34b0000` | 124 | **124** | genuine wide-char region (Oodle error strings) |
| `0x35d0000` | 85 | 6 | mostly noise |
| `0x34a0000` | 56 | 51 | genuine (bcrypt/Win32 API wide names) |
| `0x32c0000`–`0x32f0000` | 181 total | **0** | pure false positives |
| `0x34e0000` | 50 | 35 | genuine HarfBuzz wide asserts |
| `0x3ab0000` (`.data`) | 49 | 0 | font-licence UTF-16 tail + noise |

Byte evidence for `0x32c0000`: `00 51 00 01 00 00 80 61 00 00 80 81 01 00 80 11 …`
— a table of 16-bit values that mostly have a zero high byte. A naive
`(char)\0` regex reports 45 "UTF-16 strings" in that band; a human sees none.
**Any claim of "wide-character text" in this image must pass the
NUL-termination test.**

The 124/124 band at `0x34b0000` is the real thing: Oodle's error strings are
compiled as wide literals (`OODLE ERROR : Legacy LZ VTable not installed` etc.
appear in both encodings — the ASCII copy at `0x34b50f0`, the wide at
`0x34b5568`-era).

### 6.2 Clusters with no NUL termination (likely encoded/compressed blobs)

Bands ranked by *non*-NUL-terminated ASCII runs **[observed]**:

| band | non-NUL runs | NUL runs | interpretation |
|---|---:|---:|---|
| `0x3570000` | 892 | 4 | Wwise DSP coefficient/float tables (SIMD constants) |
| `0x3440000` | 656 | 470 | `.pb.cc` descriptor blobs interleaved with filenames |
| `0x3ad0000` | 588 | 3 | `.data` — numeric tables |
| `0x3430000` | 500 | 743 | BGS error-enum tables (interleaved) |
| `0x3560000` | 468 | 124 | Wwise QMF synthesis scratch names inside float tables |
| `0x1610000`, `0xd6000`, `0x2110000`, `0x2540000`, `0x5c000`, `0x2730000` | 330, 330, 309, 267, 251, 246 | 0–1 | `.text` — instruction bytes, not data |

Two specific non-terminated printables demand explanation, and both are in
`.rdata` right next to the ImGui block at `0x3290500`:

**(a) `0x3290e00`, 11,980 bytes, 85 distinct printable characters, no NUL.**

```
7])#######hV0qs'/###[),##/l:$#Q6>##5[n42>c-TH`->>#/e>11NNV=Bv(*:.F?uu#(gRU.o0XGH`$vhLG1hxt9?W`#,
5LsCp#-i>.r$<$6pD>Lb';9Crc6tgXmKVeU2cD4Eo3R/2*>]b(MC;$jPfY.;h^`IWM9<Lh2TlS+f-s$o6Q<BWH`YiU.xfLq$N;
$0iR/GX:U(jcW2p/W*q?-qmnUCI;jHSAiFWM.R*kU@C=GH?a9wp8f$e.-4^Qg1)Q-GL(lf(r/7GrRgwV%MS=C#`8ND>Qo#t'X#(v#Y9w0#"
```

Immediately preceded by `%.*s` (`0x3290dd0` — only 4 bytes, below the scan floor) and float bit patterns (`.eB`,
`@\x9cE`, `\xe0\xff\xff\xef` = -3.6e19, `\xe0\xbf` = -0.5) — i.e. it sits in the
constant pool of the code that owns it. Reading: an **encoded/compressed
asset embedded as a printable run** (high 85-symbol alphabet, no spaces, no
NUL). It is either a font/atlas blob or a base-85-like packing of one; it is
**not** text. **[observed + inferred]**

**(b) `0x3293cd0`, 2,916 bytes, alphabet is exactly `{space, X, -, .}`.**

```
..-         -XXXXXXX-    X    -           X           -XXXXXXX          -          XXXXXXX-     XX          ..
-         -X.....X-   X.X   -          X.X          -X.....X          -          X.....X-    X..X         ---
-         -XXX.XXX-  X...X  -         X...X  -X....X           -           X....X-    X..X         X           -
  X.X  - X.....X -        X.....X        -X...X            -            X...X-    X
```

This is a **glyph/bitmap table serialised as ASCII art** (each glyph drawn with
`X` on a grid of `-`/`.` separators) — most likely the debug/console font or the
`screenshot`/`fallback` glyph set. It is the only place in the image where
"strings" encode a picture. **[observed + inferred]**

**(c) `0x34f0d70`, 552 bytes, syllable-like but not plaintext:**

```
yyyZntaLkerGlryCnmrArbeHbarAcrySaahTaveDgneBuruGrjuGayrOlmaTuleTadnKmylMhniSiahTooaLtbiTrmyMroeGgna
HihtErehCsnaCmagOrnuRrmhKgnoMariHanaKopoBinaHiiiYlatIhtoGtrsDhniZglgTonaHdhuBbgaTbmiLelaTbniLragUwahS…
```

Structure is clearly word-like (recurring consonant clusters, capital first
letters, groups of 4–5). ROT13 yields no plaintext (`lllMagnYxreTyelPazeNeor…`),
so if it is obfuscated it is not by a rotation. Most plausible reading: a
**name-syllable table for generated player/bot names**, stored permuted so that
a raw `strings` dump does not read as English. **[inferred]** It is the only
552-byte blob of its kind; freetype's glyph-name tables sit at `0x34d2xxx` and
read normally (`periodcentered`, `Tcommaaccent`), so this is not a font table.

### 6.3 Precomputed name hashes (`0x%08X` literal table)

**130 distinct** strings match `^0x[0-9A-F]{8}$`, all in `.rdata`, e.g.
`0x2f7d1a0` `0x0BAAB93F`, `0x2f7d200` `0xD47CD445`, `0x2f83e30` `0x8D745F45`,
`0x2f83ea0` `0x79FBF111`, `0x2f83f08` `0xD966DDA5`, `0x2f87ec0` `0xE8F0EDBB`,
`0x2f88090` `0xCB84D848`, `0x2f88100` `0x13105E51`. They are printed as
diagnostic text (`0x2f840d8` `0x%016llX`, `0x2f8a6b8` `(0x%016llX) %s`,
`0x2f85100` `0x%x:%s`).

The basis constant sits in the same region: **`0x2f7d228` `0x811C9DC5`** — the
FNV-1a 32-bit offset basis. Combined with `0x22FDB…`-style constants this is
compatibly an FNV-1a 32 name-hash table for class/event/asset names; the `%08X`
strings are the *pre-computed values* of names whose text is not in the image.
For a re-implementation this is important: **some identifiers are only
recoverable as hashes, so the hash function must be reproduced exactly to match
them.** **[inferred, and worth an hour of confirmation at the call sites]**

### 6.4 Long hex/base64-looking runs (all legitimate tables)

Offsets below are **raw byte-run offsets** from the `[A-Za-z0-9+/]{80,}` and
`[0-9A-Fa-f]{80,}` scans of the whole file, so some fall *inside* a longer
printable run rather than at a string-table entry.

| RVA (byte offset) | len | content | verdict |
|---|---:|---|---|
| `0x349b300`, `0x349b6b0`, `0x349df40`, `0x3ac6cf0`, `0x2f86ee0`, `0x346b1f0` | 200 each | `000102…9899` | two-digit decimal table (itoa) |
| `0x3449cc0` | 64 | `ABC…xyz0-9+/` | base64 alphabet |
| `0x349afc0`, `0x349b5e0` | 36 | `0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ` / lowercase | base-36 alphabet |
| `0x34a2070` | 64 | `0123456789ABC…xyz+/` | base64 alphabet (bcrypt region) |
| `0x22fdb1e` | 173 | `5555…` | `.text` SIMD splat constant |
| `0x2e21743` | 136 | `KKKK…` | `.text` SIMD splat |
| `0x3a24117`, `0x3a241e3` | 203, 191 | `++++…` | `.data` — rule-of-dashes / separator fill |
| `0x34fcf1f`, `0x34fd0f0`, `0x34fddf0`, `0x34fdef0` | 117–255 | `4444…`, `JJJJ…` | font `hdmx`/kerning tables |
| `0x35357bd`, `0x3536dab`, `0x35374c1`, `0x353bbe3` | 80–241 | `UUUU…`, `DDDD…` | Wwise sample-format tables |
| `0x345015f` | 129 | `abccccccccdeefghijklmnopqrstuvwxrstuvwx…` | a scrambled 32-symbol substitution table |

No genuine base64 payload (no `-----BEGIN `, no 76-column wrapped blocks, no
PEM) exists in the image; the certificate table at `0x3ea1400` is raw DER, so its
base64 form never appears.

### 6.5 Other oddities worth one line each

* `0x3295da0` `IMELM.DLL` and `0x32b8d60` `LIUNT.IME`, `0x32b8d70` `SOGOUPY.IME`,
  `0x32b8d80` `SOGOUWB.IME` — the client probes Chinese IME DLLs by name.
* `0x328c3c0` `PicFace64.dll` — a face-recognition module load attempt
  (CN real-name verification partner), loaded by name only.
* `0x331edb0` `prism/libxell.dll` + `0x3496588` `libxell.dll` — an optional
  Blizzard helper library, not present in a retail folder.
* `0x2f87030`-`0x2f870d8` contains a whole **CMS schema** for patch notes:
  `header`, `description`, `background_image`, `music_guid`, `chapter_guid`,
  `thumbnail_title`, `thumbnail_description`, `sort_order`,
  `asset_override_guid`, `narrative_viewer_chapter_entry`,
  `narrative_viewer_movie_entry`.
* `0x328a130` `gamedata.data:read gamedata.data.privileged:read@overwatch` — an
  OAuth scope string; `@overwatch` is the product slug used by the identity
  service.
* `0x30a3968` `0123456789ABCDEF` ×5 and `0x343bec8` `0123456789abcdef` ×5 — the
  duplicated-hex-digit-table pattern typical of several independently compiled
  `to_hex()` helpers (§1.3).
* `0x347a68d` `0123456789` and `0x345015f` scrambled table — an inlined
  `to_string` LUT set.

---

## 7. What this means for the port

1. **The engine is `Tank`; physics/collision is `Domino`; the scripting VM is
   `Statescript`; the message bus is `Jam`; the render layer is
   `pm_dx11`/`pm_dx12`; the asset root is `Prometheus`; the build farm is
   `Madness`.** Those names are the search keys for everything else.
2. **§5.13 is the highest-value artifact here**: the complete Domino name table,
   verbatim with RVAs — ~130 field names a re-implementation must match one for
   one, plus the solver's own diagnostics, which say which algorithm each site
   uses (GJK + SAT caches, soft contacts, TOI sweep, dynamic AABB tree,
   `characterMover`/`characterPush`).
3. **No gameplay-content strings exist in the binary.** No `.dds`/`.wem`/`.blk`,
   no hero or ability names, no locale codes. Content identity must go through
   CASC (`.build.info`, `data.%03d`) and the protobuf gameplay messages; do not
   expect a path literal to be findable.
4. **String pooling is off**, so equal literals exist at several RVAs. Bind a
   unit to the *use site* (the `lea` that references the literal), never to the
   literal's address.
5. **Fingerprint summary** — present: Wwise 2022.1 (only audio), Oodle 2, Enlighten
   3.10 `_blizzard`, protobuf + rapidjson + SQLite + PCRE + libcurl + OpenSSL,
   Dear ImGui, a non-CEF JS browser shell (`BNL_*`), DLSS/XeSS/FSR/Streamline,
   Domino. Absent: PhysX, Havok, Bink, FMOD, Scaleform, Lua, CEF, and every
   anti-cheat product name.

---

## 8. Files written

| file | contents |
|---|---|
| `E-strings.md` | this report |
| `E-ascii.csv` | 93,836 rows `rva,section,text` — all ASCII runs >=6, including `.text` noise |
| `E-utf16.csv` | 1,369 rows `rva,section,text` — all UTF-16LE runs >=6 |
| `E-corpus/ascii.txt` | 93,836 lines `rva<TAB>text` |
| `E-corpus/utf16.txt` | 1,369 lines `rva<TAB>text` |
| `E-fingerprints.csv` | 67 rows `library,hit,rva,evidence` (36 HIT / 31 MISS; every anchor re-read and asserted) |
| `e_lib.py`, `e_extract.py`, `e_dup.py`, `e_fmt.py`, `e_class.py`, `e_class2.py`, `e_ext2.py`, `e_fp.py`, `e_fp2.py`, `e_fp3.py`, `e_fp4.py`, `e_fpcsv.py`, `e_paths.py`, `e_paths2.py`, `e_ver.py`, `e_ident.py`, `e_anom.py`, `e_gpu_loc.py` | the scripts; whole set re-runs in about a minute |
| `e_bands.py`, `e_probe.py`, `e_probe2.py`, `e_url.py`, `e_rsrc.py`, `e_audit.py` | exploratory passes (per-band survey, keyword probes, URL/host list, `.rsrc` walk, report-RVA audit) |
| `e_corpus_stats.json`, `e_dup_ascii.json`, `e_dup_utf16.json`, `e_fmt.json`, `e_ext.json`, `e_ext_table.json`, `e_ext_end.json`, `e_ident.json`, `e_fp_raw.json`, `e_fp_strings.json`, `e_fp_strings2.json`, `e_class2.json` | intermediate data behind the tables |

**Caveat on the CSV/corpus files:** they hold *all* runs, including the 69,833
non-terminated `.text` runs that are instruction-byte coincidence (§1.2). The
analysis-grade set is the subset whose following byte is `0x00` (13,340 ASCII,
482 UTF-16); every script here applies that filter and any new analysis should
too.
