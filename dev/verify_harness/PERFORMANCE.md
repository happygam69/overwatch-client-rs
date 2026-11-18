# verify_harness performance

The measurements are the record. Each section states what changed, the wall time
before and after, and what proves the verdicts did not move. The gate is
unchanged throughout — same five stages, same corpus (`iterations`, the 48-case
mutation corpus), same coverage and mutation thresholds; only *when* work runs
changed, never *what* is measured.

> **2026-11-20: there is no run-all.** `cli.py all` refuses and exits 2 by
> operator decision: freshness is a **query**, not a sweep. `python
> dev/queue.py --stale` answers it per unit in seconds and runs nothing, and
> `python dev/verify_harness/cli.py <unit>` re-proves exactly the units whose own
> bindings moved. Editing a harness file no longer sweeps units — a change to the
> verifier's judgement is a deliberate `HARNESS_VERSION` bump in `ledger.py`.
> Measured on today's tree: 129 units and 42 proofs selected before, 6 units and
> 8 proofs after. `--unit-jobs` defaults to 1: each process compiles. Where an
> older section says `cli.py all`, read "the stale set".

## v9 — declare the image globals a callee may write

A unit may declare `options.allowedImageWrites`: the client keeps runtime
statistics in the image's zero-fill region (the step stage `0x142cf5020` updates
the largest round count it has seen) and the oracle's read-only image turned such
a write into a fault, which made the leaf unverifiable by emulation alone. The
write stays declared per unit and outside the compared channels, so no gate
changed and no earlier verdict's meaning moved. Every older entry is still
`stale`, because the harness is an input to its own verdicts. Example unit:
`fn/CharacterStepStage`.

## v5 — the mutation stage's 300-second wall

The problem was structural: a unit's mutants each paid a **full crate rebuild**
(4.4 s warm) and ran **serially**, and a broken mutant that never returned was
killed only by the 300 s call budget. `fn/BundleLookup` (12 mutants) took
**1310.6 s**: 0.6 s for stages 1-4 (364 cases), 90 s for 12 builds four at a
time (~29 s each), and **1220 s in four 300-second timeouts** — while the slowest
non-hanging mutant call took under 10 ms and the baseline's 364 calls took 30 ms
in total.

| unit | before | after | speedup |
|---|---:|---:|---:|
| `fn/BundleLookup` (12 mutants) | 1310.6 s | 77.9 s | 16.8x |
| `fn/BundleDirectoryLookup` (35 mutants) | ~1480 s (reconstructed) | 158.1 s | ~9.3x |
| `fn/ChunkGuid` (3 mutants) | - | 15.9 s | - |
| `casc` (5 units, 106 mutants) | - | 128.5 s | - |

`fn/BundleDirectoryLookup`'s "before" was reconstructed, not re-run: 9 build
rounds × ~29 s ≈ 261 s plus four mutants at the 300 s budget (4 × 305 s) ≈
1220 s, agreeing with the ~25 minutes the unit was observed to take. "After"
numbers assume warm slots; a first run pays the dependency compile once per slot
(measured 47.7 s instead of 36.4 s for the first eight builds).

Three changes:

1. **Mutation-only call timeout** — `mutation_call_timeout`, unit option
   `mutationCallTimeout`, CLI `--mutation-timeout S`. A mutant probe call is
   bounded by 10 s; the baseline candidate and the probe's startup handshake keep
   the 300 s budget, so a cold first launch is not mistaken for a defect. A
   timeout reaches the same `detected = True` path as any other fault, so it kills
   exactly as before, and the log line names it.
2. **Parallel mutant execution** — one `ThreadPoolExecutor(min(4, active))`; each
   worker builds and runs one mutant, then closes it. The mutation corpus's oracle
   results are gathered first, in the main thread, from the stage-3 cache, so the
   emulator is never shared with a worker; `pool.map` keeps the report in
   mutant-generation order; `--jobs N` changes the pool size only.
3. **Warm mutant build cache** — four cargo target directories per crate
   (`target/verify_probe/<crate>/_mutants/slotN`), one build per slot at a time,
   so the dependency graph is compiled once per slot instead of once per mutant:
   28.5-31.1 s -> ~8 s alone (~17 s with four slots busy). Safeguards:
   `cargo clean -p <package>` before every mutant build (0.2-0.3 s), because
   cargo's freshness check is mtime-based and was measured reusing an artifact for
   identical content; and after the build the artifact's `(mtime_ns, size)` must
   have changed and the binary is copied into the mutant's own work dir. A stale
   artifact is a hard error, never a silent probe.

