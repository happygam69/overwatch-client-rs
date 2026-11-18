//! The segment-AABB transform at `0x142697ac0`.
//!
//! One call takes two 4-wide endpoints of an axis-aligned segment and a column
//! matrix, and writes the segment's two AABB corners in the matrix's frame:
//! `out[0..4]` is the low corner and `out[4..8]` the high one, lane by lane.
//!
//! Read from the body, not from the C. The client's own order, which the
//! transcription keeps, is:
//!
//! ```text
//! c = (high + low) * 0.5                 ; addps, mulps by the 0.5 vector
//! e = (high - low) * 0.5                 ; subps, mulps
//! ext = (e.y * |m1| + e.x * |m0|) + e.z * |m2|      ; andps abs mask
//! cen = ((c.x * m0 + t) + c.y * m1) + c.z * m2
//! out[0..4] = cen - ext                 ; subps
//! out[4..8] = cen + ext                 ; addps
//! ```
//!
//! `e.y * |m1|` is added **first** and `e.x * |m0|` second (`0x142697b0c` is the
//! `mulps` on the `0x55` broadcast, `0x142697b19` the one on the `0x00`
//! broadcast, `0x142697b27` the `addps`), so the Rust keeps that grouping: a
//! single-valued sum reordered would change the low bits. `shufps ... 0x55`
//! broadcasts lane 1, `0xaa` lane 2, `0x00` lane 0; the `0x20` mask copy at
//! `0x142697b15` reuses the abs mask for row 2.
//!
//! The two constants the body reads are image data: `0x142f844e0` is
//! `0.5` four times and `0x142f7aaf0` is `0x7fffffff` four times (the abs
//! mask, applied with `andps`). Lane 3 participates: the client never masks a
//! lane off, so a caller that leaves `low[3]`/`high[3]` unrelated still gets a
//! lane-3 result computed from it.
//!
//! The body returns its first argument in `rax` (`mov rax, rcx` at
//! `0x142697acc`, never overwritten); see the unit's `acknowledgedGaps` for why
//! the Rust entry returns nothing.

/// `0x142697ac0`: the segment's AABB in the matrix's frame.
///
/// `m` is 16 floats read as four 4-wide columns: `m[0..4]` row 0, `m[4..8]`
/// row 1, `m[8..12]` row 2, `m[12..16]` the translation. `seg` is the two
/// endpoints, `seg[0..4]` and `seg[4..8]`.
pub fn segment_aabb_transform(m: &[f32; 16], seg: &[f32; 8]) -> [f32; 8] {
    // Scalar per lane, not intrinsics: each lane of the client's `addps`/`mulps`
    // sequence is independent, so the same operations in the same order round
    // identically - and a scalar form gives the mutation stage something to
    // edit. The one thing this form cannot reproduce is the *sign* of a NaN
    // when two NaNs meet: the instruction keeps the destination's, and scalar
    // Rust leaves that choice to the backend. That case is not comparable in
    // this harness either (the emulator clears the sign), and the unit's corpus
    // excludes NaN operands for exactly that reason.
    let half = 0.5f32;
    // c and e are computed on all four lanes, exactly as the client does.
    let mut c = [0.0f32; 4];
    let mut e = [0.0f32; 4];
    for lane in 0..4 {
        c[lane] = (seg[4 + lane] + seg[lane]) * half;
        e[lane] = (seg[4 + lane] - seg[lane]) * half;
    }
    // `andps` with `0x7fffffff`: the extent takes the magnitude, sign and all.
    let abs = |v: f32| f32::from_bits(v.to_bits() & 0x7fff_ffff);

    let mut out = [0.0f32; 8];
    for lane in 0..4 {
        let m0 = m[lane];
        let m1 = m[4 + lane];
        let m2 = m[8 + lane];
        let t = m[12 + lane];
        // (e.y * |m1| + e.x * |m0|) + e.z * |m2|
        let ext = (e[1] * abs(m1) + e[0] * abs(m0)) + e[2] * abs(m2);
        // ((c.x * m0 + t) + c.y * m1) + c.z * m2
        let cen = ((c[0] * m0 + t) + c[1] * m1) + c[2] * m2;
        out[lane] = cen - ext;
        out[4 + lane] = cen + ext;
    }
    out
}

