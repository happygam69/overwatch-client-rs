//! Scene construction: install resolution, map/chunk paths and hero placement.

use std::collections::HashMap;

use glam::{Mat4, Quat, Vec3};
use ow_tank::mapchunk::{MapChunk, Placeable};
use ow_tank::world::{MapSelection, MapWorld};
use ow_tank::{guid, GameData, ManifestSelector};

use crate::config::{
    animation_request, arg, flag, parse_pose, parse_vec3, AnimRequest, EYE_HEIGHT,
};
use crate::diagnostics::{self, MaterialStats, SkinStats};
use crate::error::Result;
use crate::geometry::{
    add_model, ensure_identity_pool, map_model_geometry, model_palette_need, model_skin,
    placement_matrix, skinned_lanes, transform_matrix, Draw, Instance, MapModelGeometry, Vertex,
};
use crate::material::look_texture_slots;
use crate::scene::{HeroAnimation, Scene};
use crate::texture::SceneTexture;
use crate::world::{CameraSource, LoadedScene};

/// Frame a map scene: the median placement origin, with `--at`, `--look-at`
/// and `--overview` exactly as the previous map path defined them.
fn frame_map(
    scene: &mut Scene,
    args: &[String],
    origins: &[Vec3],
    bounds: Option<([f32; 3], [f32; 3])>,
) -> CameraSource {
    let (min, max) = bounds
        .map(|(a, b)| (Vec3::from_array(a), Vec3::from_array(b)))
        .unwrap_or_else(|| {
            let mut min = Vec3::splat(f32::MAX);
            let mut max = Vec3::splat(f32::MIN);
            for o in origins {
                min = min.min(*o);
                max = max.max(*o);
            }
            (min, max)
        });
    let size = max - min;
    let centroid = if origins.is_empty() {
        (min + max) * 0.5
    } else {
        let mut xs: Vec<f32> = origins.iter().map(|v| v.x).collect();
        let mut ys: Vec<f32> = origins.iter().map(|v| v.y).collect();
        let mut zs: Vec<f32> = origins.iter().map(|v| v.z).collect();
        xs.sort_by(f32::total_cmp);
        ys.sort_by(f32::total_cmp);
        zs.sort_by(f32::total_cmp);
        let mid = origins.len() / 2;
        Vec3::new(xs[mid], ys[mid], zs[mid])
    };
    let explicit_at = arg(args, "--at").and_then(parse_vec3);
    scene.eye = explicit_at.unwrap_or(centroid);
    scene.yaw = if size.x >= size.z {
        0.0
    } else {
        std::f32::consts::FRAC_PI_2
    };
    if let Some(target) = arg(args, "--look-at").and_then(parse_vec3) {
        scene.aim_at(target);
    }
    let mut source = if explicit_at.is_some() {
        CameraSource::ExplicitAt
    } else {
        CameraSource::DefaultMedian
    };
    if args.iter().any(|a| a == "--overview") {
        let centre = (min + max) * 0.5;
        let height = size.length() * 0.9;
        scene.eye = Vec3::new(centre.x, max.y + height, centre.z);
        scene.yaw = 0.0;
        scene.pitch = -1.2;
        source = CameraSource::Overview;
        println!(
            "overview from ({:.0}, {:.0}, {:.0})",
            scene.eye.x, scene.eye.y, scene.eye.z
        );
    }
    source
}

/// Build a resolved map scene through the client's chunk loader.
///
/// The chunk set is the resolver's own (`mapresolve::resolve_scene`): the
/// selected variation names a type-`0x002` scene map, and that map asset
/// stores some chunk references and synthesises the rest from the client's
/// table. No chunk is guessed by kind or proximity.
fn build_resolved_map(
    scene: &mut Scene,
    data: &GameData,
    resolved: &ow_tank::mapresolve::Scene,
    args: &[String],
) -> Result<CameraSource> {
    println!(
        "  chunks: {} requested, {} opened, {} unregistered, {} unopened; \
         {} placeables, {} model refs, {} entity refs",
        resolved.requested.len(),
        resolved.chunks.len(),
        resolved.unregistered.len(),
        resolved.unopened.len(),
        resolved.placeables,
        resolved.models,
        resolved.entities,
    );
    if !resolved.unregistered.is_empty() {
        return Err(format!(
            "the map scene is incomplete: {} requested chunk(s) are not registered: {}",
            resolved.unregistered.len(),
            resolved
                .unregistered
                .iter()
                .map(|g| format!("0x{g:016x}"))
                .collect::<Vec<_>>()
                .join(", ")
        ));
    }
    if !resolved.unopened.is_empty() {
        return Err(format!(
            "the map scene is incomplete: {} requested chunk(s) are registered but did not open: {}",
            resolved.unopened.len(),
            resolved
                .unopened
                .iter()
                .map(|g| format!("0x{g:016x}"))
                .collect::<Vec<_>>()
                .join(", ")
        ));
    }
    let mut chunks: Vec<(u64, u8, usize, usize)> = resolved
        .chunks
        .iter()
        .map(|c| (c.guid, c.kind, c.size, c.placeables()))
        .collect();
    chunks.sort_unstable();
    for (guid, kind, size, placeables) in &chunks {
        println!("  chunk 0x{guid:016x} kind 0x{kind:02x}: {size} B, {placeables} placeables");
    }
    if let Some((min, max)) = resolved.bounds {
        println!(
            "  bounds ({:.5}, {:.5}, {:.5}) .. ({:.5}, {:.5}, {:.5})",
            min[0], min[1], min[2], max[0], max[1], max[2]
        );
    }
    let mut placeables: Vec<&Placeable> = Vec::new();
    for chunk in &resolved.chunks {
        if let Some(parsed) = &chunk.chunk {
            placeables.extend(parsed.placeables.iter());
        }
    }
    build_map_placeables(scene, data, &placeables, args, resolved.bounds)
}

/// `--map <m_mapName>` and optional `--variation <index>`.
fn map_choice(args: &[String]) -> Result<Option<(&str, usize)>> {
    let Some(name) = arg(args, "--map") else {
        if arg(args, "--variation").is_some() {
            return Err("--variation requires --map".into());
        }
        return Ok(None);
    };
    let variation = match arg(args, "--variation") {
        Some(raw) => raw
            .parse::<usize>()
            .map_err(|_| format!("--variation: not a number: {raw}"))?,
        None => 0,
    };
    Ok(Some((name, variation)))
}

