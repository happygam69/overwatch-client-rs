# Entity status protocol

Protocol for the stable-ID entity ledger that connects the historical-record
inventory in `overwatch-research` to this repository. The inventory is
address-sorted discovery data; this ledger is the per-entity status and
evidence-pointer layer over it.

```text
overwatch-research/work/flood/inventory.jsonl   (stable entity ID INV-NNNN)
  -> dev/entity_status.jsonl                    (one row per entity)
       implementation_refs, integration_refs, verification_refs,
       visual_observations, known_gaps, blockers
  dev/entity_status.py                          (generator/validator/updater)
  dev/verify_harness/ledger.json + proofs.json  (verification sources)
  docs/entity-status-protocol.md                (this page)
```

## Stable IDs and joins

- `id` (`INV-NNNN`) is copied from the inventory and is the primary key.
  Never renumber or regenerate it; the ID is assigned by the research
  inventory and survives metadata changes.
- On `--write`, `name`, `kind`, `parent` (string or `null`) and
  `address_span` (`{start, end}`) are mirrored from the inventory row for
  the same ID. Local edits to mirrored metadata are overwritten.
- An entity's top-level `address_span` is never an attribution edge: merged
  spans overlap broadly (`INV-0010` covers `0x140041180`-`0x143aaa650` and is
  cross-cutting). Joins use only:
  - a unique address mention in the entity's own inventory text;
  - a bounded occurrence span (<= `0x40000` bytes) with corroboration;
  - an explicit manual link.
- Every join and cross-reference uses `INV-NNNN`. The inventory is read-only
  input; this ledger never edits it.

## Row schema

`dev/entity_status.jsonl` is one JSON object per line, sorted numerically by
`id`, UTF-8, LF. The inventory is address-sorted; rows are id-sorted.

Key order (stable):

| # | key | value |
|---|---|---|
| 1 | `id` | `INV-NNNN`, from the inventory |
| 2 | `name` | inventory name |
| 3 | `kind` | inventory kind |
| 4 | `parent` | inventory parent name or `null` |
| 5 | `address_span` | `{start, end}` mirrored from the inventory |
| 6 | `status` | entity status vocabulary |
| 7 | `implementation_refs` | array of implementation refs |
| 8 | `integration_refs` | array of integration refs |
| 9 | `verification_refs` | array of verification refs |
| 10 | `visual_observations` | array of visual observations |
| 11 | `known_gaps` | array of `{source, summary}` |
| 12 | `blockers` | array of `{source, summary}` |

Empty arrays are honest: a row with no evidence says so instead of borrowing
a neighbour's.

## Reference shapes

### implementation_refs

`{path, symbol?, address?, method, confidence}`

- `path`: repo-relative Rust source under `crates/<crate>/src/**.rs`,
  excluding `src/bin/`, tests and examples.
- `symbol?`: optional Rust symbol.
- `address?`: optional current-image address (`0x140000000 + RVA`).
- `method`: `address-mention | function-name | occurrence-span | manual`.
- `confidence`: `exact | corroborated | manual`.

Implementation refs derive from cited addresses and
`docs/function-names.csv` names; manual entries use `method: "manual"` and
`confidence: "manual"`.

### integration_refs

`{path, symbol, wires?, method, confidence}`

Wiring that attaches a linked implementation file to the rest of the tree.
An auto `module-declaration` entry records the parent module line that wires
it (for example `pub mod clip;` for a linked `ow-tank` clip module); manual
entries cover callers and viewer wiring.

### verification_refs

`{kind, id, status, source, method, confidence, address?}`

`kind` is one of `ledger | proof | unit_ledger | manual`:

| kind | `id` | recorded `status` | `source` |
|---|---|---|---|
| `ledger` | a `unit_id` in the harness ledger | `verified`, `inconclusive`, `divergent`, `invalid` | `dev/verify_harness/ledger.json` |
| `proof` | key `<crate>/<tag>` | `passed` | `dev/verify_harness/proofs.json` |
| `unit_ledger` | a row of a unit-ledger CSV | `match`, `harness`, `mismatch`, `unread`, `no-claim`, `done` | `dev/data/casc_units.csv` or `dev/data/render_units.csv` |
| `manual` | caller-chosen stable key | caller-recorded | evidence path or doc |

