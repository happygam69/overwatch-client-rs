//! The persistent map world model, built from the install's own assets.
//!
//! Expected values, not seeds: the world resolves the practice range and the
//! Cairo named map through the header/variation pairing and opens the loader's
//! chunk set. Component records are parsed at each entity's own stream offset.
//!
//! Skipped when no install is present. Read-only.
//!
//! ```text
//! cargo test -p ow-tank --test world_real -- --nocapture
//! ```

use std::collections::BTreeSet;

use ow_tank::classreg::ClassRegistry;
use ow_tank::keytable::Sources;
use ow_tank::mapresolve;
use ow_tank::world::{MapSelection, MapWorld, SelectionKind};
use ow_tank::{GameData, ManifestSelector};

const PRACTICE_HEADER: u64 = 0x0790_0000_0000_0688;
const PRACTICE_MAP_NAME: &str = "Maps\\TrainingRoom\\Training Room - Practice";
const PRACTICE_BASE_MAP: u64 = 0x0800_0000_0000_0688;
const PRACTICE_SCENE_MAP: u64 = 0x0800_0000_0F69_002E;
const PRACTICE_MODE: u64 = 0x0230_0000_0000_0018;
const PRACTICE_VARIANT: u64 = 0x0D80_0000_0000_8F9D;
const PRACTICE_LAYER: u64 = 0x0800_0100_0F69_002E;

const CAIRO_NAME: &str = "Maps\\Cairo\\Cairo - Anubis - PvP";
const CAIRO_HEADER: u64 = 0x0790_0000_0000_005B;
const CAIRO_BASE_MAP: u64 = 0x0800_0000_0000_005B;
const CAIRO_SCENE_MAP: u64 = 0x0800_0000_EB17_A0F1;
const CAIRO_MODE: u64 = 0x0230_0000_0000_0014;
const CAIRO_LAYER: u64 = 0x0800_0100_0000_005B;

const COMPONENT_MODEL: u32 = 2;
const MODEL_COMPONENT_ROOT: u32 = 0x02DE_EEA0;

fn open() -> Option<(GameData, Sources)> {
    let root = ow_casc::install::detect_root()?;
    let sources = Sources::discover(std::slice::from_ref(&root));
    match GameData::open(&root, &ManifestSelector::default(), &sources) {
        Ok(data) => Some((data, sources)),
        Err(e) => {
            eprintln!("note: install not readable here ({e}); nothing to assert");
            None
        }
    }
}

