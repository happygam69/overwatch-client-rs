# Contributing

This is a clean-room gameplay reconstruction: every claim about the client is
written down with its evidence, and one command decides whether a change is done.
Start with [`docs/README.md`](docs/README.md) for the docs map; the rules below
are the working contract for human contributors and tooling alike.

## The gate

```sh
cargo xtask verify                        # the gate: ~5 s warm
cargo test --release --workspace --tests  # the integration suites: not the gate
```

One command, no flags: fmt, the four doc checks, clippy (`-D warnings`, every
target) and the library tests. The **integration suites are not in it** — they
read the install and take ~2 m 23 s — so they are run on their own when a
data-reading change needs them; clippy compiles them either way, so a broken test
target still fails the gate. A change is done when the gate passes **and** the
docs that describe it are updated in the same commit. A suite the gate did not run
has not been run: say which you ran. CI runs the same command on a runner with no
install.

## What this repository will never contain

No Blizzard content: no art, models, sounds, maps, textures, locale data,
extracted tables or decompiled code. Only original Rust source, Python
analysis tools and documentation. The `.gitignore` is a **whitelist**:
everything is ignored by default and tracked files are re-included by name, so
a new tracked file needs a matching `!` line there. Do not convert it to a
normal ignore list.

## How to work here

- **1 to 1 or not at all.** A gameplay feature is implemented only when the
  client's own code or value has been read from `Overwatch.exe` and a test
  proves the result identical. If it is not read, it is open.
- **No new deviations.** Existing `FIT-*` code is legacy debt listed in
  `docs/deviations.md`; `cargo xtask deviation-check` fails on a new id.
- **Behaviour questions go to the decompiler, data questions to the files.**
  `docs/provenance.md` defines the evidence classes (*read*, *install*,
  *verified*, *open*). Write current-image addresses; never paste disassembly
  or decompiled code into the repo.
- **Log, don't look.** Instrument, then verify from numbers. There is no
  client eye-check until the CASC/map oracle passes.
- **Tell the reviewer how to test.** "Done" without a test procedure is not
  done — name the exact command and what it should show.

## Where the work queue lives

The next thing to work on is `python dev/queue.py --next`; the derived progress
table is `python dev/queue.py`. `docs/open-questions.md` is the record — one line
per open question with its next anchor — `docs/systems-coverage.md` owns the
per-system state, and this file is the loop a session runs.

## Files every change keeps updated

- `docs/archive/modlog-YYYY-MM.md` — one short entry per milestone, not a diary.
- `docs/open-questions.md` — close or re-point entries your change settles.
- `docs/formats/<system>.md` — the findings, addresses and evidence class.
- `docs/tools.md` — the one tool list; its generated tables come from the
  tools' own headers (`python dev/make_index.py`), and the gate fails when
  they are stale.

## Asking questions

Open an issue and name the system you are looking at. If you can, quote the
doc row you are working from, so the answer can point at the exact evidence
instead of restating it.

## Licence

MIT or Apache-2.0, at your option. That covers this code only — not the game,
its data, or anything either of them produces.