/// Load one map world through the same asset path the viewer uses.
fn load_map_world(
    data: &GameData,
    sources: &ow_tank::keytable::Sources,
    selection: MapSelection,
) -> Result<MapWorld> {
    let kinds = sources
        .chunk_kinds()
        .map_err(|e| format!("the client's chunk-kind table: {e}"))?;
    let classes = ow_tank::classreg::ClassRegistry::load_from_sources(sources);
    let class_ref = (!classes.is_empty()).then(|| classes.inner());
    MapWorld::load(data, &kinds, selection, class_ref).map_err(|e| e.to_string())
}

/// Print one retained map source.
fn print_map_source(source: &ow_tank::world::MapSource) {
    let selection = match &source.selection {
        ow_tank::world::SelectionKind::PracticeRange => {
            "practice range (viewer default)".to_string()
        }
        ow_tank::world::SelectionKind::Named { name, variation } => {
            format!("named map {name:?} variation {variation} (viewer default)")
        }
        ow_tank::world::SelectionKind::SceneMap(map) => {
            format!("scene map 0x{map:016x} (client level-load identity)")
        }
    };
    println!(
        "map: header {}, mapName {:?}, base map {}, mode {}, variation {}, scene map 0x{:016x} ({selection})",
        source
            .header
            .map(|g| format!("0x{g:016x}"))
            .unwrap_or_else(|| "-".into()),
        source.map_name.as_deref().unwrap_or("-"),
        source
            .base_map
            .map(|g| format!("0x{g:016x}"))
            .unwrap_or_else(|| "-".into()),
        source
            .game_mode
            .map(|g| format!(
                "0x{g:016x} ({})",
                source.mode_name.as_deref().unwrap_or("-")
            ))
            .unwrap_or_else(|| "-".into()),
        source
            .variation_index
            .map(|i| i.to_string())
            .unwrap_or_else(|| "-".into()),
        source.scene_map,
    );
    if source.header_matches > 1 {
        println!(
            "  note: {} header variations name this scene map; metadata left unattached",
            source.header_matches
        );
    }
}

/// Instance the model placeables from a resolved scene.
fn build_map_placeables(
    scene: &mut Scene,
    data: &GameData,
    placeables: &[&Placeable],
    args: &[String],
    playable_bounds: Option<([f32; 3], [f32; 3])>,
) -> Result<CameraSource> {
    let no_skin = args.iter().any(|a| a == "--no-skin");
    let mut order: Vec<(u64, u64)> = Vec::new();
    let mut groups: HashMap<(u64, u64), Vec<Instance>> = HashMap::new();
    let mut origins: Vec<Vec3> = Vec::new();
    for placeable in placeables {
        match &placeable.body {
            ow_tank::mapchunk::Body::ModelGroup(group) => {
                let Some(model) = placeable.model else {
                    continue;
                };
                if guid::type_of(model) != guid::types::MODEL {
                    continue;
                }
                for g in &group.groups {
                    let look = g.look.unwrap_or(0);
                    let key = (model, look);
                    let instances = match groups.entry(key) {
                        std::collections::hash_map::Entry::Vacant(e) => {
                            order.push(key);
                            e.insert(Vec::new())
                        }
                        std::collections::hash_map::Entry::Occupied(e) => e.into_mut(),
                    };
                    for entry in &g.entries {
                        instances.push(Instance {
                            model: transform_matrix(entry.translation, entry.scale, entry.rotation)
                                .to_cols_array_2d(),
                        });
                        origins.push(Vec3::from_array(entry.translation));
                    }
                }
            }
            ow_tank::mapchunk::Body::Model(_) | ow_tank::mapchunk::Body::SingleModel(_) => {
                let Some(model) = placeable.model else {
                    continue;
                };
                if guid::type_of(model) != guid::types::MODEL {
                    continue;
                }
                let look = placeable.look.unwrap_or(0);
                let key = (model, look);
                let instances = match groups.entry(key) {
                    std::collections::hash_map::Entry::Vacant(e) => {
                        order.push(key);
                        e.insert(Vec::new())
                    }
                    std::collections::hash_map::Entry::Occupied(e) => e.into_mut(),
                };
                instances.push(Instance {
                    model: placement_matrix(placeable).to_cols_array_2d(),
                });
                origins.push(Vec3::from_array(placeable.translation));
            }
            _ => {}
        }
    }
    if order.is_empty() {
        return Err("the resolved scene has no type-0x00C model placeable".into());
    }

    let mut geometry: HashMap<u64, MapModelGeometry> = HashMap::new();
    let mut skin_stats = SkinStats::default();
    let mut model_failures = 0usize;
    for (model, _) in &order {
        if geometry.contains_key(model) {
            continue;
        }
        match map_model_geometry(scene, data, *model, no_skin, &mut skin_stats) {
            Ok(Some(geometry_of_model)) => {
                geometry.insert(*model, geometry_of_model);
            }
            Ok(None) => {
                model_failures += 1;
            }
            Err(e) => {
                eprintln!("{e}");
                model_failures += 1;
            }
        }
    }

    let mut look_slots: HashMap<u64, std::collections::HashMap<u64, u32>> = HashMap::new();
    let mut report: Vec<String> = Vec::new();
    let mut material_stats = MaterialStats::default();
    let mut textured_submeshes = 0usize;
    let mut placeholder_submeshes = 0usize;
    for key in &order {
        let (model, look) = *key;
        let Some(model_geometry) = geometry.get(&model) else {
            continue;
        };
        let instances = groups.get(key).expect("the group was inserted above");
        let instance_start = scene.instances.len() as u32;
        scene.instances.extend_from_slice(instances);
        scene.placements += instances.len();
        look_slots.entry(look).or_insert_with(|| {
            look_texture_slots(scene, data, look, &mut report, &mut material_stats)
        });
        let slots = &look_slots[&look];
        for mesh in &model_geometry.meshes {
            let texture = slots.get(&mesh.material_id).copied().unwrap_or(0);
            if texture == 0 {
                placeholder_submeshes += 1;
            } else {
                textured_submeshes += 1;
            }
            scene.draws.push(Draw {
                first_index: mesh.first_index,
                index_count: mesh.index_count,
                base_vertex: mesh.base_vertex,
                instance_start,
                instance_count: instances.len() as u32,
                texture,
                model,
            });
        }
    }

    scene.models_loaded = geometry.len();
    scene.origins = origins;
    if model_failures > 0 {
        eprintln!("{model_failures} model(s) could not be read");
    }
    if args.iter().any(|a| a == "--verbose") {
        for line in &report {
            println!("{line}");
        }
    }
    diagnostics::print_material_summary(
        scene,
        &material_stats,
        textured_submeshes,
        placeholder_submeshes,
    );
    diagnostics::print_skin_stats(&skin_stats);
    println!(
        "  geometry: {} distinct models, {} placements, {} draws",
        scene.models_loaded,
        scene.placements,
        scene.draws.len(),
    );
    let mut bounds_min = Vec3::splat(f32::MAX);
    let mut bounds_max = Vec3::splat(f32::MIN);
    for origin in &scene.origins {
        bounds_min = bounds_min.min(*origin);
        bounds_max = bounds_max.max(*origin);
    }
    if !scene.origins.is_empty() {
        let reach = Vec3::splat(8.0);
        bounds_min -= reach;
        bounds_max += reach;
        println!(
            "  model-instance origins ({:.5}, {:.5}, {:.5}) .. ({:.5}, {:.5}, {:.5})",
            bounds_min.x + 8.0,
            bounds_min.y + 8.0,
            bounds_min.z + 8.0,
            bounds_max.x - 8.0,
            bounds_max.y - 8.0,
            bounds_max.z - 8.0,
        );
    }

    let frame_bounds = playable_bounds.or_else(|| {
        (!scene.origins.is_empty()).then(|| (bounds_min.to_array(), bounds_max.to_array()))
    });
    Ok(frame_map(scene, args, &scene.origins.clone(), frame_bounds))
}

