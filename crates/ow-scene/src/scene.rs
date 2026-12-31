//! The assembled scene: shared buffers, draws, instances and the hero rig.

use glam::{Mat4, Quat, Vec3};

use crate::config::EYE_HEIGHT;
use crate::geometry::{Draw, Instance, Vertex};
use crate::texture::SceneTexture;

pub struct Scene {
    /// The placeholder bound where a draw has no readable material: white by
    /// default, a UV checker under `--uv-check` so an untextured surface cannot
    /// be mistaken for a textured one.
    // FIT-PRE-01: materials: white placeholder where the key is missing
    pub placeholder: SceneTexture,
    pub vertices: Vec<Vertex>,
    pub indices: Vec<u32>,
    pub instances: Vec<Instance>,
    pub draws: Vec<Draw>,
    /// Slot 0 is always white; a prop that has no readable material points at
    /// it, and the viewers say so rather than tinting it to look finished.
    pub textures: Vec<SceneTexture>,
    pub placements: usize,
    pub models_loaded: usize,
    /// Where the camera starts, and which way it faces.
    pub eye: Vec3,
    pub yaw: f32,
    pub pitch: f32,
    /// The instance index a hero model was placed at, so a viewer can move it
    /// (the player's own body, once animation drives it) without rebuilding.
    pub hero_instance: Option<usize>,
    /// The instance a **view model** was placed at, when one was: a
    /// first-person pass moves this every frame (see
    /// [`Scene::view_model_matrix`]).
    pub view_model_instance: Option<usize>,
    /// The hero model and base-colour texture the placement resolved, for a
    /// caller's report.
    pub hero_model: u64,
    pub hero_texture_guid: u64,
    /// An animation clip loaded with `--clip <guid>`, parsed as far as the
    /// verified parts go ([`ow_tank::clip::Clip`]). Kept so the pass that
    /// evaluates its payload has the data at hand; nothing consumes its body yet.
    pub clip: Option<ow_tank::clip::Clip>,
    pub clip_guid: u64,
    /// The joint palette the vertex shader reads: slot 0 is always the
    /// identity (what an unskinned vertex uses), then one matrix per bone. In
    /// bind pose they are all the identity, which is why the file's own bind
    /// pose and a posed skeleton go down the same path. A hero owns the tail
    /// it uploads (base 1 on an empty scene, or appended past the map models'
    /// pool); map models share the identity pool at base 1, which is exact in
    /// bind pose and keeps every joint index valid.
    pub joints: Vec<[[f32; 4]; 4]>,
    /// Where the hero's palette starts inside `joints`: 1 when the scene was
    /// empty (the hero replaced the placeholder), or the identity pool's size
    /// when the map models grew it first. A per-frame re-pose must write its
    /// matrices at this base, not at 1, or the hero reads map-identity slots
    /// and the pool slots take hero bones.
    pub hero_joint_base: u32,
    /// The pose applied, as `(bone, axis, degrees)`, for the report.
    pub pose: Vec<(usize, char, f32)>,
    /// The skin the hero was drawn with, for a viewer that wants to pose it.
    pub skin: Option<ow_tank::skin::Skin>,
    /// The hero mesh's skeleton bone ids, index-aligned with [`Scene::skin`].
    /// A clip names its records by bone **id**, so the record→bone join needs
    /// this list ([`ow_tank::skeleton::parse_model`]'s `ids`).
    pub hero_ids: Vec<u32>,
    /// The live animation channel, when `--anim` asked for one. It samples a
    /// clip onto the hero's own rig every frame ([`Scene::animate`]).
    pub animation: Option<HeroAnimation>,
    /// The **model asset GUID** the hero's skin was built from, when a
    /// hero/view-model was placed. The animation feed pairs a clip's bone IDs
    /// (`Skeleton::ids`) against this model's skeleton, so the record→bone
    /// join can name them (the blend-card family's records carry per-bone
    /// pose blocks).
    pub hero_model_guid: Option<u64>,
    /// Every placement origin, for picking viewpoints.
    pub(crate) origins: Vec<Vec3>,
}

