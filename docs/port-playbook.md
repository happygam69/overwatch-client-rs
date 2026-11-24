# Port playbook: one proved unit at a time

How a client function moves from "read" to done without inventing anything.
"Done" has one meaning per proof tier ([`provenance.md`](provenance.md)): the
emulator proves what the player feels, the operator's own installation proves a
format or table, a recorded run proves the structure. The rule it serves is
**1 to 1 or not at all**: the client's code was read, the Rust follows it
operation for operation, a test proves the result identical. The tier decides
*which* test, never *whether*.

One unit at a time: `python dev/verify_harness/cli.py <unit>` proves it and
records the verdict. There is **no full ladder** (`cli.py all` refuses, exit 2,
operator decision 2026-11-20) and **no sweep** (`dev/verify_changed.py`, retired
the same day): a verdict binds its own address, its own sources and the probe
that calls it. `python dev/queue.py --stale` is the read-only question — which
verdicts' own bindings moved, and why.

Where state lives: [`systems-coverage.md`](systems-coverage.md) (per system),
[`open-questions.md`](open-questions.md) (the queue), [`not-1-to-1.md`](not-1-to-1.md)
(the gap ledger), `python dev/queue.py` (the count). The 2026-11 scope measure,
the readable-copy procedure and every measurement quoted below are in
[`archive/port-plan-2026-11-21.md`](archive/port-plan-2026-11-21.md).

## Which procedure applies

| tier | covers | procedure | done state |
|---|---|---|---|
| **A – feel** | movement, camera, collision, weapons, abilities | "Tier A: the emulator ladder", from §1.5 | `verified` |
| **B – translation** | formats, registries, tables, asset dispatch | "Tier B: exact over the install" | `proved` |
| **C – structure** | frame loop, object model, anything behind a virtual call | "Tier C: first divergence of a recorded run" | `linked` |

Every tier starts with §2 (read the code) and §3 (transcribe it). The tier
assignment is a measurement: `python dev/queue.py --assign-tiers` prints the
table, [`provenance.md`](provenance.md) gives the rule.

The section numbers here (§2, §6.5, §9 ...) are **stable labels**, not a reading
order: `dev/cluster.py`, `dev/crate_coverage.py` and the format pages cite them
by number.

## 0. The shape of the work

`python dev/corpus.py triage` prints the scope — the forward closure of the 238
named gameplay anchors over the call graph: 3,864 functions of the image's
119,802, 2,301,019 bytes, 1,541 harness units (238 entries + 1,303 shared) — and
one state per function:

| state | test | what happens |
|---|---|---|
| `entry` | a named gameplay anchor | its own harness unit |
| `thunk` | body is one `FF 15`/`FF 25` call and a return | port as a call to the crate that does it; the caller's unit proves it |
| `trivial` | leaf, ≤ 64 B, ≥ 100 call sites | port directly, no unit |
| `unit` | ≥ 2 callers inside the scope | its own harness unit |
| `inline` | exactly 1 caller inside the scope | port inside the caller's unit; coverage proves it ran |

The scope is a forward closure, so every in-scope function has a caller; a
function reached only through a slot or a table is *outside* it, not open inside
it.

One unit = one client address, one Rust function, one descriptor, one verdict.
The verdict is bound by SHA-256 to the oracle bytes, the candidate source and
the harness version (`dev/verify_harness/ledger.py`), so editing any of them
turns the entry `stale` instead of leaving a green lie. A **unit** in that strict
sense is the tier-A artefact; tier B produces a `*_real.rs` test and tier C a
recorded run, and neither is unfinished for lacking a unit.

## 1. Choose the next function

```sh
python dev/queue.py                 # progress per tier, counted per function
python dev/queue.py --next 10       # the next ten to port, screened
python dev/queue.py --assign-tiers  # the system -> tier table, with counts
python dev/corpus.py triage         # the scope: counts by state and by system
python dev/corpus.py grep "0x140cb" --tag mover-core
python dev/corpus.py show <addr> --asm | grep -E "call|syscall"
python dev/fn.py find MRNM          # a chunk tag -> the dispatcher functions
python dev/fn.py find type:0x0b3    # an asset type -> the client's loader job
python dev/fn.py find name:mover    # the names a human gave
python dev/fn.py scope 0x141b5df70   # every function a format's dispatcher reaches
```

`queue.py` counts a function as done only when a *green* proof cites it: a
`verified` ledger entry (A), a passing `*_real.rs` test recorded in
`dev/verify_harness/proofs.json` (B), or a linked recorded run (C). `--next`
orders what no proof cites by **A before B before C**, then by **smallest body**,
and screens each candidate through `cluster.py`'s callee check, so an
unrunnable body prints `blocked` with its reason. **Leaves come first.**

`find <TAG>` works because the client compares a chunk tag as a **big-endian**
u32 (`MRNM` is the immediate `0x4d524e4d`) — [`formats/asset-types.md`](formats/asset-types.md).

For the **data crates** (`ow-casc`, `ow-tank`) corpus triage does not apply: its
scope is the closure of the *gameplay* tags, and `casc`/`stu` sit outside it.
`python dev/crate_coverage.py ow-casc` resolves every image address in
`crates/ow-casc/**/*.rs` against the function register and the units, and
`--queue` prints the unverified entries (most proved callees, then smallest).
Every cited address is a function with a unit, a function without one, the
interior of a registered function, or data — the report says which.

The corpus database is `dev/data/corpus/corpus.db` (tables `triage`, `edges`,
`slot_sites`, `functions`; `sqlite3` is present here via msys64 but not
required — `python -c` with `sqlite3.connect('file:...?mode=ro', uri=True)`
answers the same). The one query worth remembering, smallest call-free bodies:

```sh
python -c "import sqlite3;c=sqlite3.connect('file:dev/data/corpus/corpus.db?mode=ro',uri=True);[print(f'0x{r[0]:x}',r[1],r[2],r[3]) for r in c.execute(\"select t.begin,t.name,t.size,t.systems from triage t where t.state='unit' and not exists(select 1 from edges e where e.src=t.begin) and not exists(select 1 from slot_sites s where s.src=t.begin) order by t.size\")]"
```

