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
cargo run --release -p ow-client           # the practice range; WASD walks
cargo run --release -p ow-client -- --walk-test       # movement trace + assertions
cargo run --release -p ow-client -- --shot out.png --width 1280 --height 720
```

A local Overwatch install is required, and the toolchain is pinned by
`rust-toolchain.toml`. [`docs/img/range.png`](docs/img/range.png) is this
project's own render of the range, produced by `--shot`. The client opens the
range by header name, resolves the scene map through the chunk resolver and draws
only that chunk set. Without `OW_OWLIB` it launches without a hero and says so;
`--hero` and `--list-heroes` need it.

## What works

Proof is graded by tier, and the tier decides the instrument and the word for
"done" ([`docs/provenance.md`](docs/provenance.md)): **A — feel**, the emulator
ladder, done is `verified`; **B — translation**, exact over the install's own
data, done is `proved`; **C — structure**, a recorded run compared to the first
divergence, done is `linked`.

| system | state |
|---|---|
| practice-range launch: header → variation → scene map → chunk loader | works: 34/34 chunks, 229 models, 872 draws |
| hero selection: the mode's own roster and the hero it applies | works with `OW_OWLIB`: all 137 mode assets, per-team `m_availableHeroes`, the controller graph's hero rule (87 modes read runtime variable 940, 1 names Winston, 49 set none) |
| walking on the map's level collider | works: `ow-sim::walk`, swept by the verified type-3 mesh leaf with the client's capsule (`radius 0.5`, height `1.5`) |
| movement arithmetic: ramp, command, state transform, per-frame velocity law | verified, differential units against the client's bytes |
| jump and the airborne arc | verified: `ow-sim::jump`, `ow-sim::air` |
| CASC, STU, entities, weapon graphs, models, textures, maps | read and exercised on the install (tier B) |
| the model vertex-element decode and mesh assembly | open: the viewer's own reading, not client behaviour |
| the D3D11 renderer D1–D5 | partial: device, swap chain, frame order, the 64-opcode replay and the D1–D5 handlers; the pass list, draw list and pipeline selection are open |
| combat, streaming, the character step/ledge/slope path | open |

The per-system ledger is [`docs/systems-coverage.md`](docs/systems-coverage.md);
the gaps are [`docs/not-1-to-1.md`](docs/not-1-to-1.md); the queue is
[`docs/open-questions.md`](docs/open-questions.md) plus
`python dev/queue.py --next`.

## Where to go next

| if you want to… | read |
|---|---|
| work on the project | [AGENTS.md](AGENTS.md) — the contract — then [CONTRIBUTING.md](CONTRIBUTING.md) |
| see the docs index | [`docs/README.md`](docs/README.md) |
| know how evidence and proof work | [`docs/provenance.md`](docs/provenance.md) |
| port a function | [`docs/port-playbook.md`](docs/port-playbook.md) |
| read the findings for a system | [`docs/formats/`](docs/formats/) |
| know which tool answers a question | [`docs/tools.md`](docs/tools.md) |
| work in the decompiler | [`docs/ghidra-project.md`](docs/ghidra-project.md) |
| see how the project got here | [`docs/archive/`](docs/archive/) |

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
export OW_OWLIB='path/to/OWLib'                         # STU class names; hero select needs it
export OW_TACTLIB='path/to/TACTLib'                     # older-build manifest key tables
export OW_SUPPORT_KEYRING='path/to/Overwatch.keyring'   # optional

cargo xtask verify                                      # the gate: fmt, 4 doc checks, clippy, lib tests (~5 s warm)
cargo test --release --workspace --tests                # the install-reading suites, on their own

cargo run --release -p ow-client -- --list-maps          # headers and variation modes
cargo run --release -p ow-client -- --list-heroes        # the practice range's roster
cargo run --release -p ow-client -- --hero tracer        # spawn with a hero from the roster
cargo run --release -p ow-client -- --walk-column X Z --render-column   # every floor in one column
cargo run --release -p ow-client -- --tour out --count 4
cargo run --release -p ow-client -- --renderer d3d11 --d3d11-frames 2  # D1–D4 views + step log
cargo run -p ow-render --example d3d11_smoke             # D1–D5 smoke: views, step log, resize
cargo run -p ow-tank --bin look -- --why 0x0790000000000688  # the practice header
```

`--chunks` is an explicit chunk diagnostic; it is not the default and a chunk
list is not a map. Data probes are listed in
[`docs/tools.md`](docs/tools.md):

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
crates/ow-client the one launchable client: renderer, mover, camera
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
