//! Vertex/index geometry, instancing transforms, skinning lanes and collision.
//!
//! Turning map chunks and models into something the GPU can draw: a map is a set
//! of chunks; a chunk is a set of placements; a placement is a model and a
//! transform. The obvious way to build that is to expand every placement into
//! its own copy of the model's vertices -- and it is the wrong way, because a
//! map places the same prop hundreds of times. Expanding one map reached 17 GB
//! of vertices.
//!
//! So each model is stored once and drawn once per placement, with the
//! transform supplied per instance. Instances are grouped by model, which keeps
//! it to one draw call per distinct model rather than one per placement.

use glam::{Mat4, Quat, Vec3};
use ow_tank::GameData;

use crate::diagnostics::SkinStats;
use crate::error::Result;
use crate::material::hero_look_slots;
use crate::scene::Scene;

#[repr(C)]
#[derive(Clone, Copy, bytemuck::Pod, bytemuck::Zeroable)]
pub struct Vertex {
    pub position: [f32; 3],
    pub normal: [f32; 3],
    /// The model's first texcoord set. The vertex data carries two; the second
    /// is a lightmap/detail set nothing reads yet, so it is not carried here.
    pub uv: [f32; 2],
    /// Four entries into the scene's joint palette, **offset by one**: slot 0
    /// is the identity, so an unskinned vertex (a map prop) is
    /// `[1, 0, 0, 0]` with weights `[255, 0, 0, 0]` and the shader leaves it
    /// where it is without any second code path.
    pub joints: [u8; 4],
    /// Blend weights, `255` = 1.0 (the file stores them summing to exactly 255).
    pub weights: [u8; 4],
}

impl Default for Vertex {
    fn default() -> Vertex {
        Vertex {
            position: [0.0; 3],
            normal: [0.0; 3],
            uv: [0.0; 2],
            joints: [1, 0, 0, 0],
            weights: [255, 0, 0, 0],
        }
    }
}

/// A model's slice of the shared vertex and index buffers.
#[derive(Debug, Clone, Copy)]
pub struct Draw {
    pub first_index: u32,
    pub index_count: u32,
    /// Added to every index, so one buffer can hold every model.
    pub base_vertex: i32,
    pub instance_start: u32,
    pub instance_count: u32,
    /// Index into [`Scene::textures`]; 0 is the untextured white slot, which is
    /// what every map prop gets while the material keys are missing.
    pub texture: u32,
    /// The model this came from, for reporting.
    #[allow(dead_code)]
    pub model: u64,
}

#[repr(C)]
#[derive(Clone, Copy, bytemuck::Pod, bytemuck::Zeroable)]
pub struct Instance {
    pub model: [[f32; 4]; 4],
}

/// The joint/weight lanes for one vertex of a skinned mesh.
///
/// Raw indices go through the skeleton's Lookup table ([`ow_tank::skin`]):
/// a bound lane points at `base + bone` in the scene palette and an unbound
/// one (past the table, or through its `0xFFFF` hole) is zeroed, so the
/// shader's all-zero guard holds the vertex in bind pose instead of dragging
/// it onto a guessed bone. An unskinned vertex keeps the identity default.
///
/// The submesh `BoneIdOffset` term the reference adds before the Lookup is not
/// surfaced by the model reader, so raws map directly; `docs/formats/animation.md`
/// records that as the remaining gap.
pub(crate) fn skinned_lanes(
    skin: &ow_tank::skin::Skin,
    base: u32,
    mesh: &ow_tank::model::Mesh,
    vertex: usize,
    stats: &mut SkinStats,
) -> ([u8; 4], [u8; 4]) {
    let fallback = ([1u8, 0, 0, 0], [255u8, 0, 0, 0]);
    let (Some(raw), Some(weights)) = (
        mesh.bone_indices.get(vertex),
        mesh.blend_weights.get(vertex),
    ) else {
        return fallback;
    };
    if weights.iter().all(|w| *w == 0) {
        return fallback;
    }
    stats.vertices += 1;
    let mut joints = [0u8; 4];
    let mut out_weights = *weights;
    for lane in 0..4 {
        if skin.bone_of(raw[lane]).is_some() {
            joints[lane] = skin.joint_slot(base, raw[lane]);
        } else {
            joints[lane] = 0;
            out_weights[lane] = 0;
            stats.unmapped_lanes += 1;
        }
    }
    (joints, out_weights)
}