fn legacy_camera_source(args: &[String]) -> CameraSource {
    if args.iter().any(|a| a == "--overview") {
        CameraSource::Overview
    } else if flag(args, "--at").is_some() {
        CameraSource::ExplicitAt
    } else {
        CameraSource::DefaultMedian
    }
}

/// Load the scene and keep the map world, engine runtime and load state that
/// produced it. `--report` prints the structured report before returning.
pub fn load(args: &[String]) -> Result<LoadedScene> {
    let (scene, map, camera_source) = build_scene(args)?;
    let loaded = LoadedScene::finish(scene, map, camera_source);
    if args.iter().any(|a| a == "--report-json") {
        println!("{}", loaded.report().to_json());
    } else if args.iter().any(|a| a == "--report") {
        println!("{}", loaded.report().to_text());
    }
    Ok(loaded)
}

pub fn build(args: &[String]) -> Result<Scene> {
    Ok(load(args)?.scene)
}

fn build_scene(args: &[String]) -> Result<(Scene, Option<MapWorld>, CameraSource)> {
    let root = ow_casc::install::detect_root()
        .ok_or("no Overwatch install found; set OW_INSTALL to the folder containing .build.info")?;
    let sources = ow_tank::keytable::Sources::discover(std::slice::from_ref(&root));
    let install_root = root.display().to_string();
    let data = GameData::open(&install_root, &ManifestSelector::default(), &sources)
        .map_err(|e| e.to_string())?;

    let mut scene = Scene::empty();
    if args.iter().any(|a| a == "--uv-check") {
        scene.placeholder = SceneTexture::uv_checker();
        scene.textures[0] = SceneTexture::uv_checker();
    }
    let resolves = |g: u64| data.registry().get(g).is_some();

    // `--clip <guid>`: load an animation clip and parse its container, so the
    // harness carries real clip data (frames, rate, duration, the per-rig track
    // list) instead of nothing. The **pose payload is not decoded** — the record
    // layout is rig-dependent and the client's per-kind handlers are the place
    // that reads it (`ow-tank::clip` carries the full account) — so this reports
    // what it read and the scene keeps it for the pass that will evaluate it.
    if let Some(g) = flag(args, "--clip") {
        let guid = u64::from_str_radix(g.trim_start_matches("0x"), 16).unwrap_or(0);
        match data.open_asset(guid) {
            Ok(bytes) => match ow_tank::clip::Clip::parse(&bytes) {
                Ok(c) => {
                    println!(
                        "clip 0x{guid:016x}: {} B, content 0x{:08x}, {} frames @ {} fps, {:.3} s, \
                         id 0x{:08x}, slot {}, first section {} words, body {} B — payload not decoded",
                        bytes.len(),
                        c.header.family,
                        c.header.frames,
                        c.header.fps,
                        c.header.duration,
                        c.header.id,
                        c.header.slot,
                        c.first_section.len(),
                        c.body.len()
                    );
                    scene.clip = Some(c);
                    scene.clip_guid = guid;
                }
                Err(e) => println!("clip 0x{guid:016x}: {e}"),
            },
            Err(e) => println!("clip 0x{guid:016x}: {e}"),
        }
    }

    // `--list-maps`: every readable map header and its variation modes. This is
    // the data-driven answer to "which map is which"; it does not select one.
    if args.iter().any(|a| a == "--list-maps") {
        diagnostics::print_map_list(&data);
        std::process::exit(0);
    }

    // Which world to build. The default is the install's practice range,
    // selected through the map header (no chunk seed, no synthetic course). The
    // chunk flags remain explicit diagnostics; `--hero-only` draws the hero's
    // model and nothing else.
    if args.iter().any(|a| a == "--no-map") {
        return Err(concat!(
            "--no-map was removed: the stand-in course is not client data; ",
            "use --hero-only for a model-only scene"
        )
        .into());
    }
    let one_of = |names: &[&str]| args.iter().any(|a| names.contains(&a.as_str()));
    let legacy_map = one_of(&[
        "--chunks",
        "--chunks-from",
        "--chunk-file",
        "--cluster",
        "--clusters",
        "--list",
    ]);
    // `--hero-only` suppresses the map's chunks; it is not a map selector, so
    // the practice-range default must not fire when it is present.
    let hero_only = args.iter().any(|a| a == "--hero-only");
    let selected_map = map_choice(args)?;
    if hero_only && selected_map.is_some() {
        return Err("--map cannot be combined with --hero-only".into());
    }
    let practice = args.iter().any(|a| a == "--practice-range")
        || (!hero_only && !legacy_map && selected_map.is_none());

    if practice || selected_map.is_some() {
        let selection = match selected_map {
            Some((name, variation)) => MapSelection::Named {
                name: name.to_string(),
                variation,
            },
            None => MapSelection::PracticeRange,
        };
        let world = load_map_world(&data, &sources, selection)?;
        print_map_source(&world.source);
        println!(
            "  world: {} entities, {} component records, {} trigger volume(s), {} area box(es)",
            world.entities.len(),
            world.component_count(),
            world.trigger_volumes.len(),
            world.areas.len(),
        );
        let camera_source = build_resolved_map(&mut scene, &data, &world.scene, args)?;
        if let Some(hero_index) = flag(args, "--hero").and_then(|v| v.parse::<u32>().ok()) {
            let mut report = Vec::new();
            let at = flag(args, "--hero-at").and_then(|v| parse_vec3(&v));
            match place_hero(&mut scene, &data, hero_index, at, false, args, &mut report) {
                Ok(()) => {
                    for line in report {
                        println!("{line}");
                    }
                }
                Err(e) => eprintln!("hero {hero_index}: {e}"),
            }
        }
        return Ok((scene, Some(world), camera_source));
    }

    if args.iter().any(|a| a == "--list") {
        let count: usize = flag(args, "--count")
            .and_then(|v| v.parse().ok())
            .unwrap_or(40);
        diagnostics::print_chunk_list(&data, count);
        std::process::exit(0);
    }

    // `--hero-only` draws the hero model and nothing else: a map's first chunks
    // are thousands of props, and a hero placed at the origin is buried inside
    // them. This is the mode for looking at a model.

    // Which chunks to draw.
    let chunk_guids: Vec<u64> = if hero_only {
        Vec::new()
    } else if let Some(path) = flag(args, "--chunks-from") {
        let text =
            std::fs::read_to_string(&path).map_err(|e| format!("could not read {path}: {e}"))?;
        text.lines()
            .map(str::trim)
            .filter(|l| !l.is_empty() && !l.starts_with('#'))
            .map(|l| {
                u64::from_str_radix(l.trim_start_matches("0x"), 16)
                    .map_err(|_| format!("{l:?} is not a GUID"))
            })
            .collect::<std::result::Result<Vec<_>, _>>()?
    } else if let Some(path) = flag(args, "--chunk-file") {
        // A map chunk read out of a running game's memory rather than out of
        // the manifest. Its bytes are already decoded, so there is no asset to
        // look up and no GUID to know.
        let bytes = std::fs::read(&path).map_err(|e| format!("could not read {path}: {e}"))?;
        println!("{path}: {} bytes", bytes.len());
        let mut geometry: HashMap<u64, Loaded> = HashMap::new();
        let mut order: Vec<u64> = Vec::new();
        let mut origins: Vec<Vec3> = Vec::new();
        let mut bounds_min = Vec3::splat(f32::MAX);
        let mut bounds_max = Vec3::splat(f32::MIN);
        let mut model_failures = 0usize;
        let mut skin_stats = SkinStats::default();
        let no_skin = args.iter().any(|a| a == "--no-skin");
        let loader = |g: u64| data.open_asset(g).ok();
        let (_, chunk) = MapChunk::detect(&bytes, &resolves).map_err(|e| e.to_string())?;
        println!("{}", chunk.summary());
        for placeable in &chunk.placeables {
            let Some(model_guid) = placeable.model.or(placeable.entity) else {
                continue;
            };
            origins.push(Vec3::from_array(placeable.translation));
            if guid::type_of(model_guid) != guid::types::MODEL {
                continue;
            }
            if let std::collections::hash_map::Entry::Vacant(e) = geometry.entry(model_guid) {
                let Ok(model_bytes) = data.open_asset(model_guid) else {
                    model_failures += 1;
                    continue;
                };
                let Ok(model) = ow_tank::model::parse(&model_bytes, &loader) else {
                    model_failures += 1;
                    continue;
                };
                let vertex_start = scene.vertices.len() as u32;
                let index_start = scene.indices.len() as u32;
                let use_meshes = model.finest_level();
                // A skinned map model shares the scene's identity pool at base
                // 1, which is exact in bind pose and keeps its joint indices
                // valid; anything else draws on the identity default as before.
                let skin = if no_skin {
                    None
                } else {
                    model_skin(&model_bytes)
                };
                let joint_base = match model_palette_need(skin.as_ref(), &use_meshes) {
                    Some(top) => {
                        ensure_identity_pool(&mut scene, top);
                        skin_stats.models += 1;
                        1u32
                    }
                    None => 0,
                };
                for mesh in use_meshes {
                    let base = scene.vertices.len() as u32 - vertex_start;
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
                                &mut skin_stats,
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
                        scene.indices.push(base + index);
                    }
                }
                let index_count = scene.indices.len() as u32 - index_start;
                if index_count == 0 {
                    scene.vertices.truncate(vertex_start as usize);
                    scene.indices.truncate(index_start as usize);
                    continue;
                }
                order.push(model_guid);
                e.insert(Loaded {
                    vertex_start,
                    index_start,
                    index_count,
                    instances: Vec::new(),
                });
            }
            let matrix = placement_matrix(placeable);
            if let Some(entry) = geometry.get_mut(&model_guid) {
                entry.instances.push(Instance {
                    model: matrix.to_cols_array_2d(),
                });
                scene.placements += 1;
            }
            let origin = Vec3::from_array(placeable.translation);
            bounds_min = bounds_min.min(origin - Vec3::splat(8.0));
            bounds_max = bounds_max.max(origin + Vec3::splat(8.0));
        }
        for model_guid in &order {
            let Some(entry) = geometry.get(model_guid) else {
                continue;
            };
            if entry.index_count == 0 || entry.instances.is_empty() {
                continue;
            }
            let instance_start = scene.instances.len() as u32;
            scene.instances.extend_from_slice(&entry.instances);
            scene.draws.push(Draw {
                first_index: entry.index_start,
                index_count: entry.index_count,
                base_vertex: entry.vertex_start as i32,
                instance_start,
                instance_count: entry.instances.len() as u32,
                texture: 0,
                model: *model_guid,
            });
        }
        scene.models_loaded = order.len();
        scene.origins = origins;
        if model_failures > 0 {
            eprintln!("{model_failures} model(s) could not be read");
        }
        if scene.draws.is_empty() {
            return Err("no geometry in that chunk".into());
        }
        let size = bounds_max - bounds_min;
        let centroid = if scene.origins.is_empty() {
            (bounds_min + bounds_max) * 0.5
        } else {
            let mut xs: Vec<f32> = scene.origins.iter().map(|v| v.x).collect();
            let mut ys: Vec<f32> = scene.origins.iter().map(|v| v.y).collect();
            let mut zs: Vec<f32> = scene.origins.iter().map(|v| v.z).collect();
            xs.sort_by(f32::total_cmp);
            ys.sort_by(f32::total_cmp);
            zs.sort_by(f32::total_cmp);
            let mid = scene.origins.len() / 2;
            Vec3::new(xs[mid], ys[mid], zs[mid])
        };
        scene.eye = flag(args, "--at")
            .and_then(|v| parse_vec3(&v))
            .unwrap_or(centroid);
        scene.yaw = if size.x >= size.z {
            0.0
        } else {
            std::f32::consts::FRAC_PI_2
        };
        println!(
            "{} distinct models, {} placements; eye ({:.0}, {:.0}, {:.0})",
            scene.models_loaded, scene.placements, scene.eye.x, scene.eye.y, scene.eye.z
        );
        diagnostics::print_skin_stats(&skin_stats);
        return Ok((scene, None, legacy_camera_source(args)));
    } else if let Some(list) = flag(args, "--chunks") {
        list.split(',')
            .map(|s| {
                u64::from_str_radix(s.trim().trim_start_matches("0x"), 16)
                    .map_err(|_| format!("{s:?} is not a GUID"))
            })
            .collect::<std::result::Result<Vec<_>, _>>()?
    } else {
        return Err(
            "no map selected: the default is --practice-range; name an explicit diagnostic \
             with --chunks, --chunks-from, --chunk-file or --cluster"
                .into(),
        );
    };

    // A set of chunks gathered from a running game is not a map: it holds
    // whatever that session touched. Chunks belonging to the same map have
    // their contents in the same place, so grouping by proximity recovers the
    // maps without the map-to-chunk link, which is not in the data this
    // program can read.
    let chunk_guids = if hero_only {
        Vec::new()
    } else if args.iter().any(|a| a == "--clusters") || flag(args, "--cluster").is_some() {
        let clusters = diagnostics::cluster_chunks(&data, &chunk_guids, &resolves);
        if args.iter().any(|a| a == "--clusters") {
            diagnostics::print_clusters(&clusters, chunk_guids.len());
            std::process::exit(0);
        }
        let wanted: usize = flag(args, "--cluster")
            .and_then(|v| v.parse().ok())
            .unwrap_or(0);
        clusters
            .into_iter()
            .nth(wanted)
            .map(|c| c.chunks)
            .unwrap_or_else(|| {
                eprintln!("no cluster {wanted}");
                std::process::exit(1);
            })
    } else {
        chunk_guids
    };

    // Model geometry, stored once. `model_at` says where each one landed in the
    // shared buffers; `by_model` accumulates the placements that use it.
    struct Loaded {
        vertex_start: u32,
        index_start: u32,
        index_count: u32,
        instances: Vec<Instance>,
    }
    let mut geometry: HashMap<u64, Loaded> = HashMap::new();
    let mut order: Vec<u64> = Vec::new();
    let mut bounds_min = Vec3::splat(f32::MAX);
    let mut bounds_max = Vec3::splat(f32::MIN);
    let mut origins: Vec<Vec3> = Vec::new();
    let mut model_failures = 0usize;
    let mut chunk_failures = 0usize;
    let mut entity_placements = 0usize;
    let mut skin_stats = SkinStats::default();
    let no_skin = args.iter().any(|a| a == "--no-skin");

    let loader = |g: u64| data.open_asset(g).ok();

    for guid in &chunk_guids {
        let Ok(bytes) = data.open_asset(*guid) else {
            chunk_failures += 1;
            continue;
        };
        let Ok((kind, chunk)) = MapChunk::detect(&bytes, &resolves) else {
            chunk_failures += 1;
            continue;
        };
        let _ = kind;

        for placeable in &chunk.placeables {
            let Some(model_guid) = placeable.model.or(placeable.entity) else {
                continue;
            };
            if placeable.entity.is_some() {
                entity_placements += 1;
            }
            if guid::type_of(model_guid) != guid::types::MODEL {
                continue;
            }
            if !geometry.contains_key(&model_guid) {
                let Ok(model_bytes) = data.open_asset(model_guid) else {
                    model_failures += 1;
                    continue;
                };
                let Ok(model) = ow_tank::model::parse(&model_bytes, &loader) else {
                    model_failures += 1;
                    continue;
                };
                let vertex_start = scene.vertices.len() as u32;
                let index_start = scene.indices.len() as u32;
                // Only the finest level of detail. A model carries every LOD,
                // and drawing all of them at once inflated one map to 676M
                // triangles. Submeshes tagged -1 belong to every level.
                let base_meshes = model.finest_level();
                // As in the `--chunk-file` path: a skinned model shares the
                // identity pool at base 1, exact in bind pose.
                let skin = if no_skin {
                    None
                } else {
                    model_skin(&model_bytes)
                };
                let joint_base = match model_palette_need(skin.as_ref(), &base_meshes) {
                    Some(top) => {
                        ensure_identity_pool(&mut scene, top);
                        skin_stats.models += 1;
                        1u32
                    }
                    None => 0,
                };
                for mesh in base_meshes {
                    let base = scene.vertices.len() as u32 - vertex_start;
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
                                &mut skin_stats,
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
                        scene.indices.push(base + index);
                    }
                }
                let index_count = scene.indices.len() as u32 - index_start;
                if index_count == 0 {
                    // Roll back an empty model so it does not leave a gap.
                    scene.vertices.truncate(vertex_start as usize);
                    scene.indices.truncate(index_start as usize);
                    geometry.insert(
                        model_guid,
                        Loaded {
                            vertex_start,
                            index_start,
                            index_count: 0,
                            instances: Vec::new(),
                        },
                    );
                    continue;
                }
                order.push(model_guid);
                geometry.insert(
                    model_guid,
                    Loaded {
                        vertex_start,
                        index_start,
                        index_count,
                        instances: Vec::new(),
                    },
                );
            }

            let matrix = placement_matrix(placeable);
            let entry = geometry.get_mut(&model_guid).expect("just inserted");
            entry.instances.push(Instance {
                model: matrix.to_cols_array_2d(),
            });
            scene.placements += 1;

            let origin = Vec3::from_array(placeable.translation);
            origins.push(origin);
            // Approximate the model's extent so the bounds cover the geometry,
            // not just the origins.
            let reach = 8.0;
            bounds_min = bounds_min.min(origin - Vec3::splat(reach));
            bounds_max = bounds_max.max(origin + Vec3::splat(reach));
        }
    }

    // Flatten into one instance buffer, grouped so each model is one draw.
    for model_guid in &order {
        let Some(entry) = geometry.get(model_guid) else {
            continue;
        };
        if entry.index_count == 0 || entry.instances.is_empty() {
            continue;
        }
        let instance_start = scene.instances.len() as u32;
        scene.instances.extend_from_slice(&entry.instances);
        scene.draws.push(Draw {
            first_index: entry.index_start,
            index_count: entry.index_count,
            base_vertex: entry.vertex_start as i32,
            instance_start,
            instance_count: entry.instances.len() as u32,
            texture: 0,
            model: *model_guid,
        });
    }

    scene.models_loaded = order.len();
    if model_failures > 0 {
        eprintln!("{model_failures} model(s) could not be read");
    }
    if chunk_failures > 0 {
        eprintln!("{chunk_failures} chunk(s) could not be read");
    }
    diagnostics::print_skin_stats(&skin_stats);
    if entity_placements > 0 {
        println!("{entity_placements} entity placements drawn as their model");
    }
    if scene.draws.is_empty() && !hero_only {
        return Err("no geometry: none of those chunks placed a readable model".into());
    }

    scene.origins = origins;
    let origins = &scene.origins;
    let size = bounds_max - bounds_min;
    // The median, not the mean. A map's placements are mostly where the map
    // is, and a handful of far-away ones drag a mean off into empty space --
    // which is what put the camera inside a wall.
    let centroid = if origins.is_empty() {
        (bounds_min + bounds_max) * 0.5
    } else {
        let mut xs: Vec<f32> = origins.iter().map(|v| v.x).collect();
        let mut ys: Vec<f32> = origins.iter().map(|v| v.y).collect();
        let mut zs: Vec<f32> = origins.iter().map(|v| v.z).collect();
        xs.sort_by(f32::total_cmp);
        ys.sort_by(f32::total_cmp);
        zs.sort_by(f32::total_cmp);
        let mid = origins.len() / 2;
        Vec3::new(xs[mid], ys[mid], zs[mid])
    };
    scene.eye = match flag(args, "--at").and_then(|v| parse_vec3(&v)) {
        Some(v) => v,
        None if hero_only => Vec3::new(2.4, 1.6, 2.4),
        None => centroid,
    };
    scene.yaw = if size.x >= size.z {
        0.0
    } else {
        std::f32::consts::FRAC_PI_2
    };
    // Look at a point: the honest way to aim a camera at a model whose position
    // the command line just named.
    if let Some(target) = flag(args, "--look-at").and_then(|v| parse_vec3(&v)) {
        scene.aim_at(target);
    }
    // An overhead view, for seeing a map's layout rather than standing in it.
    if args.iter().any(|a| a == "--overview") {
        let centre = (bounds_min + bounds_max) * 0.5;
        let height = size.length() * 0.9;
        scene.eye = Vec3::new(centre.x, bounds_max.y + height, centre.z);
        scene.yaw = 0.0;
        scene.pitch = -1.2;
        println!(
            "overview from ({:.0}, {:.0}, {:.0})",
            scene.eye.x, scene.eye.y, scene.eye.z
        );
    }
    println!(
        "{} distinct models, {} placements, {} draws",
        scene.models_loaded,
        scene.placements,
        scene.draws.len()
    );
    if scene.placements > 0 {
        println!(
            "bounds ({:.0}, {:.0}, {:.0}) .. ({:.0}, {:.0}, {:.0}); eye ({:.0}, {:.0}, {:.0})",
            bounds_min.x,
            bounds_min.y,
            bounds_min.z,
            bounds_max.x,
            bounds_max.y,
            bounds_max.z,
            scene.eye.x,
            scene.eye.y,
            scene.eye.z
        );
    } else {
        println!(
            "no map geometry; eye ({:.1}, {:.1}, {:.1})",
            scene.eye.x, scene.eye.y, scene.eye.z
        );
    }

    // A hero model, when one was asked for. It is placed after the map's eye is
    // known so it can stand in front of the camera by default.
    if let Some(hero_index) = flag(args, "--hero").and_then(|v| v.parse::<u32>().ok()) {
        let mut report = Vec::new();
        // `--hero-only` stands a *character* model on the origin so it can be
        // framed; a view model is placed by the camera instead, so it keeps the
        // first-person placement unless `--hero-at` names a spot.
        let at = flag(args, "--hero-at").and_then(|v| parse_vec3(&v)).or(
            if hero_only && !args.iter().any(|a| a == "--view-model") {
                Some(Vec3::ZERO)
            } else {
                None
            },
        );
        match place_hero(
            &mut scene,
            &data,
            hero_index,
            at,
            hero_only,
            args,
            &mut report,
        ) {
            Ok(()) => {
                for line in report {
                    println!("{line}");
                }
            }
            Err(e) => eprintln!("hero {hero_index}: {e}"),
        }
    }
    Ok((scene, None, legacy_camera_source(args)))
}

