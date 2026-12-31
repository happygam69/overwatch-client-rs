//! The client's bit reader, at `0x1406232f0`.
//!
//! One object, four fields, and a 64-bit window over an array of words:
//!
//! | offset | what |
//! |---|---|
//! | `+0x00` | pointer to the word array (`u64` each) |
//! | `+0x08` | the current window - the word at `bit >> 6`, kept live by the reader |
//! | `+0x18` | total bits (`u32`) |
//! | `+0x1c` | the bit position (`u32`) |
//!
//! `read(reader, count) -> u64` takes the next `count` bits, least significant
//! first, from the window and - when the request crosses a word boundary - from
//! the word after it. It returns 0 for a zero count and for a position at or past
//! the total, in that order of testing.
//!
//! Five details decide the answer:
//!
//! 1. **The position and the total compare as unsigned dwords** (`cmp`/`jae`), and
//!    the test is `pos >= total`, not `pos + count > total`: a request that runs
//!    past the end still returns the bits it can see, zero-extended.
//! 2. **`take = min(count, 64 - (pos & 63))`** - so a read that starts mid-word
//!    takes the rest of that word, and only the remainder comes from the next.
//! 3. **A cross-word read zero-fills instead of faulting** when the next word's
//!    index is at or past `ceil(total / 64)`: `words[idx]` is replaced by 0.
//! 4. **The window is refreshed differently on the two paths.** A read that stays
//!    inside one word reloads `+0x08` only when the word index changes and the new
//!    index is still inside the total (otherwise the `jae` skips the load). A
//!    cross-word read stores the second word back **unconditionally** - including
//!    the `0` it substituted for an out-of-range word.
//! 5. **Every shift is an x86 shift**, whose count is taken modulo 64. `take`
//!    reaches 64 and `count - take` can be far larger, so the port uses
//!    `wrapping_shl`/`wrapping_shr`; a Rust `<<` would panic instead.
//!
//! The intent is named after its effect only: which stream this reads, and what
//! the caller does with the bits, is not read.

/// Byte offsets of the reader's fields.
pub const WORDS: usize = 0x00;
pub const WINDOW: usize = 0x08;
pub const TOTAL: usize = 0x18;
pub const POS: usize = 0x1c;
/// The reader object is at least this big.
pub const SIZE: usize = 0x20;

fn u64_at(block: &[u8], at: usize) -> u64 {
    u64::from_le_bytes(block[at..at + 8].try_into().unwrap())
}

fn u32_at(block: &[u8], at: usize) -> u32 {
    u32::from_le_bytes(block[at..at + 4].try_into().unwrap())
}

/// `0x1406232f0`: `(reader, count)` -> the next `count` bits.
///
/// The client keeps the word array behind a pointer, which the fixture declares
/// as a reloc: the oracle sees an absolute address, and the port takes the
/// pointee block and follows the same offset.
pub fn read_bits(block: &mut [u8], count: u32) -> u64 {
    let total = u32_at(block, TOTAL);
    let pos = u32_at(block, POS);
    if pos >= total {
        return 0;
    }
    if count == 0 {
        return 0;
    }
    let base = u64_at(block, WORDS) as usize;
    let window = u64_at(block, WINDOW);
    let avail = pos & 0x3f;
    let slots = 0x40 - avail;
    let take = count.min(slots);
    let mask = u64::MAX >> (0x40 - take) as u8 as u32;
    let mut out = mask & (window.wrapping_shr(avail));
    let word = pos >> 6;
    let left = count - take;
    if left != 0 {
        let index = word + 1;
        let nwords = (total + 0x3f) >> 6;
        let next = if index >= nwords {
            0
        } else {
            u64_at(block, base + index as usize * 8)
        };
        out |= ((1u64.wrapping_shl(left)).wrapping_sub(1) & next).wrapping_shl(take);
        // the client's 32-bit `add` wraps; only the port's debug `+` would panic
        let newpos = pos.wrapping_add(count);
        block[POS..POS + 4].copy_from_slice(&newpos.to_le_bytes());
        // the cross-word path stores `next` back into the window unconditionally
        // - including the 0 it substituted for an out-of-range word
        block[WINDOW..WINDOW + 8].copy_from_slice(&next.to_le_bytes());
        return out;
    }
    let newpos = pos.wrapping_add(count);
    block[POS..POS + 4].copy_from_slice(&newpos.to_le_bytes());
    let next_word = newpos >> 6;
    if next_word != word {
        let nwords = (total + 0x3f) >> 6;
        if next_word < nwords {
            let loaded = u64_at(block, base + next_word as usize * 8);
            block[WINDOW..WINDOW + 8].copy_from_slice(&loaded.to_le_bytes());
        }
    }
    out
}

/// The bucket widths at `0x143872c80`, used when `flags & 0xe == 0`.
pub const WIDTHS_WIDE: [u32; 3] = [8, 10, 24];
/// The bucket widths at `0x143872c90`, used when `flags & 0xe != 0`.
pub const WIDTHS_TIGHT: [u32; 3] = [7, 10, 24];
/// `0x143110768`: the scale when `flags & 1 != 0` (1/1024).
pub const SCALE_FINE: f32 = 0.000_976_562_5;
/// `0x14311076c`: the scale when `flags & 1 == 0` (1/256).
pub const SCALE_COARSE: f32 = 0.003_906_25;

