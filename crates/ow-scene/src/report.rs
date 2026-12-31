//! Structured scene/world inspection: one report built from the retained
//! [`LoadedScene`](crate::world::LoadedScene), not from `println!` strings.
//!
//! The report joins the four layers the viewer uses:
//!
//! * the map selection and resolved chunk set (`ow_tank::mapresolve::Scene`),
//! * the retained entity/component, trigger and area world
//!   (`ow_tank::world::MapWorld`),
//! * the geometry built from that world ([`crate::Scene`]),
//! * the engine runtime schedule (`ow_engine::runtime::EngineRuntime`) and the
//!   twelve-state load machine ([`crate::loadstate::LoadMachine`]).
//!
//! It is deliberately plain data: tests and tools can inspect fields without
//! parsing the viewer's stdout, and [`SceneReport::to_text`] /
//! [`SceneReport::to_json`] are deterministic renderings of the same struct.

use std::fmt::Write;

use ow_engine::subsystems::STUB_CTOR;
use ow_tank::chunkkind;

use crate::world::LoadedScene;

/// Version tag carried by the JSON report.
pub const REPORT_SCHEMA: &str = "ow-scene.report/1";

/// One chunk-kind row of the resolved chunk histogram.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct ChunkKindCount {
    pub kind: u8,
    pub name: &'static str,
    pub chunks: usize,
    pub bytes: usize,
    pub placeables: usize,
}

/// One placeable-kind row of the retained placeable histogram.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct PlaceableKindCount {
    pub kind: u8,
    pub name: &'static str,
    pub count: usize,
}

/// One entity-component row, grouped by component id and parsed root class.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct ComponentCount {
    pub id: u32,
    pub root_class: Option<u32>,
    pub class_name: Option<String>,
    pub count: usize,
}

/// One chunk that opened but whose placeable walk failed.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct ChunkParseError {
    pub chunk: u64,
    pub kind: u8,
    pub error: String,
}

/// Map metadata, chunk resolution, entities/components and spawn-related map
/// records.
#[derive(Debug, Clone, PartialEq)]
pub struct MapReport {
    pub selection: String,
    pub scene_map: u64,
    pub header: Option<u64>,
    pub map_name: Option<String>,
    pub base_map: Option<u64>,
    pub game_mode: Option<u64>,
    pub mode_name: Option<String>,
    pub variation_index: Option<usize>,
    pub variant: Option<u64>,
    pub layer: Option<u64>,
    pub resource_key: Option<u64>,
    pub header_matches: usize,
    pub requested_chunks: usize,
    pub opened_chunks: usize,
    pub unregistered_chunks: Vec<u64>,
    pub unopened_chunks: Vec<u64>,
    pub parse_errors: Vec<ChunkParseError>,
    pub chunks_by_kind: Vec<ChunkKindCount>,
    pub placeables_by_kind: Vec<PlaceableKindCount>,
    pub entity_count: usize,
    pub component_count: usize,
    pub component_histogram: Vec<ComponentCount>,
    /// Kind-`0x16` placeables (MAP_PLACEABLE_TYPE_SPAWN_GROUP).
    pub spawn_group_records: usize,
    /// Kind-`0x19` placeables (MAP_PLACEABLE_SPAWN_VOLUME).
    pub spawn_volume_records: usize,
    /// Kind-`0x1E` placeables (MAP_PLACEABLE_TYPE_DYNAMIC_SPAWN_POINT).
    pub dynamic_spawn_point_records: usize,
    /// Kind-`0x1B` chunks (MAP_CHUNK_DYNAMIC_SPAWN_GROUPS).
    pub dynamic_spawn_group_chunks: usize,
    pub trigger_volume_count: usize,
    pub area_box_count: usize,
    pub placeable_bounds: Option<([f32; 3], [f32; 3])>,
}

/// Geometry counts from the assembled [`crate::Scene`].
#[derive(Debug, Clone, PartialEq)]
pub struct GeometryReport {
    pub models_loaded: usize,
    pub placements: usize,
    pub vertices: usize,
    pub indices: usize,
    pub draws: usize,
    pub triangles: usize,
    pub textures: usize,
    pub model_origin_bounds: Option<([f32; 3], [f32; 3])>,
}

