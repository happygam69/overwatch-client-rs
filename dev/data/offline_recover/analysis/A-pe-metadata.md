# A — PE metadata of `module_offline.bin`

Target: `E:\overwatch-client-rs\dev\data\offline_recover\module_offline.bin`
75,726,848 bytes (`0x4838000`), PE32+ x86-64, image base `0x140000000`.

**Layout rule used everywhere below** (from `00-artifact-facts.md`): the file is
*RVA-flat* — file offset == RVA. The section table's `PointerToRawData` values are
the ORIGINAL DISK offsets and describe `Overwatch_clean.exe`, not this file.
Every structure below was read at `data[rva : rva+n]`.

Evidence classes: **observed** = read from bytes/instructions; **inferred** =
concluded from a pattern. Nothing is blended silently.

Reproduce with the scripts next to this file: `tools/pe1_headers.py`,
`pe2_exports.py`, `pe3_imports.py`, `pe4_tls_debug.py`, `pe5_reloc.py`,
`pe6_reloc_sanity.py`, `pe7_pdata.py`, `pe8_disasm.py`, `pe9_xchecks.py`,
`pe10_groups.py`.

---

## 1. DOS header — observed (RVA `0x0`)

| field | value |
|---|---|
| `e_magic` | `0x5A4D` ("MZ") |
| `e_lfanew` | `0x1B8` |
| `e_cblp` / `e_cp` | `0x90` / `0x3` |
| `e_cparhdr` | `0x4` |
| `e_maxalloc` | `0xFFFF` |
| `e_sp` | `0xB8` |
| `e_lfarlc` | `0x40` |
| `e_ss`/`e_ip`/`e_cs`/`e_csum`/`e_ovno` | `0` |
| `e_res[4]`, `e_res2[10]`, `e_oemid`, `e_oeminfo` | all zero |
| DOS stub | RVA `0x40`, length `0x178`, `"This program cannot be run in DOS mode."` + Rich |

## 2. NT / COFF header — observed (RVA `0x1B8`)

| field | value | note |
|---|---|---|
| `Signature` | `0x00004550` ("PE\0\0") | at RVA `0x1B8` |
| `Machine` | `0x8664` | AMD64 |
| `NumberOfSections` | `8` | |
| `TimeDateStamp` | `0x6AC6F464` = **2026-10-08 01:39:48 UTC** | see note |
| `PointerToSymbolTable` / `NumberOfSymbols` | `0` / `0` | no COFF symbols |
| `SizeOfOptionalHeader` | `0xF0` | PE32+ |
| `Characteristics` | `0x0022` | `EXECUTABLE_IMAGE (0x2)` + `LARGE_ADDRESS_AWARE (0x20)`; not DLL, not RELOCS_STRIPPED, not DEBUG_STRIPPED, not SYSTEM |

> The timestamp (2026-10-08) is later than the file's mtime (Oct 2025) and later
> than the PDB build tag `2_25_0_1`. Together with linker 14.44 that is consistent
> with `/Brepro` (reproducible build), where link.exe replaces the timestamp with
> a hash. **Inferred**, not proven.

### Optional header (PE32+, RVA `0x200`, 0xF0 bytes) — observed

| field | value |
|---|---|
| `Magic` | `0x20B` (PE32+) |
| `MajorLinkerVersion`.`Minor` | **14.44** (MSVC v14.44 → VS 2022 17.14 family, inferred) |
| `SizeOfCode` | `0x02F2A7C0` (49,460,224) |
| `SizeOfInitializedData` | `0x01904F80` (26,241,536) |
| `SizeOfUninitializedData` | `0` |
| `AddressOfEntryPoint` | **`0x540FD0`** (VA `0x140540FD0`) — 25-byte trampoline, §15 |
| `BaseOfCode` | `0x1000` |
| `ImageBase` | `0x140000000` |
| `SectionAlignment` / `FileAlignment` | `0x1000` / `0x200` |
| OS version | 6.0 |
| Image version | 0.0 |
| Subsystem version | 6.0 |
| `Win32VersionValue` | `0` |
| `SizeOfImage` | `0x4838000` (75,726,848) |
| `SizeOfHeaders` | `0x400` |
| `CheckSum` | `0x03EAD3E6` — §5 |
| `Subsystem` | `2` = `WINDOWS_GUI` |
| `DllCharacteristics` | `0x8160` — below |
| `SizeOfStackReserve` / `Commit` | `0x100000` / `0x1000` |
| `SizeOfHeapReserve` / `Commit` | `0x100000` / `0x1000` |
| `LoaderFlags` | `0` |
| `NumberOfRvaAndSizes` | `16` |

### `DllCharacteristics` = `0x8160` — observed decode

| flag | bit | set |
|---|---|---|
| `HIGH_ENTROPY_VA` | `0x0020` | **yes** |
| `DYNAMIC_BASE` | `0x0040` | **yes** |
| `FORCE_INTEGRITY` | `0x0080` | no |
| `NX_COMPAT` | `0x0100` | **yes** |
| `NO_ISOLATION` | `0x0200` | no |
| `NO_SEH` | `0x0400` | no |
| `NO_BIND` | `0x0800` | no |
| `APPCONTAINER` | `0x1000` | no |
| `WDM_DRIVER` | `0x2000` | no |
| **`GUARD_CF`** | `0x4000` | **NO** — yet LoadConfig still says `CF_INSTRUMENTED` (§11) |
| `TERMINAL_SERVER_AWARE` | `0x8000` | **yes** |

## 3. Section table — observed (RVA `0x270`, 8 × 40 bytes)

| # | name | VirtualAddress | VirtualSize | SizeOfRawData | **PointerToRawData (disk offset, not this file)** | Characteristics |
|---|---|---|---:|---:|---:|---|
| 1 | `.text` | `0x1000` | `0x02F2B3D3` | `0x02F2B400` | `0x400` | `0x60000020` |
| 2 | `.rdata` | `0x2F2D000` | `0x00918F58` | `0x00919000` | `0x2F2B800` | `0x40000040` |
| 3 | `.data` | `0x3846000` | `0x00CC43BC` | `0x00333600` | `0x3844800` | `0xC0000040` |
| 4 | `.pdata` | `0x450B000` | `0x0024D968` | `0x0024DA00` | `0x3B77E00` | `0x40000040` |
| 5 | `_RDATA` | `0x4759000` | `0x000202E0` | `0x00020400` | `0x3DC5800` | `0x40000040` |
| 6 | `.rodata` | `0x477A000` | `0x00001260` | `0x00001400` | `0x3DE5C00` | `0x40000040` |
| 7 | `.rsrc` | `0x477C000` | `0x0000D0B0` | `0x0000D200` | `0x3DE7000` | `0x40000040` |
| 8 | `.reloc` | `0x478A000` | `0x000AD18C` | `0x000AD200` | `0x3DF4200` | `0x42000040` |

**The pointer-to-raw-data mismatch is why a stock PE loader cannot read this
file**: the table says `.text` starts at file offset `0x400`, but
`data[0x400:0x420]` is zeros while `data[0x1000:0x1020]` is real code
(`4053488b442440488bd94885c0745a4c...`). Observed.

`.data` declares `0xCC43BC` of virtual space but only `0x333600` bytes exist on
disk → the BSS tail is RVA `0x3B79600 .. 0x450A3BC` (25.2 MB). This matters in
§7, §11, §12.

## 4. Rich header — observed (RVA `0x80 .. 0x1B8`)

* `DanS` (XOR-encrypted) at RVA `0x80`, 3 zero dwords, then 36 `(comp.id, count)`
  pairs from `0x90` to `0x1B0`.
* `"Rich"` at RVA `0x1B0`, **XOR key `0x49052DBA`** at `0x1B4`.
  Check: `0x1A6B4CFE ^ 0x49052DBA = 0x536E6144` = `"DanS"`.
* `comp.id = (product_id << 16) | build`. 36 entries, **6,518 objects**.