impl Scene {
    /// Advance the hero's animation by `dt` seconds and rewrite its joint
    /// palette in place. Returns `true` when it wrote a palette.
    ///
    /// Every rule applied here is the read one (`docs/formats/animation.md`):
    ///
    /// * the clip is sampled at a time wrapped by the client's own
    ///   `AnimTimeWrap` over `[0, frames]` ([`ow_tank::clip::BlendPose`]'s
    ///   `frame_at`), with linear position keys and slerped rotation keys;
    /// * a record names a bone **by id**, so the join is the clip's own id
    ///   against the model skeleton's `ids` — records that name no bone on this
    ///   rig are dropped, never re-packed;
    /// * the pose replaces the bind's **local** matrix, `T(t)·R(q)·S(bind)`,
    ///   and the chain composes once over the parent table
    ///   ([`ow_tank::skin::Skin::posed_world_full`]);
    /// * the skinning matrix is `world × inverse_bind`.
    ///
    /// Nothing here mixes clips: the layer machine that would is open, so a
    /// blend-set item whose tree mixes several is played as its one selected
    /// clip and the report says which.
    pub fn animate(&mut self, dt: f32) -> bool {
        let Some(skin) = self.skin.as_ref() else {
            return false;
        };
        let Some(anim) = self.animation.as_mut() else {
            return false;
        };
        if self.hero_ids.is_empty() {
            return false;
        }
        anim.seconds += dt.max(0.0);
        if anim.duration > 0.0 && anim.seconds > anim.duration {
            // A loop, not a clamp: the clip's own wrap is over its frames, and
            // this keeps the phase from growing without bound.
            anim.seconds %= anim.duration;
        }
        let seconds = anim.seconds;
        let mut rotations: Vec<Option<glam::Quat>> = vec![None; skin.local.len()];
        let mut translations: Vec<Option<glam::Vec3>> = vec![None; skin.local.len()];
        for record in 0..anim.source.records() {
            let Some((bone, (rotation, translation))) =
                anim.source.skin_pose(record, seconds, &self.hero_ids)
            else {
                continue;
            };
            if bone >= rotations.len() {
                continue;
            }
            if let Some(rotation) = rotation {
                rotations[bone] = Some(rotation);
            }
            if let Some(translation) = translation {
                translations[bone] = Some(translation);
            }
        }
        // A channel the clip does not name keeps the bind's own value: the pose
        // replaces the local *matrix*, so both halves are supplied or the bone
        // is left alone entirely.
        let bind: Vec<(glam::Vec3, glam::Quat, glam::Vec3)> = skin
            .local
            .iter()
            .map(|l| l.to_scale_rotation_translation())
            .collect();
        let posed = |bone: usize| -> Option<(glam::Quat, glam::Vec3)> {
            if rotations[bone].is_none() && translations[bone].is_none() {
                return None;
            }
            let (_, bind_rotation, bind_translation) = bind[bone];
            Some((
                rotations[bone].unwrap_or(bind_rotation),
                translations[bone].unwrap_or(bind_translation),
            ))
        };
        let palette = skin.palette_full(&posed);
        let base = self.hero_joint_base as usize;
        let mut wrote = false;
        for (i, matrix) in palette.iter().enumerate() {
            if let Some(slot) = self.joints.get_mut(base + i) {
                *slot = matrix.to_cols_array_2d();
                wrote = true;
            }
        }
        wrote
    }

    pub fn empty() -> Scene {
        Scene {
            placeholder: SceneTexture::white(),
            vertices: Vec::new(),
            indices: Vec::new(),
            instances: Vec::new(),
            draws: Vec::new(),
            textures: vec![SceneTexture::white()],
            placements: 0,
            models_loaded: 0,
            eye: Vec3::new(0.0, 2.0, 0.0),
            yaw: 0.0,
            pitch: -0.1,
            hero_instance: None,
            view_model_instance: None,
            hero_model: 0,
            hero_texture_guid: 0,
            clip: None,
            clip_guid: 0,
            joints: vec![Mat4::IDENTITY.to_cols_array_2d()],
            hero_joint_base: 1,
            pose: Vec::new(),
            skin: None,
            hero_ids: Vec::new(),
            animation: None,
            hero_model_guid: None,
            origins: Vec::new(),
        }
    }

