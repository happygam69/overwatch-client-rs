# S1 — Does the artifact support the project's own documented addresses?

A cross-check of `docs/function-names.csv` against the exception directory the
artifact carries. Nothing here disputes the project's image; it tests whether
*this* file can serve as the same oracle, and whether the documented anchors
survive.

## Method

1. Walk `.pdata` (`0x450b000`, 201,246 × 12 bytes) out of
   `module_offline.bin`, and split each record by the `UNW_FLAG_CHAININFO`
   (0x4) bit in its `UNWIND_INFO.Flags`: 119,802 standalone starts and 81,444
   chained-continuation starts (matches the recovery report and the project's
   audit note; not the 120,490 figure in `docs/ghidra-project.md`).
2. Read every address in `docs/function-names.csv` (555 rows in the working
   tree; the page prose says 464 — the CSV is ahead of the prose because of
   uncommitted work), subtract `0x140000000`, and classify.

## Result

| where the CSV address lands | rows |
|---|---:|
| a real `.pdata` function start | **473** |
| the unwind-less gap (a leaf function with no `.pdata`) | **78** |
| a chained-continuation start (should be 0 per the frame-check rule) | **4** |
| inside another function's body | 0 |
| outside `.text` | 0 |

**Nothing is misaddressed and nothing is invented.** The 78 gap entries
disassemble as ordinary function entries (`0xCC` padding or a `ret` immediately
before, normal prologues — e.g. `DecodeCameraNodeTypeNames` `0x1404c2ab0`
`xor edx,edx; lea r9,[rip-…]; cmp byte ptr [rip+…],dl`, `MoverRampScalar`
`0x140ca75f0` `movss xmm3,[rcx+0x10ec]; mov eax,0x5b4; minss`), which is what
the project's own "no-`.pdata` leaf function" class looks like.

## The four rows worth a decision

| row | address | its `.pdata` record | chained parent | direct refs |
|---|---|---|---|---|
| `RegisterStuMapHeaderFields` | `0x14143b5c0` | `[0x143b5c0,0x143bb0d)` flags=chain | `0x36fcfac` (**not code**) | 0 calls, 0 pointers |
| `RegisterStuMapHeaderTail` | `0x14143bbe5` | `[0x143bbe5,0x143bcb9)` flags=chain | `0x143b5c0` | 0 calls, 0 pointers |
| `RegisterStuMapVariation` | `0x14142dbf0` | `[0x142dbf0,0x142de01)` flags=chain | `0x142d920` (real record) | 0 calls, 0 pointers |
| `RegisterStuMapVariationMode` | `0x14142ee0c` | `[0x142ee0c,0x142f000)` flags=chain | `0x142e910` (real record) | 0 calls, 0 pointers |

Three are cold continuation fragments of a named parent; the fourth's parent
RVA (`0x36fcfac`) is in `.rdata` and not a code record at all, so that unwind
chain is malformed. None of the four is ever called directly (`E8 rel32` scan
over all of `.text`: 0 hits) and none is ever materialised as a pointer
(qword scan: 0 hits), which is exactly the shape of a continuation, not of an
entry point.

Consequence: by the project's own rule ("a row whose address is inside a
`.pdata` range but not at its start is rejected; symbols at a chained-fragment
start: 283, census expects 0") these four rows are the same defect the docs
describe — either re-anchor them on the fragment's containing function or
record them explicitly as continuations. `cargo xtask frame-check` is the tool
that owns that decision; this pass did not run it (no writes to the project).

## Other documentation claims this artifact confirms or corrects

| claim in `docs/` | this artifact |
|---|---|
| image base `0x140000000`, preferred base, no fixups needed | confirmed (347,879 DIR64 fixups, 0 in `.text`, 0 applied) |
| `.pdata` 201,246 entries, byte-identical to the install | confirmed independently (sorted, non-overlapping, 0 duplicates) |
| `.data` BSS tail `0x3B79600..0x450A3BC` is zero in the file | confirmed (10,030,524 bytes, every byte zero) |
| "all 7,956 component-type descriptors" live in the BSS tail | **not observable here** — the tail is zero, so the count cannot be re-derived from this file; it must come from the registrar call sites (the project's own rule) |
| 120,490 function symbols in the working project | the file only supports 201,246 records → 119,802 functions + 81,444 continuations; the extra ~700 symbols in the project are Ghidra's own function creations, not `.pdata` starts |
| the file is the complete client image | confirmed structurally (§F1) — one module, no importable second image |