**Quality proof.** `C:\Temp\ledger-before.json` holds the five units' entries
before the change; after re-running them and `casc`, all five are
`verified -> verified` with identical coverage and mutant counts
(`fn/BundleLookup` 100.0, 12/12; `fn/BundleDirectoryLookup` 93.333..., 35/35;
`fn/ChunkGuid` 100.0, 3/3; `fn/CmfKey154504` 0.0, 1/1; `fn/CmfIv154504`
15.151..., 5/5), 0 divergences, and byte-identical oracle/options/surfaces
digests. The candidate digest differs only because `HEAD` had moved past the saved
ledger. 162 mutants across ten units kept the same classification;
`fn/ChunkGuid --jobs 1` gives the same 3/3. Unchanged: every option, the corpora,
the fixtures, the five stages; no unit JSON was edited and no mutant was declared
equivalent. The C (tier-1) candidate is called in-process, so the timeout does not
apply to it — a C mutant that never returns still wedges the harness, a
pre-existing limitation.

## v7 — fresh-verdict replay, parallel units, slots knob

~1300 mutant builds at ~8-17 s over four slots per crate is ~45 minutes whatever
a single probe costs, and a suite run re-proved all 102 units every time.

1. **Fresh-verdict replay.** The ledger already binds every input of a verdict
   (oracle window sha, candidate artifact sha, options sha, surfaces sha, harness
   version) — `all`/`casc` now use that contract as a cache: a `verified` entry
   whose digests all match is replayed and reported `(cached)`. Re-running would
   reproduce the verdict by construction; the ledger is not rewritten on a replay,
   so an entry keeps the timestamp of the run that proved it. Only `verified`
   entries replay; stale, divergent and inconclusive units always re-run.
   `--force` re-proves everything, and a single named unit re-runs by default
   (`--cache` opts it back in). A commit changes every cargo unit's
   `candidate_sha256`, so the cache survives *edits* but not *commits*.
2. **Unit-level parallelism.** `--unit-jobs N` (default `min(4, cpus)`, 1 = old
   serial behaviour) runs whole units in a thread pool; a unit is never split. The
   heavy half is subprocess work and stages 1-4 are ~0.6 s per unit. The per-crate
   mutant slot queues were already global and lock-guarded, concurrent baseline
   probe builds share `target/verify_probe/<crate>` (cargo serialises it), and
   ledger writes go through a lock. Three crates ship cargo units (ow-sim, ow-casc,
   ow-tank), so at `--unit-jobs 4` up to 12 mutant builds run at once.
3. **Slots knob.** `--slots N` / `VERIFY_MUTANT_SLOTS` sets mutant build slots per
   crate (default 4). More slots = more concurrent builds and more disk; the
   measured 8 s -> 17 s contention at four slots is why the default did not move.

Naming several units (`cli.py fn/A fn/B fn/C`) runs them as one parallel batch; a
typo in a name is an error, not a silently ignored argument.

**Not measured on the operator's machine** (written on a 2-core box with no oracle
image): the real `all` wall time before/after, and the best `--slots`/`--unit-jobs`
for 12 cores. Measure with:

    python dev/verify_harness/cli.py casc --force   # one full re-run of the suite
    python dev/verify_harness/cli.py casc           # expect: all (cached), seconds
    python dev/queue.py --stale                     # expect: only stale rows listed
    python dev/verify_harness/cli.py <unit>         # then re-prove exactly those

What *is* proven on synthetic images (`test_cache_and_parallel.py`, 29 checks,
green): a replayed entry never re-executes a stage and does not touch the ledger;
an edited candidate, edited options, a non-verified verdict and `--force` all
re-run; eight concurrent units keep all eight verdicts; a CLI batch runs in
parallel, replays under `--cache` and re-proves under `--force`.
`test_cargo_mutant_builds.py` (needs cargo) builds the real ow-sim probe, builds
two mutants concurrently on two slots, and proves each binary carries its own
mutation. `test_harness_smoke.py` and `test_run_unit_e2e.py` had broken on the
image sha pin; they now register their digests via
`emu_oracle.allow_image_sha256` instead of monkeypatching the pin away, so
production still refuses any image but the pinned one. `HARNESS_VERSION` 6 -> 7.

## v8 (deleted) — the xtask gate's test pool

**2026-11-18: the whole stage is gone, not just the switches.** `--test-jobs`,
`--fail-fast`, `-p/--package`, `--skip`, `--fast`, the pool and the doc-test stage
were deleted; `cargo xtask verify` is one command with no arguments (~5 s warm),
and the integration suites left the gate for `cargo test --release --workspace
--tests` (~2 m 23 s). Two numbers survive because other pages quote them:
`index_find_real` alone ran **1154 s** (fixed below, not by the gate), and the
serial walk had made the gate ~30 minutes green.

## v8 — coverage-guided corpus growth, `autoCorpus`

