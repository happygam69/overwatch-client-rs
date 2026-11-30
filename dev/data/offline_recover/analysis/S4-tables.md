# S4 — The big tables: IAT, redirect table, and the vtable runs

Four measurements the delegates did not make, all from the artifact bytes.
Tags as elsewhere: **[observed]** from bytes, **[inferred]** a conclusion.

## 1. Which tables does code actually touch?

Method: the same vectorised RIP-relative scan as §S3 §4, but aimed at the
`0x2F2D000…0x2F32000` window (IAT, guard slots, redirect table).

| table | range | size | code references |
|---|---|---:|---:|
| residual IAT (the original import table, names wiped) | `0x2F2D000 … 0x2F2E548` | 681 slots | **≈6,000 instruction references** (227 to the first 89 slots, 5,773 to the rest) **[observed]** |
| control-flow-guard check/dispatch stubs | `0x2F2E548 … 0x2F2E588` | 7 slots | 252 |
| **redirect table** | `0x2F2E588 … 0x2F7A8C8` | **39,016 qwords**, all distinct `.text` addresses, order not sorted | 33, from 31 functions |

So the code does **not** call Win32/D3D through the redirect table: it calls
through the residual IAT slots, which the loader fills at load time actor by
actor. The 39k-entry table is referenced by only 31 functions — it is metadata
that something walks, not a call mechanism. What walks it is not identified in
this pass. **[observed counts; "the loader validates what it fills" is inferred]**

The 33 references come from functions at `0x6a3ca0`, `0x6a3d80`, `0x6a3e20`,
`0x6a5f90`, `0x838180`, … — 31 functions whose addresses cluster in the
`0x6A…` region, i.e. one subsystem.

## 2. The vtable surface is much larger than RTTI suggests, and it is
##    layout-ordered

Scanning `.rdata` for runs of ≥2 consecutive qwords that point into `.text`:
**2,012 runs / 296,308 slots**, and **1,813 of them are referenced by code**
(11,946 verified instruction references to run starts). Adding the initialised
part of `.data` gives 104 more runs / 4,082 slots. (Delegate C counted the same
population as 2,551 runs / 296,847 slots with a different adjacency rule; the
difference is exactly the 539 singleton code pointers that do not form a run of
two, i.e. the two counts describe the same data), and
slot totals agree to 0.2 %, the run split differs where alignment padding
separates two vtables.) The largest:

| run start | slots | referenced by | first slot |
|---|---:|---:|---|
| `0x3148f18` | 5,404 | **3,930 instructions from 5 functions** | `0x140f7adb0` `push rbx; sub rsp,0x20; lea rax,[rip+…]` |
| `0x3048228` | 116 | 3,054 from **607 functions** | `0x140548d00` `xor eax,eax; ret` |
| `0x2f7d320` | 1,749 | 175 from 16 | `0x1405418b0` `push rbx; sub rsp,0x20; lea rax,[rip+…]` |
| `0x2f84590` | 107 | 131 from 93 | `0x1405a9150` `push rbx; sub rsp,0x20; lea rax,[rip+…]` |
| `0x2f2e548` | 7 | 87 from 61 | the guard stubs |

The slot values give the region away: `0x14053a420` (a bare `ret`) and
`0x1426c7c4c` appear as repeated slots over and over, which is the signature of
**empty virtual overrides** in MSVC vtables. Delegate C names both: `0x26C7C4C`
is `_purecall` (**118** slots) and `0x53A420` is the universal `ret 0` stub
(**36** slots) — and `0x53A420` is the *same address* that serves as all three
TLS callbacks and as `__guard_check_icall_fptr` (`F0` §1), so one three-byte
function is the client's no-op for three different mechanisms. `0x3048228`'s first slot is the
canonical `xor eax,eax; ret`, and 607 different functions materialise that exact
address — i.e. 607 constructors install the same base-class vtable, with the
derived vtable taken from the run. **[observed]**

Three consequences for a 1-to-1 reconstruction:

1. The run start is the vtable address; the number of distinct vtable addresses
   is what a class census should count, and that is measurable: 1,813 referenced
   run starts, versus 67 COLs. RTTI covers 3.7 % of the polymorphic surface.
2. Because a vtable is installed by exactly the constructors that reference it,
   the reference map already pairs **1,813 vtables with their constructing
   functions** — the class↔constructor edge exists in the data, without RTTI.
3. The `ret` slot and the repeated `0x1426c7c4c` slot are the empty-override
   marker. Any reconstruction that gives those slots bodies is wrong.

The 39,016-slot redirect table sits inside this same `.rdata` pointer band, which
is why a naive "vtables = runs of code pointers" scan conflates them. The
distinguishing test is the reference count: the redirect table has 33
references, a real vtable has at least one constructor.

## 3. Where the 5,499 exception handlers point

All 5,499 handler RVAs resolve onto a `.pdata` start (delegate D). The dominant
one is `0x26c3c48` with 7,795 users — the `__security_check_cookie` shape — then
`0x26c8aac` (562), `0x26c4678` (204), `0x26c8b74` (129), `0x26c8a24` (65),
`0x2ebae9c` (22), `0x26c4044` (11) and `0x2ebcb2c` (1). Eight distinct handlers
in the whole engine: SEH is used only for stack cookies and a handful of
`catch (...)` sites. **[observed]**

## 4. The `.data` globals are inert on disk

`C-rtti-vtables.md` measured the initialised part of `.data` (820 pages,
419,520 qwords): 9.6 % are in-image pointers and **zero** point at a COL, a
vtable start or a TypeDescriptor. Combined with the article that the BSS tail is
10,030,524 zero bytes, the on-disk `.data` contains essentially no constructed
objects — every global that matters is built at startup. **[observed]**

For the project this is the same conclusion as its own `docs/ghidra-project.md`
§Zeros, reached independently from this artifact: a global object cannot be read
out of the file; the writer (registrar call site) must be read instead.
