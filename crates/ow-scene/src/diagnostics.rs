//! Load statistics, reports and map/chunk diagnostic listings.

use std::collections::HashMap;

use glam::Vec3;
use ow_tank::mapchunk::MapChunk;
use ow_tank::{mapresolve, GameData};

use crate::scene::Scene;

/// Skinning coverage for one geometry load, reported collider-style.
#[derive(Default)]
pub(crate) struct SkinStats {
    pub(crate) models: usize,
    pub(crate) vertices: usize,
    pub(crate) unmapped_lanes: usize,
}

/// Totals for the map material pass, printed once instead of per look.
#[derive(Default)]
pub(crate) struct MaterialStats {
    pub(crate) looks: usize,
    pub(crate) materials: usize,
    pub(crate) unreadable: usize,
    pub(crate) no_colour: usize,
    pub(crate) flat: usize,
    pub(crate) ambiguous: usize,
}

/// Print the skinning coverage line when any skinned model or unmapped lane
/// was seen.
pub(crate) fn print_skin_stats(stats: &SkinStats) {
    if stats.models > 0 || stats.unmapped_lanes > 0 {
        eprintln!(
            "skin: {} model(s) share the bind-pose identity pool, {} skinned vertices, {} unmapped lane(s) held at identity",
            stats.models, stats.vertices, stats.unmapped_lanes
        );
    }
}

/// Print the map material pass totals and slot breakdown.
pub(crate) fn print_material_summary(
    scene: &Scene,
    stats: &MaterialStats,
    textured_submeshes: usize,
    placeholder_submeshes: usize,
) {
    // Slot 0 is the white placeholder. A slot is decoded when the decode wrote
    // the texture; the failure path keeps the GUID but names its stand-in
    // "unreadable" (`texture_slot_loaded`), and that stand-in is sRGB because it
    // is `SceneTexture::white()` — so it must not be counted as a decoded sRGB
    // texture.
    let texture_slots = scene.textures.len().saturating_sub(1);
    let unreadable_slots = scene
        .textures
        .iter()
        .skip(1)
        .filter(|t| t.format == "unreadable")
        .count();
    let decoded_textures = texture_slots.saturating_sub(unreadable_slots);
    let srgb_textures = scene
        .textures
        .iter()
        .skip(1)
        .filter(|t| t.format != "unreadable" && t.srgb)
        .count();
    println!(
        "  materials: {} look(s), {} material entr(ies); {} unreadable, {} with no sRGB base colour, {} flat fill(s), {} ambiguous id(s); {} texture(s) decoded ({} sRGB, {} linear), {} unreadable slot(s), {} submesh draw(s) textured, {placeholder_submeshes} on the white placeholder",
        stats.looks,
        stats.materials,
        stats.unreadable,
        stats.no_colour,
        stats.flat,
        stats.ambiguous,
        decoded_textures,
        srgb_textures,
        decoded_textures.saturating_sub(srgb_textures),
        unreadable_slots,
        textured_submeshes,
    );
}

/// Print every readable map header and its variation modes (`--list-maps`).
pub(crate) fn print_map_list(data: &GameData) {
    let maps = mapresolve::list_maps(data);
    println!("{} readable type-0x09F map headers", maps.len());
    for map in &maps {
        println!(
            "0x{:016x}  {}  ({} variation(s))",
            map.header,
            map.map_name,
            map.variations.len()
        );
        for v in &map.variations {
            println!(
                "    [{:>2}] mode 0x{:016x}  {:<32}  scene 0x{:016x}",
                v.index,
                v.game_mode,
                v.mode_name
                    .as_deref()
                    .unwrap_or("<no readable display name>"),
                v.scene_map,
            );
        }
    }
}

/// Print the first `count` map chunk assets that resolve models (`--list`).
pub(crate) fn print_chunk_list(data: &GameData, count: usize) {
    let resolves = |g: u64| data.registry().get(g).is_some();
    let guids = data.guids_of_type(0x0BC);
    println!("{} map chunk assets; the first {count}:", guids.len());
    for guid in guids.iter().take(count) {
        let Ok(bytes) = data.open_asset(*guid) else {
            continue;
        };
        if let Ok((kind, chunk)) = MapChunk::detect(&bytes, &resolves) {
            let hits = chunk.resolvable_models(&resolves);
            if hits > 0 {
                println!(
                    "  0x{guid:016x}  {:>8} bytes  {}  {hits} models resolve  centre {}",
                    bytes.len(),
                    kind.label(),
                    chunk_centre(&chunk)
                        .map(|v| format!("({:.0}, {:.0}, {:.0})", v.x, v.y, v.z))
                        .unwrap_or_else(|| "-".into())
                );
            }
        }
    }
}

