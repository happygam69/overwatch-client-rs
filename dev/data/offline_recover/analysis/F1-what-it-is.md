# F1 — What the binary is, and how it starts

Synthesis of the lead agent's measurements plus `B-resources-signature.md` and
`E-strings.md`. Tags: **[observed]** read from bytes, **[inferred]** concluded.

## 1. Identity: a genuine, signed Blizzard build

| claim | evidence |
|---|---|
| product | `ProductName = Overwatch`, `FileDescription = Overwatch Application`, `InternalName`/`OriginalFilename = Overwatch.exe`, `CompanyName = Blizzard Entertainment`, `Copyright (C) 2026 Blizzard Entertainment` **[observed]** |
| codenames the image uses for itself | **Tank** (engine), **Prometheus** (asset root), **Madness** (build farm), **Domino** (physics), **Statescript** (script VM), **Jam** (message bus), **BNL** (browser shell), `pm_dx11`/`pm_dx12`/`pm_dxgi` (renderer) **[observed strings]** |
| version | `2.25.0.23432` from `VS_FIXEDFILEINFO` (`0x00020019` / `0x00005B88`), `Flags = 0x2` = `VS_FF_PRERELEASE`; `ProductVersion` 0.0.0.0, `FileOS` `VOS_UNKNOWN` **[observed]** |
| build tree | `D:\Madness\production\Worker\2_25_0_1\_Bin\Overwatch.pdb` (debug dir), `D:\Madness\production\Worker\2_25_0_1\Tank\Render\Enlighten\teEnlightenUpdateManager.cpp`, `D:\DEV\Prometheus\3rdPartyArchive\Audiokinetic\Wwise2022\…`, `c:\dev2\3rdpartyarchive\enlighten\enlightensdk-3.10.r.0_blizzard\…` **[observed]** |
| signature | **not in this file** — the `WIN_CERTIFICATE` (`0x28D0` bytes, PKCS#7 `SignedData`, sha256 only) sits at *file offset* `0x3EA1400` of the sibling `Overwatch_clean.exe`, i.e. past `SizeOfImage`, so the flat artifact never received it. The blob is a genuine Blizzard EV signature: leaf `O=Blizzard Entertainment, Inc., CN=Blizzard Entertainment, Inc.` (Irvine CA, serial `0B7F0A14843C78184302C686A91294D5`, RSA 3072), issuer `DigiCert Trusted G4 Code Signing RSA4096 SHA384 2021 CA1`, RFC3161 token from `DigiCert SHA256 RSA4096 Timestamp Responder 2026 1` (`genTime 20261008014101Z`); all four RSA/DER checks verify. Its embedded digest `236a2df5…` matches **neither** file (`d0ed61e1…` over `Overwatch_clean.exe`), and the stored PE checksum disagrees with recomputation — the bytes were modified after signing, which is exactly what the decryption pass did (12,076 recovered pages; the only bytes it left unknown are 16 inside an `int3` padding run at `0x540ff0`, which nothing references or depends on — `D-code-census.md` §7). **[observed; proof in `B-resources-signature.md` §4]** |
| timestamps | PE `TimeDateStamp 0x6ac6f464` = 2026-10-08 01:39:48Z; signed and RFC3161-timestamped 73 s later at 01:41:01Z; the toolchain's own link stamp string reads `Oct  7 2026 18:35:17` (`0x3460520`) — about seven hours before the PE timestamp, which is what a build farm that rewrites `TimeDateStamp` (or a `/Brepro`-style pass) produces, so the *link* happened on Oct 7 and the image was finalised/signed on Oct 8. PDB GUID `5e3d77ca-75a7-4350-a446-35d1c22f27fc`, age 1 **[observed]** |

So the bytes are the shipped client from the **2.25.0** line (build 23432,
prerelease-flagged), built on a machine whose work root is
`D:\Madness\production\Worker\2_25_0_1`, and the image they came from was signed
as a Blizzard Entertainment EV build. What the signature proves is the
provenance of the *signed* image; it does **not** prove these recovered bytes are
the signed ones — they cannot be, since the digest no longer matches (that is
what decryption did to them).

## 2. The binary is a two-stage shell, and the second stage is the code we have

Three independent observations line up:

1. **Import table: one descriptor, one function, by ordinal.**
   `Overwatch_loader.dll` ordinal `1`, imported into `IAT 0x2f2d2c0`
   (`0x142f2d2c0`). No `kernel32`, no `d3d11`, no `user32`. **[observed]**
2. **The entry point does nothing but hand off.**
   `0x140540fd0`:
   ```
   sub  rsp, 0x28
   mov  rax, qword ptr [rip + 0x3638595]   ; -> RVA 0x3b79570
   test rax, rax
   je   0x140540fe2
   call rax
   0x140540fe2: xor eax, eax
   add  rsp, 0x28
   ret
   ```
   The slot at RVA `0x3b79570` is **zero in the file**. So the shipped entry
   point calls, at most, a function pointer that something else installs before
   it runs. **[observed]**
3. **The on-disk `.text` is ciphertext** (the fact the recovery project exists
   to undo): `module_offline.bin`'s `.text` is the *decrypted* stream, and the
   recovery report's own evidence is that `.pdata` on disk was plaintext while
   `.text` was not.

**Conclusion [inferred, strong].** `Overwatch.exe` is a loader shell:
`Overwatch_loader.dll` is loaded by the static import, it decrypts the `.text`
pages in memory, stores the real entry point into `RVA 0x3b79570`, and the PE
entry point tail-calls it. Nothing in the file's own startup path executes game
logic. That is why:

* the import table can be one ordinal — every Win32 call is resolved later,
  through addresses the loader supplies;
* `.pdata`, `.rdata`, `.data`, `.reloc`, `.rsrc` are plaintext on disk while
  `.text` is not — only the code is protected;
* there is a 39,016-slot table of code pointers immediately after the IAT
  (`0x2f2e588`), and the volatile-metadata table at `0x361bd1c` (44,624
  ascending `.text` RVAs).

Consequence for this project: **the recovered `.text` is the client's real code,
and this image is the whole of it** — there is no second module to find.

## 3. The export table is a host surface for vendor SDKs, not an API

Export directory at `0x3840330`, DLL name `Overwatch.exe`, Base 1,
**94 slots / 76 named**, no forwarders, 76 non-zero targets — of which **41 are
NVIDIA NGX and 30 are AMD AGS** entries, and the rest are driver-facing *values*
rather than functions: `D3D12SDKVersion = 608` with `D3D12SDKPath -> ".\D3D12\"`,
`NvOptimusEnablement = 1`, `AmdPowerXpressRequestHighPerformance = 1`. Those
last three are how a game asks the Windows loader/driver stack for the Agility
SDK and for the discrete GPU. Nothing here is game API; it is the plumbing that
GPU and audio SDK DLLs bind against **in the host process**: **[observed]**
(`A-pe-metadata.md` §6)

| group | exported names (sample) |
|---|---|
| NVIDIA DLSS / NGX | `NVSDK_NGX_D3D11_AllocateParameters`, `…CreateFeature`, `…DestroyParameters`, `…EvaluateFeature`, `…EvaluateFeature_C`, `…GetCapabilityParameters`, `…GetFeatureRequirements`, `…GetParameters`, `…GetScratchBufferSize`, `…ReleaseFeature`, `…Shutdown`, `…Shutdown1` |
| AMD AGS | `agsGetGPUInfo`, `agsGetVersionNumber`, `agsInitialize`, `agsSetDisplayMode`, `agsDriverExtensionsDX11_BeginUAVOverlap` |
| AMD PowerXpress | `AmdPowerXpressRequestHighPerformance` |
| D3D12 Agility | `D3D12SDKPath`, `D3D12SDKVersion` |
| Wwise | `g_pAKPluginList` — a **data export that lives in the BSS tail** (`0x4293a38`), so it reads zero on disk and is filled by the Wwise integration at startup |

`NVSDK_NGX_D3D11_*` in an executable is explained by the code itself: the image
contains 19 references to `C:/dvs/p4/build/sw/devrel/libdev/NGX/…/
nvsdk_ngx_lib_windows.cpp`, i.e. **NVIDIA's NGX library is linked into the
executable**, and its API is exported so the out-of-process DLSS plugin can call
back into it. `D3D12SDKPath`/`D3D12SDKVersion` are how an app points Windows at a
bundled D3D12 Agility SDK. `AmdPowerXpressRequestHighPerformance` is a flag the
AMD driver reads out of the process. `g_pAKPluginList` is Wwise's plugin
registry. **[observed names and the NGX build path; the export-for-plugin
mechanism is inferred]**

## 4. Middleware actually linked into the image

From `E-fingerprints.csv` (each row carries an anchoring RVA and sample
strings) — all **[observed]** as strings/identifiers in the image:

| library | version / form | anchor |
|---|---|---|
| Wwise (Audiokinetic) | 2022.1, incl. Dolby Atmos plugin, `CAkAudioMgr::PerformPrologue`, `AkAcousticRoom::PropagateSound` | `0x3510a40` |
| **Domino** physics (Blizzard in-house) | `dmBody`, `dmWorld`, `dmHullBuilder`, `characterMover`, `isBullet` | `0x35ec580` |
| Oodle 2 | `Kraken`, `leviathan_chunk_optimal`, `v:\devel\projects\oodle2\core\oodlelzcompressors.cpp` | `0x34b502c` |
| Enlighten (Geomerics) | SDK 3.10.r.0 Blizzard build, `SolveIrradiance`, `teEnlightenUpdateManager` | `0x35bc008` |
| protobuf (Google) | `CodedInputStream::SetTotalBytesLimit`, `IsStartupProtobufLibraryStarted` | `0x3142a20` |
| SQLite | `sqlite_master`, pragma SQL | `0x3478cb0` |
| PCRE | "compiled without UTF support" | `0x344c7cb` |
| zlib | 1.3 (inflate/deflate, Mark Adler copyright) | `0x3477750` |
| libcurl | 7.52.1 | `0x35e5018` |
| OpenSSL | X509 error strings | `0x343ab88` |
| Steam (Steamworks) | `SteamClient020`, `STEAMAPPS_INTERFACE_VERSION008`, `STEAMINVENTORY_INTERFACE_V003` | `0x2f7d168` |
| Battle.net client (BGS) | `bgs/low/pb/client/connection_service.proto`, `us.actual.battle.net:1119` | `0x343c360` |
| Blizzard telemetry | `Blizzard.Telemetry.Pro.Client.World.HotfixEvent`, `PCLStatsTraceLoggingProvider` | `0x3142af0` |
| Vivox | `VivoxSDK` | `0x2f80ec0` |
| Dear ImGui | `imgui.ini`, `##Background`, `ImGui Platform` | `0x3290500` |
| graphics | D3D11, D3D12 (`pm_dx12::Device::CreateShader`), DXGI (`pm_dxgi::Instance::Init`), Vulkan, NVAPI, DLSS/NGX, Intel XeSS, AMD FidelityFX/AGS/ADL | `0x3497b98` etc. |
| shader compiler | `Microsoft (R) HLSL Shader Compiler 9.29.952.3111` | `0x3341e08` |
| fonts | Bitstream Vera / Gnome licence text | `0x3a2248d` |

Absent (searched, not assumed): EasyAntiCheat, BattlEye, Denuvo, VMProtect,
Themida, Chromium/Electron, Qt, MFC/ATL, RenderDoc, Mono/.NET, Havok, PhysX
(see `E-strings.md` §4 for the miss list). The anti-cheat is therefore in
`Overwatch_loader.dll` (not in this image) or server-side. **This is a
significant negative result:** the shipped client executable contains no
anti-cheat client of its own.

## 5. Where the strings are, and the `.text` trap

| corpus | count | bytes |
|---|---:|---:|
| printable-ASCII runs ≥6 anywhere | 93,836 | 1,034,682 |
| … of which NUL-terminated (the real literals) | 13,340 | 428,700 |
| UTF-16LE runs ≥6 | 1,369 | 50,422 (482 NUL-terminated) |

**97 % of real ASCII literals live in `.rdata` (12,957).** Of the 69,878 ASCII
runs inside `.text`, only **45** are NUL-terminated and only three are real data
(a DXT/BC format-name table at `0x1ed5686`, a `movabs` "localhost" constant at
`0x252c6e0`, the literal `Unknown` at `0x1c8af10`); the rest is instruction-byte
coincidence. **[observed]**

Practical rule this establishes: **never count `.text` ASCII runs as strings,
and never use a string RVA as a string identity** — `/GF` pooling is *not* in
effect (17 separate copies of `SV_Position`, 13 of `SV_Target`), so the same
literal exists at many RVAs.

## 6. What the data sections are for

* `.rdata` (9.54 MB): vtables and function-pointer clusters (295,835 slots in
  1,810 runs ≥4), RTTI COLs (67), literal strings (12,957), the IAT, the export
  directory, the loader's dispatch table at `0x2f2e588`, and the
  **volatile-metadata table** at `0x361bd1c`: 44,624 ascending `.text` RVAs
  (178,496 bytes) plus a 200-byte secondary table at `0x364765c`, reached from
  the load config's `VolatileMetadataPointer` (`+0x100` = `0x14361bd04`) whose
  header reads `{size 0x18, flags/version 0x80038003, rva 0x361bd1c,
  size 0x2b940, rva2 0x364765c, size2 0xc8}`. It is **not** a
  control-flow-guard table: `GuardCFFunctionTable` is 0.
* `.data` (13.39 MB, of which 0x333600 = 3.36 MB is real data): the writable
  runtime globals; 8,838 pointers into `.text`, 22,488 into `.rdata`, 8,196 into
  itself; the 79 RTTI TypeDescriptors just below the BSS tail
  (`0x3ad8520`…`0x3b79460`); and the loader's handoff slot at `0x3b79570`.
* `.pdata` (2.41 MB): the exception directory, 201,246 records.
* `.rsrc` (53 KB): 9 icons in two groups (the Overwatch 2 mark; a second
  mascot icon set), one VERSIONINFO, one manifest. No dialogs, no string
  tables, no custom resource types.
* `.reloc` (709 KB): 347,879 fixups, all unnecessary at the preferred base.