/// The clip a blend-set item plays, and the item's reasoning, as a report line.
///
/// `view_model` selects which set is read: the view model's set is the
/// first-person half (its item 3 is the idle group — the `c71`/`c50`/`d4`/`bc`
/// card list), the character's set is the body's. For the body only a
/// **single-animation tree** is accepted, because that is a property of the
/// asset: a tree whose `m_animNodes` holds one node can only output that
/// node's clip. The view model's idle item is accepted with its first-clip
/// rule too, and the reason is printed.
fn animation_for(
    data: &GameData,
    parts: &ow_tank::entity::HeroParts,
    view_model: bool,
    request: &AnimRequest,
) -> Result<(ow_tank::blendtree::ItemIdle, Vec<u8>)> {
    let item = match request {
        // The operator named the clip: no set is read, and the record says so.
        AnimRequest::Clip(guid) => ow_tank::blendtree::ItemIdle {
            set: 0,
            item: 0,
            tree: 0,
            clips: vec![*guid],
            clip: *guid,
            rule: ow_tank::blendtree::IdleRule::NamedByClip,
        },
        AnimRequest::Idle => {
            let root = ow_casc::install::detect_root().ok_or("no Overwatch install found")?;
            let sources = ow_tank::keytable::Sources::discover(std::slice::from_ref(&root));
            let reg = ow_tank::classreg::ClassRegistry::load_from_sources(&sources);
            if reg.is_empty() {
                return Err(
                    "no STU class checkout (set OW_OWLIB); the blend-set item cannot be read \
                     without it"
                        .into(),
                );
            }
            let (set, index, which) = if view_model {
                (parts.view_model_anim_set, 3usize, "view model")
            } else {
                (parts.anim_set, 1usize, "character")
            };
            if set == 0 {
                return Err(format!("the {which} names no blend-set asset"));
            }
            let item = ow_tank::blendtree::item_idle(data, reg.inner(), set, index)?;
            // The rule travels with the clip (`ItemIdle::why`): a
            // single-animation tree can only output its one clip, while a
            // first-clip read is the item's file default and says so. Nothing
            // here chooses *between* clips — that is the layer machine, open —
            // so a multi-clip tree plays its default and the report discloses
            // it.
            item
        }
    };
    let bytes = data
        .open_asset(item.clip)
        .map_err(|e| format!("clip 0x{:016x} does not open: {e}", item.clip))?;
    Ok((item, bytes))
}