/// `0x140cadba0`: `(reader, base, out, flags, has_delta)` -> the next quantized
/// float, as `out` receives it.
///
/// The field is a sign-magnitude delta around `base`, stamped on a fixed-point
/// grid. The read order is:
///
/// 1. `scale = (flags & 1) ? 1/1024 : 1/256` - chosen before anything else, and
///    only used at the end.
/// 2. When the caller's `has_delta` byte is non-zero, one bit decides whether a
///    delta follows at all; a zero (or a spent stream) answers `base` and
///    touches nothing else.
/// 3. A three-bit one-hot picks the magnitude's width out of a table: with
///    `flags & 0xe == 0` the widths are `{8, 10, 24}`, otherwise `{7, 10, 24}`.
///    The first set bit wins, and the scan is gated on `pos < total` - a spent
///    stream falls through the whole table without reading.
/// 4. No bucket bit set means a full 32-bit read, taken as a signed integer
///    with no extension step.
/// 5. A chosen bucket reads its width; if the top bit is set the value is
///    sign-extended from that width, then converted, scaled and added to `base`.
///
/// Every one-bit read is the client's own inlined copy of `0x1406232f0` with
/// `count = 1`: the same `pos >= total` gate, the same advance, and the same
/// conditional window reload (a one-bit read never crosses a word, so the
/// unconditional store on the cross-word path is not reachable here).
pub fn read_quantized_float(block: &mut [u8], base: f32, flags: u64, has_delta: u64) -> f32 {
    let scale = if flags & 1 == 0 {
        SCALE_COARSE
    } else {
        SCALE_FINE
    };
    if has_delta & 0xff != 0 && read_bits(block, 1) == 0 {
        return base;
    }
    let widths = if flags & 0xe == 0 {
        WIDTHS_WIDE
    } else {
        WIDTHS_TIGHT
    };
    let total = u32_at(block, TOTAL);
    let mut width = 0u32;
    let mut chosen = false;
    for candidate in widths {
        width = candidate;
        // The scan tests the position itself, so a spent stream walks the whole
        // table without consuming a bit. The client has two separate jumps here
        // (`cmp`/`jae` at 0x140cadc56, then the bit's `test`/`jne`), so the port
        // keeps two separate tests instead of one `&&`.
        #[allow(clippy::collapsible_if)]
        if u32_at(block, POS) < total {
            if read_bits(block, 1) != 0 {
                chosen = true;
                break;
            }
        }
    }
    let raw = if chosen {
        read_bits(block, width) as u32
    } else {
        read_bits(block, 0x20) as u32
    };
    // `bt eax, width-1` on the chosen bucket only
    let negative = chosen && (raw >> ((width - 1) & 0x1f)) & 1 != 0;
    let extended = if negative {
        let fill = (1u32.wrapping_shl((0x20 - width) & 0x1f)).wrapping_sub(1);
        raw | fill.wrapping_shl(width & 0x1f)
    } else {
        raw
    };
    let delta = crate::movement::sse_mul(extended as i32 as f32, scale);
    crate::movement::sse_add(delta, base)
}

/// `0x140cadd80`: `(reader, in, out, flags, has_delta)` -> three quantized
/// floats, as `out` receives them.
///
/// A vec3 crosses the stream as a group: one bit at the caller's own level says
/// whether any component moved, and when it did all three are decoded - each
/// with its own one-bit "has delta" flag, so a component can still answer the
/// input value untouched. The three sub-reads pass `has_delta = 1` explicitly;
/// the third is a tail call (the client writes the byte into the outgoing
/// argument slot, restores its frame and jumps).
pub fn read_quantized_vec3(
    block: &mut [u8],
    input: [f32; 3],
    flags: u64,
    has_delta: u64,
) -> [f32; 3] {
    if has_delta & 0xff != 0 && read_bits(block, 1) == 0 {
        return input;
    }
    [
        read_quantized_float(block, input[0], flags, 1),
        read_quantized_float(block, input[1], flags, 1),
        read_quantized_float(block, input[2], flags, 1),
    ]
}

/// `0x140cade80`: `(reader, in, out, flags, has_group)` -> a quantized vec3 with
/// a per-component flag mask, as `out` receives it.
///
/// The word is a **per-component selector as well as a stream selector**:
///
/// | mask | what it carries |
/// |---|---|
/// | `flags & 3` | component 0's own word: bit 0 is the scale, bit 1 its table |
/// | `flags & 5` | component 1: bit 0 is the scale, bit 2 its table |
/// | `flags & 9` | component 2: bit 0 is the scale, bit 3 its table |
/// | `flags & 0x70` | non-zero: the packet may carry **one** component only |
/// | `flags & 0x10` / `0x20` / `0x40` | which one, tested in that order |
///
/// The read order is: the caller's group byte (a copy of the input when the
/// first gate says "nothing moved"), then - only when `flags & 0x70` is
/// non-zero - one more bit that selects the single-component form. In that form
/// the one component is read and the other two are zeroed with a plain `0.0`
/// store; otherwise all three are read. Every sub-read is called with
/// `has_delta = 1`, so a component whose own flag is clear still answers its
/// input value.
pub fn read_component_vec3(
    block: &mut [u8],
    input: [f32; 3],
    flags: u32,
    has_group: u64,
) -> [f32; 3] {
    if has_group & 0xff != 0 && read_bits(block, 1) == 0 {
        return input;
    }
    let mask_0 = flags & 3;
    let mask_1 = flags & 5;
    let mask_2 = flags & 9;
    if flags & 0x70 != 0 && read_bits(block, 1) != 0 {
        if flags & 0x10 != 0 {
            let value = read_quantized_float(block, input[0], mask_0 as u64, 1);
            return [value, 0.0, 0.0];
        }
        if flags & 0x20 != 0 {
            let value = read_quantized_float(block, input[1], mask_1 as u64, 1);
            return [0.0, value, 0.0];
        }
        // `flags & 0x70 != 0` and neither of the two bits above, so 0x40 is set
        // and the client's `test r9b,0x40; je` fall-through is the only edge
        let value = read_quantized_float(block, input[2], mask_2 as u64, 1);
        return [0.0, 0.0, value];
    }
    [
        read_quantized_float(block, input[0], mask_0 as u64, 1),
        read_quantized_float(block, input[1], mask_1 as u64, 1),
        read_quantized_float(block, input[2], mask_2 as u64, 1),
    ]
}