#[test]
fn practice_world_retains_source_entities_components_and_volumes() {
    let Some((data, sources)) = open() else {
        return;
    };
    let kinds = sources
        .chunk_kinds()
        .expect("the client's chunk-kind table is readable");
    let classreg = ClassRegistry::load_from_sources(&sources);
    let classes = (!classreg.is_empty()).then(|| classreg.inner());

    let world = MapWorld::load(&data, &kinds, MapSelection::PracticeRange, classes)
        .expect("the practice world loads");

    // -----------------------------------------------------------------------
    // Source metadata.
    // -----------------------------------------------------------------------
    assert_eq!(world.source.selection, SelectionKind::PracticeRange);
    assert_eq!(world.source.header, Some(PRACTICE_HEADER));
    assert_eq!(world.source.map_name.as_deref(), Some(PRACTICE_MAP_NAME));
    assert_eq!(world.source.base_map, Some(PRACTICE_BASE_MAP));
    assert_eq!(world.source.scene_map, PRACTICE_SCENE_MAP);
    assert_eq!(world.source.game_mode, Some(PRACTICE_MODE));
    assert_eq!(world.source.mode_name.as_deref(), Some("Practice Range"));
    assert_eq!(world.source.variation_index, Some(0));
    assert_eq!(world.source.variant, Some(PRACTICE_VARIANT));
    assert_eq!(world.source.layer, Some(PRACTICE_LAYER));
    assert!(world.source.resource_key.is_some());
    assert_eq!(world.source.header_matches, 1);

    // The scene-map metadata scan finds the same single header variation.
    let matches = mapresolve::find_header_for_scene_map(&data, PRACTICE_SCENE_MAP);
    assert_eq!(matches.len(), 1);
    assert_eq!(matches[0].header, PRACTICE_HEADER);
    assert_eq!(matches[0].variation.index, 0);
    assert_eq!(matches[0].map_name, PRACTICE_MAP_NAME);

    // -----------------------------------------------------------------------
    // Scene and placeables.
    // -----------------------------------------------------------------------
    assert_eq!(world.scene.chunks.len(), 34);
    assert!(
        world.scene.unregistered.is_empty(),
        "unregistered: {:x?}",
        world.scene.unregistered
    );
    assert!(world.scene.unopened.is_empty(), "unopened chunks");
    assert_eq!(world.scene.placeables, 1358);
    assert_eq!(world.placeables().count(), 1358);
    assert_eq!(world.scene.entities, 550);

    let chunk_kinds = world.chunk_kind_counts();
    assert_eq!(chunk_kinds.len(), 34);
    assert_eq!(chunk_kinds.values().sum::<usize>(), 34);
    assert_eq!(chunk_kinds.get(&0x0B), Some(&1));
    let placeable_kinds = world.placeable_kind_counts();
    assert_eq!(placeable_kinds.get(&0x01), Some(&229));
    assert_eq!(placeable_kinds.get(&0x0B), Some(&550));
    assert_eq!(placeable_kinds.values().sum::<usize>(), 1358);

    // -----------------------------------------------------------------------
    // Entity records and their component STU streams.
    // -----------------------------------------------------------------------
    assert_eq!(world.entities.len(), 550);
    assert_eq!(world.component_count(), 644);
    let distinct_ids: BTreeSet<u32> = world
        .entities
        .iter()
        .flat_map(|e| e.components.iter().map(|c| c.id))
        .collect();
    assert_eq!(distinct_ids.len(), 13, "distinct component ids");
    let with_model = world
        .entities
        .iter()
        .filter(|e| e.components.iter().any(|c| c.id == COMPONENT_MODEL))
        .count();
    assert_eq!(with_model, 475, "entities carrying component id 2");

    let model_components: Vec<_> = world
        .entities
        .iter()
        .flat_map(|e| e.components.iter())
        .filter(|c| c.id == COMPONENT_MODEL)
        .collect();
    assert!(!model_components.is_empty());
    let parsed_models = model_components
        .iter()
        .filter(|c| c.root_class.is_some())
        .count();
    assert!(parsed_models > 0, "at least one model stream parsed");
    for c in model_components.iter().filter(|c| c.root_class.is_some()) {
        assert_eq!(
            c.root_class,
            Some(MODEL_COMPONENT_ROOT),
            "component 2 root class"
        );
    }
    if let Some(def) = classes.and_then(|reg| reg.class(MODEL_COMPONENT_ROOT)) {
        assert!(
            model_components
                .iter()
                .all(|c| c.class_name.as_deref() == Some(def.name.as_str())),
            "when the class registry is present it names the model component"
        );
    }

    let histogram = world.component_histogram();
    assert_eq!(histogram.values().sum::<usize>(), 644);
    let histogram_model: usize = histogram
        .iter()
        .filter(|((id, _, _), _)| *id == COMPONENT_MODEL)
        .map(|(_, n)| *n)
        .sum();
    assert_eq!(histogram_model, 475);
    let keys: Vec<_> = histogram.keys().cloned().collect();
    let mut sorted = keys.clone();
    sorted.sort();
    assert_eq!(
        keys, sorted,
        "histogram sorted by (id, root_class, class_name)"
    );

    // -----------------------------------------------------------------------
    // Trigger volumes and area boxes.
    // -----------------------------------------------------------------------
    assert_eq!(world.trigger_volumes.len(), 2);
    for v in &world.trigger_volumes {
        assert!(v.centre.iter().all(|f| f.is_finite()));
        assert!(v.extents.iter().all(|f| f.is_finite() && *f > 0.0));
    }
    assert!(!world.areas.is_empty(), "area boxes collected");

    eprintln!(
        "practice world: {} chunks, {} placeables, {} entities, {} components \
         ({} distinct ids, {} model components), {} trigger volume(s), {} area box(es); \
         header 0x{:016x}, scene 0x{:016x}, mode 0x{:016x}",
        world.scene.chunks.len(),
        world.scene.placeables,
        world.entities.len(),
        world.component_count(),
        distinct_ids.len(),
        model_components.len(),
        world.trigger_volumes.len(),
        world.areas.len(),
        world.source.header.unwrap_or(0),
        world.source.scene_map,
        world.source.game_mode.unwrap_or(0),
    );
}

