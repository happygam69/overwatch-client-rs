//! The entity bitstream records — the state protocol's decode skeleton, as
//! far as the read pins it.
//!
//! Pass 31 (`0x140610c60`–`0x1406446c0`) read the deserializer core the
//! entity runtime is built on, and passes 32/34 confirmed it is the same
//! stream the replay/demo frame reader walks (the research ledger calls it
//! out as "the network/state bitstream reader"; replay format IS the
//! bitstream). Three of its decode steps are recorded with their bit widths,
//! gates and output layouts:
//!
//! * the entity header, [`entity_header`] — `0x140622f00`;
//! * the entity field row, [`entity_field`] — `0x140623120`;
//! * the baseline/delta slot merge, [`slot_merge`] — `0x1406251a0`.
//!
//! ## What is pinned, and what this module refuses
//!
//! The record pins: the `0xc`-bit flags word and its four named gates
//! (bit `1`, bit `0x400`, bit `0x800`, bit `0x100`); the `0x76`-bit id read
//! behind bit `1`; the `0x40`-bit and `0x14e`-bit reads behind bits
//! `0x400`/`0x800`; the `0x38`-byte output record and its `id`/`flags`
//! offsets; the field row's `2`-bit kind and the `0xe`-bit length it skips
//! when the kind is not `3`; the merge's presence bit + `5`-bit slot index
//! and the `0x38`-stride slot array it selects from; and the `0x20`-bit
//! float triple with its `0x3f800000` default.
//!
//! The record does **not** pin: which gate bits (if any) drive the record's
//! `0x30`/`0x20`-bit ids and its bool, so those are not read — the port stops
//! after the named gates rather than advancing the stream past fields whose
//! presence is unproven; the selector between the `0x76`-bit id and its
//! `0xa6`-bit inline-string alternative; what `0x141c6a620` (behind bit
//! `0x100`) decodes; and the polarity of the merge's presence bit, which the
//! port documents as a choice rather than silently picking one.
//!
//! Reads wider than 64 bits do not exist in the client's reader primitive
//! (`0x1406232f0` answers at most a word), so [`read_wide`] gathers a wide
//! field in word-sized, least-significant-first chunks. The chunking is the
//! port's: the record gives field widths, not the client's call split.

use crate::bitstream;

/// The entity header's flags word is `0xc` bits wide (`0x140622f00`).
pub const HEADER_FLAGS_BITS: u32 = 0xc;
/// Gate: the `0x76`-bit id (or its `0xa6`-bit inline-string alternative).
pub const HEADER_GATE_ID: u16 = 0x2;
/// Gate: the `0x40`-bit field.
pub const HEADER_GATE_WIDE_40: u16 = 0x400;
/// Gate: the `0x14e`-bit field.
pub const HEADER_GATE_WIDE_14E: u16 = 0x800;
/// Gate: the helper `0x141c6a620`, whose decode is not read.
pub const HEADER_GATE_HELPER: u16 = 0x100;
/// The id read behind [`HEADER_GATE_ID`], in bits.
pub const HEADER_ID_BITS: u32 = 0x76;
/// The inline-string alternative behind [`HEADER_GATE_ID`], in bits. Which
/// condition selects it over the id is not recorded.
pub const HEADER_ID_STRING_BITS: u32 = 0xa6;
/// The read behind [`HEADER_GATE_WIDE_40`], in bits.
pub const HEADER_WIDE_40_BITS: u32 = 0x40;
/// The read behind [`HEADER_GATE_WIDE_14E`], in bits.
pub const HEADER_WIDE_14E_BITS: u32 = 0x14e;

/// The header's output record is `0x38` bytes.
pub const RECORD_SIZE: usize = 0x38;
/// Record offset of the `u64` id.
pub const RECORD_ID: usize = 0x00;
/// Record offset of the `u16` flags word.
pub const RECORD_FLAGS: usize = 0x28;
/// The record's four payload slots, in the record's own order; the record
/// names the offsets without naming which decode lands in which, so they are
/// carried as offsets only.
pub const RECORD_SLOTS: [usize; 4] = [0x08, 0x10, 0x18, 0x20];