/// `0x14328cd40..cd4c`: the null-case vec3 base both record heads pass when
/// the caller has no prior record. The row reads as all zeros in the file
/// image, and no static initialiser writes it - the research corpus's
/// constant-row dump (ledger 86) corrected an earlier "white" reading: the
/// white row is `0x14328cd70..cd7c`; this one is `{0.0, 0.0, 0.0}`.
pub const NULL_BASE: [f32; 3] = [0.0, 0.0, 0.0];

/// The 0x18-byte sub-record `0x140c9b8b0` fills, at the caller's `+0x90`.
///
/// | offset | field |
/// |---|---|
/// | `+0x00` | `[f32; 3]` the quantized vec3 |
/// | `+0x10` | `u32` - a zero-widened `u16` |
/// | `+0x14` | `u32` - a zero-widened `u8`, masked `& 0xff` |
///
/// (`+0x0c` is padding the client never writes on this path.)
pub mod head_8b0 {
    /// The vec3, `FUN_140cadd80(reader, base, out, 1, 1)` with the fine
    /// scale (flags bit 0) and the wide width bank (`flags & 0xe == 0`).
    pub const VEC3: usize = 0x00;
    /// The widened `u16`, from a 16-bit read guarded by its own flag bit.
    pub const WIDE: usize = 0x10;
    /// The widened `u8`, from an 8-bit read guarded by its own flag bit.
    pub const BYTE: usize = 0x14;
    /// The sub-record's length.
    pub const LEN: usize = 0x18;
}

/// The sub-record `0x140c9bdd0` fills, at the caller's `+0xc0`.
///
/// | offset | field |
/// |---|---|
/// | `+0x00` | `u32` - a zero-widened `u8`, masked `& 0xff` |
/// | `+0x04`/`+0x08`/`+0x10` | three plain quantized floats |
/// | `+0x0c` | `u32` - a zero-widened `u16` |
/// | `+0x20` | `[f32; 3]` the quantized vec3 |
/// | `+0x30` | `u32` whose low byte is one raw stream bit |
pub mod head_bdd0 {
    /// The widened `u8`.
    pub const BYTE: usize = 0x00;
    /// The first plain quantized float.
    pub const FLOAT0: usize = 0x04;
    /// The second plain quantized float.
    pub const FLOAT1: usize = 0x08;
    /// The widened `u16`.
    pub const WIDE: usize = 0x0c;
    /// The third plain quantized float.
    pub const FLOAT2: usize = 0x10;
    /// The vec3, same reader call as the 0x18-byte head's.
    pub const VEC3: usize = 0x20;
    /// The raw-bit byte.
    pub const RAW_BIT: usize = 0x30;
    /// The sub-record's length.
    pub const LEN: usize = 0x34;
}

/// One bit of the stream, the inlined `pos < total` gate included: a spent
/// stream reads as 0 and still advances nothing. This is the exact idiom
/// every field reader in the two heads embeds around `FUN_1406232f0`.
fn flag_bit(block: &mut [u8]) -> u64 {
    let total = u32_at(block, TOTAL);
    if u32_at(block, POS) >= total {
        return 0;
    }
    read_bits(block, 1)
}

/// `0x140c9b8b0`: the first of the two record heads above the quantized
/// readers, `(out, reader, _, default)` in the client's registers.
///
/// The stream order is the write order of the fields' *payloads*, not the
/// out offsets: the `u8` flag bit and payload come **first**, then the vec3
/// (its own group bit plus three components), then the `u16` flag bit and
/// payload. A `None` default is the client's null case: the `u8` and `u16`
/// read from 0 when their flag bits are set, and the vec3's base is the
/// all-zero row [`NULL_BASE`].
pub fn read_head_8b0(
    block: &mut [u8],
    default: Option<&[u8; head_8b0::LEN]>,
) -> [u8; head_8b0::LEN] {
    let mut out = [0u8; head_8b0::LEN];
    // The u8: the prior record's `+0x14` byte, zero without a prior record.
    let mut byte = default.map(|d| d[head_8b0::BYTE]).unwrap_or(0);
    if flag_bit(block) != 0 {
        byte = read_bits(block, 8) as u8;
    }
    // The vec3: the prior record's three floats, the null row without one.
    let base = match default {
        Some(d) => [
            f32::from_le_bytes(d[head_8b0::VEC3..head_8b0::VEC3 + 4].try_into().unwrap()),
            f32::from_le_bytes(
                d[head_8b0::VEC3 + 4..head_8b0::VEC3 + 8]
                    .try_into()
                    .unwrap(),
            ),
            f32::from_le_bytes(
                d[head_8b0::VEC3 + 8..head_8b0::VEC3 + 12]
                    .try_into()
                    .unwrap(),
            ),
        ],
        None => NULL_BASE,
    };
    let vec = read_quantized_vec3(block, base, 1, 1);
    // The u16: the prior record's `+0x10`, zero-widened, 16 bits when flagged.
    let mut wide = default
        .map(|d| u16::from_le_bytes(d[head_8b0::WIDE..head_8b0::WIDE + 2].try_into().unwrap()))
        .unwrap_or(0);
    if flag_bit(block) != 0 {
        wide = read_bits(block, 0x10) as u16;
    }
    out[head_8b0::VEC3..head_8b0::VEC3 + 4].copy_from_slice(&vec[0].to_le_bytes());
    out[head_8b0::VEC3 + 4..head_8b0::VEC3 + 8].copy_from_slice(&vec[1].to_le_bytes());
    out[head_8b0::VEC3 + 8..head_8b0::VEC3 + 12].copy_from_slice(&vec[2].to_le_bytes());
    out[head_8b0::WIDE..head_8b0::WIDE + 4].copy_from_slice(&(wide as u32).to_le_bytes());
    out[head_8b0::BYTE..head_8b0::BYTE + 4].copy_from_slice(&(byte as u32).to_le_bytes());
    out
}

