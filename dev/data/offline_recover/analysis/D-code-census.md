# D — Code census, call graph and recovery quality of `module_offline.bin`

Measured 2026-11-XX from the artifact itself (bytes only; capstone 5.0.7 for
decoding). Everything below is **observed** unless a line says **inferred**.
Addresses are `0x140000000 + RVA`. File offset == RVA for this artifact.

| item | value |
|---|---|
| artifact | `dev/data/offline_recover/module_offline.bin`, 75,726,848 bytes |
| `.text` | RVA `0x1000`, VirtualSize `0x02f2b3d3` = **49,460,179 bytes**, 12,076 pages (12,075 full pages + a 979-byte tail) |
| `.pdata` | RVA `0x450b000`, `0x24d968` = **201,246** RUNTIME_FUNCTION records |
| entry point | RVA `0x540fd0` |

Reproduce (in `analysis/`, each stage caches to JSON so nothing is decoded twice):

```sh
python d_census.py pdata    # .pdata + UNWIND_INFO census  -> D-pdata.json, D-functions.csv
python d_census.py sweep    # full .text linear sweep      -> D-sweep.json   (~163 s)
python d_census.py funcs    # bounded per-function decode  -> D-funcs.json   (~29 s)
python d_build.py           # hubs / mnemonics / gaps     -> D-hubs.csv D-mnemonics.csv D-extra.json
python d_extra2.py          # call-target resolution      -> D-extra2.json
python d_extra3.py          # gap classification          -> D-gaps2.json   (~12 s)
python d_gapcsv.py          # D-gaps.csv (all 114,978 gaps)
```

## 1. `.pdata` census

Every `UnwindInfoAddress` resolves inside `.rdata` (range `0x3648110`–`0x3840050`;
0 outside `.rdata`, 0 unaligned), and every header parsed as a valid UNWIND_INFO (version 1 except three version-2 records).
The 201,246 records reference only **98,468 distinct** UNWIND_INFO blocks —
4,442 blocks are shared, the most-shared one by 20,622 records (the trivial
"no prologue, no codes" block) — so identical unwind data is folded. Following
`UNW_FLAG_CHAININFO` parents adds 9,418 more blocks, for 210,664 parsed in total.

| quantity | count | share of 201,246 |
|---|---:|---:|
| records in table | 201,246 | 100 % |
| **real function entries** (unwind info not `UNW_FLAG_CHAININFO`) | **119,802** | 59.53 % |
| **chained continuations** (`UNW_FLAG_CHAININFO`) | **81,444** | 40.47 % |
| chains longer than 1 hop | 40,956 fragments | — |
| longest chain | 45 hops | — |
| functions with an exception handler (`UNW_FLAG_EHANDLER`) | 8,299 | 4.12 % |
| functions with a termination handler (`UNW_FLAG_UHANDLER`) | 8,725 | 4.33 % |
| records with **both** EH and UH | 8,235 | — |
| EH only / UH only | 64 / 490 | — |
| distinct handler RVAs found | 5,499 | — |
| handler RVAs that land on a `.pdata` start | **5,499 of 5,499** | 100 % |
| real functions with `UWOP_ALLOC_LARGE` (stack probe form) | 17,678 | 14.76 % |
| real functions with a frame pointer (`UWOP_SET_FPREG` / FrameRegister≠0) | 371 | 0.31 % |
| **real functions with no frame pointer** | **119,431** | 99.69 % |
| real functions with stack allocation 0 | 671 | 0.56 % |
| real functions with prolog size 0 | 22 | — |
| all records with prolog size 0 (incl. fragments) | 43,437 | — |
| records with version 2 unwind info | 3 | — |

Flag byte histogram (`flags = byte0 >> 3`): `0x0` 111,013 · `0x1` 64 · `0x2` 490
· `0x3` 8,235 · `0x4` 81,444.

Chain-length distribution (hops from the fragment's own UNWIND_INFO to the
un-chained root):

| hops | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 | 13 | 14 | 15 | 16–24 | 25–45 |
|---|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|
| fragments | 40,488 | 22,693 | 9,699 | 4,588 | 2,150 | 920 | 462 | 199 | 103 | 41 | 34 | 8 | 9 | 5 | 3 | 1 each | 2–3 each |

Frame size (stack allocation + pushes, from the prologue ops), real functions:
min 0, **median 40**, p90 152, max **258,024**, 439 distinct values. Log2 buckets
of the frame size: `0`:671 · `8–15`:709 · `16–31`:1,381 · `32–63`:74,912 ·
`64–127`:21,151 · `128–255`:15,207 · `256–511`:3,315 · `512–1023`:1,304 ·
`1K–2K`:578 · `2K–4K`:200 · `4K–8K`:127 · `8K–16K`:119 · `16K–32K`:42 ·
`32K–64K`:68 · `64K–128K`:14 · `128K–256K`:4.

Note on the 371 frame-pointer functions: `FrameRegister` is set explicitly, which
MSVC does for `_alloca`/`/Oy-` style frames. Their unwind info carries the usual
`UWOP_SET_FPREG`.