| # | RVA | comp.id | product | build | count |
|---|---|---|---|---:|---:|
| 0 | `0x90` | `0x0103685B` | `0x0103` | 26715 | 36 |
| 1 | `0x98` | `0x00FD8987` | `0x00FD` | 35207 | 8 |
| 2 | `0xA0` | `0x01038987` | `0x0103` | 35207 | 30 |
| 3 | `0xA8` | `0x01038988` | `0x0103` | 35208 | 2 |
| 4 | `0xB0` | `0x01048988` | `0x0104` | 35208 | **290** |
| 5 | `0xB8` | `0x0107685B` | `0x0107` | 26715 | 1 |
| 6 | `0xC0` | `0x00837809` | `0x0083` | 30729 | 1 |
| 7 | `0xC8` | `0x00847809` | `0x0084` | 30729 | 1 |
| 8 | `0xD0` | `0x01057F14` | `0x0105` | 32532 | 2 |
| 9 | `0xD8` | `0x010587F9` | `0x0105` | 34809 | 7 |
| 10 | `0xE0` | `0x010175C3` | `0x0101` | 30147 | 2 |
| 11 | `0xE8` | `0x01055E97` | `0x0105` | 24215 | 2 |
| 12 | `0xF0` | `0x01045E97` | `0x0104` | 24215 | **406** |
| 13 | `0xF8` | `0x01048987` | `0x0104` | 35207 | 92 |
| 14 | `0x100` | `0x0105841A` | `0x0105` | 33818 | 70 |
| 15 | `0x108` | `0x01058987` | `0x0105` | 35207 | **409** |
| 16 | `0x110` | `0x01055E92` | `0x0105` | 24210 | 17 |
| 17 | `0x118` | `0x01055E9A` | `0x0105` | 24218 | 30 |
| 18 | `0x120` | `0x01045E9A` | `0x0104` | 24218 | 90 |
| 19 | `0x128` | `0x00937809` | `0x0093` | 30729 | 2 |
| 20 | `0x130` | `0x01045E92` | `0x0104` | 24210 | 29 |
| 21 | `0x138` | `0x010575CA` | `0x0105` | 30154 | 8 |
| 22 | `0x140` | `0x00000000` | `0x0000` | 0 | 55 |
| 23 | `0x148` | `0x010575B5` | `0x0105` | 30133 | 54 |
| 24 | `0x150` | `0x0106685B` | `0x0106` | 26715 | 5 |
| 25 | `0x158` | `0x00AD766F` | `0x00AD` | 30319 | 1 |
| 26 | `0x160` | `0x009C52D2` | `0x009C` | 21202 | 4 |
| 27 | `0x168` | `0x0104685B` | `0x0104` | 26715 | 61 |
| 28 | `0x170` | `0x0105685B` | `0x0105` | 26715 | 224 |
| 29 | `0x178` | `0x0101685B` | `0x0101` | 26715 | 39 |
| 30 | `0x180` | `0x00010000` | `0x0001` | 0 | **721** |
| 31 | `0x188` | `0x01058988` | `0x0105` | 35208 | **3815** |
| 32 | `0x190` | `0x01008988` | `0x0100` | 35208 | 1 |
| 33 | `0x198` | `0x00FF8988` | `0x00FF` | 35208 | 1 |
| 34 | `0x1A0` | `0x00970000` | `0x0097` | 0 | 1 |
| 35 | `0x1A8` | `0x01028988` | `0x0102` | 35208 | 1 |

Builds present (object count): 0 (777), 21202 (4), 24210 (46), 24215 (408),
24218 (120), 26715 (366), 30133 (54), 30147 (2), 30154 (8), 30319 (1), 30729 (4),
32532 (2), 33818 (70), 34809 (7), 35207 (539), **35208 (4,110)**.

**Inference (toolchain).** Product ids `0x0100`–`0x0107` are the VS 2022 (MSVC
19.3x/19.4x) tool ids; build `35208` dominates, matching linker 14.44 →
**MSVC 14.44 / VS 2022 17.14**. The older builds (24210/24215/24218 ≈ VS 2019
16.0–16.1, 26715 ≈ 16.11, 30133–30154 ≈ VS 2022 17.0, 30729/32532/33818/34809 ≈
17.1–17.7) are what statically linked third-party `.lib`s look like when they were
not rebuilt (FFmpeg/zlib/curl/mimalloc/Wwise …). `product_id 0x0000` (55) and
`0x0001` (721) are the classic non-MSVC / import-lib ids. The 36 pairs are fact
(`A-rich.json`); the version mapping is inference.

## 5. Checksum — observed, and it does NOT match

Method: imagehlp's algorithm — sum the file as little-endian dwords with the
4-byte `CheckSum` field (file offset `0x210`) skipped, fold carries 3×, add file
length. **Validated** against two system images that must match:
`C:\Windows\System32\ntdll.dll` → `0x1FE1B8` (stored `0x1FE1B8`) and
`kernel32.dll` → `0x0CE4A2` (stored `0x0CE4A2`). Both exact.

| file | length | stored | recomputed | delta |
|---|---:|---|---|---|
| `module_offline.bin` (RVA-flat) | 75,726,848 | `0x03EAD3E6` | **`0x04841844`** | `+0x99445E` |
| `Overwatch_clean.exe` (disk layout) | 65,682,640 | `0x03EAD3E6` | **`0x03EB1C61`** | `+0x487B` |
| `Overwatch_clean.exe`, certificate blob zeroed | 65,682,640 | `0x03EAD3E6` | **`0x03EAD514`** | `+0x12E` |