/// `0x140c9bdd0`: the second record head, `(out, reader, _, default)`.
///
/// The stream order: the `u8` (flag bit then payload), three plain quantized
/// floats each with `has_delta = 1`, the `u16` (flag bit then payload), the
/// vec3 (group bit plus components), and one **unguarded** raw bit last -
/// a spent stream still writes the `+0x30` byte, as 0, because the client's
/// own gate stores 0 on the not-taken side instead of skipping the store.
/// The three floats go through the `0x140cad350` thunk, which zero-extends
/// the flags and `has_delta` bytes and tail-jumps to `0x140cadba0` - the
/// same verified leaf this crate already ports - so the port passes the
/// same `(flags = 1, has_delta = 1)` call every time.
pub fn read_head_bdd0(
    block: &mut [u8],
    default: Option<&[u8; head_bdd0::LEN]>,
) -> [u8; head_bdd0::LEN] {
    let mut out = [0u8; head_bdd0::LEN];
    let d = default.copied();
    // The u8: the prior record's first byte.
    let mut byte = d.map(|d| d[head_bdd0::BYTE]).unwrap_or(0);
    if flag_bit(block) != 0 {
        byte = read_bits(block, 8) as u8;
    }
    // Three plain quantized floats, bases at +0x04/+0x08/+0x10.
    let f = |k: usize| {
        d.map(|d| f32::from_le_bytes(d[k..k + 4].try_into().unwrap()))
            .unwrap_or(0.0)
    };
    let f0 = read_quantized_float(block, f(head_bdd0::FLOAT0), 1, 1);
    let f1 = read_quantized_float(block, f(head_bdd0::FLOAT1), 1, 1);
    // The u16 sits between the second and third float in the out record
    // but is read after all three in the stream.
    let mut wide = d
        .map(|d| u16::from_le_bytes(d[head_bdd0::WIDE..head_bdd0::WIDE + 2].try_into().unwrap()))
        .unwrap_or(0);
    let f2 = read_quantized_float(block, f(head_bdd0::FLOAT2), 1, 1);
    if flag_bit(block) != 0 {
        wide = read_bits(block, 0x10) as u16;
    }
    // The vec3 at +0x20, the null row without a prior record.
    let base = match d {
        Some(d) => [
            f32::from_le_bytes(d[head_bdd0::VEC3..head_bdd0::VEC3 + 4].try_into().unwrap()),
            f32::from_le_bytes(
                d[head_bdd0::VEC3 + 4..head_bdd0::VEC3 + 8]
                    .try_into()
                    .unwrap(),
            ),
            f32::from_le_bytes(
                d[head_bdd0::VEC3 + 8..head_bdd0::VEC3 + 12]
                    .try_into()
                    .unwrap(),
            ),
        ],
        None => NULL_BASE,
    };
    let vec = read_quantized_vec3(block, base, 1, 1);
    // One raw bit, unguarded: the spent-stream path stores 0.
    let raw = if u32_at(block, POS) < u32_at(block, TOTAL) {
        read_bits(block, 1) as u8
    } else {
        0
    };
    out[head_bdd0::BYTE..head_bdd0::BYTE + 4].copy_from_slice(&(byte as u32).to_le_bytes());
    out[head_bdd0::FLOAT0..head_bdd0::FLOAT0 + 4].copy_from_slice(&f0.to_le_bytes());
    out[head_bdd0::FLOAT1..head_bdd0::FLOAT1 + 4].copy_from_slice(&f1.to_le_bytes());
    out[head_bdd0::WIDE..head_bdd0::WIDE + 4].copy_from_slice(&(wide as u32).to_le_bytes());
    out[head_bdd0::FLOAT2..head_bdd0::FLOAT2 + 4].copy_from_slice(&f2.to_le_bytes());
    out[head_bdd0::VEC3..head_bdd0::VEC3 + 4].copy_from_slice(&vec[0].to_le_bytes());
    out[head_bdd0::VEC3 + 4..head_bdd0::VEC3 + 8].copy_from_slice(&vec[1].to_le_bytes());
    out[head_bdd0::VEC3 + 8..head_bdd0::VEC3 + 12].copy_from_slice(&vec[2].to_le_bytes());
    out[head_bdd0::RAW_BIT..head_bdd0::RAW_BIT + 4].copy_from_slice(&(raw as u32).to_le_bytes());
    out
}