Measured 2026-11-20: **one** function in the whole scope is "unit, no callee, no
dispatch". Everything else calls something or dispatches, so prefer, in order:
a function whose **callers and callees are already verified** (the cluster grows
from a proved core); `unit` with zero callees and few image reads; a small
`entry` head that unlocks a cluster; an `inline` body only together with the
function that owns it.

What a unit buys, measured: ~15 s of harness and 1-8 client functions executed
(the static callee closure is an upper bound; `fn/ApplyMoverSettings` reaches
491, executes 2). The cost of a unit is its read. An entry that **dispatches
through slots** is worth more than a leaf: only 510 of 3,875 scope functions
dispatch at all, and the ceiling is 12 slots (`MoverUpdateFrame` has 8). A
function with one caller (2,313 of the scope) needs no unit — port the caller.

**Editing a caller does not invalidate the callee's unit.** No caller file or
address is in the oracle window, the candidate digest or the surfaces digit, so
`queue.py --stale` never lists a callee because a caller moved: "this address
with these inputs produces these bytes" is a property of the function. Three
places a caller still matters: an **undeclared side input** cannot be proved at
all — an oracle read outside args, stack and `allowedImageReads` stops the run
as *inconclusive* (`fn/QuatMul` on the mask at `0x143a1a9f0`); a
**state-carrying callee** has its snapshot in the surfaces digest, so editing it
*does* make the unit stale; and **coverage** — a caller may pass shapes the
corpus never drew. If the client inlined the callee into a caller, that copy is
a different address (an `interior` entry in `crate_coverage.py`).

**A fixture is optional.** A unit with no `argFactory` runs on the harness
generator (`dev/verify_harness/gen.py`: f32/f64/u64 edge pools plus `iterations`
seeded draws over the declared `args`). Write one only when:

- **the inputs are float math** — the pool holds NaN and ±inf, and a NaN operand
  pair is *not comparable* (the emulator clears the returned NaN's sign; the
  instruction keeps the destination's). `fn/ShapeBoxBounds` without a fixture
  diverges at case 65 on a NaN lane. `"options": {"finiteOperands": true}` draws
  only finite operands, which removes the obstacle but not the mutation-strength
  gap, so it replaces a fixture only when the generated corpus already kills
  every mutant;
- **the input is a linked or self-referential structure** (parent pointer, index
  into another buffer, a vtable) — random bytes build an invalid structure;
- **the unit needs a state snapshot** (a `state` block, a steps unit);
- **the mutation stage needs one structural case** the generator will not draw,
  e.g. the `-0` matrix that makes `minps`'s tie rule observable.

Everything else skips it: `fn/MaskLayerCounts` (`0x141c5eb70`) verifies on the
generated corpus alone — 264 cases, every channel, 10/10 mutants.

### 1.5 Screen the callees before you read the body

What decides whether a unit is cheap is whether the **oracle can execute** what
the body calls. A tier-B function needs none of this: the install is its oracle,
and the code a format parser runs (CRT, allocator) is exactly what the emulator
cannot enter. The emulator maps the image only: a call into a real function start
runs, these shapes fault on the first instruction:

| shape in the `.asm` | why it cannot run | example |
|---|---|---|
| `call qword ptr [rip+…]`, `jmp qword ptr [rip+…]` | an import thunk: the offline IAT slot holds an unrelocated RVA (e.g. `0x03843c96` at `0x142f2d5f8`), not a mapped address; the `jmp` form is a tail call (`0x1426fbbf4` jumps through `0x142f2d570`). If the name string the slot points at is zeros, the import's identity is unrecoverable and the recovery is the blocker, not the emulator | the page-cache locks `0x142694c20`/`0x142694c50` |
| `call qword ptr [reg+off]`, `call reg` | a virtual slot: the object and its table must be modelled first | `PageReadPlan`'s release at `[rcx+8]`/`call r8` |
| `syscall`, `int 0x2b` | kernel transition | — |
| `stmxcsr`, `ldmxcsr`, `rdtsc`, `cpuid`, `xgetbv`, `rdfsbase` | ambient CPU state is no argument's property: the emulator's value and the host's are different facts and no mutant can change one | `0x142701520` (`stmxcsr` then `mov eax,[rsp]`, 16 B) |

One grep separates a 199-byte leaf that verifies in 45 s from a 401-byte queue
head that cannot verify at all. `corpus.py show` answers `not in corpus: …` for a
function outside a built range; build the disassembly only, with `<end>` = start +
the byte size `crate_coverage.py --queue` prints:

```sh
python dev/corpus.py build <start> <end> --asm-only --tag <name>
```

**The wall, measured** (2026-11-20). Of 3,875 scope functions, 470 (12%) are
individually runnable; of 2,814 heads, 135 are portable (4.8%). Per cluster: a
call target with no index entry 2,276 (the hot-patch guard `mov r10,[rip+g];
test; jmp r10`, or no `.pdata` at all — 9.9% of `.text`), virtual call 1,769,
import thunk 1,694, indirect call 1,135, `rdtsc`/`cpuid` 662/598.

**A virtual-call block is a mapping frame, not the object model.** `0x142dfc8e0`
(`mov rax,[rcx]; call [rax+0x10]; mov eax,[rax+0x18]; ret`) reads `.rdata` slots
holding `0x140000000`-based pointers (e.g. `0x141335230`) while the oracle maps the
harness's `v2b` frame; base the oracle at `0x140000000` and the dispatch executes —
`fn/ReadBits`, `fn/RelinkFc` and `fn/IsDescendant` already agree byte for byte in
both frames, and a vtable unit then needs only a fixture whose instance's first
qword is a real table (`dev/vtable_census.py`). Of the queue's first 250
candidates, 40 were blocked by a slot, none by a second harder blocker.

**The hot-patch guard resolves and does not help.** `0x142cadee0` reads its target
from `0x1442a0158` (a `.data` zero-fill slot); writer `0x142cadf34`, setter
`0x142cadf20`, one caller `0x141ff3190` (a data pointer at `0x143360ef8`).
`cluster.py` returns `0x141bb6660`, `0x141b328e0`, `0x14053a420`, and the first is
`jmp 0x141bb00e0`, whose body is `call [rax+0x30]`: **the guard wraps the object
model**. What the walk buys is a truthful message, `via 0x142cadee0[slot] ->
0x141bb6660 -> 0x141bb00e0: virtual slot [rax+0x30]`.

Three checks the screen must not miss. **A forwarder is not a stub**: no-`.pdata`
code is often `mov ecx,edx; mov edx,r8d; jmp <root>` (`0x141c23490` ->
`0x141bb00e0`), so follow the `jmp` (113 of 186 single-stub clusters). **`0xCC` is
padding**: decoding past `int3` blocked 589 clusters that never execute one. And a
**direct call into code with no `.pdata` extent** must be classified from the body,
not the edge table (`0x142cee300` calls `0x142cadf00`); a small-looking head can be
a driver (`0x142cf7c10`, 105 B).

**Groupability** (`dev/vtable_census.py`): **import thunk — no** (13 call sites in
the queue's first 200 reach 11 IAT slots, none with a readable name; one site
`0x1426f4d4b` appears in four clusters). **Virtual call — individually**: 35,835
slot sites (92% `[rax+disp]`, six displacements carrying 54%), 1,534 vtable-shaped
runs (4..64 slots, 42,463 slots), `+0x30` holding 599 distinct targets across 1,295
tables (commonest 20%), `+0x48` 419, `+0x8` 1,006, no slot above 29%; no RTTI (0
Complete Object Locators with a `.?AV` name) and only 506 of the 117,234 distinct
slot targets in scope; `--ctors` recovers an installing constructor for 371 of
1,864 runs. **Indirect call — yes, often**: `lea`/`mov imm` resolves outright, a
load from an image slot through its writer (`_add_slot_resolution`), a copy from a
parameter not; the sample's only site is `0x141c5294a: mov rax,[rip+0x250d280]`.

```sh
python dev/cluster.py                       # portable clusters, smallest first
python dev/cluster.py --head 0x142cf7c10    # one cluster's port order, screened
python dev/throughput.py --system <name>
python dev/reach.py fn/<Name> --cases 6
```

**One read can cover two units.** 740 of 1,484 unported candidates (50%) have
another candidate within `0x200` bytes — one source region. `queue.py --next`
names the neighbour; take the pair as one read, they stay two units.

### 1.6 Find the function first

`queue.py` answers "what have we cited", not "which functions does the client
have for this". `dev/fn.py scope <addr>` walks the whole-image call graph from a
dispatcher and lists the cluster, each with its extent and the unit that proves
it.

## 2. Read it

Reading is the expensive part and the only part that cannot be skipped: a full
unit verification is ~15 s of machine time, so everything but the harness is
this step. The procedure is ordered by what actually costs the hours — joining
four tools by hand, guessing which argument owns a member, trusting a global
whose bytes are not there.

### 2a. The pack: one command before you look at anything

```sh
python dev/read.py 0x142cd4bc0                    # writes dev/reads/<addr>_<name>.md
python dev/gh_decompile.py 0x142cd4bc0            # only if the pack says "not cached"
```

| section | what it saves you |
|---|---|
| identity | extent, chain pieces, `opaque` (linear listing desyncs), the unit and its verdict, the docs lines that already cite it, where the client's C is |
| field map | every memory access **folded to its argument**: `arg0+0x024 read 4B @0x142cd4c4f`, with `write`/`read`/`addr`, and `+idx` when the base is indexed — the member layout of every record the body touches, derived from the body, not from the C |
| globals | each riprel target classified **`raw`/`zero-fill`/`unmapped`** from the image's own section table, with read/write counts and a `u32`/`f32`/ascii preview; a `zero-fill` line is the BSS trap, flagged loudly |
| switch tables / immediates | the tables inside the body with their entry counts, and the constants that act as bounds or kind tags |
| argument setup | the instructions before each call site, which is where the argument *types* come from |
| evidence skeleton | the six lines to fill in `docs/formats/<system>.md` |

Two checks that the map is trustworthy: `MoveCharacterController` (`0x142cd4bc0`)
maps to `arg0+0x000/+0x010/+0x024`, `arg1+0x190/+0x1b0/+0x2b8`,
`arg2+0x000/+0x010`, exactly the layout the client's C shows (`param_1[0..3]`,
`param_1[4..7]`, `param_1[9]`, `*(param_2+0x2b8)`, `*(param_2+400)`,
`param_3[0..7]`); and the known BSS trap `0x143c3c620` is flagged `zero-fill` in
the pack of `0x140f84590`, with 14 more globals there. The map is a
**conservative** dataflow: it follows `mov`/`lea`/`add` and stops at a call and at
an unconditional `jmp`; an entry it cannot resolve is reported under the
register's own name (`rbx+0x088`), never guessed. When the C and the map disagree,
the map or the extent is wrong (`opaque: True`).

### 2b. Read the C against the map, not alone

1. **Every `param_N[k]` must appear in the map.** `param_2[38]` is `arg1+0x98`;
   a missing row means the dataflow hit a call or a jump, or the body is clipped
   — re-check the extent (2c).
2. **A `zero-fill` global is never a constant.** Its bytes are the loader's
   zeros; read the writer (`dev/disp_scan.py`, `dev/callers.py`). The pack says
   whether *this* body writes it, so a `0 write` line means look elsewhere.
3. **`addr` means the pointer is handed on.** `lea rcx,[rsi+0x1b0]` is a
   sub-object passed to a callee; follow the callee's map next.