/// `0x142ccf460` (`ShapeBoxBounds`): the box's two transformed corners as its
/// AABB, low corner first.
///
/// The input is two 4-wide corners at `+0x10` and `+0x20`; the body transforms
/// each by the matrix and takes the componentwise low and high of the pair.
/// Read from the body (`0x142ccf460..0x142ccf4e2`), not from the C:
///
/// ```text
/// a = ((c0.x * m0 + t) + c0.y * m1) + c0.z * m2     ; 0x10 corner
/// b = ((c1.x * m0 + t) + c1.y * m1) + c1.z * m2     ; 0x20 corner
/// out[0..4]  = min(a, b)                            ; minps, destination a
/// out[4..8]  = max(a, b)                            ; maxps, destination a
/// ```
///
/// Each output lane uses corner lanes 0, 1 and 2 only (the `shufps 0x00`,
/// `0x55` and `0xaa` broadcasts); a corner's lane 3 is never a multiplier. The
/// translation is added **before** the `y` and `z` terms, which is the client's
/// grouping (`addps [r8+0x30]` at `0x142ccf48f`, then `0x142ccf494`, then
/// `0x142ccf497`). The picks are the instruction's: `minps`/`maxps` keep the
/// **second** operand when the compare is false, so a pair with equal lanes (or
/// a `-0.0` against `+0.0`) yields `b`, which the Rust keeps as `if a < b`.
/// A corner's lane 3 still reaches the output: it is the `w` the matrix's own
/// lane 3 computes, and nothing masks it off.
pub fn shape_box_bounds(m: &[f32; 16], corners: &[f32; 8]) -> [f32; 8] {
    let mut out = [0.0f32; 8];
    for lane in 0..4 {
        let m0 = m[lane];
        let m1 = m[4 + lane];
        let m2 = m[8 + lane];
        let t = m[12 + lane];
        let a = ((corners[0] * m0 + t) + corners[1] * m1) + corners[2] * m2;
        let b = ((corners[4] * m0 + t) + corners[5] * m1) + corners[6] * m2;
        out[lane] = if a < b { a } else { b };
        out[4 + lane] = if a > b { a } else { b };
    }
    out
}

/// `0x142ccd380` (`ShapeCapsuleBounds`): the same transform, then the AABB
/// grown by a radius.
///
/// The input is two 4-wide endpoints at `+0x00` and `+0x10` and a scalar radius
/// at `+0x20` (one `movss`, broadcast to all four lanes by `shufps 0`). Read
/// from the body (`0x142ccd380..0x142ccd410`):
///
/// ```text
/// a = ((e0.x * m0 + t) + e0.y * m1) + e0.z * m2
/// b = ((e1.x * m0 + t) + e1.y * m1) + e1.z * m2
/// out[0..4] = min(a, b) - r                        ; minps then subps
/// out[4..8] = max(a, b) + r                        ; maxps then addps
/// ```
///
/// This is the **loose** bound: the extent is the transformed endpoints' own
/// box grown by `r` on every axis, where `segment_aabb_transform` projects the
/// half-extent through `|m|`. The two are not the same box for a rotated frame,
/// so keep them apart. Radius `0` collapses the growth and a negative radius
/// swaps the corners, both of which the unit covers.
pub fn shape_capsule_bounds(m: &[f32; 16], capsule: &[f32; 9]) -> [f32; 8] {
    let s = capsule[8];
    let mut out = [0.0f32; 8];
    for lane in 0..4 {
        let m0 = m[lane];
        let m1 = m[4 + lane];
        let m2 = m[8 + lane];
        let t = m[12 + lane];
        let a = ((capsule[0] * m0 + t) + capsule[1] * m1) + capsule[2] * m2;
        let b = ((capsule[4] * m0 + t) + capsule[5] * m1) + capsule[6] * m2;
        let lo = if a < b { a } else { b };
        let hi = if a > b { a } else { b };
        out[lane] = lo - s;
        out[4 + lane] = hi + s;
    }
    out
}

#[cfg(test)]
mod tests {
    use super::{segment_aabb_transform, shape_box_bounds, shape_capsule_bounds};

