# overwatch-client-rs

A clean-room Rust reimplementation of the Overwatch client's gameplay: movement,
combat, the view model and the camera. It reads data from the operator's
installation and behaviour from the complete current-build `Overwatch.exe` image,
and nothing from the game ships here.

**The rule: 1 to 1 or not at all.** A gameplay feature is implemented only when
the client's own code or value has been read and the Rust result is proven
identical. There is no "close enough". If the client's expression has not been
read, the feature is open and is not implemented. What is not 1 to 1 yet is in
[`docs/not-1-to-1.md`](docs/not-1-to-1.md); legacy markers are a removal list in
[`docs/deviations.md`](docs/deviations.md).

**No Blizzard content is committed.** No art, models, sounds, maps, textures,
locale data, extracted tables or decompiled code — only original Rust source,
Python analysis tools and documentation. The tools open the installed game
read-only. See [CREDITS.md](CREDITS.md).

## Quick start

```sh
export OW_INSTALL='E:\Overwatch'           # the folder with .build.info
cargo xtask verify                         # the gate: fmt, doc checks, clippy, lib tests
cargo test --release --workspace --tests   # the install-reading suites, on their own
```

This tree has no launchable client: the `ow-client` viewer was removed. The
read and verified code lives in the libraries, and the install-reading suites
need a local Overwatch install. The toolchain is pinned by
`rust-toolchain.toml`. [`docs/img/range.png`](docs/img/range.png) is a render
from the retired viewer.

## What works

Proof is graded by tier, and the tier decides the instrument and the word for
"done" ([`docs/provenance.md`](docs/provenance.md)): **A — feel**, the emulator
ladder, done is `verified`; **B — translation**, exact over the install's own
data, done is `proved`; **C — structure**, a recorded run compared to the first
divergence, done is `linked`.

The per-system ledger — the one owner of what is read, verified and open — is
[`docs/systems-coverage.md`](docs/systems-coverage.md); the gaps are
[`docs/not-1-to-1.md`](docs/not-1-to-1.md); the queue is
[`docs/open-questions.md`](docs/open-questions.md) plus
`python dev/queue.py --next`.

## Where to go next

[CONTRIBUTING.md](CONTRIBUTING.md) is the working contract; the docs map is
[`docs/README.md`](docs/README.md) — one table, every page's job.

## Sources

- **Behaviour** comes from one place: the complete `Overwatch.exe` Ghidra image
  (base `0x140000000`, every `.text` page, the install's plaintext `.pdata`).
  Findings are recorded as an address and a conclusion, never as disassembly.
  [`docs/ghidra-project.md`](docs/ghidra-project.md) is the entry point;
  [`docs/ghidra-image-audit.md`](docs/ghidra-image-audit.md) states how far the
  analysis is trusted.
- **Data** comes from the operator's installation: formats, registries, geometry,
  values. Findings live in [`docs/formats/`](docs/formats/) and are checked by
  tests that read the install.
- Only the current image and the operator's installation are sources.

## Running it

```sh
export OW_INSTALL='E:\Overwatch'                        # folder with .build.info
export OW_OWLIB='path/to/OWLib'                         # STU class names; hero-select tests need it
export OW_TACTLIB='path/to/TACTLib'                     # older-build manifest key tables
export OW_SUPPORT_KEYRING='path/to/Overwatch.keyring'   # optional

cargo xtask verify                                      # the gate: fmt, 4 doc checks, clippy, lib tests (~5 s warm)
cargo test --release --workspace --tests                # the install-reading suites, on their own

cargo run -p ow-render --example d3d11_smoke             # D1–D5 smoke: views, step log, resize
cargo run -p ow-tank --bin look -- --why 0x0790000000000688  # the practice header
```

`--chunks` is an explicit chunk diagnostic; it is not the default and a chunk
list is not a map. Data probes are listed in
[`docs/tools.md`](docs/tools.md), which also owns the gate's full description:

```sh
cargo run -p ow-tank --example blendset_probe -- 3    # FP items, clips, slots, tree
cargo run -p ow-tank --bin look -- --help             # asset/material probe
cargo run -p ow-tank --bin anim -- --help             # clip probe
```

## Layout

```text
crates/ow-casc   container: build info, config, keyring, buckets, page cache, BLTE, encoding, root
crates/ow-stu    structured data, typed STU reads, class registry
crates/ow-tank   game semantics: GUIDs, manifests, entities, weapons, graphs, animation, maps
crates/ow-scene  map geometry from the resolver's chunks and the models they place
crates/ow-render native D3D11 backend, stages D1-D5, engine batch records
crates/ow-sim    verified mover ramp/command, jump/air, the per-frame velocity law, the swept
                 collision query, the wish fan solver, Domino body and camera arithmetic
crates/xtask     the project's own commands; `cargo xtask verify` is the gate
docs/            findings, plans, the queue and the archive
dev/             read-only analysis and verification tools (tracked); their output is not
```

## Licence

MIT or Apache-2.0, at your option. That covers this code only — not the game,
its data, or anything either of them produces.
