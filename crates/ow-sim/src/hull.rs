//! The type-2 narrowphase (`0x142cd3c80`): a convex hull handed over as face
//! planes.
//!
//! The element is the `0x50`-byte type-2 pool record the filler
//! (`ShapeFillType2` `0x142cd31f0`) leaves behind: `+0x10` an absolute pointer
//! to `count0` points (stride `0x10`), `+0x18` one to `count1` planes
//! (`n.xyz, d`, stride `0x10`), `+0x30`/`+0x34` the two counts. Only the plane
//! array and `count1` feed the analytic walk; the point array and `count0` are
//! read by the GJK handoff alone. The two other pointers (`+0x20`, `+0x28`)
//! and the volume/area/radius fields are the destructor's business and are
//! never read here.
//!
//! The leaf answers in `al` only (`1` hit, `0` miss with the caller's record
//! untouched), and on a hit it writes the point at `+0x00`, the normal at
//! `+0x10` and the fraction at `+0x20`, then the wrapper tail `+0x30 = -1`,
//!+0x34 = 0`, `+0x38 = 0xffff`, `+0x3c = 0`, `+0x40 = 0`
//! (`0x142cd4034..0x142cd4042`). The `Option<[Quad; 3]>` this module returns
//! is the first three quads; the tail is the caller's (see the
//! `collision_hull` entry in the verify probe, which reproduces it).

use crate::collide::{
    add_lane, all_lanes, closest_point, dot3, eps, i32_at, length_sq, mul_lane, offset, quad_at,
    quad_max, read_pointer, rotate_to_local, rotate_to_world_normal, splat, sub_lane, GjkInput,
    GjkOutput, GjkShape, MeshWorld, Quad,
};

/// A type-2 hull element: `{world centre +0x00, points +0x10, planes +0x18,
/// count0 +0x30, count1 +0x34, count2 +0x38, volume +0x3c, area +0x40,
/// equal-volume radius +0x44, free-chain link +0x4c}`.
pub const HULL_RECORD_LEN: usize = 0x50;

/// The edge tolerance the analytic gate tests the expansion against
/// (`0x1435ecf20`): `(0.005, 0.005, 0.005, 0.005)`.
const EDGE_TOL: Quad = [
    f32::from_bits(0x3ba3_d70a),
    f32::from_bits(0x3ba3_d70a),
    f32::from_bits(0x3ba3_d70a),
    f32::from_bits(0x3ba3_d70a),
];

/// `DIVPS`: one divide per lane. This duplicates collide.rs's private
/// `per_lane_div` because the analytic walk updates `tmin`/`tmax` a whole
/// quad at a time (`divps xmm5, xmm3` at `0x142cd3f0b`, `divps xmm6, xmm3`
/// at `0x142cd3f37`).
#[inline]
fn divps(a: Quad, b: Quad) -> Quad {
    [a[0] / b[0], a[1] / b[1], a[2] / b[2], a[3] / b[3]]
}

/// Read one 16-byte quad out of the arena world. This duplicates
/// collide.rs's private `MeshWorld::quad`/`MeshWorld::slice` (the element's
/// pointers are absolute addresses, exactly like the type-3 element's).
fn world_quad(world: &MeshWorld, address: u64) -> Quad {
    let at = address.wrapping_sub(world.base) as usize;
    quad_at(&world.bytes[at..at + 16], 0)
}

/// Read `count` 16-byte quads out of the arena world (stride `0x10`).
fn world_quads(world: &MeshWorld, address: u64, count: usize) -> Vec<Quad> {
    (0..count)
        .map(|index| world_quad(world, offset(address, (index * 0x10) as i64)))
        .collect()
}

