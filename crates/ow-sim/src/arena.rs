//! The client's small record arena, read from `Overwatch.exe`.
//!
//! Four leaves - `0x141946ac0`, `0x141946b40`, `0x141946bc0`, `0x141946c40` -
//! are the same body with four constants. Each appends one record to a fixed
//! arena and returns it:
//!
//! ```text
//! void *append(arena):
//!     count = (u16)arena[0x00]
//!     if count >= 0x20:                     return null
//!     aligned = ((u16)arena[0x02] + BIAS) & MASK      # 16-bit arithmetic
//!     if aligned + SIZE > 0x800:             return null
//!     (u16)arena[0x04 + count*4] = KIND
//!     (u16)arena[0x06 + count*4] = aligned
//!     (u16)arena[0x00] = count + 1
//!     (u16)arena[0x02] = aligned + SIZE
//!     zero_fill(arena + aligned + 0x90, SIZE)         # 0x141c23430
//!     return arena + aligned + 0x90
//! ```
//!
//! The header is `u16` count, `u16` cursor, then 32 `{u16 kind, u16 offset}`
//! pairs at `+0x04`..`+0x84`; the records start at `+0x90`, which is exactly
//! where the entry table ends. `zero_fill` (`ow_sim::mem`) is the client's own
//! two-step fill, already verified at its own address.
//!
//! | leaf | `BIAS` / `MASK` | `SIZE` | `KIND` |
//! |---|---|---|---|
//! | `0x141946ac0` | `0xf` / `0xfff0` | `0x30` | `1` |
//! | `0x141946b40` | `3` / `0xfffc` | `1` | `2` |
//! | `0x141946bc0` | `3` / `0xfffc` | `0x20` | `5` |
//! | `0x141946c40` | `3` / `0xfffc` | `1` | `4` |
//!
//! **The alignment is 16-bit**: `add ax, imm` then `and ax, mask`, and only then
//! `movzx`. A cursor near `0xffff` therefore wraps to a small aligned value and
//! passes the window test, which is a real reachable case and not a guard.
//! The window test itself is 32-bit (`lea eax, [r8+SIZE]` on the zero-extended
//! aligned value) and compares against `0x800`.

use crate::mem::zero_fill;

/// Byte offset of the entry count.
pub const COUNT: usize = 0x00;
/// Byte offset of the allocation cursor.
pub const CURSOR: usize = 0x02;
/// Byte offset of the first `{kind, offset}` entry.
pub const ENTRIES: usize = 0x04;
/// The most entries the arena holds.
pub const MAX_ENTRIES: u16 = 0x20;
/// The data window, measured from the arena base.
pub const WINDOW: u32 = 0x800;
/// The first record's byte offset.
pub const DATA: usize = 0x90;

/// The kind and size one leaf appends.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Kind {
    /// The `u16` written to the entry table.
    pub tag: u16,
    /// The record size, and the `zero_fill` length.
    pub size: u16,
    /// Added before the mask.
    pub bias: u16,
    /// The alignment mask.
    pub mask: u16,
}

/// `0x141946ac0`: a `0x30`-byte record, kind `1`, 16-byte aligned.
pub const KIND_1: Kind = Kind {
    tag: 1,
    size: 0x30,
    bias: 0xf,
    mask: 0xfff0,
};
/// `0x141946b40`: a 1-byte record, kind `2`, 4-byte aligned.
pub const KIND_2: Kind = Kind {
    tag: 2,
    size: 1,
    bias: 3,
    mask: 0xfffc,
};
/// `0x141946bc0`: a `0x20`-byte record, kind `5`, 4-byte aligned.
pub const KIND_5: Kind = Kind {
    tag: 5,
    size: 0x20,
    bias: 3,
    mask: 0xfffc,
};
/// `0x141946c40`: a 1-byte record, kind `4`, 4-byte aligned.
pub const KIND_4: Kind = Kind {
    tag: 4,
    size: 1,
    bias: 3,
    mask: 0xfffc,
};

fn u16_at(block: &[u8], at: usize) -> u16 {
    u16::from_le_bytes(block[at..at + 2].try_into().unwrap())
}

fn put_u16(block: &mut [u8], at: usize, value: u16) {
    block[at..at + 2].copy_from_slice(&value.to_le_bytes());
}

/// Append one record. Returns its byte offset from the arena base, or `None`
/// where the client returns null (a full table, or a record past the window).
///
/// The offset is returned instead of a pointer because the client's return
/// value is an address: the unit adds the arena's base to this, so the two
/// frames compare the same integer.
pub fn append(block: &mut [u8], kind: Kind) -> Option<usize> {
    let count = u16_at(block, COUNT);
    if count >= MAX_ENTRIES {
        return None;
    }
    let aligned = u16_at(block, CURSOR).wrapping_add(kind.bias) & kind.mask;
    if aligned as u32 + kind.size as u32 > WINDOW {
        return None;
    }
    let slot = ENTRIES + count as usize * 4;
    put_u16(block, slot, kind.tag);
    put_u16(block, slot + 2, aligned);
    put_u16(block, COUNT, count.wrapping_add(1));
    put_u16(block, CURSOR, aligned.wrapping_add(kind.size));
    let at = aligned as usize + DATA;
    zero_fill(&mut block[at..at + kind.size as usize], kind.size as u32);
    Some(at)
}

