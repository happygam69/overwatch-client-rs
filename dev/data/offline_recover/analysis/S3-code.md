# S3 — The code: census, structure, and which addresses are which subsystem

Synthesis of `D-code-census.md` (delegate D), `C-rtti-vtables.md` (delegate C) and
the lead agent's own measurements (`X-hits.tsv`, `X-family-census.txt`,
`analysis/scripts/xref_strings.py`, `analysis/scripts/family_census.py`).

## 1. Census — what the 49.46 MB of code actually contains

| quantity | value |
|---|---:|
| instructions (linear sweep, 99.962 % of `.text`) | **12,989,761** |
| undecodable bytes | 18,663 (0.038 %), 2,520 desync clusters, 1,465 of them a single byte |
| distinct mnemonics | 696 |
| `INT3` padding instructions | 1,645,263 (12.7 %) |
| direct `call rel32` sites | 648,470 → 71,987 distinct callees |
| `ret` | 241,781 |
| `call [rip+qword]` (indirect through a table) | 7,134 — of which **5,581 call into the 681-slot residual IAT** (529 distinct slots); other indirect calls 48,252 |
| RIP-relative operands | 1,095,828 (8.4 % of all instructions) |
| SIMD register use | xmm 1.18 M, **ymm 23,863**, **zmm 0** |
| AVX-512 (EVEX) instructions | **84** (0.0007 %) |
| `syscall` / `sysenter` | **0** |
| `rdtsc` | 4,330 |

The ISA mix is a fingerprint in itself: the client is an **SSE-width** build.
AVX2 appears 23,863 times in 12.99 M instructions and AVX-512 never (84 EVEX
encodings, zero `zmm` operands), so a reconstruction that vectorises at 256/512
bits is *wrong about the client*, not merely different.

Two structural facts follow. First, **the image is ordinary MSVC x64 code**: 43.8 %
of instructions start with a REX prefix, 99.69 % of functions have no frame
pointer, median frame 40 B (p90 152 B, maximum 258,024 B), and the prologue
shapes (`push rbx; sub rsp,0x20`, `mov [rsp+8],rbx`) are textbook. Nothing here is
obfuscated, virtualised or hand-written as a counter-measure — the protection
lives in the loader, not in the code (`F1` §2). Second, **nothing in the binary
executes a system call or contains an anti-debug primitive**: no `syscall`, no
`INT 3`-based tricks beyond padding, 0 `ud2` traps.

## 2. Function inventory and sizes

201,246 `.pdata` records = **119,802 real functions + 81,444 chained
continuations** (40.5 %, chains up to 45 hops; 210,664 distinct `UNWIND_INFO`
blocks). Counting only real functions:

| extent | count |
|---|---:|
| < 16 B | 2,925 |
| 16–31 B | 6,231 |
| 32–63 B | 31,119 |
| 64–127 B | 22,582 |
| 128–255 B | **31,391** |
| 256–511 B | 14,870 |
| 512 B–1 KB | 6,788 |
| 1–4 KB | 3,551 |
| 4–16 KB | 327 |
| 16–64 KB | 18 |
| > 64 KB | 0 |

Total 28,518,321 bytes; median function ≈ 128–256 bytes. The eighteen giants
start with normal prologues and are the monoliths a decompiler will struggle
with:

| size | address | first instructions |
|---:|---|---|
| 59,575 | `0x1426e0d20` | `mov [rsp+8],rbx; mov [rsp+0x10],rbp` |
| 41,624 | `0x1429f84a0` | `cmp edx,0xa3; ja …` |
| 40,023 | `0x142d13580` | `mov [rsp+8],rbx; mov [rsp+0x10],rbp` |
| 31,549 | `0x142b4e520` | `mov [rsp+8],rbx; mov [rsp+0x18],rsi` |
| 30,039 | `0x142d3f5e0` | `mov [rsp+8],rbx; mov [rsp+0x10],rbp` |
| 27,792 | `0x1429cc1d0` | `mov rax,rsp; mov [rax+0x10],rbx` |
| 27,557 | `0x142b567b0` | `mov [rsp+8],rbx; mov [rsp+0x18],rsi` |
| 24,215 | `0x14293b7a0` | `mov [rsp+8],rbx; mov [rsp+0x10],rbp` |

