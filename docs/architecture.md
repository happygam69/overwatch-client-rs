# Architecture

Two inputs meet in this project: **data** from the operator's installation and
**behaviour** from the complete current-build `Overwatch.exe` image.

```text
install files (CASC)                     Overwatch.exe (Ghidra)
        |                                        |
     ow-casc  (keys -> bytes)             decompile / read
        |                                        |
     ow-stu   (bytes -> structured data)   addresses + conclusions
        |                                        |
     ow-tank  (bytes -> assets)                   |
        |                                   ow-sim (verified arithmetic)
     ow-scene (map resolver -> geometry)
```

- **Data** answers: values, schemas, registries, geometry, clip data.
  `ow-tank` exposes it; `ow-scene` assembles map geometry from the resolver's
  chunk set.
- **Behaviour** answers: how the client computes. It is read from
  `Overwatch.exe` and recorded as an address plus a conclusion. A behaviour
  that has not been read is open, not guessed.

## Crates

| crate | role | inputs | key modules |
|---|---|---|---|
| `ow-casc` | container layer: build info, manifests, BLTE, CASC index | install | `install`, `container`, `encoding`, `index` |
| `ow-stu` | STU v1/v2 reader: instances, fields, typed values | asset bytes + class registry | `types`, `lib` |
| `ow-tank` | asset semantics: GUIDs, STU classes, models, skeletons, clips, blend trees, entities, weapons, settings, maps | asset bytes | `guid`, `classreg`, `classes`, `entity`, `blendtree`, `clip`, `skin`, `skeleton`, `model`, `hardpoint`, `fieldnames`, `keytable`, `mapresolve`, `mapchunk` |
| `ow-scene` | map geometry: the resolver's chunk set, model placeables, materials/textures, renderer-neutral vertex/index/instance buffers | `ow-tank` | `lib` |
| `ow-render` | native D3D11 backend: device/swap chain, replay dispatch, state caches, engine batch records | `windows` | `device`, `frame`, `replay`, `state`, `batch` |
| `ow-sim` | differential-verified client arithmetic: mover ramp/command, the per-frame velocity law, jump and air, the swept collision query, the wish fan solver, Domino body, camera basis | none | `movement`, `frame`, `walk`, `collide`, `jump`, `air`, `fan`, `policy`, `body`, `camera` |

`ow-sim` holds only differential-verified arithmetic
([`systems-coverage.md`](systems-coverage.md) row 27). There is no launchable
viewer in this tree: the `ow-client` crate was removed. The former viewer's map
selection was a viewer default and its renderer was presentation, not client
behaviour ([`roadmap.md`](roadmap.md)).

Binary/example entry points live in `crates/ow-tank/src/bin` (`hero`,
`model`, `anim`, `stu`, `look`, `weapon` helpers) and
`crates/ow-tank/examples` (read-only probes). The canonical tool list is
[`tools.md`](tools.md).

## Map resolution

`ow-tank::mapresolve` finds the practice-range header by `m_mapName` and the
first variation whose paired `STUGameMode.displayName` is exactly `Practice
Range`, then resolves that variation's type-`0x002` scene map. It yields only
the requested chunk set and the model placeables inside it; there is no
proximity clustering or guessed chunk kind. Picking that header and variation
was a **viewer default** in the removed `ow-client`: the current image has no
client-side mode→variation selector (its mode/variation field hashes occur only
in the registration functions), and the game's map arrives as type-`0x002`
GUIDs in the level-load message. The producer of those GUIDs is open.

## Behaviour pipeline

1. **Open `Overwatch.exe`** (`dev/ghidra_run/owmod_clean`), the complete
   current-build image; the function census is in
   [`ghidra-project.md`](ghidra-project.md).
2. **Read the function** with the MCP bridge or the headless scripts in
   `docs/ghidra/`. Record the address and the conclusion in
   `docs/formats/<system>.md`; never paste disassembly.
3. **Name it**: add the row to `docs/function-names.csv` when the role is
   settled. Names reach Ghidra in batches — `python dev/gh_apply_names.py
   --pending` applies only the rows that differ once `--min 20` have queued,
   `--addr 0x…` applies one on the spot.
4. **Implement it** operation for operation in the verified layer (`ow-sim`):
   each leaf gets its harness unit before anything is composed on top of it.
5. **Prove it**: a pure function gets a golden vector, a stateful path a
   first-divergence test, a reconstructed client function a `dev/verify_harness/`
   unit.

## Address conventions

- The current image is a normal PE at its preferred base **`0x140000000`**.
  An address is `0x140000000 + RVA`.
- The docs prefer the **function name** from `docs/function-names.csv`; the
  CSV is the authority for its current address.
- The loader has its own image base and is not part of gameplay behaviour.
- There is one address frame. If an address is not in the current image, it
  is not a valid citation.

## Tests and verification

`cargo xtask verify` is the gate: fmt, clippy (warnings are errors), the tool
index, the deviation check, the address/function-entry check and the library
tests - 5 s warm, no flags. It does **not** run the integration suites that
read the install; clippy compiles them, and they are run on their own with
`cargo test --release --workspace --tests` (~2 m 23 s). Behind it:

- `cargo test --release -p ow-casc -p ow-stu -p ow-tank -p ow-scene` - data
  layer and map scene tests (the `*_real` tests read the install and skip
  themselves when there is none).
- Client functions: one unit at a time (`python dev/verify_harness/cli.py fn/Foo`)
  or the stale set (`python dev/queue.py --stale`, then `cli.py <unit>`);
  there is no run-all. The CASC subset is `cli.py casc`.
- CASC/map oracle: see [`roadmap.md`](roadmap.md).

## Repo layout

```text
crates/     the workspace (see table)
docs/       current findings, plan and open questions
dev/        read-only analysis and verification tools (tracked); output is not
```
