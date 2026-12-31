# Open questions: the record

Every question that is still open, one line each: what is missing, where the
read is recorded, and the next thing to try. The **queue** — what to do next,
derived from the triage corpus — is `python dev/queue.py --next`; the per-system
state is [`systems-coverage.md`](systems-coverage.md).

An entry leaves this page when:

1. the answer has an address or a value in `Overwatch.exe` or the install;
2. the finding is in the owning `docs/formats/<system>.md`;
3. the code that uses it has a test — and, if it replaces a `FIT-*` row, the row
   is removed from [`deviations.md`](deviations.md).

A question is never closed by a guess. The long-form record of each question —
session narrative, measurements, dead ends — is
[`archive/open-questions-2026-11-21.md`](archive/open-questions-2026-11-21.md).

## Cross-cutting

| question | next |
|---|---|
| Tier B's uncredited pool (549 functions) is mostly thunks and engine code, not format code. Re-tag before counting: `map` covers the map engine as well as the map format | `python dev/crate_coverage.py ow-tank --queue` |
| `EncodingResolve` `0x142498700` (371 B) has a port and an install walk; the multi-ekey walk `0x142498b50` is now read and ported (`ow_casc::encoding::resolve_ekey`: last-to-first with a `+8`-object acceptance callback, 7 only on an exhausted walk); the remaining proof is a cross-check between two install structures — every ckey's resolved ekey size must equal the CDN index entry's encoded size, exhaustively | `crates/ow-casc/tests/encoding_real.rs` |

Closed 2026-12-31 (flood cross-read, evidence in the owning pages and tests):

- **Map/scene load state machine** — the twelve states, forward edges including the callees' next states (5→6→7→8), the full reverse table with child phase slots (`vt+0x10..0x88`), and the state-7 ready poll are modelled in `ow_scene::loadstate` (`LoadMachine`, `SceneSystem`, `reverse`), pinned by `crates/ow-scene/src/loadstate.rs` unit tests; `LoadedScene::load` drives the forward path and reports the history.
- **Level-load GUID producer — negative closure** — Jam message `0x501B` is receive-only (only the dispatch case at `0x14063b3f0`/handler `0x140618b30`); the four GUID lists arrive from the server. There is no client function that builds them. The client's catalog path `FUN_14077c8a0` loads `STUMapCatalog` `0x01c0000000000041` and inserts each header's map GUIDs tagged with bit 40, without reading the variation arrays.
- **Bundle-directory producer** — `FUN_141fd53a0` is only the consumer/rebaser; the blob is copied prebuilt from the ResourceGraph `'trg'` content stream (`FUN_141feb350`, `db+0x70`/`db+0x264`). No client code assembles the sorted GUID/group/index arrays.
- **Asset-preload completion poller** — there is no function start at `0x141fe0f80` in the corpus; the completion drain is `FUN_141fe0ac0` with per-row `FUN_141fcd2c0` → `FUN_141fe5e20`.
- **Engine runtime schedule state** — `ow_engine::runtime` now owns the `World` layout, the 65-slot schedule, the 64 registrations and the interface array/map; the flood-identified slot roles are in `role_of_slot` (`+0x2f0` StoreSystem_C, `+0x330` graphics-device query, `+0x408` match/lobby dispatch, etc.), with unnamed slots returning `None`; pinned by `crates/ow-engine/tests/runtime.rs`. The other 47 member slots have no role name yet, and the 20 dropped constructions and the `+0x198` inverse store remain open.
- **Persistent map world and report** — `ow_tank::world::MapWorld` retains map source metadata, chunk set, 550 practice entities / 644 parsed component streams, all trigger volumes and area boxes; `ow_scene::load` + `LoadedScene::report` join it with geometry, engine runtime and load state (`tests/loaded_world_real.rs`, `ow-tank/tests/world_real.rs`). The map has no client player-spawn selector; player spawn is server/game-mode authoritative.

Closed 2026-12-27 (research cross-read, evidence in the owning pages):

- **The ICU-style keyword matcher** — `0x142ca9290` is read and ported (`ow_sim::keyword::contains_keyword`): a pure predicate over one span ("does it contain a `|` followed by a registered keyword"), byte-exact and case-sensitive, first hit wins. The table at `0x143b0cda8` (ten `0x30` rows, bound `0x143b0cf88` = one past the last) is one struct, not two — the handler slots at `0x143b0cdd0 + i*0x30` are the same rows' `+0x28` column; row = name `+0x00`, length `+0x08` (3), handler `+0x28`. The initialiser `0x142ca9510` writes the ten `(name, length, handler)` triples — `Rjs`/`Rps`/`Rdc`/`Rpl`/`Rcg`/`Rwg`/`Raa`/`Rlc`/`Rfn`/`Rfd` — through the shared string assign `0x140593b20`, so the table's `.data` bytes are zero in the file. Taking the table as an argument makes the matcher an ordinary exact function; the finding is in `formats/markup.md` once written, the port and its units in `crates/ow-sim/src/keyword.rs`.
- **The mover bit stream's two heads** — `0x140c9b8b0` and `0x140c9bdd0` are read and ported (`ow_sim::bitstream::read_head_8b0` / `read_head_bdd0`): the null-case vector `0x14328cd40..cd4c` is the all-zero row (no initialiser writes it; the white row is `0x14328cd70..cd7c`), and `0x140cad350` is a zero-extending thunk that tail-jumps the verified `0x140cadba0`. The finding is in `formats/mover-bitstream.md`, the tests in `crates/ow-sim/src/bitstream.rs`.
- **The record-link family's meaning** — `0x142d19690` is the CLRS insert-rebalance of an **index-encoded red-black tree** of the Domino Delaunay edge solver: `+0x04` parent, `+0x08` left, `+0x0c` right, `+0x10` colour (`1` red / `0` black; inserts stamp `1` at `0x142d17ee0`, the root is forced black); `relink_f8`/`relink_fc` are rotate-left/right. The evidence is in `crates/ow-sim/src/linkage.rs`'s module comment; the units were already green.