## 2. Function size distribution (real extents)

| min | median | mean | p90 | p99 | max | sum |
|---:|---:|---:|---:|---:|---:|---:|
| 1 B | **117 B** | **238.05 B** | 466 B | 2,091 B | **59,575 B** | 28,518,321 B |

Sum of real extents = 28,518,321 B = 57.66 % of `.text`; the union of **all**
records (real + chained) = 44,567,808 B = **90.11 %** of `.text`.

Log2 histogram of real function sizes:

| log2(size) | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 | 13 | 14 | 15 |
|---|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|
| functions | 2 | 6 | 795 | 2,122 | 6,231 | 31,119 | 22,582 | 31,391 | 14,870 | 6,788 | 2,644 | 907 | 264 | 63 | 15 | 3 |

(2 B ≤ size < 4 B, etc. `0` holds sizes 1–2.)

Extent integrity: records are **sorted** by `BeginAddress`, all 201,246 starts
are distinct, **no** `BeginAddress == EndAddress`, **no** `BeginAddress >
EndAddress`, **zero** overlapping extents (checked over all 201,246 records, so
real functions and fragments tile without any overlap), and **no** extent leaves
`[0x1000, 0x2f2c3d3)`.

### 30 largest real functions

| # | address | RVA | size (B) | stack (B) |
|---:|---|---|---:|---:|
| 1 | `0x141530d20` | `0x1530d20` | 59,575 | 56 |
| 2 | `0x1429f84a0` | `0x29f84a0` | 41,624 | 120 |
| 3 | `0x141413580` | `0x1413580` | 40,023 | 56 |
| 4 | `0x142b4e520` | `0x2b4e520` | 31,549 | 4,680 |
| 5 | `0x14153f5e0` | `0x153f5e0` | 30,039 | 56 |
| 6 | `0x1425cc1d0` | `0x25cc1d0` | 27,792 | 760 |
| 7 | `0x142b567b0` | `0x2b567b0` | 27,557 | 7,416 |
| 8 | `0x14113b7a0` | `0x113b7a0` | 24,215 | 56 |
| 9 | `0x142bb0da0` | `0x2bb0da0` | 23,335 | 312 |
| 10 | `0x1415e54f0` | `0x15e54f0` | 22,759 | 56 |
| 11 | `0x1423a5a70` | `0x23a5a70` | 20,256 | 664 |
| 12 | `0x142bbb670` | `0x2bbb670` | 19,981 | 312 |
| 13 | `0x141a960f0` | `0x1a960f0` | 19,962 | 88 |
| 14 | `0x142bb68d0` | `0x2bb68d0` | 19,858 | 312 |
| 15 | `0x142e32120` | `0x2e32120` | 19,512 | 232 |
| 16 | `0x14266c690` | `0x266c690` | 19,396 | 63,944 |
| 17 | `0x140cd9a80` | `0xcd9a80` | 17,349 | 63,976 |
| 18 | `0x141d52a90` | `0x1d52a90` | 16,720 | 264 |
| 19 | `0x142b6a550` | `0x2b6a550` | 16,113 | 3,288 |
| 20 | `0x14169ac10` | `0x169ac10` | 16,099 | 56 |
| 21 | `0x141249a70` | `0x1249a70` | 15,475 | 56 |
| 22 | `0x141c336f0` | `0x1c336f0` | 15,399 | 568 |
| 23 | `0x1427401a0` | `0x27401a0` | 14,563 | 280 |
| 24 | `0x140b9ee10` | `0xb9ee10` | 14,156 | 952 |
| 25 | `0x1427228e0` | `0x27228e0` | 14,108 | 1,064 |
| 26 | `0x1420f9c40` | `0x20f9c40` | 13,249 | 136 |
| 27 | `0x142627fc0` | `0x2627fc0` | 13,007 | 376 |
| 28 | `0x141c40a20` | `0x1c40a20` | 12,788 | 118,888 |
| 29 | `0x14194bdd0` | `0x194bdd0` | 11,710 | 40 |
| 30 | `0x142710000` | `0x2710000` | 11,596 | 18,648 |

### 30 smallest real functions

| # | address | size | contents (observed) |
|---|---|---:|---|
| 1 | `0x1426cc900` | 1 | `c3` — a bare `ret` |
| 2 | `0x1426cc910` | 1 | `c3` — a bare `ret` |
| 3–8 | `0x141d036c0`, `0x141d038a0`, `0x142493d10`, `0x1424b40e0`, `0x142519160`, `0x142efe0a0` | 2 | `40 55` / `40 56` … — a REX-prefixed `push`; the rest of the function is in the chained fragments that start at `begin+2` |
| 9–30 | 22 functions | 4 | 5-byte-adjacent `push`/`pop`+`ret` tails; e.g. `0x140547b30`, `0x140578be0`, `0x1407b7e60`, `0x140d87940` |

