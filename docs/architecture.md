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
| `ow-tank` | asset semantics: GUIDs, STU classes, models, skeletons, clips, blend trees, entities, weapons, settings, maps | asset bytes | `guid`, `classreg`, `classes`, `entity`, `blendtree`, `clip`, `skin`, `skeleton`, `model`, `hardpoint`, `fieldnames`, `keytable`, `mapresolve`, `mapchunk`, `world` |
| `ow-engine` | the client's engine object: layout, handle codecs, subsystem schedule, classes, runtime schedule state and identified roles | behaviour + image | `classes`, `codec`, `handles`, `interface_map`, `registry`, `runtime`, `subsystems`, `world` |
| `ow-scene` | loaded map world + geometry: retained source/scene/entities/triggers, engine runtime, load machine, structured report, collision bridge, renderer-neutral buffers | `ow-tank`, `ow-engine`, `ow-sim` | `builder`, `collision`, `loadstate`, `report`, `world` |
| `ow-render` | native D3D11 backend: device/swap chain, replay dispatch, state caches, engine batch records | `windows` | `device`, `frame`, `replay`, `state`, `batch` |
| `ow-viewer` | parallel-built presentation viewer: D3D11 WindowSurface, runtime HLSL via `d3dcompiler_47`, skinning palette and per-instance buffers; not the client renderer and no pixel-identity claim | `ow-render`, `ow-scene` | `—` |
| `ow-sim` | differential-verified client arithmetic: mover ramp/command, the per-frame velocity law, jump and air, the swept collision query, the wish fan solver, Domino body, camera basis | none | `movement`, `frame`, `walk`, `collide`, `jump`, `air`, `fan`, `policy`, `body`, `camera` |

`ow-sim` holds only differential-verified arithmetic
([`systems-coverage.md`](systems-coverage.md) row 27). The current presentation
viewer is `ow-viewer`: a parallel-built D3D11 viewer that reuses `ow-render`'s
device/swap-chain and `ow-scene` geometry. Its shading is viewer-only and makes
no client-behaviour or pixel-identity claim
([`formats/viewer.md`](formats/viewer.md)); its map selection is a viewer
default, as the removed `ow-client`'s was ([`roadmap.md`](roadmap.md)).

Binary/example entry points live in `crates/ow-tank/src/bin` (`hero`,
`model`, `anim`, `stu`, `look`, `weapon` helpers) and
`crates/ow-tank/examples` (read-only probes). The canonical tool list is
[`tools.md`](tools.md).

## Map resolution

`ow-tank::mapresolve` finds the practice-range header by `m_mapName` and the
first variation whose paired `STUGameMode.displayName` is exactly `Practice
Range`, then resolves that variation's type-`0x002` scene map. `ow-tank::world::MapWorld`
retains the source metadata, chunk set, all placeables, parsed entity
components, trigger volumes and area boxes; `ow_scene::load` joins it with the
geometry, `ow_engine::runtime::EngineRuntime` and `loadstate::LoadMachine`.
Picking a header/variation is a **viewer default** of `ow-viewer` (as in the
removed `ow-client`): the current image has no client-side mode→variation
selector (its mode/variation field hashes occur only in the registration
functions), and the game's map arrives as type-`0x002` GUIDs in the level-load
message, received from the server with no client producer. Player spawn
selection is likewise not in the client image (server/game-mode authoritative).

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

The gate and every verification command are in [`tools.md`](tools.md). The
`*_real` tests read the install and skip themselves when there is none.

## Repo layout

```text
crates/     the workspace (see table)
docs/       current findings, plan and open questions
dev/        read-only analysis and verification tools (tracked); output is not
```
