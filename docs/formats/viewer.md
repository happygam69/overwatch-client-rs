# The presentation viewer (`ow-viewer`)

`ow-viewer` is a **parallel-built presentation viewer** for the resolved scene,
not the client's renderer. It makes **no pixel-identity claim** and makes no
client-behaviour claim: it reads the install's geometry, materials, textures
and animation and displays them so the data can be inspected. Its shading is
viewer-only.

## What it reuses and how it draws

- **Device and swap chain:** `ow-render`'s D1/D2 device and swap-chain path,
  exposed as the `WindowSurface` window surface.
- **Scene data:** `ow-scene`'s vertices, indices, per-instance draws,
  textures and animation, loaded through `ow_scene::load` so the retained map
  world, engine runtime and load state are available alongside the geometry.
- **Shaders:** HLSL compiled at run time through `d3dcompiler_47` (`windows`
  crate `Fxc` / `D3DCompile`) — viewer-side only. The client itself has no
  `d3dcompiler` import and ships DXBC bytecode.
- **Skinning:** the bone palette is a `StructuredBuffer` of column-major `glam`
  matrices; per-instance transforms are column matrices.
- **Textures and output:** sRGB textures are sampled and gamma-encoded into an
  `R8G8B8A8_UNORM` back buffer.
- **Lighting and raster state:** directional plus hemisphere lighting, depth
  test enabled, culling disabled (`cull none`).

## Command line

Scene arguments are forwarded to the scene loader:

```text
cargo run --release -p ow-viewer -- [scene args] [viewer flags]
```

Scene arguments: practice range is the default; `--map <m_mapName>` selects
another map header by its exact name, with `--variation <index>` (default 0),
and `--list-maps` prints every header and its variations. The named-map and
variation choice is a viewer default (the client has no selector); the scene
map and chunk set come from the client's loader path. The camera starts at
the median placement origin; `--overview` frames the map's placeable bounds,
not distant background props. `--report` prints the structured `SceneReport`
(text: map/chunk/entity/component/trigger counts, geometry, camera seed, load
history, engine subsystem roles) after the scene loads; `--report-json` prints
the same report as JSON. Also `--hero 3`,
`--hero-only`, `--anim`; camera placement `--at`, `--look-at`, `--overview`,
`--uv-check`.

Viewer flags:

| flag | meaning |
|---|---|
| `--width W --height H` | window size, default `1280x720` |
| `--screenshot <path>` | read back a BMP before Present, with the window hidden |
| `--frames N` | number of frames to render, default `3`, `dt = 1/60` |
| `--tour` | automatic camera path |

## Interactive controls

- `W` `A` `S` `D` move, `Shift` faster, `Q` / `E` down / up.
- Hold right mouse button or the arrow keys to look.
- `F1` starts the tour; `P` pauses animation; `R` resets the camera; `Esc`
  quits.

## Verification

```text
python dev/viewer_capture.py check <capture.bmp>
cargo run --release -p ow-viewer -- --screenshot shot.bmp
cargo test --release -p ow-viewer --lib
```

`dev/viewer_capture.py check` rejects blank or tiny frames (fewer than 16
distinct colours or a side under 64 px) and converts a BMP to a sibling PNG.
The library tests cover the camera controls.

## Not claimed

`ow-viewer` is not the client's pass catalogue, pipeline or shaders; it does
not replay the client's command stream and does not prove any client pixel
stage ([`renderer.md`](renderer.md)). The replay's own visual check is the
`ow-render` example `d3d11_frame`, a synthetic frame on the pm creators and
record writers, not the viewer. Its camera defaults, lighting model and
presentation buffers are viewer choices.