/// Grow the scene's joint palette with identity slots up to and including
/// `need`.
///
/// Map models have no posed palette of their own, and in bind pose every
/// skinning matrix is the identity, so they share one pool of identity slots
/// at palette base 1 rather than one palette each. The pool never exceeds the
/// 256 slots a `u8` joint index can name; lanes past it fall back per lane.
pub(crate) fn ensure_identity_pool(scene: &mut Scene, need: u32) {
    while (scene.joints.len() as u32) <= need.min(255) && scene.joints.len() < 256 {
        scene.joints.push(Mat4::IDENTITY.to_cols_array_2d());
    }
}

/// The highest palette slot a model's skinned meshes name, if any lane maps.
///
/// `None` is "no palette needed": no skeleton, `--no-skin`, or no mapped lane
/// anywhere — the model draws on the identity default like any other prop.
pub(crate) fn model_palette_need(
    skin: Option<&ow_tank::skin::Skin>,
    meshes: &[&ow_tank::model::Mesh],
) -> Option<u32> {
    let skin = skin?;
    let mut top = 0u32;
    let mut any = false;
    for mesh in meshes {
        if !mesh.skinned {
            continue;
        }
        for raw in &mesh.bone_indices {
            for lane in raw {
                if let Some(bone) = skin.bone_of(*lane) {
                    top = top.max(1 + bone as u32);
                    any = true;
                }
            }
        }
    }
    any.then_some(top)
}

/// A model's skeleton the way the hero path builds it: the file's own
/// hierarchy, or the cloth fake hierarchy where the model carries cloth.
pub(crate) fn model_skin(model_bytes: &[u8]) -> Option<ow_tank::skin::Skin> {
    let skeleton = ow_tank::skeleton::parse_model(model_bytes).ok()?;
    Some(match ow_tank::cloth::parse(model_bytes) {
        Ok(cloth) => ow_tank::skin::Skin::from_skeleton_with_cloth(&skeleton, &cloth),
        Err(_) => ow_tank::skin::Skin::from_skeleton(&skeleton),
    })
}

/// One submesh of a model loaded once and drawn once per placement group.
pub(crate) struct MapMeshRange {
    pub(crate) first_index: u32,
    pub(crate) index_count: u32,
    pub(crate) base_vertex: i32,
    pub(crate) material_id: u64,
}

/// A model's drawable submeshes, already appended to the scene's shared
/// vertex/index buffers.
pub(crate) struct MapModelGeometry {
    pub(crate) meshes: Vec<MapMeshRange>,
}

/// Append one model's finest LOD to the scene and return its submesh ranges.
///
/// Map models have no posed palette of their own; a skinned one shares the
/// scene's bind-pose identity pool, exactly as the previous chunk path did.
pub(crate) fn map_model_geometry(
    scene: &mut Scene,
    data: &GameData,
    model_guid: u64,
    no_skin: bool,
    skin_stats: &mut SkinStats,
) -> Result<Option<MapModelGeometry>> {
    let bytes = data
        .open_asset(model_guid)
        .map_err(|e| format!("model 0x{model_guid:016x}: {e}"))?;
    let loader = |g: u64| data.open_asset(g).ok();
    let model = ow_tank::model::parse(&bytes, &loader)
        .map_err(|e| format!("model 0x{model_guid:016x}: {e}"))?;
    let use_meshes = model.finest_level();
    let skin = if no_skin { None } else { model_skin(&bytes) };
    let joint_base = match model_palette_need(skin.as_ref(), &use_meshes) {
        Some(top) => {
            ensure_identity_pool(scene, top);
            skin_stats.models += 1;
            1u32
        }
        None => 0,
    };

    let mut meshes = Vec::new();
    for mesh in use_meshes {
        let first_index = scene.indices.len() as u32;
        let base = scene.vertices.len() as u32;
        for (i, position) in mesh.positions.iter().enumerate() {
            let normal = mesh.normals.get(i).copied().unwrap_or([0.0, 1.0, 0.0]);
            let uv = mesh
                .uv_sets
                .first()
                .and_then(|set| set.get(i))
                .copied()
                .unwrap_or([0.0, 0.0]);
            let (joints, weights) = if joint_base > 0 && mesh.skinned {
                skinned_lanes(
                    skin.as_ref().expect("pool implies a skeleton"),
                    joint_base,
                    mesh,
                    i,
                    skin_stats,
                )
            } else {
                ([1u8, 0, 0, 0], [255u8, 0, 0, 0])
            };
            scene.vertices.push(Vertex {
                position: *position,
                normal,
                uv,
                joints,
                weights,
            });
        }
        for index in &mesh.indices {
            scene.indices.push(*index);
        }
        let index_count = scene.indices.len() as u32 - first_index;
        if index_count == 0 {
            scene.vertices.truncate(base as usize);
            continue;
        }
        meshes.push(MapMeshRange {
            first_index,
            index_count,
            base_vertex: base as i32,
            material_id: model.materials.get(mesh.material).copied().unwrap_or(0),
        });
    }
    Ok((!meshes.is_empty()).then_some(MapModelGeometry { meshes }))
}

