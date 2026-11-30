# F0 — What `module_offline.bin` is: layout, integrity, and content census

Lead-agent measurements (this session). Every number was produced by a script
run against the file itself; the commands are restated so they can be re-run.
Tags: **[observed]** read from bytes, **[inferred]** concluded from a pattern.

## 1. Identity

| item | value |
|---|---|
| path | `E:\overwatch-client-rs\dev\data\offline_recover\module_offline.bin` |
| size | 75,726,848 bytes (`0x4838000`) |
| sha256 | `12acfd1126c2fe2464f5e29892523bd258412fac8b11449dc9bb3fed22eb6300` |
| md5 | `e40f46cdd8f9411923bebca506682d78` |
| format | PE32+ x86-64 GUI, DOS magic `MZ`, PE signature at `0x1b8`, 8 sections |
| image base | `0x140000000` (= preferred base; the file needs no relocation) |
| TimeDateStamp | `0x6ac6f464` |
| AddressOfEntryPoint | RVA `0x540fd0` (`0x140540fd0`) |
| Checksum field | `0x3ead3e6` |
| FileAlignment / SectionAlignment | `0x200` / `0x1000` |
| SizeOfImage | `0x4838000` |

The size equals `SizeOfImage` rounded up to `FileAlignment`, i.e. the file is a
whole mapped image and nothing more. **[observed]**

## 2. The layout fact that governs everything: the file is RVA-flat

`file offset == RVA`. Section *i*'s bytes begin at the file offset equal to its
`VirtualAddress`. The section table still carries the **disk** `PointerToRawData`
values, so a normal PE loader reads the wrong bytes everywhere. **[observed]**

Proof, side by side at the two candidate offsets:

| section | bytes at header `PointerToRawData` | bytes at `VirtualAddress` |
|---|---|---|
| `.text` | `module_offline.bin[0x400]` = `0000000000000000…` (zeros) | `[0x1000]` = `4053488b442440488bd94885c0745a4c…` (code) |
| `.pdata` | `[0x3b77e00]` = `9c59614301000000090000…` (not RUNTIME_FUNCTIONs) | `[0x450b000]` = `001000006b10000050846403…` (`{RVA 0x1000, RVA 0x106b, unwind 0x3846450}`) |
| `.reloc` | `[0x3df4200]` = zeros | `[0x478a000]` = `00e0f202b402000048a550a5…` (a valid relocation block) |

Command: read `struct` section table at `opt+0xF0`, then compare
`data[va:va+32]` with `data[ra:ra+32]` for each of the 8 sections — all 8 differ.

**This is the exact cause of the documented `analyzeHeadless -import
module_offline.bin` failure** (docs/ghidra-project.md:104 attributes it to
"data directories are not valid"; they *are* valid — the section raw pointers
are not). Reproduced this session with REA 6.4.0 → Ghidra 12.1.4, and the
loader's own log names the mechanism:

```
ERROR Large number of functions 57f408 (ExportDataDirectory)
ERROR Invalid RVA 441f0f667f73 (ImportDataDirectory)
ERROR Invalid RVA 4803b395d8158d48 (ImportDataDirectory)     <- x86 code read as an RVA
INFO  TLS callbacks at 65725f7375636f66 (TLSDirectory)       <- ASCII "ofocus_e" read as a pointer
ERROR Invalid DebugDirectory (DebugDirectory)
ERROR REPORT: Function entryPoint may not be created on defined data
        at ImageRuntimeFunctionEntries_X86.markup(...)
        at ExceptionDataDirectory.markup(...)
        at PeLoader.load(PeLoader.java:145)
ERROR REPORT: Import failed for file: …/target-12acfd1126c2.bin
```

Full log: `analysis/rea/module_offline_ghidra_stdout.txt`. **[observed]**

## 3. Cross-check against `Overwatch_clean.exe`: same image, two layouts

`Overwatch_clean.exe` (same folder) is a **normal-layout PE** with the same
headers (`TimeDateStamp 0x6ac6f464`, same entry point, same 11 data
directories) but sections at their on-disk raw offsets.

Mapping its sections into RVA space and comparing against `module_offline.bin`
per section:

| section | VirtualSize | differing bytes |
|---|---:|---:|
| `.text` | 49,460,179 | **0** |
| `.rdata` | 9,539,416 | **0** |
| `.data` | 13,386,684 | **0** |
| `.pdata` | 2,414,952 | **0** |
| `_RDATA` | 131,808 | **0** |
| `.rodata` | 4,704 | **0** |
| `.rsrc` | 53,424 | **0** |
| `.reloc` | 709,004 | **0** |

Total 75,723,148 image bytes, **0 differences**. The two files are the same
image in two layouts; `Overwatch_clean.exe`'s `.text` is already the plaintext
code (entropy 6.654), so both artifacts carry the decrypted image. **[observed]**

