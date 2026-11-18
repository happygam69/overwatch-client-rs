//! The variant-node value accessors, read from `Overwatch.exe`.
//!
//! Two leaves read a node's kind at `+0x0c` and answer a value:
//!
//! | leaf | answer | the default rides in |
//! |---|---|---|
//! | `0x14193e940` | `f32` | `xmm1` |
//! | `0x14193ef80` | `u32` in `eax` | `edx` |
//!
//! Both dispatch on the same five kinds and both recurse through the same
//! two-step dereference for kind `12`:
//!
//! ```text
//! value(node, default):
//!     kind = node[0x0c]
//!     kind 1:   a byte: 0 -> 0, else 1            (f32: 0.0 / 1.0)
//!     kind 2:   the i32 at node[0]                (f32: cvtdq2ps)
//!     kind 3:   the f32 at node[0]                (i32: round half away from zero)
//!     kind 12:  mid = node[0]
//!               if i32(mid[8]) > 0:  value(mid[0] + 0x10, default)
//!               else:                default
//!     kind 255: zero
//!     else:     default                           (and never reads node[0])
//! ```
//!
//! The recursive call passes **the caller's own default** through untouched:
//! the float leaf never writes `xmm1` before the call and the int leaf never
//! writes `edx`, so the value that comes back up is the deep node's answer, and
//! a node that declines hands its caller's default on unchanged.
//!
//! The int leaf's kind 3 is not a plain cast: `comiss xmm, 0` then `addss`
//! `0.5` on the non-negative side and `subss` `0.5` on the other, then
//! `cvttss2si` - i.e. **round half away from zero**, with `cvttss2si`'s own
//! out-of-range answer (`0x80000000`) for a NaN or a value outside `i32`, which
//! is why [`cvttss2si`] is written out instead of `as i32` (Rust saturates).
//!
//! `block` is the pointee; `+0` and `mid[0]` are read as **byte offsets** into
//! it (the fixture declares them as relocs, so the oracle rebases the same two
//! fields one translation earlier).

/// Byte offset of the kind.
pub const KIND: usize = 0x0c;
/// Byte offset of the payload / the pointer to the middle record.
pub const PAYLOAD: usize = 0x00;
/// Byte offset, inside the middle record, of the pointer to the value record.
pub const MID_NEXT: usize = 0x00;
/// Byte offset, inside the middle record, of the element count.
pub const MID_COUNT: usize = 0x08;
/// The value record starts this far into the record the middle one points at.
pub const VALUE_OFFSET: usize = 0x10;

/// What a node holds.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Kind {
    /// A byte, as a flag.
    Byte,
    /// A signed 32-bit integer.
    Int,
    /// A 32-bit float.
    Float,
    /// A middle record that points at another value node.
    Recursive,
    /// The kind that always answers zero.
    Zero,
    /// Anything else: the caller's default, with no read of `PAYLOAD`.
    Unknown,
}

fn classify(kind: u32) -> Kind {
    match kind {
        1 => Kind::Byte,
        2 => Kind::Int,
        3 => Kind::Float,
        12 => Kind::Recursive,
        255 => Kind::Zero,
        _ => Kind::Unknown,
    }
}

fn u32_at(block: &[u8], at: usize) -> u32 {
    u32::from_le_bytes(block[at..at + 4].try_into().unwrap())
}

fn u64_at(block: &[u8], at: usize) -> u64 {
    u64::from_le_bytes(block[at..at + 8].try_into().unwrap())
}

fn f32_at(block: &[u8], at: usize) -> f32 {
    f32::from_le_bytes(block[at..at + 4].try_into().unwrap())
}

/// `cvttss2si`: truncate, and answer `0x80000000` where the result does not fit
/// (a NaN, or a magnitude at or beyond `2^31`).
pub fn cvttss2si(value: f32) -> u32 {
    if value.is_nan() || value >= 2147483648.0 || value < -2147483648.0 {
        0x8000_0000
    } else {
        value as i32 as u32
    }
}

/// The middle-record hop both leaves make: `mid`, its count, then the value
/// record at `mid[0] + 0x10`. `None` where the count is zero or negative.
fn descend(block: &[u8], node: usize) -> Option<usize> {
    let mid = u64_at(block, node + PAYLOAD) as usize;
    if u32_at(block, mid + MID_COUNT) as i32 <= 0 {
        return None;
    }
    Some(u64_at(block, mid + MID_NEXT) as usize + VALUE_OFFSET)
}

/// `0x14193e940`: the node's value as an `f32`, or the caller's default.
pub fn node_as_f32(block: &[u8], node: usize, default: f32) -> f32 {
    match classify(u32_at(block, node + KIND)) {
        Kind::Byte => {
            if u8::from_le_bytes(block[node..node + 1].try_into().unwrap()) == 0 {
                0.0
            } else {
                1.0
            }
        }
        Kind::Int => u32_at(block, node) as i32 as f32,
        Kind::Float => f32_at(block, node),
        Kind::Recursive => match descend(block, node) {
            Some(next) => node_as_f32(block, next, default),
            None => default,
        },
        Kind::Zero => 0.0,
        Kind::Unknown => default,
    }
}