4. **`+idx` means base + i*size.** The member offset is real; the element stride
   is what you must find (`0xc0` in `MoveCharacterController`'s shape loop).
5. **A byte preview can be a mask.** The 16 bytes at `0x143083290` preview as
   `inf, inf, inf, inf`; the client uses them as the `andps` mask *and* the
   `cmpeqps` constant, so the test is `(v & 0x7f800000) == 0x7f800000` — which
   catches every NaN, where a compare to `inf` would not. Read the consuming
   instruction before believing the preview.
6. **Keep the client's arithmetic association.** The decompiler prints an
   expression tree, not an evaluation order: `1.0 / SQRT(a*a+b*b+c*c+d*d)`
   grouped left-to-right is not `(a*a+b*b)+(c*c+d*d)` in f32 — 1–2 ULP, invisible
   to a single-call differential and visible to a chained one
   (`fn/ApplyCharacterControllerMove-steps` pins this order). If the field sizes
   say `4B` but the C looks like `double`, the disassembly decides.

### 2b.1 Zero bytes: which of the three is this?

Classify with `python dev/pe_layout.py --addr <address>` before reading anything
into the value (measured home of the numbers:
[`ghidra-image-audit.md`](ghidra-image-audit.md) §2.1).

| the bytes | what it is | what to read instead |
|---|---|---|
| **absent** (`zero-fill`) — `.data`'s tail, RVA `0x03B79600`..`0x0450A3BC`, 10.0 MB | the loader's zeros; the client writes them at startup | the registrar or the writer (the zero-read rule, [`ghidra-project.md`](ghidra-project.md) §Zeros, `dev/callers.py`, `dev/disp_scan.py`) |
| **present and zero** (`raw`) — e.g. `0x143b0cda8` | the file's own bytes: a table zeroed in the file and filled by a **static initialiser** at load | the initialiser. Every raw-backed section matches the install byte for byte (0 mismatches), so "raw + zero" is *not* a recovery hole |
| **zero inside `.text`** | instruction bytes, not holes: median zero run 2 bytes, longest 56, no all-zero page | nothing — it is code |

Two habits the 2026-11-20 detour on `0x143b0cda8` cost: **a negative search is
not a measurement** — `dev/rip_refs.py` takes *exact* addresses, so it misses a
strided table's interior (the initialiser stores at `base + 0x28` and `lea`s entry
1 at `base + 0x30`; the query named only `base` and `base + 0x1E0`, seven of its
eight hits were consumers and the eighth `0x142ca9521` was *inside* the registrar)
— query the **range**, or disassemble each hit's neighbourhood. And **"blocked"
needs the same evidence as "read"**: a thunk whose slot holds an unrelocated RVA
is blocked by the *oracle*; if the name string is zeros it is blocked by the
*image* — only the second is a reason to stop.

### 2c. When the decompile stops early, say why before trusting it

The corpus holds a disassembly for the whole game and, where built, a decompile.
A read's decompilation comes from the **merged** project (`C:/Temp/owread`),
which gives every function its full contiguous code; the evidence project
(`dev/ghidra_run/owmod_clean`) clips each body to its own `.pdata` extent.

```sh
python dev/corpus.py show 0x140cb74a0 --asm     # the disassembly comes first
python dev/corpus.py show 0x140cb74a0           # then the decompile, if cached
sqlite3 dev/data/corpus/corpus.db "select c_cut,file,asm_file from functions where begin=13303072"
```

`c_cut = 1` means the stored decompile predates the body merge and ends at the
seam: read it, but re-decompile anything it truncates.

```powershell
analyzeHeadless.bat C:\Temp\owread owmod_clean -process Overwatch.exe -noanalysis -readOnly `
  -scriptPath C:\Users\Happy\ghidra_scripts `
  -postScript McpDecompile.java C:\Temp\owaudit\args.txt C:\Temp\owaudit\out.c
```

The args file is whitespace-separated `start end` pairs (`0x140cb74a0
0x140cb760d`); `-process` is mandatory. `-postScript DecompScope.java
0x1407ffc50` answers what body the decompiler got and how long the text is;
`ProbeFlow.java 0x1407ffc50` where the instructions leaving the body go. A short
decompile is either a `noreturn` pruning (`ClearFalseNoReturn.java`) or a body
seam — never a reason to guess. The merged project is the reading source: 25,588
of 25,638 chain roots own their full contiguous code; 41 have no seam (0 named)
and 9 are blocked by objects with no `.pdata` extent
([`ghidra-image-audit.md`](ghidra-image-audit.md) 5.2, 8.3).

### 2d. Record what you learned

Address + conclusion go into `docs/formats/<system>.md` immediately: "function
at `0x...` does X because of the `comiss`/`jae` at `0x...`". Never disassembly or
decompiled text in the repo. The pack's skeleton is the shape; the evidence class
is [`provenance.md`](provenance.md).

## 3. Transcribe it

- **Follow the instruction, not the C.** The decompiler renders ideas; the
  machine is the contract. Read the `.asm` for every branch and constant.
- **Same widths.** `u8`/`u16`/`u32`/`u64` and wrapping arithmetic on every path.
- **Byte views for structures.** A unit takes `&[u8]`/`&mut [u8]` and reads fields
  at explicit offsets; typed structs ([`struct-layouts.csv`](struct-layouts.csv))
  are a later wrapper, not the test surface.
- **Floats are bit patterns.** Compare raw bits; `-0.0`, NaN payloads and
  denormals differ observably.
- **SSE semantics, not IEEE intuition.** `minss`/`maxss` return the *second*
  operand on NaN; `comiss`+`jae` falls through on unordered, which `x < y` does
  not model. Write the guard as the machine tests it, with an `#[allow]` and a
  comment naming the instruction.
- **A NaN's sign is not transcribable in scalar Rust and not comparable here.**
  `addps`/`subps` return the **destination's** NaN when both operands are NaN;
  scalar Rust leaves that to the backend. Measured on `fn/SegmentAabbTransform`:
  the emulator returns a sign-cleared NaN whichever operand carries it
  (`0x7fc00001` both ways). Keep NaN operands out of the corpus, declare it in
  `acknowledgedGaps`, cover ±inf instead.
- **Prefer the scalar form when lanes are independent.** A 4-wide kernel is
  bit-identical as four scalar lanes in the same order and grouping, and gives the
  mutation stage real sites: with `_mm_*` intrinsics the same function found 2
  mutants (both the `0.5` literal), the scalar form found 10 and killed all 10.
  Use intrinsics only when an instruction's own semantics are the thing
  (`shufps`, `movmskps`).
- **Integer shifts mask themselves.** `u32 >> n` masks `n` to 5 bits as `shrl`
  does, so a widened `& 0x1f` may be an equivalent mutant, declared with a reason.
