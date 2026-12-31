//! Map geometry, assembled from the install's own map chunks and models.
//!
//! This is the data half of the viewers: it decodes map chunks, resolves the
//! models they place, and produces one vertex/index buffer plus per-placement
//! instances -- everything a renderer needs, with no renderer in it.
//!
//! [`loadstate`] carries the map/scene load lifecycle's twelve-state machine
//! (the state vocabulary, the forward driver's edges and the hotfix-stall
//! watcher's timers) — the behavioural half of a scene load, with no install
//! needed to read it.

pub mod loadstate;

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

pub use builder::build;
pub use config::{AnimRequest, EYE_HEIGHT};
pub use geometry::{Collider, Draw, Instance, Vertex};
pub use scene::{HeroAnimation, Scene};
pub use texture::{SceneTexture, SceneTextureLevel};