/// The field row's kind is `2` bits (`0x140623120`).
pub const FIELD_KIND_BITS: u32 = 2;
/// A row whose kind is not `3` skips an `0xe`-bit length.
pub const FIELD_LENGTH_BITS: u32 = 0xe;
/// The kind value that skips the length read.
pub const FIELD_KIND_NO_LENGTH: u64 = 3;
/// Field row offsets: `{u32 @+0, kind @+4, u64 @+8, u32 @+0x10}`.
pub const FIELD_ROW_U32_A: usize = 0x00;
/// Field row offsets: `{u32 @+0, kind @+4, u64 @+8, u32 @+0x10}`.
pub const FIELD_ROW_KIND: usize = 0x04;
/// Field row offsets: `{u32 @+0, kind @+4, u64 @+8, u32 @+0x10}`.
pub const FIELD_ROW_U64: usize = 0x08;
/// Field row offsets: `{u32 @+0, kind @+4, u64 @+8, u32 @+0x10}`.
pub const FIELD_ROW_U32_B: usize = 0x10;
/// The rows land in a `0x1c0`-byte container.
pub const FIELD_CONTAINER_SIZE: usize = 0x1c0;

/// The merge's presence bit comes first (`0x1406251a0`).
pub const MERGE_PRESENCE_BITS: u32 = 1;
/// Then the `5`-bit slot index.
pub const MERGE_SLOT_BITS: u32 = 5;
/// The slot array the index selects from is `0x38`-strided at `+0xf0`.
pub const MERGE_SLOT_STRIDE: usize = 0x38;
/// The slot array's offset in the merge's first record.
pub const MERGE_SLOT_ARRAY: usize = 0xf0;
/// The float triple's reads are `0x20` bits each.
pub const MERGE_FLOAT_BITS: u32 = 0x20;
/// The triple's default: `1.0f32` as raw bits, substituted when a component
/// is absent.
pub const MERGE_FLOAT_DEFAULT_BITS: u32 = 0x3f80_0000;

/// A wide bit-field: word-sized chunks, least significant first.
///
/// The client's reader (`0x1406232f0`) answers at most 64 bits, so the wide
/// fields the record names (`0x76`, `0xa6`, `0x14e` bits) are gathered by
/// several reads. The gathering order here — low chunks first — matches the
/// reader's least-significant-first convention; the exact call split the
/// client uses is not recorded. The widest recorded field is `0x14e` bits,
/// so six words (384 bits) hold every field the record names.
pub type Wide = [u64; WIDE_WORDS];

/// The word count of a [`Wide`]: enough for the widest recorded field.
pub const WIDE_WORDS: usize = 6;

/// Gather `bits` from the reader into a [`Wide`], low words first.
#[must_use]
pub fn read_wide(block: &mut [u8], bits: u32) -> Wide {
    let mut out = [0u64; WIDE_WORDS];
    let mut taken = 0;
    while taken < bits {
        let want = (bits - taken).min(64);
        let chunk = bitstream::read_bits(block, want);
        let word = (taken / 64) as usize;
        if word < WIDE_WORDS {
            out[word] |= chunk.wrapping_shl(taken % 64);
        }
        taken += want;
    }
    out
}

/// The decoded entity header: the flags word plus the fields whose gates the
/// read names.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub struct Header {
    /// The `0xc`-bit flags word, stored raw — the gate bits the record does
    /// not name are visible to the caller instead of being consumed silently.
    pub flags: u16,
    /// Bit `1`: the `0x76`-bit id. The `0xa6`-bit inline-string alternative
    /// is recorded without its selector, so this carries whichever the
    /// stream holds; the port cannot tell them apart.
    pub id: Option<Wide>,
    /// Bit `0x400`: the `0x40`-bit field.
    pub wide_40: Option<u64>,
    /// Bit `0x800`: the `0x14e`-bit field.
    pub wide_14e: Option<Wide>,
    /// Bit `0x100`: the helper `0x141c6a620` fires. Its decode is not read,
    /// so the port records the gate and reads nothing for it.
    pub helper_fired: bool,
}

