# Deviations: legacy non-1-to-1 code

**This file is a removal list, not an accepted design.** Every row is code
that does not yet match the client, carries the same `FIT-*` id next to the
code, and must be deleted or replaced by a read implementation.

No new row may be added. `cargo xtask deviation-check` fails if a `FIT-*` id in
the code is not in this table, or if a new id appears at all.

The simulation deviations are gone with the deleted movement/combat code, the
`ow-scene` view-model framing deviations are gone with the code that carried
them (2026-12-02), and the `ow-tank` animation-join deviation is gone with the
deleted heuristic reader. What remains is the one presentation row below. The
wider list of code that is not 1 to 1, with or without a marker, is
[`not-1-to-1.md`](not-1-to-1.md).

## How the last four rows left (2026-12-02)

Recorded as prose so the removal is not re-derived later; the ids are gone
from the code and stay out.

**The animation-join id** sat on
`pair_bone_tables_with_floats` — a heuristic that paired each bone table with
the first run of plausible floats behind it and clamped the bone count to what
the run held, so records whose ids the rig did not carry were silently
dropped. The heuristic is deleted; the join everywhere is the measured one:
the clip's first-section words name the record's bone id and the join looks
the id up in `Skeleton::ids` (`ow_tank::clip::BlendPose::skin_pose`).
Records naming ids the rig does not carry are reported, never dropped — the
11 character-rig extras in the 83-record idle are data, not noise.
`ow-tank-anim --bones` now decodes through the verified row readers and
prints each record's bone id.

**The weapon-attachment id** sat on the view model's weapons being placed from
a hand-picked c71 frame with a character-rig fold. The attachment code is
deleted: the client's path is unread end to end — the type-`0x35` component
(`FUN_140d2f060`/`FUN_140d2faa0`) stores the view-model and weapon refs but
reads neither `m_position` nor the four scalars, the image has no hardpoint
consumer (every occurrence of the five field hashes in `.text` is a
registration or a shared accessor), and the retarget stage that would name
the rig the clip speaks is open. `ow-scene` places no weapons; the measured
material (the FP entity's child array names the weapon twice; the FP model's
MSTU carries a hardpoint on each of skeleton bones 44 and 74) stays in
[`formats/animation.md`](formats/animation.md) and `ow-tank::hardpoint` for
the reader that opens it next.

**The eye-height id** sat on the viewer's `1.75 m` constant, which was never a
stand-in for a client constant — the client has none; its camera height is the
animated first-person node's own `+0x1350` Y (`UpdateFirstPersonCameraPose`,
`0x140997b90`). The constant is now documented as the viewer's own spawn
height only; nothing on a client path reads it.

**The rig-attitude id** sat on the viewer rotating the whole view-model rig by
the camera's pitch. There is no per-bone pitch distribution in the camera
path: `ApplyFirstPersonCamera` (`0x14096c5b0`) copies the first-person node's
basis into the camera verbatim and `UpdateFirstPersonCameraPose`
(`0x140997b90`) zeroes the descriptor offset, so any pitch split lives inside
the FP clip, which is unread. The pitch term is deleted:
`Scene::view_model_matrix` carries the character's yaw only, and the read
rule (no offset, no pitch) is written into the function. The rig attitude
comes back only when the FP clip is read.

## Presentation

| id | what deviates | removal |
|---|---|---|
| `FIT-PRE-01` | White material placeholder where content is missing. | Keep as an explicit missing-content display, never as client behaviour. |
