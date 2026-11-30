# C - MSVC RTTI, vtables and C++ class structure of `module_offline.bin`

Image: `dev/data/offline_recover/module_offline.bin` - PE32+ x86-64, image base `0x140000000`, 75,726,848 bytes, RVA-flat (file offset == RVA). Every RVA below is an offset in that file and every absolute address is `0x140000000 + RVA`.

Every number was produced by the scripts in `analysis/scripts/` (`s1_*` ... `s14_*`); the raw intermediates are the `out_*.json` files next to this report. Nothing is copied from another document.

## 0. Verdict in one page

* **79 TypeDescriptors** exist in the whole image - and **none of them is a game class**. They belong to five namespaces only: `Enlighten` (48), `Geo` (10), global/unnamespaced third-party (12), `AK` (Wwise, 5), `std` (4).
* **67 Complete Object Locators**, all with `signature == 1`, all with `pSelf == own RVA`, all in one contiguous 0x26d4-byte block at `.rdata 0x3619628..0x361bcfc`.
* **67 vtables**, exactly one per COL, all in `.rdata 0x34a2210..0x35e3880`, **774 virtual slots**. Every slot target validates as code: 560 are `.pdata` function starts, 214 are leaf functions with no `.pdata` entry.
* **RTTI is switched off for the game code (`/GR-`).** The evidence is not the low COL count alone - it is that the image contains **zero `.?A` mangled names outside those 79**: `.text`, `.rdata`, `.pdata`, `_RDATA`, `.rodata`, `.rsrc` and `.reloc` hold not one occurrence of the RTTI name prefix. A class with RTTI always carries its mangled name in the image, so the game's classes have none.
* Consequence: **the game's class structure cannot be enumerated from RTTI.** What this report enumerates is the third-party C++ surface (Geomerics Enlighten, Geomerics `Geo`, Audiokinetic Wwise, Dolby Atmos Wwise plugin). `C-classes.csv` is that surface, complete: 67 classes, 100 %.
* RTTI-free vtables are still visible as runs of `.text` pointers in `.rdata`: **296,847 code-pointer qwords in 2,551 runs**; the 774 RTTI-described slots are 0.26 % of them. The largest two runs (40,030 and 39,016 slots) are far too big for one class, so each is a *chain* of vtables and/or plain function-pointer tables. Without cross-references the split points cannot be recovered (see section 10).
* C++ exception handling is present but rare: **89 uncompressed `FuncInfo` records** (2 x magic `0x19930520`, 87 x `0x19930522`) plus a compressed (`__CxxFrameHandler4`) family used by ~960 functions. 8 distinct unwind handlers; 8,789 of 201,246 functions carry an EHANDLER/UHANDLER flag, and the dominant handler is the stack-cookie checker.
* `.data`'s initialised part is 820 pages / 419,520 qwords; 9.6 % of those qwords are in-image pointers and **zero** point at a COL, a vtable start or a TypeDescriptor. The BSS tail `0x3b79600..0x450a3bc` (10,030,524 bytes) is entirely zero.
* Zero names failed to demangle (79/79 decoded; the numeric-alphabet assumption is cross-validated in section 2.4).

## 1. Method (so every count can be re-derived)

| step | script | rule that decides a hit |
|---|---|---|
| `.pdata` index | `img.py` | 12-byte `RUNTIME_FUNCTION` walk over `0x450b000..0x474c968`, stop at `(0,0,0)`; **201,246** entries, monotonic, non-overlapping |
| TypeDescriptor scan | `s1_typedesc.py` | bytes `.?A` at `N`; `u64(N-0x10)` is an in-image pointer; `N-0x08..N` all zero; name printable and NUL-terminated |
| COL scan | `s2_cols.py` | 4-byte-aligned `u32 == 1` **and** `u32(r+0x14) == r` (signature 1 + `pSelf == own RVA`) |
| vtable search | `s3_vtables.py` | every 8-byte-aligned qword in `.rdata` / `.data`-init whose value is `0x140000000 + COL_RVA`; that position **is** the vtable start (it is `vtable[-1]`) |
| slot run | `s4_slots.py` | consecutive qwords from `vtable+8` that are `.text` addresses; the first non-`.text` qword ends the vtable |
| slot validation | `s8_final.py` | target inside `.text` **and** (`= .pdata start`, or inside `.pdata` [0 seen], or *leaf*: not in `.pdata` but preceded by `0xCC` padding or a `0xC3` `ret`) |
| hierarchy | `s6`, `s8` | CHD = `COL.pClassDescriptor` (65 of 67 sit at `COL+0x28`); BCA = `u32[CHD+0x0C]`; BCD = 28 bytes |
| demangling | `demangle.py` | recursive descent; **the parse must consume the whole mangled string**, otherwise the mangled form is kept |
| FuncInfo | `s5_funcinfo.py`, section 8.2 | dword `0x19930520` / `0x19930521` / `0x19930522` |
| unwind handlers | `s10_unwind.py` | `UNWIND_INFO` flag bits 0/1, handler RVA after the unwind codes |
| `.data` survey | `s9_data.py` | per 4 KiB page: nonzero qwords, qwords inside `0x140000000..0x148380000`, and their target section |

Labels: **observed** = read from bytes by the rule above; **inferred** = a conclusion drawn from a pattern.

## 2. TypeDescriptors

### 2.1 Where they are

All 79 live in `.data`, not in `.rdata`:

| region | RVAs | count |
|---|---|---|
| isolated | `0x3ad8510` | 1 (`CSingletonCriticalSection`) |
| contiguous group | `0x3b78280 .. 0x3b79450` | 78 |

The group ends 0x180 bytes before the `.data` initialised/BSS boundary at `0x3b79600`: the whole third-party RTTI group is the last thing the linker put into `.data`. **Observed.** MSVC normally emits `??_R0` TypeDescriptors into `.rdata`; here they are in `.data`. Explaining why needs the link map, which this image does not carry - **open** (section 12).

All 79 share **one** `type_info` vftable pointer, `0x1434a31a8` (`.rdata 0x34a31a8`) - the image's `??_7type_info@@6B@`. **Observed.**

### 2.2 The 79 names, demangled

`C-classes.csv` carries all of them with RVAs; this is the demangled view with the RTTI plumbing each one got. `-` in the COL/vtable columns means the type carries a TypeDescriptor but no vtable of its own (pure interface, mixin, or a type reached only through `typeid` / `dynamic_cast`).

| # | demangled | kind | TypeDescriptor | COL | vtable | slots |
|---:|---|---|---|---|---|---:|
| 1 | `CSingletonCriticalSection` | class | `0x3ad8510` | `0x361bc90` | `0x35e3880` | 1 |
| 2 | `std::exception` | class | `0x3b78280` | `0x3619628` | `0x34a2210` | 2 |
| 3 | `std::logic_error` | class | `0x3b782a8` | `0x36196a0` | `0x34a2250` | 2 |
| 4 | `std::length_error` | class | `0x3b782d0` | `0x3619720` | `0x34a2268` | 2 |
| 5 | `std::bad_exception` | class | `0x3b782f8` | `0x3619820` | `0x34a33d0` | 2 |
| 6 | `DGTFProcessorFXVSA714HP` | class | `0x3b78320` | `0x3619cb0` | `0x3549498` | 4 |
| 7 | `IDGTFProcessorFXVSA<float, 12>` | class | `0x3b78350` | - | - | - |
| 8 | `DGTFProcessorFXVSA8144HP` | class | `0x3b78388` | `0x3619d80` | `0x35494c0` | 4 |
| 9 | `IDGTFProcessorFXVSA<float, 17>` | class | `0x3b783b8` | - | - | - |
| 10 | `DGTFProcessorFXVSAHPImpl<12, 0>` | class | `0x3b783f0` | `0x3619e50` | `0x35494f0` | 4 |
| 11 | `DGTFProcessorFXVSAHPImpl<17, 0>` | class | `0x3b78430` | `0x3619ed0` | `0x3549518` | 4 |
| 12 | `Geo::NonCopyable` | class | `0x3b78470` | - | - | - |
| 13 | `Geo::IGeoInputStream` | class | `0x3b78498` | `0x3619fc8` | `0x35bc188` | 7 |
| 14 | `Geo::IGeoReleasable` | class | `0x3b784c8` | `0x361a040` | `0x35bc1c8` | 2 |
| 15 | `Geo::IGeoSerialisable` | class | `0x3b784f8` | - | - | - |
| 16 | `Enlighten::IProbeSetManager` | class | `0x3b78528` | `0x361a120` | `0x35c0540` | 12 |
| 17 | `Enlighten::ProbeSetManagerVoxel` | class | `0x3b78560` | `0x361a198` | `0x35c05a8` | 12 |
| 18 | `Enlighten::IMeshSimpOutput` | class | `0x3b78598` | - | - | - |
| 19 | `Enlighten::MeshSimpOutput` | class | `0x3b785c8` | `0x361a280` | `0x35c1df8` | 27 |
| 20 | `Enlighten::EnlightenProfile` | class | `0x3b785f8` | `0x361a318` | `0x35c2768` | 1 |
| 21 | `Enlighten::BaseCubeMap` | class | `0x3b78630` | `0x361a390` | `0x35c2778` | 10 |
| 22 | `Enlighten::BaseSystem` | class | `0x3b78660` | `0x361a418` | `0x35c2a80` | 12 |
| 23 | `Enlighten::BaseProbeSet` | class | `0x3b78690` | `0x361a4a0` | `0x35c33a8` | 5 |
| 24 | `Enlighten::BaseEnvironment` | class | `0x3b786c0` | `0x361a528` | `0x35c3140` | 4 |
| 25 | `Enlighten::BaseDynamicObject` | class | `0x3b786f0` | `0x361a5b0` | `0x35c2cd8` | 8 |
| 26 | `Enlighten::LightMethodSelector` | class | `0x3b78728` | `0x361a638` | `0x35c3ca8` | 3 |
| 27 | `Enlighten::ISystemSolutionSpace` | class | `0x3b78760` | - | - | - |
| 28 | `Enlighten::IUpdateManagerWorker` | class | `0x3b78798` | `0x361a710` | `0x35c2870` | 51 |
| 29 | `Enlighten::BaseSystemSolutionSpace` | class | `0x3b787d0` | `0x361a788` | `0x35c2a10` | 13 |
| 30 | `Enlighten::CpuSystem` | class | `0x3b78808` | `0x361a818` | `0x35c39b0` | 25 |
| 31 | `Enlighten::CpuCubeMap` | class | `0x3b78838` | `0x361a8a8` | `0x35c2b88` | 11 |
| 32 | `Enlighten::CpuDynamicObject` | class | `0x3b78868` | `0x361a938` | `0x35c2ea8` | 8 |
| 33 | `Enlighten::CpuEnvironment` | class | `0x3b788a0` | `0x361a9c8` | `0x35c32b8` | 4 |
| 34 | `Enlighten::CpuSystemSolutionSpace` | class | `0x3b788d0` | `0x361aa58` | `0x35c3870` | 16 |
| 35 | `Enlighten::CpuUpdateManager` | class | `0x3b78908` | `0x361aaf0` | `0x35c4720` | 71 |
| 36 | `Enlighten::BaseUpdateManager` | class | `0x3b78940` | `0x361ae28` | `0x35c3f78` | 71 |
| 37 | `Enlighten::IUpdateManager` | class | `0x3b78978` | - | - | - |
| 38 | `Enlighten::Command` | class | `0x3b789a8` | `0x361ac50` | `0x35c3f48` | 2 |
| 39 | `Enlighten::BaseWorker` | class | `0x3b789d0` | `0x361acc8` | `0x35c3d78` | 57 |
| 40 | `Enlighten::WorkerFunctionCommand` | class | `0x3b78a00` | `0x361ad48` | `0x35c3f60` | 2 |
| 41 | `Enlighten::IThreadGroup` | class | `0x3b78a38` | - | - | - |
| 42 | `Enlighten::WorkerFunctionParameterCommand<Enlighten::UpdateManagerWorkerProperties>` | class | `0x3b78a70` | `0x361ae50` | `0x35c4528` | 2 |
| 43 | `Enlighten::WorkerFunctionParameterCommand<Enlighten::BaseSystem *>` | class | `0x3b78ae0` | `0x361aed0` | `0x35c4540` | 2 |
| 44 | `Enlighten::WorkerFunctionParameterCommand<Enlighten::BaseProbeSet *>` | class | `0x3b78b40` | `0x361af50` | `0x35c4558` | 2 |
| 45 | `Enlighten::WorkerFunctionParameterCommand<Enlighten::BaseCubeMap *>` | class | `0x3b78ba0` | `0x361afd0` | `0x35c4618` | 2 |
| 46 | `Enlighten::WorkerFunctionParameterCommand<Enlighten::BaseDynamicObject *>` | class | `0x3b78c00` | `0x361b050` | `0x35c4630` | 2 |
| 47 | `Enlighten::WorkerFunctionParameterCommand<Enlighten::RemoveInfo>` | class | `0x3b78c70` | `0x361b0d0` | `0x35c4648` | 2 |
| 48 | `Enlighten::WorkerFunctionParameterCommand<Geo::GeoGuid>` | class | `0x3b78cd0` | `0x361b150` | `0x35c4660` | 2 |
| 49 | `Enlighten::WorkerFunctionParameterCommand<Enlighten::UpdateEnvironmentInfo>` | class | `0x3b78d20` | `0x361b1d0` | `0x35c4678` | 2 |
| 50 | `Enlighten::WorkerFunctionParameterCommand<Enlighten::SetVisibilityBitsInfo>` | class | `0x3b78d90` | `0x361b250` | `0x35c4690` | 2 |
| 51 | `Enlighten::WorkerFunctionParameterCommand<int>` | class | `0x3b78e00` | `0x361b2d0` | `0x35c46a8` | 2 |
| 52 | `Enlighten::WorkerFunctionParameterCommand<Enlighten::SetLightBankUpdateCounterInfo>` | class | `0x3b78e50` | `0x361b350` | `0x35c46c0` | 2 |
| 53 | `Enlighten::WorkerFunctionParameterCommand<Enlighten::SetProbeSetTransformInfo>` | class | `0x3b78ec0` | `0x361b3d0` | `0x35c46d8` | 2 |
| 54 | `Enlighten::WorkerFunctionParameterCommand<Enlighten::IProbeSetManager *>` | class | `0x3b78f30` | `0x361b450` | `0x35c46f0` | 2 |
| 55 | `Enlighten::WorkerFunctionParameterCommand<Enlighten::ReleaseSystemSolutionSpacesInfo>` | class | `0x3b78fa0` | `0x361b4d0` | `0x35c4708` | 2 |
| 56 | `Enlighten::CpuWorker` | class | `0x3b79010` | `0x361b550` | `0x35c4960` | 59 |
| 57 | `Enlighten::CpuWorkerQuitCommand` | class | `0x3b79040` | `0x361b5d8` | `0x35c5818` | 2 |
| 58 | `Enlighten::FlushCommand` | class | `0x3b79078` | `0x361b658` | `0x35c4d28` | 2 |
| 59 | `Enlighten::MultithreadCpuWorkerCommon` | class | `0x3b790a8` | `0x361b6d8` | `0x35c4d40` | 69 |
| 60 | `Enlighten::MultithreadCpuWorker` | class | `0x3b790e8` | `0x361b768` | `0x35c4f70` | 69 |
| 61 | `Enlighten::DefaultThreadGroup` | class | `0x3b79120` | `0x361b800` | `0x35c51a0` | 6 |
| 62 | `Enlighten::BaseAlbedoHandler` | class | `0x3b79158` | `0x361b890` | `0x35c5c40` | 6 |
| 63 | `Enlighten::CpuAlbedoHandler` | class | `0x3b79190` | `0x361b908` | `0x35c5c78` | 6 |
| 64 | `Geo::MemoryAllocator` | class | `0x3b791c8` | `0x361b988` | `0x35c5ea0` | 9 |
| 65 | `Geo::IGeoStream` | class | `0x3b791f8` | - | - | - |
| 66 | `Geo::GeoMemoryStream` | class | `0x3b79220` | `0x361ba58` | `0x35c6038` | 8 |
| 67 | `Geo::GeoRGBXTexture` | class | `0x3b79250` | `0x361bae8` | `0x35c6080` | 4 |
| 68 | `Geo::IffReader` | class | `0x3b79280` | `0x361bb78` | `0x35c6438` | 7 |
| 69 | `Geo::IffWriter` | class | `0x3b792a8` | `0x361bc00` | `0x35c6478` | 8 |
| 70 | `type_info` | class | `0x3b792d0` | `0x36197a8` | `0x34a31a0` | 1 |
| 71 | `AK::IAkPlugin` | class | `0x3b792f0` | `0x36198a0` | `0x3549208` | 6 |
| 72 | `AK::IAkEffectPlugin` | class | `0x3b79318` | - | - | - |
| 73 | `AK::IAkInPlaceEffectPlugin` | class | `0x3b79348` | - | - | - |
| 74 | `IDGTFAllocator` | class | `0x3b79378` | - | - | - |
| 75 | `DGTFAllocatorWwise` | class | `0x3b793a0` | `0x3619a20` | `0x3549318` | 2 |
| 76 | `DolbyWwiseFX` | class | `0x3b793d0` | `0x3619aa0` | `0x3549240` | 9 |
| 77 | `AK::IAkPluginParam` | class | `0x3b793f8` | `0x3619b30` | `0x3549348` | 6 |
| 78 | `AK::IAkRTPCSubscriber` | class | `0x3b79420` | `0x3619c00` | `0x3549330` | 2 |
| 79 | `DolbyWwiseFXParams` | class | `0x3b79450` | `0x3619c28` | `0x3549380` | 6 |