impl Header {
    /// The header as the client's `0x38`-byte record image: `id` at `+0`
    /// (truncated to the record's `u64`, exactly as wide as the record
    /// declares), `flags` at `+0x28`.
    ///
    /// The wide fields do not have recorded record offsets, so they stay in
    /// the struct; the image carries what the record places.
    #[must_use]
    pub fn to_record(&self) -> [u8; RECORD_SIZE] {
        let mut out = [0u8; RECORD_SIZE];
        if let Some(id) = self.id {
            out[RECORD_ID..RECORD_ID + 8].copy_from_slice(&id[0].to_le_bytes());
        }
        out[RECORD_FLAGS..RECORD_FLAGS + 2].copy_from_slice(&self.flags.to_le_bytes());
        out
    }
}

/// `0x140622f0`'s pinned steps: the flags word, then the fields behind the
/// four named gates, in the record's order.
///
/// The ungated trio the record lists (`0x30`/`0x20`-bit ids, a bool) is not
/// read: no gate bits are recorded for them, so advancing the stream past
/// them would be a guess about the format, not a port of it. The caller sees
/// the raw flags word and can apply its own reading once those gates are
/// read.
pub fn entity_header(block: &mut [u8]) -> Header {
    let flags = bitstream::read_bits(block, HEADER_FLAGS_BITS) as u16;
    let mut out = Header {
        flags,
        ..Header::default()
    };
    if flags & HEADER_GATE_ID != 0 {
        out.id = Some(read_wide(block, HEADER_ID_BITS));
    }
    if flags & HEADER_GATE_WIDE_40 != 0 {
        out.wide_40 = Some(bitstream::read_bits(block, HEADER_WIDE_40_BITS));
    }
    if flags & HEADER_GATE_WIDE_14E != 0 {
        out.wide_14e = Some(read_wide(block, HEADER_WIDE_14E_BITS));
    }
    if flags & HEADER_GATE_HELPER != 0 {
        out.helper_fired = true;
    }
    out
}

/// The decoded entity field row: the parts the read pins.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub struct FieldRow {
    /// The `2`-bit kind.
    pub kind: u64,
    /// The `0xe`-bit length the row skips when `kind != 3`. `None` when the
    /// kind is `3` — the record's own distinction.
    pub skipped_length: Option<u64>,
}

/// `0x140623120`'s pinned steps: the `2`-bit kind, then the `0xe`-bit
/// length the non-`3` kinds skip.
///
/// The row's payload fields (`{u32 @+0, u64 @+8, u32 @+0x10}` in the
/// `0x1c0`-byte container) have recorded offsets but no recorded read widths
/// or gates, so they are carried as the [`FIELD_ROW_*`] offsets and not
/// read — the same boundary the header draws.
pub fn entity_field(block: &mut [u8]) -> FieldRow {
    let kind = bitstream::read_bits(block, FIELD_KIND_BITS);
    if kind == FIELD_KIND_NO_LENGTH {
        FieldRow {
            kind,
            skipped_length: None,
        }
    } else {
        FieldRow {
            kind,
            skipped_length: Some(bitstream::read_bits(block, FIELD_LENGTH_BITS)),
        }
    }
}

/// One step of the baseline/delta merge (`0x1406251a0`): the presence bit and
/// the `5`-bit slot index, with the selection the record describes.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum MergeSource {
    /// The record's fresh path: decode a new `0x38`-byte state with
    /// `0x140622f0`.
    Fresh,
    /// The record's reuse path: take the previous state from the slot array
    /// (`0x38`-strided at `+0xf0`).
    Reuse { slot: u8 },
}