Exception handling is present but rare: 8,299 `EHANDLER` / 8,725 `UHANDLER`
functions, 5,499 distinct handlers and **all 5,499 land exactly on a `.pdata`
start** — the handler table is fully consistent with the function table.

## 3. The 114,977 unwind-less holes are code

(Delegate A counts 114,977 holes / 4,892,339 bytes and delegate D 114,978 /
4,892,371; the two differ only in how a hole that touches the section end is
closed. Either convention leads to the same conclusion.)

The measure that decides it is the call graph, not the disassembly: **35.2 % of
all 648,470 direct call sites (228,355 call sites, 10,266 distinct targets) call
an address that has no `.pdata` record at all**, and those call sites are
distributed over the whole image, not concentrated near the hole edges. A region
that is the callee of 228 k calls is code.

The second independent measure: the hottest callees in the entire program are
gap residents — `0x1421d4f30` (13,135 callers, a frameless
`lea rax,[rip+…]; mov [rcx],rax; …` vtable-initialising constructor),
`0x141b328e0` (12,017, `jmp 0x141baff90`), `0x140578190` (10,791,
`mov rcx,rdx; jmp 0x141baff90`), `0x141baff90` (8,547, the allocator body those
two thunks jump into). These are the `operator new` family — the most-called
code in any C++ program — and it has no unwind data. **[observed counts;
"the entries were stripped after linking" is inferred]**

The third measure is the instruction mix inside the holes, and it is the
decisive one: the gaps ≥ 64 bytes hold **1,459,221 instructions, 93,009 `ret`
and only 72 `call`**. Code that never calls anything and returns constantly is
leaf code — the one kind of function a compiler can leave out of `.pdata`
because it never needs to be unwound. D's classifier over all 114,978 gaps:

| class | holes | bytes |
|---|---:|---:|
| `int3-pad` | 99,440 | 831 KB |
| **`frameless-leaf-code`** | 7,251 | **3.02 MB** |
| `data-like` | 988 | 420 KB |
| `framed-code-no-pdata` | 310 | 372 KB |
| `unknown` | 27 | 18 KB |
| small mixed | 6,959 | 231 KB |

The three illustrations D gives: `0x34B6` (212,538 B) is CRT code (45,732
instructions, 3 calls); `0x2F076FC` (62,708 B) is 3,888 `xorps/movups/ret`
zero-initialisers; `0x1189983` (60,141 B) is 2,753 identical
`cmp ecx,imm / jne / lea rax,[rip] / ret` cookie stubs. **No gap is entirely
`int3`** and only two are a bare jump.

The allocator behind that family is **mimalloc**: the image carries
`NtAllocateVirtualMemoryEx`, `VirtualAlloc2`, `VirtualAlloc2FromApp` and
`SeLockMemoryPrivilege` string clusters (`0x346FF18`, `0x346FEE0`, `0x346FEF8`,
`0x346FE88`) plus `mimalloc: ` (`0x346E390`) — which is what an allocator that
reaches the Win32 virtual-memory API for large pages looks like. (`jemalloc`
strings also exist at `0x34C5478`; whether both are active, and which one backs
`operator new`, is **open** — `C-rtti-vtables.md` §8.) **[observed strings]**

So the picture is: 119,802 functions keep their `.pdata` records, and a further
~70–75 k leaf/thunk/allocator/`std::` template fragments lost theirs. That is
consistent with the loader's job — it only needs `.pdata` for the code it must
validate — and it is the single biggest obstacle to a complete function list for
this project, because every one of those 72,789 gap entries must be found by
decoding rather than by table lookup.

## 4. Where the subsystems are: string → function attribution

Method (new in this pass): one vectorised pass over every 4-byte window of
`.text`; a RIP-relative operand ending at `E` with displacement `disp` targets
`E + disp`, so every candidate window is checked against the 12,957 printable
`.rdata` literals; each candidate is then capstone-verified (an instruction must
end exactly at `E`). Result: **14,802 verified string references from 4,414
functions** (748 of them inside gap functions with no `.pdata` record).