/// `0x142cd3c80` type 2 (convex hull), both paths.
///
/// * **Gate** (`0x142cd3ca6..0x142cd3cd0`): every lane of the block's raw
///   `+0x50` expansion at or below `0.005` **and** the support-point count
///   (`block+0x38`, an integer `cmp dword, 0`) zero take the analytic walk;
///   anything else builds the `0x142cc9460` descriptor on the stack
///   (`0x142cd404b..0x142cd410f`) and answers with the solver's own `al`.
/// * **Analytic walk** (`0x142cd3ce1..0x142cd3fd4`): `S = R(start - pos)` and
///   `E = R(end - pos)` are two separate `rotate_to_local` rotations and
///   `D = E - S` their difference; per plane `A = dot3(n, S)`,
///   `B = dot3(n, D)`, `dist = d - A`, and the `3*B*B > eps` gate
///   (`0x142cd3e50..0x142cd3e6d`, `eps = 0x143110818`) picks the arm. Entering
///   (`B < 0` in every lane) raises `tmax` to `dist/B` behind the guard
///   `dist < B*tmax` and records the plane; exiting (`0 < B`) lowers `tmin`
///   behind `dist < B*tmin`; `B ~ 0` with `dist < 0` in every lane rejects at
///   once. After **every** plane, `tmin < tmax` on **all four lanes** rejects
///   (`movmskps == 0xf`, `0x142cd3f3a..0x142cd3f47`) — one live lane keeps
///   the walk going even when the other three have already crossed.
/// * **Hit**: the fraction is the whole `tmax` quad, the point
///   `start + (end - start) * tmax` per lane (`0x142cd3f64..0x142cd3f7a`),
///   and the normal the winning plane's full quad through
///   [`rotate_to_world_normal`] (`0x142cd3f7e..0x142cd3fd0`) — the mixed
///   quaternion order, so the plane's `d` rides along in the normal's fourth
///   lane.
/// * **Inside path** (`0x142cd3fd6..0x142cd4030`), when no plane was entered
///   (or there are none): `block+0x72 == 0` misses, otherwise the point is
///   the start, the normal `normalize(start - end)` and the fraction `0`.
/// * **GJK path**: the descriptor is the type-3 triangle test's, only the
///   shape-A element differing — shape A is the hull's own points with the
///   entry transform (position `+0x40`, quaternion `+0x50`), radius `0.01`
///   (`0x14311e0c0`); shape B is the motion shape: the support array at
///   `block+0x30` translated by the block's start and rotated by
///   `block+0x40`, or — when the count is zero — the block's start as one
///   point with zero translation and identity rotation (`0x14349aba0` /
///   `0x14349abb0`); its radius `max(0.01, expansion)` (`0x142cd4081`).
///   `+0x80` travel `end - start`, `+0x90` the motion quad, `+0xa0` the
///   `+0x72` flag, `+0xa1` zero. On acceptance the record takes the solver's
///   point/normal/residual (`0x142cd411c..0x142cd4148`).
///
/// `None` is the client's miss: nothing written, `al = 0`.
pub fn hull_sweep(record: &[u8], world: &MeshWorld, block: &[u8], xform: &[u8]) -> Option<[Quad; 3]> {
    let start = quad_at(block, 0x00);
    let end = quad_at(block, 0x10);
    let position = quad_at(xform, 0x00);
    let q = quad_at(xform, 0x10);

    // The gate (`0x142cd3ca6..0x142cd3cd0`): `CMPLTPS` against the 0.005
    // splat collected with `MOVMSKPS == 0xf` (so a NaN expansion lane falls
    // through to the solver), then an integer `cmp dword [block+0x38], 0`.
    let expansion = quad_at(block, 0x50);
    let count = i32_at(block, 0x38);
    if !all_lanes(|lane| expansion[lane] <= EDGE_TOL[lane]) || count != 0 {
        // The solver handoff (`0x142cd404b..0x142cd4114`). The element's
        // `+0x10`/`+0x30` name shape A; the block's `+0x30`/`+0x38` shape B.
        let count0 = i32_at(record, 0x30);
        // A hull with no points is degenerate; the real solver still reads
        // the first point unconditionally (its origin and probe both come
        // from `a[0]`), so the port reads one quad at the pointer too. The
        // fixture never builds one, and a negative count means the same
        // thing there (the support loop `1..count` never runs).
        let points_len = if count0 > 0 { count0 as usize } else { 1 };
        let points_a = world_quads(world, read_pointer(record, 0x10), points_len);

        let (points_b, translation_b, rotation_b) = if count == 0 {
            // `0x142cd408c..0x142cd40a5`: the count slot becomes 1 (bits) and
            // the point is the block's own start; translation and rotation are
            // the constants at `0x14349aba0` / `0x14349abb0`.
            (vec![start], [0.0; 4], [0.0, 0.0, 0.0, 1.0])
        } else {
            // `0x142cd40a7..0x142cd40b8`: the support array, translated by
            // the block's start and rotated by the query's own quaternion
            // at `block+0x40`.
            let support_len = if count > 0 { count as usize } else { 1 };
            (
                world_quads(world, read_pointer(block, 0x30), support_len),
                start,
                quad_at(block, 0x40),
            )
        };

        let input = GjkInput {
            a: &points_a,
            b: &points_b,
            shape_a: GjkShape {
                // `0x14311e0c0`: the 0.01 splat both radii are floored at.
                radius: splat(0.01),
                translation: position,
                rotation: q,
            },
            shape_b: GjkShape {
                // `0x142cd404b`/`0x142cd4081`: `maxps(0.01 splat, expansion)`.
                radius: quad_max(splat(0.01), expansion),
                translation: translation_b,
                rotation: rotation_b,
            },
            // `0x142cd40d5`: `end - start`; `+0x90` the motion quad.
            direction: sub_lane(end, start),
            motion: quad_at(block, 0x20),
            // `0x142cd40bb`/`0x142cd40dd`: `+0xa0 = block+0x72`, `+0xa1 = 0`.
            flag0: block[0x72],
            flag1: 0,
        };
        let mut out = GjkOutput::default();
        if !closest_point(&input, &mut out) {
            // `0x142cd4116`: the solver's own `al = 0` is the leaf's answer.
            return None;
        }
        // `0x142cd411c..0x142cd4148`: point, normal, then the residual as
        // the fraction (the same mapping the type-3 triangle test uses).
        return Some([out.point, out.normal, out.residual]);
    }

    // The analytic walk. `S` and `E` are rotated separately and only then
    // subtracted (`0x142cd3d4d..0x142cd3de4`) — never a rotation of the
    // difference, which would round differently.
    let s = rotate_to_local(q, sub_lane(start, position));
    let e = rotate_to_local(q, sub_lane(end, position));
    let d = sub_lane(e, s);

    // `tmax` starts as the zero quad (`0x142f84a00`) and `tmin` as the motion
    // quad — four independent budgets (`0x142cd3cec`).
    let mut tmax = [0.0f32; 4];
    let mut tmin = quad_at(block, 0x20);
    let mut best: i32 = -1;

    let count1 = i32_at(record, 0x34);
    let planes_at = read_pointer(record, 0x18);
    // `0x142cd3de8`: a signed test; `count1 <= 0` skips the walk entirely
    // and lands in the inside path.
    let mut index: i32 = 0;
    while index < count1 {
        let plane = world_quad(world, offset(planes_at, i64::from(index) * 0x10));

        // `A = dot3(n, S)` folded as `(x + y) + z` (`0x142cd3e0a..0x142cd3e42`),
        // then `dist = d - A` (`0x142cd3e46`), both splatted.
        let a = dot3(plane, s);
        let dist = sub_lane(splat(plane[3]), a);
        // `B = dot3(n, D)`, splatted (`0x142cd3e49`).
        let b = dot3(plane, d);

        // The moving-plane gate (`0x142cd3e50..0x142cd3e6d`):
        // `(B*B + B*B) + B*B > eps` with `COMISS` + `JA`, so a NaN `B` is
        // unordered and falls to the parallel arm below.
        let bb = mul_lane(b, b);
        let triple = (bb[0] + bb[1]) + bb[2];
        if triple > eps() {
            if all_lanes(|lane| b[lane] < 0.0) {
                // Entering (`0x142cd3ee1`): the update is guarded by
                // `dist < B*tmax` on every lane, and only a passing guard
                // records the plane (`0x142cd3f08`).
                let guard = mul_lane(b, tmax);
                if all_lanes(|lane| dist[lane] < guard[lane]) {
                    tmax = divps(dist, b);
                    best = index;
                }
            } else if all_lanes(|lane| 0.0 < b[lane]) {
                // Exiting (`0x142cd3f10`): `dist < B*tmin` on every lane.
                let guard = mul_lane(b, tmin);
                if all_lanes(|lane| dist[lane] < guard[lane]) {
                    tmin = divps(dist, b);
                }
            }
            // The `B` the arms test is splatted, and the `3*B*B` gate above
            // already excluded zero and NaN, so a plane that is neither
            // negative in every lane nor positive in every lane cannot
            // reach this spot in the real function (the taken edge of
            // `0x142cd3f1d` is declared dead in fn-ShapeHullSweep).
        } else if all_lanes(|lane| dist[lane] < 0.0) {
            // Parallel to the plane and outside it on every lane: the whole
            // sweep runs outside this face (`0x142cd3e6f..0x142cd3e7f`).
            return None;
        }

        // After EVERY plane, including the first: `tmin < tmax` on all four
        // lanes rejects (`0x142cd3f3a..0x142cd3f47`). One lane whose budget
        // still covers `tmax` keeps the walk alive.
        if all_lanes(|lane| tmin[lane] < tmax[lane]) {
            return None;
        }
        index += 1;
    }

    if best < 0 {
        // No plane was entered: the inside path (`0x142cd3fd6`).
        if block[0x72] == 0 {
            return None;
        }
        // `normalize(start - end)`, with the `COMISS`+`JBE` guard leaving a
        // degenerate direction unnormalised (`0x142cd3fe0..0x142cd4021`).
        let delta = sub_lane(start, end);
        let len_sq = length_sq(delta)[0];
        let normal = if len_sq > eps() {
            mul_lane(delta, splat(1.0f32 / len_sq.sqrt()))
        } else {
            delta
        };
        // The point is the start and the fraction the zero quad.
        return Some([start, normal, [0.0; 4]]);
    }

    // The hit. The fraction is the whole `tmax` quad (`0x142cd3f64`), the
    // point `start + (end - start) * tmax` per lane (`0x142cd3f68..0x142cd3f7a`)
    // — `tmax` is always a splat once a plane has entered, but the lanes are
    // still multiplied independently.
    let point = add_lane(mul_lane(sub_lane(end, start), tmax), start);
    // The winning plane's full quad through the normal rotation — the
    // forward order, so the plane's `d` survives in the normal's fourth lane
    // (`0x142cd3f7e..0x142cd3fd0`).
    let plane = world_quad(world, offset(planes_at, i64::from(best) * 0x10));
    let normal = rotate_to_world_normal(q, plane);
    Some([point, normal, tmax])
}

