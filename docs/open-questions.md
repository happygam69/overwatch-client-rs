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
| The mover bit stream's two heads are the last unread pieces: `0x140c9b8b0` (301 B) and `0x140c9bdd0` (518 B), both sitting on verified leaves (`fn/ReadBits`, `fn/ReadQuantizedFloat`, `fn/ReadQuantizedVec3`, `fn/ReadComponentVec3`). Trap: the first `lea`s `0x14328cd40` and passes it as a null-case vector; that global is raw (all zeros in the file), so read its initialiser before believing the zeros | `python dev/cluster.py --head 0x140c9b8b0` |
| The record-link family `0x142d19690` and its leaves are ported and verified (`fn/Promote`, `fn/RelinkFc`, `fn/RelinkF8`), but the *meaning* is not read: which child link is "left", what the flag byte at `+0x10` denotes, whether this is a splay tree or a heap repair. Five callers name it | `python dev/fn.py callers 0x142d19690` |
| `0x142ca9290` (160 B, a `\|`-token matcher) reads a 16-entry table at `0x143b0cda8` that is zero in the file. It is not a hole: `0x142ca9510` is a static initialiser that stores each `(name, length)` and handler. Take the table as an argument and the matcher becomes an ordinary exact function. Lesson: a strided table needs a *range* query, not an exact-address one | read the 16 pairs from `0x142ca9510` |
| Tier B's uncredited pool (549 functions) is mostly thunks and engine code, not format code. Re-tag before counting: `map` covers the map engine as well as the map format | `python dev/crate_coverage.py ow-tank --queue` |
| `EncodingResolve` `0x142498700` (371 B) has a port and an install walk; the proof is a cross-check between two install structures — every ckey's resolved ekey size must equal the CDN index entry's encoded size, exhaustively | `crates/ow-casc/tests/encoding_real.rs` |

## Per system

Gap detail for each row is in the owning `formats/` page and in
[`not-1-to-1.md`](not-1-to-1.md).

| system | what is open | next anchor |
|---|---|---|
| Engine object | the creation step's five callees; the meaning of the 65 subsystem rows; 20 dropped constructions; the `+0x198` map's inverse store | `formats/engine.md` |
| Mover control law | the state record's parent/pose (`[object+0x298]`, `FUN_140c71e10` param 3); the config path's asset producer; the body's copy of the block | `formats/character-controller.md` |
| The live walk | the four stages the verified arithmetic does not cover: the contact buffer's consumer, the step/ledge/slope path, the per-call rebuild `0x142cbd190`, the wish source's state record | `formats/character-collision.md` |
| Character collision | the kind-`0x11` chunk's producer (the largest unread block of collision data); the shape-ingest producer for map cells; the capsule narrowphase's missed coverage block | `formats/static-collision.md` |
| Domino | the integrator, the tick parameters (`dt`, substep count, iteration counts), the `dmBody` mass/fixture writers, `RotationInertiaSolve` `0x142d07170` | `formats/domino.md` |
| Brush route | `C`'s owner class and the ring scale's writer (`[geometry+0x88]+0xe0`); whether a two-ring brush can bridge its hole; the `+0x58 == 0` emission variant `0x142cef7f0` | `formats/brush-mesh.md`, `formats/model-collision.md` |
| Narrowphase | the two unread primitives — type 2 `0x142cd3c80` and type 4+ `0x142cd0ae0`/`0x142cd0540`; the sink push `0x142cc1450`; the support-point path `0x142cc9460` | `formats/shape-narrowphase.md` |
| Fan | the mesh-face refinement's six single-function reads; the batch ring's gate byte at `0x143c03a3d` | `formats/character-controller.md` |
| Camera | the per-frame look consumer; the first-person node's clip driver; camera modes, third person and shake; the node handoff after the input stage | `formats/camera.md` |
| Animation | the reference retarget's switches are read but the surplus-id owner is not; the Pose2d dataflow VM; the bone-index join's consumer | `formats/animation.md` |
| View model | the per-frame offset/scalar application; the retarget's attachment path | `formats/animation.md` |
| Weapons | the fire loop, projectile/raycast and damage application; the executor `0x140a264c0`/`0x142141f70` is located, not read | `formats/weapons.md` |
| Map load | the level-load GUID producer (the map arrives as type-`0x002` GUIDs); the bundle directory producer `0x141fd53a0`; the asset-preload completion poller `0x141fe0f80` | `formats/maps.md` |
| Materials and textures | runtime material application, the sampler, the 8-hash texture-set fill, the `0x0CDA8A9E` fallback | `formats/materials.md`, `not-1-to-1.md` |
| Renderer | the pass list, the draw list, pipeline selection, and the FP pass boundary (which gates `FIT-CAM-03`'s depth policy) | `formats/renderer.md` |
| Model consumer | the pipeline element-list builder (caller of the vtable slot `0x143497040`) — the missing piece between the file's format byte and the engine enum `0x1434965d0` | `formats/model.md` |
| Effects | the runtime record layout and the array sub-chunk consumers | `formats/effects.md` |
| Frontend | what binds runtime variable 940 (the pick); `STUStatescriptStateHero`'s consumer; the write side of the player component array; the page's route into the engine (`+0x218`/`+0x238`) | `formats/frontend-pipeline.md` |
| CASC | the CDN index batch wrappers, the transport, the config-to-slot wiring, the page-table writer | `formats/casc.md`, `not-1-to-1.md` |
| STU / content | v1 assets do not ship here; the catalog `0x063` parses zero of its twenty assets; hero health pools are install-read only | `formats/stu.md`, `formats/content.md` |
| Replay / sound | the replay frame payload; audio decode (Wwise metadata and WEM headers only) | `formats/replay.md`, `formats/sound.md` |
| Asset registry | the job table's 403 entries are read; the loader behind 28 of the 32 resolved jobs is not anchored in the crates | `formats/asset-types.md` |