    /// Identity columns: the corners are the segment's own midpoint plus or
    /// minus its half-extent. Lane 3 carries the translation's `w`, which the
    /// client never masks off, so both corners end at `1.0` there.
    #[test]
    fn identity_columns_keep_the_segment_shape() {
        let m = [
            1.0, 0.0, 0.0, 0.0, // column 0
            0.0, 1.0, 0.0, 0.0, // column 1
            0.0, 0.0, 1.0, 0.0, // column 2
            0.0, 0.0, 0.0, 1.0, // translation
        ];
        let seg = [0.0, 0.0, 0.0, 0.0, 2.0, 4.0, 6.0, 0.0];
        let out = segment_aabb_transform(&m, &seg);
        assert_eq!(out, [0.0, 0.0, 0.0, 1.0, 2.0, 4.0, 6.0, 1.0]);
    }

    /// A mirrored axis negates the centre and keeps the extent positive, so the
    /// corners stay low-then-high instead of swapping: the `andps` is why.
    #[test]
    fn mirrored_columns_keep_the_corner_order() {
        let m = [
            -1.0, 0.0, 0.0, 0.0, 0.0, 1.0, 0.0, 0.0, 0.0, 0.0, 1.0, 0.0, 0.0, 0.0, 0.0, 1.0,
        ];
        let seg = [0.0, 0.0, 0.0, 0.0, 2.0, 4.0, 6.0, 0.0];
        let out = segment_aabb_transform(&m, &seg);
        assert_eq!(out, [-2.0, 0.0, 0.0, 1.0, 0.0, 4.0, 6.0, 1.0]);
    }

    const IDENTITY: [f32; 16] = [
        1.0, 0.0, 0.0, 0.0, // row 0
        0.0, 1.0, 0.0, 0.0, // row 1
        0.0, 0.0, 1.0, 0.0, // row 2
        0.0, 0.0, 0.0, 1.0, // translation
    ];

    /// The corners as the client reads them: `+0x10` and `+0x20` of the input
    /// record, which the probe lifts into these eight slots.
    #[test]
    fn box_bounds_of_two_corners_are_low_then_high() {
        let corners = [
            2.0, 4.0, 6.0, 0.0, // +0x10
            -1.0, 3.0, 8.0, 0.0, // +0x20
        ];
        let out = shape_box_bounds(&IDENTITY, &corners);
        // The `w` lane is computed, never masked: `0*m[3] + t[3]` on both
        // corners is `1.0` for this identity.
        assert_eq!(out, [-1.0, 3.0, 6.0, 1.0, 2.0, 4.0, 8.0, 1.0]);
    }

    #[test]
    fn box_bounds_pick_the_second_corner_on_a_tie() {
        // Equal lanes: `minps`/`maxps` return the second operand, and `-0.0`
        // and `+0.0` compare equal, so the `+0.0` corner wins both picks.
        let corners = [-0.0, 1.0, 1.0, 0.0, 0.0, 1.0, 1.0, 0.0];
        let out = shape_box_bounds(&IDENTITY, &corners);
        assert_eq!(out[0].to_bits(), 0.0f32.to_bits());
        assert_eq!(out[4].to_bits(), 0.0f32.to_bits());
    }

    #[test]
    fn capsule_bounds_grow_by_the_radius() {
        let capsule = [
            0.0, 0.0, 0.0, 0.0, // endpoint 0
            2.0, 4.0, 6.0, 0.0, // endpoint 1
            0.5, // radius
        ];
        let out = shape_capsule_bounds(&IDENTITY, &capsule);
        // The `w` lane ties at `1.0` (the identity's translation) and is grown
        // by the radius like every other lane: `1 - 0.5`, `1 + 0.5`.
        assert_eq!(out, [-0.5, -0.5, -0.5, 0.5, 2.5, 4.5, 6.5, 1.5]);
    }

    #[test]
    fn a_negative_radius_swaps_the_corners() {
        let capsule = [0.0, 0.0, 0.0, 0.0, 2.0, 4.0, 6.0, 0.0, -1.0];
        let out = shape_capsule_bounds(&IDENTITY, &capsule);
        // A negative radius is subtracted, not clamped, so the low corner grows
        // upward and the high one shrinks: the pair swaps.
        assert_eq!(out, [1.0, 1.0, 1.0, 2.0, 1.0, 3.0, 5.0, 0.0]);
    }
}