#[cfg(test)]
mod tests {
    use super::*;

    const ARENA: u64 = 0x2_0000_0000;
    const POINTS_AT: usize = 0x100;
    const PLANES_AT: usize = 0x300;

    /// The eight corners of the `[-1, 1]^3` box — the hull's point cloud.
    const CORNERS: [[f32; 4]; 8] = [
        [-1.0, -1.0, -1.0, 0.0],
        [1.0, -1.0, -1.0, 0.0],
        [1.0, 1.0, -1.0, 0.0],
        [-1.0, 1.0, -1.0, 0.0],
        [-1.0, -1.0, 1.0, 0.0],
        [1.0, -1.0, 1.0, 0.0],
        [1.0, 1.0, 1.0, 0.0],
        [-1.0, 1.0, 1.0, 0.0],
    ];

    /// The box as six outward planes in the order `+x, +y, +z, -x, -y, -z`
    /// (the order the reject/accept sequence is sensitive to).
    const BOX_PLANES: [[f32; 4]; 6] = [
        [1.0, 0.0, 0.0, 1.0],
        [0.0, 1.0, 0.0, 1.0],
        [0.0, 0.0, 1.0, 1.0],
        [-1.0, 0.0, 0.0, 1.0],
        [0.0, -1.0, 0.0, 1.0],
        [0.0, 0.0, -1.0, 1.0],
    ];