/// The camera seed the builder chose and why.
#[derive(Debug, Clone, PartialEq)]
pub struct CameraReport {
    pub eye: [f32; 3],
    pub yaw: f32,
    pub pitch: f32,
    pub source: &'static str,
    pub note: &'static str,
}

/// The load machine's state and transition history.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct LoadReport {
    pub state: &'static str,
    pub state_value: u8,
    pub history: Vec<&'static str>,
    pub systems: usize,
}

/// One named engine subsystem slot.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct EngineRole {
    pub slot: u32,
    pub role: &'static str,
}

/// Engine runtime schedule and interface-registry counts.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct EngineReport {
    pub slot_count: usize,
    pub registered_count: usize,
    pub stub_count: usize,
    pub known_roles: Vec<EngineRole>,
}

/// The whole inspection report.
#[derive(Debug, Clone, PartialEq)]
pub struct SceneReport {
    pub schema: &'static str,
    pub map: Option<MapReport>,
    pub geometry: GeometryReport,
    pub camera: CameraReport,
    pub load: LoadReport,
    pub engine: EngineReport,
}

fn chunk_kind_name(kind: u8) -> &'static str {
    chunkkind::entry_for_kind(kind).map_or("UNKNOWN", |entry| entry.name)
}

fn origin_bounds(origins: &[[f32; 3]]) -> Option<([f32; 3], [f32; 3])> {
    let first = origins.first()?;
    let mut low = *first;
    let mut high = *first;
    for p in origins.iter().skip(1) {
        for lane in 0..3 {
            low[lane] = low[lane].min(p[lane]);
            high[lane] = high[lane].max(p[lane]);
        }
    }
    Some((low, high))
}