Consequences:

* `module_offline.bin` adds **no bytes** that `Overwatch_clean.exe` lacks, and
  loses one thing: the trailing Authenticode certificate table.
* `Overwatch_clean.exe` is the only one of the two that a PE loader accepts, so
  it is the correct object to hand a disassembler. Its bytes are identical, so
  every address in this report applies to both.

## 4. Section census

| section | RVA | VirtualSize | disk raw size | entropy | zero % | nonzero pages |
|---|---|---:|---:|---:|---:|---:|
| `Headers` | `0x0` | `0x1000` | – | – | – | 1 |
| `.text` | `0x1000` | `0x02f2b3d3` | `0x02f2b400` | 6.654 | 8.8 | 12,076 |
| `.rdata` | `0x2f2d000` | `0x00918f58` | `0x00919000` | 6.307 | 25.9 | 2,318 |
| `.data` | `0x3846000` | `0x00cc43bc` | `0x00333600` | 1.404 | 88.4 | 705 |
| `.pdata` | `0x450b000` | `0x0024d968` | `0x0024da00` | 7.012 | 6.1 | 590 |
| `_RDATA` | `0x4759000` | `0x000202e0` | `0x00020400` | 6.015 | 34.2 | 29 |
| `.rodata` | `0x477a000` | `0x00001260` | `0x00001400` | 5.823 | 24.4 | 2 |
| `.rsrc` | `0x477c000` | `0x0000d0b0` | `0x0000d200` | 5.844 | 8.5 | 14 |
| `.reloc` | `0x478a000` | `0x000ad18c` | `0x000ad200` | 5.465 | 2.5 | 174 |

`.text` has no zero *pages*; its 8.8 % zeros are single bytes inside
instructions and constants (largest `0x00` run anywhere in `.text` is 56 bytes;
largest `0xCC` run is 22,180 bytes total across 954 runs ≥16). **[observed]**

`.data`'s low entropy and 88.4 % zeros are the BSS tail: raw data ends at RVA
`0x3b79600`, virtual size runs to `0x450a3bc`, so `0x3b79600..0x450a3bc` is
zero-filled memory the loader creates and the client writes at startup.

## 5. Data directories — all 11 of them land inside a declared section

| idx | name | RVA | size | inside |
|---|---|---|---:|---|
| 0 | Export | `0x3840330` | `0x1088` | `.rdata` |
| 1 | Import | `0x38413b8` | `0x1e0` | `.rdata` |
| 2 | Resource | `0x477c000` | `0xd0b0` | `.rsrc` |
| 3 | Exception | `0x450b000` | `0x24d968` | `.pdata` |
| 4 | Certificate | `0x3ea1400` | `0x28d0` | **not present** (see §6) |
| 5 | BaseReloc | `0x478a000` | `0xad18c` | `.reloc` |
| 6 | Debug | `0x361942c` | `0x54` | `.rdata` |
| 9 | TLS | `0x3619600` | `0x28` | `.rdata` |
| 10 | LoadConfig | `0x3614c50` | `0x140` | `.rdata` |
| 12 | IAT | `0x2f2d000` | `0x1548` | `.rdata` |
| 13 | DelayImport | `0x3840180` | `0x40` | `.rdata` |

## 6. What the flat image is missing

1. **The Authenticode certificate table.** Directory 4 is a *file offset* in PE
   semantics; the flat file stops at `SizeOfImage`, so the 10,448-byte
   `WIN_CERTIFICATE`/PKCS#7 blob (the Blizzard EV signature plus the RFC3161
   timestamp token) is absent — RVA `0x3ea1400` is inside the `.data` BSS tail
   and reads as zeros. It survives in `Overwatch_clean.exe` at file offset
   `0x3ea1400`. See `B-resources-signature.md` §4. **[observed]**
2. **Nothing else.** Every section the disk PE declares is present in full and
   byte-exact; the only bytes that are known-wrong are the 16 at RVA
   `0x540ff0..0x540fff` (`a22bf9006176d43d5a9f884f677967c7`), which the
   recovery report documents as unrecoverable and which two warm process images
   contradict. Not re-verified here — no warm image is present in this folder.

## 7. `.pdata` census (the exception directory)

201,246 `RUNTIME_FUNCTION` records of 12 bytes. Classified by the
`UNWIND_INFO` flags byte (`data[unwind_rva] >> 3`):

| item | count |
|---|---:|
| records | 201,246 |
| real functions (`UNW_FLAG_CHAININFO` clear) | **119,802** |
| chained continuations (`UNW_FLAG_CHAININFO` set) | **81,444** |
| of the real functions: exception handler (`EHANDLER`) | 8,299 |
| … termination handler (`UHANDLER`) | 490 |
| … no handler | 111,013 |