    fn quad_bytes(quad: Quad) -> [u8; 16] {
        let mut out = [0u8; 16];
        for (lane, value) in quad.iter().enumerate() {
            out[lane * 4..lane * 4 + 4].copy_from_slice(&value.to_le_bytes());
        }
        out
    }

    /// One element blob: the `0x50`-byte record, the points at `+0x100` and
    /// the planes at `+0x300`, every pointer an absolute arena address.
    fn element(planes: &[Quad], count0: i32) -> Vec<u8> {
        let mut blob = vec![0u8; 0x400];
        for (index, corner) in CORNERS.iter().enumerate() {
            blob[POINTS_AT + index * 0x10..POINTS_AT + (index + 1) * 0x10]
                .copy_from_slice(&quad_bytes(*corner));
        }
        for (index, plane) in planes.iter().enumerate() {
            blob[PLANES_AT + index * 0x10..PLANES_AT + (index + 1) * 0x10]
                .copy_from_slice(&quad_bytes(*plane));
        }
        blob[0x10..0x18].copy_from_slice(&(ARENA + POINTS_AT as u64).to_le_bytes());
        blob[0x18..0x20].copy_from_slice(&(ARENA + PLANES_AT as u64).to_le_bytes());
        blob[0x30..0x34].copy_from_slice(&count0.to_le_bytes());
        blob[0x34..0x38].copy_from_slice(&(planes.len() as i32).to_le_bytes());
        blob
    }

