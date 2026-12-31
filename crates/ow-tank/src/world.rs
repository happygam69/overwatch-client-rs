//! The persistent map world model: what one map selection resolves to.
//!
//! A [`MapSelection`] names the map asset the client's loader opens. The
//! client has **no** mode/variation selector: its level-load message supplies a
//! type-`0x002` GUID directly (`docs/formats/maps.md`), which is what
//! [`MapSelection::SceneMap`] represents. [`MapSelection::PracticeRange`] and
//! [`MapSelection::Named`] are viewer defaults resolved through
//! [`crate::mapresolve`]'s header queries; they are not client selectors.
//!
//! [`MapWorld`] keeps the source metadata, the resolved scene, the entity
//! component records (each component's STU stream parsed at its record offset),
//! every valid trigger volume from kind-`0x17` chunks, and the area boxes.
//! Trigger volumes are map data, not spawn records: the client carries no
//! player-spawn selector; the player spawn is server/game-mode authoritative.

use std::collections::BTreeMap;
use std::fmt;

use ow_stu::types::ClassRegistry;

use crate::mapchunk::{AreaBox, Body, Kind, MapChunk, Placeable};
use crate::mapresolve::{self, Scene};
use crate::GameData;

/// What map to load.
#[derive(Debug, Clone, PartialEq, Eq)]
pub enum MapSelection {
    /// The practice range's first `"Practice Range"` variation, as
    /// [`mapresolve::find_practice_range`] finds it (a viewer default).
    PracticeRange,
    /// A header named by its exact `m_mapName` and one of its variations, as
    /// [`mapresolve::find_map_by_name`] finds it (a viewer default).
    Named { name: String, variation: usize },
    /// A type-`0x002` scene map asset GUID: the client's level-load identity
    /// path. Header metadata is attached only when exactly one header variation
    /// names this scene map.
    SceneMap(u64),
}

/// The selection that produced a [`MapSource`], mirroring the requested
/// [`MapSelection`].
#[derive(Debug, Clone, PartialEq, Eq)]
pub enum SelectionKind {
    PracticeRange,
    Named { name: String, variation: usize },
    SceneMap(u64),
}

/// Where a [`MapWorld`]'s scene came from, and the header metadata when known.
#[derive(Debug, Clone)]
pub struct MapSource {
    pub selection: SelectionKind,
    /// The type-`0x002` map asset the loader opens.
    pub scene_map: u64,
    /// The describing type-`0x09F` header, when one matched.
    pub header: Option<u64>,
    pub map_name: Option<String>,
    pub base_map: Option<u64>,
    pub game_mode: Option<u64>,
    pub mode_name: Option<String>,
    pub variation_index: Option<usize>,
    pub variant: Option<u64>,
    pub layer: Option<u64>,
    pub resource_key: Option<u64>,
    /// How many header variations named [`MapSource::scene_map`] during a
    /// [`MapSelection::SceneMap`] scan (1 for a directly resolved selection).
    pub header_matches: usize,
}

/// One entity component record with the class its STU stream's root names.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct EntityComponent {
    /// The small component id (`InstanceDataRef::type_hash`).
    pub id: u32,
    /// The component STU stream's offset within the chunk asset.
    pub offset: usize,
    /// The first instance hash in the STU stream at [`EntityComponent::offset`].
    pub root_class: Option<u32>,
    /// The class name from the supplied registry, when it resolves.
    pub class_name: Option<String>,
}

/// One entity placeable and its component records.
#[derive(Debug, Clone, PartialEq)]
pub struct EntityRecord {
    pub chunk: u64,
    pub placeable_index: usize,
    pub offset: usize,
    pub uuid: [u8; 16],
    pub entity: Option<u64>,
    pub identifier: Option<u64>,
    pub translation: [f32; 3],
    pub scale: [f32; 3],
    pub rotation: [f32; 4],
    pub components: Vec<EntityComponent>,
}

/// One `teMAP_PLACEABLE_TYPE_TRIGGER_VOLUME` box, decoded from its chunk.
#[derive(Debug, Clone, Copy, PartialEq)]
pub struct TriggerVolume {
    pub chunk: u64,
    pub placeable_index: usize,
    pub centre: [f32; 3],
    pub axis: [f32; 3],
    pub extents: [f32; 3],
}

/// One selected map: source metadata, scene, entities, trigger volumes and
/// area boxes.
pub struct MapWorld {
    pub source: MapSource,
    pub scene: Scene,
    pub entities: Vec<EntityRecord>,
    pub trigger_volumes: Vec<TriggerVolume>,
    pub areas: Vec<AreaBox>,
}