/// `0x141946ac0`.
pub fn append_kind_1(block: &mut [u8]) -> Option<usize> {
    append(block, KIND_1)
}

/// `0x141946b40`.
pub fn append_kind_2(block: &mut [u8]) -> Option<usize> {
    append(block, KIND_2)
}

/// `0x141946bc0`.
pub fn append_kind_5(block: &mut [u8]) -> Option<usize> {
    append(block, KIND_5)
}

/// `0x141946c40`.
pub fn append_kind_4(block: &mut [u8]) -> Option<usize> {
    append(block, KIND_4)
}

#[cfg(test)]
mod tests {
    use super::{
        append, append_kind_1, append_kind_2, COUNT, CURSOR, DATA, ENTRIES, KIND_1, KIND_2,
        MAX_ENTRIES, WINDOW,
    };

    /// A 0x900-byte arena, every byte 0xAA so a zero-fill is visible.
    fn arena() -> Vec<u8> {
        let mut block = vec![0xAAu8; 0x900];
        block[COUNT..COUNT + 2].copy_from_slice(&0u16.to_le_bytes());
        block[CURSOR..CURSOR + 2].copy_from_slice(&0u16.to_le_bytes());
        block
    }

    fn entry(block: &[u8], i: usize) -> (u16, u16) {
        let at = ENTRIES + i * 4;
        (
            u16::from_le_bytes(block[at..at + 2].try_into().unwrap()),
            u16::from_le_bytes(block[at + 2..at + 4].try_into().unwrap()),
        )
    }

    #[test]
    fn the_first_record_aligns_the_cursor_and_zeroes_its_bytes() {
        let mut block = arena();
        assert_eq!(append_kind_1(&mut block), Some(DATA));
        assert_eq!(entry(&block, 0), (KIND_1.tag, 0));
        assert_eq!(block[COUNT], 1);
        assert_eq!(
            u16::from_le_bytes(block[CURSOR..CURSOR + 2].try_into().unwrap()),
            0x30
        );
        // the record is zeroed, and the byte after it is not
        assert!(block[DATA..DATA + 0x30].iter().all(|&b| b == 0));
        assert_eq!(block[DATA + 0x30], 0xAA);
    }

    #[test]
    fn the_second_record_is_aligned_up() {
        let mut block = arena();
        // a cursor of 1 aligns to 0x10 for the 16-byte kind
        block[CURSOR..CURSOR + 2].copy_from_slice(&1u16.to_le_bytes());
        assert_eq!(append_kind_1(&mut block), Some(DATA + 0x10));
        assert_eq!(entry(&block, 0), (KIND_1.tag, 0x10));
        // and a 4-byte kind aligns 1 up to 4
        let mut block = arena();
        block[CURSOR..CURSOR + 2].copy_from_slice(&1u16.to_le_bytes());
        assert_eq!(append_kind_2(&mut block), Some(DATA + 4));
        assert_eq!(entry(&block, 0), (KIND_2.tag, 4));
    }

    #[test]
    fn a_full_table_returns_none() {
        let mut block = arena();
        block[COUNT..COUNT + 2].copy_from_slice(&MAX_ENTRIES.to_le_bytes());
        assert_eq!(append_kind_1(&mut block), None);
        // and nothing was written
        assert_eq!(block[COUNT..COUNT + 2], MAX_ENTRIES.to_le_bytes());
    }

    #[test]
    fn a_record_past_the_window_returns_none() {
        // 0x800 - 0x30 is the last aligned value a 0x30 record can start at
        let mut block = arena();
        block[CURSOR..CURSOR + 2].copy_from_slice(&(WINDOW as u16 - 0x30).to_le_bytes());
        assert_eq!(append_kind_1(&mut block), Some(DATA + 0x800 - 0x30));
        let mut block = arena();
        block[CURSOR..CURSOR + 2].copy_from_slice(&(WINDOW as u16 - 0x20).to_le_bytes());
        assert_eq!(append_kind_1(&mut block), None);
    }

    #[test]
    fn the_alignment_is_sixteen_bit() {
        // 0x1000 is only reachable in 16 bits: 0xfffe + 3 wraps to 1, masks to 0
        let mut block = arena();
        block[CURSOR..CURSOR + 2].copy_from_slice(&0xfffeu16.to_le_bytes());
        assert_eq!(append_kind_2(&mut block), Some(DATA));
        // 0xfff0 + 0xf + 1 wraps to 0 as well
        let mut block = arena();
        block[CURSOR..CURSOR + 2].copy_from_slice(&0xfff1u16.to_le_bytes());
        assert_eq!(append_kind_1(&mut block), Some(DATA));
    }

    #[test]
    fn every_kind_reports_its_own_size() {
        for (kind, size) in [
            (super::KIND_1, 0x30u16),
            (super::KIND_2, 1),
            (super::KIND_5, 0x20),
            (super::KIND_4, 1),
        ] {
            let mut block = arena();
            let at = append(&mut block, kind).unwrap();
            assert_eq!(
                u16::from_le_bytes(block[CURSOR..CURSOR + 2].try_into().unwrap()),
                size
            );
            assert!(block[at..at + size as usize].iter().all(|&b| b == 0));
            assert_eq!(block[at + size as usize], 0xAA);
        }
    }
}