The eight 1–2 byte entries are genuine table artefacts, not truncation: the two
`ret`-only functions really are one byte of code, and `0x1d036c0` is the primary
record of a split function whose body continues in the fragments
`0x1d036c2–0x1d036e5` and `0x1d036e5–0x1d03839` (both `UNW_FLAG_CHAININFO`).

## 3. Instruction sweep

Decoded once, linearly, from RVA `0x1000` to the end of `.text`; on an
undecodable byte the sweep records it and resumes at the next byte (2,520 such
events).

| quantity | value |
|---|---:|
| instructions decoded | **12,989,761** |
| bytes covered by instructions | 49,441,516 / 49,460,179 = **99.962 %** |
| undecodable bytes | **18,663** = 0.0377 % of `.text` |
| desync events (clusters of undecodable bytes, ≤32 B apart) | 2,520 |
| mean span of a desync cluster | 16 bytes; 1,465 clusters are a **single** byte |
| undecodable bytes inside a `.pdata` extent / in a gap | 16,525 / 2,138 |
| distinct mnemonics | 696 |

Instruction-class counts (share of all instructions):

| class | count | % |
|---|---:|---:|
| MOV (`mov`,`movzx`,`movsx`,`movsxd`,`movabs`) | 4,066,944 | 31.31 |
| ARITH (`add`,`sub`,`and`,`or`,`xor`, shifts, `imul`,`mul`,`div`,`inc`,`dec`,… ) | 1,664,840 | 12.82 |
| **INT3** | 1,645,263 | 12.67 |
| LEA | 1,018,430 | 7.84 |
| Jcc | 994,644 | 7.66 |
| **CALL** | **703,856** | 5.42 |
| RET | 241,781 | 1.86 |
| JMP | 223,318 | 1.72 |
| NOP (×`nop`,`nop dword…`) | 142,114 | 1.09 |
| scalar FP (`movss`,`addsd`,`comiss`,… ) | 108,476 | 0.84 |
| CMOVcc | 51,898 | 0.40 |
| SETcc | 24,786 | 0.19 |
| RDTSC | 4,330 | 0.033 |
| INT (`int`,`into`,`int1`) | 242 | 0.002 |
| CPUID | 76 | 0.0006 |
| UD2 | 2 | — |
| SYSCALL / SYSENTER | **0** | — |
| other (vector, string, x87, `pop`,`push`,`test`,`cmp`,…) | 2,098,761 | 16.16 |

Top 25 mnemonics (full 696-row table in `D-mnemonics.csv`):
`mov` 3,714,705 · `int3` 1,645,263 · `lea` 1,018,430 · `call` 703,856 ·
`cmp` 580,440 · `add` 423,509 · `je` 402,892 · `test` 387,327 · `xor` 368,964 ·
`ret` 241,156 · `jmp` 223,318 · `sub` 220,066 · `jne` 217,583 · `pop` 214,988 ·
`and` 198,515 · `movzx` 189,330 · `push` 182,817 · `movaps` 172,556 ·
`nop` 142,114 · `inc` 131,594 · `or` 105,205 · `movss` 98,455 · `lea`? — see CSV.

### Prefixes and encodings (first byte of the instruction)

| prefix | instructions | note |
|---|---:|---|
| REX (`40`–`4F` first) | 5,685,074 | 43.8 % of all instructions |
| legacy first byte (`66 67 F0 F2 F3 2E 3E 26 36 64 65`) | 438,780 | |
| VEX2 (`C5`) | 11,794 | |
| VEX3 (`C4`) | 6,050 | |
| **EVEX (`62`)** | **84** | AVX-512 encoding: **0.00065 %** of instructions |

Vector-register operand occurrences: **xmm 1,184,961 · ymm 23,863 · zmm 0**;
801,714 instructions (6.17 %) use at least one vector register. The image is
SSE2-heavy with a thin AVX layer and **no AVX-512 register use**: the 84 EVEX
encodings are scalar/masked forms that stay in xmm/ymm.

Memory operands: **1,095,828 instructions (8.44 %) have a RIP-relative operand**.

Calls, by form:

| form | count |
|---|---:|
| `call rel32` (direct) | **648,470** |
| `call qword ptr [rip+X]` | **7,134** — 5,581 hit the 681-slot IAT (`0x2f2d000`, 529 distinct slots); 1,553 hit other `.rdata` pointers |
| other indirect (`call reg`, `call [reg+…]`) | 48,252 |
| total CALL class | 703,856 |

Busiest IAT slots by call sites: `0x2f2d920` (558), `0x2f2d918` (413),
`0x2f2d580` (408), `0x2f2d640` (276), `0x2f2dab8` (254), `0x2f2d460` (236).

## 4. Call graph (direct `E8 rel32` only)

| quantity | value |
|---|---:|
| direct call **sites** | 648,470 |
| distinct (caller-address, callee) pairs | 648,470 (each site is unique) |
| distinct **callees** | 71,987 |
| distinct **calling functions** | 147,506 (attributed to the `.pdata` start containing the site) |
| callee at a `.pdata` start | 48,020 targets / **405,919 sites (62.6 %)** |
| callee mid-function (inside an extent, not at its start) | 13,445 targets / 13,940 sites (2.1 %) |
| **callee in a region with no `.pdata` entry** | **10,266 targets / 228,355 sites (35.2 %)** |
| callee not decodable as an address (decode noise, negative imm) | 256 targets / 256 sites |
| `jmp rel32` occurrences | 216,990 (148,694 distinct targets) |