#[derive(Debug)]
pub enum Error {
    MapResolve(mapresolve::Error),
    /// A named selection asked for a variation the header does not carry.
    VariationOutOfRange {
        name: String,
        variation: usize,
        count: usize,
    },
}

impl fmt::Display for Error {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        match self {
            Error::MapResolve(e) => write!(f, "{e}"),
            Error::VariationOutOfRange {
                name,
                variation,
                count,
            } => write!(
                f,
                "map {name:?} has no variation {variation} (it has {count})"
            ),
        }
    }
}

impl std::error::Error for Error {}

impl From<mapresolve::Error> for Error {
    fn from(e: mapresolve::Error) -> Self {
        Error::MapResolve(e)
    }
}

type Result<T> = std::result::Result<T, Error>;

fn rd_f32_at(bytes: &[u8], at: usize) -> Option<f32> {
    let b = bytes.get(at..at + 4)?;
    Some(f32::from_le_bytes([b[0], b[1], b[2], b[3]]))
}

fn rd_vec3_at(bytes: &[u8], at: usize) -> Option<[f32; 3]> {
    Some([
        rd_f32_at(bytes, at)?,
        rd_f32_at(bytes, at + 4)?,
        rd_f32_at(bytes, at + 8)?,
    ])
}

impl MapSource {
    fn resolve(data: &GameData, selection: MapSelection) -> Result<MapSource> {
        match selection {
            MapSelection::PracticeRange => {
                let range = mapresolve::find_practice_range(data)?;
                Ok(MapSource {
                    selection: SelectionKind::PracticeRange,
                    scene_map: range.scene_map,
                    header: Some(range.header),
                    map_name: Some(range.map_name),
                    base_map: range.base_map,
                    game_mode: Some(range.variation.game_mode),
                    mode_name: Some(range.mode_name),
                    variation_index: Some(range.variation.index),
                    variant: Some(range.variation.variant),
                    layer: Some(range.variation.layer),
                    resource_key: Some(range.variation.resource_key),
                    header_matches: 1,
                })
            }
            MapSelection::Named { name, variation } => {
                let named = mapresolve::find_map_by_name(data, &name)?;
                let Some(v) = named.variations.get(variation).copied() else {
                    return Err(Error::VariationOutOfRange {
                        count: named.variations.len(),
                        name,
                        variation,
                    });
                };
                let mode_name = named.mode_names.get(variation).cloned().flatten();
                Ok(MapSource {
                    selection: SelectionKind::Named { name, variation },
                    scene_map: v.map,
                    header: Some(named.header),
                    map_name: Some(named.map_name),
                    base_map: named.base_map,
                    game_mode: Some(v.game_mode),
                    mode_name,
                    variation_index: Some(v.index),
                    variant: Some(v.variant),
                    layer: Some(v.layer),
                    resource_key: Some(v.resource_key),
                    header_matches: 1,
                })
            }
            MapSelection::SceneMap(scene_map) => {
                let matches = mapresolve::find_header_for_scene_map(data, scene_map);
                let header_matches = matches.len();
                let mut source = MapSource {
                    selection: SelectionKind::SceneMap(scene_map),
                    scene_map,
                    header: None,
                    map_name: None,
                    base_map: None,
                    game_mode: None,
                    mode_name: None,
                    variation_index: None,
                    variant: None,
                    layer: None,
                    resource_key: None,
                    header_matches,
                };
                if let [only] = matches.as_slice() {
                    source.header = Some(only.header);
                    source.map_name = Some(only.map_name.clone());
                    source.base_map = only.base_map;
                    source.game_mode = Some(only.variation.game_mode);
                    source.mode_name = only.mode_name.clone();
                    source.variation_index = Some(only.variation.index);
                    source.variant = Some(only.variation.variant);
                    source.layer = Some(only.variation.layer);
                    source.resource_key = Some(only.variation.resource_key);
                }
                Ok(source)
            }
        }
    }
}