/// `0x14193ef80`: the node's value as an integer in `eax`, or the caller's
/// default. The answer is zero-extended into `rax` by every path.
pub fn node_as_i32(block: &[u8], node: usize, default: u32) -> u32 {
    match classify(u32_at(block, node + KIND)) {
        // `xor eax, eax; cmp byte [rcx], al; setne al`
        Kind::Byte => {
            if u8::from_le_bytes(block[node..node + 1].try_into().unwrap()) == 0 {
                0
            } else {
                1
            }
        }
        Kind::Int => u32_at(block, node),
        Kind::Float => {
            let value = f32_at(block, node);
            // `comiss value, 0; jae` - NaN takes the subtraction side.
            if value >= 0.0 {
                cvttss2si(value + 0.5)
            } else {
                cvttss2si(value - 0.5)
            }
        }
        Kind::Recursive => match descend(block, node) {
            Some(next) => node_as_i32(block, next, default),
            None => default,
        },
        Kind::Zero => 0,
        Kind::Unknown => default,
    }
}

#[cfg(test)]
mod tests {
    use super::{cvttss2si, node_as_f32, node_as_i32, KIND, MID_COUNT, MID_NEXT, PAYLOAD};

    const MID: usize = 0x100;
    const VALUE: usize = 0x200;

    /// A node of `kind` holding `payload`, with no middle record.
    fn leaf(kind: u32, payload: &[u8]) -> Vec<u8> {
        let mut block = vec![0u8; 0x300];
        block[KIND..KIND + 4].copy_from_slice(&kind.to_le_bytes());
        block[..payload.len()].copy_from_slice(payload);
        block
    }

    /// A recursive node at `at` pointing at a middle record that points at
    /// `next` with `count` elements.
    fn recursive(at: usize, next: usize, count: i32) -> Vec<u8> {
        let mut block = vec![0u8; 0x400];
        block[at + KIND..at + KIND + 4].copy_from_slice(&12u32.to_le_bytes());
        block[at + PAYLOAD..at + PAYLOAD + 8].copy_from_slice(&(MID as u64).to_le_bytes());
        block[MID + MID_NEXT..MID + MID_NEXT + 8].copy_from_slice(&(VALUE as u64).to_le_bytes());
        block[MID + MID_COUNT..MID + MID_COUNT + 4].copy_from_slice(&count.to_le_bytes());
        let _ = next;
        block
    }

    #[test]
    fn a_byte_kind_is_a_flag() {
        assert_eq!(node_as_f32(&leaf(1, &[0]), 0, 9.0), 0.0);
        assert_eq!(node_as_f32(&leaf(1, &[3]), 0, 9.0), 1.0);
        assert_eq!(node_as_i32(&leaf(1, &[0]), 0, 9), 0);
        assert_eq!(node_as_i32(&leaf(1, &[3]), 0, 9), 1);
    }

    #[test]
    fn an_int_kind_converts_and_an_int_kind_does_not() {
        assert_eq!(node_as_f32(&leaf(2, &(-7i32).to_le_bytes()), 0, 0.0), -7.0);
        assert_eq!(
            node_as_i32(&leaf(2, &(-7i32).to_le_bytes()), 0, 0),
            (-7i32) as u32
        );
    }

    #[test]
    fn a_float_kind_rounds_half_away_from_zero() {
        for (value, want) in [
            (2.5f32, 3u32),
            (-2.5, -3i32 as u32),
            (2.4, 2),
            (-0.4, 0),
            (0.5, 1),
            (-0.5, -1i32 as u32),
        ] {
            let block = leaf(3, &value.to_le_bytes());
            assert_eq!(node_as_i32(&block, 0, 0), want, "value {value}");
        }
    }

    #[test]
    fn the_float_leaf_copies_the_bits() {
        let block = leaf(3, &2.5f32.to_le_bytes());
        assert_eq!(node_as_f32(&block, 0, 0.0), 2.5);
    }

    #[test]
    fn cvttss2si_answers_the_invalid_integer_out_of_range() {
        assert_eq!(cvttss2si(f32::NAN), 0x8000_0000);
        assert_eq!(cvttss2si(f32::INFINITY), 0x8000_0000);
        assert_eq!(cvttss2si(2147483648.0), 0x8000_0000);
        assert_eq!(cvttss2si(-2147483648.0), 0x8000_0000);
        assert_eq!(cvttss2si(2147483520.0), 2147483520);
    }

    #[test]
    fn kind_255_is_zero_and_unknown_is_the_default() {
        assert_eq!(node_as_f32(&leaf(255, &[1, 2, 3, 4]), 0, 9.0), 0.0);
        assert_eq!(node_as_i32(&leaf(255, &[1, 2, 3, 4]), 0, 9), 0);
        assert_eq!(node_as_f32(&leaf(7, &[1, 2, 3, 4]), 0, 9.0), 9.0);
        assert_eq!(node_as_i32(&leaf(7, &[1, 2, 3, 4]), 0, 9), 9);
    }

    #[test]
    fn a_recursive_node_reads_the_value_record() {
        let mut block = recursive(0, 0, 1);
        // the value record at VALUE + 0x10 holds kind 2 and the number 9
        let at = VALUE + super::VALUE_OFFSET;
        block[at + KIND..at + KIND + 4].copy_from_slice(&2u32.to_le_bytes());
        block[at..at + 4].copy_from_slice(&9i32.to_le_bytes());
        assert_eq!(node_as_f32(&block, 0, 7.0), 9.0);
        assert_eq!(node_as_i32(&block, 0, 7), 9);
    }

    #[test]
    fn a_zero_or_negative_count_hands_the_default_back() {
        for count in [0i32, -1] {
            let block = recursive(0, 0, count);
            assert_eq!(node_as_f32(&block, 0, 7.5), 7.5, "count {count}");
            assert_eq!(node_as_i32(&block, 0, 7), 7, "count {count}");
        }
    }
}
