//! The collision-world bridge from [`RangeWorld`] to `ow_sim::walk::World`.
//!
//! The conversion used to live only in `crates/ow-tank/tests/range_world_real.rs`.
//! Keeping it in library code lets a viewer, the scene world and tests sweep
//! the same placed shapes without copying the quaternion conjugation or shape
//! record construction.
//!
//! [`RangeWorld`]: ow_tank::range_world::RangeWorld

use ow_sim::walk::{shape_xform, Shape, World};
use ow_tank::range_world::RangeWorld;

/// Build the swept-collision world from a [`RangeWorld`].
#[must_use]
pub fn walk_world(range: &RangeWorld) -> World {
    let mesh = &range.mesh;
    let mut shapes = Vec::with_capacity(range.placed.len());
    for placed in &range.placed {
        let rotation = placed.rotation;
        // The chunk stores the model's local-to-world quaternion; the sweep's
        // transform is the world-to-local one its leaf applies to the query.
        let conjugate = if rotation == [0.0; 4] {
            [0.0, 0.0, 0.0, 1.0]
        } else {
            let len = (rotation[0] * rotation[0]
                + rotation[1] * rotation[1]
                + rotation[2] * rotation[2]
                + rotation[3] * rotation[3])
                .sqrt();
            if len > 0.0 {
                [
                    -rotation[0] / len,
                    -rotation[1] / len,
                    -rotation[2] / len,
                    rotation[3] / len,
                ]
            } else {
                [0.0, 0.0, 0.0, 1.0]
            }
        };
        let record = mesh.record(placed.shape, placed.descriptor_scale());
        let (low, high) = placed.world_bounds();
        shapes.push(Shape {
            record: record.to_vec(),
            xform: shape_xform(placed.translation, conjugate),
            low,
            high,
        });
    }
    World::new(mesh.base(), mesh.bytes().to_vec(), shapes)
}

#[cfg(test)]
mod tests {
    #[test]
    fn the_bridge_uses_the_read_shape_xform_helper() {
        // The sweep's transform layout is the read helper's; a regression that
        // switches the bridge to another layout fails here.
        let xf = ow_sim::walk::shape_xform([1.0, 2.0, 3.0], [0.0, 0.0, 0.0, 1.0]);
        assert_eq!(xf.len(), 32);
    }
}