#[cfg(test)]
mod tests {
    use super::{
        read_bits, read_quantized_float, read_quantized_vec3, POS, SCALE_COARSE, SCALE_FINE, TOTAL,
        WIDTHS_TIGHT, WIDTHS_WIDE, WINDOW, WORDS,
    };

    const WD: usize = 0x40;

    /// A reader whose words live at `WD`, with the window primed from the word
    /// the position sits in.
    fn reader(words: &[u64], total: u32, pos: u32) -> Vec<u8> {
        let mut block = vec![0u8; WD + 8 * words.len() + 8];
        block[WORDS..WORDS + 8].copy_from_slice(&(WD as u64).to_le_bytes());
        for (i, w) in words.iter().enumerate() {
            block[WD + i * 8..WD + i * 8 + 8].copy_from_slice(&w.to_le_bytes());
        }
        let live = words.get((pos >> 6) as usize).copied().unwrap_or(0);
        block[WINDOW..WINDOW + 8].copy_from_slice(&live.to_le_bytes());
        block[TOTAL..TOTAL + 4].copy_from_slice(&total.to_le_bytes());
        block[POS..POS + 4].copy_from_slice(&pos.to_le_bytes());
        block
    }

    fn pos_of(block: &[u8]) -> u32 {
        u32::from_le_bytes(block[POS..POS + 4].try_into().unwrap())
    }

    #[test]
    fn a_zero_count_and_a_spent_stream_answer_zero() {
        let mut b = reader(&[0xff], 64, 0);
        assert_eq!(read_bits(&mut b, 0), 0);
        assert_eq!(pos_of(&b), 0, "a zero count does not advance");
        let mut b = reader(&[0xff], 8, 8);
        assert_eq!(read_bits(&mut b, 4), 0, "pos == total is spent");
        let mut b = reader(&[0xff], 8, 9);
        assert_eq!(read_bits(&mut b, 4), 0, "pos > total is spent");
    }

    #[test]
    fn a_read_inside_one_word_takes_the_low_bits_and_advances() {
        let mut b = reader(&[0xdead_beef_0000_0000], 64, 32);
        // the window is the whole word, so position 32 gives the top half
        assert_eq!(read_bits(&mut b, 8), 0xef);
        assert_eq!(pos_of(&b), 40);
    }

    #[test]
    fn a_read_across_a_word_boundary_takes_both() {
        let mut b = reader(&[0xffff_ffff_ffff_ffff, 0x1], 128, 60);
        // four bits left in the first word, then four from the low nibble
        assert_eq!(read_bits(&mut b, 8), 0x1f);
        assert_eq!(pos_of(&b), 68);
        // and the window moved to the second word
        assert_eq!(
            u64::from_le_bytes(b[WINDOW..WINDOW + 8].try_into().unwrap()),
            0x1
        );
    }

    #[test]
    fn a_whole_word_read_takes_sixty_four_bits() {
        let mut b = reader(&[0x0123_4567_89ab_cdef, 0], 128, 0);
        assert_eq!(read_bits(&mut b, 64), 0x0123_4567_89ab_cdef);
        assert_eq!(pos_of(&b), 64);
    }

    #[test]
    fn a_cross_word_read_past_the_last_word_zero_fills() {
        // the total is one word, so the second index is out of range and that
        // half contributes nothing
        let mut b = reader(&[0xffff_ffff_ffff_ffff], 64, 60);
        assert_eq!(
            read_bits(&mut b, 8),
            0x0f,
            "only the four real bits survive"
        );
        assert_eq!(pos_of(&b), 68);
    }

    #[test]
    fn the_window_is_left_alone_when_the_read_ends_past_the_last_word() {
        let mut b = reader(&[0x0000_0000_0000_000f], 64, 0);
        let before = b[WINDOW..WINDOW + 8].to_vec();
        // ends at 64, which is index 1 - past the single word, so no reload
        assert_eq!(read_bits(&mut b, 64), 0x0f);
        assert_eq!(&b[WINDOW..WINDOW + 8], &before[..]);
    }

    #[test]
    fn a_request_wider_than_the_word_is_read_modulo_four() {
        // count 130: take 64, left 66 -> the shift is 66 & 63 = 2 in the client
        let mut b = reader(&[u64::MAX, 0xff], 256, 0);
        let out = read_bits(&mut b, 130);
        let want = u64::MAX | 0xffu64.wrapping_shl(66);
        assert_eq!(out, want, "the client's shift count wraps at 64");
        assert_eq!(pos_of(&b), 130);
    }

    /// One reader whose `total` is the bit count, positioned at bit 0, with the
    /// bits written least-significant-first into the word array at `WD`.
    fn quant_reader(bits: &[u8]) -> Vec<u8> {
        quant_reader_at(bits, 0)
    }

    fn quant_reader_at(bits: &[u8], pos: u32) -> Vec<u8> {
        let nwords = bits.len().div_ceil(64);
        let mut block = vec![0u8; WD + 8 * nwords + 8];
        block[WORDS..WORDS + 8].copy_from_slice(&(WD as u64).to_le_bytes());
        for (i, bit) in bits.iter().enumerate() {
            if *bit == 0 {
                continue;
            }
            let off = WD + (i / 64) * 8;
            let word = u64::from_le_bytes(block[off..off + 8].try_into().unwrap());
            block[off..off + 8].copy_from_slice(&(word | 1 << (i % 64)).to_le_bytes());
        }
        let live_off = WD + (pos as usize / 64) * 8;
        let live = u64::from_le_bytes(block[live_off..live_off + 8].try_into().unwrap());
        block[WINDOW..WINDOW + 8].copy_from_slice(&live.to_le_bytes());
        block[TOTAL..TOTAL + 4].copy_from_slice(&(bits.len() as u32).to_le_bytes());
        block[POS..POS + 4].copy_from_slice(&pos.to_le_bytes());
        block
    }