impl SceneReport {
    /// Build the report from a loaded scene.
    #[must_use]
    pub fn from_loaded(loaded: &LoadedScene) -> Self {
        let map = loaded.map.as_ref().map(|world| {
            let source = &world.source;
            let selection = match &source.selection {
                ow_tank::world::SelectionKind::PracticeRange => {
                    "practice-range (viewer default)".to_string()
                }
                ow_tank::world::SelectionKind::Named { name, variation } => {
                    format!("named header variation {variation} (viewer default): {name}")
                }
                ow_tank::world::SelectionKind::SceneMap(map) => {
                    format!("scene map 0x{map:016x} (client level-load identity)")
                }
            };
            let mut by_kind: std::collections::BTreeMap<u8, ChunkKindCount> =
                std::collections::BTreeMap::new();
            for chunk in &world.scene.chunks {
                let entry = by_kind.entry(chunk.kind).or_insert_with(|| ChunkKindCount {
                    kind: chunk.kind,
                    name: chunk_kind_name(chunk.kind),
                    chunks: 0,
                    bytes: 0,
                    placeables: 0,
                });
                entry.chunks += 1;
                entry.bytes += chunk.size;
                entry.placeables += chunk.placeables();
            }
            let chunks_by_kind: Vec<ChunkKindCount> = by_kind.into_values().collect();
            let placeables_by_kind: Vec<PlaceableKindCount> = world
                .placeable_kind_counts()
                .into_iter()
                .map(|(kind, count)| PlaceableKindCount {
                    kind,
                    name: chunk_kind_name(kind),
                    count,
                })
                .collect();
            let parse_errors: Vec<ChunkParseError> = world
                .scene
                .chunks
                .iter()
                .filter_map(|chunk| {
                    chunk.parse_error.as_ref().map(|error| ChunkParseError {
                        chunk: chunk.guid,
                        kind: chunk.kind,
                        error: error.clone(),
                    })
                })
                .collect();
            let component_histogram: Vec<ComponentCount> = world
                .component_histogram()
                .into_iter()
                .map(|((id, root_class, class_name), count)| ComponentCount {
                    id,
                    root_class,
                    class_name,
                    count,
                })
                .collect();
            let placeable_count_of = |kind: u8| -> usize {
                world
                    .scene
                    .chunks
                    .iter()
                    .filter(|chunk| chunk.kind == kind)
                    .filter_map(|chunk| chunk.chunk.as_ref())
                    .map(|parsed| parsed.placeables.len())
                    .sum()
            };
            MapReport {
                selection,
                scene_map: source.scene_map,
                header: source.header,
                map_name: source.map_name.clone(),
                base_map: source.base_map,
                game_mode: source.game_mode,
                mode_name: source.mode_name.clone(),
                variation_index: source.variation_index,
                variant: source.variant,
                layer: source.layer,
                resource_key: source.resource_key,
                header_matches: source.header_matches,
                requested_chunks: world.scene.requested.len(),
                opened_chunks: world.scene.chunks.len(),
                unregistered_chunks: world.scene.unregistered.clone(),
                unopened_chunks: world.scene.unopened.clone(),
                parse_errors,
                chunks_by_kind,
                placeables_by_kind,
                entity_count: world.entities.len(),
                component_count: world.component_count(),
                component_histogram,
                spawn_group_records: placeable_count_of(0x16),
                spawn_volume_records: placeable_count_of(0x19),
                dynamic_spawn_point_records: placeable_count_of(0x1E),
                dynamic_spawn_group_chunks: world
                    .scene
                    .chunks
                    .iter()
                    .filter(|chunk| chunk.kind == 0x1B)
                    .count(),
                trigger_volume_count: world.trigger_volumes.len(),
                area_box_count: world.areas.len(),
                placeable_bounds: world.scene.bounds,
            }
        });

        let origins: Vec<[f32; 3]> = loaded
            .scene
            .origins
            .iter()
            .map(|origin| origin.to_array())
            .collect();
        let geometry = GeometryReport {
            models_loaded: loaded.scene.models_loaded,
            placements: loaded.scene.placements,
            vertices: loaded.scene.vertices.len(),
            indices: loaded.scene.indices.len(),
            draws: loaded.scene.draws.len(),
            triangles: loaded.scene.triangle_count(),
            textures: loaded.scene.textures.len(),
            model_origin_bounds: origin_bounds(&origins),
        };
        let camera = CameraReport {
            eye: loaded.scene.eye.to_array(),
            yaw: loaded.scene.yaw,
            pitch: loaded.scene.pitch,
            source: loaded.camera_source.name(),
            note: "viewer framing default; the client camera is a per-entity view state, not a map record",
        };
        let load = LoadReport {
            state: loaded.load.state().name(),
            state_value: loaded.load.state().value(),
            history: loaded
                .load
                .history()
                .iter()
                .map(|state| state.name())
                .collect(),
            systems: loaded.load.system_count(),
        };
        let members = loaded.engine.members();
        let engine = EngineReport {
            slot_count: loaded.engine.slot_count(),
            registered_count: loaded.engine.registered_count(),
            stub_count: members
                .iter()
                .filter(|instance| instance.producer == STUB_CTOR)
                .count(),
            known_roles: members
                .iter()
                .filter_map(|instance| {
                    instance.role.map(|role| EngineRole {
                        slot: instance.slot,
                        role,
                    })
                })
                .collect(),
        };
        SceneReport {
            schema: REPORT_SCHEMA,
            map,
            geometry,
            camera,
            load,
            engine,
        }
    }