- **Write comparisons so a flip is observable.** `if a != b { return if a < b {…} }`
  makes the `<`→`<=` mutant observationally equivalent inside the guard, so it can
  never be killed and must be declared. Two independent tests (`if a < b`,
  `if b < a`) return the same three results and both flips are killable.
- **Do not build on a stand-in.** If a stage is a declared non-1:1 stand-in the
  feature is open; replace the stand-in first ([`deviations.md`](deviations.md)).

Where the code is not readable yet (an indirect call through an object of unknown
type), the Rust has a **named open stage**: a function that returns an error or
panics with the address it needed, plus a comment. Never a plausible default.

---

## Tier A: the emulator ladder

The question is *does the player feel it?* The instrument is the emulator
(`dev/verify_harness`): the client's own bytes and the port execute the same
inputs and every channel is compared. Done is `verified`, and only a `verified`
unit is done at this tier. The order: screen (§1.5), read (§2), transcribe (§3),
then make the unit — five steps, §4 to §8.

### 4. Wire the probe

The shipped Rust is called by `crates/ow-sim/src/bin/verify_probe.rs` (default) or
a crate-local probe (each crate names its own: `casc_probe.rs` in `ow-casc`,
`tank_probe.rs` in `ow-tank`). One match arm
per entry:

```rust
"mover_physics_command" => mover_physics_command_entry(args, state),
```

```rust
fn mover_physics_command_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    let mut out = match args.into_iter().next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() => b,
        _ => return Err("arg0 must be the out buffer".into()),
    };
    ow_sim::movement::build_mover_physics_command(&mut body, &mut out);
    Ok(("-".to_string(), vec![out]))   // "-" = void return; buffers to compare
}
```

- Return **one buffer per `ptr` argument, in order** — the mutated ones and the
  unchanged inputs. A short vec is `candidate fault: missing pointee in
  response` and the differential fails at case 0. Void functions return `"-"`.
- Register the entry in `dev/verify_harness/candidate_rust.py`: `ENTRY_SOURCES`
  (files the ledger binds) and `ENTRY_MUTATION` (the symbol mutants edit).
- `cargo build --release --bin verify_probe -p ow-sim` before running a unit
  (`casc_probe` / `tank_probe` for the other two crates).

### 5. Give it an input domain

`argFactory` names a module in `dev/verify_harness/<name>_fixture.py`:

```python
def make_args(i: int) -> List[ArgSpec]:
    ...  # deterministic in i
```

- **Declared cases first.** `i < len(SPECIALS)` gets hand-picked inputs on the
  branches and constants; random generation follows. A mutant is killed by the
  case that distinguishes it, so the boundary cases must exist.
- **Pointers are arena offsets.** `ArgSpec(kind="ptr", mem=..., arena_offset=...)`;
  absolute pointers inside the payload are `ARENA_BASE + offset`
  (`from emu_oracle import ARENA_BASE`), and relative pointers are declared with
  `relocs` so both sides rebase them.
- **Lengths and counts stay tied.** The client has no bounds checks; a fixture
  that draws `count` independently of the buffer faults and proves nothing.
- **Keep mutants inside the buffer, and answering differently.** A mutant that
  panics, overruns or hangs is an *infrastructure* failure, not a kill (the unit
  turns `inconclusive`). A `while i < count` → `<=` mutant reads one byte past
  `count`: length the pointee one element past the compared region and make that
  element differ.
- **State mode.** A `state` block preloads a snapshot; an argument with
  `guest=<address>` lives inside it, and the region is compared after the call.
- **Every field the code branches on must be reachable.** If the fixture cannot
  produce a value, the branch is coverage debt, not "not applicable".
- **No NaN operands** (§3). A random tail must mask the exponent to a finite
  value: `(bits & 0x807fffff) | (((x >> 23) & 0xff) % 0xff) << 23`.

### 6. Declare the unit

`dev/verify_harness/units/fn-<Name>.json`:

```json
{
  "id": "fn/BuildMoverPhysicsCommand",
  "title": "one line, what the client function does",
  "address": { "v2b": "<the image address, converted to the v2b frame>" },
  "image": "dev/data/offline_recover/module_offline.bin",
  "entry": "mover_physics_command",
  "candidateLoader": "cargo",
  "candidateCrate": "ow-casc",
  "candidateProbe": "crates/ow-casc/src/bin/casc_probe.rs",
  "suite": "casc",
  "args": [ { "name": "body", "kind": "ptr", "ptr_len": 6800 } ],
  "returns": "void",
  "argFactory": "mover_command_fixture",
  "options": {
    "iterations": 200, "coverageThreshold": 85, "mutationCount": 12,
    "mutationKillRate": 0.75, "seed": 9031, "coverageWindow": 365,
    "allowedImageReads": ["<v2b of every image constant the code reads>"],
    "unreachableBranches": [
      { "site": "<v2b>", "edge": "<v2b>", "why": "which edge cannot run, and the instruction that decides it" }
    ]
  },
  "knownEquivalentMutants": [
    { "kind": "boundary +1", "line": 179, "rationale": "why it cannot change a result" }
  ],
  "acknowledgedGaps": ["which paths stay open, and the address that blocks them"],
  "notes": ["the read: constants, order, call site, what the fixture pins"]
}
```

- **Every address in a unit file is in the v2b frame** (the delta is at the top
  of `dev/verify_harness/runner.py`). Exception: a function that dereferences an
  **absolute pointer baked into image data** (a spelling table, a vtable, a
  string pointer) — a v2b copy faults on the first dereference. Such a unit
  writes `"address": {"exe": "<image address>"}` plus `"base": "0x140000000"`,
  lists `allowedImageReads` in the exe frame, and runs the image at its own base;
  `fn/ParseBoolString` is the example. Copy an address from an existing unit
  (`units/fn-BuildMoverPhysicsCommand.json`) rather than converting by hand;
  `dev/frame_check.py` rejects v2b addresses in prose. `coverageWindow` is the
  function's own byte extent.
