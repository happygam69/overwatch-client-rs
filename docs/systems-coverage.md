# Coverage: every client system

One row per system: what is read, what is open, and where the findings live.
"Read" means a path or value with an address in `Overwatch.exe`, or a value read
from the install — not a reimplementation.

This page is the **state owner**: the only place that says what each system's
state is. The **progress number** is not here either — it is
`python dev/queue.py` (per tier, per function), because that prints rather than
remembers. Tier names are defined in [`provenance.md`](provenance.md); the gap
ledger is [`not-1-to-1.md`](not-1-to-1.md).

## Gameplay (tier A)

| # | system | state | where |
|---|---|---|---|
| 1 | Character mover (data) | read: per-hero slots, the jump struct, the take-off lane `EC289987` and the component schema, typed as `ow_tank::entity::MoverRow` (forward `19452F15`, side `CFD3E635`, back `61D6B4E9`, crouch `0DDD18C3`, terminal fall `B74245E8`) | `formats/character-controller.md` |
| 2 | Mover update | read, mostly **verified**: ramp, command words, wish spring and its transforms, state lookup/vector, settings defaults, the 37-kind modifier evaluator, gate, the four position accessors, the controller move and shape dispatch, the bit-stream readers. Open: the state record's parent/pose, the config path's asset producer | `formats/character-controller.md` |
| 3 | Domino physics | world schema read (config-sized pools, `DmWorldConstruct`, `ShapePoolAlloc`, `ShapeEntryFromDescriptor`, `ShapeAddToBody`/`ToOwner`); `fn/NodeTypeMarkVisited` verified. Open: the integrator, the descriptor producer, the tick parameters | `formats/domino.md` |
| 4 | Weapons (data) | loadout chain, weapon graphs, volley literals and projectile fields read from the install; no client fire loop | `formats/weapons.md` |
| 5 | Statescript | graph data, node records, executor drive and dispatch read; the node implementation behind the type index is **open** | `formats/weapons.md` |
| 6 | Damage and health | health/armour/shield pools read; damage application, armour mitigation and shield regeneration are **open** | `formats/weapons.md` |
| 7 | Camera | config surface, FOV, near/far, projection and the FP pose path read; the per-frame look/interpolation consumer is **open**; the node-record walks shared with Domino are verified one unit per address | `formats/camera.md` |
| 8 | Input | mouse scale, aim assist and force-input mode read; the per-frame handler handoff is **open** | `formats/camera.md` |
| 9 | Animation format | clip header, packed tracks, runtime record and sampler read; container and stream proofs are exhaustive over the install | `formats/animation.md` |
| 10 | Animation runtime | blend tree, FP items and hardpoint attachment read; the Pose2d VM and the reference retarget are **open** | `formats/animation.md` |
| 11 | View model | FP component and consumer located; the per-frame offset/scalar application is **open** | `formats/animation.md`, `formats/camera.md` |
| 12 | Collision | the verified sweep runs on the map's level collider (row 27); the character step/ledge/slope path is **open**; the capsule narrowphase is shipped but its ledger verdict is `inconclusive` (85.7% of a 100% coverage gate), so the 2026-11-12 verdict does not stand as written; five geometry leaves verified | `formats/static-collision.md`, `formats/character-collision.md` |
| 13 | Bots and abilities | test geometry only; no client AI read | `formats/weapons.md` |
| 27 | Movement (verified arithmetic) | the read per-frame law (`ow_sim::frame`) and the swept collider (`ow_sim::walk`) run on the level collider: `MAP_CHUNK_COLLISION`'s tail element, 203,999 vertices / 236,957 nodes / 343,474 triangles; jump and the airborne arc verified. No live viewer: the `ow-client` crate was removed | `formats/character-controller.md` |

## Data and engine

| # | system | tier | state | where |
|---|---|---|---|---|
| 14 | CASC container | B | 35 verified units (build info through the CDN index, MD5, Salsa20); the rest read and install-tested; the open and unverifiable rows are in `not-1-to-1.md` | `formats/casc.md` |
| 15 | STU | B | v1/v2 layouts, fields, strings, asset refs and the typed layer read | `formats/stu.md` |
| 16 | Entities and health | B | hero → gameplay entity → schema entries read; pool values are install-read, not client-verified | `formats/stu.md` |
| 17 | Models, skeletons, chunks | B | `MDLC`'s material list, `MRNM`'s whole descriptor layer and its three dispatcher handlers, and `MSTU`'s header **read**; the fixup, runtime size and handler are verified units. `MESD`/`CLTH`/`MOCL`/`mskl` are unparsed | `formats/model.md` |
| 18 | Maps | B | chunk kinds, placeables, the model/look join, the map-to-chunk link, the bundle asset path and the stored chunk fields read | `formats/maps.md` |
| 19 | Materials and textures | B | model → look → material → data → texture chain read and install-tested; the runtime application and sampler are **open** (texture edges in `not-1-to-1.md`) | `formats/materials.md`, `formats/texture.md` |
| 20 | Lighting | B | manifest table and chunk GUIDs read | `formats/lighting.md` |
| 21 | Shaders | B | group and code containers read; bytecode semantics are out of scope | `formats/shaders.md` |
| 22 | Sound | B | Wwise metadata, sound/voice manifests, WEM headers and the `BKHD` bank container read; audio decode is **open** | `formats/sound.md` |
| 23 | Replay | B | `phl`/`prp` container and the verified prefix read; the frame payload is not decoded | `formats/replay.md` |
| 24 | Content surfaces | B | unlocks, skin themes, loot boxes and voice conversations; the catalog (`0x063`) parses zero of its twenty installed assets | `formats/content.md` |
| 25 | Renderer | C | D3D11 is the production path: device, swap chain, frame order, the 64-opcode replay and the D1–D5 handlers are implemented; the pass list, draw list and pipeline selection are **open** | `formats/renderer.md`, `crates/ow-render/` |
| 26 | Engine object | C | the `0x470` object at `[0x143b7f410]`: creation step, both constructors (every field offset and value), the interface registry and the 65-slot subsystem schedule read and modelled | `formats/engine.md`, `dev/engine_classes.md`, `crates/ow-engine/` |
| 28 | Effects | B | `EFCT` root, the 0x34-entry kind table and the builder prologue read; the runtime record and the array consumers are **open** | `formats/effects.md` |
| 29 | Frontend pipeline | — | the UI is an embedded CEF browser, read as a boundary (bridge, 50-type router, server-supplied content) plus the native map-load tail; the hero pick and its application to a player are **open** | `formats/frontend-pipeline.md` |

`—` means the system is in no tier's list: the frontend is a boundary, not
ported behaviour.