The per-unit fixture cost was the long tail's bottleneck: 105 fixture modules,
15,078 lines, ~143 lines per unit, and ~800 named functions still without a unit.
About a third (flat buffers + scalars: hashes, memcmp, hex parsers, header
readers) never needed a *hand-written* corpus, only one that clears the same
gates. `options.autoCorpus` makes that the harness's job:

1. The base corpus is unchanged: the focused edge pool plus `iterations` seeded
   draws.
2. After the differential loop agrees on every channel, the runner measures the
   branch coverage of those runs (the same `BranchTracker`) and, while under the
   gate, compares more draws from the same deterministic `(seed, i)` sequence — 50
   per round, 1200 cases by default (`{"cap": N, "step": M}` overrides). Growth
   only ADDS compared cases through the same `_run_case` body: same channels, same
   undeclared-access accounting, same counterexample format, same three-divergence
   stop.
3. The mutation corpus gains the grown tail: the head's 48 cases stay pinned, and
   mutants are probed on `cases[:48] + cases[base:]`. Measured: a magic compare's
   `boundary ±1` mutants are killed at the grown case, not by the head.
4. The ledger records the realized corpus (`corpus_sha256`, `corpus_cases`) so an
   audit sees what was compared. It is a fingerprint, not a freshness input: the
   corpus is a deterministic function of what the ledger already binds, which is
   what keeps the fresh-verdict replay sound.

Unchanged: the five stages, every gate, the fixture path (a unit with an
`argFactory` never grows — `autoCorpus` + `argFactory` warns and ignores the
option), and every existing corpus (`autoCorpus` defaults off). `scaffold_unit.py`
templates now set it, so a new scaffold for a flat signature needs args and
returns, not a fixture.

**Not measured** (no oracle image on this machine): the growth cost on real units.
It is bounded by construction — at most `cap - iterations` extra oracle+candidate
calls at stage 3's per-case cost (~0.6 s per 364 cases for stages 1-4) — plus the
larger mutation corpus for grown units only.

Quality proof (`test_auto_corpus.py`, synthetic image): a one-branch function
whose taken edge needs draw 352 of seed 4241 (unique in [0, 1200), absent from the
300-draw base, re-derived from `gen.py`) grows 300 -> 400 cases across two rounds
and verifies with the `±1` mutants killed by the grown case; the same unit with
`{"cap": 320}` stops below the magic draw and is inconclusive at the coverage gate
with the 320-case corpus recorded; a forced re-run reproduces the identical corpus
digest; the replay serves the cached entry; toggling `autoCorpus` changes the
options digest so the stale entry re-runs. The pre-existing suites pass unchanged;
`test_cargo_mutant_builds.py` needs cargo and was not run. `HARNESS_VERSION`
7 -> 8.

## v8 — a stale "equivalent mutant" declaration fails the unit

A `knownEquivalentMutants` entry claims one mutation is *not* wrong, so it is
skipped. The claim is a line number, and a refactor moves lines: a declaration
naming nothing skips nothing, the equivalent mutant is probed again, survives, and
the kill rate falls — `fn/Salsa20Xor` fell from 100% to 70% and below its 75%
gate, and eight other units sat at 75-83% unnoticed. Silent the other way too: a
stale declaration that still names a line, but the wrong statement on it,
suppresses a mutant that should have been killed.

1. **The guard.** Stage 5 scans every mutation site the entry function has
   (`MUTATION_SITE_SCAN`, 4096) and compares it with the declarations; one naming
   no live site fails the unit with `inconclusive` and a note naming the stale
   entries, rather than verifying against a weaker mutant set. One scan per unit,
   no extra build or oracle call.
2. **A finer key.** The mutator records each mutant's *mutated* text and a
   declaration may carry it: one line can hold two mutants of the same kind (a
   decimal and a hex constant each get a boundary shift), and kind+line could not
   tell them apart. `fn/BuildMoverPhysicsCommand` needed it — three equivalent and
   two non-equivalent mutants on one line.
3. **The ledger binds the declarations** (kind, line, mutated text — not the
   rationale). Changing what the mutation stage skips invalidates the verdict;
   re-wording why does not.

A tier-1 C unit's candidate is a *generated* decompile
(`dev/decompiles/<Name>_<addr>.c`), so regenerating it moves its lines and the
unit stops with the guard's note until the declaration is re-pointed. Proof:
`test_harness_smoke.py` shows two same-line boundary mutants are separable by
their mutated text and that a declaration without the text still covers both;
`test_run_unit_e2e.py` runs the ladder on a unit whose declaration names a line
the candidate lacks and expects the inconclusive verdict and the note.

## v6 — one build for a unit's mutants, and cached install reads

### The mutation stage: one crate build per unit

Each mutant used to be a full crate rebuild — 4.4 s warm, a dozen per unit, ~80%
of the harness's wall time (~35 minutes for 107 units). Now every mutant is an
**arm** of one dispatch inside the function under test (`batch.py`):

