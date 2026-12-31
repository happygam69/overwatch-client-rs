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
| 2 | Mover update | read, mostly **verified**: ramp, command words, wish spring and its transforms, state lookup/vector, settings defaults, the 37-kind modifier evaluator, gate, the four position accessors, the controller move and shape dispatch, the bit-stream readers **and the two record heads above them** (`0x140c9b8b0`/`0x140c9bdd0`, ported with the null-base rule; the `0x140cad350` thunk shown to be a zero-extending tail-jump into the verified float reader). Open: the state record's parent/pose, the config path's asset producer | `formats/character-controller.md` |
| 3 | Domino physics | world schema read (config-sized pools, `DmWorldConstruct`, `ShapePoolAlloc`, `ShapeEntryFromDescriptor`, `ShapeAddToBody`/`ToOwner`); `fn/NodeTypeMarkVisited` verified; the sleep-residual query `0x142cdf710` read and ported (either-velocity-gate reset, `dt` accumulation below both thresholds, the shared minimum slot across the child walk); the record-link family identified as the Delaunay edge tree's red-black insert-rebalance. Open: the integrator, the descriptor producer, the tick parameters | `formats/domino.md` |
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
| 34 | Hero selection | — | read and install-tested with `OW_OWLIB`: all 137 mode assets, per-team `m_availableHeroes`, the controller graph's hero rule — 87 modes read runtime variable 940, 1 names Winston, 49 set none | `formats/frontend-pipeline.md` |
| 27 | Movement (verified arithmetic) | the read per-frame law (`ow_sim::frame`) and the swept collider (`ow_sim::walk`) run on the level collider — `MAP_CHUNK_COLLISION`'s tail element, 203,999 vertices / 236,957 nodes / 343,474 triangles, swept with the client's capsule (radius `0.5`, height `1.5`); jump and the airborne arc verified. No live viewer: the `ow-client` crate was removed | `formats/character-controller.md` |

## Data and engine