    /// Deterministic plain-text rendering, one fact per line.
    #[must_use]
    pub fn to_text(&self) -> String {
        let mut out = String::new();
        let _ = writeln!(out, "schema: {}", self.schema);
        if let Some(map) = &self.map {
            let _ = writeln!(out, "map: {}", map.selection);
            let _ = writeln!(out, "  scene_map: 0x{:016x}", map.scene_map);
            if let Some(header) = map.header {
                let _ = writeln!(out, "  header: 0x{header:016x}");
            }
            if let Some(name) = &map.map_name {
                let _ = writeln!(out, "  map_name: {name}");
            }
            if let Some(base) = map.base_map {
                let _ = writeln!(out, "  base_map: 0x{base:016x}");
            }
            if let Some(mode) = map.game_mode {
                let _ = writeln!(
                    out,
                    "  mode: 0x{mode:016x} ({})",
                    map.mode_name.as_deref().unwrap_or("-")
                );
            }
            if let Some(index) = map.variation_index {
                if let Some(variant) = map.variant {
                    let _ = writeln!(
                        out,
                        "  variation: {index} variant 0x{variant:016x} header_matches {}",
                        map.header_matches
                    );
                }
            }
            let _ = writeln!(
                out,
                "  chunks: {} requested, {} opened, {} unregistered, {} unopened, {} parse errors",
                map.requested_chunks,
                map.opened_chunks,
                map.unregistered_chunks.len(),
                map.unopened_chunks.len(),
                map.parse_errors.len()
            );
            for row in &map.chunks_by_kind {
                let _ = writeln!(
                    out,
                    "  chunk_kind 0x{:02x} {}: {} chunk(s), {} B, {} placeable(s)",
                    row.kind, row.name, row.chunks, row.bytes, row.placeables
                );
            }
            for row in &map.placeables_by_kind {
                let _ = writeln!(
                    out,
                    "  placeable_kind 0x{:02x} {}: {}",
                    row.kind, row.name, row.count
                );
            }
            let _ = writeln!(
                out,
                "  entities: {}, components: {}",
                map.entity_count, map.component_count
            );
            for row in &map.component_histogram {
                let root = row
                    .root_class
                    .map(|hash| format!("0x{hash:08x}"))
                    .unwrap_or_else(|| "-".to_string());
                let name = row.class_name.as_deref().unwrap_or("-");
                let _ = writeln!(
                    out,
                    "  component id 0x{:02x} root {} {}: {}",
                    row.id, root, name, row.count
                );
            }
            let _ = writeln!(
                out,
                "  spawn_metadata: groups {}, volumes {}, dynamic_points {}, dynamic_group_chunks {} (map data; no client-side spawn selector)",
                map.spawn_group_records,
                map.spawn_volume_records,
                map.dynamic_spawn_point_records,
                map.dynamic_spawn_group_chunks
            );
            let _ = writeln!(
                out,
                "  triggers: {}, area boxes: {}",
                map.trigger_volume_count, map.area_box_count
            );
            if let Some((low, high)) = map.placeable_bounds {
                let _ = writeln!(
                    out,
                    "  placeable_bounds: ({:.3}, {:.3}, {:.3}) .. ({:.3}, {:.3}, {:.3})",
                    low[0], low[1], low[2], high[0], high[1], high[2]
                );
            }
        } else {
            let _ = writeln!(out, "map: none");
        }
        let geo = &self.geometry;
        let _ = writeln!(
            out,
            "geometry: models {}, placements {}, draws {}, triangles {}, vertices {}, indices {}, textures {}",
            geo.models_loaded,
            geo.placements,
            geo.draws,
            geo.triangles,
            geo.vertices,
            geo.indices,
            geo.textures
        );
        if let Some((low, high)) = geo.model_origin_bounds {
            let _ = writeln!(
                out,
                "model_origin_bounds: ({:.3}, {:.3}, {:.3}) .. ({:.3}, {:.3}, {:.3})",
                low[0], low[1], low[2], high[0], high[1], high[2]
            );
        }
        let _ = writeln!(
            out,
            "camera: eye ({:.3}, {:.3}, {:.3}), yaw {:.3}, pitch {:.3}, source {}",
            self.camera.eye[0],
            self.camera.eye[1],
            self.camera.eye[2],
            self.camera.yaw,
            self.camera.pitch,
            self.camera.source
        );
        let _ = writeln!(out, "  note: {}", self.camera.note);
        let _ = writeln!(
            out,
            "load: {} ({}), history {}, systems {}",
            self.load.state,
            self.load.state_value,
            self.load.history.join(" -> "),
            self.load.systems
        );
        let _ = writeln!(
            out,
            "engine: {} slots, {} registered, {} stub slots, {} known roles",
            self.engine.slot_count,
            self.engine.registered_count,
            self.engine.stub_count,
            self.engine.known_roles.len()
        );
        for role in &self.engine.known_roles {
            let _ = writeln!(out, "  slot 0x{:03x}: {}", role.slot, role.role);
        }
        out
    }