/// `0x1406251a0`'s pinned steps: read the presence bit, read the `5`-bit slot
/// index, and report which path the record takes.
///
/// The presence bit's polarity is not recorded — the record says "either
/// decodes a fresh state or reuses the previous one" without saying which bit
/// value selects which. The port takes `1` = a new state is present (the
/// usual delta-protocol reading) and states that choice here; flipping it is
/// a one-line change once the body is read.
pub fn slot_merge(block: &mut [u8]) -> MergeSource {
    let presence = bitstream::read_bits(block, MERGE_PRESENCE_BITS);
    let slot = bitstream::read_bits(block, MERGE_SLOT_BITS) as u8;
    if presence != 0 {
        MergeSource::Fresh
    } else {
        MergeSource::Reuse { slot }
    }
}

/// The float triple's pinned decode: three `0x20`-bit reads, each defaulting
/// to `1.0` when the record substitutes `0x3f800000`.
///
/// The record states the triple as "xyz or xyz + `0x3f800000` defaults" at
/// `param_3+0..0x30`; whether a given component is absent is signalled
/// in-band by the writer and that signal is not read, so the port exposes
/// the raw-bit reads and the default constant together.
#[must_use]
pub fn float_triple(block: &mut [u8]) -> [f32; 3] {
    let mut out = [0f32; 3];
    for v in &mut out {
        let bits = bitstream::read_bits(block, MERGE_FLOAT_BITS) as u32;
        *v = f32::from_bits(bits);
    }
    out
}

/// The default the record substitutes: `1.0` as raw bits.
#[must_use]
pub const fn merge_float_default() -> f32 {
    f32::from_bits(MERGE_FLOAT_DEFAULT_BITS)
}

#[cfg(test)]
mod tests {
    use super::*;

    /// A reader over packed words, matching the bitstream test helper's
    /// shape: words live after the header, LSB first.
    fn reader(words: &[u64], total_bits: u32) -> Vec<u8> {
        let base = 0x40;
        let mut block = vec![0u8; base + 8 * words.len() + 8];
        block[bitstream::WORDS..bitstream::WORDS + 8].copy_from_slice(&(base as u64).to_le_bytes());
        for (i, w) in words.iter().enumerate() {
            block[base + i * 8..base + i * 8 + 8].copy_from_slice(&w.to_le_bytes());
        }
        block[bitstream::WINDOW..bitstream::WINDOW + 8]
            .copy_from_slice(&words.first().copied().unwrap_or(0).to_le_bytes());
        block[bitstream::TOTAL..bitstream::TOTAL + 4].copy_from_slice(&total_bits.to_le_bytes());
        block[bitstream::POS..bitstream::POS + 4].copy_from_slice(&0u32.to_le_bytes());
        block
    }

    fn pos_of(block: &[u8]) -> u32 {
        u32::from_le_bytes(
            block[bitstream::POS..bitstream::POS + 4]
                .try_into()
                .unwrap(),
        )
    }

    /// Packs `value`'s low `width` bits at `pos`, LSB first — the writer the
    /// reader's convention mirrors, so a test writes what it means to read.
    fn write_bits(words: &mut Vec<u64>, pos: &mut u32, value: u64, width: u32) {
        let mut taken = 0;
        while taken < width {
            let want = (width - taken).min(64 - (*pos & 63));
            let word = (*pos >> 6) as usize;
            while words.len() <= word {
                words.push(0);
            }
            let mask = if want == 64 {
                u64::MAX
            } else {
                (1u64 << want) - 1
            };
            words[word] |= ((value >> taken) & mask) << (*pos & 63);
            *pos += want;
            taken += want;
        }
    }

    #[test]
    fn a_flags_only_header_consumes_exactly_twelve_bits() {
        let mut b = reader(&[0], 64);
        let h = entity_header(&mut b);
        assert_eq!(h.flags, 0);
        assert_eq!(h.id, None);
        assert_eq!(pos_of(&b), 0xc, "the flags word is 0xc bits");
    }