### 2.3 The 12 TypeDescriptors without a COL

This is why the vtable count (67) is below the TypeDescriptor count (79):

* `IDGTFProcessorFXVSA<float, 12>` (`.?AV?$IDGTFProcessorFXVSA@M$0M@@@`) - `0x3b78350`
* `IDGTFProcessorFXVSA<float, 17>` (`.?AV?$IDGTFProcessorFXVSA@M$0BB@@@`) - `0x3b783b8`
* `Geo::NonCopyable` (`.?AVNonCopyable@Geo@@`) - `0x3b78470`
* `Geo::IGeoSerialisable` (`.?AVIGeoSerialisable@Geo@@`) - `0x3b784f8`
* `Enlighten::IMeshSimpOutput` (`.?AVIMeshSimpOutput@Enlighten@@`) - `0x3b78598`
* `Enlighten::ISystemSolutionSpace` (`.?AVISystemSolutionSpace@Enlighten@@`) - `0x3b78760`
* `Enlighten::IUpdateManager` (`.?AVIUpdateManager@Enlighten@@`) - `0x3b78978`
* `Enlighten::IThreadGroup` (`.?AVIThreadGroup@Enlighten@@`) - `0x3b78a38`
* `Geo::IGeoStream` (`.?AVIGeoStream@Geo@@`) - `0x3b791f8`
* `AK::IAkEffectPlugin` (`.?AVIAkEffectPlugin@AK@@`) - `0x3b79318`
* `AK::IAkInPlaceEffectPlugin` (`.?AVIAkInPlaceEffectPlugin@AK@@`) - `0x3b79348`
* `IDGTFAllocator` (`.?AVIDGTFAllocator@@`) - `0x3b79378`

Note that `.?AVIDGTFAllocator@@` **has** a COL while `DGTFAllocatorWwise` also does; the abstract interface keeps its vtable, the concrete Wwise allocator has its own. Both are Dolby-Atmos / Wwise plugin types. **Observed.**

### 2.4 Demangler coverage and the numeric-alphabet check

* 79/79 names decoded, **0 failures**. No name needed a back-reference (`0`-`9`), so the demangler does not implement them; if a future scan meets one, the mangled form is kept verbatim and flagged (`demangled_ok = 0` in the CSV).
* The only non-trivial production used is the literal template argument `$0<digits>@`. It is decoded base-16 with `A..P == 0..15`. That alphabet is an ABI convention and cannot be verified from the image in isolation - but the decoding is **corroborated by an independent signal in the same image**: `IDGTFProcessorFXVSA<float, 12>` is the interface behind the concrete class `DGTFProcessorFXVSA714HP` (7.1.4 speakers = 12 channels), and `IDGTFProcessorFXVSA<float, 17>` sits behind `DGTFProcessorFXVSA8144HP` (8+1+4+4 = 17 channels). Other candidate alphabets give 22/24 or 13/18 and break that match. **Inferred, well supported.**
* No name in this report remains as raw mangled text.

## 3. Complete Object Locators

**67 COLs. All 67** have `signature == 1`, **all** have `pSelf == own RVA`, **all** have `offset == 0` and `cdOffset == 0` - no class here uses a virtual base with a non-zero displacement in its own COL, and none needs a multiple-inheritance `cdOffset`. **Observed.**

| region | RVAs | count |
|---|---|---|
| COLs | `0x3619628 .. 0x361bc90` | 67 |
| CHDs | `0x3619650 .. 0x361bcb8` | 79 (67 for a class, 12 for a base-class-only hierarchy) |
| BCAs | inside the same block | 79 |
| BCDs (28 bytes each) | inside the same block | 80 |

### 3.1 The RTTI block is one allocation, fully explained

Walking every COL -> CHD -> BCA -> BCD recursively (a base-class BCD carries its *own* CHD) covers the block with no ambiguity:

| item | value |
|---|---|
| block extent | `0x3619628 .. 0x361bcfc` = `0x26d4` (9,940) bytes |
| distinct structures | **305** = 67 COL + 79 CHD + 79 BCA + 80 BCD |
| bytes covered by structures | 5,884 |
| bytes of alignment padding | 4,056, every byte `00` |
| overlapping structures after recursion | none |

The block starts immediately after the TLS directory (`0x3619600..0x3619628`). All 67 COLs are inside it, so there is no second RTTI island anywhere in the image, and the 12 COL-less TypeDescriptors have no hidden locator elsewhere. **Observed.**

Layout detail for a re-implementation: the usual per-class group is `COL(24) + 16 pad + CHD(16) + 8 pad + BCA(4*n) + pad + BCD(28)*...` - 65 of the 67 COLs have their CHD at exactly `COL+0x28`; the other two point at a CHD emitted elsewhere in the block (deltas -0x50 and -0x2A0). A base class's BCD is **shared** by every hierarchy that contains it - e.g. the four `std::` exception hierarchies all point at the same BCD `0x3619678`. **Observed.**

## 4. Vtables

Every COL has **exactly one** vtable pointer in `.rdata`; none has two, none has zero. The pointer sits at `vtable[-1]`, so the vtable RVA reported everywhere here is the position of the first *virtual function* slot. **Observed.**

| item | value |
|---|---|
| vtables | **67** |
| COLs resolved to a class name | **67 / 67** |
| COLs with no vtable found | **0** |
| vtable RVAs | `0x34a2210 .. 0x35e3880` |
| total slots | **774** |
| distinct slot targets | **364** |
| slots = `_purecall` (`0x26c7c4c`) | 118 |
| slots = `ret 0` (`0x53a420`) | 36 |
| slots validating as code | 774 / 774 |
| ... of which `.pdata` function starts | 560 |
| ... of which leaf functions with **no** `.pdata` | 214 |

The 214 leaf slots are not a defect of the scan. `.pdata` covers only functions that need unwind data; a one-instruction getter has none. Each of the 214 was checked to start in an inter-function pad (`0xCC` before it) or immediately after a `ret` (`0xC3`), and to decode as a complete instruction sequence. Example: `0xbb72b0` = `mov rax,[rcx+0x2b0]; ret` - a field getter with no unwind info and no `.pdata` entry, but a real virtual slot. **Observed.**

### 4.1 Slot-count histogram

| slots in vtable | classes |
|---:|---:|
| 1 | 3 |
| 2 | 25 |
| 3 | 1 |
| 4 | 7 |
| 5 | 1 |
| 6 | 6 |
| 7 | 2 |
| 8 | 4 |
| 9 | 2 |
| 10 | 1 |
| 11 | 1 |
| 12 | 3 |
| 13 | 1 |
| 16 | 1 |
| 25 | 1 |
| 27 | 1 |
| 51 | 1 |
| 57 | 1 |
| 59 | 1 |
| 69 | 2 |
| 71 | 2 |
| **total** | **67** |

Median 4 slots, mean 11.6. The three 1-slot vtables are `CSingletonCriticalSection` and the two `IDGTFProcessorFXVSA<float, ...>` interfaces.

## 5. Class inventory

`C-classes.csv` - 67 rows, one per class, sorted by slot count descending. Columns: `class_name, kind, td_rva, col_rva, chd_rva, vtable_rva, nslots, slots_validated_code, slots_leaf_no_pdata, slots_bad, base_count, hierarchy_depth, immediate_bases, all_bases, col_offset, col_cd_offset, chd_attributes, demangled_ok, slot_sha, mangled_name, slot_targets`.