By-address attribution of the out-degree: calls that sit in a gap (72 sites in
total) are credited to the preceding `.pdata` start; the error is <0.02 %.

### In-degree distribution (real functions)

| in-degree | 0 | 1 | 2 | 3–5 | 6–10 | 11–50 | 51–200 | 201–1000 | >1000 |
|---|--:|--:|--:|--:|--:|--:|--:|--:|--:|
| functions | 71,806 | 22,632 | 11,684 | 7,966 | 2,814 | 2,253 | 461 | 159 | 27 |

71,806 of 119,802 real functions (59.9 %) are never the target of a direct call;
47,996 are.

### 20 most-called targets (`D-hubs.csv` has the top 100 in each direction)

In-degree and size are observed; the last column names the family from the
instruction shapes (`inferred` from the disassembly, not from symbols).

| # | address | in-degree | size | `.pdata` | what the code is (observed) |
|---|---|---:|---:|---|---|
| 1 | `0x1426c3bcc` | 30,778 | 123 | real | `push rbx; sub rsp,0x20; …; lea rcx,[rip+…]; call [rip+…]` — MSVC thread-safe-static helper (`_Init_thread_footer` shape) |
| 2 | `0x1426c3b60` | 30,778 | 105 | real | the matching `_Init_thread_header` shape (same call shape) |
| 3 | `0x141baff30` | 17,291 | 93 | real | `push rbx; sub rsp,0x20; test dl,2; …; cmp rcx,rax; cmovb` — aligned allocator entry (operator-new shape) |
| 4 | `0x1421d4f30` | 13,135 | — | **none** | `lea rax,[rip+0xda5ac9]; mov [rcx],rax; …` — vtable-initialising constructor, frameless |
| 5 | `0x1421cdfd0` | 12,552 | 179 | real | `mov [rsp+8],rbx; push rdi; sub rsp,0x30; …` — locking allocator/cache entry |
| 6 | `0x141b328e0` | 12,017 | — | **none** | `jmp 0x141baff90` — a 5-byte tail thunk into the allocator |
| 7 | `0x1421d4f70` | 10,798 | — | **none** | second constructor of the same 0x40-aligned stub block |
| 8 | `0x140578190` | 10,791 | — | **none** | `mov rcx,rdx; jmp 0x141baff90` — argument-adjusting thunk |
| 9 | `0x141baff90` | 8,547 | — | **none** | allocator body reached by the two thunks above |
| 10 | `0x1426c3d40` | 8,216 | 30 | real | `cmp rcx,[rip+…]; jne …; rol rcx,0x10; test cx,0xffff; jne …; ret` — CFG `_guard_dispatch_icall` fast path |
| 11 | `0x1421cd360` | 7,956 | — | **none** | stub in the same block as #4 |
| 12 | `0x1421d4fb0` | 7,953 | — | **none** | third stub of the same block |
| 13 | `0x1421c2d70` | 7,952 | — | **none** | another frameless leaf entry |
| 14 | `0x141bb8ea0` | 7,013 | — | **none** | frameless leaf |
| 15 | `0x1421c78c0` | 6,972 | — | **none** | frameless leaf |
| 16–20 | `0x140576…`, `0x141b…`, `0x1421…` | 5.4k–6.9k | — | mixed | allocator/thunk family |

### 20 most-calling functions

| # | address | direct call sites | size |
|---|---|---:|---:|
| 1 | `0x142e189a3` | 1,419 | 36,885 |
| 2 | `0x1429f84a0` | 1,010 | 41,624 (2nd largest function) |
| 3 | `0x14217f110` | 819 | 35,103 |
| 4 | `0x1415ce759` | 660 | 24,043 |
| 5 | `0x1420f9c40` | 534 | 13,249 |
| 6 | `0x140c8f4cd` | 485 | 14,448 |
| 7 | `0x142581cf8` | 393 | 13,944 |
| 8 | `0x1425cc1d0` | 391 | 27,792 |
| 9 | `0x141d6d5a9` | 335 | — |
| 10 | `0x1427a3b65` | 302 | — |

(Positions 1, 3, 4, 9, 10 are *fragments* — `UNW_FLAG_CHAININFO` records that
begin mid-function — so their out-degree belongs to a function whose primary
record is elsewhere. Full list in `D-hubs.csv`.)

### Thunks (`jmp rel32` at a function start)

| where | count |
|---|---:|
| `.pdata` real functions whose whole body is one `jmp` | **0** direct, 1 `jmp reg`, 1 `jmp [rip+X]` |
| `.pdata` real functions starting with a `ret` | 2 |
| unregistered call targets that begin with `jmp rel32` | 367 targets / 18,427 call sites |
| unregistered call targets that begin with `jmp qword ptr [rip+X]` | 93 |
| jump-chain length from those thunks (hops to a non-thunk) | 0 hops: 366 · 1 hop: 1 · max 1 |
| chain endpoint lands on a `.pdata` start / elsewhere | 242 / 125 |