## Per system

Gap detail for each row is in the owning `formats/` page and in
[`not-1-to-1.md`](not-1-to-1.md).

| system | what is open | next anchor |
|---|---|---|
| Engine object | the creation step's five callees; the 47 unnamed slot roles, the 20 dropped constructions and the `+0x198` map's inverse store (runtime schedule state and the 18 identified roles are now modelled) | `formats/engine.md` |
| Mover control law | the state record's parent/pose (`[object+0x298]`, `FUN_140c71e10` param 3); the config path's asset producer; the body's copy of the block | `formats/character-controller.md` |
| The live walk | the four stages the verified arithmetic does not cover: the contact buffer's consumer, the step/ledge/slope path, the per-call rebuild `0x142cbd190`, the wish source's state record | `formats/character-collision.md` |
| Character collision | the kind-`0x11` chunk's producer (the largest unread block of collision data); the shape-ingest producer for map cells; the capsule narrowphase's missed coverage block | `formats/static-collision.md` |
| Domino | the integrator, the tick parameters (`dt`, substep count, iteration counts), the `dmBody` mass/fixture writers, `RotationInertiaSolve` `0x142d07170`. The residual query `0x142cdf710` is read and ported (`ow_sim::domino::residual_query`: the `(π/36)²` angular and `0.05²` linear gates, either of which resets; only a body below both accumulates `dt`) | `formats/domino.md` |
| Brush route | `C`'s owner class and the ring scale's writer (`[geometry+0x88]+0xe0`); whether a two-ring brush can bridge its hole; the `+0x58 == 0` emission variant `0x142cef7f0` | `formats/brush-mesh.md`, `formats/model-collision.md` |
| Narrowphase | the two unread primitives — type 2 `0x142cd3c80` and type 4+ `0x142cd0ae0`/`0x142cd0540`; the sink push `0x142cc1450`; the support-point path `0x142cc9460` | `formats/shape-narrowphase.md` |
| Fan | the mesh-face refinement's six single-function reads; the batch ring's gate byte at `0x143c03a3d` | `formats/character-controller.md` |
| Camera | the per-frame look consumer; the first-person node's clip driver; camera modes, third person and shake; the node handoff after the input stage | `formats/camera.md` |
| Animation | the reference retarget's switches are read but the surplus-id owner is not; the Pose2d dataflow VM; the bone-index join's consumer | `formats/animation.md` |
| View model | the per-frame offset/scalar application; the retarget's attachment path | `formats/animation.md` |
| Weapons | the fire loop, projectile/raycast and damage application; the executor `0x140a264c0`/`0x142141f70` is located, not read | `formats/weapons.md` |
| Map load | the streaming policy (which chunks load when), the placeable-to-live-engine component driver, and the cell decoder (collision → shapes); the GUID producer, bundle-directory producer and preload poller are closed above | `formats/maps.md` |
| Materials and textures | runtime material application, the sampler, the 8-hash texture-set fill, the `0x0CDA8A9E` fallback | `formats/materials.md`, `not-1-to-1.md` |
| Renderer | the pass list, draw list, visibility/sorting and nine named constant-buffer banks are read (29-pass factory `FUN_141e6ba70`, frame master `FUN_141e5e6e0`, `0xd0`-byte rows with builder/sorts/visibility/light cull, `teVidDevice_DX11`); open: per-pass ordering and conditions, material GUID → technique slot mapping, model format byte → engine enum join, per-draw constant-buffer contents, the per-pass depth policy (which gates `FIT-CAM-03`), the engine-ring → pm-record translation (no read command stream exists), the producers of the `0x0e` re-queue and `0x0f` apply-mask blocks, the creators of the `0x0e` pipeline-state and `0x0f` render-state objects, and the pm-internal calls the replay logs (`0x0f` step 9, the `0x22`/`0x23` dirty-cache note, the `0x27`/`0x28` cache method, the `0x02` staging texture create, opcodes `0x21`/`0x24`/`0x2d`/`0x3c..0x3f`) | `formats/renderer.md` |
| Model consumer | the pipeline element-list builder (caller of the vtable slot `0x143497040`) — the missing piece between the file's format byte and the engine enum `0x1434965d0` | `formats/model.md` |
| Effects | the runtime record layout and the array sub-chunk consumers | `formats/effects.md` |
| Frontend | what binds runtime variable 940 (the pick); `STUStatescriptStateHero`'s consumer; the write side of the player component array; the page's route into the engine (`+0x218`/`+0x238`) | `formats/frontend-pipeline.md` |
| CASC | the CDN index batch wrappers, the transport, the config-to-slot wiring, the page-table writer | `formats/casc.md`, `not-1-to-1.md` |
| STU / content | v1 assets do not ship here; the catalog `0x063` parses zero of its twenty assets; hero health pools are install-read only | `formats/stu.md`, `formats/content.md` |
| Replay / sound | the replay frame payload; audio decode (Wwise metadata and WEM headers only) | `formats/replay.md`, `formats/sound.md` |
| Asset registry | the job table's 403 entries are read; the loader behind 28 of the 32 resolved jobs is not anchored in the crates | `formats/asset-types.md` |