impl MapWorld {
    /// Resolve `selection` and build its world from `data`'s asset registry.
    ///
    /// Requested chunks that are unregistered or fail to open are retained in
    /// [`Scene::unregistered`] / [`Scene::unopened`], never invented; an error
    /// from the map/header resolution fails the load. A component STU stream
    /// that does not parse leaves its `root_class` as `None`.
    pub fn load(
        data: &GameData,
        kinds: &[u64],
        selection: MapSelection,
        classes: Option<&ClassRegistry>,
    ) -> Result<MapWorld> {
        let source = MapSource::resolve(data, selection)?;
        let scene = mapresolve::resolve_scene(data, source.scene_map, kinds)?;

        let mut entities = Vec::new();
        let mut trigger_volumes = Vec::new();
        let mut areas = Vec::new();

        for scene_chunk in &scene.chunks {
            let Some(parsed) = &scene_chunk.chunk else {
                continue;
            };
            for placeable in &parsed.placeables {
                if let Body::Area(area) = &placeable.body {
                    areas.extend(area.boxes.iter().copied());
                }
            }
            match scene_chunk.kind {
                0x0B => {
                    let Ok(bytes) = data.open_asset(scene_chunk.guid) else {
                        continue;
                    };
                    for placeable in &parsed.placeables {
                        let Body::Entity(body) = &placeable.body else {
                            continue;
                        };
                        let components = body
                            .instance_data
                            .iter()
                            .map(|record| {
                                let root_class = bytes
                                    .get(record.offset..)
                                    .and_then(|stream| ow_stu::Stu::parse(stream.to_vec()).ok())
                                    .and_then(|stu| stu.instances.first().map(|i| i.hash));
                                let class_name = root_class.and_then(|hash| {
                                    classes
                                        .and_then(|registry| registry.class(hash))
                                        .map(|class| class.name.clone())
                                });
                                EntityComponent {
                                    id: record.type_hash,
                                    offset: record.offset,
                                    root_class,
                                    class_name,
                                }
                            })
                            .collect();
                        entities.push(EntityRecord {
                            chunk: scene_chunk.guid,
                            placeable_index: placeable.index,
                            offset: placeable.offset,
                            uuid: placeable.uuid,
                            entity: placeable.entity,
                            identifier: placeable.identifier,
                            translation: placeable.translation,
                            scale: placeable.scale,
                            rotation: placeable.rotation,
                            components,
                        });
                    }
                }
                0x17 => {
                    let Ok(bytes) = data.open_asset(scene_chunk.guid) else {
                        continue;
                    };
                    let Ok(chunk) = MapChunk::parse(&bytes, Kind::Unknown) else {
                        continue;
                    };
                    for placeable in &chunk.placeables {
                        let at = placeable.offset + 0xA0;
                        if at + 0x24 > placeable.offset + placeable.size {
                            continue;
                        }
                        let Some(axis) = rd_vec3_at(&bytes, at) else {
                            continue;
                        };
                        let Some(centre) = rd_vec3_at(&bytes, at + 0x0C) else {
                            continue;
                        };
                        let Some(extents) = rd_vec3_at(&bytes, at + 0x18) else {
                            continue;
                        };
                        if extents.iter().any(|v| !v.is_finite() || *v <= 0.0)
                            || !centre.iter().all(|v| v.is_finite())
                        {
                            continue;
                        }
                        trigger_volumes.push(TriggerVolume {
                            chunk: scene_chunk.guid,
                            placeable_index: placeable.index,
                            centre,
                            axis,
                            extents,
                        });
                    }
                }
                _ => {}
            }
        }

        Ok(MapWorld {
            source,
            scene,
            entities,
            trigger_volumes,
            areas,
        })
    }

    /// Every parsed placeable in the scene, with the chunk GUID it came from.
    pub fn placeables(&self) -> impl Iterator<Item = (u64, &Placeable)> + '_ {
        self.scene.chunks.iter().flat_map(|chunk| {
            let guid = chunk.guid;
            chunk
                .chunk
                .iter()
                .flat_map(move |parsed| parsed.placeables.iter().map(move |p| (guid, p)))
        })
    }

    /// Total number of entity component records.
    pub fn component_count(&self) -> usize {
        self.entities.iter().map(|e| e.components.len()).sum()
    }

    /// Component records grouped by `(id, root_class, class_name)`, in that
    /// order.
    pub fn component_histogram(&self) -> BTreeMap<(u32, Option<u32>, Option<String>), usize> {
        let mut out = BTreeMap::new();
        for entity in &self.entities {
            for component in &entity.components {
                *out.entry((
                    component.id,
                    component.root_class,
                    component.class_name.clone(),
                ))
                .or_insert(0) += 1;
            }
        }
        out
    }

    /// Opened chunks by chunk kind, sorted.
    pub fn chunk_kind_counts(&self) -> BTreeMap<u8, usize> {
        let mut out = BTreeMap::new();
        for chunk in &self.scene.chunks {
            *out.entry(chunk.kind).or_insert(0) += 1;
        }
        out
    }

    /// Parsed placeables by their chunk's kind, sorted.
    pub fn placeable_kind_counts(&self) -> BTreeMap<u8, usize> {
        let mut out = BTreeMap::new();
        for chunk in &self.scene.chunks {
            if let Some(parsed) = &chunk.chunk {
                if !parsed.placeables.is_empty() {
                    *out.entry(chunk.kind).or_insert(0) += parsed.placeables.len();
                }
            }
        }
        out
    }
}
