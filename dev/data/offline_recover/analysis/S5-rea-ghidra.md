# S5 — The Ghidra 12.1.4 / REA session

Target: a repaired flat copy of the artifact (section `PointerToRawData` ←
`VirtualAddress`, see `S2`), sha256
`8fcec99488de4eaff578446faf29d9e8ad84898f0ff1cb956399917125f0fced` — the
canonical artifact plus 22 header bytes. **That copy has been deleted**; the run
is reproducible from `S2`'s snippet or, better, from `Overwatch_clean.exe`.

## 0. Correction to an earlier version of this document

An earlier draft said the first run (02:48) analysed *the ciphertext image* and
was therefore worthless. **That was wrong.** `Overwatch_clean.exe` is not the
ciphertext image: it is `dev/patch_clean_pe.py`'s output — the install's PE with
the *recovered* `.text` — and its `.text` is byte-identical to
`module_offline.bin`'s (sha256 `cafb4561…` over 49,460,179 bytes, checked
directly). It is in fact **the project's documented Ghidra import target**
(`docs/ghidra-project.md`, “A clean import needs the install's PE headers”).

So the first run was on the right program and was killed on my own false premise
after about twelve minutes; the second run repeated the same analysis on my
derived flat copy. Nothing in the results changes, but the project's route was
correct and this document's criticism of the first target is withdrawn.

Provider Ghidra 12.1.4, headless, profile
`16a5154326b6b235fd889760c190ddc57232f1bc196b6614b636962d1138d4b4`
(Ghidra default minus `Decompiler Parameter ID`, `Decompiler Switch Analysis`,
`Non-Returning Functions - Discovered`), `no_return_repair:
disabled-windows-p0`, `import_mode: ephemeral-source-immutable`.

## 1. What full analysis produced

| quantity | Ghidra | the `.pdata` table alone |
|---|---:|---:|
| procedures | **138,124** | 119,802 real functions (+81,444 continuations) |
| defined strings | **14,064** | 13,340 NUL-terminated ASCII ≥6 (delegate E) |
| memory segments | 10 | 8 sections + headers + one extra |
| analysis wall time | ≈29 min (03:05→03:34), ≈30 min for the second run | — |
| peak heap | ≈1.9 GB of the JVM's default | — |

The procedure count is the interesting number: Ghidra's own function discovery
created **18,322 functions beyond the `.pdata` real-function count**, which is
the part of the 72,789 unwind-less hole population that automated analysis
recovers on its own (22 % of it). That is a direct, independent confirmation of
§S3's conclusion that those holes are code — a disassembler that knows nothing
about this project's arguments finds code there and calls it.

## 2. Function dossier — `0x140037320`, the NVAPI loader

Evidence `ev_477bf8d06fd41619d27c514f744d369d65e8360903ebb17c22f0c2c933518648`.

* body `0x140037320…0x140037499`, 378 bytes, contiguous, contains the entry,
  a real `.pdata` function (`FUN_140037320`), no thunk classification;
* the decompiled body (Ghidra text, verbatim structure):

```c
int FUN_140037320(undefined8 param_1, int param_2, int param_3)
{
  if (param_2 != 0) goto LAB_140037479;
  DAT_14429d8e8 = (code *)(*(code *)0x3842b6c)(param_1, "nvapi_QueryInterface");
  _DAT_14429d8f0 = (undefined1 *)(*(code *)0x3842b6c)(param_1, "nvapi_Direct_GetMethod");
  if (DAT_14429d8e8 == (code *)0x0) return -1;
  if (_DAT_14429d8f0 == (undefined1 *)0x0) { … }
  …
}
```

Two things worth reading out of it:

1. The two globals it fills are `0x142a9d8e8` (`nvapi_QueryInterface`) and
   `0x142a9d8f0` (`nvapi_Direct_GetMethod`); everything else in the image that
   wants NVAPI goes through them.
2. `(*(code *)0x3842b6c)(…)` is the disassembler's rendering of a call through a
   **data slot in `.rdata`** — the same slot that is zero in the file and filled
   by the loader at runtime. It is the clearest single illustration of the
   loader architecture in `F1` §2: the call target is not in the code, it is in
   a table the loader owns.
3. The first string argument pair (`param_1`, `"nvapi_QueryInterface"`) is the
   classic `GetProcAddress(hModule, name)` shape, so `param_1` is a module
   handle: this function's caller hands it the loaded `nvapi64.dll`.

## 3. What the session could not do, and why

* **Snapshot reuse does not avoid analysis.** `rea analyze` writes a 9 KB
  `snap_module` report and `rea function` writes a 571 KB `snap_fn`, but every
  subsequent CLI command re-imports and re-analyses the 75 MB image (~30 min
  each) because the snapshot carries the *evidence*, not the Ghidra program
  database. So per-function dossiers cost 30 min each through this route.
* **`rea analyze` snapshots are not interchangeable with `rea function`
  snapshots** — the first carries the `rea-workflow` profile digest
  (`7f919539…`), the second the plain `ghidra` one (`16a51543…`), and passing
  the wrong one fails with `evidence_integrity_mismatch: profile_mismatch`.
* **Per-function work was therefore rationed**: one complete dossier per 30 min.
  The dossiers that completed are on disk (`fn_nvapi.md`, `fn_segmentaabb.json`,
  `fn_domino.json`, see §4). Everything in `S3`/`S4` was measured with
  scripted decoders instead, which is why those sections are more complete than
  this one.
* A `.bat` that chains `rea` commands **must use `call rea`** (the `rea` entry
  point is a `.cmd` shim; without `call` control never returns and the batch ends
  silently after one command).

## 4. Per-function results

| function | status | finding |
|---|---|---|
| `0x140037320` NVAPI loader | **done** (evidence `ev_477bf8d0…`) | §2 above |
| `0x142697ac0` `SegmentAabbTransform` | **done** (`fn_segmentaabb.json`, evidence body `0x142697ac0…0x142697b6e`, 175 bytes) | see §4.1 — exact match with the project's own reading |
| `0x142cafa80` Domino/schema registrar | not run (the 30-min-per-function budget was spent on the equivalence check) | described from its instruction stream in `S3` §4 |

### 4.1 The equivalence check: `SegmentAabbTransform` (`0x142697ac0`)

`docs/function-names.csv` names this function and describes it as
*"transforms a segment's two 4-wide endpoints into the two corners of their AABB
in a matrix's frame"*, prototype `void (float* out, const float* m4x4,
const float* seg2)`. Ghidra, run on this artifact with no knowledge of that
description, decompiles:

```c
float * FUN_142697ac0(float *param_1, float *param_2, float *param_3)
{
  fVar8 = (param_3[4] + *param_3) * 0.5;      /* centre  = (b + a) / 2   */
  fVar1 = (param_3[4] - *param_3) * 0.5;      /* extent  = (b - a) / 2   */
  fVar4 = fVar2*ABS(param_2[4]) + fVar1*ABS(*param_2) + fVar3*ABS(param_2[8]);  /* |M| * extent */
  fVar1 = fVar8* *param_2 + param_2[0xc] + fVar9*param_2[4] + fVar10*param_2[8]; /* M * centre   */
  param_1[4] = fVar1 + fVar4;   *param_1 = fVar1 - fVar4;   /* the two corners */
  return param_1;
}
```

Same arguments in the same order, the same centre/half-extent split, the same
absolute-matrix projection of the extent, the same two-corner write, the same
return of `out`. **The recovered image produces the project's own reading of this
function, from bytes alone, with a stock disassembler.**

That is the strongest single statement this analysis can make: the artifact in
`dev/data/offline_recover/` is code-equivalent to the image the project's own
Ghidra project holds, so any address in `docs/` can be read from either.

## 5. Honest limits of this document

Ghidra's analysis ran on the *repaired* copy, so every address in this document
is the canonical address (`0x140000000 + RVA`): the repair changed only section
file pointers, never a byte in any section. Nothing in this session observed the
program running; every statement is static analysis of the shipped bytes.