`immediate_bases` is computed, not assumed: a BCA entry is a *direct* base if and only if no other BCA entry in the same hierarchy lists it as its own base. `all_bases` is the raw BCA order (index 0 is the class itself and is omitted). `hierarchy_depth` = `BCD[0].numContainedBases + 1`.

### 5.1 The 15 largest vtables

| # | class | slots | distinct | `_purecall` | `ret 0` | vtable | COL | depth | bases |
|---:|---|---:|---:|---:|---:|---|---|---:|---|
| 1 | `Enlighten::BaseUpdateManager` | 71 | 63 | 9 | 0 | `0x35c3f78` | `0x361ae28` | 4 | 4 |
| 2 | `Enlighten::CpuUpdateManager` | 71 | 71 | 0 | 0 | `0x35c4720` | `0x361aaf0` | 5 | 5 |
| 3 | `Enlighten::MultithreadCpuWorker` | 69 | 67 | 0 | 3 | `0x35c4f70` | `0x361b768` | 5 | 5 |
| 4 | `Enlighten::MultithreadCpuWorkerCommon` | 69 | 57 | 3 | 11 | `0x35c4d40` | `0x361b6d8` | 4 | 4 |
| 5 | `Enlighten::CpuWorker` | 59 | 51 | 3 | 7 | `0x35c4960` | `0x361b550` | 3 | 3 |
| 6 | `Enlighten::BaseWorker` | 57 | 39 | 13 | 7 | `0x35c3d78` | `0x361acc8` | 2 | 2 |
| 7 | `Enlighten::IUpdateManagerWorker` | 51 | 2 | 50 | 0 | `0x35c2870` | `0x361a710` | 1 | 1 |
| 8 | `Enlighten::MeshSimpOutput` | 27 | 27 | 0 | 0 | `0x35c1df8` | `0x361a280` | 5 | 5 |
| 9 | `Enlighten::CpuSystem` | 25 | 23 | 0 | 0 | `0x35c39b0` | `0x361a818` | 4 | 4 |
| 10 | `Enlighten::CpuSystemSolutionSpace` | 16 | 16 | 0 | 0 | `0x35c3870` | `0x361aa58` | 5 | 5 |
| 11 | `Enlighten::BaseSystemSolutionSpace` | 13 | 12 | 2 | 0 | `0x35c2a10` | `0x361a788` | 4 | 4 |
| 12 | `Enlighten::BaseSystem` | 12 | 11 | 2 | 1 | `0x35c2a80` | `0x361a418` | 3 | 3 |
| 13 | `Enlighten::IProbeSetManager` | 12 | 3 | 10 | 1 | `0x35c0540` | `0x361a120` | 1 | 1 |
| 14 | `Enlighten::ProbeSetManagerVoxel` | 12 | 12 | 0 | 1 | `0x35c05a8` | `0x361a198` | 2 | 2 |
| 15 | `Enlighten::CpuCubeMap` | 11 | 11 | 0 | 0 | `0x35c2b88` | `0x361a8a8` | 4 | 4 |

### 5.2 Inheritance

| hierarchy depth | classes |
|---:|---:|
| 1 | 13 |
| 2 | 29 |
| 3 | 9 |
| 4 | 12 |
| 5 | 4 |

Depth-5 hierarchies (the most derived in the image):

* `Enlighten::CpuUpdateManager` - Enlighten::BaseUpdateManager;Enlighten::IUpdateManager;Geo::IGeoReleasable;Geo::NonCopyable
* `Enlighten::MultithreadCpuWorker` - Enlighten::MultithreadCpuWorkerCommon;Enlighten::CpuWorker;Enlighten::BaseWorker;Enlighten::IUpdateManagerWorker
* `Enlighten::MeshSimpOutput` - Enlighten::IMeshSimpOutput;Geo::IGeoSerialisable;Geo::IGeoReleasable;Geo::NonCopyable
* `Enlighten::CpuSystemSolutionSpace` - Enlighten::BaseSystemSolutionSpace;Enlighten::ISystemSolutionSpace;Geo::IGeoReleasable;Geo::NonCopyable

The deepest chain is 5 classes and every one of them is inside Enlighten or `Geo`. **Observed.**

### 5.3 Identical vtables (`/OPT:ICF` folding)

* `72770fd49552` shared by 7 classes: `Enlighten::WorkerFunctionParameterCommand<Enlighten::BaseCubeMap *>`, `Enlighten::WorkerFunctionParameterCommand<Enlighten::BaseDynamicObject *>`, `Enlighten::WorkerFunctionParameterCommand<Enlighten::BaseProbeSet *>`, `Enlighten::WorkerFunctionParameterCommand<Enlighten::BaseSystem *>`, `Enlighten::WorkerFunctionParameterCommand<Enlighten::IProbeSetManager *>`, `Enlighten::WorkerFunctionParameterCommand<Enlighten::SetLightBankUpdateCounterInfo>`, `Enlighten::WorkerFunctionParameterCommand<int>`
* `8c224c0b0bd5` shared by 2 classes: `Enlighten::WorkerFunctionParameterCommand<Enlighten::UpdateEnvironmentInfo>`, `Enlighten::WorkerFunctionParameterCommand<Enlighten::UpdateManagerWorkerProperties>`
* `d76410d191e1` shared by 4 classes: `std::bad_exception`, `std::exception`, `std::length_error`, `std::logic_error`
**The `std::` group is an anomaly, not folding.** The four `std::` exception vtables are four *separate* vtable objects (COL pointers at `0x34a2210`, `0x34a2250`, `0x34a2268`, `0x34a33d0`) whose two slots are the identical pair `0x26c3770` (a destructor that also destroys a `std::string` at `+8`) and `0x26c37c8` (`what()`: returns `[rcx+8]` or the literal `Unknown exception`). Read literally, `std::exception` and `std::bad_exception` - which have no string member - would be handed a vtable that destroys a string at `+8`, and `logic_error` / `length_error` would not override `what()`. Neither matches a stock MSVC STL. The cause is **not established**, so these four entries must not be used as evidence for the memory layout of the `std` types. **Open.**


This is normal identical-COMDAT folding of template instantiations whose virtual functions were emitted identically (or left pure). Consequence for the port: a slot dump alone cannot tell `WorkerFunctionParameterCommand<int>` from `WorkerFunctionParameterCommand<Enlighten::BaseSystem *>` - the TypeDescriptor/COL in front of the vtable is the only discriminator. **Observed.**

## 6. Slot dumps

Ten of the largest / most interesting vtables, one row per slot: target RVA and its `.pdata` function extent (start .. end, byte length). `leaf, no .pdata entry` is a real function that has no unwind info (section 4). Three are full dumps (`BaseUpdateManager` 71, `CpuUpdateManager` 71, `MultithreadCpuWorker` 69), three more are short enough to show whole (`GeoMemoryStream`, `IAkPlugin`, `DolbyWwiseFX`), and the rest are truncated with the remainder left to `C-classes.csv`.

### Enlighten::BaseUpdateManager

- vtable RVA `0x35c3f78`, COL `0x361ae28`, CHD `0x361abb0`, TypeDescriptor `0x3b78940`
- slots **71**, distinct targets **63**, `_purecall` **9**, `ret 0` **0**
- inheritance depth **4**, bases in BCA order (4): Enlighten::IUpdateManager;Geo::IGeoReleasable;Geo::NonCopyable

| slot | target | .pdata extent | note |
|---:|---|---|---|
| 0 | `0x2b0f030` | .pdata `0x2b0f030` .. `0x2b0f067` (55 B) |  |
| 1 | `0x2afc2f0` | .pdata `0x2afc2f0` .. `0x2afc324` (52 B) |  |
| 2 | `0x26c7c4c` | .pdata `0x26c7c4c` .. `0x26c7c66` (26 B) | _purecall — pure-virtual reporter |
| 3 | `0x26c7c4c` | .pdata `0x26c7c4c` .. `0x26c7c66` (26 B) | same as previous; _purecall — pure-virtual reporter |
| 4 | `0x26c7c4c` | .pdata `0x26c7c4c` .. `0x26c7c66` (26 B) | same as previous; _purecall — pure-virtual reporter |
| 5 | `0x2afec60` | .pdata `0x2afec60` .. `0x2afec9f` (63 B) |  |
| 6 | `0x2b07dc0` | leaf, **no .pdata entry** |  |
| 7 | `0x53a070` | leaf, **no .pdata entry** | `mov al,1; ret` |
| 8 | `0x2b06f80` | .pdata `0x2b06f80` .. `0x2b06ffc` (124 B) |  |
| 9 | `0x2b06f00` | .pdata `0x2b06f00` .. `0x2b06f7f` (127 B) |  |
| 10 | `0x2b06dd0` | .pdata `0x2b06dd0` .. `0x2b06e4f` (127 B) |  |
| 11 | `0x2b06e50` | .pdata `0x2b06e50` .. `0x2b06ecf` (127 B) |  |
| 12 | `0x2b06660` | leaf, **no .pdata entry** |  |
| 13 | `0x2b06640` | leaf, **no .pdata entry** |  |
| 14 | `0x2b06600` | leaf, **no .pdata entry** |  |
| 15 | `0x2b06620` | leaf, **no .pdata entry** |  |
| 16 | `0x2b07d40` | .pdata `0x2b07d40` .. `0x2b07dbb` (123 B) |  |
| 17 | `0x2b07be0` | .pdata `0x2b07be0` .. `0x2b07c62` (130 B) |  |
| 18 | `0x2b07b60` | .pdata `0x2b07b60` .. `0x2b07bde` (126 B) |  |
| 19 | `0x2afe4d0` | .pdata `0x2afe4d0` .. `0x2afe524` (84 B) |  |
| 20 | `0x2afe320` | .pdata `0x2afe320` .. `0x2afe4c2` (418 B) |  |
| 21 | `0x2afdff0` | .pdata `0x2afdff0` .. `0x2afe065` (117 B) |  |
| 22 | `0x2afdf60` | .pdata `0x2afdf60` .. `0x2afdff0` (144 B) |  |
| 23 | `0x26c7c4c` | .pdata `0x26c7c4c` .. `0x26c7c66` (26 B) | _purecall — pure-virtual reporter |
| 24 | `0x2afd9b0` | .pdata `0x2afd9b0` .. `0x2afda0f` (95 B) |  |
| 25 | `0x2afd400` | .pdata `0x2afd400` .. `0x2afd425` (37 B) |  |
| 26 | `0x2afd540` | .pdata `0x2afd540` .. `0x2afd63f` (255 B) |  |
| 27 | `0x2b11730` | .pdata `0x2b11730` .. `0x2b1183f` (271 B) |  |
| 28 | `0x2b119c0` | .pdata `0x2b119c0` .. `0x2b11a06` (70 B) |  |
| 29 | `0x2b11840` | .pdata `0x2b11840` .. `0x2b11886` (70 B) |  |
| 30 | `0x2b05320` | .pdata `0x2b05320` .. `0x2b05337` (23 B) |  |
| 31 | `0x2b04220` | .pdata `0x2b04220` .. `0x2b042da` (186 B) |  |
| 32 | `0x2b04120` | .pdata `0x2b04120` .. `0x2b0415a` (58 B) |  |
| 33 | `0x2b03fa0` | .pdata `0x2b03fa0` .. `0x2b0405a` (186 B) |  |
| 34 | `0x2b04060` | .pdata `0x2b04060` .. `0x2b0411a` (186 B) |  |
| 35 | `0x2b04be0` | .pdata `0x2b04be0` .. `0x2b04d0f` (303 B) |  |
| 36 | `0x2b04ab0` | .pdata `0x2b04ab0` .. `0x2b04bdf` (303 B) |  |
| 37 | `0x2b046b0` | .pdata `0x2b046b0` .. `0x2b047df` (303 B) |  |
| 38 | `0x2b047e0` | .pdata `0x2b047e0` .. `0x2b0490b` (299 B) |  |
| 39 | `0x2b049e0` | .pdata `0x2b049e0` .. `0x2b04aac` (204 B) |  |
| 40 | `0x2b04600` | .pdata `0x2b04600` .. `0x2b046a8` (168 B) |  |
| 41 | `0x2b04910` | .pdata `0x2b04910` .. `0x2b049dc` (204 B) |  |
| 42 | `0x2b05020` | .pdata `0x2b05020` .. `0x2b050da` (186 B) |  |
| 43 | `0x2b04d10` | .pdata `0x2b04d10` .. `0x2b04ddc` (204 B) |  |
| 44 | `0x2b04440` | .pdata `0x2b04440` .. `0x2b045fe` (446 B) |  |
| 45 | `0x2b01600` | .pdata `0x2b01600` .. `0x2b0161f` (31 B) |  |
| 46 | `0x2b015d0` | .pdata `0x2b015d0` .. `0x2b015f2` (34 B) |  |
| 47 | `0x2b01570` | .pdata `0x2b01570` .. `0x2b01592` (34 B) |  |
| 48 | `0x2b015a0` | .pdata `0x2b015a0` .. `0x2b015c2` (34 B) |  |
| 49 | `0x2b05420` | .pdata `0x2b05420` .. `0x2b05512` (242 B) |  |
| 50 | `0x2b05210` | .pdata `0x2b05210` .. `0x2b05319` (265 B) |  |
| 51 | `0x2b04ea0` | .pdata `0x2b04ea0` .. `0x2b04f48` (168 B) |  |
| 52 | `0x2b04de0` | .pdata `0x2b04de0` .. `0x2b04e93` (179 B) |  |
| 53 | `0x2b04f50` | .pdata `0x2b04f50` .. `0x2b05014` (196 B) |  |
| 54 | `0x2b050e0` | .pdata `0x2b050e0` .. `0x2b0520c` (300 B) |  |
| 55 | `0x2b067c0` | .pdata `0x2b067c0` .. `0x2b068aa` (234 B) |  |
| 56 | `0x2b063e0` | .pdata `0x2b063e0` .. `0x2b06472` (146 B) |  |
| 57 | `0x2b06100` | .pdata `0x2b06100` .. `0x2b0617c` (124 B) |  |
| 58 | `0x2b06ce0` | .pdata `0x2b06ce0` .. `0x2b06dc5` (229 B) |  |
| 59 | `0x2b06280` | .pdata `0x2b06280` .. `0x2b0630f` (143 B) |  |
| 60 | `0x2b06180` | .pdata `0x2b06180` .. `0x2b06279` (249 B) |  |
| 61 | `0x2b068b0` | .pdata `0x2b068b0` .. `0x2b06962` (178 B) |  |
| 62 | `0x2b06c10` | .pdata `0x2b06c10` .. `0x2b06cc1` (177 B) |  |
| 63 | `0x2b06970` | .pdata `0x2b06970` .. `0x2b06a2e` (190 B) |  |
| 64 | `0x548d00` | leaf, **no .pdata entry** | `xor eax,eax; ret` |
| 65 | `0x26c7c4c` | .pdata `0x26c7c4c` .. `0x26c7c66` (26 B) | _purecall — pure-virtual reporter |
| 66 | `0x26c7c4c` | .pdata `0x26c7c4c` .. `0x26c7c66` (26 B) | same as previous; _purecall — pure-virtual reporter |
| 67 | `0x26c7c4c` | .pdata `0x26c7c4c` .. `0x26c7c66` (26 B) | same as previous; _purecall — pure-virtual reporter |
| 68 | `0x26c7c4c` | .pdata `0x26c7c4c` .. `0x26c7c66` (26 B) | same as previous; _purecall — pure-virtual reporter |
| 69 | `0x2afe240` | .pdata `0x2afe240` .. `0x2afe317` (215 B) |  |
| 70 | `0x26c7c4c` | .pdata `0x26c7c4c` .. `0x26c7c66` (26 B) | _purecall — pure-virtual reporter |

