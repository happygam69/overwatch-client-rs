//! The collision bridge turns the single-resolved map scene into a sweepable
//! `ow_sim::walk::World` without resolving the map a second time.
//!
//! Skipped when no install is present. Read-only.

use ow_tank::classreg::ClassRegistry;
use ow_tank::keytable::Sources;
use ow_tank::range_world::RangeWorld;
use ow_tank::{mapresolve, GameData, ManifestSelector};

#[test]
fn collision_comes_from_the_same_resolved_scene_as_the_geometry() {
    let Some(root) = ow_casc::install::detect_root() else {
        return;
    };
    let sources = Sources::discover(std::slice::from_ref(&root));
    let Ok(data) = GameData::open(&root, &ManifestSelector::default(), &sources) else {
        return;
    };
    let classreg = ClassRegistry::load_from_sources(&sources);
    if classreg.is_empty() {
        eprintln!("no STU class checkout; skipping the collision bridge test");
        return;
    }
    let kinds = sources.chunk_kinds().expect("chunk-kind table");
    let resolved = mapresolve::resolve_practice_range(&data, &kinds).expect("practice scene");
    let range = RangeWorld::from_resolved(&data, classreg.inner(), &resolved.scene)
        .expect("collision world from the same scene");
    assert_eq!(range.level_shapes, 1);
    let world = ow_scene::walk_world(&range);
    assert_eq!(world.shape_count(), range.placed.len());
    assert_eq!(world.byte_len(), range.mesh.bytes().len());
    // The level collider is the last placed shape and spans the map; sweep
    // down over its root box to prove the bridge's shape records reach the
    // verified narrowphase.
    let level = range.level()[0];
    let at = [
        (level.low[0] + level.high[0]) * 0.5,
        level.high[1] + 20.0,
        (level.low[2] + level.high[2]) * 0.5,
    ];
    assert!(
        world
            .sweep(at, [at[0], at[1] - 200.0, at[2]], 0.2)
            .is_some(),
        "a downward sweep should meet the level collider"
    );
}
