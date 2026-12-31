//! Map geometry, assembled from the install's own map chunks and models.
//!
//! This is the data half of the viewers: it decodes map chunks, resolves the
//! models they place, and produces one vertex/index buffer plus per-placement
//! instances -- everything a renderer needs, with no renderer in it.
//!
//! [`loadstate`] carries the map/scene load lifecycle's twelve-state machine
//! (the state vocabulary, the forward/reverse edges, the child phase callbacks
//! and the hotfix-stall watcher's timers). [`world`] keeps the loaded map
//! world, engine runtime, load machine and geometry together, and [`report`]
//! renders that state as plain data, text or JSON.

pub mod collision;
pub mod loadstate;
pub mod report;
pub mod world;

mod builder;
mod config;
mod diagnostics;
mod error;
mod geometry;
mod material;
mod scene;
mod texture;

#[cfg(test)]
mod tests;

pub use builder::{build, load};
pub use collision::walk_world;
pub use config::{AnimRequest, EYE_HEIGHT};
pub use geometry::{Collider, Draw, Instance, Vertex};
pub use report::SceneReport;
pub use scene::{HeroAnimation, Scene};
pub use texture::{SceneTexture, SceneTextureLevel};
pub use world::{CameraSource, LoadedScene};