#[test]
fn cairo_named_variation_selects_its_scene_map_and_metadata() {
    let Some((data, sources)) = open() else {
        return;
    };
    let kinds = sources
        .chunk_kinds()
        .expect("the client's chunk-kind table is readable");

    let world = MapWorld::load(
        &data,
        &kinds,
        MapSelection::Named {
            name: CAIRO_NAME.to_string(),
            variation: 0,
        },
        None,
    )
    .expect("the Cairo variation world loads");

    assert_eq!(
        world.source.selection,
        SelectionKind::Named {
            name: CAIRO_NAME.to_string(),
            variation: 0,
        }
    );
    assert_eq!(world.source.header, Some(CAIRO_HEADER));
    assert_eq!(world.source.map_name.as_deref(), Some(CAIRO_NAME));
    assert_eq!(world.source.base_map, Some(CAIRO_BASE_MAP));
    assert_eq!(world.source.scene_map, CAIRO_SCENE_MAP);
    assert_eq!(world.source.game_mode, Some(CAIRO_MODE));
    assert_eq!(world.source.mode_name.as_deref(), Some("Assault"));
    assert_eq!(world.source.variation_index, Some(0));
    assert_eq!(world.source.layer, Some(CAIRO_LAYER));
    assert_eq!(world.source.header_matches, 1);

    assert_eq!(world.scene.chunks.len(), 34);
    assert!(
        world.scene.unregistered.is_empty(),
        "unregistered: {:x?}",
        world.scene.unregistered
    );
    assert!(world.scene.unopened.is_empty(), "unopened chunks");
    assert_eq!(world.scene.placeables, 1816);
    assert_eq!(world.placeables().count(), 1816);
    assert_eq!(world.scene.models, 327);
    assert_eq!(world.scene.entities, 909);
    assert_eq!(world.entities.len(), 909);

    let matches = mapresolve::find_header_for_scene_map(&data, CAIRO_SCENE_MAP);
    assert_eq!(matches.len(), 1);
    assert_eq!(matches[0].header, CAIRO_HEADER);
    assert_eq!(matches[0].variation.index, 0);
    assert_eq!(matches[0].mode_name.as_deref(), Some("Assault"));

    eprintln!(
        "Cairo named variation 0: header 0x{:016x}, scene 0x{:016x}; {} chunks, \
         {} placeables, {} models, {} entity refs",
        world.source.header.unwrap_or(0),
        world.source.scene_map,
        world.scene.chunks.len(),
        world.scene.placeables,
        world.scene.models,
        world.scene.entities,
    );
}

#[test]
fn scene_map_selection_attaches_the_unique_header_metadata() {
    let Some((data, sources)) = open() else {
        return;
    };
    let kinds = sources
        .chunk_kinds()
        .expect("the client's chunk-kind table is readable");

    let world = MapWorld::load(
        &data,
        &kinds,
        MapSelection::SceneMap(PRACTICE_SCENE_MAP),
        None,
    )
    .expect("the practice scene map world loads");

    assert_eq!(
        world.source.selection,
        SelectionKind::SceneMap(PRACTICE_SCENE_MAP)
    );
    assert_eq!(world.source.scene_map, PRACTICE_SCENE_MAP);
    assert_eq!(world.source.header, Some(PRACTICE_HEADER));
    assert_eq!(world.source.map_name.as_deref(), Some(PRACTICE_MAP_NAME));
    assert_eq!(world.source.base_map, Some(PRACTICE_BASE_MAP));
    assert_eq!(world.source.game_mode, Some(PRACTICE_MODE));
    assert_eq!(world.source.mode_name.as_deref(), Some("Practice Range"));
    assert_eq!(world.source.variation_index, Some(0));
    assert_eq!(world.source.variant, Some(PRACTICE_VARIANT));
    assert_eq!(world.source.layer, Some(PRACTICE_LAYER));
    assert_eq!(world.source.header_matches, 1);
    assert_eq!(world.scene.chunks.len(), 34);
    assert_eq!(world.scene.placeables, 1358);
}
