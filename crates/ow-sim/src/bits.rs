//! The bit-array scan, read at `0x141b621a0`.
//!
//! The client walks a `u32` array as a bit array and answers the index of the
//! first bit it finds: the first **set** bit when the caller's flag is
//! non-zero, the first **clear** bit when it is zero. The whole body is one
//! xor-and-scan:
//!
//! ```text
//! int find_first_bit(object *obj, int want_set):
//!     if obj[0x0c] == 0:                 return -1
//!     count = obj[0x08]                   ; the number of valid bits
//!     mask  = want_set ? 0 : ~0u32        ; what "interesting" means
//!     full  = ((count + 0x1f) >> 5) - 1   ; the words before the last one
//!     word  = 0
//!     while word < full:
//!         bits = mask ^ array[word]
//!         if bits != 0:                  return word * 32 + bsf(bits)
//!         word += 1
//!     ; the last word, masked to the bits the count leaves valid
//!     keep  = ~0u32 >> (0x1f - ((count - 1) & 0x1f))
//!     bits  = keep & (mask ^ array[word])
//!     if bits == 0:                      return -1
//!     return word * 32 + bsf(bits)
//! ```
//!
//! Three details are the whole function and each is easy to get wrong:
//!
//! 1. **The mask is an xor, not a test.** The client xors the word with
//!    `0xffffffff` when it wants a clear bit, so the scan is the same code
//!    either way; a port that tests `word & mask` finds the same bits but not
//!    the same *word* when the mask is `~0`.
//! 2. **The last word is masked, the others are not.** The count's leftover
//!    bits (`count & 31` of them) are excluded by `keep`, so a bit past the
//!    count never answers - but only in the last word.
//! 3. **`count == 0` still reads word 0.** `((0 + 0x1f) >> 5) - 1` is `-1`, so
//!    the loop is skipped and the tail masks with `~0u32 >> 0` - all 32 bits -
//!    and reads `array[0]`. An empty array therefore answers from a word that
//!    is past its count (the whole word is valid to the mask), and still
//!    answers `-1` when that word has no interesting bit; the port reproduces
//!    that, and the fixture keeps one word in the array so the read is inside
//!    it.
//!
//! `obj` is the client's object and `words` the array its `+0x00` pointer
//! names: the probe resolves that pointer, the client dereferences it. The
//! client's reads are unconditional, so a slice shorter than the words the
//! count implies panics here rather than answering a made-up index.

/// Byte offset of the word-array pointer inside the object.
pub const WORDS: usize = 0x00;
/// Byte offset of the bit count inside the object.
pub const COUNT: usize = 0x08;
/// Byte offset of the enabled flag inside the object.
pub const ENABLED: usize = 0x0c;

fn u32_at(block: &[u8], at: usize) -> u32 {
    u32::from_le_bytes(block[at..at + 4].try_into().unwrap())
}
fn word_at(words: &[u8], index: usize) -> u32 {
    u32_at(words, index * 4)
}

fn u64_at(block: &[u8], at: usize) -> u64 {
    u64::from_le_bytes(block[at..at + 8].try_into().unwrap())
}

/// Byte offset of the first mask in the record `0x141c5eb70` reads.
pub const MASK0: usize = 0x110;
/// Byte offset of the second mask.
pub const MASK1: usize = 0x118;
/// Byte offset of the third mask.
pub const MASK2: usize = 0x120;
/// Byte offset of the zeroed leading byte.
pub const ZERO_BYTE: usize = 0x130;
/// Byte offset of the first cumulative count, `popcount(mask0)`.
pub const COUNT0: usize = 0x131;
/// Byte offset of `popcount(mask0) + popcount(mask1)`.
pub const COUNT1: usize = 0x132;
/// Byte offset of the running total of all three.
pub const COUNT2: usize = 0x133;

/// The client's own popcount: the SWAR fold the body inlines three times.
///
/// Transcribed step for step from `0x141c5eb84` (mask constants `0x5555…`,
/// `0x3333…`, `0x0f0f…` and the `0x0101…` multiply), not `u64::count_ones`,
/// even though the two agree on every input: the harness mutates the body it
/// was given, and a single intrinsic would leave nothing to mutate.
fn popcount_swar(v: u64) -> u8 {
    let x = v - ((v >> 1) & 0x5555_5555_5555_5555);
    let x = (x & 0x3333_3333_3333_3333) + ((x >> 2) & 0x3333_3333_3333_3333);
    let x = (x + (x >> 4)) & 0x0f0f_0f0f_0f0f_0f0f;
    (x.wrapping_mul(0x0101_0101_0101_0101) >> 56) as u8
}

