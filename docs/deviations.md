# Deviations: legacy non-1-to-1 code

**This file is a removal list, not an accepted design.** Every row is code
that does not yet match the client, carries the same `FIT-*` id next to the
code, and must be deleted or replaced by a read implementation.

No new row may be added. `cargo xtask deviation-check` fails if a `FIT-*` id in
the code is not in this table, or if a new id appears at all.

The simulation deviations are gone with the deleted movement/combat code. One
`ow-tank` deviation remains (`FIT-ANI-07`); the rest are presentation and
view-model framing in `ow-client` / `ow-scene`. The wider list of `ow-tank`
code that is not 1 to 1, with or without a marker, is
[`ow-tank-1to1.md`](ow-tank-1to1.md).

## Camera and view model

| id | what deviates | removal |
|---|---|---|
| `FIT-ANI-02` | The first-person pass draws with the world camera. The client's FP camera is its own camera, posed from the first-person animation node's basis (`anim+0x1310`/`+0x1320`) and position (`anim+0x1350`) with the descriptor offset field at `0` (`UpdateFirstPersonCameraPose` `0x140997b90`); `ApplyFirstPersonCamera` (`0x14096c5b0`) then takes that node's own 4x4 as the camera's world matrix. The FP clip that drives the node is unread, so there is no pose to apply yet. | Read the FP clip's driver, then build the FP camera from the node instead of reusing the world camera. |
| `FIT-ANI-04` | Weapon attachment source is chosen from the FP skeleton with a fold; the reference retarget is missing. | Read the retarget and the attachment path. |
| `FIT-CAM-03` | Depth clear between world and FP passes; the client's exact pass boundary is unread. The depth *policy* is in the replay's `0x08` clear records (flags, depth, stencil per record), but the record streams come from a live client and no capture is possible under the anti-cheat, so the policy cannot be read without first naming the passes. | Needs the pass list: the world/opaque, GBuffer, lighting, shadow, transparent, UI and first-person passes are all unidentified (`formats/renderer.md`). Read the FP pass setup there first, then the depth policy. |
| `FIT-CAM-05` | Viewer eye height `1.75 m`. This is **not** a stand-in for a client constant - the client has none. Its camera height is the animated first-person node's own `+0x1350` Y (`UpdateFirstPersonCameraPose`, `0x140997b90`), so `1.75` is only where the viewer spawns its eye above a floor. | Moot once the FP node's pose drives the camera (the first-person camera row above); the constant then describes the viewer's spawn, not the client. |
| `FIT-CAM-06` | The viewer rotates the whole view-model rig by the camera's pitch. There is **no per-bone pitch distribution in the camera path**: `ApplyFirstPersonCamera` (`0x14096c5b0`) copies the first-person node's basis into the camera verbatim and `UpdateFirstPersonCameraPose` (`0x140997b90`) zeroes the descriptor offset, so any pitch split lives inside the FP animation clip, which is unread. | Read the FP clip; the rig attitude then comes from the pose, not from the camera's pitch. |

## Animation join

| id | what deviates | removal |
|---|---|---|
| `FIT-ANI-07` | Animation-to-skin join drops ids not on the skin. | Read the reference rig and the surplus-id owner. |

## Presentation

| id | what deviates | removal |
|---|---|---|
| `FIT-PRE-01` | White material placeholder where content is missing. | Keep as an explicit missing-content display, never as client behaviour. |
| `FIT-PRE-02` | Viewer shading is viewer-only, not the client's renderer. | Out of the gameplay gate; document as viewer-only. |