    /// Deterministic JSON rendering of the same report. No third-party
    /// dependency is needed: the report has no maps or arbitrary nesting.
    #[must_use]
    pub fn to_json(&self) -> String {
        let mut out = String::new();
        out.push('{');
        let _ = write!(out, "\"schema\":{}", quote(self.schema));
        out.push_str(",\"map\":");
        match &self.map {
            None => out.push_str("null"),
            Some(map) => {
                out.push('{');
                let _ = write!(
                    out,
                    "\"selection\":{},\"scene_map\":\"0x{:016x}\",\"header\":{},\"map_name\":{},\"base_map\":{},\"game_mode\":{},\"mode_name\":{},\"variation_index\":{},\"variant\":{},\"layer\":{},\"resource_key\":{},\"header_matches\":{},\"requested_chunks\":{},\"opened_chunks\":{},\"unregistered_chunks\":{},\"unopened_chunks\":{},\"parse_errors\":{}",
                    quote(&map.selection),
                    map.scene_map,
                    opt_hex(map.header),
                    opt_quote(map.map_name.as_deref()),
                    opt_hex(map.base_map),
                    opt_hex(map.game_mode),
                    opt_quote(map.mode_name.as_deref()),
                    opt_usize(map.variation_index),
                    opt_hex(map.variant),
                    opt_hex(map.layer),
                    opt_hex(map.resource_key),
                    map.header_matches,
                    map.requested_chunks,
                    map.opened_chunks,
                    hex_array(&map.unregistered_chunks),
                    hex_array(&map.unopened_chunks),
                    parse_errors_json(&map.parse_errors),
                );
                out.push_str(",\"chunks_by_kind\":[");
                for (i, row) in map.chunks_by_kind.iter().enumerate() {
                    if i > 0 {
                        out.push(',');
                    }
                    let _ = write!(
                        out,
                        "{{\"kind\":{},\"name\":{},\"chunks\":{},\"bytes\":{},\"placeables\":{}}}",
                        row.kind,
                        quote(row.name),
                        row.chunks,
                        row.bytes,
                        row.placeables
                    );
                }
                out.push_str("],\"placeables_by_kind\":[");
                for (i, row) in map.placeables_by_kind.iter().enumerate() {
                    if i > 0 {
                        out.push(',');
                    }
                    let _ = write!(
                        out,
                        "{{\"kind\":{},\"name\":{},\"count\":{}}}",
                        row.kind,
                        quote(row.name),
                        row.count
                    );
                }
                out.push_str("],\"entity_count\":");
                let _ = write!(out, "{}", map.entity_count);
                out.push_str(",\"component_count\":");
                let _ = write!(out, "{}", map.component_count);
                out.push_str(",\"component_histogram\":[");
                for (i, row) in map.component_histogram.iter().enumerate() {
                    if i > 0 {
                        out.push(',');
                    }
                    let _ = write!(
                        out,
                        "{{\"id\":{},\"root_class\":{},\"class_name\":{},\"count\":{}}}",
                        row.id,
                        opt_hex(row.root_class.map(u64::from)),
                        opt_quote(row.class_name.as_deref()),
                        row.count
                    );
                }
                let _ = write!(
                    out,
                    "],\"spawn_metadata\":{{\"groups\":{},\"volumes\":{},\"dynamic_points\":{},\"dynamic_group_chunks\":{}}},\"trigger_volume_count\":{},\"area_box_count\":{},\"placeable_bounds\":{}}}",
                    map.spawn_group_records,
                    map.spawn_volume_records,
                    map.dynamic_spawn_point_records,
                    map.dynamic_spawn_group_chunks,
                    map.trigger_volume_count,
                    map.area_box_count,
                    opt_bounds(map.placeable_bounds)
                );
            }
        }
        let geo = &self.geometry;
        let _ = write!(
            out,
            ",\"geometry\":{{\"models_loaded\":{},\"placements\":{},\"vertices\":{},\"indices\":{},\"draws\":{},\"triangles\":{},\"textures\":{},\"model_origin_bounds\":{}}}",
            geo.models_loaded,
            geo.placements,
            geo.vertices,
            geo.indices,
            geo.draws,
            geo.triangles,
            geo.textures,
            opt_bounds(geo.model_origin_bounds)
        );
        let _ = write!(
            out,
            ",\"camera\":{{\"eye\":[{},{},{}],\"yaw\":{},\"pitch\":{},\"source\":{},\"note\":{}}}",
            json_f32(self.camera.eye[0]),
            json_f32(self.camera.eye[1]),
            json_f32(self.camera.eye[2]),
            json_f32(self.camera.yaw),
            json_f32(self.camera.pitch),
            quote(self.camera.source),
            quote(self.camera.note)
        );
        out.push_str(",\"load\":{\"state\":");
        let _ = write!(
            out,
            "{},\"state_value\":{},\"history\":[",
            quote(self.load.state),
            self.load.state_value
        );
        for (i, state) in self.load.history.iter().enumerate() {
            if i > 0 {
                out.push(',');
            }
            out.push_str(&quote(state));
        }
        let _ = write!(out, "],\"systems\":{}}}", self.load.systems);
        let _ = write!(
            out,
            ",\"engine\":{{\"slot_count\":{},\"registered_count\":{},\"stub_count\":{},\"known_roles\":[",
            self.engine.slot_count, self.engine.registered_count, self.engine.stub_count
        );
        for (i, role) in self.engine.known_roles.iter().enumerate() {
            if i > 0 {
                out.push(',');
            }
            let _ = write!(
                out,
                "{{\"slot\":{},\"role\":{}}}",
                role.slot,
                quote(role.role)
            );
        }
        out.push_str("]}}");
        out
    }
}