/// `0x141c5eb70`: the three layer masks of a record as cumulative bit counts.
///
/// Read from the body (`0x141c5eb70..0x141c5ec79`, no callees, no globals):
///
/// ```text
/// record[0x130] = 0
/// c0 = popcount(record[0x110])
/// record[0x131] = c0
/// record[0x132] = popcount(record[0x118]) + c0          ; add r8b, dl
/// record[0x133] = popcount(record[0x120]) + record[0x132] ; add cl, r8b
/// ```
///
/// The two adds are **8-bit** (`add r8b, dl`, `add cl, r8b`), so the port adds
/// with `wrapping_add`; three popcounts cannot exceed 192, so the wrap is
/// unreachable here and the `wrapping_` is the instruction's own width, not a
/// guard. The pair is cumulative - `0x132` includes `0x131`, `0x133` includes
/// both - and `0x130` is cleared before the counts are written.
pub fn mask_layer_counts(record: &mut [u8]) {
    let c0 = popcount_swar(u64_at(record, MASK0));
    let c1 = popcount_swar(u64_at(record, MASK1));
    let c2 = popcount_swar(u64_at(record, MASK2));
    record[ZERO_BYTE] = 0;
    record[COUNT0] = c0;
    record[COUNT1] = c1.wrapping_add(c0);
    record[COUNT2] = c2.wrapping_add(c1.wrapping_add(c0));
}

/// `0x141b621a0`: the index of the first set (or clear) bit in the object's
/// bit array, or `-1` when there is none.
pub fn find_first_bit(obj: &[u8], words: &[u8], want_set: bool) -> i32 {
    if u32_at(obj, ENABLED) == 0 {
        return -1;
    }
    let count = u32_at(obj, COUNT);
    let mask = if want_set { 0 } else { 0xffff_ffff };
    // `lea ecx, [rsi + 0x1f]; sar ecx, 5; dec ecx` - the shift is arithmetic.
    let full = ((count.wrapping_add(0x1f) as i32) >> 5).wrapping_sub(1);
    // The client's `test ecx, ecx; jle` skips the loop when `full` is not
    // positive; a `0..full` range is empty for a negative `full` and for
    // `full == 0`, which is the same walk.
    let mut word: i32 = 0;
    for _ in 0..full {
        let bits = mask ^ word_at(words, word as usize);
        if bits != 0 {
            return (word << 5) + bits.trailing_zeros() as i32;
        }
        word += 1;
    }
    // The last word: `keep` is `~0u32 >> (0x1f - ((count - 1) & 0x1f))`.
    let keep = 0xffff_ffffu32 >> (0x1f - (count.wrapping_sub(1) & 0x1f));
    let bits = keep & (mask ^ word_at(words, word as usize));
    if bits == 0 {
        return -1;
    }
    (word << 5) + bits.trailing_zeros() as i32
}

#[cfg(test)]
mod tests {
    use super::{
        find_first_bit, mask_layer_counts, COUNT, COUNT0, COUNT1, COUNT2, ENABLED, MASK0, MASK1,
        MASK2, WORDS, ZERO_BYTE,
    };

    fn object(bit_count: u32, enabled: u32) -> Vec<u8> {
        let mut out = vec![0u8; 0x10];
        out[WORDS..WORDS + 8].copy_from_slice(&0x1000u64.to_le_bytes());
        out[COUNT..COUNT + 4].copy_from_slice(&bit_count.to_le_bytes());
        out[ENABLED..ENABLED + 4].copy_from_slice(&enabled.to_le_bytes());
        out
    }

    fn words(values: &[u32]) -> Vec<u8> {
        let mut out = Vec::with_capacity(values.len() * 4);
        for v in values {
            out.extend_from_slice(&v.to_le_bytes());
        }
        out
    }

    #[test]
    fn a_disabled_object_answers_minus_one() {
        assert_eq!(find_first_bit(&object(64, 0), &words(&[0, 0]), true), -1);
    }

    #[test]
    fn the_first_set_bit_is_its_index() {
        assert_eq!(find_first_bit(&object(32, 1), &words(&[0b1000]), true), 3);
    }

