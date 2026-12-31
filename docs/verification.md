# The verification standard

How any unit is checked, cheapest sufficient step first. Tier names, evidence
classes and the proof instruments are defined in
[`provenance.md`](provenance.md); this page is the operating loop and the
anti-redo rule. It applies to clients, formats, systems — anything with a
checkable claim.

## The ladder

One step is taken, never more: the cheapest one that actually proves what the
claim says. A cheaper step never claims more than it proves.

| step | verifies claims of | instrument | cost | ledger status |
|---|---|---|---|---|
| 0 — no claim | units with no fidelity claim | — | free | `no-claim` |
| 1 — already proven | units pinned by the harness ledger | `dev/verify_harness/ledger.json`, `proofs.json` | free (re-run the suite) | `harness` |
| 2 — already checked | anything with a row | the unit ledger | free | skip unless the source changed after the row's date |
| 3 — cross-read | any claim citing a client **function entry** | flood `fnread.py` on the cited address, compare semantics; run the **existing** install tests (check the fixtures census, case counts, decode counts all match recorded values) | minutes, per swarm workstream | `match` / `mismatch` |
| 4 — raw bytes / one-shot decompile | claims on gap code (`.pdata`-gap leaves, mid-body sites) or on data files not indebted to any function | decode the image bytes (tiny leaves), or one decompiler shot at the site; for a data file claim, just hash it against the repo copy | minutes | `match` / `mismatch` |
| 5 — harness unit | op-identical arithmetic, "feel" code where ULP-exact floats or order matter, **only where we must be correct and a read cannot prove it** | `dev/verify_harness/` (emulator ladder, mutants) | cheap to *run*, expensive to *author* — this is the only expensive step in the standard, reserved for the units that need it; out of 119k client functions, only a handful qualify per crate | `verified` |
| 6 — stays open | runtime-object chains (mutex/allocator/vtable provenance), unshipped or unreadable data, anything with no ground truth | honesty | free — never force these through a lower step | `open` |

A unit moves to step 6 only after 3 and 4 cannot reach it; it is never placed
there to save effort. See [`not-1-to-1.md`](not-1-to-1.md) for the gap ledger.

## Making it cheap — the rules

- **Harness only where correctness must be proven**: op-identical arithmetic
  (movement, collision, camera) — not formats, registries or parsers. 119k
  client functions cannot afford harness units left and right; the tier table
  in provenance.md already decides which units qualify. A new unit starts
  only when a cheaper step cannot prove what the claim says.
- **Gap code and small leaves don't break the rule** (`0x142524e12` alloc
  sites, dir-scan leaves): read the containing entry or decode gap bytes
  before considering any tooling. A new harness unit is the exception,
  not the workflow.
- **No new fixtures for read-checks**: flood (`E:\overwatch-research\work\flood`)
  has every open question closed; use `scripts/fnread.py`, `SYNTHESIS.md`/`CODE_MAP.md`
  (corrections) and the existing test suite.
- **Self-check, not placebo**: every check runs one real instance of the thing
  it claims to check — a flood quote is a read, a red/green test is a check; a
  check only counts if its inputs came from the install or the cited address.

## Keeping track — the anti-redo rule

Per-unit state lives in a unit ledger (`dev/data/casc_units.csv` for
`ow-casc`; one ledger per crate when other crates need it), one row per claim:

```text
module,unit,client_addr,status,evidence,date
```

- `status` ∈ `match | mismatch | unread | no-claim | harness`.
- A row is only written **with evidence a reader can re-run** (flood quote,
  test name, decoded bytes) — prose verdicts are not evidence.
- A `match`/`harness` row is truth until the source file changes after its
  date; then re-check, don't re-argue.

Swarm work follows the same rule: each worker owns its module's rows, appends
only, and a single consolidation pass writes mismatches into
[`not-1-to-1.md`](not-1-to-1.md) so the state owner
([`systems-coverage.md`](systems-coverage.md)) never has two writers at once.

## What a standard check is not

- Not a proof of op-identical arithmetic — only step 5 is; a read-match
  outranks nothing there.
- Not a substitute for ground truth — `open` is a verdict, not a failure;
  nothing is forced through a cheaper step to look done.
- Not a rerun — anything already in `ledger.json`/`proofs.json` or a unit
  ledger stays done until the source, or the claim, changes.