```rust
match __ow_mutant_index() {
    0 => { <mutant 0's body> }
    1 => { <mutant 1's body> }
    _ => { <the original body> }
}
```

The arms are the original interior with the mutation applied, so a mutant is
byte-for-byte what it was when built alone; the harness picks the arm with
`OW_MUTANT_INDEX`. Three things keep it honest: the **default arm is the original
body**, and the batch binary (no index set) is compared against the baseline
candidate before the batch is trusted, with a mismatch falling back to one build
per mutant; a **compiler error is attributed to its arm** (the error names the
line, the line names the arm, the arm is dropped and the batch rebuilt; the
compiler catching a mutant is a kill), and an unattributable error falls back; and
the **verdicts are unchanged** — all 111 ledger entries agree on status, killed
count and total. Ten of the slowest units on the same corpus: **324 s without the
batch, 85 s with it** (3.8x); a full forced re-prove of 107 units ~35 minutes ->
**542 s**; `fn/OrthonormalizeCameraBasis-cargo` 23.2 -> 6.6 s,
`fn/BuildMoverPhysicsCommand` 17.2 -> 5.8 s, `fn/Md5Final` 17.0 -> 7.5 s.

Two shapes the first version got wrong, both found by stage timings: the dispatch
helper is a free function and belongs at module scope (a nested function under
test silently fell back), and a mutation on the *signature* cannot be an arm
(dropping it cost four units a kill), so such a mutation is built on its own.
`VERIFY_NO_BATCH=1` turns the batch off — the escape hatch for a crate whose build
refuses the generated dispatch, and the way to A/B the paths. Every stage now
prints its own wall time. Proof: `test_batch.py` builds a tiny crate whose
function has two swappable operators and checks the binary answers 43 with no
index set, 11 with the `*` arm and 41 with the `+` arm.

### The install-reading suites: two caches in the shipped reader

Seven install-reading suites were 2218 s of 2246 s of test time. Both hot spots
were in `ow-casc`, and both were the same mistake: a value that is a pure function
of the install rebuilt on every call.

| what | before | after |
|---|---:|---:|
| the segment's byte form, rebuilt per `key_state` call (`index_find_real`) | 1154 s | 1.5 s |
| the encoding manifest's espec index, rebuilt per asset open (`effect_real`) | 213 s | 4.0 s |

`SegmentEntries::key_state` rebuilt the whole 18-byte-per-entry buffer on every
call, so resolving 1.1M keys copied tens of gigabytes; the bytes are a pure
function of the entries and the page table (the client keeps its parsed entries in
memory for the same reason), so they are built once. `Store::open_ckey` re-parsed
the decoded encoding manifest per asset open, and its expensive half is the espec
string index (one u64 per byte of a 100 MB manifest), now built with the manifest
(`EncodingFile::parse_with_index` + `encoding::espec_index_of`).

| suite | before | after |
|---|---:|---:|
| `ow-casc` `index_find_real` | 1154 s | 1.5 s |
| `ow-scene` `skin_pose_gate` | 428 s | 4.4 s |
| `ow-tank` `effect_real` | 213 s | 4.0 s |
| `ow-scene` `practice_launch` | 186 s | 5.2 s |
| `ow-scene` `hero_draws` | 159 s | 2.8 s |
| `ow-tank` `hero_pick_real` | 152 s | 2.8 s |
| `ow-tank` `brush_real` | 134 s | 2.7 s |

Both changes are behaviour-preserving, and the differential harness covers the
changed code (`fn/DynamicIndexFindEntry`, `fn/DynamicIndexResolveRange`,
`fn/EncodingFindCKey`, `fn/EncodingEspecStringIndex`).

## 2026-11-20 — the batch build was never used (fixed)

`batch.py` was generated for every unit and then **discarded for every unit**:
`_batch_matches_baseline` unpacked the corpus as `for args, o in ...`, while
`run_unit` stores `(args, result, first_step)` triples. The unpack raised
`ValueError`, `except Exception: return False` swallowed it, and the stage fell
back to one build per mutant — reported as "batch build does not reproduce the
baseline", which blamed the batch instead of the unpack. Fixed by unpacking by
position and printing a raised exception instead of swallowing it:
`fn/BitScan` 25.4 -> 6.3 s, `fn/TexturePayloadGuid` 49.0 -> 12.0 s (12 mutants
each). The verdicts did not move.

**Still open:** the `ow-casc` probe's batch build returns no binary at all
(`_build_batch` -> `exe=None`), so those units keep paying one build per mutant
(`fn/CdnIndexPageChecksums`: 18 s, 15.4 s of it mutation). And a unit's digest
still covers the **whole** probe file, so adding one probe entry invalidates every
unit of that crate — a per-entry digest would make it a cache replay.
