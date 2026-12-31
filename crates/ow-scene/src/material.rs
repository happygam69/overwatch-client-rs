//! Material and look resolution onto scene texture slots.

use std::collections::{HashMap, HashSet};

use ow_tank::GameData;

use crate::diagnostics::MaterialStats;
use crate::scene::Scene;
use crate::texture::{texture_slot_loaded, SceneTexture};

/// Is a decoded texture a flat fill (no colour information)?
///
/// The same rule the hero path applies: at least two colour channels must have
/// structure, or the surface stays on the placeholder instead of being painted
/// with a mask or a solid colour that reads as if it were textured.
pub(crate) fn texture_has_colour(texture: &SceneTexture) -> bool {
    let n = (texture.rgba.len() / 4).max(1) as f64;
    let structured = (0..3usize)
        .filter(|c| {
            let mean = texture
                .rgba
                .chunks_exact(4)
                .map(|p| p[*c] as f64)
                .sum::<f64>()
                / n;
            let variance = texture
                .rgba
                .chunks_exact(4)
                .map(|p| {
                    let d = p[*c] as f64 - mean;
                    d * d
                })
                .sum::<f64>()
                / n;
            variance.sqrt() >= 2.0
        })
        .count();
    structured >= 2
}

/// Resolve a look's material ids to texture slots.
///
/// The join is the model's `MDLC` slot value against the look's `MaterialID`,
/// then the material's first sRGB texture. Every failure is a reported reason,
/// never a guessed neighbour.
pub(crate) fn look_texture_slots(
    scene: &mut Scene,
    data: &GameData,
    look: u64,
    report: &mut Vec<String>,
    stats: &mut MaterialStats,
) -> HashMap<u64, u32> {
    let materials = match ow_tank::material::materials_of_look(data, look) {
        Ok(m) => m,
        Err(e) => {
            report.push(format!("look 0x{look:016x}: {e}"));
            return std::collections::HashMap::new();
        }
    };
    stats.looks += 1;
    stats.materials += materials.len();
    let mut seen: std::collections::HashMap<u64, u64> = std::collections::HashMap::new();
    let mut ambiguous: std::collections::HashSet<u64> = std::collections::HashSet::new();
    for m in &materials {
        match seen.get(&m.id) {
            None => {
                seen.insert(m.id, m.material);
            }
            Some(&prev) if prev != m.material => {
                ambiguous.insert(m.id);
            }
            _ => {}
        }
    }
    stats.ambiguous += ambiguous.len();
    let mut out = std::collections::HashMap::new();
    let mut unreadable = 0usize;
    let mut no_colour = 0usize;
    let mut flat = 0usize;
    for m in &materials {
        if ambiguous.contains(&m.id) || out.contains_key(&m.id) {
            continue;
        }
        if data.open_asset(m.material).is_err() {
            unreadable += 1;
            continue;
        }
        match ow_tank::material::base_texture_of_material(data, m.material) {
            Some(texture) => {
                let slot = texture_slot_loaded(scene, data, texture, report);
                if texture_has_colour(&scene.textures[slot as usize]) {
                    out.insert(m.id, slot);
                } else {
                    flat += 1;
                }
            }
            None => no_colour += 1,
        }
    }
    stats.unreadable += unreadable;
    stats.no_colour += no_colour;
    stats.flat += flat;
    report.push(format!(
        "look 0x{look:016x}: {} materials; {unreadable} unreadable, {no_colour} with no sRGB base colour, {flat} flat fills, {} textured id(s), {} ambiguous id(s)",
        materials.len(),
        out.len(),
        ambiguous.len(),
    ));
    out
}

/// What a hero look resolved to, plus the counters its report prints.
pub(crate) struct HeroLook {
    pub(crate) slots: HashMap<u64, u32>,
    pub(crate) materials: usize,
    pub(crate) ambiguous: usize,
    pub(crate) unreadable: usize,
    pub(crate) data_maps: usize,
    pub(crate) flat: usize,
}

/// Resolve a hero look's material ids to texture slots.
pub(crate) fn hero_look_slots(
    scene: &mut Scene,
    data: &GameData,
    look: u64,
    report: &mut Vec<String>,
) -> HeroLook {
    // The look's id → texture map.
    let look_materials = if look != 0 {
        match ow_tank::material::materials_of_look(data, look) {
            Ok(m) => m,
            Err(e) => {
                report.push(format!("look 0x{look:016x}: {e}"));
                Vec::new()
            }
        }
    } else {
        Vec::new()
    };
    // The MDLC slot value meets the look on the material id; an id the look
    // names twice on *different* materials is ambiguous and stays on the
    // placeholder rather than picking one (`material_of_id` says the same).
    let mut ambiguous_ids: Vec<u64> = Vec::new();
    {
        let mut seen: HashMap<u64, u64> = HashMap::new();
        for m in &look_materials {
            match seen.get(&m.id) {
                None => {
                    seen.insert(m.id, m.material);
                }
                Some(&prev) if prev != m.material && !ambiguous_ids.contains(&m.id) => {
                    ambiguous_ids.push(m.id);
                }
                _ => {}
            }
        }
    }
    for id in &ambiguous_ids {
        report.push(format!(
            "look 0x{look:016x}: id 0x{id:016x} names different materials — ambiguous, left on the placeholder"
        ));
    }
    let mut slot_by_id: HashMap<u64, u32> = HashMap::new();
    let mut seen_material: HashSet<u64> = HashSet::new();
    let mut unreadable_materials = 0usize;
    let mut data_map_materials = 0usize;
    let mut flat_colour = 0usize;
    for m in &look_materials {
        if ambiguous_ids.contains(&m.id) || !seen_material.insert(m.material) {
            continue;
        }
        if data.open_asset(m.material).is_err() {
            // The material asset itself is not decryptable on this install
            // (`key … is not present`), which is where most of the hero's
            // surfaces stop — the body included.
            unreadable_materials += 1;
            continue;
        }
        // Base colour = the material's first **sRGB** texture: colour data is
        // stored sRGB and data maps are not. A material whose list has no sRGB
        // entry paints nothing rather than painting a normal map as colour.
        match ow_tank::material::base_texture_of_material(data, m.material) {
            Some(t) => {
                let slot = texture_slot_loaded(scene, data, t, report);
                // A **flat fill** carries no colour information: painting it
                // makes a black or grey patch that reads as "this part is
                // painted" when the honest statement is "this material's colour
                // is not readable here". Measured on Tracer: the forearm plates'
                // only texture is a solid black 128x128 BC1 (sd 0.0), and the
                // patch it painted is why this rule exists.
                // A *colour* map has structure in at least two channels. A
                // single-channel one is a mask: Reaper's only readable texture
                // is 512x512 with sd (8.2, 0.0, 0.0), and painting it would have
                // made him black with a red glow rather than textured.
                if texture_has_colour(&scene.textures[slot as usize]) {
                    slot_by_id.insert(m.id, slot);
                } else {
                    flat_colour += 1;
                }
            }
            None => {
                data_map_materials += 1;
                let maps = ow_tank::material::textures_with_format(data, m.material)
                    .map(|v| v.len())
                    .unwrap_or(0);
                report.push(format!(
                    "  material 0x{:016x} (id 0x{:016x}): {maps} texture(s), none stored as sRGB — data maps, not base colour",
                    m.material, m.id
                ));
            }
        }
    }
    HeroLook {
        materials: look_materials.len(),
        ambiguous: ambiguous_ids.len(),
        unreadable: unreadable_materials,
        data_maps: data_map_materials,
        flat: flat_colour,
        slots: slot_by_id,
    }
}