/// Append one model's geometry to the scene, one draw per submesh, each with the
/// texture its *material* resolves to.
///
/// This is the hero path: a model placed by the viewer rather than by a chunk.
/// A submesh's material is the model's own material id (`MDLC`), looked up in
/// the look the caller passes — the chain `docs/formats/materials.md` closes.
/// Materials whose assets are not decryptable on this install (most of them:
/// type `0x008` is 16 of 2000 readable, and the hero's biggest submesh is one
/// of the blocked ones) leave their submesh on the white placeholder, and the
/// report says how many.
pub(crate) fn add_model(
    scene: &mut Scene,
    data: &GameData,
    model_guid: u64,
    matrix: Mat4,
    look: u64,
    no_skin: bool,
    skin: Option<&ow_tank::skin::Skin>,
    joint_base: u32,
    rigid: bool,
    report: &mut Vec<String>,
) -> Result<usize> {
    let bytes = data
        .open_asset(model_guid)
        .map_err(|e| format!("model 0x{model_guid:016x}: {e}"))?;
    let loader = |g: u64| data.open_asset(g).ok();
    let model = ow_tank::model::parse(&bytes, &loader)
        .map_err(|e| format!("model 0x{model_guid:016x}: {e}"))?;

    let look_slots = hero_look_slots(scene, data, look, report);

    let instance = scene.instances.len();
    scene.instances.push(Instance {
        model: matrix.to_cols_array_2d(),
    });

    let vertex_base = scene.vertices.len() as u32;
    let mut total_vertices = 0u32;
    let mut total_indices = 0u32;
    let mut textured_meshes = 0usize;
    let mut placeholder_meshes = 0usize;
    let mut skin_stats = SkinStats::default();
    let use_meshes = model.finest_level();
    for mesh in &use_meshes {
        let first_index = scene.indices.len() as u32;
        // `base` is this submesh's first vertex, absolute in the shared buffer;
        // the indices stay **relative to the submesh** and `base_vertex` adds
        // the offset at draw time, which is the convention the map path uses.
        // Writing absolute indices here *and* setting `base_vertex` counted the
        // offset twice: every submesh after the first read the wrong vertices,
        // and the last ones (the head) read past the buffer and vanished.
        let base = scene.vertices.len() as u32;
        for (i, position) in mesh.positions.iter().enumerate() {
            let normal = mesh.normals.get(i).copied().unwrap_or([0.0, 1.0, 0.0]);
            let uv = mesh
                .uv_sets
                .first()
                .and_then(|set| set.get(i))
                .copied()
                .unwrap_or([0.0, 0.0]);
            // Bone indices go through the skeleton's Lookup table onto the
            // palette at `joint_base`, so slot 0 stays the identity an
            // unskinned vertex points at. A submesh that carries no blend
            // weights — 6 of Tracer's 9 — keeps that identity: taking its
            // (empty) weights as authoritative would skin it with the zero
            // matrix and collapse it onto the origin, which is how the head
            // disappeared once. Lanes the Lookup cannot map are zeroed, so
            // the shader's all-zero guard holds them in bind pose.
            let (joints, weights) = if rigid {
                // A rigid attachment (the FP weapon) is drawn in its own bind
                // mesh under the instance placement: palette slot 0 is the
                // identity, so every lane points there.
                ([0u8, 0, 0, 0], [255u8, 0, 0, 0])
            } else if mesh.skinned && !no_skin {
                match skin {
                    Some(skin) => skinned_lanes(skin, joint_base, mesh, i, &mut skin_stats),
                    // No skeleton: the identity default, which is bind-exact.
                    // The old path wrote the raw indices here, which indexed
                    // past a one-slot palette.
                    None => ([1u8, 0, 0, 0], [255u8, 0, 0, 0]),
                }
            } else {
                ([1u8, 0, 0, 0], [255u8, 0, 0, 0])
            };
            scene.vertices.push(Vertex {
                position: *position,
                normal,
                uv,
                joints,
                weights,
            });
        }
        for index in &mesh.indices {
            scene.indices.push(*index);
        }
        let index_count = scene.indices.len() as u32 - first_index;
        if index_count == 0 {
            scene.vertices.truncate(base as usize);
            continue;
        }
        let id = model.materials.get(mesh.material).copied().unwrap_or(0);
        let slot = look_slots.slots.get(&id).copied().unwrap_or(0);
        if slot == 0 {
            placeholder_meshes += 1;
        } else {
            textured_meshes += 1;
        }
        // The *scene's* copy of the vertices, so a collapse in this path (not in
        // the model reader) is visible as a zero-extent extent.
        let mut lo = [f32::MAX; 3];
        let mut hi = [f32::MIN; 3];
        for v in &scene.vertices[base as usize..] {
            for a in 0..3 {
                lo[a] = lo[a].min(v.position[a]);
                hi[a] = hi[a].max(v.position[a]);
            }
        }
        let skinned_here = !rigid && mesh.skinned && !no_skin && skin.is_some();
        report.push(format!(
            "  submesh {:>2}: material id 0x{id:016x}, {} tris, extent ({:.3},{:.3},{:.3})..({:.3},{:.3},{:.3}), {}skinned -> {}",
            report.len(),
            index_count / 3,
            lo[0], lo[1], lo[2], hi[0], hi[1], hi[2],
            if skinned_here { "" } else { "un" },
            if slot == 0 {
                "placeholder (no readable material)".to_string()
            } else {
                let t = &scene.textures[slot as usize];
                format!("texture 0x{:016x} ({}x{} {})", t.guid, t.width, t.height, t.format)
            }
        ));
        total_vertices += scene.vertices.len() as u32 - base;
        total_indices += index_count;
        scene.draws.push(Draw {
            first_index,
            index_count,
            base_vertex: base as i32,
            instance_start: instance as u32,
            instance_count: 1,
            texture: slot,
            model: model_guid,
        });
    }
    if total_indices == 0 {
        scene.vertices.truncate(vertex_base as usize);
        return Err(format!("model 0x{model_guid:016x} has no drawable submesh"));
    }
    report.push(format!(
        "model 0x{model_guid:016x}: {total_vertices} vertices, {} triangles; {textured_meshes} of {} submeshes have a base-colour texture, {placeholder_meshes} on the placeholder — of {} look materials {} are not readable on this install, {} name no colour map, {} name only a flat fill and {} id(s) are ambiguous, so those surfaces are *untextured by design*; {} skinned vertices, {} unmapped lane(s) held at identity",
        total_indices / 3,
        use_meshes.len(),
        look_slots.materials,
        look_slots.unreadable,
        look_slots.data_maps,
        look_slots.flat,
        look_slots.ambiguous,
        skin_stats.vertices,
        skin_stats.unmapped_lanes,
    ));
    Ok(instance)
}