- `allowedImageReads` lists every image address the code reads (compiler constants
  included), as one address **or a `start-end` range** — a 16-byte SIMD constant
  needs the range: declaring only `0x...44e0` fails with `oracle reads outside
  declared args/stack at 0x...44e8+8` (measured on `fn/SegmentAabbTransform`,
  whose constants are `0.5` x4 and the `0x7fffffff` abs mask). A read outside the
  list and outside the state block is `inconclusive`.
- `allowedImageWrites` lists image globals the callee may **write**: the client
  keeps runtime statistics in the zero-fill region (the step stage `0x142cf5020`
  updates the largest round count it has seen), and the oracle's read-only image
  turned such a write into a fault. The write stays outside the compared
  channels. `fn/CharacterStepStage` is the example.
- `unreachableBranches` declares a site whose one edge the code cannot take, with
  the reason; the harness requires the site to run.
- `knownEquivalentMutants` is for a mutant no input can kill; the rationale must
  say *why for every input*, never "the fixture misses it". It is **line-keyed**,
  so any edit above the mutated statement moves it: re-state the line, never
  delete the declaration. Since 2026-11-10 a declaration that names no live site
  fails the unit with `inconclusive` and names the stale entries. One line can
  carry **two mutants of the same kind** (a decimal and a hex constant each get a
  boundary shift), so add `"mutated": "<the mutated line>"` to name one exactly,
  or the declaration covers every mutant of that kind on that line.
- `acknowledgedGaps` names what is still open: shown in every verdict, not a pass.
  `scaffold: true` marks a declared but unwired unit; `cli.py list` shows it and a
  named run refuses it.
- `candidateCrate`/`candidateProbe` choose the crate whose probe is built
  (default `ow-sim`); `suite` groups the unit — it is in the CASC suite when
  `suite == "casc"` **or** its crate is `ow-casc`, so an ow-casc unit that omits
  both is silently absent from `cli.py casc`.
- **The smallest complete real unit is `units/fn-Memcmp.json`** (199-byte leaf,
  46 declared cases, 100% of 17 branch sites, 6/6 mutants): copy its shape rather
  than this skeleton, and read its `notes` as the model for what a unit says.

#### 6.5 A steps unit: several calls, one comparison each

A `steps` unit calls one entry several times per corpus case and compares its
channels after **every** call. Use it for a *driver*, not a leaf: a single-call
unit already compares the whole mutation of one call, so steps add proof only
where one call's writes feed the next call's control flow.

```json
{
  "id": "fn/<Name>-steps",
  "entry": "<a probe entry that takes GUEST addresses>",
  "args": [ { "name": "pool", "kind": "u64" }, { "name": "entries", "kind": "u64" } ],
  "steps": true,
  "argFactory": "<fixture module>",
  "state": { "base": "0x200000000000", "hex": "<the snapshot, one case for all>" }
}
```

1. **Address the data with `u64` guest addresses, not `ptr` arguments.** A `ptr`
   carries its bytes on the wire and the probe re-seeds them every call, so a
   mutation made by step 0 would be discarded before step 1. A `u64` guest
   address lets the probe slice its own state buffer, which survives the call. A
   `ptr` is still right for *input* that differs per step (the velocity of
   `fn/ApplyCharacterControllerMove-steps`).
2. **Keep the state region clear of the emulator's own blocks.** `ARENA_BASE` and
   `STACK_BASE` (`dev/verify_harness/emu_oracle.py`) are zeroed or written by
   every call. Pick a base clear of both, 16-byte aligned (an unaligned base
   faults `movaps`), with non-overlapping snapshot regions — a container at the
   array's stride lands on the previous pair's elements, the client then processes
   corrupt inputs, and the symptom is a divergence in the *unported* path. Assert
   the layout (`assert CONTAINER_AT + PAIRS*STRIDE <= ARRAY_AT`).
3. The fixture exports `make_steps(i) -> list[list[ArgSpec]]`: case `i` is a list
   of steps, and the snapshot is **fixed per unit**, so variation comes from
   *which* region the arguments select. The probe entry takes `&mut State`
   (`shape_pool_alloc_guest` in `crates/ow-tank/src/bin/tank_probe.rs`, or
   `scope_pop_guest` in `crates/ow-sim/src/bin/verify_probe.rs`, which also shows
   `State::off`): slice `state.buf`, call, write back. **Never clone
   `state.snapshot` for the working copy** — that trap made
   `fn/ApplyCharacterControllerMove-steps` look divergent for an hour. Bind the
   entry in `candidate_rust.py` twice (`ENTRY_SOURCES`, `ENTRY_MUTATION`) or the
   mutation stage finds no sites and the unit ends `inconclusive` at 0 mutants.
4. Mutation runs the **whole corpus**, one case at a time on one probe process,
   resetting the state at each case's first step. When the mutation corpus was
   case 0 only, a payload-NaN case and a boundary-handle case in the tail did
   nothing and `fn/ApplyCharacterControllerMove-steps` measured 50% (5/10).

`fn/ShapePoolAlloc-steps` is the model: 16 chained pops over 8 pools, 80 cases,
6/6 mutants. `fn/ApplyCharacterControllerMove-steps` is the driver shape: the
client's move called three times on one character, 200 cases, 9/9 branches, 10/10.

### 7. Run it and read the ladder

```sh
python dev/verify_harness/cli.py fn/BuildMoverPhysicsCommand   # one unit, re-proves it
python dev/verify_harness/cli.py fn/A fn/B fn/C                # a named batch
python dev/verify_harness/cli.py casc                          # the CASC suite
python dev/verify_harness/cli.py list                          # ids and titles
```

`casc` and a named batch replay a `verified` entry whose bound digests still
match and report it `(cached)`; a single named unit always re-runs (`--cache`
opts it back in, `--force` re-proves a suite). `--unit-jobs`, `--jobs` and
`--slots` change throughput only; `--unit-jobs` defaults to one process, because
each one compiles. **`cli.py all` refuses and exits 2**: its cost follows the
unit count, not the change. Editing a shared probe file (`verify_probe.rs`,
`casc_probe.rs`, `tank_probe.rs`) fans out over
every cargo unit of that crate because each candidate digest covers the whole
probe file —
real *bookkeeping* staleness, not behavioural. Re-prove the units whose arms you
touched, and when a shared probe helper moves, the entries that call it; the
structural fix is one probe file per entry.

