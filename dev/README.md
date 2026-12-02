# dev/ — the analysis side

The tools that read the client (the flat image, the install, the Ghidra
bridge) and the data those tools treat as ground truth. The Rust side never
imports from here; tests read only the fixtures named below.

## Layout

| path | what it is | committed |
|---|---|---|
| `*.py` | the analysis tools, one question each — indexed in [`docs/tools.md`](../docs/tools.md) by `make_index.py`, which the gate runs with `--check` | yes |
| `engine_dump.asm`, `eng_tab.json`, `engine_subsystems.csv`, `engine_subsystems.verified.csv`, `engine_classes.json`, `engine_slot_consumers.csv` | the engine-codegen pipeline: inputs and outputs of the `eng_*.py` chain that writes `crates/ow-engine/src/*.rs` (pinned by `ow-engine` tests) | yes |
| `verify_harness/` | the proof layer: tier-A units, fixtures, the Unicorn oracle and the shipped probe (`queue.py` and `CREDITS.md` are the entry points) | yes |
| `reads/` | `read.py`'s evidence packs, one markdown file per reading session | yes |
| `data/offline_recover/` | the ground truth: `module_offline.bin` (the flat decrypted image, the input of ~20 tools), `Overwatch_clean.exe` (the Ghidra import, `patch_clean_pe.py`'s output), `REPORT.md` + the run records, and `analysis/` — the A–F/S forensic documents and the `graph/` map; the raw outputs and one-off scripts behind them were removed (2026-11-30) | yes |
| `data/corpus/` | the standing per-function corpus (`asm/`, `c/`) that `corpus.py` builds and `fn.py` queries — untracked like `corpus.db`: the complete corpus is the research repo's `chunks/` | no |
| `data/pagepak/` | the current-build keystream oracle (`keystream_current.npy`), the held-out test of `offline_page_recover.py` | yes |
| `data/loader_disk_rva.bin` | the on-disk loader section, the pad input of `offline_page_recover.py` | yes |
| `data/notes/` | curated reading notes (`narrowphase_types_2_4.md` is cited from `docs/formats/shape-narrowphase.md`) | yes |
| `data/rea/` | the REA session state: `ow_clean.snapshot`, `imm940.json` (the last is cited from `docs/formats/statescript-vars.md`); `rea_session.py`'s `session/` output stays untracked | snapshot + `imm940.json` |
| `data/read/` | `case0_{block,element,xform}.bin` — the fixtures the `ow-sim` collide test reads — plus the two curated notes | yes |

## The rule

Nothing under `dev/data/` that a tool regenerates from the install, the oracle
image or the Ghidra bridge is committed: no decompile or disassembly caches
(`fn.py`, `gh_decompile.py` and `rea_session.py` rebuild theirs on demand), no
probe outputs (`strscan.py`'s `strings.txt`, the `ow-tank` bin outputs), no
scratch and no `__pycache__`. Findings are recorded as addresses and
conclusions in `docs/` and `reads/`, never as listings. A `.py` file under
`dev/data/` breaks the `make_index` gate — scripts live in `dev/` itself.

Two capabilities live in the `overwatch-research` repository instead of here,
and its copies are the complete ones: the decompile corpus (every function,
address-ordered, `chunks/`) and the decoded string pool with its xref tables
(`strpool.tsv`, `strings_index.tsv`, `strings_refs.tsv`). Do not duplicate
them here.