### Enlighten::CpuUpdateManager

- vtable RVA `0x35c4720`, COL `0x361aaf0`, CHD `0x361ab18`, TypeDescriptor `0x3b78908`
- slots **71**, distinct targets **71**, `_purecall` **0**, `ret 0` **0**
- inheritance depth **5**, bases in BCA order (5): Enlighten::BaseUpdateManager;Enlighten::IUpdateManager;Geo::IGeoReleasable;Geo::NonCopyable

| slot | target | .pdata extent | note |
|---:|---|---|---|
| 0 | `0x2b0f030` | .pdata `0x2b0f030` .. `0x2b0f067` (55 B) |  |
| 1 | `0x2afc4b0` | .pdata `0x2afc4b0` .. `0x2afc509` (89 B) |  |
| 2 | `0x2b129d0` | .pdata `0x2b129d0` .. `0x2b12a06` (54 B) |  |
| 3 | `0x2b05b20` | .pdata `0x2b05b20` .. `0x2b05b41` (33 B) |  |
| 4 | `0x2b12980` | .pdata `0x2b12980` .. `0x2b129a6` (38 B) |  |
| 5 | `0x2afee30` | .pdata `0x2afee30` .. `0x2afee75` (69 B) |  |
| 6 | `0x2b07dc0` | leaf, **no .pdata entry** |  |
| 7 | `0x53a070` | leaf, **no .pdata entry** | `mov al,1; ret` |
| 8 | `0x2b06f80` | .pdata `0x2b06f80` .. `0x2b06ffc` (124 B) |  |
| 9 | `0x2b06f00` | .pdata `0x2b06f00` .. `0x2b06f7f` (127 B) |  |
| 10 | `0x2b06dd0` | .pdata `0x2b06dd0` .. `0x2b06e4f` (127 B) |  |
| 11 | `0x2b06e50` | .pdata `0x2b06e50` .. `0x2b06ecf` (127 B) |  |
| 12 | `0x2b06660` | leaf, **no .pdata entry** |  |
| 13 | `0x2b06640` | leaf, **no .pdata entry** |  |
| 14 | `0x2b06600` | leaf, **no .pdata entry** |  |
| 15 | `0x2b06620` | leaf, **no .pdata entry** |  |
| 16 | `0x2b07d40` | .pdata `0x2b07d40` .. `0x2b07dbb` (123 B) |  |
| 17 | `0x2b07be0` | .pdata `0x2b07be0` .. `0x2b07c62` (130 B) |  |
| 18 | `0x2b07b60` | .pdata `0x2b07b60` .. `0x2b07bde` (126 B) |  |
| 19 | `0x2afe4d0` | .pdata `0x2afe4d0` .. `0x2afe524` (84 B) |  |
| 20 | `0x2afe320` | .pdata `0x2afe320` .. `0x2afe4c2` (418 B) |  |
| 21 | `0x2afdff0` | .pdata `0x2afdff0` .. `0x2afe065` (117 B) |  |
| 22 | `0x2afdf60` | .pdata `0x2afdf60` .. `0x2afdff0` (144 B) |  |
| 23 | `0x2afdec0` | .pdata `0x2afdec0` .. `0x2afdee7` (39 B) |  |
| 24 | `0x2afdb10` | .pdata `0x2afdb10` .. `0x2afdc89` (377 B) |  |
| 25 | `0x2afd400` | .pdata `0x2afd400` .. `0x2afd425` (37 B) |  |
| 26 | `0x2afd540` | .pdata `0x2afd540` .. `0x2afd63f` (255 B) |  |
| 27 | `0x2b11730` | .pdata `0x2b11730` .. `0x2b1183f` (271 B) |  |
| 28 | `0x2b119c0` | .pdata `0x2b119c0` .. `0x2b11a06` (70 B) |  |
| 29 | `0x2b11840` | .pdata `0x2b11840` .. `0x2b11886` (70 B) |  |
| 30 | `0x2b05320` | .pdata `0x2b05320` .. `0x2b05337` (23 B) |  |
| 31 | `0x2b04220` | .pdata `0x2b04220` .. `0x2b042da` (186 B) |  |
| 32 | `0x2b04120` | .pdata `0x2b04120` .. `0x2b0415a` (58 B) |  |
| 33 | `0x2b03fa0` | .pdata `0x2b03fa0` .. `0x2b0405a` (186 B) |  |
| 34 | `0x2b04060` | .pdata `0x2b04060` .. `0x2b0411a` (186 B) |  |
| 35 | `0x2b04be0` | .pdata `0x2b04be0` .. `0x2b04d0f` (303 B) |  |
| 36 | `0x2b04ab0` | .pdata `0x2b04ab0` .. `0x2b04bdf` (303 B) |  |
| 37 | `0x2b046b0` | .pdata `0x2b046b0` .. `0x2b047df` (303 B) |  |
| 38 | `0x2b047e0` | .pdata `0x2b047e0` .. `0x2b0490b` (299 B) |  |
| 39 | `0x2b049e0` | .pdata `0x2b049e0` .. `0x2b04aac` (204 B) |  |
| 40 | `0x2b04600` | .pdata `0x2b04600` .. `0x2b046a8` (168 B) |  |
| 41 | `0x2b04910` | .pdata `0x2b04910` .. `0x2b049dc` (204 B) |  |
| 42 | `0x2b05020` | .pdata `0x2b05020` .. `0x2b050da` (186 B) |  |
| 43 | `0x2b04d10` | .pdata `0x2b04d10` .. `0x2b04ddc` (204 B) |  |
| 44 | `0x2b04440` | .pdata `0x2b04440` .. `0x2b045fe` (446 B) |  |
| 45 | `0x2b01600` | .pdata `0x2b01600` .. `0x2b0161f` (31 B) |  |
| 46 | `0x2b015d0` | .pdata `0x2b015d0` .. `0x2b015f2` (34 B) |  |
| 47 | `0x2b01570` | .pdata `0x2b01570` .. `0x2b01592` (34 B) |  |
| 48 | `0x2b015a0` | .pdata `0x2b015a0` .. `0x2b015c2` (34 B) |  |
| 49 | `0x2b05420` | .pdata `0x2b05420` .. `0x2b05512` (242 B) |  |
| 50 | `0x2b05210` | .pdata `0x2b05210` .. `0x2b05319` (265 B) |  |
| 51 | `0x2b04ea0` | .pdata `0x2b04ea0` .. `0x2b04f48` (168 B) |  |
| 52 | `0x2b04de0` | .pdata `0x2b04de0` .. `0x2b04e93` (179 B) |  |
| 53 | `0x2b04f50` | .pdata `0x2b04f50` .. `0x2b05014` (196 B) |  |
| 54 | `0x2b050e0` | .pdata `0x2b050e0` .. `0x2b0520c` (300 B) |  |
| 55 | `0x2b067c0` | .pdata `0x2b067c0` .. `0x2b068aa` (234 B) |  |
| 56 | `0x2b063e0` | .pdata `0x2b063e0` .. `0x2b06472` (146 B) |  |
| 57 | `0x2b06100` | .pdata `0x2b06100` .. `0x2b0617c` (124 B) |  |
| 58 | `0x2b06ce0` | .pdata `0x2b06ce0` .. `0x2b06dc5` (229 B) |  |
| 59 | `0x2b06280` | .pdata `0x2b06280` .. `0x2b0630f` (143 B) |  |
| 60 | `0x2b06180` | .pdata `0x2b06180` .. `0x2b06279` (249 B) |  |
| 61 | `0x2b068b0` | .pdata `0x2b068b0` .. `0x2b06962` (178 B) |  |
| 62 | `0x2b06c10` | .pdata `0x2b06c10` .. `0x2b06cc1` (177 B) |  |
| 63 | `0x2b06970` | .pdata `0x2b06970` .. `0x2b06a2e` (190 B) |  |
| 64 | `0x1ec5310` | leaf, **no .pdata entry** |  |
| 65 | `0x2afe1f0` | .pdata `0x2afe1f0` .. `0x2afe23b` (75 B) |  |
| 66 | `0x2afdc90` | .pdata `0x2afdc90` .. `0x2afdcd1` (65 B) |  |
| 67 | `0x2afd4a0` | .pdata `0x2afd4a0` .. `0x2afd532` (146 B) |  |
| 68 | `0x2afd640` | .pdata `0x2afd640` .. `0x2afd6b1` (113 B) |  |
| 69 | `0x2afe240` | .pdata `0x2afe240` .. `0x2afe317` (215 B) |  |
| 70 | `0x2afe530` | .pdata `0x2afe530` .. `0x2afe5f3` (195 B) |  |

### Enlighten::MultithreadCpuWorker

- vtable RVA `0x35c4f70`, COL `0x361b768`, CHD `0x361b790`, TypeDescriptor `0x3b790e8`
- slots **69**, distinct targets **67**, `_purecall` **0**, `ret 0` **3**
- inheritance depth **5**, bases in BCA order (5): Enlighten::MultithreadCpuWorkerCommon;Enlighten::CpuWorker;Enlighten::BaseWorker;Enlighten::IUpdateManagerWorker