impl std::fmt::Display for SceneReport {
    fn fmt(&self, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        f.write_str(&self.to_text())
    }
}

fn quote(text: &str) -> String {
    let mut out = String::with_capacity(text.len() + 2);
    out.push('"');
    for ch in text.chars() {
        match ch {
            '"' => out.push_str("\\\""),
            '\\' => out.push_str("\\\\"),
            '\n' => out.push_str("\\n"),
            '\r' => out.push_str("\\r"),
            '\t' => out.push_str("\\t"),
            c if (c as u32) < 0x20 => {
                let _ = write!(out, "\\u{:04x}", c as u32);
            }
            c => out.push(c),
        }
    }
    out.push('"');
    out
}

fn json_f32(value: f32) -> String {
    if value.is_finite() {
        format!("{value}")
    } else {
        "null".to_string()
    }
}

fn opt_hex(value: Option<u64>) -> String {
    value
        .map(|v| format!("\"0x{v:016x}\""))
        .unwrap_or_else(|| "null".to_string())
}

fn opt_usize(value: Option<usize>) -> String {
    value.map_or_else(|| "null".to_string(), |v| v.to_string())
}

fn opt_quote(value: Option<&str>) -> String {
    value.map_or_else(|| "null".to_string(), quote)
}

fn hex_array(values: &[u64]) -> String {
    let mut out = String::from("[");
    for (i, value) in values.iter().enumerate() {
        if i > 0 {
            out.push(',');
        }
        let _ = write!(out, "\"0x{value:016x}\"");
    }
    out.push(']');
    out
}

fn opt_bounds(bounds: Option<([f32; 3], [f32; 3])>) -> String {
    match bounds {
        None => "null".to_string(),
        Some((low, high)) => format!(
            "[[{},{},{}],[{},{},{}]]",
            json_f32(low[0]),
            json_f32(low[1]),
            json_f32(low[2]),
            json_f32(high[0]),
            json_f32(high[1]),
            json_f32(high[2])
        ),
    }
}

fn parse_errors_json(errors: &[ChunkParseError]) -> String {
    let mut out = String::from("[");
    for (i, error) in errors.iter().enumerate() {
        if i > 0 {
            out.push(',');
        }
        let _ = write!(
            out,
            "{{\"chunk\":\"0x{:016x}\",\"kind\":{},\"error\":{}}}",
            error.chunk,
            error.kind,
            quote(&error.error)
        );
    }
    out.push(']');
    out
}