    fn world(blob: &[u8]) -> MeshWorld<'_> {
        MeshWorld {
            base: ARENA,
            bytes: blob,
        }
    }

    fn block(start: Quad, end: Quad, motion: f32, expansion: f32, flag: u8) -> Vec<u8> {
        let mut out = vec![0u8; 0x78];
        out[0x00..0x10].copy_from_slice(&quad_bytes(start));
        out[0x10..0x20].copy_from_slice(&quad_bytes(end));
        out[0x20..0x30].copy_from_slice(&quad_bytes([motion; 4]));
        out[0x50..0x60].copy_from_slice(&quad_bytes([expansion; 4]));
        out[0x72] = flag;
        out
    }

    fn xform(position: Quad, quat: Quad) -> Vec<u8> {
        let mut out = vec![0u8; 0x20];
        out[0x00..0x10].copy_from_slice(&quad_bytes(position));
        out[0x10..0x20].copy_from_slice(&quad_bytes(quat));
        out
    }

    const IDENT: Quad = [0.0, 0.0, 0.0, 1.0];
    const ORIGIN: Quad = [0.0; 4];

    #[test]
    fn a_straight_sweep_through_the_face_hits_at_the_crossing() {
        let blob = element(&BOX_PLANES, 8);
        let query = block(
            [0.0, 0.0, 3.0, 0.0],
            [0.0, 0.0, -3.0, 0.0],
            1.0,
            0.0,
            0,
        );
        let frame = xform(ORIGIN, IDENT);
        let hit = hull_sweep(&blob, &world(&blob), &query, &frame).expect("the sweep enters");
        // dist = 1 - 3 = -2, B = -6, so tmax = -2 / -6 per lane.
        let t = -2.0f32 / -6.0f32;
        assert_eq!(hit[2], [t; 4]);
        assert_eq!(hit[0], [0.0, 0.0, 3.0 + (-6.0) * t, 0.0]);
        // The normal is the winning plane's full quad through the forward
        // rotation, so its fourth lane carries the plane's `d`.
        assert_eq!(hit[1], [0.0, 0.0, 1.0, 1.0]);
    }

    #[test]
    fn a_plane_parallel_to_the_sweep_rejects_from_outside() {
        let blob = element(&BOX_PLANES, 8);
        // The `+x` face is parallel to the sweep and the start sits outside
        // it, so the very first plane rejects (`B == 0`, `dist < 0`).
        let query = block(
            [2.0, 0.5, 0.5, 0.0],
            [2.0, 0.5, -3.0, 0.0],
            1.0,
            0.0,
            1,
        );
        let frame = xform(ORIGIN, IDENT);
        assert!(hull_sweep(&blob, &world(&blob), &query, &frame).is_none());
    }

    #[test]
    fn an_exit_before_the_entry_rejects_on_every_lane() {
        // The segment crosses the `+y` face's plane (its exit) at t = 0.5 and
        // the `+x` face (its entry) at t = 0.8, so once both are on the books
        // `tmin < tmax` holds on all four lanes and the walk rejects
        // mid-loop — the segment never really enters the box.
        let order: Vec<Quad> = vec![
            [1.0, 0.0, 0.0, 1.0],
            [0.0, 1.0, 0.0, 1.0],
            [0.0, 0.0, 1.0, 1.0],
            [-1.0, 0.0, 0.0, 1.0],
            [0.0, -1.0, 0.0, 1.0],
            [0.0, 0.0, -1.0, 1.0],
        ];
        let blob = element(&order, 8);
        let query = block(
            [3.0, 0.0, 0.5, 0.0],
            [0.5, 2.0, 0.5, 0.0],
            1.0,
            0.0,
            1,
        );
        let frame = xform(ORIGIN, IDENT);
        assert!(hull_sweep(&blob, &world(&blob), &query, &frame).is_none());
    }

    #[test]
    fn one_live_lane_keeps_a_walk_the_other_three_have_given_up() {
        // Entering at t = 1/3 with the motion quad `(0.2, 0.5, 1, 1)`: lane
        // 0's budget is already spent, but the reject needs `tmin < tmax` on
        // ALL four lanes, so the hit still publishes `tmax` everywhere.
        let order: Vec<Quad> = vec![
            [0.0, 0.0, 1.0, 1.0],
            [0.0, 0.0, -1.0, 1.0],
            [1.0, 0.0, 0.0, 1.0],
            [-1.0, 0.0, 0.0, 1.0],
            [0.0, 1.0, 0.0, 1.0],
            [0.0, -1.0, 0.0, 1.0],
        ];
        let blob = element(&order, 8);
        let mut query = block(
            [0.0, 0.0, 3.0, 0.0],
            [0.0, 0.0, -3.0, 0.0],
            1.0,
            0.0,
            0,
        );
        query[0x20..0x30].copy_from_slice(&quad_bytes([0.2, 0.5, 1.0, 1.0]));
        let frame = xform(ORIGIN, IDENT);
        let hit = hull_sweep(&blob, &world(&blob), &query, &frame).expect("one lane still lives");
        let t = -2.0f32 / -6.0f32;
        assert_eq!(hit[2], [t; 4]);
    }

    #[test]
    fn a_start_inside_answers_through_the_inside_path() {
        let blob = element(&BOX_PLANES, 8);
        let query = block(
            [0.0, 0.0, 0.0, 0.0],
            [0.0, 0.0, 1.0, 0.0],
            1.0,
            0.0,
            1,
        );
        let frame = xform(ORIGIN, IDENT);
        let hit = hull_sweep(&blob, &world(&blob), &query, &frame).expect("inside is a hit");
        assert_eq!(hit[0], [0.0, 0.0, 0.0, 0.0]);
        assert_eq!(hit[1], [0.0, 0.0, -1.0, 0.0]);
        assert_eq!(hit[2], [0.0; 4]);
        // The same start with the flag clear is a miss instead.
        let query = block(
            [0.0, 0.0, 0.0, 0.0],
            [0.0, 0.0, 1.0, 0.0],
            1.0,
            0.0,
            0,
        );
        assert!(hull_sweep(&blob, &world(&blob), &query, &frame).is_none());
    }

    #[test]
    fn a_zero_length_inside_sweep_leaves_the_normal_unnormalised() {
        let blob = element(&BOX_PLANES, 8);
        let query = block(
            [0.2, 0.3, 0.4, 0.0],
            [0.2, 0.3, 0.4, 0.0],
            1.0,
            0.0,
            1,
        );
        let frame = xform(ORIGIN, IDENT);
        let hit = hull_sweep(&blob, &world(&blob), &query, &frame).expect("inside is a hit");
        assert_eq!(hit[0], [0.2, 0.3, 0.4, 0.0]);
        // `|start - end|^2 <= eps` skips the normalisation entirely.
        assert_eq!(hit[1], [0.0; 4]);
        assert_eq!(hit[2], [0.0; 4]);
    }

    #[test]
    fn a_hull_without_planes_goes_straight_to_the_inside_path() {
        let blob = element(&[], 8);
        let query = block(
            [0.0, 0.0, 5.0, 0.0],
            [0.0, 0.0, 1.0, 0.0],
            1.0,
            0.0,
            1,
        );
        let frame = xform(ORIGIN, IDENT);
        let hit = hull_sweep(&blob, &world(&blob), &query, &frame).expect("no planes, flag set");
        assert_eq!(hit[0], [0.0, 0.0, 5.0, 0.0]);
        assert_eq!(hit[2], [0.0; 4]);
    }

    #[test]
    fn a_quarter_turn_moves_the_walk_into_the_hulls_frame() {
        let blob = element(&BOX_PLANES, 8);
        // A quarter turn about x: the world +z sweep becomes a local -y or
        // +y sweep, so the winning face is a y plane and its normal comes
        // back rotated to world z.
        let frame = xform(
            [1.0, 2.0, 3.0, 0.0],
            [0.70710678, 0.0, 0.0, 0.70710678],
        );
        let query = block(
            [1.0, 2.0, 6.0, 0.0],
            [1.0, 2.0, 0.0, 0.0],
            1.0,
            0.0,
            0,
        );
        let hit = hull_sweep(&blob, &world(&blob), &query, &frame).expect("the rotated sweep enters");
        // The fraction is the crossing of the local y face — `dist = -2`,
        // `B = -6` before the rotation's own rounding, so `t` lands within a
        // rounding step of the straight case's `1/3`.
        assert!((hit[2][0] - (-2.0f32 / -6.0f32)).abs() < 1e-6);
        assert_eq!(hit[2], [hit[2][0]; 4]);
        // The point stays in world coordinates.
        assert_eq!(hit[0], [1.0, 2.0, 6.0 - 6.0 * hit[2][0], 0.0]);
        // The normal is the local winner rotated forward, with the plane's
        // `d` in lane 3. The rotation's own rounding moves the xyz lanes a
        // couple of ulps off the exact axis.
        let [x, y, z, w] = hit[1];
        assert!((x - 0.0).abs() < 1e-6 && (y - 0.0).abs() < 1e-6 && (z - 1.0).abs() < 1e-6);
        assert_eq!(w, 1.0);
    }

    #[test]
    fn a_large_expansion_hands_the_sweep_to_the_solver() {
        let blob = element(&BOX_PLANES, 8);
        // Expansion 0.25 fails the analytic gate, so the descriptor goes to
        // the solver; the sweep aims at the corner and the radius admits it.
        let query = block(
            [1.0, 1.0, 4.0, 0.0],
            [1.0, 1.0, -2.0, 0.0],
            1.0,
            0.25,
            0,
        );
        let frame = xform(ORIGIN, IDENT);
        let hit = hull_sweep(&blob, &world(&blob), &query, &frame).expect("the solver accepts");
        // The solver publishes the residual as the fraction; the sweep passes
        // the corner at t = 0.5 and the radius admits it just before that.
        assert!(hit[2][0] > 0.4 && hit[2][0] < 0.6);
    }

    #[test]
    fn a_support_count_hands_the_sweep_to_the_solver_too() {
        let mut blob = element(&BOX_PLANES, 8);
        // One support point at the origin, carried by the block's start; the
        // query rotation at +0x40 turns it onto the corner's line.
        let support: [u8; 16] = quad_bytes([1.0, 0.0, 0.0, 0.0]);
        blob.extend_from_slice(&support);
        let support_at = ARENA + 0x400;
        let mut query = block(
            [1.0, 0.0, 4.0, 0.0],
            [1.0, 0.0, -2.0, 0.0],
            1.0,
            0.0,
            0,
        );
        query[0x30..0x38].copy_from_slice(&support_at.to_le_bytes());
        query[0x38..0x3c].copy_from_slice(&1i32.to_le_bytes());
        query[0x40..0x50].copy_from_slice(&quad_bytes([0.0, 0.0, 0.70710678, 0.70710678]));
        let frame = xform(ORIGIN, IDENT);
        assert!(hull_sweep(&blob, &world(&blob), &query, &frame).is_some());
    }

    #[test]
    fn the_gate_takes_its_tolerance_inclusively() {
        let blob = element(&BOX_PLANES, 8);
        // Expansion exactly 0.005 stays on the analytic path, so the answer
        // is the analytic crossing rather than the solver's.
        let query = block(
            [0.0, 0.0, 3.0, 0.0],
            [0.0, 0.0, -3.0, 0.0],
            1.0,
            0.005,
            0,
        );
        let frame = xform(ORIGIN, IDENT);
        let hit = hull_sweep(&blob, &world(&blob), &query, &frame).expect("the analytic path");
        let t = -2.0f32 / -6.0f32;
        assert_eq!(hit[2], [t; 4]);
        assert_eq!(hit[1], [0.0, 0.0, 1.0, 1.0]);
    }

    #[test]
    fn the_element_fields_the_walk_never_reads_stay_unread() {
        // The volume/area/radius fields (+0x3c/+0x40/+0x44) and the two id
        // pointers (+0x20/+0x28) are the filler's and the destructor's; a
        // nonzero value there cannot change the answer.
        let mut blob = element(&BOX_PLANES, 8);
        for at in (0x3c..0x50).step_by(4) {
            blob[at..at + 4].copy_from_slice(&13.37f32.to_le_bytes());
        }
        blob[0x20..0x28].copy_from_slice(&0xdead_beefu64.to_le_bytes());
        let query = block(
            [0.0, 0.0, 3.0, 0.0],
            [0.0, 0.0, -3.0, 0.0],
            1.0,
            0.0,
            0,
        );
        let frame = xform(ORIGIN, IDENT);
        let hit = hull_sweep(&blob, &world(&blob), &query, &frame).expect("unchanged answer");
        let t = -2.0f32 / -6.0f32;
        assert_eq!(hit[2], [t; 4]);
        assert_eq!(hit[1], [0.0, 0.0, 1.0, 1.0]);
    }
}