So the classic "thunk ladder" is absent: every jump chain terminates in one
hop, and no `.pdata`-described function *is* a jump thunk.

## 5. Coverage and gaps

Union of all 201,246 `.pdata` extents: 44,567,808 B. Bytes of `.text` inside **no**
extent: **4,892,371 B = 9.89 %**, in 114,978 contiguous runs.

| class | gaps | bytes | how decided (observed) |
|---|---:|---:|---|
| `int3-pad` | 99,440 | 831,232 | every byte `0xCC` (function alignment padding) |
| `frameless-leaf-code` | 7,251 | 3,019,718 | decodes cleanly end-to-end, contains ≥1 `ret`, and **not one** `push`/`pop`/`call`/`rsp` reference in the whole run |
| `data-like` | 988 | 419,813 | decodes cleanly but contains no `ret` and no `call` (constant pools, switch tables, byte tables) |
| `framed-code-no-pdata` | 310 | 371,532 | decodes cleanly, has `push`/`pop`/`rsp` use and `ret`s, but still no `.pdata` entry |
| `mixed-code` | 3 | 799 | code with both framed and frameless segments |
| `unknown` | 27 | 18,277 | >2 % undecodable bytes and not >50 % zero (encrypted/obfuscated or misaligned blobs) |
| `small-unclassified` (<64 B, mixed) | 6,959 | 231,000 | runs shorter than 64 B that are not pure padding |

`D-gaps.csv` lists all 114,978 runs with RVA, size, class, evidence and the first
16 bytes.

Aggregate for the large gaps only (≥64 B): 8,579 runs / 3,830,139 B, holding
**1,459,221 decoded instructions, 93,009 `ret` and only 72 `call`**. That is the
signature of thousands of tiny leaf routines with no calls — nothing to unwind —
not of foreign or corrupted data. The population is reachable: 10,266 distinct
direct-call targets (228,355 call sites) point into these runs, at plausible
entry points (19,812 start with straight-line code, 2,299 with a bare `ret`, 367
with a `jmp rel32`, 93 with a `jmp [rip+X]`).

Coverage by 1 MB band (gap share of the band), observed to be very uneven:

| band | gap % | band | gap % | band | gap % | band | gap % |
|---|--:|---|--:|---|--:|---|--:|
| `0x001000` | 43.1 | `0x0c01000` | 5.8 | `0x1801000` | 17.9 | `0x2401000` | 4.3 |
| `0x101000` | 9.4 | `0x0d01000` | 4.4 | `0x1901000` | 3.8 | `0x2501000` | 4.7 |
| `0x201000` | 9.4 | `0x0e01000` | 10.2 | `0x1a01000` | 1.2 | `0x2601000` | 5.4 |
| `0x301000` | 11.4 | `0x0f01000` | 9.6 | `0x1b01000` | 11.7 | `0x2701000` | 4.4 |
| `0x401000` | 26.5 | `0x1001000` | 12.9 | `0x1c01000` | 10.1 | `0x2801000` | 5.9 |
| `0x501000` | 18.3 | `0x1101000` | 27.4 | `0x1d01000` | 3.9 | `0x2901000` | 5.5 |
| `0x601000` | 2.7 | `0x1201000` | 12.7 | `0x1e01000` | 4.6 | `0x2a01000` | 4.8 |
| `0x701000` | 4.5 | `0x1301000` | 13.5 | `0x1f01000` | 4.8 | `0x2b01000` | 4.6 |
| `0x801000` | 3.1 | `0x1401000` | 15.8 | `0x2001000` | 4.5 | `0x2c01000` | 8.9 |
| `0x901000` | 5.7 | `0x1501000` | 6.9 | `0x2101000` | 8.3 | `0x2d01000` | 8.9 |
| `0xa01000` | 10.1 | `0x1601000` | 13.7 | `0x2201000` | 6.8 | `0x2e01000` | 7.0 |
| `0xb01000` | 10.8 | `0x1701000` | 17.1 | `0x2301000` | 4.6 | `0x2f01000` | **88.1** |

The last band is the `.text` tail (only 177,107 B of it are real text; the rest of
that 1 MB band lies past `VirtualSize`) and is dominated by constant data.
Excluding it and the CRT band at `0x001000`, coverage per MB is 1.2–27 %.

### 20 largest gaps

