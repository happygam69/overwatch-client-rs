# Offline .text / .pdata recovery (Plan A)

No live capture, no process memory, no Ghidra change.  The on-disk
`Overwatch.exe` ciphertext is decrypted with the static 16 KiB pad in the
plaintext loader; `w` is chosen from the page's own `.pdata` structure and
a loader-trained byte model.  The current-build keystream oracle is used
only as a held-out test.

## 1. Pad and rotation

- pad: `0x1d77f80` size `0x4000`, read verbatim from `E:/overwatch-client-rs/dev/data/loader_disk_rva.bin`.
- oracle rows: 2285 nonzero; 2284 match one 4 KB window and 1 match the documented two-window splice.
- rotation tests (4-byte-aligned w): {'raw': 2284, 'plus19': 0, 'minus19': 0}.
- a 19-byte rotation only matches with `w % 4 = {'19': [3], '-19': [1]}` (i.e. a non-aligned start), so the verbatim layout is the logical pad.
- splice detail: {'1338': {'kind': 'splice', 'w_prefix': 1524, 'w_suffix': 1512, 'split': 1056, 'gap': 16, 'match_bytes': 4080}}.
- distinct w: 1751, quadrants [583, 529, 572, 600], w%4 [2284, 0, 0, 0].

## 2. `.pdata`

- **disk `.pdata` is plaintext**, not encrypted with the page cipher: 590/590 pages parse at the identity, and no pad window comes close (best pad window score 0.0 valid entries).
- entries: 201246, sorted=True, starts in text=201246, ends in text=201246, unwind in `.rdata`=201246, unwind aligned=201246, distinct starts=201246.
- `.pdata` ambiguous pages: 0 (every page is plaintext; `w=-1` in `pdata.csv` marks that, it is not a pad start).
- per-page 4,096-`w` scan time: 190.12 s.
- fallback: function starts come from the disk .pdata itself, which is the live/known table (it matches the warm image byte-exactly).

## 3. Pilot and held-out oracle

- pilot pages: 100 (0.0643 s/page).
- held-out oracle: 2284/2284 top-1 = 100.000% (the splice row is checked separately; 1 row).
- oracle ambiguous: 0 (0.000%), min gap 1.2144 nats/byte, mean gap 2.2776.
- oracle evaluation time: 150.94 s.
- gate: PASS.

## 4. Full run

- pages: 12076, coverage 1.0, ambiguous 1 (0.008%).
- pages without a contained `.pdata` function: 1016; data-table pages recovered by the RVA-table score: 0.
- compute time: 787.59 s (0.0652 s/page).
- module: `module_offline.bin` at 0x140000000, 75726848 bytes, 347879 relocations in `.reloc`, 0 applied (preferred base needs no fixup).

## 5. Validation

- oracle agreement from the full run: 2284 agree, 0 disagree (100.0000%).
- confidence histogram: {'edges': [0, 0.2, 0.4, 0.6, 0.8, 0.9, 0.95, 0.99, 1.0], 'counts': [0, 3, 45, 258, 871, 1172, 877, 8850]}.
- gap: {'mean': 2.2002, 'median': 2.2186, 'p01': 1.3332, 'min': 0.249}.
- warm `module_v21_clean.bin`: 4887/4888 readable pages byte-exact (99.9795%), 1 differing, 1149 cold/zero.
  - RVA `0x540000` w=14760 equal=4080/4096 differ=16 (first 4080..4095)
- warm `module_v21d.bin`: 5350/5351 readable pages byte-exact (99.9813%), 1 differing, 686 cold/zero.
  - RVA `0x540000` w=14760 equal=4080/4096 differ=16 (first 4080..4095)
- `.pdata` vs warm: {'module_v21_clean.bin': {'identical': True, 'differing_bytes': 0}, 'module_v21d.bin': {'identical': True, 'differing_bytes': 0}}.
- page modes: {'code': 12071, 'splice': 1, 'code-island': 1, 'table': 3}.
- splice row `0x53a000`: oracle w_prefix=1524 w_suffix=1512 split=1056; recovered w_prefix=1524 w_suffix=1512 split=1056 mode=splice match=yes.
- ambiguity RVA `0x540000` w=14760: 4080/4096 warm bytes equal, resolved=yes.

## 6. Page classes that did not decode

- ambiguous pages (blind score): 0.
- pages with no contained `.pdata` function: 1016 (the data tables above are inside this group).
- code pages with weak structure (<0.34): 0.
- data-table pages: 0 ([])
- spliced pages: []

The only bytes not recoverable from the disk are the last 16 bytes of
`0x540000` (`0x540ff0..0x540fff`, a `jmp` thunk plus `int3` padding in
the warm image).  The page's PE entry function (`0x540fd0`) is stored
as a 32-byte plaintext island on disk; it is recovered blind by
anchoring on `AddressOfEntryPoint` and taking the bytes verbatim, and
it disassembles as a normal `sub rsp, 0x28` function.  The remaining
16 bytes match neither the page window nor the identity, so the page
stays marked ambiguous.  The `0x53a000` two-window splice is recovered
blindly and matches both warm images byte-exactly.

## Commands

```
python dev/offline_page_recover.py --stage pad
python dev/offline_page_recover.py --stage pdata
python dev/offline_page_recover.py --stage pilot
python dev/offline_page_recover.py --stage full
python dev/offline_page_recover.py --stage validate
python dev/offline_page_recover.py --stage report
```

## Artifacts

Canonical:

- `module_offline.bin` - the complete flat PE at the preferred base;
  its `.text` is the recovered code, and its `.rdata` / `.data` /
  `.pdata` are the disk PE's own plaintext sections. This one file is
  the image the project uses; separate section dumps are redundant.
- `REPORT.md` - this file.
- `pad_validation.json`, `pdata_stats.json`, `pilot.json`,
  `full_run.json`, `validation.json` - the evidence for every number
  above.

Intermediates (regenerated by the stages, not kept):

- `pdata.csv`, `pdata.bin` - recovered `.pdata`
- `text.csv`, `text.bin` - recovered `.text` and its per-page windows
- `oracle_eval.csv` - the held-out oracle rows