| slot | target | .pdata extent | note |
|---:|---|---|---|
| 0 | `0x2afc660` | .pdata `0x2afc660` .. `0x2afc694` (52 B) |  |
| 1 | `0x2b13b70` | .pdata `0x2b13b70` .. `0x2b13b82` (18 B) |  |
| 2 | `0x2b128c0` | leaf, **no .pdata entry** |  |
| 3 | `0x2afd2b0` | .pdata `0x2afd2b0` .. `0x2afd2f2` (66 B) |  |
| 4 | `0x2afcad0` | .pdata `0x2afcad0` .. `0x2afcaed` (29 B) |  |
| 5 | `0x2afc7e0` | .pdata `0x2afc7e0` .. `0x2afc7ed` (13 B) |  |
| 6 | `0x2afc950` | .pdata `0x2afc950` .. `0x2afc9c5` (117 B) |  |
| 7 | `0x2b10240` | .pdata `0x2b10240` .. `0x2b102d0` (144 B) |  |
| 8 | `0x2b0ff90` | .pdata `0x2b0ff90` .. `0x2b10029` (153 B) |  |
| 9 | `0x2b0f5b0` | .pdata `0x2b0f5b0` .. `0x2b0f649` (153 B) |  |
| 10 | `0x2b0f7a0` | .pdata `0x2b0f7a0` .. `0x2b0f840` (160 B) |  |
| 11 | `0x2b12d50` | .pdata `0x2b12d50` .. `0x2b12e8e` (318 B) |  |
| 12 | `0x2b131f0` | .pdata `0x2b131f0` .. `0x2b13620` (1072 B) |  |
| 13 | `0x2b0f950` | .pdata `0x2b0f950` .. `0x2b0fadb` (395 B) |  |
| 14 | `0x2b0f260` | .pdata `0x2b0f260` .. `0x2b0f4e9` (649 B) |  |
| 15 | `0x2b0f840` | .pdata `0x2b0f840` .. `0x2b0f943` (259 B) |  |
| 16 | `0x2b12760` | .pdata `0x2b12760` .. `0x2b127a9` (73 B) |  |
| 17 | `0x2b11540` | leaf, **no .pdata entry** |  |
| 18 | `0x2b108c0` | leaf, **no .pdata entry** |  |
| 19 | `0x2b11b80` | leaf, **no .pdata entry** |  |
| 20 | `0x2b0fae0` | .pdata `0x2b0fae0` .. `0x2b0fb08` (40 B) |  |
| 21 | `0x2b11bc0` | .pdata `0x2b11bc0` .. `0x2b11c65` (165 B) |  |
| 22 | `0x2b11ba0` | leaf, **no .pdata entry** |  |
| 23 | `0x2b0e300` | leaf, **no .pdata entry** |  |
| 24 | `0x2b07de0` | leaf, **no .pdata entry** |  |
| 25 | `0x2b06b50` | leaf, **no .pdata entry** |  |
| 26 | `0x2b06a30` | .pdata `0x2b06a30` .. `0x2b06a5c` (44 B) |  |
| 27 | `0x2b06ac0` | .pdata `0x2b06ac0` .. `0x2b06af3` (51 B) |  |
| 28 | `0x2b0e7b0` | .pdata `0x2b0e7b0` .. `0x2b0e7e4` (52 B) |  |
| 29 | `0x2b0e700` | .pdata `0x2b0e700` .. `0x2b0e734` (52 B) |  |
| 30 | `0x2affe40` | .pdata `0x2affe40` .. `0x2affe83` (67 B) |  |
| 31 | `0x2aff9c0` | .pdata `0x2aff9c0` .. `0x2affa2d` (109 B) |  |
| 32 | `0x2affb80` | .pdata `0x2affb80` .. `0x2affbed` (109 B) |  |
| 33 | `0x2b00040` | .pdata `0x2b00040` .. `0x2b000ad` (109 B) |  |
| 34 | `0x2affaa0` | .pdata `0x2affaa0` .. `0x2affae3` (67 B) |  |
| 35 | `0x2b00a60` | .pdata `0x2b00a60` .. `0x2b00ab0` (80 B) |  |
| 36 | `0x2b008d0` | .pdata `0x2b008d0` .. `0x2b00957` (135 B) |  |
| 37 | `0x2b00120` | .pdata `0x2b00120` .. `0x2b0018e` (110 B) |  |
| 38 | `0x2affc60` | .pdata `0x2affc60` .. `0x2affd48` (232 B) |  |
| 39 | `0x2affd50` | .pdata `0x2affd50` .. `0x2affd93` (67 B) |  |
| 40 | `0xbb72b0` | leaf, **no .pdata entry** |  |
| 41 | `0x2b129b0` | leaf, **no .pdata entry** |  |
| 42 | `0x2b129c0` | leaf, **no .pdata entry** |  |
| 43 | `0x2b125e0` | .pdata `0x2b125e0` .. `0x2b1267c` (156 B) |  |
| 44 | `0x2afef70` | .pdata `0x2afef70` .. `0x2afefff` (143 B) |  |
| 45 | `0x2b115f0` | .pdata `0x2b115f0` .. `0x2b1165f` (111 B) |  |
| 46 | `0x53a420` | leaf, **no .pdata entry** | `ret 0` — empty stub |
| 47 | `0x2b11f00` | .pdata `0x2b11f00` .. `0x2b11f44` (68 B) |  |
| 48 | `0x2b10620` | .pdata `0x2b10620` .. `0x2b106d0` (176 B) |  |
| 49 | `0x2b0f120` | leaf, **no .pdata entry** |  |
| 50 | `0x1ec44a0` | leaf, **no .pdata entry** |  |
| 51 | `0x2afee80` | .pdata `0x2afee80` .. `0x2afef0d` (141 B) |  |
| 52 | `0x1ec53d0` | leaf, **no .pdata entry** |  |
| 53 | `0x2afea20` | .pdata `0x2afea20` .. `0x2afea4f` (47 B) |  |
| 54 | `0x2b05de0` | .pdata `0x2b05de0` .. `0x2b05e13` (51 B) |  |
| 55 | `0x2b07b00` | .pdata `0x2b07b00` .. `0x2b07b51` (81 B) |  |
| 56 | `0x2b0e900` | .pdata `0x2b0e900` .. `0x2b0e92e` (46 B) |  |
| 57 | `0x2b10810` | .pdata `0x2b10810` .. `0x2b10886` (118 B) |  |
| 58 | `0x2b12920` | .pdata `0x2b12920` .. `0x2b1297e` (94 B) |  |
| 59 | `0x53a420` | leaf, **no .pdata entry** | `ret 0` — empty stub |
| 60 | `0x53a420` | leaf, **no .pdata entry** | same as previous; `ret 0` — empty stub |
| 61 | `0x2b05520` | .pdata `0x2b05520` .. `0x2b0557c` (92 B) |  |
| 62 | `0x2afff20` | .pdata `0x2afff20` .. `0x2b0003b` (283 B) |  |
| 63 | `0x2b02de0` | .pdata `0x2b02de0` .. `0x2b02e24` (68 B) |  |
| 64 | `0x2b01b60` | leaf, **no .pdata entry** |  |
| 65 | `0x2b138b0` | .pdata `0x2b138b0` .. `0x2b139c8` (280 B) |  |
| 66 | `0x2b13620` | .pdata `0x2b13620` .. `0x2b138b0` (656 B) |  |
| 67 | `0x2b02cd0` | .pdata `0x2b02cd0` .. `0x2b02d2b` (91 B) |  |
| 68 | `0x2b02af0` | .pdata `0x2b02af0` .. `0x2b02af6` (6 B) |  |

### Enlighten::MultithreadCpuWorkerCommon

- vtable RVA `0x35c4d40`, COL `0x361b6d8`, CHD `0x361b700`, TypeDescriptor `0x3b790a8`
- slots **69**, distinct targets **57**, `_purecall` **3**, `ret 0` **11**
- inheritance depth **4**, bases in BCA order (4): Enlighten::CpuWorker;Enlighten::BaseWorker;Enlighten::IUpdateManagerWorker

| slot | target | .pdata extent | note |
|---:|---|---|---|
| 0 | `0x2afc6a0` | .pdata `0x2afc6a0` .. `0x2afc6d4` (52 B) |  |
| 1 | `0x2b13b70` | .pdata `0x2b13b70` .. `0x2b13b82` (18 B) |  |
| 2 | `0x2b128c0` | leaf, **no .pdata entry** |  |
| 3 | `0x2afd1e0` | .pdata `0x2afd1e0` .. `0x2afd2ae` (206 B) |  |
| 4 | `0x2afcad0` | .pdata `0x2afcad0` .. `0x2afcaed` (29 B) |  |
| 5 | `0x2afc7e0` | .pdata `0x2afc7e0` .. `0x2afc7ed` (13 B) |  |
| 6 | `0x2afc950` | .pdata `0x2afc950` .. `0x2afc9c5` (117 B) |  |
| 7 | `0x2b102d0` | .pdata `0x2b102d0` .. `0x2b1030e` (62 B) |  |
| 8 | `0x2b0ff90` | .pdata `0x2b0ff90` .. `0x2b10029` (153 B) |  |
| 9 | `0x2b0f5b0` | .pdata `0x2b0f5b0` .. `0x2b0f649` (153 B) |  |
| 10 | `0x2b0f7a0` | .pdata `0x2b0f7a0` .. `0x2b0f840` (160 B) |  |
| 11 | `0x2b12d50` | .pdata `0x2b12d50` .. `0x2b12e8e` (318 B) |  |
| 12 | `0x2b131f0` | .pdata `0x2b131f0` .. `0x2b13620` (1072 B) |  |
| 13 | `0x2b0f950` | .pdata `0x2b0f950` .. `0x2b0fadb` (395 B) |  |
| 14 | `0x2b0f260` | .pdata `0x2b0f260` .. `0x2b0f4e9` (649 B) |  |
| 15 | `0x2b0f840` | .pdata `0x2b0f840` .. `0x2b0f943` (259 B) |  |
| 16 | `0x2b12690` | .pdata `0x2b12690` .. `0x2b12752` (194 B) |  |
| 17 | `0x2b11540` | leaf, **no .pdata entry** |  |
| 18 | `0x2b108c0` | leaf, **no .pdata entry** |  |
| 19 | `0x2b11af0` | .pdata `0x2b11af0` .. `0x2b11b71` (129 B) |  |
| … | *49 further slots, see C-classes.csv* | |

### Enlighten::CpuWorker

- vtable RVA `0x35c4960`, COL `0x361b550`, CHD `0x361b578`, TypeDescriptor `0x3b79010`
- slots **59**, distinct targets **51**, `_purecall` **3**, `ret 0` **7**
- inheritance depth **3**, bases in BCA order (3): Enlighten::BaseWorker;Enlighten::IUpdateManagerWorker

| slot | target | .pdata extent | note |
|---:|---|---|---|
| 0 | `0x2afc510` | .pdata `0x2afc510` .. `0x2afc590` (128 B) |  |
| 1 | `0x2b13b40` | .pdata `0x2b13b40` .. `0x2b13b67` (39 B) |  |
| 2 | `0x2b12830` | .pdata `0x2b12830` .. `0x2b128c0` (144 B) |  |
| 3 | `0x2afd1e0` | .pdata `0x2afd1e0` .. `0x2afd2ae` (206 B) |  |
| 4 | `0x2afcad0` | .pdata `0x2afcad0` .. `0x2afcaed` (29 B) |  |
| 5 | `0x2afc7e0` | .pdata `0x2afc7e0` .. `0x2afc7ed` (13 B) |  |
| 6 | `0x2afc950` | .pdata `0x2afc950` .. `0x2afc9c5` (117 B) |  |
| 7 | `0x2b101b0` | .pdata `0x2b101b0` .. `0x2b10240` (144 B) |  |
| 8 | `0x2b0fec0` | .pdata `0x2b0fec0` .. `0x2b0ff01` (65 B) |  |
| 9 | `0x2b0f4f0` | .pdata `0x2b0f4f0` .. `0x2b0f531` (65 B) |  |
| 10 | `0x2b0f6e0` | .pdata `0x2b0f6e0` .. `0x2b0f721` (65 B) |  |
| 11 | `0x2b12d50` | .pdata `0x2b12d50` .. `0x2b12e8e` (318 B) |  |
| 12 | `0x2b131f0` | .pdata `0x2b131f0` .. `0x2b13620` (1072 B) |  |
| 13 | `0x2b0f950` | .pdata `0x2b0f950` .. `0x2b0fadb` (395 B) |  |
| 14 | `0x2b0f260` | .pdata `0x2b0f260` .. `0x2b0f4e9` (649 B) |  |
| 15 | `0x2b0f840` | .pdata `0x2b0f840` .. `0x2b0f943` (259 B) |  |
| 16 | `0x2b12690` | .pdata `0x2b12690` .. `0x2b12752` (194 B) |  |
| 17 | `0x2b11540` | leaf, **no .pdata entry** |  |
| 18 | `0x2b108c0` | leaf, **no .pdata entry** |  |
| 19 | `0x2b11af0` | .pdata `0x2b11af0` .. `0x2b11b71` (129 B) |  |
| 20 | `0x2b0fae0` | .pdata `0x2b0fae0` .. `0x2b0fb08` (40 B) |  |
| 21 | `0x2b11bc0` | .pdata `0x2b11bc0` .. `0x2b11c65` (165 B) |  |
| 22 | `0x2b11ba0` | leaf, **no .pdata entry** |  |
| 23 | `0x2b0e300` | leaf, **no .pdata entry** |  |
| … | *35 further slots, see C-classes.csv* | |