| stage | what it proves |
|---|---|
| 1 load | the oracle bytes resolve, the candidate builds and is callable |
| 2 determinism | the oracle answers identically twice; nothing carries over between calls |
| 3 differential | candidate == client on every channel (return bits, pointees, state, fault) over the corpus and the edge pool |
| 4 coverage | both edges of every reachable branch were exercised, or declared dead |
| 5 mutation | injected source mutants are killed, or declared equivalent |

Verdicts: `verified` (all five), `divergent` (a real disagreement),
`inconclusive` (a gate could not be met), `stale` (inputs or harness changed),
`SKIP (scaffold)`. Only `verified` counts as done at tier A; a tier-B function is
done when its `*_real.rs` proof passes, a tier-C one when its recorded run is
linked ([`provenance.md`](provenance.md)).

**Cost, measured:** one unit ~6 s once the batch mutant build is warm; a fresh
entry replays in milliseconds. `cargo xtask verify` is 5 s warm and does not run
the install-reading suites (`cargo test --release --workspace --tests`,
~2 m 23 s). Leave `--unit-jobs` at 1 unless the machine is idle.

**The ledger is local.** `dev/verify_harness/ledger.json` is gitignored, so a
fresh checkout has zero verdicts and `queue.py --stale` reports every unit as
`never verified`: "verified" is a property of this machine's ledger and the
digests it binds, not of the commit.

### 8. Turn a failure into work

| symptom | first move |
|---|---|
| `divergent [ret]` | print both bit patterns; check width/sign/rounding before the algorithm |
| `divergent [mem]` / `[state]` | which byte index diverges; map it to a field offset and read that instruction |
| `[fault] candidate fault: unknown-entry-X` | the probe arm is missing, not the maths |
| `[fault] candidate fault: arg0 must be …` | fixture/probe arg contract (mode, group, guest) |
| `[fault] candidate fault: missing pointee in response` | the probe returned fewer buffers than there are `ptr` args (§4) |
| `INCONCLUSIVE: oracle reads outside declared args/stack at <const>+8` | declare the constant as a `start-end` range (§6) |
| `divergent` only on a NaN input, one sign bit | the emulator clears a NaN's sign where the instruction does not (§3): drop NaN operands, declare it |
| `INCONCLUSIVE: coverage x% < gate` | add declared cases for the missed branch addresses printed |
| `SURVIVOR: …` | a fixture gap (add the discriminating case) or an equivalent mutant (declare with a proof) |
| `candidate compile failed`, no text | the harness prints the command and exit code: run it by hand |
| `mutant … not evaluated` / `inconclusive` after a mutant | the mutant panicked or hung: make a broken candidate answer differently instead of faulting (§5) |
| `make_index.py (python): FAILED`, then `python3: Python was not found` | the second line is the gate's interpreter fallback, not the cause: the generated tables in [`tools.md`](tools.md) are stale — `python dev/make_index.py` |
| `gh_apply_names.py` takes minutes | one HTTP call per table row. `--pending` (writes only differing rows, waits for `--min 20`), `--addr 0x…` for one row, `--check` to only read |
| `stale` | expected after editing the candidate source or the harness; re-run |

A divergence is never resolved by loosening a gate.

---

## Tier B: exact over the install

The question is *does the same bytes produce the same result?* — format
decoding, registry lookup, table construction, asset dispatch. The instrument is
**the operator's own installation**. Done is `proved`; such a function has no unit
and needs none.

1. **Read the client's rule** (§2): for a format, the chunk reader and its
   dispatch; for a table, the writer plus the reader that consumes it; for asset
   dispatch, the loader job `python dev/fn.py find type:0x0b3` names. Address and
   conclusion go into `docs/formats/<system>.md` (§2d).
2. **Implement it** in the crate that owns the format or registry, under §3's
   rules.
3. **Write `crates/<crate>/tests/<name>_real.rs`.** It opens the install, walks
   **every** asset of that kind the registry lists, applies the port and asserts
   the client's invariants on each one, failing on the first mismatch with the
   asset's GUID and the field that disagreed. `crates/ow-tank/tests/bank_real.rs`
   is the model (all 1,045 readable banks); `mapchunk_kinds_real.rs` walks all
   9,076 light chunks.
4. **State the count it opened**, e.g.
   `registered 1,148   opened 1,045   not downloaded 103`
   ([`formats/sound.md`](formats/sound.md)). A count that goes down is a
   regression even when every remaining asset passes.
5. **Record the status.** A tier-B proof is an ordinary `cargo test
   --release -p <crate> --test <name>_real`; it writes no status file. The
   snapshot `dev/verify_harness/proofs.json` records the last pass and
   `python dev/queue.py` prints the date it carries.

**A sample is not a proof.** A test that opens part of the corpus is a *smoke
test* and its own doc comment must say so: `crates/ow-tank/tests/lighting_real.rs`
caps itself at the first 400 manifests and prints `{parsed} of {tried} … in the
registry`. A tier-B proof is exhaustive over what ships or it is a step on the
way; the file says which it is.

What tier B gives up is operation equality: a value built by a table and a value
written as a constant prove identical here. That is the trade — a format's client
code is mostly CRT and allocator, which the emulator cannot enter, and the
install's own bytes are the better oracle.

---

## Tier C: first divergence of a recorded run

The question is *does the same event produce the same state?* — the frame loop,
the object model, anything behind a virtual call. Done is `linked`. Four steps, no
fixture:

1. **Record a run outside the repo** — the evidence lives on the operator's
   machine, never in git: the events (input, tick, packet, dispatch) and the
   observable state after each one.
2. **Replay it against the port.** Same events, same order; start at the entry the
   recording first crosses and feed it the recorded state.
3. **Stop at the first divergence** — not the first difference in a summary, but
   the first event after which the two states differ, and inside it the first
   field. Everything before it is proved; the index is the whole result.
4. **Name the cause**: "event N: the port keeps the value it read before the call,
   the client re-reads it after" — an address, an instruction and a field, into
   `docs/formats/<system>.md`, never a tolerance.