Certificate table (dir 4) at RVA/file offset `0x3EA1400`:
`WIN_CERTIFICATE { dwLength = 0x28D0, wRevision = 0x0200, wCertificateType = 0x0002 }`
followed by `30 82 28 BF 06 09 2A 86 48 86 F7 0D 01 07 02` (PKCS#7 SignedData).

**Meaning.** (a) The flat-file mismatch is expected: the checksum covers the whole
byte stream and the stream layout changed (length + per-section padding).
(b) The informative number is `+0x487B` on the *disk-layout* twin: zeroing only
the 10,448-byte certificate blob drops the delta to `+0x12E` (302). So the stored
value was **not** produced from these exact bytes — the difference is dominated by
the certificate blob (signature regenerated/replaced) plus a small (~302-sum)
difference elsewhere. Deltas are observed; the signing explanation is inference.
Practical consequence: `CheckSum` is not an integrity oracle for this artifact.

## 6. Export directory — RVA `0x3840330`, size `0x1088` — observed

| field | value |
|---|---|
| `Characteristics` / `TimeDateStamp` / versions | `0` / `0` / 0.0 |
| `Name` RVA | `0x3840704` → **`"Overwatch.exe"`** |
| `Base` (OrdinalBase) | **1** |
| `NumberOfFunctions` | **94** (18 slots are 0 → ordinals 1–8 and 84–90 unused) |
| `NumberOfNames` | **76** |
| `AddressOfFunctions` / `Names` / `NameOrdinals` | `0x3840358` / `0x38404D0` / `0x3840648` |
| name strings | `0x3840890 .. 0x3841350` |

All 76 names are absolute RVAs into the image — **no forwarders**, and no
`AddressOfFunctions` entry points back into the export directory. Full list
(ordinal → RVA → VA; `A-exports.json` holds the machine-readable copy):

| ord | name | target RVA | target VA / content |
|---|---|---|---|
| 9 | `AmdPowerXpressRequestHighPerformance` | `0x3846314` | `0x143846314`, dword **1** |
| 10 | `D3D12SDKPath` | `0x3AB61E8` | `0x143AB61E8`, ptr → `0x348FBD8` = `".\D3D12\"` |
| 11 | `D3D12SDKVersion` | `0x348F4F0` | `0x14348F4F0`, dword **608** |
| 12–23 | `NVSDK_NGX_D3D11_{AllocateParameters,CreateFeature,DestroyParameters,EvaluateFeature,EvaluateFeature_C,GetCapabilityParameters,GetFeatureRequirements,GetParameters,GetScratchBufferSize,ReleaseFeature,Shutdown,Shutdown1}` | `0x283B530`–`0x283BA90` | `0x14283B530`–`0x14283BA90` |
| 24–35 | `NVSDK_NGX_D3D12_{… same 12 …}` | `0x283C070`–`0x283C640` | `0x14283C070`–`0x14283C640` |
| 36–51 | `NVSDK_NGX_Parameter_{Get,Set}{D,D3d11Resource,D3d12Resource,F,I,UI,ULL,VoidPointer}` | `0x283C7B0`–`0x283CD30` | `0x14283C7B0`–`0x14283CD30` |
| 52 | `NVSDK_NGX_UpdateFeature` | `0x283FF80` | `0x14283FF80` |
| 53 | `NvOptimusEnablement` | `0x3846310` | `0x143846310`, dword **1** |
| 54 | `agsCheckDriverVersion` | `0x2C0D820` | `0x142C0D820` |
| 55 | `agsDeInitialize` | `0x2C093D0` | `0x142C093D0` |
| 56 | `agsDriverExtensionsDX11_BeginUAVOverlap` | `0x2C09F70` | `0x142C09F70` |
| 57 | `agsDriverExtensionsDX11_CreateDevice` | `0x2C0A000` | `0x142C0A000` |
| 58 | `agsDriverExtensionsDX11_DestroyDevice` | `0x2C0A410` | `0x142C0A410` |
| 59 | `agsDriverExtensionsDX11_EndUAVOverlap` | `0x2C0A500` | `0x142C0A500` |
| 60 | `agsDriverExtensionsDX11_GetMaxClipRects` | `0x2C0A590` | `0x142C0A590` |
| 61 | `agsDriverExtensionsDX11_IASetPrimitiveTopology` | `0x2C0A5E0` | `0x142C0A5E0` |
| 62 | `agsDriverExtensionsDX11_MultiDrawIndexedInstancedIndirect` | `0x2C0A640` | `0x142C0A640` |
| 63 | `agsDriverExtensionsDX11_MultiDrawIndexedInstancedIndirectCountIndirect` | `0x2C0A720` | `0x142C0A720` |
| 64 | `agsDriverExtensionsDX11_MultiDrawInstancedIndirect` | `0x2C0A830` | `0x142C0A830` |
| 65 | `agsDriverExtensionsDX11_MultiDrawInstancedIndirectCountIndirect` | `0x2C0A910` | `0x142C0A910` |
| 66 | `agsDriverExtensionsDX11_NumPendingAsyncCompileJobs` | `0x2C0AA20` | `0x142C0AA20` |
| 67 | `agsDriverExtensionsDX11_SetClipRects` | `0x2C0AA70` | `0x142C0AA70` |
| 68 | `agsDriverExtensionsDX11_SetDepthBounds` | `0x2C0AC00` | `0x142C0AC00` |
| 69 | `agsDriverExtensionsDX11_SetDiskShaderCacheEnabled` | `0x2C0ACB0` | `0x142C0ACB0` |
| 70 | `agsDriverExtensionsDX11_SetMaxAsyncCompileThreadCount` | `0x2C0AD00` | `0x142C0AD00` |
| 71 | `agsDriverExtensionsDX11_SetViewBroadcastMasks` | `0x2C0AD40` | `0x142C0AD40` |
| 72 | `agsDriverExtensionsDX11_WriteBreadcrumb` | `0x2C0AD90` | `0x142C0AD90` |
| 73 | `agsDriverExtensionsDX12_CreateDevice` | `0x2C0B4B0` | `0x142C0B4B0` |
| 74 | `agsDriverExtensionsDX12_CreateFromDevice` | `0x2C0B6E0` | `0x142C0B6E0` |
| 75 | `agsDriverExtensionsDX12_Destroy` | `0x2C0B790` | `0x142C0B790` |
| 76 | `agsDriverExtensionsDX12_DestroyDevice` | `0x2C0B7B0` | `0x142C0B7B0` |
| 77 | `agsDriverExtensionsDX12_PopMarker` | `0x2C0B880` | `0x142C0B880` |
| 78 | `agsDriverExtensionsDX12_PushMarker` | `0x2C0B8D0` | `0x142C0B8D0` |
| 79 | `agsDriverExtensionsDX12_SetMarker` | `0x2C0B930` | `0x142C0B930` |
| 80 | `agsGetGPUInfo` | `0x2C09520` | `0x142C09520` |
| 81 | `agsGetVersionNumber` | `0x2C09560` | `0x142C09560` |
| 82 | `agsInitialize` | `0x2C09570` | `0x142C09570` |
| 83 | `agsSetDisplayMode` | `0x2C0DF90` | `0x142C0DF90` |
| 91 | `g_pAKPluginList` | `0x4293A38` | `0x144293A38`, `.data` **BSS tail**, qword 0 |

Unused (zero) function slots: ordinals 1–8 and 84–90.

### What the export table is for — inference, with evidence

* **Not a plugin API.** These are the three standard "tell the driver/OS about me"
  export sets a D3D application must expose:
  1. **D3D12 Agility SDK contract** — `D3D12SDKVersion` (`0x348F4F0` = **608**)
     and `D3D12SDKPath` (`0x3AB61E8` → `".\D3D12\"` at `0x348FBD8`). The D3D12
     shim reads exactly these two exports from the host EXE (documented Microsoft
     behaviour); the client ships its own `.\D3D12\D3D12Core.dll`.
  2. **GPU vendor hints** — `NvOptimusEnablement = 1` (`0x3846310`) and
     `AmdPowerXpressRequestHighPerformance = 1` (`0x3846314`): the two dwords that
     put the process on the discrete GPU.
  3. **Vendor SDK re-exports** — 41 NVIDIA NGX (`NVSDK_NGX_*`) + 30 AMD AGS
     (`ags*`) entries: implementations linked into the EXE and exported so the
     vendor runtime (`nvngx.dll`, `amdxc64.dll`, …) can resolve its callbacks back
     into the process. Standard "static AGS/NGX" integration.
* **`g_pAKPluginList`** (ordinal 91) is Audiokinetic Wwise's static-plugin list
  hook (`AK_STATIC_LINK_PLUGIN` expects the host to export that symbol). It lives
  in the `.data` BSS tail and is 0 in the file — filled at startup, as expected.
* Nothing here resembles an anti-cheat surface: no `DllMain`-like export, no
  attach/detach, no entry point beyond `agsInitialize`.

## 7. Import directory — RVA `0x38413B8`, size `0x1E0` — observed

Those `0x1E0` bytes hold **one** `IMAGE_IMPORT_DESCRIPTOR` and then zeros:

| field | value |
|---|---|
| `OriginalFirstThunk` (ILT) | `0x3841858` |
| `TimeDateStamp` / `ForwarderChain` | `0` / `0` |
| `Name` RVA | `0x3842AE0` → **`"Overwatch_loader.dll"`** |
| `FirstThunk` (IAT) | `0x2F2D2C0` |
| terminator | `0x38413CC` (20 zero bytes) |

ILT at `0x3841858`: `00 00 00 00 80 00 00 01` = `IMAGE_ORDINAL_FLAG64 | 1`, then a
zero qword.

> **The module's entire declared import surface is one ordinal:**
> `Overwatch_loader.dll!#1`. That is all the PE loader will bind; everything else
> the module calls is resolved by other means (§7.2, §8).

### 7.1 Delay import — RVA `0x3840180`, size `0x40` — observed

| field | value |
|---|---|
| `Attributes` | `1` (RVAs, not VAs) |
| `Name` | `0x34B4EB0` → **`"dbghelp.dll"`** |
| `hmod` / `IAT` / `INT` / bound IAT / unload / ts | `0x422A8D8` / `0x3B79480` / `0x38401C0` / `0x3840208` / `0` / `0` |
| terminator | `0x38401A0` |

Two functions (hint/name records at `0x38401DA`, `0x38401F6`):

| name | hint | IAT slot | VA |
|---|---|---|---|
| `EnumerateLoadedModules64` | 5 | `0x3B79480` | `0x143B79480` |
| `MiniDumpWriteDump` | 29 | `0x3B79488` | `0x143B79488` |

Both slots carry `DIR64` fixups (§12). Purpose: crash/minidump reporting.

### 7.2 The IAT data directory — RVA `0x2F2D000`, size `0x1548` — observed

681 8-byte slots (658 non-zero). The contents are **not** loader-filled pointers;
they are a *residual ILT/IAT* of the pre-protection image:

* **624 slots** are 32-bit RVAs in `0x3842C48 .. 0x3845F46` (high dword `0`).
* **34 slots** are ordinal imports `0x80000000_0000xxxx`.
* **23 slots** are `0` — nil terminators separating **23 groups**.

The RVAs point into the tail of `.rdata`, which is **entirely zero** in this file
(`0x3842C48..0x3845F58`); the same bytes are zero in `Overwatch_clean.exe`, so the
blanking is in the artifact, not in the recovery. The only non-zero string in that
window is `"Overwatch_loader.dll"` at its start (`0x3842AE0`). Gaps between the
sorted RVAs are all even, in the range 12…48 — the signature of
`hint(2) + name + NUL` rounded to even, i.e. a **hint/name table** whose bytes were
wiped (inferred from the gap structure plus the chunk map, §10.3, which labels
exactly `0x3842AE0..0x3845F58` as `.idata$4`, 13,432 bytes).

Group table (`A-iat-groups.json`):

| group | first slot | first slot RVA | functions | named | by ordinal |
|---|---:|---|---:|---:|---|
| g0 | 0 | `0x2F2D000` | 25 | 25 | – |
| g1 | 26 | `0x2F2D0D0` | 23 | 23 | – |
| g2 | 50 | `0x2F2D190` | 9 | 9 | – |
| g3 | 60 | `0x2F2D1E0` | 11 | 11 | – |
| g4 | 72 | `0x2F2D240` | 13 | 13 | – |
| g5 | 86 | `0x2F2D2B0` | 1 | 1 | – |
| g6 | 88 | `0x2F2D2C0` | **276** | 276 | – |
| g7 | 365 | `0x2F2DB68` | 9 | 0 | **9** (`2,6,7,8,9,12,17,23,24`) |
| g8 | 375 | `0x2F2DBB8` | 13 | 13 | – |
| g9 | 389 | `0x2F2DC28` | 9 | 9 | – |
| g10 | 399 | `0x2F2DC78` | 3 | 3 | – |
| g11 | 403 | `0x2F2DC98` | **124** | 124 | – |
| g12 | 528 | `0x2F2E080` | 4 | 4 | – |
| g13 | 533 | `0x2F2E0A8` | 3 | 3 | – |
| g14 | 537 | `0x2F2E0C8` | 43 | 18 | **25** (`1,2,3,4,5,6,7,8,9,10,13,15,16,17,18,19,20,21,23,57,111,112,115,116,151`) |
| g15 | 581 | `0x2F2E228` | 9 | 9 | – |
| g16 | 591 | `0x2F2E278` | 18 | 18 | – |
| g17 | 610 | `0x2F2E310` | 1 | 1 | – |
| g18 | 612 | `0x2F2E320` | 1 | 1 | – |
| g19 | 614 | `0x2F2E330` | 1 | 1 | – |
| g20 | 616 | `0x2F2E340` | 9 | 9 | – |
| g21 | 626 | `0x2F2E390` | 10 | 10 | – |
| g22 | 637 | `0x2F2E3E8` | 43 | 43 | – |

Totals: **23 groups, 658 imports** (624 by name + 34 by ordinal). Two groups are
ordinal-heavy: g7 is ordinal-only with ordinals ≤ 24; g14 mixes 18 names with 25
ordinals up to **151**. Ordinal-only import against a DLL with >151 exports is
characteristic of native/vendor SDK DLLs that ship ordinal-only (inference; the
names are not in the file, so this cannot be tied to a specific DLL here).

The 7-slot block at `0x2F2E548` (`.idata$5` tail, 56 bytes) is what the load
config points at (§11):

| RVA | VA | value | what it is |
|---|---|---|---|
| `0x2F2E548` | `0x142F2E548` | `0x14053A420` | `__guard_check_icall_fptr` target = `ret 0` (§9.1) |
| `0x2F2E550` | `0x142F2E550` | `0x14053A420` | same stub |
| `0x2F2E558` | `0x142F2E558` | `0x142EFE0A0` | `__guard_dispatch_icall_fptr` target = `jmp rax` |
| `0x2F2E560` | `0x142F2E560` | `0x142EFE0C0` | `jmp qword ptr [rip+0x30492]` thunk |
| `0x2F2E568` | `0x142F2E568` | `0x142EFE0C0` | same thunk |
| `0x2F2E570` | `0x142F2E570` | `0` | |
| `0x2F2E578` | `0x142F2E578` | `0x142EFE2B0` | jump-table dispatch (`cmp r8,0xf` / `jmp [r10+r8*4+…]`) |

### 7.3 Import names: what can and cannot be recovered

* `dbghelp.dll` — 2 names, fully resolved above.
* `Overwatch_loader.dll` — 1 ordinal, no name by definition.
* The other 657 slots — **names are not in the file.** All 624 name pointers land
  in the zeroed `.rdata` window, and a scan of all 23,048 `.rdata` strings found no
  hint/name records anywhere else.
* Therefore a per-DLL listing of the original 23 import groups **cannot be
  produced from this artifact**; only the group sizes and ordinal values above are
  fact. §8 gives what *is* recoverable: the API names the client resolves itself.

## 8. Where the APIs the engine actually calls live — observed strings

The client resolves Win32/DX entry points itself. The evidence is a set of plain
`"Xxx.dll"` + `"ApiName"` string clusters in `.rdata`, each adjacent to the
`GetProcAddress`/`LoadLibrary` failure text that consumes it. These are *string
anchors*, not import descriptors (`A-lazyload-clusters.json`, `A-name-anchors.json`).

| capability | DLL string (RVA) | APIs at the same cluster (RVA) |
|---|---|---|
| **D3D11** | `d3d11.dll` `0x3497B98` | `D3D11CreateDevice` `0x34942D0`, `0x3497BF0`, `0x35E2530`; `D3D11CreateDeviceAndSwapChain` `0x35E256B`; texts `pm_dx11::Instance::CreateDevice`, `CreateDeferredContext Failed`, `bcCreateThread Failed` |
| **D3D12** | `d3d12.dll` `0x34987E8` | `D3D12CreateDevice` `0x3498828`/`0x34989A0`, `D3D12SerializeRootSignature`, `D3D12SerializeVersionedRootSignature`, `D3D12EnableExperimentalFeatures` `0x3498888`, `D3D12GetDebugInterface` `0x34988A8`, `CPU/GPU validation requested but D3D12 Debug Interface is unavailable`, DRED text |
| **DXGI** | `dxgi.dll` `0x348C178` | `CreateDXGIFactory1` `0x348C1D0`/`0x348C8A0`, `CreateDXGIFactory2` `0x348C208`/`0x348C880`, `DXGIGetDebugInterface1` `0x348C220`, `DXGIDeclareAdapterRemovalSupport` `0x348C238`, `GetProcAddress` `0x348C1E8`, `Streamline Init failed` `0x348C1B8` |
| **NVIDIA Streamline / NGX** | NGX export block §6 | `Streamline` `0x3358E94`, `0x3358F39`, `0x348C1B8`, `0x348C8FB`; `error: failed to load %ls - will now try nvngx.dll` `0x3510478` |
| **GPU vendor (AMD)** | `atiadlxy.dll` `0x35E2458`, `atiadlxx.dll` `0x35E2468`, `atidxx32/64.dll` `0x35E24B8`/`0x35E24C8`, `aticfx32/64.dll` `0x35E24F0`/`0x35E2500`, `amdxc32/64.dll` `0x35E25D8`/`0x35E25E8` | `AmdDxExtCreate11`, `AmdExtRequestMgpuAppControl`, `AmdD3D11CreateDeviceExt`, `AmdD3D11CreateDeviceAndSwapChainExt`, `AmdExtD3DCreateInterface` |
| **GPU enumeration / KMT** | `gdi32.dll` `0x35E2590` | `D3DKMTQueryAdapterInfo` `0x35E25A0`/`0x350FE20`, `D3DKMTOpenAdapterFromLuid` `0x35E25B8`, `D3DKMTEnumAdapters` `0x350FE08`/`0x350FE38`/`0x35E26B0`, `VEN_`/`DEV_`/`REV_` |
| **Device / driver store** | SetupAPI by name | `SetupDiGetClassDevsW`, `SetupDiDestroyDeviceInfoList`, `SetupDiEnumDeviceInfo`, `SetupGetInfDriverStoreLocationW`, `PathRemoveFileSpecW` |
| **Debug / dump** | `dbghelp.dll` `0x34B4EB0` | `MiniDumpWriteDump` `0x38401F6`, `EnumerateLoadedModules64` `0x38401DA`, `OutputDebugStringW` `0x3479660` |
| **Registry** | `advapi32.dll` `0x2F8BD38` | `RegLoadMUIStringW` `0x2F8BD48` |
| **Filesystem / IO** | kernel32/kernelbase by name | `CreateFileA` `0x3479140`, `CreateFileW` `0x3479150`, `CloseHandle` `0x3479128`, `GetFullPathNameW`, `GetFullPathNameA`, `GetTempPath2W`, `AreFileApisANSI`, `CharUpperW`, `LockFile`, `GetLastError` `0x3479310`, `GetProcAddress` `0x3479318`, `LoadLibraryA` `0x3479430`, `LoadLibraryW` `0x3479440` |
| **Process / memory** | `kernelbase.dll` `0x346FED0`, `ntdll.dll` `0x346FF08`, `kernel32.dll` `0x346FF38` | `VirtualAlloc2FromApp` `0x346FEE0`, `VirtualAlloc2` `0x346FEF8`, `NtAllocateVirtualMemoryEx` `0x346FF18`, `GetCurrentProcessorNumberEx` `0x346FF48`, `GetNumaProcessorNodeEx`, `GetNumaNodeProcessorMaskEx`, `GetNumaProcessorNode`; `SeLockMemoryPrivilege` `0x346FE88`; `psapi.dll` `0x34701B0` + `GetProcessMemoryInfo` `0x34701C0` |
| **Crypto** | `bcrypt.dll` `0x34701D8` | `BCryptGenRandom` `0x34701E8` (the only crypto primitive present by name) |
| **TLS / Schannel (libcurl)** | `secur32.dll` `0x35E3E98`, `security.dll` `0x35E3E88` | `InitSecurityInterfaceA` `0x35E3EA8`/`0x344A5F8`, plus libcurl texts (`CURLOPT_SSLVERSION`, `PRNG seeding failed`) |
| **COM / WinRT** | `ComBase.dll` `0x3295D20` | `RoGetActivationFactory` `0x3295D50`, `WindowsCreateStringReference`; `Windows.Networking.dll` `0x344AC90` |
| **Input** | `xinput9_1_0.dll` `0x3295DB8` | `XInputGetState` `0x3295DC8`, `XInputSetState` `0x3295DD8` |
| **RGB peripherals** | `RzChromaSDK64.dll` `0x3295F00` | `Init`, `CreateKeyboardEffect`, `CreateHeadsetEffect`, `CreateMousepadEffect`, `CreateMouseEffect`, `CreateChromaLinkEffect`, `QueryDevice`, `UnInit` |
| **DPI / shell** | `shcore.dll` `0x331D3A8` | `GetDpiForMonitor` `0x331D3B8` (`ImGui Platform` text follows) |
| **Signature verification** | by name | `WinVerifyTrust` `0x3358E60`, `0x350FB68` |
| **System info** | `ntdll.dll` | `NtQuerySystemInformation` `0x349A790` |
| **Timing** | kernel32 | `QueryPerformanceCounter` `0x34794A8`, `GetTickCount64` `0x3479620` |
| **Locale / IME (CN)** | `PicFace64.dll` `0x328C3C0` | `QQPINYIN.IME`, and **`-httpurl https://excp.battlenet.com.cn/submit`** `0x328C421` |
| **Engine internals** | — | `prism/libxell.dll` `0x331EDB0`, `"BlizzardNetLoopback_%lu_%u.pipe"`, `"NetThread %d"`, `"High Tick Input Thread"` |

**Absent by name (observed, 0 hits):** `IsDebuggerPresent`,
`CheckRemoteDebuggerPresent`, `NtQueryInformationProcess`,
`NtSetInformationThread`, `CreateToolhelp32Snapshot`, `Process32FirstW`,
`CreateRemoteThread`, `NtCreateThreadEx`, `SuspendThread`, `VirtualProtect`,
`EtwEventWrite`, `NtTraceEvent`, `SetUnhandledExceptionFilter`,
`AddVectoredExceptionHandler`, `GetAdaptersAddresses`. Anything of that kind in
this build is not reachable by a plain string search — it would have to arrive via
`GetProcAddress` with a constructed name, or through the 624 wiped import names.

### 8.1 The 20 most significant items with addresses

| # | item | anchor | why it matters |
|---|---|---|---|
| 1 | `Overwatch_loader.dll!#1` (only real import) | desc `0x38413B8`, ILT `0x3841858`, IAT `0x2F2D2C0` | the module is a *payload*; the loader owns startup and import resolution |
| 2 | entry-point trampoline → `[0x143B79570]` | code `0x540FD0`, slot RVA `0x3B79570` | real entry supplied at runtime; slot is 0 in the file |
| 3 | `dbghelp.dll!MiniDumpWriteDump` | hint-name `0x38401F6`, IAT `0x143B79488` | crash dumps of the live client |
| 4 | `dbghelp.dll!EnumerateLoadedModules64` | hint-name `0x38401DA`, IAT `0x143B79480` | module list for the dump |
| 5 | TLS callback array → `ret 0` stub | dir `0x3619600`, array `0x2F7A948`, stub `0x53A420` | static TLS callbacks neutralised |
| 6 | `__guard_check_icall_fptr` → same `ret 0` | `0x2F2E548` → `0x14053A420` | CFG call checks are a no-op |
| 7 | `__guard_dispatch_icall_fptr` → `jmp rax` | `0x2F2E558` → `0x142EFE0A0` | dispatch present, function table absent |
| 8 | `GuardCFFunctionTable = 0`, `GuardFlags = 0x100` | `0x3614C50+0x80/0x90` | no CFG table despite CF instrumentation |
| 9 | 624 wiped import names | IAT `0x2F2D000..0x2F2E548` → `.idata$4` `0x3842C48..0x3845F58` | the API surface is hidden |
| 10 | `D3D12SDKVersion = 608`, `D3D12SDKPath = ".\D3D12\"` | `0x348F4F0`, `0x3AB61E8`→`0x348FBD8` | client ships its own Agility SDK |
| 11 | `NvOptimusEnablement = 1`, `AmdPowerXpress… = 1` | `0x3846310`, `0x3846314` | discrete-GPU forcing |
| 12 | NGX (DLSS) static link, 41 exports | `0x283B530..0x283FF80` | NVIDIA upscaling / ray reconstruction |
| 13 | AMD AGS static link, 30 exports | `0x2C093D0..0x2C0DF90` | AMD DX11/DX12 driver extensions |
| 14 | `NtAllocateVirtualMemoryEx`, `VirtualAlloc2(+FromApp)`, `SeLockMemoryPrivilege` | `0x346FF18`, `0x346FEE0`, `0x346FEF8`, `0x346FE88` | large/huge-page allocator (mimalloc) |
| 15 | `BCryptGenRandom` | `0x34701E8` | only named RNG source |
| 16 | `WinVerifyTrust` | `0x3358E60`, `0x350FB68` | Authenticode checks made by the client |
| 17 | `D3DKMTEnumAdapters` / `QueryAdapterInfo` / `OpenAdapterFromLuid` | `0x350FE08`, `0x35E25A0`, `0x35E25B8` | adapter enumeration outside DXGI |
| 18 | `RzChromaSDK64.dll` effect API | `0x3295F00` | RGB peripheral integration |
| 19 | `RoGetActivationFactory`, `Windows.Networking.dll` | `0x3295D50`, `0x344AC90` | WinRT + Blizzard loopback pipe |
| 20 | `https://excp.battlenet.com.cn/submit` | `0x328C421` | CN build identity / crash upload |
## 9. TLS directory — RVA `0x3619600`, size `0x28` — observed

| field | raw value | as RVA |
|---|---|---|
| `StartAddressOfRawData` | `0x143647F10` | `0x3647F10` |
| `EndAddressOfRawData` | `0x143648100` | `0x3648100` (extent `0x1F0` = 496 bytes) |
| `AddressOfIndex` | `0x144229528` | `0x4229528` (`.data` **BSS tail**, currently 0) |
| `AddressOfCallBacks` | `0x142F7A948` | `0x2F7A948` |
| `SizeOfZeroFill` | `0` | — |
| `Characteristics` | `0x00500000` | alignment field `5` → 16-byte aligned; no `ZEROFILL` |

Callback array at RVA `0x2F7A948` (`.CRT$XLA`, `$XLC`, `$XLD` per the chunk map,
§10.3):

| slot | RVA | VA | value | target |
|---|---|---|---|---|
| 0 | `0x2F7A948` | `0x142F7A948` | `0x14053A420` | RVA `0x53A420` |
| 1 | `0x2F7A950` | `0x142F7A950` | `0x14053A420` | RVA `0x53A420` |
| 2 | `0x2F7A958` | `0x142F7A958` | `0x14053A420` | RVA `0x53A420` |
| 3 | `0x2F7A960` | `0x142F7A960` | `0` | terminator |

All three slots carry `DIR64` fixups (§12), so they are genuine relocated pointers.

### 9.1 Disassembly of the callback — capstone, x86-64 — observed

```
0x14053a420  c2 00 00        ret 0
```

Surrounding bytes `0x53A408..0x53A440`:
`41 5c 5d c3 | cc cc cc cc cc cc cc cc cc cc cc cc | c2 00 00 | cc cc cc …`
— the stub sits alone in `int3` padding between two real functions.

**What it does: nothing.** It calls no import, stores nothing, touches no memory.
It is **not** covered by `.pdata` (§13), i.e. it is not a compiler-generated
function. Three identical callback slots pointing at a one-instruction `ret 0` is
what a post-link "neutralise the TLS callbacks" patch looks like (**inference**) —
the alternative (three CRT `.CRT$XL*` initialisers that all happen to be `ret`) is
not how MSVC emits them. The same address is also the
`__guard_check_icall_fptr` value (§7.2), so the CFG call check is the same no-op.

### 9.2 TLS raw data — observed

`0x3647F10 .. 0x3648100`, 496 bytes, only two non-zero qwords:

| RVA | value | meaning |
|---|---|---|
| `0x3647F30` | `0x000000014346ECC0` | VA → RVA `0x346ECC0` (`.rdata`, table of small ints `be080000 2f000000 ca020000 80000000 …`) |
| `0x3647F60` | `0x0000000080000000` | literal `0x80000000` initialiser |

Everything else is zero. `AddressOfIndex` is in the BSS tail, so the TLS index is
created at load (normal).

## 10. Debug directory — RVA `0x361942C`, size `0x54` (3 × 28 bytes) — observed

| # | Type | SizeOfData | AddressOfRawData | PointerToRawData | payload |
|---|---|---:|---|---|---|
| 0 | **2 = CODEVIEW** | `0x51` | `0x36478B8` | `0x36460B8` | RSDS |
| 1 | **12 = VC_FEATURE** | `0x14` | `0x364790C` | `0x364610C` | 5 dwords |
| 2 | **13 = POGO** | `0x598` | `0x3647920` | `0x3646120` | section-contribution list |

All three: `TimeDateStamp = 0x6AC6F464`, versions 0, `Characteristics = 0`. No
`OMAP_TO_SRC`/`OMAP_FROM_SRC`, no `FPO`, no `PDBCHECKSUM`, no
`EX_DLLCHARACTERISTICS`, no `EMBEDDED_PORTABLE_PDB`.

### 10.1 CodeView (RSDS) — observed

| field | value |
|---|---|
| signature | `"RSDS"` |
| GUID | `{5E3D77CA-75A7-4350-A446-35D1C22F27FC}` (raw `CA773D5EA7755043A44635D1C22F27FC`) |
| Age | `1` |
| PDB path (exact) | **`D:\Madness\production\Worker\2_25_0_1\_Bin\Overwatch.pdb`** |

Build agent **`Madness`**, branch `production\Worker`, build tag `2_25_0_1` (a
2.25.0.1 worker build). The PDB is not embedded — 0 bytes follow the path string,
so symbols cannot be recovered from this file.

### 10.2 VC_FEATURE — 20 bytes at RVA `0x364790C` — observed

`00 00 00 00 | ec 15 00 00 | 09 14 00 00 | 00 00 00 00 | 83 01 00 00`
→ dwords `0x00000000`, `0x000015EC`, `0x00001409`, `0x00000000`, `0x00000183`.

The field naming of MS's VC_FEATURE record is not public, so only the raw values
are stated. `0x1409` is suggestive of a "14.09"-style toolset encoding and
`0x183 = 0b1_1000_0011` (bits 0,1,7,8) *would* be feature bits if that is what it
is — **not claimed**. Whatever it encodes does not change the facts in §11:
`DllCharacteristics.GUARD_CF` is clear and `GuardCFFunctionTable` is null.

### 10.3 POGO / LCTG — 1,432 bytes at RVA `0x3647920` — observed

Layout: repeated **`{ NUL-terminated name padded to 4 } + u32 RVA + u32 size`**,
73 records, each contiguous with the next (`rva + size == next rva`), covering the
whole image. The first record has an empty name and covers `.text`
`0x1000..0x3D440`; the last is `.rsrc$01` at `0x477C2E0` size `0xCDD0` → ends
`0x47890B0`.

This is a **linker chunk / section-contribution map** for the linked image, and it
is the single most useful structure here for naming address ranges. Full list in
`A-tls-debug.json`. Anchors used in this report:

| chunk | RVA | size |
|---|---|---|
| `.text` | `0x3D440` | `0x4FCAA0` |
| `.text$di` | `0x539EE0` | `0x29C41B0` |
| `.text$mn` / `$mn$00` / `$mn$21` | `0x2EFE090` / `0x2EFE280` / `0x2EFEE60` | `0x1F0` / `0xBE0` / `0x28A0` |
| `.text$x` | `0x2F01700` | `0x2ACD3` |
| `.text$yd` | `0x2F2D000` | `0x1548` |
| `.idata$5` | `0x2F2E548` | `0x38` |
| `.00cfg` | `0x2F2E580` | `0x8` |
| `.CRT$XCA` … `.CRT$XTZ` | `0x2F2E588` … `0x2F7AA00` | … |
| `.rdata` / `.rdata$T` / `.rdata$r` | `0x3619480` / `0x3619628` / `0x361BD04` | `0x180` / `0x26DC` / `0x2BA24` |
| `.rdata$voltmd` | `0x3647728` | `0x10` |
| `.rdata$zETW0/1/2/9` | `0x3647738` / `0x3647887` / `0x36478B7` / `0x36478B8` | `0x14F` / `0x30` / `1` / `0x638` |
| `.tls` / `.tls$ZZZ` | `0x3647F20` / `0x3648110` | `0x1E0` / `0x1F7F58` |
| `.xdata` | `0x3840068` | `0x118` |
| `.didat$2/3/4/6/7` | `0x38401A0`/`0x38401C0`/`0x38401D8`/`0x3840208`/`0x3840330` | 32/24/48/296/`0x1088` |
| `.edata` | `0x38413B8` | `0x1CC` |
| `.idata$2` / `.idata$3` | `0x3841584` / `0x3841598` | `0x14` / `0x1548` |
| `.idata$4` | `0x3842AE0` | `0x3478` |
| `.idata$6` | `0x3846000` | `0x332280` |
| `.data` / `.data$rs` / `.didat$5` | `0x3B78280` / `0x3B79480` / `0x3B794C0` | `0x1050` / `0x40` / `0x990EFC` |
| `.bss` | `0x450B000` | `0x24D968` |
| `.pdata` / `_RDATA` / `.rodata` / `.rsrc$01` | `0x4759000` / `0x477A000` / `0x477C000` / `0x477C2E0` | `0x202E0` / `0x1260` / `0x2E0` / `0xCDD0` |

Caveat, observed: this map is **not** the shipped layout — it names `0x2F2D000`
`.text$yd` (WPP) although the IAT directory lives there, it puts `.bss` where the
shipped `.pdata` is, and `.reloc` is absent from it entirely. It is the
*pre-protection* link map. It is still accurate for the `.data`/`.rdata` tail
anchors (`.data$rs` = the delay-import IAT at `0x3B79480`; `.didat$5` ends exactly
at the BSS tail end `0x450A3BC`).

## 11. Load config — RVA `0x3614C50`, size `0x140` — observed

`Size = 0x140`, `TimeDateStamp = 0`, versions 0, `GlobalFlagsClear/Set = 0`,
`CriticalSectionDefaultTimeout = 0`, `DeCommitFreeBlockThreshold = 0`,
`DeCommitTotalFreeThreshold = 0`, `LockPrefixTable = 0`,
`MaximumAllocationSize = 0`, `VirtualMemoryThreshold = 0`,
`ProcessAffinityMask = 0`, `ProcessHeapFlags = 0`, `CSDVersion = 0`,
`DependentLoadFlags = 0`, `EditList = 0`.

Non-zero fields only:

| offset | field | value | as RVA |
|---|---|---|---|
| `0x000` | `Size` | `0x140` | — |
| `0x058` | **`SecurityCookie`** | `0x143AC5F40` | **`0x3AC5F40`** |
| `0x070` | `GuardCFCheckFunctionPointer` | `0x142F2E548` | `0x2F2E548` |
| `0x078` | `GuardCFDispatchFunctionPointer` | `0x142F2E558` | `0x2F2E558` |
| `0x090` | **`GuardFlags`** | `0x00000100` | — |
| `0x100` | (`GuardEHContinuationCount` slot) | `0x14361BD04` | `0x361BD04` ← **anomaly** |
| `0x118` | (`GuardXFGTableDispatchFunctionPointer` slot) | `0x142F2E550` | `0x2F2E550` |
| `0x120` | (`CastGuardOsDeterminedFailureMode` slot) | `0x142F2E560` | `0x2F2E560` |
| `0x128` | (`GuardMemcpyFunctionPointer` slot) | `0x142F2E568` | `0x2F2E568` |
| `0x130` | beyond documented struct | `0x142F2E570` | `0x2F2E570` |
| `0x138` | beyond documented struct | `0x142F2E578` | `0x2F2E578` |

Explicitly zero: `SEHandlerTable`/`SEHandlerCount` (`0x60`/`0x68`, expected on
x64), `GuardAddressTakenIatEntryTable`+`Count` (`0xA0`/`0xA8`),
`GuardLongJumpTargetTable`+`Count` (`0xB0`/`0xB8`), `DynamicValueRelocTable`
(`0xC0`, no ARM64X/CHPE), `CHPEMetadataPointer` (`0xC8`), `GuardRFFailureRoutine`
(`0xD0`), `GuardRFVerifyStackPointerFunctionPointer` (`0xD8`),
`HotPatchTableOffset` (`0xE0`), `EnclaveConfigurationPointer` (`0xE8`),
`VolatileMetadataPointer` (`0xF0` — although the chunk map has an
`.rdata$voltmd` at `0x3647728`), `GuardEHContinuationTable` (`0xF8`).

### 11.1 `GuardFlags = 0x100` — decode

| flag | bit | state |
|---|---|---|
| **`CF_INSTRUMENTED`** | `0x100` | **SET** |
| `CFW_INSTRUMENTED` | `0x200` | clear |
| `CF_FUNCTION_TABLE_PRESENT` | `0x400` | clear |
| `SECURITY_COOKIE_UNUSED` | `0x800` | clear |
| `PROTECT_DELAYLOAD_IAT` | `0x1000` | clear — the 2 dbghelp slots are unprotected |
| `DELAYLOAD_IAT_IN_ITS_OWN_SECTION` | `0x2000` | clear |
| `CF_EXPORT_SUPPRESSION_INFO_PRESENT` | `0x4000` | clear |
| `CF_ENABLE_EXPORT_SUPPRESSION` | `0x8000` | clear |
| `CF_LONGJUMP_TABLE_PRESENT` | `0x10000` | clear |
| `RF_INSTRUMENTED` / `RF_ENABLE` / `RF_STRICT` | `0x20000`/`0x40000`/`0x80000` | clear |
| `RETPOLINE_PRESENT` | `0x100000` | clear |
| `EH_CONTINUATION_TABLE_PRESENT` | `0x400000` | clear |
| `XFG_ENABLED` | `0x800000` | clear |

### 11.2 Guard CF table — there is none

`GuardCFFunctionTable = 0` and `GuardCFFunctionCount = 0`. No entry count, no sort
order, no RVA range, and therefore **no correlation with `.pdata`** is possible:
the table does not exist, even though `CF_INSTRUMENTED` is set and the
check/dispatch pointers are populated (both to stubs, §7.2).

A `.pdata` comparison was done anyway (§13): 201,246 functions, 90.1% of `.text`
covered, 3.0 MB of non-`0xCC` bytes living in unwind-less holes.

### 11.3 Security cookie — not in the BSS tail

`0x3AC5F40` lies in the **on-disk** part of `.data` (`0x3846000..0x3B79600`),
`0xA0C0` bytes before the tail starts at `0x3B79600`. Value at `0x3AC5F40`:
**`0x00002B992DDFA232`** — the well-known MSVC default `__security_cookie` seed, so
the field is present and unrandomised on disk and `__security_init_cookie` writes
the real value at load.

### 11.4 Load-config anomalies (observed, interpretation withheld)

* `0x100` holds a VA-shaped value (`0x14361BD04`, RVA `0x361BD04`) where the
  current SDK has `GuardEHContinuationCount`; read as a pointer it is exactly the
  start of the `.rdata$r` chunk (§10.3).
* `0x130` and `0x138` hold VAs into the guard-pointer block
  (`0x2F2E570`/`0x2F2E578`) although the documented struct ends before them.
* The whole `0x0F8..0x138` range is populated with pointers into the 7-slot
  `0x2F2E548` block. Either the struct follows an older SDK layout than the field
  names assume, or this region was rewritten by the protector. **Not resolved.**

## 12. Base relocations — RVA `0x478A000`, size `0xAD18C` — observed

| metric | value |
|---|---|
| blocks (`IMAGE_BASE_RELOCATION`) | **1,547** |
| entries total | **348,314** |
| type 10 `IMAGE_REL_BASED_DIR64` | **347,879** |
| type 3 `IMAGE_REL_BASED_HIGHLOW` | **0** (correct for x64) |
| type 0 `IMAGE_REL_BASED_ABSOLUTE` (padding) | **435** |
| bytes described | 347,879 × 8 = **2,782,032** (`0x2A74D0`) |
| pages touched | **1,547** (exactly one block per page, no page twice) |
| trailing slack in the directory | `0` — the blocks fill `0xAD18C` exactly |

Per-section destination of the DIR64 fixups (target RVA = page RVA + offset):

| section | fixups | share |
|---|---:|---:|
| `.rdata` | **307,700** | 88.5% |
| `.data` | **40,179** | 11.5% |
| `.text` | **0** | 0% |
| `.pdata`, `_RDATA`, `.rodata`, `.rsrc`, `.reloc`, headers | **0** | 0% |

Fixups pointing into the BSS tail (`0x3B79600..0x450A3BC`): **0** — consistent, the
tail is zero in the file so it cannot hold a baked-in address.

Highest-density pages (the maximum is 512 entries per block, `0x408` bytes):

| page RVA | fixups |
|---|---:|
| `0x2F2F000` | 512 |
| `0x2F30000` | 512 |
| `0x2F31000` | 512 |
| `0x2F32000` | 512 |
| `0x2F33000` | 512 |
| `0x2F34000` | 512 |
| `0x2F35000` | 512 |
| `0x2F36000` | 512 |

380 pages are exactly full at 512; the minimum is 1. First block `0x478A000` →
page `0x2F2E000`, 342 entries. Last block `0x4837150` → page `0x3B79000`, 26
entries. **There is no reloc block for page `0x2F2D000`** — the residual ILT/IAT
table holds no relocated pointers (§7.2), a deliberate difference from a normal
IAT.

Spot-checked anchors, all present as fixups: the 3 TLS callback slots
(`0x2F7A948/50/58`), 6 of the 7 guard-pointer slots
(`0x2F2E548/50/58/60/68/78`), and both dbghelp delay-IAT slots (`0x3B79480/88`).
The `SecurityCookie` slot has **no** fixup (it is a value, not a pointer).

### 12.1 Sanity check on every fixup target — observed

For all 347,879 DIR64 targets the 8 bytes at the target were read and decoded as a
64-bit value: **347,879 / 347,879 lie inside the image VA range
`0x140000000..0x144838000`; 0 are zero; 0 are out of range.** The relocation table
describes this exact image content — the strongest consistency result in this
report.

### 12.2 Zero fixups in `.text`

A 50 MB code section with **zero** absolute pointers is what `/GF`-style code
generation plus RIP-relative data access produces; it also means no jump table in
`.text` holds absolute addresses. Nothing in the reloc table is anomalous beyond
that.

## 13. `.pdata` / exception directory — RVA `0x450B000`, size `0x24D968` — observed

| metric | value |
|---|---|
| `RUNTIME_FUNCTION` entries (`BeginAddress`,`EndAddress`,`UnwindInfoAddress`) | **201,246** (2,414,952 / 12, no remainder) |
| sorted by `BeginAddress` | **yes** |
| duplicate begin addresses | 0 |
| entries with `Begin >= End` | 0 |
| overlapping entries | 0 |
| lowest begin / highest end | `0x1000` / `0x2F2C3B3` |
| sum of function extents | `0x2A80D00` (44,567,808 B) = **90.1%** of `.text` (`0x2F2B3D3`) |
| unwind-info RVAs | `0x3648110 .. 0x3840050`, **all** inside `.rdata` |
| chained unwind (`UnwindInfoAddress & 1`) | 0 |

Note on the field order: the second dword is `EndAddress` (exclusive), **not** a
length — reading it as a length produces nonsense (`0x540FD0` + `0xA81FB9`).

### 13.1 Entry point vs `.pdata`

`AddressOfEntryPoint = 0x540FD0` is **exactly the start** of entry #17683,
`[0x540FD0, 0x540FE9)` (25 bytes), `UnwindData = 0x3648218`. So the entry point is
a real, unwindable function — but a tiny one (§15).

The 16 unexplained bytes at `0x540FF0..0x540FFF` fall **outside** any
`RUNTIME_FUNCTION`: entry #17683 ends `0x540FE9`, the next entry begins `0x541000`.
They are `int3`-family padding, not code.

### 13.2 Unwind-less holes — the "hidden code" measure

| metric | value |
|---|---:|
| holes between consecutive `RUNTIME_FUNCTION`s | 114,977 |
| total hole bytes | 4,892,339 (`0x4AA473`) |
| holes ≥ `0x40` bytes | 8,579 |
| bytes in those holes | 3,830,139 |
| of the hole bytes: `0xCC` | 1,642,979 |
| of the hole bytes: other non-zero | **3,037,769** |

Largest holes (start RVA, length, first bytes):

| RVA | length | first bytes |
|---|---:|---|
| `0x34B6` | `0x33E3A` (212,538) | `cc…cc 0f 77 …` (`emms`) |
| `0x2F076FC` | `0xF4F4` | `cc cc cc cc 0f 57 c0 0f 11 05 …` (`xorps`) |
| `0x1189983` | `0xEAED` | `cc…` |
| `0x11EF1E8` | `0xEA98` | `cc… 81 f9 7c 6c …` (`cmp ecx,…`) |
| `0x524316` | `0xCD0A` | `cc… 80 3d …` (`cmp byte ptr…`) |
| `0x14BCD62` | `0xC95E` | `cc…` |
| `0x119850A` | `0xACD6` | `cc… 41 c6 01 01 …` |
| `0x174A23C` | `0xA9B4` | `cc… 33 d2 48 8d 05 …` |
| `0x4D73A2` | `0x96DE` | `cc…` |
| `0x164F755` | `0x889B` | `cc… 81 …` |

Read honestly: these gaps are (a) alignment/`int3` padding or (b) **executable code
with no unwind info** — 3.0 MB of non-`0xCC` bytes. Several disassemble as ordinary
code at the hole start (e.g. `0x2F076FC` → `0f 57 c0`), so (b) is real for many of
them. Whether the unwind entries were *removed* post-link or the code was *added*
post-link is not decidable from the bytes alone. This is the main open question of
the pass.

One concrete example: the exported AGS function `agsGetGPUInfo` (`0x2C09520`, 0x37
bytes) sits in such a hole. Neighbouring entries are `[0x2C094FC,0x2C09513)` and
`[0x2C09570,0x2C095A8)`, so `0x2C09513..0x2C09570` (93 bytes, containing
`agsGetGPUInfo` and `agsGetVersionNumber` at `0x2C09560`) has **no**
`RUNTIME_FUNCTION`, although `agsInitialize` at `0x2C09570` does and its code looks
ordinary (`40 57 41 56 48 81 ec f8 01 00 00 …`).

## 14. Cross-checks — observed

### 14.1 Every data directory lands inside a declared section

| dir | RVA | size | section | entirely inside |
|---|---|---|---|---|
| 0 Export | `0x3840330` | `0x1088` | `.rdata` | yes |
| 1 Import | `0x38413B8` | `0x1E0` | `.rdata` | yes |
| 2 Resource | `0x477C000` | `0xD0B0` | `.rsrc` | yes |
| 3 Exception | `0x450B000` | `0x24D968` | `.pdata` | yes |
| 4 Certificate | `0x3EA1400` | `0x28D0` | `.data` (on-disk part) | yes |
| 5 BaseReloc | `0x478A000` | `0xAD18C` | `.reloc` | yes |
| 6 Debug | `0x361942C` | `0x54` | `.rdata` | yes |
| 9 TLS | `0x3619600` | `0x28` | `.rdata` | yes |
| 10 LoadConfig | `0x3614C50` | `0x140` | `.rdata` | yes |
| 12 IAT | `0x2F2D000` | `0x1548` | `.rdata` (its very first byte) | yes |
| 13 DelayImport | `0x3840180` | `0x40` | `.rdata` | yes |

Directories 7, 8, 11, 14, 15 are null. All 11 non-null directories are
section-consistent and every size fits before its section's end.

### 14.2 `SizeOfImage`

`SizeOfImage = 0x4838000`. Highest section end = `.reloc` `0x478A000 + 0xAD18C` =
`0x483718C`, aligned up to `0x1000` = **`0x4838000`** — exact match. The file length
is also exactly `0x4838000`, so `SizeOfImage == filesize`; that holds only because
the file is RVA-flat (the disk twin is 10,448 bytes shorter — exactly the
certificate table).

`SizeOfHeaders = 0x400` and the first section RVA is `0x1000`, so `0x400..0x1000`
is never mapped — normal, and it is why the flat file carries 0xC00 present-but-
unmapped bytes between the headers and `.text`.

### 14.3 Other consistencies

* `NumberOfSections = 8` matches the 8 headers; the table ends at
  `0x270 + 8×40 = 0x3B0`, inside `SizeOfHeaders = 0x400`.
* `AddressOfEntryPoint` is inside `.text` and is a `.pdata` function start.
* Export `AddressOfFunctions`/`Names`/`NameOrdinals` all sit inside the export
  directory range and every ordinal index is `< 94`.
* Delay-import `hmod` (`0x422A8D8`) is in the `.data` BSS tail — a load-time slot,
  as expected.
* Every `DIR64` reloc target currently holds an in-image VA (§12.1).

## 15. Entry point — disassembly — observed

```
0x140540fd0  48 83 ec 28              sub  rsp, 0x28
0x140540fd4  48 8b 05 95 85 63 03     mov  rax, qword ptr [rip + 0x3638595]   ; -> 0x143B79570
0x140540fdb  48 85 c0                 test rax, rax
0x140540fde  74 02                    je   0x140540fe2
0x140540fe0  ff d0                    call rax
0x140540fe2  33 c0                    xor  eax, eax
0x140540fe4  48 83 c4 28              add  rsp, 0x28
0x140540fe8  c3                       ret
```

The referenced slot (`0x143B79570`, RVA `0x3B79570`) is in the on-disk part of
`.data` and holds **`0`**. So the entry point is a conditional call through a
zero-initialised function pointer: **as shipped, the entry point does nothing.**
Whatever performs startup must either write that slot before jumping here, or never
come through the PE entry point at all. This is the structural companion of the
single `Overwatch_loader.dll!#1` import (§7) and of the `ret 0` TLS callback (§9.1).

## 16. Where this leaves the import question

1. The PE import directory declares exactly one import:
   `Overwatch_loader.dll!#1` (`0x38413B8`, ILT `0x3841858`, IAT `0x2F2D2C0`).
2. Delay imports declare `dbghelp.dll` → `MiniDumpWriteDump`,
   `EnumerateLoadedModules64` (`0x3840180`, slots `0x3B79480/88`).
3. The IAT directory holds a 681-slot **residual** table: 23 nil-separated groups,
   658 imports (624 named, 34 ordinal), with no relocations of its own.
4. All 624 name pointers resolve into `0x3842C48..0x3845F46`, a `.rdata` window
   that is zero in this file *and* in `Overwatch_clean.exe`. The `.idata$4`
   hint/name table has been blanked; those names are **not recoverable from this
   artifact**.
5. The API surface the engine visibly uses is nevertheless anchorable: 36 DLL
   name strings and their API clusters in `.rdata` (§8), covering every
   DirectX/vendor/debug/input/crypto dependency.

## 17. Headline numbers

| quantity | value |
|---|---|
| file size / `SizeOfImage` | 75,726,848 (`0x4838000`) — identical |
| sections | 8, all data directories section-consistent |
| machine / subsystem / linker | `0x8664` / GUI / 14.44, `DllCharacteristics 0x8160` |
| Rich | 36 pairs, 6,518 objects, key `0x49052DBA`, 4,110 objects at build 35208 |
| exports | 94 slots / **76 names**, base 1, 0 forwarders, no plugin API |
| imports declared | **1** (`Overwatch_loader.dll!#1`) |
| delay imports | **2** (`dbghelp.dll`) |
| residual IAT | 681 slots, 23 groups, 658 imports, 624 names wiped |
| TLS callbacks | 3 slots → one `ret 0` at `0x53A420`, not in `.pdata` |
| debug entries | 3 (RSDS, VC_FEATURE, POGO); PDB `D:\Madness\production\Worker\2_25_0_1\_Bin\Overwatch.pdb` |
| load config | `Size 0x140`, `GuardFlags 0x100`, `GuardCFFunctionTable 0`, cookie `0x3AC5F40` = `0x2B992DDFA232` |
| relocations | 1,547 blocks, 348,314 entries (347,879 DIR64 / 435 ABS), every target valid |
| `.pdata` | 201,246 functions, 90.1% of `.text`, 0 overlaps |
| unwind-less `.text` | 4,892,339 bytes in 114,977 holes (3,037,769 non-`0xCC` bytes) |

## 18. Open questions raised by this pass

1. **Who writes `0x143B79570`?** The entry point dereferences a zeroed `.data`
   slot that nothing in this file writes. Needs the loader's code.
2. **Are the 624 wiped import names recoverable?** Not from this file, not from
   `Overwatch_clean.exe`. A warm-process memory dump is the only route — the RVA
   table survives, so the names would come back by association.
3. **Was `.pdata` trimmed?** 3.0 MB of non-`0xCC` bytes live in unwind-less holes
   and several disassemble as ordinary code. Decide by comparing a warm process
   image's `.pdata` with the file's.
4. **Why `CF_INSTRUMENTED` with no CF table, and `GUARD_CF` clear in
   `DllCharacteristics`?** Consistent with "tables removed after linking", not
   proven.
5. **What fills the `.data` BSS tail (`0x3B79600..0x450A3BC`, 25.2 MB)?**
   Including `g_pAKPluginList` (`0x4293A38`) and the TLS index (`0x4229528`).

## 19. Raw data files

`A-headers.json` (DOS/NT/optional/sections/data directories), `A-rich.json`,
`A-exports.json`, `A-imports.json` (descriptor + delay imports + thunks),
`A-iat-groups.json`, `A-lazyload-clusters.json`, `A-name-anchors.json`,
`A-tls-debug.json` (TLS + 3 debug entries + 73 POGO records), `A-loadconfig.json`,
`A-revoc.json` (= `A-reloc.json`, all 1,547 blocks), `A-reloc-sanity.json`,
`A-pdata.json`, `A-dd-sections.json`, `A-rdata-strings.json` (23,048 strings).