/// A transform from a placeable or a model-group entry: translate, rotate,
/// scale.
///
/// The rotation is stored as a quaternion in x, y, z, w order, which is what
/// the file holds.
pub(crate) fn transform_matrix(translation: [f32; 3], scale: [f32; 3], rotation: [f32; 4]) -> Mat4 {
    let translation = Vec3::from_array(translation);
    let scale = Vec3::from_array(scale);
    let raw = Quat::from_xyzw(rotation[0], rotation[1], rotation[2], rotation[3]);
    // A placement with no rotation stores four zeroes, which is not a unit
    // quaternion; normalising it would produce NaN and lose the whole model.
    let rotation = if raw.length_squared() > 1e-6 {
        raw.normalize()
    } else {
        Quat::IDENTITY
    };
    Mat4::from_scale_rotation_translation(scale, rotation, translation)
}

/// A placement's transform: translate, rotate, scale.
pub(crate) fn placement_matrix(p: &ow_tank::mapchunk::Placeable) -> Mat4 {
    transform_matrix(p.translation, p.scale, p.rotation)
}

/// Downward collision against the map geometry, coarse but real.
///
/// The grid buckets triangles by their xz extent at four-metre cells, so a
/// ground query touches the triangles near a column rather than every triangle
/// of a map. This is *not* a full character controller's collision -- walls,
/// ledges and slopes are not resolved -- but the floor a mover settles on comes
/// from the geometry the install shipped, not from a flat plane.
pub struct Collider {
    pub(crate) cells: std::collections::HashMap<(i32, i32), Vec<[Vec3; 3]>>,
}

impl Collider {
    /// A collider with no triangles: ground falls back to the flat floor.
    pub fn empty() -> Collider {
        Collider {
            cells: std::collections::HashMap::new(),
        }
    }