Tier C gives up exhaustive per-function equality and says so: a run proves the
states it visited, not the branches it did not. Nothing is `linked` yet — that
column in `python dev/queue.py` is zero by measurement.

---

## Shared rules

### 9. Clusters: when one function calls another

A cluster is a head plus the functions it needs. Port it **bottom-up**: the
leaves first, each its own unit, then the head with the ported callees in place —
because the head is the part that does not run offline (470 of 3,875 functions are
individually runnable; 135 of 2,814 heads are portable). A `steps` unit is the
exception, not the default: it pays only where one call's writes feed the next
call's control flow.

When a cluster is blocked on one branch, pin the *data* the branch tests and
declare the other edge: `fn/ScopePop-steps` pins the element's flag byte to zero
(`unreachableBranches` names the site and the fall-through, the reason reading
"fixture-pinned edge, not dead code") and `acknowledgedGaps` names the unported
stub. That is honest only when the pinned value is data the client reads.

- A callee outside the system (allocator, CRT, middleware) is read from the image
  through `allowedImageReads`, or the head declares the call an open stage — the
  choice is written in `acknowledgedGaps`.
- A callee that is an **indirect call through an object** (a vtable slot) needs
  the object's type read first; until then the Rust returns a named error.
  `fn/MoverGate`'s record predicate (`entry+0x28` -> `+0x78`) is the example.
- The proven example: `fn/BuildMoverPhysicsCommand` calls the gate; the fixture
  pins the gate's record count to zero, so the readable paths are proved and the
  indirect path stays explicitly open.

### 10. A system is done when

Every function in the system's scope has reached its tier's done state — a
`verified` unit, a passing `*_real.rs` proof, or a linked recorded run — or is
covered by another function's proof, or is declared unverifiable with the reason.
**"No harness unit" is not a gap when the tier is B or C.** On top of that: the
shipped crate path uses the declarations (not a parallel copy); `cargo xtask
verify` passes; [`systems-coverage.md`](systems-coverage.md) states what is read,
verified and open with the next anchor, [`open-questions.md`](open-questions.md)
no longer lists the closed question, and `docs/archive/modlog-YYYY-MM.md` has the
entry.

Progress is reported **per tier and per function** — the number
`python dev/queue.py` prints — with the mutant kill rate of the tier-A units
alongside. It is never "percent of the 119,802 image functions": 96.8% of the
image is CRT, STL, compiler helpers, middleware and rendering.

### 11. Tool map

The full list is [`tools.md`](tools.md); these are the ones a port needs.

| need | tool |
|---|---|
| prepare a read (fields, classified globals, tables, caller setup) | `python dev/read.py <addr>` → `dev/reads/<addr>_<name>.md` |
| what a function does | `python dev/corpus.py show <addr> [--asm]`, then `McpDecompile.java` from `C:/Temp/owread` |
| is the body complete / why is the decompile short | `DecompScope.java <addr>`, `ProbeFlow.java <addr>`, `ClearFalseNoReturn.java`, `MergeChainBodies.java` |
| who calls / what it calls | `CallersOf.java`, `McpCallers.java`, `dev/callers.py` |
| is an address readable | `python dev/pe_layout.py --addr <addr>` |
| names ↔ addresses | [`function-names.csv`](function-names.csv), `python dev/gh_apply_names.py [--pending] [--addr 0x…] [--check]` |
| which functions a data crate covers | `python dev/crate_coverage.py <crate> [--queue]` |
| proving one unit / progress / staleness | `python dev/verify_harness/cli.py fn/<Name>`, `python dev/queue.py [--next]`, `--stale` |
| the gate | `cargo xtask verify` (one command, ~5 s warm) |
| tool index | `python dev/make_index.py` after adding a script |

### 12. Checklists

**New unit**: screen the callees and the ambient state (§1.5, with
`corpus.py build … --asm-only` if `show` says the address is not in the corpus);
read it (§2); write the Rust with a doc comment naming the address and the
instructions that decide each branch (§3); add the probe arm and
`cargo build --release --bin <verify_probe|casc_probe|tank_probe> -p <crate>`
(§4); add the
`ENTRY_SOURCES`/`ENTRY_MUTATION` rows (§4); write the fixture (§5); write the unit
JSON (§6); `cli.py fn/<Name>` until `verified` (§7); add the
[`function-names.csv`](function-names.csv) row and
`python dev/gh_apply_names.py --addr <addr>`; update
`docs/formats/<system>.md`, [`systems-coverage.md`](systems-coverage.md) and the
milestone log; `python dev/make_index.py` if a `dev/**/*.py` file was added;
`cargo xtask verify`, then `cli.py casc` (or the crate's suite).

**Closing a cluster**: leaves verified first, the head's gaps shrink as callees
land; remove the open-stage errors only when the callee is verified; re-run the
head and every sibling that shares the callee.

**Nightly and weekly hygiene**: `python dev/queue.py --stale` (a `stale` row is a
verdict whose bindings moved, `open: <status>` is queue work, `never verified` is
a fresh ledger) then name the units that matter — there is no run-all; each
tier-B `*_real.rs` against the install; `cargo xtask verify`; the top item of
[`open-questions.md`](open-questions.md) is the only one being worked; rotate the
milestone log past a few hundred lines.

### 13. Where the state lives

This page is procedure and carries no counts: state has an owner.

| question | file |
|---|---|
| what is verified right now, and every verdict's digests | `dev/verify_harness/ledger.json` (local, gitignored) — read by `python dev/verify_harness/cli.py list` |
| which tier-B proof last passed, and how long it took | `dev/verify_harness/proofs.json` (local snapshot), counted and dated by `python dev/queue.py` |
| what each crate and system covers, function by function | [`systems-coverage.md`](systems-coverage.md) |
| what is open, what is next | [`open-questions.md`](open-questions.md) |
| the loop a session runs, and the rules that bind it | [`CONTRIBUTING.md`](../CONTRIBUTING.md) |
| the read behind a unit | `docs/formats/<system>.md` and the unit's `notes` |
| why a unit is red for a non-port reason | §6 (line-keyed mutants), §8 (the environment rows) |