    #[test]
    fn the_id_gate_reads_the_wide_field_and_advances_past_it() {
        // flags = 2 (bit 1), then a 0x76-bit id whose words are known.
        let mut words = Vec::new();
        let mut pos = 0u32;
        write_bits(&mut words, &mut pos, 0x2, 0xc);
        let want: Wide = [0xfeed_beef_cafe_f00d, 0x1234_5678, 0, 0, 0, 0];
        write_bits(&mut words, &mut pos, want[0], 64);
        write_bits(&mut words, &mut pos, want[1], 0x76 - 64);
        let mut b = reader(&words, pos);
        let h = entity_header(&mut b);
        assert_eq!(h.flags & HEADER_GATE_ID, HEADER_GATE_ID);
        assert_eq!(h.id, Some(want));
        assert_eq!(pos_of(&b), 0xc + 0x76, "flags + id bits consumed");
    }

    #[test]
    fn the_wide_gates_fire_in_the_recorded_order() {
        // flags = 0x400 | 0x800 | 0x100: the 0x40-bit read, then the
        // 0x14e-bit read, then the helper flag (which reads nothing).
        let flags: u64 = 0x400 | 0x800 | 0x100;
        let mut words = Vec::new();
        let mut pos = 0u32;
        write_bits(&mut words, &mut pos, flags, 0xc);
        write_bits(&mut words, &mut pos, 0xa5a5_a5a5_a5a5_a5a5, 0x40);
        let want: Wide = [0x1234_5678_9abc_def0, 0x0f0f_0f0f_0f0f_0f0f, 0x1, 0, 0, 0x3];
        for (i, chunk) in (0..WIDE_WORDS).enumerate() {
            let width = if i + 1 == WIDE_WORDS {
                0x14e - 64 * 5
            } else {
                64
            };
            let width = width.min(0x14e - 64 * chunk as u32);
            if width == 0 {
                break;
            }
            write_bits(&mut words, &mut pos, want[i], width);
        }
        let mut b = reader(&words, pos);
        let h = entity_header(&mut b);
        assert_eq!(h.flags, flags as u16);
        assert_eq!(h.id, None);
        assert_eq!(
            h.wide_40,
            Some(0xa5a5_a5a5_a5a5_a5a5),
            "the 0x40-bit read is one word"
        );
        // 0x14e = 334 = 5*64 + 14: the fifth word carries only 14 bits, so
        // the writer wrote `0x3` truncated to `0x3` and nothing beyond.
        let mut want14e = want;
        want14e[5] &= (1 << 14) - 1;
        assert_eq!(h.wide_14e, Some(want14e));
        assert!(h.helper_fired);
        assert_eq!(
            pos_of(&b),
            0xc + 0x40 + 0x14e,
            "the helper gate consumes nothing"
        );
    }

    #[test]
    fn the_record_image_places_the_id_and_flags_at_their_offsets() {
        let mut wide = [0u64; WIDE_WORDS];
        wide[0] = 0x1234_5678_9abc_def0;
        let h = Header {
            flags: 0x0bad,
            id: Some(wide),
            wide_40: None,
            wide_14e: None,
            helper_fired: false,
        };
        let rec = h.to_record();
        assert_eq!(rec.len(), RECORD_SIZE);
        assert_eq!(
            u64::from_le_bytes(rec[RECORD_ID..RECORD_ID + 8].try_into().unwrap()),
            0x1234_5678_9abc_def0
        );
        assert_eq!(
            u16::from_le_bytes(rec[RECORD_FLAGS..RECORD_FLAGS + 2].try_into().unwrap()),
            0x0bad
        );
        // The four payload slots exist in the image and stay zero: the
        // record's field-to-slot assignment is not read.
        for off in RECORD_SLOTS {
            assert!(rec[off..off + 8].iter().all(|&b| b == 0));
        }
    }

    #[test]
    fn a_kind_three_field_row_reads_no_length() {
        // kind = 3 in the low two bits.
        let mut b = reader(&[0x3], 64);
        let row = entity_field(&mut b);
        assert_eq!(row.kind, 3);
        assert_eq!(row.skipped_length, None);
        assert_eq!(pos_of(&b), 2);
    }