- A `proof` key maps to `crates/<crate>/tests/<tag>.rs` (for example
  `ow-casc/blte_real` -> `crates/ow-casc/tests/blte_real.rs`). Its addresses
  come from the `proof-covers:` lines only; a test without that marker does
  not auto-link. At most one ref is recorded per (entity, proof), preferring
  `address-mention` then the lowest address.
- `ledger` refs only join units with a matching root descriptor in
  `dev/verify_harness/units/fn-*.json`; its v2b address converts to the
  client frame, or `address.exe` is used directly.
- `unit_ledger` `id` is `<module>/<unit>` from the CSV row.
- `address?` is the optional client address joining the verification record
  to the entity.

Statuses are **recorded**, not freshness claims:

- Ledger verdicts are digest-bound; editing the oracle, candidate, options,
  surfaces, harness version or declared equivalent mutants makes an entry
  stale. Check with `python dev/queue.py --stale` or
  `python dev/verify_harness/cli.py fn/<Unit>` to re-prove one.
- `proofs.json` is a snapshot of a recorded test run.
- `match`/`harness` unit-ledger CSV rows are truth until the source file
  changes after the row's date (the anti-redo rule in `docs/verification.md`);
  `mismatch`, `unread`, `no-claim` and `done` are not truth claims.
- CSV parsing caveat: some rows contain unquoted commas, and `client_addr`
  can be a range; the join uses the range's start address.

### visual_observations

`{artifact, scope, shows, producer?, command?}`

- `artifact`: repo-relative path of an existing file.
- `scope`: what the artifact proves — viewer-only presentation,
  synthetic-sink, or structural-check. Never a client pixel-identity claim.
- `shows`: what the reader should see in it.
- `producer?`, `command?`: optional producing tool and reproduction command.

Existing artifacts and their scope:

| artifact | what it shows / scope |
|---|---|
| `shots/hero_closeup.png`, `shots/map_default.png`, `shots/map_high.png`, `shots/ow-viewer-demo.gif` | viewer-only presentation |
| `shots/desktop_hero.png` | viewer window with desktop chrome; viewer-only presentation |
| `shots/old_range_preview.png` | placeholder; not evidence |
| `crates/ow-render/examples/d3d11_frame.rs` | synthetic seven-pixel D3D11 sink check; synthetic-sink, not a client render |

Client capture is impossible and there is no image oracle.
`python dev/viewer_capture.py check` only rejects blank or tiny frames; it
proves neither identity nor fidelity.

### known_gaps and blockers

`{source, summary}` each.

Auto-seeded `known_gaps` come only from inventory-level facts:
`confidence == "inference"` and malformed `address_span`. Everything else is
recorded manually and only when concrete evidence applies. Do not broadcast
system-level gaps from `docs/open-questions.md`, `docs/not-1-to-1.md`,
`docs/systems-coverage.md` or `docs/formats/renderer.md` across unrelated
entities; those docs remain the authority, so cite the relevant page in
`source` and summarize only what applies to the entity.

## Derivation rules

Each `--write` rebuilds the ledger from current inputs:

1. Join inventory rows on `INV-NNNN` and mirror metadata.
2. Implementation refs from cited addresses and `docs/function-names.csv`:
   - a unique address mention in the entity's own text ->
     `method: "address-mention"`, `confidence: "exact"`;
   - otherwise an occurrence span <= `0x40000` bytes, expanded with wildcards:
     entities with more than 30 occurrences are cross-cutting and do not
     supply spans; candidates are scored with CamelCase/underscore-split
     tokens over the entity's name + aliases only (generic architecture words
     and address literals ignored). Every span link needs a unique top score
     of at least two distinctive shared tokens (whether one candidate or
     many). A tie is resolved only by preferring the descendant over the
     ancestor; any remaining tie is dropped. Accepted links are
     `method: "occurrence-span"`, `confidence: "corroborated"`;
   - for implementation files the evidence text is the crate/module stem plus
     the citation line context (with the preceding comment line), so the link
     is corroborated by what the code says at that address;
   - when a `docs/function-names.csv` name of at least 5 characters, containing
     an uppercase letter and not a generic libc name, occurs as an identifier
     in the file and its address is not already linked ->
     `method: "function-name"` (evidence is the stem, the name and the lines
     citing it; confidence is the link rule's);
   - plain entity-span containment is never used.
3. Integration refs from module declarations wiring a linked implementation
   file (for example the `pub mod clip;` line).
4. Verification refs by joining unit, proof and CSV client addresses plus
   evidence tokens under the same link rule.
5. Automatic status: `mapped` if any implementation, integration,
   verification or visual ref exists, else `unmapped`.
6. Manual refs carry `method`/`confidence` `manual` and survive `--write`;
   auto refs are recomputed. `visual_observations`, `blockers`, non-inventory
   `known_gaps` and manual statuses survive too.

## Status vocabulary and lifecycle

| status | set by | meaning |
|---|---|---|
| `unmapped` | auto | no implementation, integration, verification or visual ref |
| `mapped` | auto | at least one such ref exists |
| `in_progress` | manual | work started in the porting loop |
| `ported` | manual | implementation recorded |
| `verified` | manual | verification recorded in a source |
| `blocked` | manual | a blocker with evidence is recorded |

Auto states follow the refs; manual states survive a rebuild.

The ledger prepares this porting loop and does not implement or claim a port
by itself:

1. Pick a visually impactful entity (`--show`, `--find` or the summary).
2. `python dev/entity_status.py --set-status INV-NNNN in_progress`.
3. Add refs: `--add-ref` for manual links; `--write` for recomputed auto refs.
4. Verify only where needed, at the cheapest sufficient step in
   `docs/verification.md`.
5. Add a `visual_observations` entry whose `shows` says what should look
   different, with a viewer-only or synthetic scope.
6. On failure, record a `known_gaps` or `blockers` entry with a concrete
   `source`; do not leave an unsubstantiated status.
7. Loop Verification -> Fix.
8. Set `ported` or `verified`; when the gap cannot close, set `blocked`.

## CLI

All commands run from the repository root. Inventory path defaults to
`$OW_FLOOD_INVENTORY`, else
`E:/overwatch-research/work/flood/inventory.jsonl`.

| command | what it does |
|---|---|
| `python dev/entity_status.py` | print the summary |
| `python dev/entity_status.py --write [--inventory PATH]` | rebuild `dev/entity_status.jsonl` (recompute auto refs, preserve manual data) |
| `python dev/entity_status.py --check [--inventory PATH]` | validate schema, key order, numeric id order, ids, kind and metadata against the inventory when reachable, duplicate-free refs, method/confidence pairing, cited paths, and that ledger/proof refs resolve with a status matching their source vocabulary; `unmapped`/`mapped` must agree with the refs; manual `ported`/`verified`/`blocked` rows must carry an implementation/verification/blocker entry respectively; visual observations need `scope` and `shows`; nonzero exit on errors |
| `python dev/entity_status.py --show ID` | print one row |
| `python dev/entity_status.py --find REGEX` | print rows whose id or name matches a regex |
| `python dev/entity_status.py --set-status ID STATUS` | set a manual status (`in_progress`, `ported`, `verified` or `blocked`) |
| `python dev/entity_status.py --add-ref ID BUCKET JSON` | append a manual object to `BUCKET` (ref buckets force `method`/`confidence` `manual`); promotes `unmapped` -> `mapped` only for `implementation_refs`, `integration_refs`, `verification_refs` or `visual_observations` (not `known_gaps`/`blockers`) |

`BUCKET` is one of `implementation_refs`, `integration_refs`,
`verification_refs`, `visual_observations`, `known_gaps` or `blockers`.

The first docstring line of `dev/entity_status.py` is the summary indexed
into `docs/tools.md` by `python dev/make_index.py`; run that after changing
the script's header.

## Evidence rules and anti-redo

- Every implementation, integration, verification `source`, `wires` and
  visual `artifact` path must exist; `--check` fails on a dangling one
  (gap/blocker `source` is free text and is not path-checked).
- Verification truth stays in `dev/verify_harness/ledger.json`,
  `dev/verify_harness/proofs.json` and the unit-ledger CSVs. This ledger
  holds pointers, not duplicate proof claims.
- Never fabricate a link or a status. Empty arrays are honest.
- A recorded ledger status is not a freshness claim; check digest binding
  with `python dev/queue.py --stale` before relying on it.
- Adding a verification ref implies no new harness unit. A new harness unit
  follows `docs/verification.md` step 5 only when no cheaper step can prove
  the claim.
- `docs/provenance.md` (evidence classes), `docs/verification.md` (ladder and
  anti-redo), `docs/systems-coverage.md` (system state) and
  `docs/not-1-to-1.md` (gap ledger) remain the authority over this pointer
  ledger.
