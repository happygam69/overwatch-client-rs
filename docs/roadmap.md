# Roadmap: the stage order

One Rust client that loads the real practice range from the operator's
installation and reproduces the Overwatch client's gameplay — movement, combat,
the view model, the camera — from the current `Overwatch.exe`.

**The rule: 1 to 1 or not at all.** A feature counts only when the client's own
code or value was read from the image, the Rust follows it operation for
operation, and a test proves the result identical. Tolerances are never
acceptance. Evidence classes and the three proof tiers are in
[`provenance.md`](provenance.md); the per-system state is
[`systems-coverage.md`](systems-coverage.md); the queue is
[`open-questions.md`](open-questions.md).

## What "1 to 1" means

Identity is **state-trajectory identity**, not identical machine code:

- **Pure stage** — one ramp step, integration step, shot or pose evaluation
  produces the same f32 bits.
- **Timeline** — the same input sequence produces the same per-tick state, with
  the first divergence reported.
- **Function** — a reconstructed function passes the differential harness
  against the client's own bytes.

## Scope

- **Client-side only.** The client's own prediction and local simulation are the
  target. Server-authoritative resolution is not in the image and is not
  claimed.
- **Rendering is not the claim.** The viewer displays the data faithfully enough
  to inspect it; pixel identity with the retail shaders is not a goal.
- **A new build re-bases addresses, not method.** Re-read the current image;
  never carry an old address frame forward.

## Stages

| stage | gate | state |
|---|---|---|
| 1. CASC primitives | `cli.py casc` — the client's bytes against the Rust, function by function | done: 35 units, all five stages |
| 2. The build-154504 manifest | the installed manifest decrypts to its 1,301,598 records | key/IV read and differential-verified; the coverage stage cannot measure the body ([`not-1-to-1.md`](not-1-to-1.md)) |
| 3. The map resolver | the resolved practice range's chunk set, placeables and bounds, bit-exact | done: 34/34 chunks, 1,358 placeables, 229 models |
| 4. Materials and textures | the model → look → material → data → texture chain opens on the install | read and install-tested; the runtime application and sampler are open ([`formats/materials.md`](formats/materials.md)) |
| 5. The one executable | `cargo run --release -p ow-client` opens the range by header name and draws only the resolver's chunk set | done |
| 6. Gameplay | the emulator ladder, per function | in progress — see below |

### Stage 6 — gameplay

Ordered by what blocks the next read. Every row is a tier-A system; the state
column is the *instrument*, not the effort.

1. **Movement** — ramp, command, wish spring, state transform, the per-frame
   velocity law, jump and air are `verified` (`ow-sim`). Open: the wish source's
   state record, the airborne consumer, and the four stages the live walk in
   `ow-client` does not have.
2. **Collision** — the sweep driver, sweep bounds, narrowphase wrapper, layer
   filter, shape transform and the analytic sphere/capsule paths are `verified`.
   Open: the two narrowphase primitives (type 2 and type 4+), the sink push, and
   the shape-ingest producer for the kind-`0x11` chunk.
3. **Camera** — the config surface and projection are read; the per-frame
   look/interpolation consumer and the first-person node's clip are open.
4. **Animation** — the clip container, rig data and blend tree are read; the
   reference retarget and the Pose2d VM are open.
5. **Combat** — weapon and volley data are read; the fire loop, projectile and
   damage application are open.

The per-system state and each open item live with their system
([`systems-coverage.md`](systems-coverage.md),
[`open-questions.md`](open-questions.md)), which is the record this list points to.

## What is not allowed

- A hand-picked GUID list or a proximity seed as a map.
- A placeholder texture passed off as a material.
- A fitted movement rate.
- A manifest accepted without the GUID-sorted check.
- A `FIT-*` deviation added. [`deviations.md`](deviations.md) is a removal list.
- "Close enough", "works in practice", "covered by neighbouring code".

## Verification

```sh
cargo xtask verify                         # the gate: fmt, doc checks, clippy, lib tests (~5 s warm)
cargo test --release --workspace --tests   # the install-reading suites, on their own
python dev/verify_harness/cli.py casc      # the CASC oracle
cargo run --release -p ow-client           # the practice range
```