/// Where a chunk's placements are centred, used to guess a viewpoint.
pub(crate) fn chunk_centre(chunk: &MapChunk) -> Option<Vec3> {
    let mut min = Vec3::splat(f32::MAX);
    let mut max = Vec3::splat(f32::MIN);
    let mut any = false;
    for p in &chunk.placeables {
        if p.model.is_none() {
            continue;
        }
        let t = Vec3::from_array(p.translation);
        min = min.min(t);
        max = max.max(t);
        any = true;
    }
    any.then(|| (min + max) * 0.5)
}

pub(crate) struct Cluster {
    pub(crate) chunks: Vec<u64>,
    pub(crate) centre: Vec3,
    pub(crate) span: Vec3,
}

/// Print the spatial clusters of a chunk diagnostic (`--clusters`).
pub(crate) fn print_clusters(clusters: &[Cluster], chunk_count: usize) {
    println!("{} cluster(s) over {} chunks", clusters.len(), chunk_count);
    for (i, c) in clusters.iter().enumerate() {
        println!(
            "  [{i:>3}] {:>5} chunks  centre ({:>7.0}, {:>7.0}, {:>7.0})  span ({:.0}, {:.0}, {:.0})",
            c.chunks.len(),
            c.centre.x,
            c.centre.y,
            c.centre.z,
            c.span.x,
            c.span.y,
            c.span.z
        );
    }
}

/// Group chunks whose contents overlap in space.
///
/// Two chunks belong to the same map when their bounding boxes are close; a
/// single-link union over that relation recovers the maps. The threshold is
/// generous because a map's chunks tile it, so neighbours touch rather than
/// overlap, while different maps sit hundreds of units apart.
pub(crate) fn cluster_chunks(
    data: &GameData,
    guids: &[u64],
    resolves: &dyn Fn(u64) -> bool,
) -> Vec<Cluster> {
    const NEIGHBOURHOOD: f32 = 600.0;

    let mut boxes: Vec<(Vec3, Vec3)> = Vec::new();
    let mut kept: Vec<u64> = Vec::new();
    for guid in guids {
        let Ok(bytes) = data.open_asset(*guid) else {
            continue;
        };
        let Ok((_, chunk)) = MapChunk::detect(&bytes, resolves) else {
            continue;
        };
        let mut min = Vec3::splat(f32::MAX);
        let mut max = Vec3::splat(f32::MIN);
        for p in &chunk.placeables {
            let t = Vec3::from_array(p.translation);
            min = min.min(t);
            max = max.max(t);
        }
        if min.x > max.x {
            continue;
        }
        boxes.push((min, max));
        kept.push(*guid);
    }

    let n = kept.len();
    let mut parent: Vec<usize> = (0..n).collect();
    fn find(parent: &mut [usize], mut i: usize) -> usize {
        while parent[i] != i {
            parent[i] = parent[parent[i]];
            i = parent[i];
        }
        i
    }
    for i in 0..n {
        for j in i + 1..n {
            let (amin, amax) = boxes[i];
            let (bmin, bmax) = boxes[j];
            // Distance between the two boxes, zero when they overlap.
            let gap = (amin - bmax).max(bmin - amax).max(Vec3::ZERO);
            if gap.length() <= NEIGHBOURHOOD {
                let (ri, rj) = (find(&mut parent, i), find(&mut parent, j));
                if ri != rj {
                    parent[ri] = rj;
                }
            }
        }
    }

    let mut groups: HashMap<usize, Vec<usize>> = HashMap::new();
    for i in 0..n {
        let root = find(&mut parent, i);
        groups.entry(root).or_default().push(i);
    }
    let mut out: Vec<Cluster> = groups
        .into_values()
        .map(|members| {
            let mut min = Vec3::splat(f32::MAX);
            let mut max = Vec3::splat(f32::MIN);
            for &m in &members {
                min = min.min(boxes[m].0);
                max = max.max(boxes[m].1);
            }
            Cluster {
                chunks: members.iter().map(|m| kept[*m]).collect(),
                centre: (min + max) * 0.5,
                span: max - min,
            }
        })
        .collect();
    // Largest first, with a centre tiebreak so two same-sized clusters keep
    // one order across runs: `into_values` is HashMap-ordered, and `--cluster
    // N` has to name the same cluster every run.
    out.sort_by(|a, b| {
        b.chunks
            .len()
            .cmp(&a.chunks.len())
            .then_with(|| {
                a.centre
                    .x
                    .partial_cmp(&b.centre.x)
                    .unwrap_or(std::cmp::Ordering::Equal)
            })
            .then_with(|| {
                a.centre
                    .z
                    .partial_cmp(&b.centre.z)
                    .unwrap_or(std::cmp::Ordering::Equal)
            })
    });
    out
}
