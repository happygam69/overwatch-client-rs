//! The easing sampler at `0x140a0e700` — the pass-54 marker tier's curve
//! helper.
//!
//! `(t, obj)` -> eased `t`. The mode is a byte read from the sampled object at
//! `+0x108`; the record names four modes:
//!
//! | mode | expression |
//! |---|---|
//! | `0` | linear: `t` |
//! | `1` | `t * t` |
//! | `2` | `1 - (1 - t)²` |
//! | `3` | a sine ease, through the trig helper `0x1426cd8d0` |
//!
//! The result is clamped to `[0, 1]` — the record states the clamp as part of
//! the body, not as a caller's convention.
//!
//! Mode `3` is named but not read: the record cites the helper and nothing
//! more, and the sine easing family has several members (`sin(t·π/2)`,
//! `(1 - cos(t·π))/2`, `0.5 - 0.5·cos(t·π)`…) that differ by when the curve
//! crosses its quarter points. Choosing one would be a guess, so
//! [`sample`] answers `None` for it instead — the mode byte exists, its
//! consumer exists, and the expression is the open part. Modes above `3` are
//! not in the record and answer `None` the same way.

/// The sampled object's mode byte sits here (`0x140a0e700` reads it first).
pub const MODE_OFFSET: usize = 0x108;

/// Linear ease, mode `0`.
pub const MODE_LINEAR: u8 = 0;
/// Quadratic ease-in, mode `1`.
pub const MODE_SQUARE: u8 = 1;
/// Quadratic ease-out, mode `2`.
pub const MODE_OUT_SQUARE: u8 = 2;
/// Sine ease, mode `3` — named in the read, expression not recorded.
pub const MODE_SINE: u8 = 3;

/// `0x140a0e700`: the eased value of `t` under `mode`, clamped to `[0, 1]`.
///
/// `None` means the mode has no read expression: mode `3`'s helper
/// (`0x1426cd8d0`) is named without its formula, and nothing above `3` is in
/// the record. The clamp is applied before the mode dispatch, exactly as the
/// body does it: an out-of-range `t` is clamped first and then eased, so
/// mode `1` of `t = 2` answers `1`, not `4`.
#[must_use]
pub fn sample(mode: u8, t: f32) -> Option<f32> {
    let t = t.clamp(0.0, 1.0);
    match mode {
        MODE_LINEAR => Some(t),
        MODE_SQUARE => Some(t * t),
        MODE_OUT_SQUARE => {
            let inv = 1.0 - t;
            Some(1.0 - inv * inv)
        }
        // Mode 3 is the record's sine ease through `0x1426cd8d0`; the
        // expression behind the helper was not recorded, so this refuses
        // rather than picks a member of the family.
        _ => None,
    }
}

#[cfg(test)]
mod tests {
    use super::{sample, MODE_LINEAR, MODE_OUT_SQUARE, MODE_SINE, MODE_SQUARE};

    #[test]
    fn mode_zero_is_the_identity_inside_the_unit_interval() {
        assert_eq!(sample(MODE_LINEAR, 0.0), Some(0.0));
        assert_eq!(sample(MODE_LINEAR, 0.25), Some(0.25));
        assert_eq!(sample(MODE_LINEAR, 1.0), Some(1.0));
    }

    #[test]
    fn mode_one_squares_and_mode_two_subtracts_the_square_from_one() {
        assert_eq!(sample(MODE_SQUARE, 0.5), Some(0.25));
        assert_eq!(sample(MODE_SQUARE, 0.75), Some(0.5625));
        assert_eq!(sample(MODE_OUT_SQUARE, 0.5), Some(0.75));
        assert_eq!(sample(MODE_OUT_SQUARE, 0.75), Some(0.9375));
    }

    #[test]
    fn the_clamp_precedes_the_mode_so_an_out_of_range_input_cannot_escalate() {
        // `t = 2` clamps to 1 before mode 1 squares it: the answer is 1, not 4.
        assert_eq!(sample(MODE_SQUARE, 2.0), Some(1.0));
        assert_eq!(sample(MODE_OUT_SQUARE, 2.0), Some(1.0));
        assert_eq!(sample(MODE_SQUARE, -1.0), Some(0.0));
        assert_eq!(sample(MODE_LINEAR, f32::INFINITY), Some(1.0));
        assert_eq!(sample(MODE_LINEAR, f32::NEG_INFINITY), Some(0.0));
    }

    #[test]
    fn both_quadratic_modes_pin_the_unit_interval_endpoints() {
        for mode in [MODE_SQUARE, MODE_OUT_SQUARE] {
            assert_eq!(sample(mode, 0.0), Some(0.0));
            assert_eq!(sample(mode, 1.0), Some(1.0));
        }
    }

    #[test]
    fn mode_three_is_named_but_not_read_so_it_refuses() {
        assert_eq!(sample(MODE_SINE, 0.5), None);
        assert_eq!(sample(4, 0.5), None, "modes past the record answer None");
        assert_eq!(sample(0xff, 0.5), None);
    }

    #[test]
    fn a_nan_input_survives_the_clamp_as_a_nan_answer() {
        // The client's `minss`/`maxss` clamp leaves a NaN argument alone (no
        // ordered comparison is true for NaN), and the arithmetic modes
        // propagate it; this pins that nothing in the port invents a value.
        let out = sample(MODE_LINEAR, f32::NAN);
        assert!(out.is_some_and(f32::is_nan));
    }
}
