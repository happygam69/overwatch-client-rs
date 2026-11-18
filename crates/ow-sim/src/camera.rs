//! Camera-basis arithmetic read from the client.
//!
//! This module holds the implementation the harness verifies, not a copy. The
//! probe (`src/bin/verify_probe.rs`) imports these functions directly.
//!
//! `orthonormalize_camera_basis` is the leaf at `0x142069c60`, read from the
//! complete current-build image. It reads two
//! float4 basis rows and rebuilds row 1 when the pair is off unit length or
//! non-orthogonal. The operation order below is the image's, not a tidied
//! equivalent: the harness compares bit patterns.

use std::hint::black_box;

/// `rsqrtps` as Unicorn emulates it: an f32 square root, then an f32
/// reciprocal. The host CPU's hardware `rsqrtps` is a low-precision
/// approximation with different bits, so the harness oracle (Unicorn) and
/// this function agree only on the precise form.
#[inline]
fn rsqrtps_unicorn(x: f32) -> f32 {
    // black_box stops LLVM folding this into a hardware rsqrtps/rsqrtss.
    let s = black_box(x).sqrt();
    black_box(1.0f32 / s)
}

/// 3D cross of `(ax, ay, az) x (bx, by, bz)`; the w lanes are ignored.
#[inline]
fn cross3(a: [f32; 3], b: [f32; 3]) -> [f32; 3] {
    [
        a[1] * b[2] - a[2] * b[1],
        a[2] * b[0] - a[0] * b[2],
        a[0] * b[1] - a[1] * b[0],
    ]
}

/// Length-squared of the xyz lanes, with the image's horizontal-add
/// association: `(y*y + x*x) + z*z`.
#[inline]
fn len2_xyz(v: [f32; 3]) -> f32 {
    (v[1] * v[1] + v[0] * v[0]) + v[2] * v[2]
}

/// Re-orthonormalize two camera basis rows in place.
///
/// `desc` is the pointee (at least `0x30` bytes); row 0 lives at `+0x10` and
/// row 1 at `+0x20`. Already-orthonormal input writes nothing. On the rebuild
/// path row 0 is stored back unchanged and row 1 becomes the normalised
/// `(row0 x row1) x row0`, with `row1.w = 0`.
// The `!(x >= floor)` form is deliberate: the image's `comiss`+`jae` falls
// through on unordered (NaN) as well as on a value below the floor, which
// `x < floor` does not model. Clippy's readable-comparison lint would change
// the behaviour on NaN.
#[allow(clippy::neg_cmp_op_on_partial_ord)]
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
    let needs_rebuild =
        (len0 - 1.0).abs() >= 0.008f32 || (len1 - 1.0).abs() >= 0.008f32 || dot.abs() > 0.004f32;

    if !needs_rebuild {
        return;
    }

    let mut c = cross3([row0[0], row0[1], row0[2]], [row1[0], row1[1], row1[2]]);
    // comiss + jae skips the fallback only when len2 >= FLT_MIN and the
    // compare is ordered. NaN/Inf lengths are unordered, so `!(>=)` is true
    // for them as well as for values below the floor - match the machine.
    if !(len2_xyz(c) >= 1.17549435e-36f32) {
        c = cross3([row0[0], row0[1], row0[2]], [0.0, 1.0, 0.0]);
        if !(len2_xyz(c) >= 1.17549435e-36f32) {
            c = cross3([row0[0], row0[1], row0[2]], [0.0, 0.0, 1.0]);
        }
    }

    set_f32(desc, 0x10, row0[0]);
    set_f32(desc, 0x14, row0[1]);
    set_f32(desc, 0x18, row0[2]);
    set_f32(desc, 0x1c, row0[3]);

    let c2 = cross3(c, [row0[0], row0[1], row0[2]]);
    let c2len2 = len2_xyz(c2);
    let y = rsqrtps_unicorn(c2len2);
    let yy = black_box(y * y);
    let y_half = black_box(y * 0.5f32);
    let t = black_box(yy * c2len2);
    let s = black_box(3.0f32 - t);
    let t = black_box(s * y_half);
    set_f32(desc, 0x20, t * c2[0]);
    set_f32(desc, 0x24, t * c2[1]);
    set_f32(desc, 0x28, t * c2[2]);
    set_f32(desc, 0x2c, 0.0f32 * t);
}