### Enlighten::BaseWorker

- vtable RVA `0x35c3d78`, COL `0x361acc8`, CHD `0x361acf0`, TypeDescriptor `0x3b789d0`
- slots **57**, distinct targets **39**, `_purecall` **13**, `ret 0` **7**
- inheritance depth **2**, bases in BCA order (2): Enlighten::IUpdateManagerWorker

| slot | target | .pdata extent | note |
|---:|---|---|---|
| 0 | `0x2afc330` | .pdata `0x2afc330` .. `0x2afc364` (52 B) |  |
| 1 | `0x2b13b40` | .pdata `0x2b13b40` .. `0x2b13b67` (39 B) |  |
| 2 | `0x2b12830` | .pdata `0x2b12830` .. `0x2b128c0` (144 B) |  |
| 3 | `0x2afce90` | .pdata `0x2afce90` .. `0x2afce9e` (14 B) |  |
| 4 | `0x2afc9d0` | .pdata `0x2afc9d0` .. `0x2afcac8` (248 B) |  |
| 5 | `0x2afc6e0` | .pdata `0x2afc6e0` .. `0x2afc7d4` (244 B) |  |
| 6 | `0x2afc950` | .pdata `0x2afc950` .. `0x2afc9c5` (117 B) |  |
| 7 | `0x2b100e0` | .pdata `0x2b100e0` .. `0x2b10121` (65 B) |  |
| 8 | `0x2b0fec0` | .pdata `0x2b0fec0` .. `0x2b0ff01` (65 B) |  |
| 9 | `0x2b0f4f0` | .pdata `0x2b0f4f0` .. `0x2b0f531` (65 B) |  |
| 10 | `0x2b0f6e0` | .pdata `0x2b0f6e0` .. `0x2b0f721` (65 B) |  |
| 11 | `0x26c7c4c` | .pdata `0x26c7c4c` .. `0x26c7c66` (26 B) | _purecall — pure-virtual reporter |
| 12 | `0x2b131f0` | .pdata `0x2b131f0` .. `0x2b13620` (1072 B) |  |
| 13 | `0x2b0f950` | .pdata `0x2b0f950` .. `0x2b0fadb` (395 B) |  |
| 14 | `0x2b0f260` | .pdata `0x2b0f260` .. `0x2b0f4e9` (649 B) |  |
| 15 | `0x2b0f840` | .pdata `0x2b0f840` .. `0x2b0f943` (259 B) |  |
| 16 | `0x26c7c4c` | .pdata `0x26c7c4c` .. `0x26c7c66` (26 B) | _purecall — pure-virtual reporter |
| 17 | `0x2b11540` | leaf, **no .pdata entry** |  |
| 18 | `0x2b108c0` | leaf, **no .pdata entry** |  |
| 19 | `0x2b11af0` | .pdata `0x2b11af0` .. `0x2b11b71` (129 B) |  |
| 20 | `0x2b0fae0` | .pdata `0x2b0fae0` .. `0x2b0fb08` (40 B) |  |
| 21 | `0x2b11bc0` | .pdata `0x2b11bc0` .. `0x2b11c65` (165 B) |  |
| 22 | `0x2b11ba0` | leaf, **no .pdata entry** |  |
| 23 | `0x2b0e300` | leaf, **no .pdata entry** |  |
| … | *33 further slots, see C-classes.csv* | |

### Enlighten::IUpdateManagerWorker

- vtable RVA `0x35c2870`, COL `0x361a710`, CHD `0x361a738`, TypeDescriptor `0x3b78798`
- slots **51**, distinct targets **2**, `_purecall` **50**, `ret 0` **0**
- inheritance depth **1**, bases in BCA order (1): —

| slot | target | .pdata extent | note |
|---:|---|---|---|
| 0 | `0x2afc600` | .pdata `0x2afc600` .. `0x2afc62b` (43 B) |  |
| 1 | `0x26c7c4c` | .pdata `0x26c7c4c` .. `0x26c7c66` (26 B) | _purecall — pure-virtual reporter |
| 2 | `0x26c7c4c` | .pdata `0x26c7c4c` .. `0x26c7c66` (26 B) | same as previous; _purecall — pure-virtual reporter |
| 3 | `0x26c7c4c` | .pdata `0x26c7c4c` .. `0x26c7c66` (26 B) | same as previous; _purecall — pure-virtual reporter |
| 4 | `0x26c7c4c` | .pdata `0x26c7c4c` .. `0x26c7c66` (26 B) | same as previous; _purecall — pure-virtual reporter |
| 5 | `0x26c7c4c` | .pdata `0x26c7c4c` .. `0x26c7c66` (26 B) | same as previous; _purecall — pure-virtual reporter |
| 6 | `0x26c7c4c` | .pdata `0x26c7c4c` .. `0x26c7c66` (26 B) | same as previous; _purecall — pure-virtual reporter |
| 7 | `0x26c7c4c` | .pdata `0x26c7c4c` .. `0x26c7c66` (26 B) | same as previous; _purecall — pure-virtual reporter |
| 8 | `0x26c7c4c` | .pdata `0x26c7c4c` .. `0x26c7c66` (26 B) | same as previous; _purecall — pure-virtual reporter |
| 9 | `0x26c7c4c` | .pdata `0x26c7c4c` .. `0x26c7c66` (26 B) | same as previous; _purecall — pure-virtual reporter |
| 10 | `0x26c7c4c` | .pdata `0x26c7c4c` .. `0x26c7c66` (26 B) | same as previous; _purecall — pure-virtual reporter |
| 11 | `0x26c7c4c` | .pdata `0x26c7c4c` .. `0x26c7c66` (26 B) | same as previous; _purecall — pure-virtual reporter |
| 12 | `0x26c7c4c` | .pdata `0x26c7c4c` .. `0x26c7c66` (26 B) | same as previous; _purecall — pure-virtual reporter |
| 13 | `0x26c7c4c` | .pdata `0x26c7c4c` .. `0x26c7c66` (26 B) | same as previous; _purecall — pure-virtual reporter |
| 14 | `0x26c7c4c` | .pdata `0x26c7c4c` .. `0x26c7c66` (26 B) | same as previous; _purecall — pure-virtual reporter |
| 15 | `0x26c7c4c` | .pdata `0x26c7c4c` .. `0x26c7c66` (26 B) | same as previous; _purecall — pure-virtual reporter |
| 16 | `0x26c7c4c` | .pdata `0x26c7c4c` .. `0x26c7c66` (26 B) | same as previous; _purecall — pure-virtual reporter |
| 17 | `0x26c7c4c` | .pdata `0x26c7c4c` .. `0x26c7c66` (26 B) | same as previous; _purecall — pure-virtual reporter |
| 18 | `0x26c7c4c` | .pdata `0x26c7c4c` .. `0x26c7c66` (26 B) | same as previous; _purecall — pure-virtual reporter |
| 19 | `0x26c7c4c` | .pdata `0x26c7c4c` .. `0x26c7c66` (26 B) | same as previous; _purecall — pure-virtual reporter |
| 20 | `0x26c7c4c` | .pdata `0x26c7c4c` .. `0x26c7c66` (26 B) | same as previous; _purecall — pure-virtual reporter |
| 21 | `0x26c7c4c` | .pdata `0x26c7c4c` .. `0x26c7c66` (26 B) | same as previous; _purecall — pure-virtual reporter |
| 22 | `0x26c7c4c` | .pdata `0x26c7c4c` .. `0x26c7c66` (26 B) | same as previous; _purecall — pure-virtual reporter |
| 23 | `0x26c7c4c` | .pdata `0x26c7c4c` .. `0x26c7c66` (26 B) | same as previous; _purecall — pure-virtual reporter |
| … | *27 further slots, see C-classes.csv* | |

### Enlighten::MeshSimpOutput

- vtable RVA `0x35c1df8`, COL `0x361a280`, CHD `0x361a2a8`, TypeDescriptor `0x3b785c8`
- slots **27**, distinct targets **27**, `_purecall` **0**, `ret 0` **0**
- inheritance depth **5**, bases in BCA order (5): Enlighten::IMeshSimpOutput;Geo::IGeoSerialisable;Geo::IGeoReleasable;Geo::NonCopyable

| slot | target | .pdata extent | note |
|---:|---|---|---|
| 0 | `0x2aece70` | .pdata `0x2aece70` .. `0x2aecea7` (55 B) |  |
| 1 | `0x2ae9d00` | .pdata `0x2ae9d00` .. `0x2ae9d48` (72 B) |  |
| 2 | `0x2aec980` | .pdata `0x2aec980` .. `0x2aec994` (20 B) |  |
| 3 | `0x2aed700` | .pdata `0x2aed700` .. `0x2aeda81` (897 B) |  |
| 4 | `0x2aeb020` | .pdata `0x2aeb020` .. `0x2aeb07e` (94 B) |  |
| 5 | `0x1d2aee0` | leaf, **no .pdata entry** |  |
| 6 | `0x1fd62c0` | leaf, **no .pdata entry** |  |
| 7 | `0x2aeb780` | leaf, **no .pdata entry** |  |
| 8 | `0x2aeff50` | leaf, **no .pdata entry** |  |
| 9 | `0x2aeb750` | leaf, **no .pdata entry** |  |
| 10 | `0x2aeb7d0` | leaf, **no .pdata entry** |  |
| 11 | `0x2aeb7e0` | leaf, **no .pdata entry** |  |
| 12 | `0x2aeb7a0` | leaf, **no .pdata entry** |  |
| 13 | `0x2aeb800` | leaf, **no .pdata entry** |  |
| 14 | `0x2aeb600` | leaf, **no .pdata entry** |  |
| 15 | `0x2aeb5c0` | leaf, **no .pdata entry** |  |
| 16 | `0x2aeb9c0` | leaf, **no .pdata entry** |  |
| 17 | `0x2aeb980` | leaf, **no .pdata entry** |  |
| 18 | `0x265f2b0` | leaf, **no .pdata entry** |  |
| 19 | `0xf1f780` | leaf, **no .pdata entry** |  |
| 20 | `0xc96d70` | leaf, **no .pdata entry** |  |
| 21 | `0x2aeb960` | leaf, **no .pdata entry** |  |
| 22 | `0x2aeb900` | leaf, **no .pdata entry** |  |
| 23 | `0x2aeb8b0` | leaf, **no .pdata entry** |  |
| 24 | `0x2aeb860` | leaf, **no .pdata entry** |  |
| 25 | `0x2aeb830` | leaf, **no .pdata entry** |  |
| 26 | `0x2aeb920` | .pdata `0x2aeb920` .. `0x2aeb951` (49 B) |  |

### Enlighten::CpuSystem

- vtable RVA `0x35c39b0`, COL `0x361a818`, CHD `0x361a840`, TypeDescriptor `0x3b78808`
- slots **25**, distinct targets **23**, `_purecall` **0**, `ret 0` **0**
- inheritance depth **4**, bases in BCA order (4): Enlighten::BaseSystem;Geo::IGeoReleasable;Geo::NonCopyable

