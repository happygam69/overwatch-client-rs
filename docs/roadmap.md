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

| stage | gate |
|---|---|
| 1. CASC primitives | `cli.py casc` — the client's bytes against the Rust, function by function |
| 2. The build-154504 manifest | the installed manifest decrypts to its 1,301,598 records |
| 3. The map resolver | the resolved practice range's chunk set, placeables and bounds, bit-exact |
| 4. Materials and textures | the model → look → material → data → texture chain opens on the install |
| 5. The one executable | a viewer opened the range by header name and drew only the resolver's chunk set (retired: the `ow-client` crate was removed) |
| 6. Gameplay | the emulator ladder, per function, tier A first |

Which stage a system is in, and each open item, live with their system:
[`systems-coverage.md`](systems-coverage.md) is the state owner,
[`open-questions.md`](open-questions.md) is the queue.

## What is not allowed

- A hand-picked GUID list or a proximity seed as a map.
- A placeholder texture passed off as a material.
- A fitted movement rate.
- A manifest accepted without the GUID-sorted check.
- A `FIT-*` deviation added. [`deviations.md`](deviations.md) is a removal list.
- "Close enough", "works in practice", "covered by neighbouring code".

## Verification

The gate and every verification command are in [`tools.md`](tools.md).