    /// Clamp one position coordinate to the client's world limit.
    ///
    /// Client law (`FUN_140c4d5a0`, "Invalid Entity Position"): a coordinate
    /// beyond +/-45000 is pulled to the limit and a NaN becomes zero, so a
    /// corrupt placement cannot poison the grid keys the way it could on the
    /// client's raw float math.
    fn sanitize_position(v: [f32; 3]) -> [f32; 3] {
        let mut out = v;
        for c in &mut out {
            if c.is_nan() {
                *c = 0.0;
            } else if *c > 45000.0 {
                *c = 45000.0;
            } else if *c < -45000.0 {
                *c = -45000.0;
            }
        }
        out
    }

    /// Bucket every triangle of the scene into grid cells.
    pub fn build(scene: &Scene) -> Collider {
        let cell = 4.0f32;
        let mut cells: std::collections::HashMap<(i32, i32), Vec<[Vec3; 3]>> =
            std::collections::HashMap::new();
        let len = scene.vertices.len();
        let mut model_failures = 0usize;
        for idx in scene.indices.chunks_exact(3) {
            // An index past the vertex list would panic below; skip the
            // triangle and report it like unreadable models elsewhere.
            if (idx[0] as usize) >= len || (idx[1] as usize) >= len || (idx[2] as usize) >= len {
                model_failures += 1;
                continue;
            }
            let a = Self::sanitize_position(scene.vertices[idx[0] as usize].position);
            let b = Self::sanitize_position(scene.vertices[idx[1] as usize].position);
            let c = Self::sanitize_position(scene.vertices[idx[2] as usize].position);
            let tri = [
                Vec3::from_array(a),
                Vec3::from_array(b),
                Vec3::from_array(c),
            ];
            let min_x = a[0].min(b[0]).min(c[0]);
            let max_x = a[0].max(b[0]).max(c[0]);
            let min_z = a[2].min(b[2]).min(c[2]);
            let max_z = a[2].max(b[2]).max(c[2]);
            let gx0 = (min_x / cell).floor() as i32;
            let gx1 = (max_x / cell).floor() as i32;
            let gz0 = (min_z / cell).floor() as i32;
            let gz1 = (max_z / cell).floor() as i32;
            for gx in gx0..=gx1 {
                for gz in gz0..=gz1 {
                    cells.entry((gx, gz)).or_default().push(tri);
                }
            }
        }
        if model_failures > 0 {
            eprintln!("{model_failures} triangle(s) with bad indices skipped");
        }
        Collider { cells }
    }

    /// Highest triangle top under `(x, z)` below `from`, or the fallback floor.
    ///
    /// The fallback is only for a point with no triangle below `from`: seeding
    /// the search with it would make every real floor lower than 2 m
    /// unreachable, which is most of a map's ground.
    pub fn ground_at(&self, x: f32, z: f32, from: f32) -> f32 {
        const CELL: f32 = 4.0;
        let key = ((x / CELL).floor() as i32, (z / CELL).floor() as i32);
        const FALLBACK: f32 = 2.0;
        let mut best = f32::NEG_INFINITY;
        if let Some(tris) = self.cells.get(&key) {
            for tri in tris {
                if let Some(h) = tri_top_y(tri, x, z) {
                    // The mover stands on surfaces below its eye.
                    if h <= from && h > best {
                        best = h;
                    }
                }
            }
        }
        if best == f32::NEG_INFINITY {
            FALLBACK
        } else {
            best
        }
    }

    /// Cells touched, for a load report.
    pub fn cell_count(&self) -> usize {
        self.cells.len()
    }
}

/// Barycentric top height of a triangle at an `(x, z)` point, if the point is
/// inside its xz projection.
fn tri_top_y(tri: &[Vec3; 3], x: f32, z: f32) -> Option<f32> {
    let [a, b, c] = tri;
    let (x1, z1) = (b[0] - a[0], b[2] - a[2]);
    let (x2, z2) = (c[0] - a[0], c[2] - a[2]);
    let denom = x1 * z2 - z1 * x2;
    if denom.abs() < 1e-8 {
        return None;
    }
    let (dx, dz) = (x - a[0], z - a[2]);
    let u = (dx * z2 - dz * x2) / denom;
    let v = (x1 * dz - z1 * dx) / denom;
    if u < -0.02 || v < -0.02 || u + v > 1.02 {
        return None;
    }
    Some(a[1] + u * (b[1] - a[1]) + v * (c[1] - a[1]))
}