    fn bits_of(pattern: &[u8]) -> Vec<u8> {
        pattern.to_vec()
    }

    fn value_bits(value: u32, width: u32) -> Vec<u8> {
        (0..width).map(|i| ((value >> i) & 1) as u8).collect()
    }

    #[test]
    fn a_zero_has_delta_byte_decodes_without_a_flag_bit() {
        // has_delta = 0 skips the flag bit entirely: the scan starts at bit 0
        let mut pattern = bits_of(&[1]);
        pattern.extend(value_bits(0x7f, 8));
        let mut b = quant_reader(&pattern);
        assert_eq!(
            read_quantized_float(&mut b, 2.5, 0, 0),
            2.5 + 127.0 * SCALE_COARSE,
            "no flag bit is consumed"
        );
        assert_eq!(pos_of(&b), 9);
        // has_delta non-zero and the flag bit clear answers the base
        let mut b = quant_reader(&bits_of(&[0]));
        assert_eq!(read_quantized_float(&mut b, 2.5, 0, 1), 2.5);
        assert_eq!(pos_of(&b), 1, "the flag bit is still consumed");
    }

    #[test]
    fn a_spent_stream_answers_the_base() {
        // total 0: the entry gate and every bucket test see `pos >= total`
        let mut b = quant_reader(&[]);
        assert_eq!(read_quantized_float(&mut b, -1.5, 0, 1), -1.5);
    }

    #[test]
    fn the_first_bucket_reads_eight_bits_and_sign_extends() {
        // delta bit, bucket 0 bit, then 0xc0 -> bit 7 set -> -64
        let mut pattern = bits_of(&[1, 1]);
        pattern.extend(value_bits(0xc0, 8));
        let mut b = quant_reader(&pattern);
        let want = -64.0f32 * SCALE_COARSE + 1.0;
        assert_eq!(read_quantized_float(&mut b, 1.0, 0, 1), want);
        assert_eq!(pos_of(&b), 10);
        assert_eq!(pattern.len() as u32, 10);
    }

    #[test]
    fn the_tight_table_reads_seven_bits() {
        // flags bit 1 selects {7, 10, 24}: 0x7f is -1 from 7 bits
        let mut pattern = bits_of(&[1, 1]);
        pattern.extend(value_bits(0x7f, 7));
        let mut b = quant_reader(&pattern);
        assert_eq!(
            read_quantized_float(&mut b, 0.0, 0x2, 1),
            -(SCALE_COARSE),
            "seven set bits sign-extend to -1"
        );
        assert_eq!(WIDTHS_TIGHT[0], 7);
        assert_eq!(WIDTHS_WIDE[0], 8);
    }

    #[test]
    fn flags_bit_zero_picks_the_fine_scale() {
        let mut pattern = bits_of(&[1, 1]);
        pattern.extend(value_bits(3, 8));
        let mut b = quant_reader(&pattern);
        assert_eq!(read_quantized_float(&mut b, 0.0, 0x1, 1), 3.0 * SCALE_FINE);
        assert_eq!(SCALE_FINE, 1.0 / 1024.0);
        assert_eq!(SCALE_COARSE, 1.0 / 256.0);
    }

    #[test]
    fn no_bucket_bit_reads_a_plain_thirty_two_bit_delta() {
        let mut pattern = bits_of(&[1, 0, 0, 0]);
        pattern.extend(value_bits(0xffff_fffe, 32));
        let mut b = quant_reader(&pattern);
        // 0xfffffffe is -2 as a signed 32-bit value
        assert_eq!(
            read_quantized_float(&mut b, 5.0, 0, 1),
            5.0 - 2.0 * SCALE_COARSE
        );
        assert_eq!(pos_of(&b), 36);
    }

    #[test]
    fn the_group_bit_copies_the_input_when_it_is_clear() {
        // the group bit is 0: no component is read and the input comes back
        let mut b = quant_reader(&bits_of(&[0]));
        assert_eq!(
            read_quantized_vec3(&mut b, [1.5, -2.5, f32::INFINITY], 0, 1),
            [1.5, -2.5, f32::INFINITY]
        );
        assert_eq!(pos_of(&b), 1);
    }

    #[test]
    fn without_a_group_bit_every_component_decodes_its_own_field() {
        // has_delta = 0 skips the group bit; each field starts with its own flag
        let mut pattern = Vec::new();
        for value in [5u32, 6] {
            pattern.extend(bits_of(&[1, 1])); // has delta, first bucket
            pattern.extend(value_bits(value, 8));
        }
        pattern.extend(bits_of(&[0])); // third component: no delta
        let mut b = quant_reader(&pattern);
        assert_eq!(
            read_quantized_vec3(&mut b, [0.0, 0.0, 7.0], 0, 0),
            [5.0 * SCALE_COARSE, 6.0 * SCALE_COARSE, 7.0]
        );
        assert_eq!(pos_of(&b), 21);
    }