    /// Where the player's own body belongs for a given eye and look.
    ///
    /// The body's transform **is the character's**, and the client's own
    /// configuration is what says so: all twelve `firstPerson.*` offsets default
    /// to `0.0` (a packed defaults array at v2b `0x7ff7c89d1ae0`, one float per
    /// var — read by `dev/fp_table.py`), so the view model is drawn where the
    /// character is drawn, with nothing added. Three details follow from the
    /// read of the model and the camera path rather than from a guess:
    ///
    /// * **Origin at the feet.** The rig's own bind pose puts the feet at y = 0
    ///   and the neck at **1.7104 m** (`ow-tank-skel --guid 0x0d00000000000137`)
    ///   — the constant both rigs share. With `EYE_HEIGHT` 1.75 the eyes sit
    ///   4 cm above that bone, which is anatomically right and a check on the
    ///   constant rather than an input to it.
    /// * **No half turn.** The rig's forward is its **+Z**, like the character
    ///   model's: its weapon bone is at `(0, 1.7104, +0.40)` in the model's own
    ///   space. An earlier version of this function added π (from a note that the
    ///   *mesh* extends to −z), which is what pointed the arms backwards.
    /// * **No pitch.** The rig carries the character's own heading only — the
    ///   yaw. The camera path reads it straight: the client's FP camera takes
    ///   the first-person animation node's basis **verbatim** and applies no
    ///   offset (`UpdateFirstPersonCameraPose`, `0x140997b90`, zeroes the
    ///   descriptor offset; `ApplyFirstPersonCamera`, `0x14096c5b0`, copies the
    ///   node's own 4x4), so **any pitch split lives inside the FP clip, which
    ///   is unread** — the rig is never pitched by the camera's look. A
    ///   per-frame pitch would be a stand-in the project rules forbid.
    pub fn view_model_matrix(eye: Vec3, yaw: f32) -> Mat4 {
        let rotation = Quat::from_rotation_y(yaw);
        let facing = Mat4::from_rotation_translation(rotation, eye);
        facing * Mat4::from_translation(Vec3::new(0.0, -EYE_HEIGHT, 0.0))
    }

    /// The texture slot for a GUID, adding it to the table if it is new.
    pub(crate) fn texture_slot(&mut self, guid: u64) -> u32 {
        if guid == 0 {
            return 0;
        }
        if let Some(i) = self.textures.iter().position(|t| t.guid == guid) {
            return i as u32;
        }
        self.textures.push(SceneTexture::white());
        (self.textures.len() - 1) as u32
    }

    /// A spread of viewpoints through the placements, for looking a map over.
    ///
    /// The camera stays at the map's eye height: many placement origins are on
    /// walls, ceilings or the ground under the room, and a tour that used the
    /// origin's own y axis spent half its views inside geometry. The x/z still
    /// comes from the placements, so the tour walks the map rather than
    /// clustering at the start.
    pub fn tour_points(&self, count: usize) -> Vec<Vec3> {
        if self.origins.is_empty() {
            return vec![self.eye];
        }
        let step = (self.origins.len() / count.max(1)).max(1);
        self.origins
            .iter()
            .step_by(step)
            .take(count)
            .map(|v| Vec3::new(v.x, self.eye.y, v.z))
            .collect()
    }

    /// A copy of the scene's geometry seen from somewhere else.
    pub fn view_from(eye: Vec3, yaw: f32) -> Scene {
        let mut scene = Scene::empty();
        scene.eye = eye;
        scene.yaw = yaw;
        scene.pitch = -0.15;
        scene
    }

    pub fn triangle_count(&self) -> usize {
        self.draws
            .iter()
            .map(|d| (d.index_count / 3) as usize * d.instance_count as usize)
            .sum()
    }

    /// Point the camera's look at a world position.
    ///
    /// The hero's placement turns the model to the camera's heading, so the look
    /// has to be known first.
    pub(crate) fn aim_at(&mut self, target: Vec3) {
        let d = target - self.eye;
        if d.length_squared() > 1e-6 {
            self.yaw = d.x.atan2(d.z);
            self.pitch = (d.y / d.length()).asin();
        }
    }
}

/// A live animation channel on the hero: one clip, sampled onto the hero's own
/// rig every frame by [`Scene::animate`].
///
/// Everything it applies is read (`docs/formats/animation.md`): the sampler's
/// key lerp / slerp over the client's `AnimTimeWrap`, the pose as a **local**
/// transform that replaces the bind's own, one compose pass over the parent
/// table, and the skinning matrix `world × inverse_bind`. What it does *not*
/// claim is the layer machine: a clip is sampled directly, so a blend-tree
/// item whose tree mixes several clips is played as its one selected clip.
#[derive(Debug, Clone)]
pub struct HeroAnimation {
    /// The clip being played (a type-`0x00A` asset).
    pub clip: u64,
    /// Why this clip — the read rule that named it, in words.
    pub why: String,
    /// Seconds into the clip.
    pub seconds: f32,
    /// The clip's length, for the report.
    pub duration: f32,
    pub(crate) source: ow_tank::clip::BlendPose,
}

impl HeroAnimation {
    /// Where in its loop the clip is, in `[0, 1)`.
    pub fn phase(&self) -> f32 {
        if self.duration <= 0.0 {
            0.0
        } else {
            (self.seconds / self.duration).fract()
        }
    }
}