| # | RVA | address | size | class | ret | push/pop | call | instr | `CC` | undecodable |
|---:|---|---|---:|---|---:|---:|---:|---:|---:|---:|
| 1 | `0x34b6` | `0x1400034b6` | 212,538 | framed-code-no-pdata | 341 | 972 | 3 | 45,732 | 953 | 7 |
| 2 | `0x2f076fc` | `0x142f076fc` | 62,708 | frameless-leaf-code | 3,888 | 0 | 0 | 15,754 | 4,077 | 0 |
| 3 | `0x1189983` | `0x141189983` | 60,141 | frameless-leaf-code | 2,753 | 0 | 0 | 35,015 | 27,230 | 0 |
| 4 | `0x11ef1e8` | `0x1411ef1e8` | 60,056 | frameless-leaf-code | 2,642 | 0 | 0 | 29,770 | 17,434 | 0 |
| 5 | `0x524316` | `0x140524316` | 52,490 | frameless-leaf-code | 446 | 0 | 0 | 14,649 | 2,700 | 0 |
| 6 | `0x14bcd62` | `0x1414bcd62` | 51,550 | frameless-leaf-code | 1,741 | 0 | 0 | 19,531 | 8,655 | 0 |
| 7 | `0x119850a` | `0x14119850a` | 44,246 | frameless-leaf-code | 1,807 | 0 | 0 | 16,568 | 2,885 | 0 |
| 8 | `0x174a23c` | `0x14174a23c` | 43,444 | frameless-leaf-code | 1,753 | 0 | 0 | 20,295 | 11,133 | 0 |
| 9 | `0x4d73a2` | `0x1404d73a2` | 38,622 | frameless-leaf-code | 15 | 0 | 0 | 8,462 | 427 | 0 |
| 10 | `0x164f755` | `0x14164f755` | 34,971 | frameless-leaf-code | 1,350 | 0 | 0 | 16,876 | 9,575 | 0 |
| 11 | `0x1a4e02` | `0x1401a4e02` | 27,854 | data-like | 0 | 0 | 0 | 8,714 | 5,250 | 0 |
| 12 | `0x2e2257a` | `0x142e2257a` | 26,710 | framed-code-no-pdata | 176 | 2 | 0 | 8,595 | 161 | 57 |
| 13 | `0x13b7272` | `0x1413b7272` | 24,878 | frameless-leaf-code | 1,002 | 0 | 0 | 11,337 | 6,040 | 0 |
| 14 | `0x1305b82` | `0x141305b82` | 24,590 | frameless-leaf-code | 1,045 | 0 | 0 | 11,807 | 6,602 | 0 |
| 15 | `0x1857b8f` | `0x141857b8f` | 23,681 | frameless-leaf-code | 1,024 | 0 | 0 | 11,529 | 6,644 | 0 |
| 16 | `0x7ae05` | `0x14007ae05` | 22,923 | frameless-leaf-code | 4 | 0 | 0 | 7,162 | 4,272 | 0 |
| 17 | `0x16e6f04` | `0x1416e6f04` | 20,892 | frameless-leaf-code | 857 | 0 | 0 | 9,802 | 5,360 | 0 |
| 18 | `0x18354df` | `0x1418354df` | 20,321 | frameless-leaf-code | 825 | 0 | 0 | 9,466 | 5,172 | 0 |
| 19 | `0x12989b1` | `0x1412989b1` | 19,807 | frameless-leaf-code | 869 | 0 | 0 | 9,697 | 5,612 | 0 |
| 20 | `0x1055d5c` | `0x141055d5c` | 19,300 | frameless-leaf-code | 802 | 0 | 0 | 8,982 | 4,825 | 0 |

Sample of what the biggest run actually contains (`0x2f076fc`):
`… xorps xmm0,xmm0 ; movups [rip+0xcfba76],xmm0 ; … ×7 ; ret ; int3 ×7 …` — a
zero-initialiser, repeated roughly 3,888 times in 62 KB. `0x1189983` is the
other family: `int3 ×13 ; cmp ecx,0x946b65f4 ; jne 0x14064feb0 ;
lea rax,[rip+0x2ba76cd] ; ret` — a 15-byte "check a cookie, return a pointer
constant" stub, repeated ~2,753 times.

### Functions that are only `int3` or only a jump

| case | count |
|---|---:|
| real functions whose every byte is `0xCC` | **0** |
| real functions that are a single instruction `jmp` | **2** (one `jmp reg`, one `jmp qword ptr [rip+X]`) |
| real functions that are a single `ret` | 2 |
| real functions that *end* with an `int3` (i.e. the extent includes the pad byte) | 240 |

## 6. Recovery quality: is the byte stream genuine code?

Page accounting over the 12,076 `.text` pages (12,075 full + one 979-byte page),
from the single continuous linear sweep:

| metric | pages | % |
|---|---:|---:|
| pages with **no** undecodable byte | **10,844** | 89.80 |
| pages with **at least one** undecodable byte | 1,232 | 10.20 |
| pages where an instruction boundary lands exactly on the page start | 3,921 | 32.47 |
| pages where an instruction boundary lands exactly on the page end | 3,920 | 32.47 |
| pages with a boundary at **both** ends (whole instructions tile the page) | 1,422 | 11.78 |
| pages whose first instruction starts on the previous page (normal for dense code) | 8,154 | 67.53 |
| pages that lie **entirely inside** `.pdata` extents | 599 | 4.96 |
| … of those, pages that still hit an undecodable byte | 78 | 13.0 of the 599 |
| **instructions that span a `.pdata` function start** (overlap) | **228** | 0.0018 % of 12.99 M |