    #[test]
    fn any_other_kind_skips_the_recorded_fourteen_bits() {
        // kind = 0 in bits 0..2, then the length 0x3fff in bits 2..16.
        let mut words = Vec::new();
        let mut pos = 0u32;
        write_bits(&mut words, &mut pos, 0, 2);
        write_bits(&mut words, &mut pos, 0x3fff, 0xe);
        let mut b = reader(&words, pos);
        let row = entity_field(&mut b);
        assert_eq!(row.kind, 0);
        assert_eq!(row.skipped_length, Some(0x3fff));
        assert_eq!(pos_of(&b), 2 + 0xe);
        // kind = 1 and 2 skip the same way: the gate is kind != 3.
        for kind in [1u64, 2] {
            let mut b = reader(&[kind], 64);
            let row = entity_field(&mut b);
            assert_eq!(row.kind, kind);
            assert!(row.skipped_length.is_some());
        }
    }

    #[test]
    fn the_merge_reads_presence_then_slot_and_answers_one_of_two_paths() {
        // presence = 1, slot = 0x15: bits 0..6 are `1 | 0x15 << 1`.
        let mut b = reader(&[(0x15u64 << 1) | 1], 64);
        assert_eq!(slot_merge(&mut b), MergeSource::Fresh);
        assert_eq!(pos_of(&b), 6, "1 bit + 5 bits");
        // presence = 0, slot = 0x0a.
        let mut b = reader(&[0x0a << 1], 64);
        assert_eq!(slot_merge(&mut b), MergeSource::Reuse { slot: 0x0a });
    }

    #[test]
    fn the_slot_index_is_five_bits_so_thirty_one_is_its_widest_value() {
        // slot bits = 0x1f is the widest index a 5-bit field can carry.
        let mut b = reader(&[0x1f << 1], 64);
        assert_eq!(slot_merge(&mut b), MergeSource::Reuse { slot: 0x1f });
    }

    #[test]
    fn the_float_triple_reads_three_raw_floats() {
        let mut words = vec![0u64; 2];
        words[0] = f32::to_bits(1.5) as u64 | (f32::to_bits(-2.0) as u64) << 32;
        words[1] = f32::to_bits(0.25) as u64;
        let mut b = reader(&words, 128);
        assert_eq!(float_triple(&mut b), [1.5, -2.0, 0.25]);
        assert_eq!(pos_of(&b), 96, "three 0x20-bit reads");
    }

    #[test]
    fn the_merge_default_is_one() {
        assert_eq!(merge_float_default(), 1.0);
        assert_eq!(MERGE_FLOAT_DEFAULT_BITS, 0x3f80_0000);
    }

    #[test]
    fn read_wide_gathers_chunks_least_significant_first() {
        // 0x80 bits: two full words, low one first.
        let mut b = reader(&[0x1111_2222_3333_4444, 0x5555_6666_7777_8888], 128);
        let v = read_wide(&mut b, 0x80);
        assert_eq!(pos_of(&b), 0x80);
        assert_eq!(v[0], 0x1111_2222_3333_4444);
        assert_eq!(v[1], 0x5555_6666_7777_8888);
        assert_eq!(v[2..], [0u64; WIDE_WORDS - 2]);
        // An odd width gathers the remainder into the next word's low bits:
        // 0x76 bits = 64 + 54.
        let mut b = reader(&[0, 0xffff_ffff_ffff_ffff], 128);
        let v = read_wide(&mut b, 0x76);
        assert_eq!(pos_of(&b), 0x76);
        assert_eq!(v[0], 0, "word 0 contributes nothing here");
        assert_eq!(v[1], (1u64 << 54) - 1, "the next 54 bits, in place");
        // The widest recorded field, 0x14e = 334 = 5*64 + 14, fills five
        // words and 14 bits of the sixth.
        let mut b = reader(&[0; 6], 384);
        let v = read_wide(&mut b, 0x14e);
        assert_eq!(pos_of(&b), 0x14e);
        assert_eq!(v[5], 0);
    }
}
