//! The loaded scene retains its world, engine schedule and load state, and the
//! structured report agrees with the geometry/install oracles.
//!
//! Skipped when no install is present. Read-only.

#[test]
fn the_loaded_practice_world_reports_its_retained_layers() {
    let loaded = match ow_scene::load(&[]) {
        Ok(loaded) => loaded,
        Err(e) => {
            eprintln!("no install ({e}); skipping");
            return;
        }
    };
    let report = loaded.report();
    assert_eq!(report.schema, ow_scene::report::REPORT_SCHEMA);
    let map = report.map.as_ref().expect("a map world was retained");
    assert_eq!(map.requested_chunks, 34);
    assert_eq!(map.opened_chunks, 34);
    assert!(map.unregistered_chunks.is_empty());
    assert!(map.unopened_chunks.is_empty());
    assert!(map.parse_errors.is_empty());
    assert_eq!(map.entity_count, 550, "practice entity placeables");
    assert_eq!(map.component_count, 644, "practice component records");
    assert_eq!(map.trigger_volume_count, 2, "kind-0x17 trigger volumes");
    assert!(map.area_box_count > 0, "kind-0x0A area boxes");
    assert_eq!(
        map.placeables_by_kind
            .iter()
            .map(|r| r.count)
            .sum::<usize>(),
        1358
    );
    let entity_row = map
        .placeables_by_kind
        .iter()
        .find(|row| row.kind == 0x0B)
        .expect("entity placeables are tallied");
    assert_eq!(entity_row.count, 550);
    assert!(map
        .chunks_by_kind
        .iter()
        .any(|row| row.kind == 0x11 && row.name == "MAP_CHUNK_COLLISION"));
    assert!(map
        .chunks_by_kind
        .iter()
        .any(|row| row.kind == 0x12 && row.name == "MAP_CHUNK_PATHING"));
    assert!(map
        .component_histogram
        .iter()
        .any(|row| row.id == 0x02 && row.count == 475));

    let geo = &report.geometry;
    assert_eq!(geo.models_loaded, 229);
    assert_eq!(geo.placements, 2449);
    assert_eq!(geo.draws, 884);
    assert_eq!(geo.triangles, 1_272_439);
    assert_eq!(geo.vertices, loaded.scene.vertices.len());
    assert_eq!(geo.indices, loaded.scene.indices.len());
    assert_eq!(geo.textures, loaded.scene.textures.len());
    assert!(geo.model_origin_bounds.is_some());

    assert_eq!(report.camera.source, "default-median");
    assert_eq!(report.camera.eye, loaded.scene.eye.to_array());
    assert_eq!(report.load.state, "WORLD_RUNNING");
    assert_eq!(report.load.state_value, 11);
    assert_eq!(report.load.history.len(), 10);
    assert_eq!(report.load.history[0], "WAITING");
    assert_eq!(report.load.history.last(), Some(&"WORLD_RUNNING"));
    assert_eq!(report.engine.slot_count, 65);
    assert_eq!(report.engine.registered_count, 64);
    assert_eq!(report.engine.stub_count, 31);
    assert!(report
        .engine
        .known_roles
        .iter()
        .any(|role| role.slot == 0x2f0 && role.role.contains("StoreSystem_C")));
    assert!(report
        .engine
        .known_roles
        .iter()
        .any(|role| role.slot == 0x330 && role.role.contains("graphics-device")));

    let text = report.to_text();
    assert!(text.contains("schema: ow-scene.report/1"));
    assert!(text.contains("entities: 550, components: 644"));
    assert!(text.contains("load: WORLD_RUNNING"));
    let json = report.to_json();
    assert!(json.starts_with("{\"schema\":\"ow-scene.report/1\""));
    assert!(json.contains("\"entity_count\":550"));
    assert!(json.contains("\"state\":\"WORLD_RUNNING\""));
    assert_eq!(
        json,
        loaded.report().to_json(),
        "the report is deterministic"
    );
}