| # | system | tier | state | where |
|---|---|---|---|---|
| 14 | CASC container | B | 35 verified units (build info through the CDN index, MD5, Salsa20); the rest read and install-tested; the multi-ekey resolve walk `0x142498b50` read and ported (`ow_casc::encoding::resolve_ekey` — last-to-first with the `+8` object's acceptance callback, 7 only on an exhausted walk, correcting the old "last ekey" reading); the open and unverifiable rows are in `not-1-to-1.md` | `formats/casc.md` |
| 15 | STU | B | v1/v2 layouts, fields, strings, asset refs and the typed layer read | `formats/stu.md` |
| 16 | Entities and health | B | hero → gameplay entity → schema entries read; pool values are install-read, not client-verified | `formats/stu.md` |
| 17 | Models, skeletons, chunks | B | `MDLC`'s material list, `MRNM`'s whole descriptor layer and its three dispatcher handlers, and `MSTU`'s header **read**; the fixup, runtime size and handler are verified units. `MESD`/`CLTH`/`MOCL`/`mskl` are unparsed | `formats/model.md` |
| 18 | Maps | B | chunk kinds, placeables, the model/look join, the map-to-chunk link, the bundle asset path and the stored chunk fields read | `formats/maps.md` |
| 19 | Materials and textures | B | model → look → material → data → texture chain read and install-tested; the runtime application and sampler are **open** (texture edges in `not-1-to-1.md`) | `formats/materials.md`, `formats/texture.md` |
| 20 | Lighting | B | manifest table and chunk GUIDs read | `formats/maps.md` (§ Lighting) |
| 21 | Shaders | B | group and code containers read; bytecode semantics are out of scope | `formats/shaders.md` |
| 22 | Sound | B | Wwise metadata, sound/voice manifests, WEM headers and the `BKHD` bank container read; audio decode is **open** | `formats/sound.md` |
| 23 | Replay | B | `phl`/`prp` container and the verified prefix read; the frame payload's bitstream tier is read from the research records and ported: the demo magic `0x7495174655b5d763`, the record-type dispatch, the 26-key sample-record FourCC vocabulary with its byte-order rule, the playback command model (seek/hold/window/progress), and the highlight file layer (share-code shape, `manifest.json` error cell and status codes) in `crates/ow-tank/src/replay_demo.rs` and `highlight.rs`. Open: the per-record field layouts behind the FourCCs, the Zstd decompression (crate policy), and the share-code hash | `formats/replay.md` |
| 24 | Content surfaces | B | unlocks, skin themes, loot boxes and voice conversations; the catalog (`0x063`) parses zero of its twenty installed assets. The store tier is read: the 76-member purchase-error enum, the failure-state enum, the request state machine's named entries, the catalog-cache row schema and the status vocabulary in `crates/ow-tank/src/store.rs` | `formats/content.md` |
| 25 | Renderer | C | D3D11 is the production path: device, swap chain, frame order, the pm creators, the record writers and the replay's D3D11 sink are implemented (57 of the 64 opcodes executed, 7 logged open, never faked), and the `d3d11_frame` example replays a synthetic frame on a real device and asserts its pixels. The upper engine layer (`teRenderMgr`/`teCanvas`/`teSceneRenderer`/`teDrawContext_Prism`/`teVidDevice_DX11`), the 29-pass catalogue (`FUN_141e6ba70`) and frame master (`FUN_141e5e6e0`, phases `1..0x14`), the `0xd0`-byte draw list (builder `FUN_141e60a00`, sorts `FUN_141e62270`/`FUN_141e63960`, visibility `FUN_141e6e970`/`FUN_141f6e770`, light cull `FUN_141e68240`), the nine named constant-buffer banks and the instance-cull-data tier are read. Indirect/multi-draw on D3D11 is AMD AGS/Intel INTC vendor extensions only. **Open:** per-pass ordering/conditions, per-pass depth policy, material GUID → technique slot mapping, model format byte → engine enum join, per-draw constant-buffer contents, the engine-ring → pm-record translation, the producers of the `0x0e`/`0x0f` mask blocks and the four pm-internal calls the sink logs | `formats/renderer.md`, `formats/viewer.md`, `crates/ow-render/` |
| 26 | Engine object | C | the `0x470` object at `[0x143b7f410]`: creation step, both constructors (every field offset and value), the interface registry and the 65-slot subsystem schedule read and modelled; `crates/ow-engine/src/runtime.rs` owns the runtime schedule state (65 slots, 64 registrations, interface array/map) and the flood-identified slot roles; the masked service/handle chains are ported as codecs, and the `0x2000`-slot generational handle manager (`0x1407dd9c0`, mint/release) is modelled in `crates/ow-engine/src/handles.rs`; 47 slots remain unnamed | `formats/engine.md`, `crates/ow-engine/` |
| 28 | Effects | B | `EFCT` root, the 0x34-entry kind table and the builder prologue read; the runtime record and the array consumers are **open** | `formats/effects.md` |
| 29 | Frontend pipeline | — | the UI is an embedded CEF browser, read as a boundary (bridge, 50-type router, server-supplied content) plus the native map-load tail; the hero pick and its application to a player are **open**. The match-flow vocabulary (queue/saved-match errors, game modes, roles, phases) is ported in `crates/ow-tank/src/matchflow.rs`, and the scoreboard/social formatters (K/M/B/T, duration ladder, `H:MM:SS`, battle-tag validator) in `crates/ow-tank/src/format.rs` | `formats/frontend-pipeline.md` |
| 30 | Entity state bitstream | B | the bit reader `0x1406232f0` (already ported) plus the entity records it decodes: the header's flags word and four named gates with the `0x38`-byte output record, the field row's kind/length skip, and the baseline/delta slot merge — the pinned decode steps ported, the ungated fields refused, in `crates/ow-sim/src/entitybits.rs` | the research repo, `ranges/` (pass 31/32) |
| 31 | Hash families | B | the client's recurring hash ladders ported: family A (64-bit keys), B/fifth (32-bit), C (`0x140599970`), D (key pair), FNV-1a 32/64, in `crates/ow-sim/src/hashfam.rs`; family E stays unimplemented (shape only) | the research repo, `SYNTHESIS.md` |
| 32 | Easing sampler | A | `0x140a0e700`'s four-mode curve sampler (linear, t², 1−(1−t)², clamp) in `crates/ow-sim/src/easing.rs`; the sine mode's expression is named but unread, so it refuses | the research repo, `ranges/` (pass 54) |
| 33 | Map/scene load machine | C | full twelve-state lifecycle, forward edges including the callees' next states, reverse table with child phase callbacks (`vt+0x10..0x88`), scene-system trait and state-7 ready gate in `crates/ow-scene/src/loadstate.rs`; `LoadedScene` drives it to `WORLD_RUNNING` and reports the history; the asynchronous child systems themselves are not attached in the viewer path | `formats/maps.md`, `ranges/` (pass 37), `crates/ow-scene/src/loadstate.rs` |

`—` means the system is in no tier's list: the frontend and hero selection are
boundaries, not ported behaviour. "The research repo" is the
`overwatch-research` repository ([`../dev/README.md`](../dev/README.md)): its
`ranges/` hold the per-pass records, `SYNTHESIS.md` the cumulative synthesis
and corrections ledger, and `chunks/` the complete address-ordered corpus.
