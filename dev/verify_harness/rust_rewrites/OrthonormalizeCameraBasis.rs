// OrthonormalizeCameraBasis @ 0x142069c60 (v2b 0x7ff7c6d89c60)
// Overwatch.exe, current build. Zero callees; pure leaf.
//
// Reads two float4 rows from a camera-basis struct at +0x10 and +0x20.
// If either row is not unit-length (within 0.008) or the rows are not
// orthogonal (within 0.004), rebuilds: cross = row0 x row1 (3D), then
// row1 = normalize(cross x row0) via rsqrtps + one Newton step. row0 is
// stored back unchanged. The w lanes of the rows are carried through the
// cross products as zeros.
//
// Constants from the image (not guessed):
//   0x3c03126f  0.008     unit-length epsilon
//   0x3b83126f  0.004     orthogonality epsilon (comiss, jbe = already ok)
//   0x03c80000  FLT_MIN   cross-length floor before rsqrtps
//   0x40400000  3.0       Newton: (3 - y*y*x)
//   0x3f000000  0.5       Newton: * y * 0.5
//
// rsqrtps is an approximate instruction; Unicorn (the oracle) implements
// it as f32 sqrt + f32 1.0/sqrt, not as the host CPU's low-precision
// hardware approximation. The candidate matches Unicorn's semantics so
// the bits agree under the harness.

use std::hint::black_box;

/// rsqrtps as Unicorn emulates it: f32 sqrt, then f32 1.0/sqrt. The host
/// CPU's hardware rsqrtps is a low-precision approximation (different
/// bits); Unicorn does a precise f32 reciprocal of the f32 square root.
/// One Newton step is still applied below, exactly as the image does -
/// on top of this estimate the step is a near-no-op but we keep the f32
/// op order so the bits agree.
#[inline]
fn rsqrtps_unicorn(x: f32) -> f32 {
    // black_box stops LLVM from folding this into a hardware rsqrtps/
    // rsqrtss, which would change the bits.
    let s = black_box(x).sqrt();
    black_box(1.0f32 / s)
}

/// 3D cross of (ax,ay,az) x (bx,by,bz). w is ignored (always 0 in the
/// oracle's shuffles for these rows).
#[inline]
fn cross3(a: [f32; 3], b: [f32; 3]) -> [f32; 3] {
    [
        a[1] * b[2] - a[2] * b[1],
        a[2] * b[0] - a[0] * b[2],
        a[0] * b[1] - a[1] * b[0],
    ]
}

/// Length-squared of the xyz lanes, matching the oracle's horizontal-add
/// order: it squares all four lanes then sums lanes 0,1,2 with the
/// association (y*y + x*x) + z*z.
#[inline]
fn len2_xyz(v: [f32; 3]) -> f32 {
    (v[1] * v[1] + v[0] * v[0]) + v[2] * v[2]
}

/// Orthonormalize in place. `desc` is the full pointee (at least 0x30
/// bytes); rows live at +0x10 and +0x20.
///
/// Already-orthonormal input writes nothing (the oracle's early-out has
/// no stores). The rebuild path stores row0 back unchanged and row1 as
/// the normalised (cross x row0), with row1.w = 0.
pub fn orthonormalize_camera_basis(desc: &mut [u8]) {
    assert!(desc.len() >= 0x30, "camera basis pointee too small");

    let f32_at = |off: usize| -> f32 {
        let mut b = [0u8; 4];
        b.copy_from_slice(&desc[off..off + 4]);
        f32::from_le_bytes(b)
    };
    let set_f32 = |desc: &mut [u8], off: usize, v: f32| {
        desc[off..off + 4].copy_from_slice(&v.to_le_bytes());
    };

    let row0 = [f32_at(0x10), f32_at(0x14), f32_at(0x18), f32_at(0x1c)];
    let row1 = [f32_at(0x20), f32_at(0x24), f32_at(0x28), f32_at(0x2c)];

    let len0 = len2_xyz([row0[0], row0[1], row0[2]]);
    let len1 = len2_xyz([row1[0], row1[1], row1[2]]);
    let dot = row0[0] * row1[0] + row0[1] * row1[1] + row0[2] * row1[2];

    // Rebuild when either length is off by >= 0.008, or |dot| > 0.004.
    // (comiss + jae/jbe on the absolute values, matching IEEE compare.)
    let needs_rebuild = (len0 - 1.0).abs() >= 0.008f32
        || (len1 - 1.0).abs() >= 0.008f32
        || dot.abs() > 0.004f32;

    if !needs_rebuild {
        return;
    }

    // cross = row0 x row1 (3D)
    let mut c = cross3([row0[0], row0[1], row0[2]], [row1[0], row1[1], row1[2]]);
    // The oracle's comiss + jae skips the fallback when len2 >= FLT_MIN
    // AND the compare is ordered. NaN/Inf lengths are unordered, so jae
    // is not taken and the fallback runs - match that with !(>=), which
    // is true for NaN as well as for values below the floor.
    if !(len2_xyz(c) >= 1.17549435e-36f32) {
        c = cross3([row0[0], row0[1], row0[2]], [0.0, 1.0, 0.0]);
        if !(len2_xyz(c) >= 1.17549435e-36f32) {
            c = cross3([row0[0], row0[1], row0[2]], [0.0, 0.0, 1.0]);
        }
    }

    // Store row0 back unchanged (the oracle does this on the rebuild path).
    set_f32(desc, 0x10, row0[0]);
    set_f32(desc, 0x14, row0[1]);
    set_f32(desc, 0x18, row0[2]);
    set_f32(desc, 0x1c, row0[3]);

    // cross2 = c x row0 (3D), then normalize via rsqrtps + Newton.
    let c2 = cross3(c, [row0[0], row0[1], row0[2]]);
    let c2len2 = len2_xyz(c2);
    let y = rsqrtps_unicorn(c2len2);
    // Newton order from the instruction stream (Unicorn's rsqrtps is
    // already a precise 1/sqrt in f64; the step is a near-no-op but the
    // f32 op order must match the image so the bits agree):
    //   movaps xmm0, xmm2        ; y
    //   mulps  xmm0, xmm2        ; y*y
    //   mulps  xmm2, [0.5]       ; y*0.5     (overwrites y's xmm)
    //   mulps  xmm0, xmm3        ; (y*y)*len2
    //   subps  xmm1, xmm0        ; 3.0 - (y*y)*len2
    //   mulps  xmm1, xmm2        ; (3.0 - t) * (y*0.5)
    let yy = black_box(y * y);
    let y_half = black_box(y * 0.5f32);
    let t = black_box(yy * c2len2);
    let s = black_box(3.0f32 - t);
    let t = black_box(s * y_half);
    set_f32(desc, 0x20, t * c2[0]);
    set_f32(desc, 0x24, t * c2[1]);
    set_f32(desc, 0x28, t * c2[2]);
    // w of the rebuilt row is 0: the cross shuffles zero it and 0 * t is 0
    // (or NaN if t is NaN, which the bits still match).
    set_f32(desc, 0x2c, 0.0f32 * t);
}