Interpretation of each number (all observed):

* 67.5 % of pages do not begin on an instruction boundary. With 12.99 M
  instructions over 49.46 MB the mean instruction is 3.81 B, so a random 4 KiB
  boundary lands mid-instruction ~74 % of the time — the measured 67.5 % is
  exactly what genuine, dense code produces. It is *not* evidence of corruption,
  and it is why a naive "sweep each page from its start" test is the wrong
  instrument.
* The 1,232 pages with an undecodable byte hold 18,663 bytes between them
  (mean 15 bytes per page, 0.37 % of the page). 88.5 % of those bytes lie inside
  a `.pdata` extent — i.e. inside a function, where they are the constant pools
  and byte tables that compilers emit inline (`data-like` gaps and in-extent
  data), plus 2,138 bytes in gaps.
* Desync is short-lived: 2,520 clusters, 1,465 of them a **single** byte, mean
  span 16 B. A random or encrypted blob does not resynchronise into valid
  instruction flow after one byte; genuine code does.
* Only 228 instructions in the whole image straddle a function start (0.0018 %
  of 12.99 M). The 200 recorded samples are 3–11 bytes long: they are the cases
  where a function's `BeginAddress` slices an instruction, not a mis-recovered
  stream.

**Verdict (observed):** the recovered `.text` is genuine x86-64 machine code
throughout. One linear sweep accounts for 99.962 % of its bytes as valid
instructions, 99.16 % of the 119,802 declared functions decode to *exactly*
their declared end (118,792 exact, 1,010 not exact; 514,458 B shortfall = 1.8 %
of the real-extent bytes), the decode resynchronises after a mean of 16 bytes,
and the uncovered 9.89 % is padding, frameless leaf code and constant data — not
damage. Nothing measured here suggests missing, shifted or synthetic bytes
anywhere in `.text`.

## 7. The 16 unknown bytes at RVA `0x540ff0`

Bytes, observed: `a2 2b f9 00 61 76 d4 3d 5a 9f 88 4f 67 79 67 c7`
(abs `0x140540ff0..0x140540fff`).

Neighbourhood (observed, from the same file):

```
0x540fd0  sub rsp,0x28                         4883ec28
0x540fd4  mov rax,[rip+0x3638595]              488b0595856303
0x540fdb  test rax,rax                         4885c0
0x540fde  je 0x140540fe2                       7402
0x540fe0  call rax                             ffd0
0x540fe2  xor eax,eax                          33c0
0x540fe4  add rsp,0x28                         4883c428
0x540fe8  ret                                  c3
0x540fe9  0xCC ×7                            cc cc cc cc cc cc cc
0x540ff0  16 unknown bytes                   a2 2b f9 ... c7
0x541000  mov [rsp+0x10],rbx ...               48895c2410   <- next function
```

The table itself: exactly one record covers `0x540fd0`, namely
`0x540fd0–0x540fe9` (size 25, flags 0, no handler, unwind `0x3648218`). The next
record is `0x541000–0x5411fe` (size 510, flags `0x3` = EH|UH). **There is no
`.pdata` record that starts at `0x540ff0`, and none covers it.**

The whole run `0x540fe9–0x540ffff` is 23 bytes of inter-function padding: 7 bytes
of `0xCC` from `0x540fe9`, then the 16 unknown bytes, then the next function
begins exactly at `0x541000`. The unknown 16 sit strictly *inside* the `int3`
padding between two functions, 7 bytes past the end of the entry-point function
and 1 byte before the next one starts.

Decoding them shows they are not code: `a2` is `mov moffs8,al`, which consumes an
8-byte absolute address (`2b f9 00 61 76 d4 3d 5a` → a 64-bit address that is not
mapped), then `9f` (`lahf`), `88 4f 67` (`mov [rdi+0x67],cl`), `79 67` (`jns +0x67`)
— i.e. straight-line nonsense with no prologue and no terminating branch. A jmp
thunk would be `e9 rel32` (5 B) or `ff 25 disp32` (6 B) aligned to the start of
the run, and would be the target of a call; neither holds: no `E9`/`FF 25` at
`0x540ff0`, no `.pdata` entry, and no direct call anywhere in `.text` targets
`0x540ff0` (checked against all 648,470 call sites).

**Conclusion (inferred from the four observations above):** the older report's
"jmp thunk + int3 padding" description is wrong. The 16 bytes are purely padding
bytes of the `int3` run `0x540fe9–0x540ffff` that were **not recovered** — the
cold image kept 16 bytes of stale/other content there instead of `0xCC`. They are
not code, not data, and not referenced; they are the only defect on the page, and
they change no function extent (the record `0x540fd0–0x540fe9` ends before them
and `0x541000` starts after them).

## 8. Sanity checks

**Entry point.** `AddressOfEntryPoint = 0x540fd0`, which *is* a `.pdata` start
(`0x540fd0–0x540fe9`). Disassembly, in order:

```
0x540fd0  48 83 ec 28          sub rsp,0x28
0x540fd4  48 8b 05 95 85 63 03 mov  rax,[rip+0x3638595]      ; a function pointer in .data
0x540fdb  48 85 c0             test rax,rax
0x540fde  74 02                je   0x140540fe2
0x540fe0  ff d0                call rax                     ; initialiser
0x540fe2  33 c0                xor  eax,eax
0x540fe4  48 83 c4 28          add  rsp,0x28
0x540fe8  c3                   ret
0x540fe9  cc ×7                padding
```

That is the standard `__scrt_common_main`-shaped "call one initialiser, return 0"
trampoline: 9 instructions, one indirect call through a global pointer, a clean
`ret`, then `int3` padding. Nothing out of place.

**Exception handlers.** 5,499 distinct handler RVAs, **5,499 / 5,499 land exactly
on a `.pdata` function start** (0 do not). Handler targets are therefore fully
described by the table.

**Exports** (directory 0 at `0x3840330`, 94 functions / 76 names): 71 point into
`.text`; **67 of those 71 are `.pdata` starts**. The 4 that are not are all
frameless/thunk entries of exactly the kind counted in §5:

| export RVA | code | why no `.pdata` |
|---|---|---|
| `0x283ba80` | `xor ecx,ecx ; jmp 0x14283ba90` | 7-byte frame-adjusting thunk |
| `0x283c630` | `xor ecx,ecx ; jmp 0x14283c640` | same |
| `0x2c09520` | `test rcx,rcx ; je … ; lea rax,[rcx+0x218] ; mov [rdx],rax` | frameless leaf |
| `0x2c09560` | `mov eax,0x1803000 ; ret` | frameless one-instruction getter |

The remaining non-`.text` export RVAs (`0x3846314`, `0x3ab61e8`, `0x348f4f0`,
`0x4293a38`, …) are data exports (e.g. `D3D12SDKVersion`, `D3D12SDKPath`,
`AmdPowerXpressRequestHighPerformance`), and 18 entries are zero (unused slots).

**IAT.** Directory 12 = `0x2f2d000`, 681 slots. 5,581 indirect `call [rip+X]`
sites resolve into the IAT, covering 529 of the 681 slots; the remaining 1,553
`call [rip+qword]` sites read pointer globals elsewhere in `.rdata`.

## 9. What the numbers say about the artifact

1. The `.pdata` table is **structurally perfect**: sorted, dense in starts,
   non-overlapping, no zero-length or out-of-section extents, every unwind
   pointer inside `.rdata`, every handler on a function start. Whatever else is
   true of this artifact, the exception table was not damaged.
2. The table is **not exhaustive**: 9.89 % of `.text` has no RUNTIME_FUNCTION, and
   35.2 % of all direct call sites land in such regions. Those regions are
   frameless leaf code, thunks, `ret`-only stubs and constant pools; 93,009 of
   their 1,459,221 instructions are `ret` and only 72 are `call`. Since `.pdata`
   is byte-identical to the warm-image section (per `00-artifact-facts.md` and
   `validation.json`), this is a property of the shipped image, not a recovery
   loss — the image simply was not linked with unwind records for code that
   cannot throw.
3. The code stream is **whole**: 99.962 % of `.text` decodes, 99.16 % of declared
   functions end exactly where the table says, desync clusters are 16 B on
   average, and only 228 instructions out of 12.99 M cross a function boundary.
   Differentiated per page: 89.8 % of pages are completely clean, and the 10.2 %
   that are not lose 15 bytes each, inside data blobs and at inline tables.
4. The **only** byte-level defect found is the 16 unknown bytes at `0x540ff0`,
   inside inter-function `int3` padding, unreferenced and outside every extent.

## 10. Files written

| file | content |
|---|---|
| `D-code-census.md` | this report |
| `D-pdata.json` | `.pdata` stats + all 201,246 records (begin/end/unwind/flags/chain/stack/…) |
| `D-functions.csv` | one row per record: rva, abs, size, flags, handler, chain, stack, prolog, codes, fp, chained, ver, unwind |
| `D-sweep.json` | sweep raw data: mnemonics, classes, prefixes, in/out-degree, jump targets, per-page counters, all 18,663 failure RVAs, IAT breakdown |
| `D-funcs.json` | bounded per-function decode results (exact-end, first/last mnemonic, single-instruction functions) |
| `D-hubs.csv` | top 100 call targets and top 100 calling functions |
| `D-mnemonics.csv` | all 696 mnemonics with counts, shares and classes |
| `D-gaps.csv` | all 114,978 gaps: rva, size, class, evidence, first 16 bytes |
| `D-gaps2.json` | gap classification with per-gap instruction/`ret`/frame/call counts |
| `D-extra.json`, `D-extra2.json` | hubs, exports, handler check, call-target resolution, gap anatomy |
| `d_census.py`, `d_build.py`, `d_extra2.py`, `d_extra3.py`, `d_gapcsv.py` | the measurement scripts (rerun in the order given at the top) |

Nothing outside `analysis/` was written; the artifact was opened read-only.