    #[test]
    fn a_clear_bit_is_found_the_same_way() {
        // 0b1011 - bit 2 is the first clear one.
        assert_eq!(find_first_bit(&object(32, 1), &words(&[0b1011]), false), 2);
    }

    #[test]
    fn a_scan_moves_on_to_the_next_word() {
        assert_eq!(find_first_bit(&object(64, 1), &words(&[0, 4]), true), 34);
    }

    #[test]
    fn the_last_word_is_masked_to_the_count() {
        // 33 bits: only bit 32 of the second word is valid.
        assert_eq!(
            find_first_bit(&object(33, 1), &words(&[0, 0xffff_ffff]), true),
            32
        );
        // A clear-bit scan of the same array answers from the *first* word,
        // whose 32 bits are all inside the count - bit 0 is clear.
        assert_eq!(
            find_first_bit(&object(33, 1), &words(&[0, 0xffff_ffff]), false),
            0
        );
        // The masked tail, on a scan that has to reach it: bits 0..31 are set
        // and bit 32 is clear, so 32 is the answer - while a count of 32 makes
        // the same array answer -1, because bit 32 is past the count.
        assert_eq!(
            find_first_bit(&object(33, 1), &words(&[0xffff_ffff, 0xffff_fffe]), false),
            32
        );
        assert_eq!(
            find_first_bit(&object(32, 1), &words(&[0xffff_ffff, 0xffff_fffe]), false),
            -1
        );
    }

    #[test]
    fn an_empty_array_still_reads_the_first_word() {
        // The client's own quirk: `count == 0` masks with all 32 bits, so the
        // first word answers - and a word with no set bit still answers -1,
        // because only the mask is special, not the emptiness.
        assert_eq!(find_first_bit(&object(0, 1), &words(&[1]), true), 0);
        assert_eq!(find_first_bit(&object(0, 1), &words(&[0]), true), -1);
    }

    fn layer_record(m0: u64, m1: u64, m2: u64) -> Vec<u8> {
        let mut out = vec![0xAAu8; 0x140];
        for (at, v) in [(MASK0, m0), (MASK1, m1), (MASK2, m2)] {
            out[at..at + 8].copy_from_slice(&v.to_le_bytes());
        }
        out
    }

    #[test]
    fn the_layer_counts_are_cumulative() {
        // one set bit in each mask: 1, 1 + 1, 1 + 1 + 1.
        let mut rec = layer_record(0b1, 0b10, 0b100);
        mask_layer_counts(&mut rec);
        assert_eq!(
            (rec[ZERO_BYTE], rec[COUNT0], rec[COUNT1], rec[COUNT2]),
            (0, 1, 2, 3)
        );
    }

    #[test]
    fn a_full_mask_counts_sixty_four() {
        let mut rec = layer_record(u64::MAX, u64::MAX, u64::MAX);
        mask_layer_counts(&mut rec);
        assert_eq!((rec[COUNT0], rec[COUNT1], rec[COUNT2]), (64, 128, 192));
    }

    #[test]
    fn the_leading_byte_is_cleared_and_the_rest_untouched() {
        let mut rec = layer_record(0, 0, 0);
        mask_layer_counts(&mut rec);
        assert_eq!(rec[ZERO_BYTE], 0);
        assert_eq!(rec[ZERO_BYTE - 1], 0xAA);
        assert_eq!(rec[COUNT2 + 1], 0xAA);
        assert_eq!((rec[COUNT0], rec[COUNT1], rec[COUNT2]), (0, 0, 0));
    }

    #[test]
    fn the_popcount_fold_agrees_with_count_ones_everywhere_it_matters() {
        for v in [
            0u64,
            1,
            u64::MAX,
            0x5555_5555_5555_5555,
            0xAAAA_AAAA_AAAA_AAAA,
            0x0f0f_0f0f_0f0f_0f0f,
            0x8000_0000_0000_0001,
            0x0123_4567_89AB_CDEF,
        ] {
            let mut rec = layer_record(v, 0, 0);
            mask_layer_counts(&mut rec);
            assert_eq!(rec[COUNT0], v.count_ones() as u8, "v = {v:#x}");
        }
    }

    #[test]
    fn no_bit_at_all_answers_minus_one() {
        assert_eq!(find_first_bit(&object(32, 1), &words(&[0]), true), -1);
        assert_eq!(
            find_first_bit(&object(32, 1), &words(&[0xffff_ffff]), false),
            -1
        );
    }
}