    #[test]
    fn each_component_can_answer_its_own_input_value() {
        // group bit set, then three fields: delta, no delta, delta
        let mut pattern = bits_of(&[1, 0]);
        pattern.clear();
        pattern.extend(bits_of(&[1])); // group bit
        pattern.extend(bits_of(&[0])); // component 0: no delta -> 1.0
        pattern.extend(bits_of(&[1, 1])); // component 1: delta, bucket 0
        pattern.extend(value_bits(0x80, 8)); // -128
        pattern.extend(bits_of(&[1])); // component 2: delta
        pattern.extend(bits_of(&[1])); // bucket 0
        pattern.extend(value_bits(0x7f, 8)); // +127
        let mut b = quant_reader(&pattern);
        let out = read_quantized_vec3(&mut b, [1.0, 0.0, 0.0], 0, 1);
        assert_eq!(
            out,
            [1.0, -128.0 * SCALE_COARSE, 127.0 * SCALE_COARSE + 0.0,]
        );
    }

    #[test]
    fn the_third_bucket_reads_twenty_four_bits_across_a_word() {
        // entered at bit 58: delta + bucket bits 0/0/1 occupy 58..62, so the
        // 24-bit read spans 62..86 and crosses the first word boundary
        let mut pattern = vec![0u8; 58];
        pattern.extend(bits_of(&[1, 0, 0, 1]));
        pattern.extend(value_bits(0x007f_ffff, 24));
        assert_eq!(pattern.len(), 86);
        let mut b = quant_reader_at(&pattern, 58);
        // bit 23 clear, so no sign extension: the top bucket stays positive
        let want = 0x007f_ffffu32 as f32 * SCALE_COARSE;
        assert_eq!(read_quantized_float(&mut b, 0.0, 0, 1), want);
        assert_eq!(pos_of(&b), 86);
    }

    #[test]
    fn the_8b0_head_reads_u8_vec3_u16_in_stream_order() {
        use super::{head_8b0, read_head_8b0, NULL_BASE};
        // Stream: u8 flag=1, payload 0x5a; vec3 group=1, three components
        // each flag=1 + bucket 0 (8-bit, fine scale); u16 flag=1, payload
        // 0x1234. Fine scale is 1/1024 because the head passes flags = 1.
        let mut pattern = bits_of(&[1]);
        pattern.extend(value_bits(0x5a, 8));
        pattern.extend(bits_of(&[1])); // the vec3's group bit
        pattern.extend(bits_of(&[1])); // component 0 has a delta
        pattern.extend(bits_of(&[1])); // bucket scan: first bit set = width 8
        pattern.extend(value_bits(0x80, 8)); // -128
        pattern.extend(bits_of(&[1])); // component 1 has a delta
        pattern.extend(bits_of(&[1]));
        pattern.extend(value_bits(0x01, 8)); // +1
        pattern.extend(bits_of(&[1])); // component 2 has a delta
        pattern.extend(bits_of(&[1]));
        pattern.extend(value_bits(0x7f, 8)); // +127
        pattern.extend(bits_of(&[1])); // the u16's flag bit
        pattern.extend(value_bits(0x1234, 16));
        let mut b = quant_reader(&pattern);
        let out = read_head_8b0(&mut b, None);
        // The u8 is widened and masked; the vec3 rides the null base.
        assert_eq!(
            u32::from_le_bytes(out[head_8b0::BYTE..head_8b0::BYTE + 4].try_into().unwrap()),
            0x5a
        );
        let vec = [
            f32::from_le_bytes(out[head_8b0::VEC3..head_8b0::VEC3 + 4].try_into().unwrap()),
            f32::from_le_bytes(
                out[head_8b0::VEC3 + 4..head_8b0::VEC3 + 8]
                    .try_into()
                    .unwrap(),
            ),
            f32::from_le_bytes(
                out[head_8b0::VEC3 + 8..head_8b0::VEC3 + 12]
                    .try_into()
                    .unwrap(),
            ),
        ];
        assert_eq!(vec[0], NULL_BASE[0] - 128.0 * SCALE_FINE);
        assert_eq!(vec[1], NULL_BASE[1] + 1.0 * SCALE_FINE);
        assert_eq!(vec[2], NULL_BASE[2] + 127.0 * SCALE_FINE);
        assert_eq!(
            u32::from_le_bytes(out[head_8b0::WIDE..head_8b0::WIDE + 4].try_into().unwrap()),
            0x1234
        );
        assert_eq!(pos_of(&b), pattern.len() as u32);
    }

    #[test]
    fn the_8b0_head_copies_the_default_when_every_flag_is_clear() {
        use super::{head_8b0, read_head_8b0};
        // Three clear flag bits: the group bit of the vec3 is clear too, so
        // the whole stream is three zero bits and every field is a copy.
        let mut b = quant_reader(&bits_of(&[0, 0, 0]));
        let mut default = [0u8; head_8b0::LEN];
        default[head_8b0::BYTE] = 0x2a;
        default[head_8b0::BYTE + 1] = 0; // widened u32
        default[head_8b0::WIDE..head_8b0::WIDE + 2].copy_from_slice(&0xbeefu16.to_le_bytes());
        default[head_8b0::VEC3..head_8b0::VEC3 + 4].copy_from_slice(&3.5f32.to_le_bytes());
        default[head_8b0::VEC3 + 4..head_8b0::VEC3 + 8].copy_from_slice(&(-1.0f32).to_le_bytes());
        default[head_8b0::VEC3 + 8..head_8b0::VEC3 + 12].copy_from_slice(&2.0f32.to_le_bytes());
        let out = read_head_8b0(&mut b, Some(&default));
        assert_eq!(out[..head_8b0::LEN], default[..head_8b0::LEN]);
        assert_eq!(pos_of(&b), 3);
    }