| slot | target | .pdata extent | note |
|---:|---|---|---|
| 0 | `0x2b0efb0` | .pdata `0x2b0efb0` .. `0x2b0efe7` (55 B) |  |
| 1 | `0x2afc430` | .pdata `0x2afc430` .. `0x2afc464` (52 B) |  |
| 2 | `0x2b07cc0` | .pdata `0x2b07cc0` .. `0x2b07d3d` (125 B) |  |
| 3 | `0x2b01910` | .pdata `0x2b01910` .. `0x2b01afb` (491 B) |  |
| 4 | `0x2b0fcc0` | .pdata `0x2b0fcc0` .. `0x2b0fd29` (105 B) |  |
| 5 | `0x2afd3d0` | .pdata `0x2afd3d0` .. `0x2afd3ff` (47 B) |  |
| 6 | `0x2b05c50` | leaf, **no .pdata entry** |  |
| 7 | `0xbb72c0` | leaf, **no .pdata entry** |  |
| 8 | `0x2b10890` | .pdata `0x2b10890` .. `0x2b108b1` (33 B) |  |
| 9 | `0x24c4580` | leaf, **no .pdata entry** |  |
| 10 | `0x2afd370` | .pdata `0x2afd370` .. `0x2afd3c6` (86 B) |  |
| 11 | `0x2afe070` | .pdata `0x2afe070` .. `0x2afe0a5` (53 B) |  |
| 12 | `0x2b12f30` | .pdata `0x2b12f30` .. `0x2b12fec` (188 B) |  |
| 13 | `0x2b065e0` | leaf, **no .pdata entry** |  |
| 14 | `0x2b06480` | leaf, **no .pdata entry** |  |
| 15 | `0x2b06480` | leaf, **no .pdata entry** | same as previous |
| 16 | `0x2b060f0` | leaf, **no .pdata entry** |  |
| 17 | `0x2b060f0` | leaf, **no .pdata entry** | same as previous |
| 18 | `0x2afd750` | .pdata `0x2afd750` .. `0x2afd773` (35 B) |  |
| 19 | `0x2afd8f0` | .pdata `0x2afd8f0` .. `0x2afd9b0` (192 B) |  |
| 20 | `0x2b05d60` | .pdata `0x2b05d60` .. `0x2b05d9a` (58 B) |  |
| 21 | `0x2afe600` | .pdata `0x2afe600` .. `0x2afe6b2` (178 B) |  |
| 22 | `0x2b05da0` | .pdata `0x2b05da0` .. `0x2b05dda` (58 B) |  |
| 23 | `0x2b079d0` | leaf, **no .pdata entry** |  |
| 24 | `0x2b114b0` | .pdata `0x2b114b0` .. `0x2b1153e` (142 B) |  |

### Geo::GeoMemoryStream

- vtable RVA `0x35c6038`, COL `0x361ba58`, CHD `0x361ba80`, TypeDescriptor `0x3b79220`
- slots **8**, distinct targets **8**, `_purecall` **0**, `ret 0` **0**
- inheritance depth **4**, bases in BCA order (4): Geo::IGeoStream;Geo::IGeoInputStream;Geo::NonCopyable

| slot | target | .pdata extent | note |
|---:|---|---|---|
| 0 | `0x2b18880` | .pdata `0x2b18880` .. `0x2b18905` (133 B) |  |
| 1 | `0x2b19420` | .pdata `0x2b19420` .. `0x2b19493` (115 B) |  |
| 2 | `0x2b1a630` | .pdata `0x2b1a630` .. `0x2b1a6c2` (146 B) |  |
| 3 | `0x564e60` | leaf, **no .pdata entry** |  |
| 4 | `0x2b19bc0` | leaf, **no .pdata entry** |  |
| 5 | `0x2b190a0` | leaf, **no .pdata entry** |  |
| 6 | `0x1c6a430` | leaf, **no .pdata entry** |  |
| 7 | `0x2b19bd0` | .pdata `0x2b19bd0` .. `0x2b19c50` (128 B) |  |

### AK::IAkPlugin

- vtable RVA `0x3549208`, COL `0x36198a0`, CHD `0x36198c8`, TypeDescriptor `0x3b792f0`
- slots **6**, distinct targets **4**, `_purecall` **3**, `ret 0` **0**
- inheritance depth **1**, bases in BCA order (1): —

| slot | target | .pdata extent | note |
|---:|---|---|---|
| 0 | `0x2840c90` | .pdata `0x2840c90` .. `0x2840cbb` (43 B) |  |
| 1 | `0x26c7c4c` | .pdata `0x26c7c4c` .. `0x26c7c66` (26 B) | _purecall — pure-virtual reporter |
| 2 | `0x26c7c4c` | .pdata `0x26c7c4c` .. `0x26c7c66` (26 B) | same as previous; _purecall — pure-virtual reporter |
| 3 | `0x26c7c4c` | .pdata `0x26c7c4c` .. `0x26c7c66` (26 B) | same as previous; _purecall — pure-virtual reporter |
| 4 | `0x548f80` | leaf, **no .pdata entry** | `xor al,al; ret` |
| 5 | `0x548d00` | leaf, **no .pdata entry** | `xor eax,eax; ret` |

### DolbyWwiseFX

- vtable RVA `0x3549240`, COL `0x3619aa0`, CHD `0x3619ac8`, TypeDescriptor `0x3b793d0`
- slots **9**, distinct targets **9**, `_purecall` **0**, `ret 0` **0**
- inheritance depth **4**, bases in BCA order (4): AK::IAkInPlaceEffectPlugin;AK::IAkEffectPlugin;AK::IAkPlugin

| slot | target | .pdata extent | note |
|---:|---|---|---|
| 0 | `0x2a08920` | .pdata `0x2a08920` .. `0x2a08983` (99 B) |  |
| 1 | `0x2a08dc0` | .pdata `0x2a08dc0` .. `0x2a08e2c` (108 B) |  |
| 2 | `0x550660` | leaf, **no .pdata entry** |  |
| 3 | `0x2a08ce0` | leaf, **no .pdata entry** |  |
| 4 | `0x548f80` | leaf, **no .pdata entry** | `xor al,al; ret` |
| 5 | `0x548d00` | leaf, **no .pdata entry** | `xor eax,eax; ret` |
| 6 | `0x2a08d00` | .pdata `0x2a08d00` .. `0x2a08dbe` (190 B) |  |
| 7 | `0x2a08a70` | .pdata `0x2a08a70` .. `0x2a08aa5` (53 B) |  |
| 8 | `0xc709e0` | leaf, **no .pdata entry** |  |

Reading the dumps: `BaseUpdateManager` slots 2-4 and 23 are `_purecall`, slots 6/12-15/64 are leaf getters - a wide interface with only part of it implemented. `CpuUpdateManager` repeats slots 6-63 **literally** (identical target RVAs) and diverges at 2-5, 23-24, 64-70: that divergence *is* the override boundary between the base and the derived class, visible without any symbol. **Observed.**

`Geo::GeoMemoryStream` (8 slots) is the image's only multiple-inheritance vtable and carries `Geo::NonCopyable` at `mdisp = 8`; `AK::IAkPlugin` (6 slots) is the pure Wwise plugin interface.

## 7. Aggregate and scope prefixes

| item | value |
|---|---|
| total classes with a vtable | **67** |
| total vtables | **67** |
| total virtual slots | **774** |
| distinct slot targets | **364** |
| TypeDescriptors | **79** |
| TypeDescriptors without COL | **12** |
| deepest hierarchy | **5** |
| largest vtable | **71** slots (`Enlighten::BaseUpdateManager`, `Enlighten::CpuUpdateManager`) |
| namespaces seen | **5** |

`C-scope-prefixes.csv` (prefix = text before the first `::`):

| prefix | classes with a COL | slots | TypeDescriptors |
|---|---:|---:|---:|
| `Enlighten` | 44 | 672 | 48 |
| `(global)` | 9 | 35 | 12 |
| `Geo` | 7 | 45 | 10 |
| `std` | 4 | 8 | 4 |
| `AK` | 3 | 14 | 5 |

**What is *not* in that table is the point**: no `Engine`, no `Overwatch`, no `LM`, no `Net`, no `PhysX`, no `UObject`, no `<lambda>`, no `stdext`, no `boost`. The scope-prefix census cannot name a game subsystem because the image holds no game-subsystem mangled name at all. A prefix table that shows such entries was not produced from this file.

## 8. Secondary structures

### 8.1 Base-class adjacency (`_s__RTTIBaseClassArray` style)

Per-class group as emitted, all RVAs in `.rdata`:

| class | COL | CHD | BCA | BCDs (class itself first) |
|---|---|---|---|---|
| `std::exception` | `0x3619628` | `0x3619650` | `0x3619668` | `0x3619678` |
| `std::logic_error` | `0x36196a0` | `0x36196c8` | `0x36196e0` | `0x36196f8`, `0x3619678` |
| `std::length_error` | `0x3619720` | `0x3619748` | `0x3619760` | `0x3619780`, `0x36196f8`, `0x3619678` |
| `type_info` | `0x36197a8` | `0x36197d0` | `0x36197e8` | `0x36197f8` |
| `std::bad_exception` | `0x3619820` | `0x3619848` | `0x3619860` | `0x3619878`, `0x3619678` |
| `AK::IAkPlugin` | `0x36198a0` | `0x36198c8` | `0x36198e0` | `0x36198f0` |
| `DGTFAllocatorWwise` | `0x3619a20` | `0x3619a48` | `0x3619a60` | `0x3619a78`, `0x36199f8` |
| `DolbyWwiseFX` | `0x3619aa0` | `0x3619ac8` | `0x3619ae0` | `0x3619b08`, `0x36199a8`, `0x3619948`, `0x36198f0` |
| `AK::IAkPluginParam` | `0x3619b30` | `0x3619b58` | `0x3619b70` | `0x3619b88`, `0x3619bb0` |
| `AK::IAkRTPCSubscriber` | `0x3619c00` | `0x3619bd8` | `0x3619bf0` | `0x3619bb0` |
| `DolbyWwiseFXParams` | `0x3619c28` | `0x3619c50` | `0x3619c68` | `0x3619c88`, `0x3619b88`, `0x3619bb0` |
| `DGTFProcessorFXVSA714HP` | `0x3619cb0` | `0x3619cd8` | `0x3619cf0` | `0x3619d08`, `0x3619d30` |
| ... 55 more rows in `out_rtti_layout.json` | | | | |

Two hierarchies worth quoting for a re-implementation:

* `Geo::GeoMemoryStream` COL `0x361ba58`, depth 4. BCA order: `Geo::IGeoStream;Geo::IGeoInputStream;Geo::NonCopyable` - `Geo::NonCopyable` appears with `mdisp = 8`, i.e. as the second base subobject at offset 8 of the object. Its BCD attributes are `0x4d` (`0x40|0x04|0x08|0x01`) against `0x40` for every ordinary base. **Observed.**
* `Geo::IffWriter` COL `0x361bc00`, depth 4, depth chain: `Geo::IGeoStream;Geo::IGeoInputStream;Geo::NonCopyable`.

CHD `attributes` values seen: `0x0` and `0x1` only (bit 0 = the hierarchy contains a virtual base, per `rttidata.h`). Reading individual BCD attribute bits beyond bit 0 is **inferred** from the SDK header, not read from this image.

### 8.2 C++ exception-handling tables (`FuncInfo`)

| magic | `.text` (immediate operands) | `.rdata` (real FuncInfos) |
|---|---:|---:|
| `0x19930520` | 20 | **2** (`0x34a32b0`, `0x34a3350`, both all-zero bodies) |
| `0x19930521` | 5 | **0** |
| `0x19930522` | 7 | **87** (`0x34a8418`, `0x34a8ac0`, `0x34b5078` ... `0x3549470`) |
| `0x19930524` | 0 | 0 |

So the image carries **89 uncompressed `FuncInfo` records**, clustered in `.rdata 0x34a8418..0x3549470`. A `0x19930522` record decodes as, for example, `magic, maxState=1, pUnwindMap=0x37da828, nTryBlocks=0, pTryBlockMap=0, nIPMapEntries=2, pIPToStateMap=0x37da830` - unwinding (destructor funclets) with no `catch`. Field values **observed**; the field *order* is the documented `FuncInfo` layout, **inferred**.

A first pass looked for the magic as the byte string `20 05 93 01` and found nothing. The correct little-endian encoding of `0x19930520` is `20 05 93 19`. Recorded because the mistake is easy to repeat.

### 8.3 Unwind handlers in `.pdata`

