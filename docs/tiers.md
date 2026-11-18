# Proof tiers: what "done" means for a function

Rule 1 already says the proof is *"bit-exact for state, exact for values,
first-divergence for a trace"*. It never said which instrument produces that
proof, and the gate quietly narrowed it to one: an x86 emulator. That is right
for the functions the player feels and wrong for the rest, and the difference is
the whole schedule.

This page defines the three tiers, the instrument each one uses, and what
"done" is called. `docs/port-playbook.md` gives the procedure per tier.

## The tiers

| tier | the question the function answers | instrument | done is called |
|---|---|---|---|
| **A - feel** | *does the player feel it?* movement, camera, collision, weapon mechanics, ability state machines, mover state evaluation | the emulator ladder (`dev/verify_harness`): the client's own bytes against the port, same inputs, every channel compared | `verified` |
| **B - translation** | *does the same bytes produce the same result?* format decoding, registry lookup, table construction, asset dispatch | **the install's own data**: the port and the client's rule are applied to the real assets, and the outputs are compared as digests (or field for field) | `proved` |
| **C - structure** | *does the same event produce the same state?* the frame loop and the object's **runtime provenance** - which class an instance is, when it is created, which sequence the renderer issues | a recorded run: the client's trace and the port's trace, compared to the **first divergence** | `linked` |

Tier A is what this project has been doing for 115 verified units (120 units
exist; the rest are `divergent`, `inconclusive` or `invalid`). Tier B is most of
`ow-tank`, already read and already exercised on the install, previously written
down as "no harness unit". Tier C is the 1,769 vtable clusters plus the 2,276
"no index entry" ones that resolve to a vtable - the emulator cannot reach them
at all, so no amount of fixture work makes them tier A.

## How a function gets its tier

Mechanical, by the system it belongs to (`triage.systems` in the corpus DB), not
by preference. Nothing is stored: `python dev/queue.py --assign-tiers` *derives
and prints* the table below, so the doc and the tool cannot drift apart - if you
change the rule, change it in `dev/queue.py` and this block together.

- **A**: `mover`, `camera`, `collision`, `weapon`, `ability`, `hero`, `input`,
  `physics`, `statescript`, `domino`.
- **B**: any system whose product is *data* - `asset`, `casc`, `stu`, `bank`,
  `map`, `effect`, `sound`, `texture`, `anim`, `registry`, `locale`, `model`,
  `material`, `chunk`.
- **C**: `frame`, `world`, `entity`, `render`, `net`, `engine`, and anything
  already screened as blocked only by a vtable or an import into the engine's
  own object model.

A function with no system tag takes the tier of the crate whose unit or proof
cites it (`ow-sim`/`ow-engine` A, `ow-tank`/`ow-casc`/`ow-stu` B,
`ow-client`/`ow-scene`/`ow-render` C). Failing that it stays `unclassified`,
and **unclassified is never counted as done** - that default is what keeps a
crate-less control unit from promoting data code to the emulator tier.

## What each tier promises, and what it does not

**A - verified.** The client's bytes and the port execute the same inputs and
agree on every channel, both edges of every reachable branch, and injected
mutants are killed. A tier-B proof never credits a tier-A function: a data test
that happens to walk through a camera formula does not prove the camera. This is
the only tier that proves *operation-by-operation*
equality. Cost: minutes per unit, so it is reserved for what the player feels.

**B - proved.** The port and the client agree on **the client's real data**: the
install's own assets, all of them, with the outputs compared. The claim is exact
for values and complete over the corpus, not a sample. It does *not* claim
operation equality - a table-built value and a written constant prove identical
here. That is the honest trade: format code is a translator, and a translator is
judged by its output.

A tier-B proof must be **exhaustive over what ships**, not over a fixture:
`bank_real` opens all 1,045 readable banks, `mapchunk_kinds_real` walks all
9,076 light chunks. A tier-B proof that samples is not a proof, it is a smoke test, and
the file must say which it is.

**A vtable dispatch is not tier C.** `call [rax+0x30]` needs the *object*, not a
capture: a fixture that supplies an instance whose first qword is a real table
from `.rdata` lets the emulator execute the dispatch into real client code, and
the unit is then proved like any other - bit-exact, tier A. What tier C owns is
the instance's **provenance**: which class it is and what created it, which no
fixture can invent. Measured 2026-11-20: at the image's own pointer frame
(`0x140000000`) `0x142dfc8e0` (`mov rax,[rcx]; call [rax+0x10]; ...`) runs and
returns; at the harness's current `v2b` frame it faults on the slot's pointer.

**C - linked.** The port and the client agree on state up to the first
divergence of a recorded run. The recording is the evidence, and it lives
outside the repo (the operator's own capture). What C gives up is exhaustive
per-function equality; what it keeps is that any behavioural difference shows up
at a known event with a known cause.

## The gate and the loop

Three commands, three jobs. Before this page existed, they were one command and
it took an hour. A unit is proved on its own - never in a batch, never by a sweep
- because its verdict binds its own address and sources and nothing else.

```sh
python dev/verify_harness/cli.py fn/<Name>   # the unit you touched, recorded
python dev/queue.py             # progress per tier, and what to do next
python dev/queue.py --stale     # is any verdict out of date, and why (runs nothing)
```

There is no run-all. `cli.py all` refuses and exits 2 by operator decision
(2026-11-20): re-proving every unit costs the unit count instead of the change,
and one shared probe file was enough to turn it into 129 re-verifications.
Freshness is a digest question, not a breadth one - a verdict is bound to the
oracle bytes, the candidate artifact, the options, the surfaces, the harness
version and the unit's declared equivalent mutants, and `--stale` asks exactly
that per unit. A change to the verifier's *judgement* is `HARNESS_VERSION` in
`dev/verify_harness/ledger.py`; bumping it makes every entry stale visibly.

`cargo xtask verify` is still the pre-commit gate - fmt, clippy, the doc
checks and the library tests (5 s warm). It runs neither the ladder nor the
install-reading integration suites, which are `cargo test --release
--workspace --tests`.

### Measured, 2026-11-20

```text
python dev/verify_harness/cli.py --cache fn/QuatMul   0.3 s  (a replay: digests match, no stage ran)
python dev/verify_harness/cli.py fn/QuatMul           6-13 s  (a named unit re-proves, by design)
cargo xtask verify                                     5 s   warm, one command
python dev/queue.py --stale                   3 s   150 declared, 0 stale,
                                                    6 open (not verified)
python dev/queue.py                     the progress table, per tier
                                        tier C 0 (no recorded run yet)
                                        115,927 image roots carry no system tag
```

`--dry-run` is the number that matters for a change: it is the whole plan, in
seconds, and it never proves anything.

Two honest notes on those numbers. Tier B counts **only proof-declared
functions** (`//! proof-covers:`): 14 of the 40 proofs are green but declare
nothing, because they assert install layout rather than a client function; and a
proof that finds no install records `skipped-no-install`, never `passed`. The
per-tier totals are whatever `python dev/queue.py` prints - that table, not this
sentence, is the number.

## Why this is not a loosening

Rule 1 needs the client's own expression to be **read**, and the result to be
**proved identical**. Both hold at every tier: the tiers differ in the
*instrument* and in the *scope of the claim*, never in whether the code was read
or in whether the result was tested. A function with no read expression is open
at every tier.

What the tiers fix is a scheduling error: treating a codec like a camera makes
the camera take a week, and treating a camera like a codec ships a game that
feels wrong. `docs/provenance.md` still defines the evidence classes; a tier
says which class the work in front of you must reach.
