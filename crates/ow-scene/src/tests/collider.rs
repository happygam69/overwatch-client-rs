//! Collider grid construction against hostile placement data.

use crate::{Collider, Scene, Vertex};

#[test]
fn collider_build_clamps_extreme_and_nan_positions() {
    let mut scene = Scene::empty();
    // A triangle with extreme-finite and NaN positions sharing the same
    // clamped cell so the grid span stays tiny: the client clamps the
    // former and zeroes the latter (FUN_140c4d5a0); the build must not
    // hang on a runaway grid loop or panic either way.
    for pos in [
        [1e30, 1e30, 1e30],
        [1e30, f32::NAN, 1e30],
        [46000.0, 46000.0, 46000.0],
    ] {
        scene.vertices.push(Vertex {
            position: pos,
            ..Vertex::default()
        });
    }
    scene.indices = vec![0, 1, 2];

    let collider = Collider::build(&scene);
    // 1e30 clamps to 45000 -> cell (11250, 11250); NaN zeroes to 0.
    let mut tri_count = 0;
    for tris in collider.cells.values() {
        tri_count += tris.len();
    }
    assert!(tri_count > 0);
    let mut checked = false;
    for tris in collider.cells.values() {
        for tri in tris {
            for v in tri {
                for c in [v.x, v.y, v.z] {
                    assert!(c.abs() <= 45000.0);
                    assert!(!c.is_nan(), "NaN leaked into the collider");
                }
                checked = true;
            }
        }
    }
    assert!(checked);
}