/// `0x1408021a0`: the initialiser of the camera-tagged 0x140-byte record.
///
/// ```text
/// zero_fill(record,        0x78)      # 0x00..0x78
/// record[0x78] = 0x1e                 # a u32
/// zero_fill(record + 0x80, 0x78)      # 0x80..0xf8
/// record[0xf8] = 0x1e                 # a u32
/// record[0x100], [0x110], [0x120], [0x130] = [1.0, 0, 0, 0]
/// ```
///
/// Two zero calls on the project's verified `zero_fill` (`0x141c23430`), and
/// the four quads are one 16-byte constant at `0x142fe21f0` loaded with
/// `movdqa` and stored four times. The two zero runs stop at `0x78` and `0xf8`
/// and the two dword stores start there, so `[0x7c,0x80)` and `[0xfc,0x100)` are
/// **not written at all** - the caller's bytes survive there, and the record's
/// tail past `0x140` is untouched too. The client returns the record pointer in
/// `rax`, which is an arena address on one side of the harness and a host
/// address on the other, so the compared channel is the record itself.
pub fn reset_record(record: &mut [u8]) {
    /// The zeroed run each half of the record starts with.
    const RUN: u32 = 0x78;
    /// The count stored after each run.
    const COUNT: u32 = 0x1e;
    /// Where the four identity quads start.
    const QUADS: usize = 0x100;
    /// The identity quad: `1.0f` at `0x142fe21f0` plus three zeros.
    const IDENTITY: [f32; 4] = [1.0, 0.0, 0.0, 0.0];

    crate::mem::zero_fill(&mut record[0..RUN as usize], RUN);
    record[0x78..0x7c].copy_from_slice(&COUNT.to_le_bytes());
    crate::mem::zero_fill(&mut record[0x80..0x80 + RUN as usize], RUN);
    record[0xf8..0xfc].copy_from_slice(&COUNT.to_le_bytes());
    for lane in 0..4 {
        let at = QUADS + lane * 16;
        for (index, value) in IDENTITY.iter().enumerate() {
            record[at + index * 4..at + index * 4 + 4].copy_from_slice(&value.to_le_bytes());
        }
    }
}

/// `0x141b46f70`: set every bit of the record's three bit arrays.
///
/// ```text
/// fill(record[0x268], 0xff, (i32)(record[0x270] + 7) >> 3)   # array 0
/// fill(record[0x2a0], 0xff, (i32)(record[0x2a8] + 7) >> 3)   # array 1
/// fill(record[0x2d8], 0xff, (i32)(record[0x2e0] + 7) >> 3)   # array 2 (tail call)
/// ```
///
/// Each array is a pointer at `+0x268`/`+0x2a0`/`+0x2d8` with a **bit** count at
/// `+0x270`/`+0x2a8`/`+0x2e0`, and the byte count is `(bits + 7) >> 3` computed
/// as a signed 32-bit add and an arithmetic shift - so a count of `0` fills
/// nothing and the three fills use [`crate::mem::byte_fill`] (`0x141c233c0`)
/// with the byte `0xff`.
///
/// The third call is a tail jump; it is the same fill.
pub fn fill_bit_arrays(block: &mut [u8]) {
    /// (pointer field, bit-count field) for the three arrays.
    const ARRAYS: [(usize, usize); 3] = [(0x268, 0x270), (0x2a0, 0x2a8), (0x2d8, 0x2e0)];
    /// The byte every bit is set with.
    const ONES: u8 = 0xff;

    for (pointer_at, count_at) in ARRAYS {
        let start = u32_le(block, pointer_at) as usize;
        let bits = u32_le(block, count_at) as i32;
        let len = bits.wrapping_add(7) >> 3;
        crate::mem::byte_fill(&mut block[start..], ONES, len as u32);
    }
}

fn u32_le(block: &[u8], at: usize) -> u32 {
    u32::from_le_bytes(block[at..at + 4].try_into().unwrap())
}
