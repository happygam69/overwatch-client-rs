# S2 — Loading this artifact into a disassembler (REA / Ghidra 12.1.4)

**Read this first — the project already solved this, and its answer is better.**
`docs/ghidra-project.md` (“A clean import needs the install's PE headers”)
documents the same trap and the working route: `dev/patch_clean_pe.py` builds
`dev/data/offline_recover/Overwatch_clean.exe` — the install's own PE with only
`.text` overwritten by the recovered bytes — and **that** is what
`analyzeHeadless` imports (program `Overwatch.exe` inside
`dev/ghidra_run/owmod_clean`). It keeps genuine headers (real section pointers,
real data directories, the certificate blob) and is the same code: its `.text`
is identical to the artifact's, sha256 `cafb4561…` over 49,460,179 bytes.

So: **`Overwatch_clean.exe` is the project's import artifact.** The second half of
this document is an independent, equivalent recipe (`PointerToRawData ← VA`)
used for the REA session, not the project's route.

Recorded because the trap costs a 30-minute failed run, and because anyone who
tries the naive thing will hit it.

## The trap: the file is RVA-flat, the headers still describe the disk layout

`module_offline.bin` is a flat image: **file offset == RVA everywhere**
(`.text` at file offset `0x1000`, `.rdata` at `0x2F2D000`, …). Its section
headers, however, are the *disk* PE's headers, so every
`PointerToRawData` still points at where the **encrypted** `Overwatch.exe` had
that section (`0x400`, `0x2F2B800`, `0x3B77E00`, …).

Ghidra's PE loader maps sections by `PointerToRawData`, not by RVA. Loading the
file unchanged therefore reads the wrong bytes for every data directory and
fails the import:

```
ERROR Invalid RVA 380f660b7e7e0ff3 (ImportDataDirectory)
ERROR Invalid DebugDirectory (DebugDirectory)
INFO  TLS callbacks at 65725f7375636f66          <- ASCII "focus_ey", not an address
ERROR REPORT: Function entryPoint may not be created on defined data
ERROR REPORT: Import failed for file: .../target-<sha>.bin
```

REA reports this as `execution_failure` / "Ghidra exited before bridge startup"
— the real cause is only in the retained `stdout`.

## The fix (verified)

Copy the file and rewrite each `IMAGE_SECTION_HEADER.PointerToRawData` to its
`VirtualAddress`; zero `OptionalHeader.CheckSum`. Nothing else changes — 22
bytes differ from the original in total.

```python
nt = struct.unpack_from('<I', d, 0x3C)[0]                  # e_lfanew = 0x1B8
nsec = struct.unpack_from('<H', d, nt + 6)[0]              # 8
opt  = nt + 0x18                                           # 0x1D0
st   = opt + struct.unpack_from('<H', d, nt + 0x14)[0]     # 0x2C0
for i in range(nsec):
    o = st + 40 * i
    va = struct.unpack_from('<I', d, o + 0xC)[0]
    struct.pack_into('<I', d, o + 0x14, va)                 # PointerToRawData = VA
struct.pack_into('<I', d, opt + 0x40, 0)                    # CheckSum
```

| section | VA | SizeOfRawData | new PointerToRawData |
|---|---:|---:|---:|
| `.text` | `0x1000` | `0x2F2B400` | `0x1000` |
| `.rdata` | `0x2F2D000` | `0x919000` | `0x2F2D000` |
| `.data` | `0x3846000` | `0x333600` (kept — BSS hint) | `0x3846000` |
| `.pdata` | `0x450B000` | `0x24DA00` | `0x450B000` |
| `_RDATA` | `0x4759000` | `0x20400` | `0x4759000` |
| `.rodata` | `0x477A000` | `0x1400` | `0x477A000` |
| `.rsrc` | `0x477C000` | `0xD200` | `0x477C000` |
| `.reloc` | `0x478A000` | `0xAD200` | `0x478A000` |

With that, the import succeeds and analysis proceeds (201,246 `.pdata`
records → functions + thunks). Keep `SizeOfRawData` as-is for `.data` so the
loader still treats `0x3B79600..0x450A3BC` as uninitialised rather than as
10 MB of file-backed zeros.

The repaired copy used for the REA session (`analysis/rea/module_offline_pe.bin`)
has since been **deleted**: it was throwaway — not a second source of truth and
not a forensics artifact, since its checksum was zeroed and its section pointers
no longer described the install. Re-create it with the snippet above if a
Ghidra/REA run is ever needed again (or just use `Overwatch_clean.exe`).

## Which file to use for what

| need | file | why |
|---|---|---|
| any byte, structure or count (`.pdata`, `.rdata`, strings, tables) | **`module_offline.bin`** | single source of truth, `file offset == RVA`, sha256 `12ACFD11…` (checked by `dev/audit_image.py`) |
| a Ghidra / REA / IDA import | **`Overwatch_clean.exe`** | genuine PE headers + recovered `.text`; already what `owmod_clean` was built from |
| checking the two agree | compare `.text` only | identical, sha256 `cafb4561…`; every other section is the install's plaintext in both |
| nothing | `analysis/rea/module_offline_pe.bin` | **deleted** — it served one REA session and was then removed |

## What REA/Ghidra adds over scripted analysis

Scripted Python (the delegates' method) gives exact, reproducible counts for
structures it parses by hand: `.pdata`, RTTI, relocations, strings. A real
disassembler adds the three things hand-written scanning cannot give: a
**function body model** (which bytes belong to which function after analysis
creates thunks and fixes the call targets), a **cross-reference graph**
(`callers`/`xrefs`, including data refs from `lea rdx,[rip+…]`), and
**decompiled data flow** (`procedure_pseudo_code`).

Session facts for this run, for reproducibility:

| item | value |
|---|---|
| provider | Ghidra 12.1.4 headless (`E:\ghidra\ghidra_12.1.4_PUBLIC`), JDK 21 at `E:\ghidra\jdk-21` |
| REA | `rea` CLI 6.4.0 (`C:\Users\Happy\AppData\Roaming\npm\rea`) |
| profile digest | `16a5154326b6b235fd889760c190ddc57232f1bc196b6614b636962d1138d4b4` (default profile minus `Decompiler Parameter ID`, `Decompiler Switch Analysis`, `Non-Returning Functions - Discovered`) |
| startup budget | `REA_GHIDRA_STARTUP_TIMEOUT_MS=14400000` (the default bridge budget is minutes; a 50 MB code section needs hours) |
| analysis runtime | 02:48 on `Overwatch_clean.exe` (the right program — killed by mistake, see `S5` §0), 03:05 on the repaired flat copy (ran to completion, 29 min); see `S5` for what it produced |