| family | string refs | functions |
|---|---:|---:|
| protobuf (`Field does not match message type`, `bgs/low/…`, `JamMessage`) | 710 | 477 |
| battlenet (`bnet_*`, `BNL_*`, `battle.net:1119`) | 525 | 398 |
| telemetry / crash reporting | 566 | 385 |
| Wwise | 368 | 253 |
| Enlighten | 407 | 184 |
| **Oodle** (Kraken / `newlz*`) | 519 | 132 |
| d3d11 / d3d12 / dxgi / `pm_dx*` | 326 | 142 |
| SQLite | 247 | 109 |
| Domino physics | 108 | 65 |
| replay | 87 | 54 |
| nvapi / NGX / DLSS | 130 | 28 |
| Steam | 12 | 11 |
| libcurl / OpenSSL | 68 | 10 |
| ImGui | 5 | 4 |
| XeSS | 13 | 3 |
| CASC / `.blte` | 5 | 3 |
| Vulkan | 2 | 2 |
| Vivox | 0 | 0 |

The `casc` row is the most consequential negative in this table, and it needs
two halves stated separately:

* **No asset is ever named by path or extension.** Delegate E searched the whole
  corpus and found **zero** occurrences of `.dds`, `.png`, `.mesh`, `.model`,
  `.blk`, `.asset`, `.wem`, `.bnk`, `.bik`, `.mp4`, `.lua`, `.xml`, `.casc`
  — none at all. There is no `BLTE` string, no CDN URL, no locale code. So
  content is not addressed by literal name anywhere in the code; every asset must
  arrive as a hash/PID or from the install's own metadata.
* **The one CASC naming routine that does exist is fully identified.** The
  format string `%s/data.%03d` and its literal `data.%03d` are referenced by
  exactly two functions, `0x14050c8b0` and `0x14050c8f0` — that is the archive
  file-name builder (`<root>/data.NNN`). The other CASC literals that exist as
  data (`.build.info` at `0x3471600`, `CASCRepair.mrk` at `0x3472d00`) have **no**
  rip-relative reference in `.text`, so they are consumed through a name that
  arrives dynamically.

That pair of facts is what a 1-to-1 content port has to start from: find the
consumers of `0x14050c8b0`/`0x14050c8f0` to get the archive mount, and expect the
asset layer itself to be hash-keyed, not name-keyed. The image supports that
expectation: it contains the FNV-1a 32-bit basis `0x811C9DC5` at `0x2F7D228`
(`E-strings.md`), i.e. a 32-bit name hash is the identity currency.

Concrete anchors found this way (each address is the function that references the
literal):

| address | literal it references | what that makes it |
|---|---|---|
| `0x140037320` | `nvapi_QueryInterface`, `nvapi_Direct_GetMethod` | NVAPI entry-point resolver |
| `0x1400374a0` | `wine_get_version` | explicit Wine/Proton detection |
| `0x142cafa80` | `dmBody`, `characterMover` | reflection/schema registrar: after the MSVC thread-safe-static guard (`gs:[0x58]`, `call _Init_thread_header`) it writes (name pointer, constant) pairs into globals — type name `dmBody` with offset `0x28`/`0x1c0`, `characterMover` with `9`/`0x188`, `0x18c`, `0x190`, `0x194` — i.e. a field-descriptor initialiser, not a gameplay function |
| `0x140037320` | `nvapi_QueryInterface`, `nvapi_Direct_GetMethod` | NVAPI entry-point resolver (see `S5` §2 for its decompilation) |
| `0x1404c2620` … (`0x40`-spaced) | `Unknown` (108 refs) | a block of one-literal accessor thunks — default-name getters |
| `0x14051d9a0` | `dmWorld` | Domino world glue |
| `0x141f84626` + 11 more | `…\Tank\Render\Enlighten\teEnlightenSystem.cpp` | Blizzard's Enlighten wrapper |
| `0x1423071e0` + 26 more | `…\Battle.net.client\src\low\rpc\rpc_connection.cpp` | Battle.net RPC transport |
| `0x14283e7b0` + 18 more | `C:/dvs/p4/…/NGX/…/nvsdk_ngx_lib_windows.cpp` | **NGX/DLSS statically linked in** (not merely imported) |
| `0x1428460b0` + 10 more | `…\Plugins\Effects\AkConvolutionReverb\…cpp` | Wwise plugin binaries linked in |
| `0x14053dee0` | `SteamClient020` | Steamworks `SteamClient()` v020 glue |
| `0x14058bd40` + | `hotfix` (66 refs) | hotfix/cache layer |
| `0x140638ca0` + | `Unhandled JamMessage, unable to dispatch` | Battle.net "Jam" message dispatcher |
| `0x141c92530` | `imgui.ini` | the debug/overlay UI |
| `0x142e5b430` + | `BNL_Scene_Checkout`, `BNL_Browser` (74 / 67 refs) | named-notification dispatch table |
| `0x1404c2620` + (108 refs) | `Unknown` | a block of one-literal thunks spaced 0x40 apart — a default-name accessor table |