These match `docs/ghidra-project.md`'s audit numbers exactly (119,802 /
81,444), which independently confirms this `.pdata` is the install's own
table. **[observed]**

## 8. Code coverage: `.pdata` is not the whole function census

| measure | bytes | share of `.text` |
|---|---:|---:|
| `.text` VirtualSize | 49,460,179 | 100 % |
| inside a **real** function extent | 28,518,321 | 57.7 % |
| inside any extent (real + chained continuation) | 44,567,808 | 90.1 % |
| **not described by any record (the gap)** | **4,892,371** | **9.9 %** |

Within the gap, decoding from every `.text` address that a 64-bit data pointer
references:

| measure | value |
|---|---:|
| gap entry points referenced by `.rdata`/`.data` pointers | 72,789 |
| of those, bodies decoded to `ret`/`jmp` within 256 bytes | 72,648 |
| total bytes those bodies occupy | 1,534,252 (31.4 % of the gap) |
| overlap between any two of those bodies | **0 bytes** |
| body size: median / mean / p90 / max | 18 / 21.1 / 42 / 253 bytes |
| sampled 400 of them: contiguous decode, terminates in `ret`/`jmp`, preceded by `0xCC` | 394 (98.5 %) |
| those 72,789: located in the `.pdata` gap / in a `.pdata` body | 72,786 / 3 |