    #[test]
    fn the_bdd0_head_reads_u8_three_floats_u16_vec3_and_a_raw_bit() {
        use super::{head_bdd0, read_head_bdd0, NULL_BASE};
        // Stream: u8 flag=1 payload 0x11; three floats each flag=1 + bucket 0
        // (8 bits, fine scale); u16 flag=1 payload 0x00ff; vec3 group=1 with
        // three components each flag=1 + bucket bit; one raw bit = 1.
        let mut pattern = bits_of(&[1]);
        pattern.extend(value_bits(0x11, 8));
        for value in [0x02u32, 0x03, 0x04] {
            pattern.extend(bits_of(&[1])); // the float's flag bit
            pattern.extend(bits_of(&[1])); // bucket scan: first bit = width 8
            pattern.extend(value_bits(value, 8));
        }
        pattern.extend(bits_of(&[1])); // the u16's flag bit
        pattern.extend(value_bits(0x00ff, 16));
        pattern.extend(bits_of(&[1])); // the vec3's group bit
        pattern.extend(bits_of(&[1])); // component 0 flag
        pattern.extend(bits_of(&[1])); // component 0 bucket: width 8
        pattern.extend(value_bits(0x05, 8));
        pattern.extend(bits_of(&[1])); // component 1 flag
        pattern.extend(bits_of(&[1]));
        pattern.extend(value_bits(0x06, 8));
        pattern.extend(bits_of(&[1])); // component 2 flag
        pattern.extend(bits_of(&[1]));
        pattern.extend(value_bits(0x07, 8));
        pattern.extend(bits_of(&[1])); // the raw bit
        let mut b = quant_reader(&pattern);
        let out = read_head_bdd0(&mut b, None);
        assert_eq!(
            u32::from_le_bytes(
                out[head_bdd0::BYTE..head_bdd0::BYTE + 4]
                    .try_into()
                    .unwrap()
            ),
            0x11
        );
        for (at, want) in [
            (head_bdd0::FLOAT0, 2.0 * SCALE_FINE),
            (head_bdd0::FLOAT1, 3.0 * SCALE_FINE),
            (head_bdd0::FLOAT2, 4.0 * SCALE_FINE),
        ] {
            let got = f32::from_le_bytes(out[at..at + 4].try_into().unwrap());
            assert_eq!(got, want);
        }
        assert_eq!(
            u32::from_le_bytes(
                out[head_bdd0::WIDE..head_bdd0::WIDE + 4]
                    .try_into()
                    .unwrap()
            ),
            0x00ff
        );
        let vec = [
            f32::from_le_bytes(
                out[head_bdd0::VEC3..head_bdd0::VEC3 + 4]
                    .try_into()
                    .unwrap(),
            ),
            f32::from_le_bytes(
                out[head_bdd0::VEC3 + 4..head_bdd0::VEC3 + 8]
                    .try_into()
                    .unwrap(),
            ),
            f32::from_le_bytes(
                out[head_bdd0::VEC3 + 8..head_bdd0::VEC3 + 12]
                    .try_into()
                    .unwrap(),
            ),
        ];
        assert_eq!(
            vec,
            [
                NULL_BASE[0] + 5.0 * SCALE_FINE,
                NULL_BASE[1] + 6.0 * SCALE_FINE,
                NULL_BASE[2] + 7.0 * SCALE_FINE,
            ]
        );
        assert_eq!(
            u32::from_le_bytes(
                out[head_bdd0::RAW_BIT..head_bdd0::RAW_BIT + 4]
                    .try_into()
                    .unwrap()
            ),
            1
        );
        assert_eq!(pos_of(&b), pattern.len() as u32);
    }

    #[test]
    fn the_bdd0_heads_spent_stream_still_writes_the_raw_bit_byte() {
        use super::{head_bdd0, read_head_bdd0};
        // A fully spent stream: every flag reads 0, every field copies its
        // default, and the raw-bit byte is still written - as 0 - because
        // the client stores on the not-taken side of its own gate.
        let mut b = quant_reader(&bits_of(&[]));
        let mut default = [0u8; head_bdd0::LEN];
        default[head_bdd0::BYTE] = 9;
        default[head_bdd0::FLOAT0..head_bdd0::FLOAT0 + 4].copy_from_slice(&1.25f32.to_le_bytes());
        default[head_bdd0::FLOAT1..head_bdd0::FLOAT1 + 4].copy_from_slice(&2.5f32.to_le_bytes());
        default[head_bdd0::WIDE..head_bdd0::WIDE + 2].copy_from_slice(&7u16.to_le_bytes());
        default[head_bdd0::FLOAT2..head_bdd0::FLOAT2 + 4].copy_from_slice(&(-3.0f32).to_le_bytes());
        default[head_bdd0::VEC3..head_bdd0::VEC3 + 4].copy_from_slice(&4.0f32.to_le_bytes());
        let out = read_head_bdd0(&mut b, Some(&default));
        // The three floats copy through the quantized reader's own no-delta
        // path (has_delta = 1, flag bit reads 0), the vec3 copies whole, and
        // the raw bit is 0.
        assert_eq!(out[..head_bdd0::VEC3 + 4], default[..head_bdd0::VEC3 + 4]);
        assert_eq!(pos_of(&b), 0, "nothing was consumed");
        let raw = u32::from_le_bytes(
            out[head_bdd0::RAW_BIT..head_bdd0::RAW_BIT + 4]
                .try_into()
                .unwrap(),
        );
        assert_eq!(raw, 0);
    }
}