### The build paths that survived (Blizzard's own TU names)

99 distinct source paths are referenced by code (asserts, `__FILE__`). They name
the units whose asserts are compiled in, and three of them are Blizzard's own:

| path | refs |
|---|---:|
| `v:\devel\projects\oodle2\core\*` (32 distinct files) | 519 |
| `c:\dev2\3rdpartyarchive\enlighten\enlightensdk-3.10.r.0_blizzard\src\enlightenapi\libsrc\{geocore,geobase}\*` | 78 |
| `D:\Madness\production\Worker\2_25_0_1\3rdparty\EnlightenSDK\…\EnlightenUtils.inl` | 68 |
| `v:\devel\projects\oodle2\core\templates/rrvector_a.h`, `rrarenaallocator.h`, `ctmf.h` | 35 / 28 / 20 |
| **`D:\Madness\production\Worker\2_25_0_1\Tank\Render\Enlighten\teEnlightenSystem.cpp`** | 12 |
| **`…\Tank\Render\Enlighten\teEnlightenCoreData.cpp`** | 10 |
| `…\3rdparty\Battle.net.client\src\low\rpc\rpc_connection.cpp` | 27 |
| `…\3rdparty\Battle.net.client\src\low\core\bgs_low.cpp` | 17 |
| `…\3rdparty\Battle.net.client\src\low\ssl\…\cross_ssl\*` | 3 |
| `…\3rdparty\protobuf\include\google\protobuf\repeated_field.h` | 36 |
| `C:/dvs/p4/build/sw/devrel/libdev/NGX/…/nvsdk_ngx_lib_windows.cpp` | 19 |
| `C:\Jenkins\ws\wwise_v2022.1\Wwise\…` (Wwise + McDSP partner plugins) | 30+ |
| `…\AkConvolutionReverb\AkConvolutionReverbFX.cpp`, `MasteringSuiteFX.cpp`, `SoundSeedWind/Woosh`, `McDSPFutzBox/Limiter`, `AkDelay`, `AkGain`, `AkMeter` | 30+ |

So the engine directory is **`Tank`**, built from
`D:\Madness\production\Worker\2_25_0_1`, and `Render\Enlighten\teEnlighten*.cpp`
is the only Tank TU whose name survived into code (via asserts).

## 5. Class structure

79 TypeDescriptors, 67 COLs, 67 vtables, 774 virtual slots; every slot target
validates (560 `.pdata` starts, 214 gap leaves). **Every one of the 79 classes is
third-party** — 48 `Enlighten::*`, 10 `Geo::*`, 5 `AK::*`, 4 `std::*`, 12 global
(names like `CSingletonCriticalSection`, `DolbyWwiseFX`, `Geo::GeoMemoryStream`).
There is not one game class with RTTI, and no `.?A` mangled name exists anywhere
else in the image, so the game was compiled `/GR-`.

What remains for the game's objects is the RTTI-free vtable surface: **296,847
code-pointer qwords in 2,551 runs** in `.rdata`, of which the RTTI-described 774
slots are 0.26 %. The two largest runs (40,030 and 39,016 slots) are the
loader's redirect table and a chain of vtables, and there is no way to split them
from data alone — that needs cross-references, which is exactly what the REA
session in §S4 provides.