/// Place a hero's character model in the scene (`--hero N`).
///
fn place_hero(
    scene: &mut Scene,
    data: &GameData,
    hero_index: u32,
    at: Option<Vec3>,
    hero_only: bool,
    args_vec: &[String],
    report: &mut Vec<String>,
) -> Result<()> {
    let parts = ow_tank::entity::hero_parts(data, hero_index).map_err(|e| e.to_string())?;
    // The view model is a separate entity with its own model *and its own look*;
    // `--view-model` draws that one instead of the character.
    let view_model = args_vec.iter().any(|a| a == "--view-model");
    // `--first-person` asks for the body's own placement — the player's own body,
    // which is where the client draws it — instead of the inspection framing.
    let first_person = args_vec.iter().any(|a| a == "--first-person");
    let (model_guid, look_guid) = if view_model {
        (parts.view_model, parts.view_model_look)
    } else {
        (parts.model, parts.look)
    };
    if model_guid == 0 {
        return Err(format!(
            "hero {hero_index} names no {}",
            if view_model {
                "view model"
            } else {
                "character model"
            }
        ));
    }
    let eye = scene.eye;
    let forward = Vec3::new(scene.yaw.sin(), 0.0, scene.yaw.cos());
    let (origin, matrix) = if let Some(at) = at {
        // An explicit position: the model keeps its own facing (its forward is
        // its **+Z**, measured by rendering it from ±z) and the camera is aimed
        // at it with `--look-at`.
        (at, Mat4::from_rotation_translation(Quat::IDENTITY, at))
    } else if view_model && first_person {
        // The player's own body: the character's transform — same origin, same
        // heading, no pitch — because the client adds nothing to it (see
        // `view_model_matrix`).
        let feet = Vec3::new(eye.x, eye.y - EYE_HEIGHT, eye.z);
        (feet, Scene::view_model_matrix(eye, scene.yaw))
    } else if view_model {
        // Inspection framing. A view model's own placement is *inside* the
        // camera — its neck bone is 4 cm below the eye — so a static shot of it
        // would be the inside of its head. Put it in front like any other model,
        // and let `--first-person` ask for the body's own placement instead.
        let origin = Vec3::new(
            eye.x + forward.x * 2.0,
            eye.y - EYE_HEIGHT,
            eye.z + forward.z * 2.0,
        );
        (
            origin,
            Mat4::from_rotation_translation(
                Quat::from_rotation_y(scene.yaw + std::f32::consts::PI),
                origin,
            ),
        )
    } else {
        // A character model: a few metres in front, feet on the camera's floor,
        // turned to face the camera (a half turn, because its forward is +Z).
        let origin = Vec3::new(
            eye.x + forward.x * 4.0,
            eye.y - EYE_HEIGHT,
            eye.z + forward.z * 4.0,
        );
        (
            origin,
            Mat4::from_rotation_translation(
                Quat::from_rotation_y(scene.yaw + std::f32::consts::PI),
                origin,
            ),
        )
    };
    // The skeleton and the pose. In bind pose the palette is all identity, so
    // an unposed hero and a posed one take the same path — and the vertices the
    // file stores in bind pose are what the identity leaves alone.
    //
    // A model with a `CLTH` chunk takes the reference's *fake hierarchy*
    // (`Cloth::fake_hierarchy`), which is the parent list the exporters use for
    // a cloth rig; a model without one keeps `mskl`'s own list, so the default
    // path is unchanged.
    let skin = data
        .open_asset(model_guid)
        .ok()
        .and_then(|b| model_skin(&b));
    // The hero owns the palette tail it uploads: on an empty scene that is
    // the whole palette at base 1, and past map models' identity pool it is
    // appended, so their base-1 indices keep working.
    let mut joint_base = 1u32;
    if let Some(skin) = &skin {
        let pose = parse_pose(args_vec, report);
        let overrides: std::collections::HashMap<usize, glam::Quat> = pose
            .iter()
            .map(|(bone, axis, deg)| {
                let rot = match axis {
                    'x' => glam::Quat::from_rotation_x(deg.to_radians()),
                    'y' => glam::Quat::from_rotation_y(deg.to_radians()),
                    _ => glam::Quat::from_rotation_z(deg.to_radians()),
                };
                (*bone, rot)
            })
            .collect();
        let palette = skin.palette(&|bone| overrides.get(&bone).copied());
        let cells: Vec<[[f32; 4]; 4]> = palette.iter().map(|m| m.to_cols_array_2d()).collect();
        if scene.joints.len() <= 1 {
            scene.joints = std::iter::once(glam::Mat4::IDENTITY.to_cols_array_2d())
                .chain(cells.iter().copied())
                .collect();
        } else {
            joint_base = scene.joints.len() as u32;
            scene.joints.extend(cells.iter().copied());
        }
        scene.hero_joint_base = joint_base;
        scene.pose = pose;
        report.push(format!(
            "skin: {} bones, palette of {} matrices at base {joint_base} (bind-pose deviation {:.2e}, file's inverse-bind array {}{})",
            skin.local.len(),
            cells.len() + 1,
            skin.bind_palette_deviation(),
            if skin.file_inverse_trusted { "used" } else { "not used (see ow-tank-skel --bind-check)" },
            if skin.cloth_reparented.is_empty() {
                String::new()
            } else {
                format!(", {} cloth-reparented bone(s)", skin.cloth_reparented.len())
            }
        ));
    }

    let no_skin = args_vec.iter().any(|a| a == "--no-skin");
    let instance = add_model(
        scene,
        data,
        model_guid,
        matrix,
        look_guid,
        no_skin,
        skin.as_ref(),
        joint_base,
        false,
        report,
    )?;
    scene.skin = skin;
    if let Ok(bytes) = data.open_asset(model_guid) {
        if let Ok(skel) = ow_tank::skeleton::parse_model(&bytes) {
            scene.hero_ids = skel.ids.clone();
        }
    }
    // `--anim`: play a clip on the hero's own rig. The clip is **named by the
    // data**, not chosen here: `--clip` names one outright, otherwise the drawn
    // model's blend-set item is read and [`ow_tank::blendtree::item_idle`]
    // reports which rule named its clip. `--anim` is explicit, so a launch
    // without it draws exactly what it drew before.
    if let Some(reason) = animation_request(args_vec) {
        match animation_for(data, &parts, view_model, &reason) {
            Ok((idle, bytes)) => match ow_tank::clip::BlendPose::decode(&bytes) {
                Some(source) => {
                    let duration = if source.fps() > 0.0 {
                        source.frames() as f32 / source.fps()
                    } else {
                        0.0
                    };
                    // How much of the clip can move at all: a record's track
                    // with a single key is a constant channel, so a clip whose
                    // every track has one key is a **pose**. The count is the
                    // honest answer to "why is my hero frozen", and it is read
                    // rather than assumed.
                    let mut animated = 0usize;
                    let mut longest = 0usize;
                    for record in 0..source.records() {
                        for (_, keys) in source.track_keys(record) {
                            if keys.len() > 1 {
                                animated += 1;
                            }
                            longest = longest.max(keys.len());
                        }
                    }
                    let frozen = if animated == 0 {
                        "; a clip with no multi-key track is a pose, not an animation"
                    } else {
                        ""
                    };
                    report.push(format!(
                        "anim: clip 0x{:016x} (asset index {}), {:.3} s at {} fps, {} record(s), {animated} animated track(s) (longest {longest} key(s)){frozen} — {}",
                        idle.clip,
                        ow_tank::guid::index_of(idle.clip),
                        duration,
                        source.fps(),
                        source.records(),
                        idle.why()
                    ));
                    let seek = args_vec
                        .iter()
                        .position(|a| a == "--anim-seek")
                        .and_then(|i| args_vec.get(i + 1))
                        .and_then(|v| v.parse::<f32>().ok());
                    scene.animation = Some(HeroAnimation {
                        clip: idle.clip,
                        why: idle.why(),
                        seconds: seek.unwrap_or(0.0),
                        duration,
                        source,
                    });
                    // `--anim-seek <seconds>`: pose the skeleton at that time
                    // before anything is drawn, so an offscreen shot shows the
                    // pose at that instant. The palette's sum is printed, which
                    // is what proves two seeks are two poses.
                    if seek.is_some() && scene.animate(0.0) {
                        let base = scene.hero_joint_base as usize;
                        let sum: f64 = scene.joints[base..]
                            .iter()
                            .flat_map(|m| m.iter().flatten())
                            .map(|v| *v as f64)
                            .sum();
                        report.push(format!(
                            "anim: posed at {:.3} s, palette sum {sum:.4}",
                            seek.unwrap_or(0.0)
                        ));
                    }
                }
                None => report.push(format!(
                    "anim: clip 0x{:016x} is not a blend-pose clip this reader decodes; nothing is animated",
                    idle.clip
                )),
            },
            Err(e) => report.push(format!("anim: {e}")),
        }
    }
    // The view model's own weapons are **not** placed. The client's attachment
    // path is unread end to end — the type-`0x35` first-person component
    // (`FUN_140d2f060`/`FUN_140d2faa0`) stores the view-model and weapon refs
    // but reads neither `m_position` nor the four scalars, the image has **no
    // hardpoint consumer** (every occurrence of the five field hashes in
    // `.text` is a registration or a shared accessor), and the retarget stage
    // that would name the rig the clip speaks is open. Drawing the guns here
    // would mean inventing an attachment pose, which the project rules forbid;
    // the measured material (the FP entity's child array names the weapon
    // twice; the FP model's MSTU carries a hardpoint on each of skeleton bones
    // 44 and 74, bind `(+/-0.4396, 0.9283, -0.0160)`) is in
    // `docs/formats/animation.md` and `ow-tank::hardpoint` for the reader that
    // opens it next.
    // In hero-only mode the camera is aimed at the model's chest, so a shot of
    // this scene frames the hero rather than the empty world — unless the
    // command line already said where to look, which it must win over a guess.
    if hero_only && args_vec.iter().all(|a| a != "--look-at") {
        scene.aim_at(origin + Vec3::new(0.0, 1.1, 0.0));
    }
    if view_model {
        scene.view_model_instance = Some(instance);
    } else {
        scene.hero_instance = Some(instance);
    }
    scene.hero_model = model_guid;
    scene.hero_texture_guid = parts.texture;
    // The animation feed pairs a clip's bone ids against this model's
    // skeleton (`Skeleton::ids`), so the record→bone join must name it.
    scene.hero_model_guid = Some(model_guid);
    report.push(format!(
        "hero {hero_index}: asset 0x{:016x}, entity 0x{:016x}, view-model entity 0x{:016x}{}, {} placed at ({:.1}, {:.1}, {:.1})",
        parts.hero,
        parts.entity,
        parts.view_model_entity,
        if parts.view_model != 0 {
            format!(" (view model 0x{:016x})", parts.view_model)
        } else {
            String::new()
        },
        if view_model {
            if first_person {
                "view model at the player's own transform"
            } else {
                "view model (inspection framing; --first-person for its own placement)"
            }
        } else {
            "character model"
        },
        origin.x,
        origin.y,
        origin.z
    ));
    Ok(())
}