**Conclusion [inferred, high confidence].** About **72.8 k leaf functions**
(`lea/mov …, [rip+…]; ret` getters, ICF-folded deletes, `mov al,1; ret`
predicates) exist in `.text` that MSVC emitted **without** `UNWIND_INFO` — they
have no stack frame and no handler, so they never appear in `.pdata`. The
exception directory is therefore a *complete* census of functions that need
unwinding, and an *incomplete* census of functions. Any tool that builds its
function list from `.pdata` alone (like this project's Ghidra map) cannot see
them.

The remaining gap bytes are code that neither `.pdata` nor a data pointer
reaches: e.g. a 212,538-byte run starting at RVA `0x44b6` decodes as ordinary
code (950 instructions in its first 4 KB, entropy 5.807, `int3` padding inside
it). So there is a third population — functions with no `.pdata` record, no data
pointer and no known caller — whose size is not established here; a recursive
descent (or the disassembler) is needed to count it.

## 9. Internal coherence: data pointers agree with code boundaries

Sweeping every 8-byte-aligned slot of `.rdata` and the initialised part of
`.data` for values in `[0x140001000, 0x14030c3d3)`:

| classification of the target | 64-bit pointers |
|---|---:|
| a real `.pdata` function start | 116,743 |
| a gap entry (leaf function, no `.pdata`) | 188,939 |
| **inside a real function's body** | **3** |
| total | 305,685 |

Out of 305,685 code pointers, **3** land mid-body. If any page of the recovered
`.text` were shifted, mistranslated or mis-decrypted, this rate could not hold:
a one-byte shift anywhere in a function would move its start off the pointer.
This is independent, whole-image evidence that the recovered `.text` is the
client's genuine code stream. **[observed]**

Distribution of the distinct targets: 118,646 distinct `.text` addresses are
referenced (114,228 real starts, the rest gap entries). The most-referenced
addresses are `0x14053a420` (`ret` — 53,137 references) and `0x14053a070`
(`mov al,1; ret` — 17,205 references): the signature of aggressive
`/OPT:ICF` folding of empty destructors and trivial predicates.

## 10. RTTI: present, but only for 67 classes and all of it outside `.rdata`'s name section

* `.rdata` contains **zero** occurrences of the MSVC RTTI name prefix `.?A`.
* The whole file contains **79** `.?AV…` TypeDescriptor name fields, **all of them
  in `.data`** at RVA `0x3ad8520` … `0x3b79460` (inside `.data`'s initialised
  region, just below the BSS tail).
* Scanning `.rdata` for `CompleteObjectLocator` records (`signature == 1`,
  `pSelf == own RVA`) finds **67** valid COLs; every one of them points its
  `pTypeDescriptor` into `.data`, which is why a scan that expects the type
  descriptor inside `.rdata` finds nothing.
* Locating `0x140000000 + COL_rva` in the eight bytes immediately before a
  vtable gives **67 vtables** (774 virtual slots total: median 4, mean 11.6,
  max 71).
* Examples: `.?AVexception@std@@`, `.?AVlogic_error@std@@`,
  `.?AVlength_error@std@@`, `.?AVbad_exception@std@@`, `.?AVtype_info@@`,
  `.?AVIAkPlugin@AK@@`, `.?AVCSingletonCriticalSection@@`,
  `.?AVDolbyWwiseFX@@`, `.?AVDGTFProcessorFXVSA714HP@@`.

**Consequence for analysis.** RTTI exists but describes **only third-party
C++**: of the 79 TypeDescriptor names, 48 are `Enlighten::*`, 10 are `Geo::*`,
5 are `AK::*` (Wwise), 4 are `std::*` and 12 are unnamespaced third-party —
**not one of them is a game class** (`C-rtti-vtables.md` §0). Because a class
compiled with RTTI always carries its mangled name in the image and there is no
other `.?A` string anywhere in it, the game code was compiled with `/GR-`.
Class identity for the game's own objects therefore has to come from
call-graph shape, strings and behaviour, not from RTTI. **[observed counts;
the per-TU `/GR-` inference is inferred]**

## 11. Function-pointer clusters in `.rdata`

Runs of ≥4 consecutive 8-byte pointers into `.text`: **1,810 runs, 295,835
slots**. The four largest:

| RVA | slots | bytes |
|---|---:|---:|
| `0x31744f8` | 40,030 | 320,240 |
| `0x2f2e588` | 39,016 | 312,128 |
| `0x3253760` | 18,159 | 145,272 |
| `0x31c2858` | 12,387 | 99,096 |

The runs repeat a small alphabet of targets (`ret`, `mov al,1; ret`, a
`call [rax+0x28]; jmp` thunk), i.e. they are **vtable clusters** whose empty
slots collapsed to the same ICF addresses — plus at `0x2f2e588`, immediately
after the IAT, a table of 512-distinct consecutive text pointers, which is a
dispatch/redirect table rather than a vtable. Only **67** of the run starts have
a `CompleteObjectLocator` in front of them (§10), so the overwhelming majority
of these tables belong to classes compiled without RTTI (or are plain function
pointer tables); they can still be enumerated as pointer arrays, but not named.
**[observed runs; classification inferred]**

## 12. Provenance (summary; details in `B-resources-signature.md`)

| item | value |
|---|---|
| PDB path (debug directory, CodeView) | `D:\Madness\production\Worker\2_25_0_1\_Bin\Overwatch.pdb` |
| TLS callbacks | 3 slots (`0x2F7A948/50/58`), **all three point at `0x53A420` = `c2 00 00` (`ret 0`)** in `int3` padding with no `.pdata` record; the same address is `__guard_check_icall_fptr`, so CFG's per-call check is inert too (load config `GuardFlags = 0x100` only, CF table null, `GUARD_CF` clear). **[observed]** |
| PDB GUID | `5e3d77ca-75a7-4350-a446-35d1c22f27fc`, age 1 |
| FileVersion | `2.25.0.23432` (fixed info: MS `0x00020019` → 2.25, LS `0x00005B88` → 23432; `Flags = 0x2` = `VS_FF_PRERELEASE`; `ProductVersion` is 0.0.0.0 and `FileOS` is `VOS_UNKNOWN`) |
| ProductName / FileDescription | `Overwatch` / `Overwatch Application` |
| CompanyName | `Blizzard Entertainment` |
| Copyright | `Copyright (C) 2026 Blizzard Entertainment` |
| Manifest | `asInvoker`, `dpiAware=true`, `dpiAwareness=PerMonitorV2,PerMonitor`; no product strings |
| Resources | 4 types / 13 entries: 9 `RT_ICON`, 2 `RT_GROUP_ICON`, 1 `RT_VERSION`, 1 `RT_MANIFEST` |
| Authenticode | EV code-signing, subject `C=US, ST=California, L=Irvine, O=Blizzard Entertainment, Inc., CN=Blizzard Entertainment, Inc.`, issued by `DigiCert Trusted G4 Code Signing RSA4096 SHA384 2021 CA1`, sha256 image hash `236a2df5…739cff7d`, RFC3161 timestamped |
| Imports | **one** DLL descriptor: `Overwatch_loader.dll`, **one** function, **by ordinal 1**. Behind it sit a 681-slot residual IAT (23 groups, 658 entries, 624 names permanently blanked) and two delay imports from `dbghelp.dll` (`MiniDumpWriteDump`, `EnumerateLoadedModules64`) |

The single-ordinal import from its own loader DLL is the structural fact that
explains the rest of the binary's shape: no Win32 API arrives through the static
import table, so every OS call, every D3D entry point and every file operation
must be resolved at runtime through addresses the loader supplies (that is what
the 39,016-slot redirect table after the IAT is for). The original import names
were erased from `.rdata` — 624 of the 658 residual IAT slots have a name RVA
that is zero in *both* copies of the image, so the API list cannot be recovered
from this artifact even though the slot layout survives.
**[observed import table and wiped names; the mechanism is inferred]**
