//! The persistent loaded scene: world data + geometry + engine/load state.
//!
//! [`LoadedScene`] is what `ow_scene::load` returns. It keeps the map world
//! that produced the geometry (`ow_tank::world::MapWorld`), the engine runtime
//! schedule (`ow_engine::runtime::EngineRuntime`), the load state machine
//! (`crate::loadstate::LoadMachine`), and the camera seed source, alongside the
//! renderer-neutral [`Scene`] buffers. [`LoadedScene::report`] returns the
//! structured inspection report built from those retained layers.
//!
//! The map is optional because the legacy diagnostic paths (`--hero-only`,
//! `--chunks-from`, `--chunk-file`) build geometry without a map selection.

use ow_engine::runtime::EngineRuntime;
use ow_tank::world::MapWorld;

use crate::loadstate::{LoadMachine, LoadRecord};
use crate::report::SceneReport;
use crate::scene::Scene;

/// Why the builder chose the camera seed it did.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum CameraSource {
    /// Median of the map's model placement origins (the viewer default).
    DefaultMedian,
    /// Explicit `--at` override.
    ExplicitAt,
    /// `--overview` framing over the playable bounds.
    Overview,
}

impl CameraSource {
    /// Stable report label.
    #[must_use]
    pub const fn name(self) -> &'static str {
        match self {
            CameraSource::DefaultMedian => "default-median",
            CameraSource::ExplicitAt => "explicit-at",
            CameraSource::Overview => "overview",
        }
    }
}

/// One loaded scene with its retained world, engine and load state.
pub struct LoadedScene {
    pub scene: Scene,
    pub map: Option<MapWorld>,
    pub engine: EngineRuntime,
    pub load: LoadMachine,
    pub camera_source: CameraSource,
}

impl LoadedScene {
    /// Build the structured inspection report from this loaded scene.
    #[must_use]
    pub fn report(&self) -> SceneReport {
        SceneReport::from_loaded(self)
    }

    pub(crate) fn finish(scene: Scene, map: Option<MapWorld>, camera_source: CameraSource) -> Self {
        let engine = EngineRuntime::new();
        let mut load = LoadMachine::new();
        if let Some(world) = &map {
            let source = &world.source;
            load.start(LoadRecord {
                header: source.header,
                base_map: source.base_map,
                scene_map: Some(source.scene_map),
            });
            // The scene is built synchronously here; the read machine has no
            // asynchronous child systems attached in this path.
            let _ = load.run_to_running();
        }
        LoadedScene {
            scene,
            map,
            engine,
            load,
            camera_source,
        }
    }
}