#[cfg(test)]
mod tests {
    use super::{legacy_camera_source, map_choice, CameraSource};

    fn args(values: &[&str]) -> Vec<String> {
        values.iter().map(|s| s.to_string()).collect()
    }

    #[test]
    fn map_choice_parses_name_and_variation() {
        assert_eq!(map_choice(&args(&[])).unwrap(), None);
        assert_eq!(
            map_choice(&args(&["--map", "Maps\\Cairo\\Cairo - Anubis - PvP"])).unwrap(),
            Some(("Maps\\Cairo\\Cairo - Anubis - PvP", 0))
        );
        assert_eq!(
            map_choice(&args(&["--map", "x", "--variation", "3"])).unwrap(),
            Some(("x", 3))
        );
        assert!(map_choice(&args(&["--variation", "1"])).is_err());
        assert!(map_choice(&args(&["--map", "x", "--variation", "nope"])).is_err());
    }

    #[test]
    fn camera_source_tracks_the_framing_flags() {
        assert_eq!(
            legacy_camera_source(&args(&[])),
            CameraSource::DefaultMedian
        );
        assert_eq!(
            legacy_camera_source(&args(&["--at", "1,2,3"])),
            CameraSource::ExplicitAt
        );
        assert_eq!(
            legacy_camera_source(&args(&["--overview"])),
            CameraSource::Overview
        );
    }
}