All 201,246 `UNWIND_INFO` records were parsed (every `.pdata` entry's third dword points into `.rdata`, and all of them resolve):

| UNWIND_INFO flags | entries | meaning |
|---|---:|---|
| 0 | 111,013 | no handler |
| 1 (`EHANDLER`) | 64 | exception handler |
| 2 (`UHANDLER`) | 490 | termination handler |
| 3 (both) | 8,235 | exception + termination |
| 4 (`CHAININFO`) | 81,444 | chained to a primary record |

| handler RVA | functions | shape |
|---|---:|---|
| `0x26c3c48` | 7,795 | `__GSHandlerCheck` - decodes the GS cookie location from `[r8]` flags and compares against `__security_cookie` |
| `0x26c8aac` | 562 | C++ EH with **compressed** handler data (no magic in the blob) - `__CxxFrameHandler4` family |
| `0x26c4678` | 204 | same family |
| `0x26c8b74` | 129 | same family |
| `0x26c8a24` | 65 | **full** `FuncInfo`, magic `0x19930522` - `__CxxFrameHandler3` family |
| `0x2ebae9c` | 22 | full `FuncInfo` `0x19930522`, calls `0x26c3c68` (the GS body) first - `__GSHandlerCheck_EH` shape |
| `0x26c4044` | 11 | handler data RVA = 1 (no handler data) |
| `0x2ebcb2c` | 1 | single use |

The RVAs and counts are **observed**; the handler *names* are **inferred** from the x64 calling convention (`rcx`=ExceptionRecord, `rdx`=EstablisherFrame, `r8`=ContextRecord, `r9`=DispatcherContext) and the handler-data shape. The dominant handler is the stack-cookie checker, not a C++ dispatcher - consistent with only 89 full FuncInfos across 201,246 functions.

### 8.4 Game-domain class names

The brief asks for the top 200 game-domain `.?AV` names. **There are none.** The complete set of `.?AV` names in the image is the 79 rows of section 2.2, and every one is middleware or `std`. Reported as a result, not as a gap: the absence is exactly what proves `/GR-` on the game's own translation units. Section 11 lists what the image *does* name.

## 9. `.data` survey

Initialised part `0x3846000..0x3b79600` = 3,356,160 bytes = 820 pages of 4 KiB (`C-data-pages.csv`: one row per page).

| metric | value |
|---|---|
| 8-byte qwords | 419,520 |
| qwords with any nonzero byte | 292,921 (69.8 %) |
| nonzero bytes | 1,551,296 of 3,356,160 (46.2 %) |
| qwords that are in-image pointers | **40,181 (9.6 %)** |
| ... into `.text` | 8,838 |
| ... into `.rdata` | 22,488 |
| ... into `.data` | 8,854 |
| ... into any other section | 1 |
| qwords pointing at a COL | **0** |
| qwords pointing at a vtable start | **0** |
| qwords pointing at a TypeDescriptor | **0** |

Page density (in-image pointers per 4 KiB page):

| pointers on page | pages |
|---|---:|
| 0 | 370 |
| 1-2 | 28 |
| 3-16 | 93 |
| 17-128 | 215 |
| 129-512 | 114 |

The densest pages are pointer tables, not objects: `0x39fb000..0x3a00fff` is six pages of 512/512 `.text` pointers (3,072 consecutive code pointers in `.data`); `0x3ad3000` is 512/512 `.rdata` pointers; `0x3a0e000` is 450 `.data` pointers (a free-list or intrusive list, **inferred**). **Observed.**

### 9.1 BSS confirmed

`0x3b79600..0x450a3bc` is **10,030,524 bytes, every one `0x00`**, and the padding `0x450a3bc..0x450b000` is zero too. A zero read in that range is not a value - it is memory the loader creates. This matters for RTTI work: `.data` holds **no** RTTI (0 COL/vtable/TypeDescriptor pointers), so no vtable can be reached through a global by RTTI alone. **Observed.**

## 10. The RTTI-free vtable problem

`.rdata` is 1,192,427 8-byte qwords. **296,847** of them are `.text` addresses, forming 2,551 contiguous runs (2,012 of length >= 2, 1,574 of length >= 8, 902 of length >= 32). Only 774 slots - **0.26 %** - are described by RTTI.

| run start | slots | bytes | note |
|---|---:|---:|---|
| `0x31744f8` | 40030 | 320240 | starts right after a float constant table |
| `0x2f2e588` | 39016 | 312128 | starts right after the IAT (`0x2f2d000+0x1548`) |
| `0x3253760` | 18159 | 145272 |  |
| `0x31c2858` | 12387 | 99096 |  |
| `0x32403c0` | 9843 | 78744 |  |
| `0x3219440` | 8108 | 64864 |  |
| `0x315d9d0` | 7593 | 60744 |  |
| `0x320aea8` | 7074 | 56592 |  |
| `0x31e0728` | 6022 | 48176 |  |
| `0x3234a78` | 5928 | 47424 |  |
| `0x32291b0` | 5909 | 47272 |  |
| `0x3148f18` | 5404 | 43232 |  |

**Why these cannot be split into classes from bytes alone.** With `/GR-` MSVC emits a vtable as nothing but consecutive virtual-function pointers - no COL slot, no length, no separator - and the linker packs every vtable of the module back-to-back. A run of 40,030 pointers is therefore a *chain* of vtables, of function-pointer tables, or both, and the boundary between two classes is invisible. Two corroborating observations: (a) the same 8-slot shape `[ret 0, f, f, f, getter, f, 0x21c3230, 0x54a2f0]` recurs at `0x31744f8`, `0x3253760` and `0x31c2858` - three separate places in `.rdata` with identical layout, i.e. a template family rather than one class; (b) run lengths are not class counts, so any 'N classes' figure derived from them would be invented.

One alternative explanation is ruled out from the bytes: these runs are not a Control Flow Guard target table. The load config at `0x3614c50` reads `GuardCFFunctionTable (+0x80) = 0` and `GuardCFFunctionCount (+0x88) = 0`, and a CFG table would hold 4-byte RVAs, not 8-byte addresses. **Observed.**

**What would recover it**: cross-references. A vtable is referenced from its class's constructor (`mov [this], offset ??_7...`) and its constructor's `new` size gives the instance size. That is a disassembler job (Ghidra xref walk), not a byte-pattern job, and it is outside this analysis. **Open.**

## 11. Which libraries are linked (naming evidence)

The part of the brief's question 4 that *can* be answered for this image, from evidence other than RTTI.

### 11.1 Imports - one

| DLL | functions |
|---|---|
| `Overwatch_loader.dll` | 1 (ordinal 1) |

The module imports exactly one ordinal from one DLL. The static CRT is linked in (`_purecall` at `0x26c7c4c`, `__security_cookie` checks through `__GSHandlerCheck`), consistent with `/MT` and with the 65 MB image. **Observed.**

### 11.2 Exports - 94 functions, 76 named

The export table names the SDKs the image deliberately re-exports:

| export group | examples (RVA) | count |
|---|---|---|
| NVIDIA NGX / DLSS | `NVSDK_NGX_D3D12_CreateFeature` `0x283c0d0`, `NVSDK_NGX_Parameter_SetF` `0x283cbc0`, `NVSDK_NGX_UpdateFeature` `0x283ff80` | 41 |
| AMD GPU Services (AGS) | `agsInitialize` `0x2c09570`, `agsDriverExtensionsDX12_CreateDevice` `0x2c0b4b0`, `agsSetDisplayMode` `0x2c0df90` | 30 |
| D3D12 SDK | `D3D12SDKVersion` `0x348f4f0`, `D3D12SDKPath` `0x3ab61e8` | 2 |
| driver hints | `NvOptimusEnablement` `0x3846310`, `AmdPowerXpressRequestHighPerformance` `0x3846314` | 2 |
| Wwise plugin registry | `g_pAKPluginList` `0x4293a38` - **inside the BSS tail**, zero on disk | 1 |

`g_pAKPluginList` at RVA `0x4293a38` lies in `0x3b79600..0x450a3bc`, so the exported symbol's storage reads as zero in this file and is filled by `AK::SoundEngine::Init` at runtime. **Observed.**

### 11.3 Middleware strings (source paths and diagnostics)

| library | markers | example anchor |
|---|---:|---|
| Audiokinetic Wwise 2022 | 105 | `0x3510a40` `D:\DEV\Prometheus\3rdPartyArchive\Audiokinetic\Wwise2022\SDK\samples\Plugins\AkAudioInput\...` |
| Geomerics Enlighten 3 | 22 | `0x331cdc0` `D:\Madness\production\Worker\2_25_0_1\3rdparty\EnlightenSDK\Src\EnlightenAPI\LibSrc\Enlighten3\EnlightenUtils...` |
| Google protobuf telemetry | 95 | `0x3142a20` `CHECK failed: ::google::protobuf::internal::IsStartupProtobufLibraryStarted()` |
| jemalloc / mimalloc | 32 / 6 | `0x34c5478` `<jemalloc>: Error setting TSD`, `0x346e390` `mimalloc: ` |
| libcurl | 8 | `0x35e3dfa` `# This file was generated by libcurl!` |
| Steam | 8 | `0x2f7d188` `SteamClient020` |
| Vivox | 1 | `0x2f80ec0` `VivoxSDK` |
| Battle.net voice client | 43 | `0x33a69d0` `...\3rdparty\Battle.net.labs\voice_client\4.0.9\source\lib-telemetry\proto\...` |
| Intel XeSS | 2 | `0x335ecf8` `XeSS: xessD3D12Init causes an exception` |
| Blizzard telemetry protos | 149 | `0x3142af0` `Blizzard.Telemetry.Pro.Client.World.HotfixEvent` |

The build roots in those strings (`D:\Madness\production\Worker\2_25_0_1\`, `D:\DEV\Prometheus\`, `c:\Prometheus\CompiledAssets`) identify the build as **Overwatch 2.25.0.1**. That is the only in-image evidence of the game's own identity; `.text` holds **zero** `.?A` bytes, so no game class name leaks through an assert or a log line. **Observed.**

Both `jemalloc` and `mimalloc` have strings in this image. Whether both are *active* cannot be decided from strings; **open.**

## 12. Anomalies, open questions, and what this means for the port

| # | finding | class |
|---:|---|---|
| 1 | RTTI present for exactly five namespaces, zero game classes | observed |
| 2 | All 79 TypeDescriptors in `.data` (MSVC normally uses `.rdata`); the group ends 0x180 bytes before BSS | observed; cause **open** |
| 3 | 12 TypeDescriptors have no COL (interfaces / mixins) - listed in 2.3 | observed |
| 4 | 214 of 774 slots point at functions with no `.pdata` entry (leaf getters) | observed; each verified as code |
| 5 | 3 slot vectors shared by 7 / 2 / 4 classes (`/OPT:ICF`) | observed |
| 6 | 0 COLs without a vtable, 0 vtables without a COL, 0 slot targets outside `.text` | observed |
| 7 | 0 demangle failures, 0 names needing back-references | observed |
| 8 | 296,847 `.rdata` code-pointer qwords vs 774 RTTI slots (0.26 %) | observed |
| 9 | vtable chains cannot be split without xrefs (largest run 40,030 slots) | **open** |
| 10 | 89 full `FuncInfo` + ~960 compressed-handler functions; dominant unwind handler is the GS cookie checker | observed / inferred |
| 11 | `g_pAKPluginList` exported into BSS - reads as zero in this file | observed |
| 12 | 1 import (one ordinal) from `Overwatch_loader.dll` | observed |
| 13 | The four `std::` exception vtables are byte-identical but describe a `logic_error`-shaped object; not explainable as ICF folding | **open** |
| 14 | 20 `.text` hits of the bytes `20 05 93 19` are immediate operands, not FuncInfos | observed |

**For the port (AGENTS.md rules):** section 2.2 is the *complete* RTTI-derived class list of this image; there is nothing further to enumerate with RTTI. Class structure for the game's own systems has to come from the vtable/xref route (Ghidra), and this report supplies what that route needs: 67 known-good RTTI anchors to calibrate a vtable recogniser, and the fact that a game-class vtable carries **no** `[-1]` COL slot. The 79 demangled names with their TypeDescriptor/COL/vtable RVAs are tier-B facts (read value plus proof) and usable directly.

## Appendix - files

| file | contents |
|---|---|
| `C-classes.csv` | 67 rows: the full class inventory, sorted by slot count |
| `C-scope-prefixes.csv` | 5 rows: namespace census |
| `C-data-pages.csv` | 820 rows: `.data` page-level pointer density |
| `out_typedesc.json` | 79 TypeDescriptors (79 in `.data`, 0 in `.rdata`) |
| `out_cols.json` | 67 COLs |
| `out_vptr_raw.json`, `out_vtables.json` | vtable pointers and resolved slot runs |
| `out_classes.json` | per-class record (basis of the CSV) |
| `out_rtti_layout.json` | COL/CHD/BCA/BCD groups |
| `out_dumps.md` | the slot dumps of section 6 |
| `out_funcinfo.json`, `out_funcinfo_dec.json`, `out_unwind_handlers.json` | EH tables |
| `out_orphans.json`, `out_strings.json` | RTTI-free runs, middleware string census |
| `scripts/img.py` | PE / RVA / `.pdata` helpers (RVA-flat aware) |
| `scripts/demangle.py` | the MSVC type-name demangler used here |
| `scripts/s1_*` ... `s14_*` | the measurement steps, in the order of this report |

Reproduce from scratch:

```sh
cd analysis
python scripts/s1_typedesc.py && python scripts/s2_cols.py && python scripts/s3_vtables.py
python scripts/s4_slots.py && python scripts/s6_inventory.py && python scripts/s11_map.py
python scripts/s12b_dumps.py && python scripts/s9_data.py && python scripts/s10_unwind.py
python scripts/s5_funcinfo.py && python scripts/s13_strings.py && python scripts/s14_report.py
```

