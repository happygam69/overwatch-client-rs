//! The generational handle manager — the third handle-table construct, read
//! in pass 40.
//!
//! The client keeps three handle tables: the pass-28 0xfff-bucket table
//! behind [`crate::codec::FRAME_HANDLE`], the pass-38 lease, and this one —
//! a **0x2000-slot generational table** built by `0x1407dd9c0` inside a
//! `0x1738`-byte object (magic 2, `0x80000008`-cap containers):
//!
//! * each slot is `0x10` bytes: `{ptr, u16 gen, next-free}`;
//! * the free list is LIFO, with its two recorded fields at `+0x1714` and
//!   `+0x1718` (the port reads them as head and count — which of the two
//!   dwords is which is not spelled out in the record);
//! * the write lock is a `0x400`-sentinel at `+0x16f8`;
//! * mint is `0x1407dd910`, release is `0x1407dda70`;
//! * the row allocators `0x1407dd490`/`0x1407dd5b0` build rows of types
//!   4 and 5, and `0x1407dd760` registers type 6 — the release path's
//!   "current-slot promotion preferring type 4" belongs to those types and
//!   is not modelled here.
//!
//! ## The mint formula
//!
//! ```text
//! handle = ((idx*8 | gen_hi) << 0x10) | gen
//! ```
//!
//! The record names three operands: the slot index, the slot's `u16 gen`,
//! and `gen_hi` — a bit above the stored generation. The port takes
//! `gen_hi` as the 17th bit of a wider generation counter (the stored `u16`
//! is its low half), which is the only reading that keeps every operand in
//! the formula distinct; the record does not spell out its provenance, so
//! [`mint`] takes the operands exactly as the formula names them and
//! [`GenerationalTable::mint`] supplies `gen_hi` from its own wider
//! counter.
//!
//! ## Occupancy and the generation
//!
//! The client's row carries the leased pointer beside the generation, so
//! occupancy is the pointer itself: a leased slot holds `Some(ptr)`, a free
//! slot holds `None`. The generation bumps on every mint — the mint formula
//! folds it, so a re-minted slot answers a different handle and a stale
//! (already released and re-leased) handle fails the gen compare on lookup
//! and release. A double release is a no-op (`ptr.take()` answers `None`
//! the second time), never a second push onto the free list — which kills
//! the tail hole a `next_free`-only scheme had, where the tail sentinel could
//! not tell a leased slot from the free list's tail.

/// The table's slot count (`0x1407dd9c0`).
pub const SLOTS: usize = 0x2000;
/// Each slot row is `0x10` bytes: `{ptr, u16 gen, next-free}`.
pub const SLOT_SIZE: usize = 0x10;
/// The whole object is `0x1738` bytes.
pub const OBJECT_SIZE: usize = 0x1738;
/// The free list's two recorded fields live here.
pub const FREE_LIST: usize = 0x1714;
/// The write lock is a `0x400`-sentinel at this offset.
pub const WRITE_LOCK: usize = 0x16f8;
/// The sentinel value the write lock holds while a writer is inside.
pub const WRITE_LOCK_SENTINEL: u32 = 0x400;
/// The object's recorded magic.
pub const MAGIC: u32 = 2;

/// `0x1407dd910`: `((idx*8 | gen_hi) << 0x10) | gen`, with the operands
/// exactly as the record names them.
///
/// The slot index occupies bits `19..` (after `idx*8`), `gen_hi` sits at bit
/// `16`, and the `u16 gen` fills the low half — so a `0x2000`-slot table
/// mints 32-bit handles with room to spare.
#[must_use]
pub const fn mint(idx: u32, gen_hi: u32, gen: u16) -> u32 {
    ((idx.wrapping_mul(8) | gen_hi) << 0x10) | gen as u32
}

/// The operands a minted handle packs, recovered by inverting the formula.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct HandleParts {
    /// The slot the handle leases.
    pub idx: u32,
    /// The 17th bit of the wider generation counter.
    pub gen_hi: u32,
    /// The slot's stored generation.
    pub gen: u16,
}

/// Invert [`mint`]: the slot index, the generation bit and the stored
/// generation out of a minted handle.
#[must_use]
pub const fn unhandle(handle: u32) -> HandleParts {
    let gen = (handle & 0xffff) as u16;
    let high = handle >> 0x10;
    HandleParts {
        idx: high >> 3,
        gen_hi: high & 1,
        gen,
    }
}

/// One slot: `{ptr, u16 gen, next-free}` as the record lays it out.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub struct Slot {
    /// The leased pointer: occupancy itself, `None` when the slot is free.
    pub ptr: Option<u64>,
    /// The slot's generation, bumped on every mint.
    pub gen: u16,
    /// The next free slot on the LIFO list, or `None` at the tail. The
    /// record does not give the field's width; `u16` covers `0x2000` slots.
    pub next_free: Option<u16>,
}

/// The table: `SLOTS` slots over a LIFO free list, minting per
/// `0x1407dd910`.
///
/// Construction is not read beyond the layout, so the table starts with
/// every slot free and generation zero, in slot order — the first mint
/// takes slot 0, the second slot 1, and a released slot is retaken first
/// (LIFO). The wider generation counter that supplies `gen_hi` starts at
/// zero and does not advance; the per-slot `u16` gen is what bumps, on
/// every mint of its slot.
#[derive(Debug)]
pub struct GenerationalTable {
    slots: Vec<Slot>,
    free_head: Option<u16>,
    free_count: u32,
    generation: u32,
}

impl Default for GenerationalTable {
    fn default() -> Self {
        Self::new()
    }
}

impl GenerationalTable {
    /// A full table with every slot free.
    #[must_use]
    pub fn new() -> Self {
        // The initial free list is the port's: slot order. The record gives
        // the LIFO discipline, not the constructor's list order.
        let mut slots = vec![Slot::default(); SLOTS];
        for (i, slot) in slots.iter_mut().enumerate() {
            slot.next_free = if i + 1 < SLOTS {
                Some((i + 1) as u16)
            } else {
                None
            };
        }
        let head = (SLOTS > 0).then_some(0u16);
        GenerationalTable {
            slots,
            free_head: head,
            free_count: SLOTS as u32,
            generation: 0,
        }
    }

    /// The number of free slots.
    #[must_use]
    pub fn free_count(&self) -> u32 {
        self.free_count
    }

    /// Lease a slot for `ptr` and mint its handle (`0x1407dd910`).
    ///
    /// `None` when the table is full — the client grows through its
    /// allocator there, which this port does not model. The slot's
    /// generation bumps first and the minted handle carries the new value,
    /// so every previously minted handle for the slot is stale from here on.
    pub fn mint(&mut self, ptr: u64) -> Option<u32> {
        let head = self.free_head?;
        let next = self.slots[head as usize].next_free;
        let gen = self.slots[head as usize].gen.wrapping_add(1);
        let slot = &mut self.slots[head as usize];
        slot.gen = gen;
        slot.ptr = Some(ptr);
        slot.next_free = None;
        self.free_head = next;
        self.free_count -= 1;
        let handle = mint(head as u32, self.generation >> 16 & 1, gen);
        Some(handle)
    }

    /// Return a handle's slot to the free list (`0x1407dda70`'s LIFO push).
    ///
    /// A stale handle — one whose generation does not match the slot's — is
    /// refused. A double release is a no-op: occupancy is the pointer
    /// (`ptr.take().is_some()`), so the freed slot is not pushed twice and
    /// the free list cannot be corrupted into minting one slot twice.
    pub fn release(&mut self, handle: u32) -> Result<(), ReleaseError> {
        let parts = unhandle(handle);
        let Some(slot) = self.slots.get_mut(parts.idx as usize) else {
            return Err(ReleaseError::OutOfRange);
        };
        if slot.gen != parts.gen {
            return Err(ReleaseError::Stale);
        }
        if slot.ptr.take().is_some() {
            slot.next_free = self.free_head;
            self.free_head = Some(parts.idx as u16);
            self.free_count += 1;
        }
        Ok(())
    }

    /// Look a handle's slot up: the pointer it leases, when the handle is
    /// current — occupancy is the pointer and the generation must match.
    #[must_use]
    pub fn get(&self, handle: u32) -> Option<u64> {
        let parts = unhandle(handle);
        let slot = self.slots.get(parts.idx as usize)?;
        if slot.gen != parts.gen {
            return None;
        }
        slot.ptr
    }
}

/// Why a release refused.
#[derive(Debug, PartialEq, Eq)]
pub enum ReleaseError {
    /// The handle's slot index is past the table. The mint formula's index
    /// field is 13 bits, so a 0x2000-slot table cannot mint one — this is a
    /// guard, not a state the client reaches.
    OutOfRange,
    /// The handle's generation does not match the slot's: the handle names
    /// a lease that is no longer current.
    Stale,
}

#[cfg(test)]
mod tests {
    use super::{
        mint, unhandle, GenerationalTable, ReleaseError, Slot, SLOTS, WRITE_LOCK_SENTINEL,
    };

    #[test]
    fn the_mint_formula_places_each_operand_where_the_record_puts_it() {
        // idx in bits 19.., gen_hi at bit 16, gen in the low half.
        let h = mint(0x123, 1, 0xbeef);
        assert_eq!(h, (((0x123 * 8) | 1) << 0x10) | 0xbeef);
        let parts = unhandle(h);
        assert_eq!(parts.idx, 0x123);
        assert_eq!(parts.gen_hi, 1);
        assert_eq!(parts.gen, 0xbeef);
        // gen_hi zero keeps the handle's high half an exact idx*8.
        assert_eq!(unhandle(mint(0x1fff, 0, 0)).idx, 0x1fff);
    }

    #[test]
    fn the_widest_slot_index_fits_the_recorded_table() {
        // 0x2000 slots need 13 index bits; after `idx*8` and `gen_hi` the
        // handle still fits in 32 bits.
        let h = mint(SLOTS as u32 - 1, 1, 0xffff);
        assert_eq!(h >> 0x10, ((SLOTS as u32 - 1) * 8) | 1);
    }

    #[test]
    fn a_fresh_table_mints_in_slot_order_and_releases_lifo() {
        let mut t = GenerationalTable::new();
        assert_eq!(t.free_count(), SLOTS as u32);
        let a = t.mint(0xaaaa).expect("the table is not full");
        let b = t.mint(0xbbbb).expect("the table is not full");
        assert_eq!(unhandle(a).idx, 0, "the first mint takes slot 0");
        assert_eq!(unhandle(b).idx, 1, "the second takes slot 1");
        assert_eq!(t.get(a), Some(0xaaaa));
        assert_eq!(t.get(b), Some(0xbbbb));
        // Release b, then mint again: LIFO retakes b's slot.
        t.release(b).expect("the handle is current");
        assert_eq!(t.get(b), None, "a released slot leases nothing");
        let c = t.mint(0xcccc).expect("the released slot is free");
        assert_eq!(unhandle(c).idx, unhandle(b).idx);
        assert_eq!(t.get(c), Some(0xcccc));
    }

    #[test]
    fn a_stale_generation_is_refused_not_wrapped() {
        let mut t = GenerationalTable::new();
        let a = t.mint(0x1234).expect("the table is not full");
        // a never-minted generation is stale by construction
        let stale = a & !0xffff;
        assert_eq!(t.release(stale), Err(ReleaseError::Stale));
        assert_eq!(t.get(stale), None);
        // The formula's index field is 13 bits wide, so a 0x2000-slot table
        // is exactly the largest table whose handles can name every slot —
        // and no handle can name a slot past it. The out-of-range guard is
        // therefore a guard, not a state the client reaches.
        for idx in [0u32, 1, 0x1fff] {
            let h = super::mint(idx, 1, 0xffff);
            assert!(unhandle(h).idx < SLOTS as u32);
        }
    }

    #[test]
    fn a_double_release_is_a_no_op_and_no_slot_is_minted_twice() {
        let mut t = GenerationalTable::new();
        let a = t.mint(0xaaaa).expect("the table is not full");
        t.release(a).expect("the handle is current");
        // the second release finds the slot already free: no-op, no second
        // push onto the free list
        t.release(a).expect("a double release is a no-op");
        assert_eq!(
            t.free_count(),
            SLOTS as u32,
            "the released slot counts once"
        );
        // the slot is minted once: the next mint takes it, the one after
        // takes a fresh slot, and the stale first handle is rejected
        let b = t.mint(0xbbbb).expect("the released slot is free");
        let c = t.mint(0xcccc).expect("slot 1 is free");
        assert_eq!(unhandle(b).idx, unhandle(a).idx);
        assert_eq!(unhandle(c).idx, unhandle(a).idx + 1);
        assert_eq!(t.get(b), Some(0xbbbb));
        assert_eq!(t.get(a), None, "the stale handle leases nothing");
        assert_eq!(t.release(a), Err(ReleaseError::Stale));
    }

    #[test]
    fn the_table_exhausts_instead_of_growing() {
        // The client grows through its allocator when the list is empty;
        // this port refuses, which the module docs state.
        let mut t = GenerationalTable::new();
        let mut first = None;
        for i in 0..SLOTS {
            let h = t.mint(i as u64).expect("slot {i} mints");
            if i == 0 {
                first = Some(h);
            }
        }
        assert_eq!(t.free_count(), 0);
        assert!(t.mint(1).is_none(), "a full table mints nothing");
        t.release(first.expect("slot 0 was minted"))
            .expect("the handle is current");
        assert!(t.mint(1).is_some(), "the released slot is retaken");
    }

    #[test]
    fn the_recorded_layout_constants_stay_put() {
        // The object is one slot array plus the free-list pair and the lock
        // sentinel; the arithmetic must not drift from the record.
        assert_eq!(super::OBJECT_SIZE, 0x1738);
        assert_eq!(super::SLOT_SIZE, 0x10);
        assert_eq!(super::FREE_LIST, 0x1714);
        assert_eq!(super::WRITE_LOCK, 0x16f8);
        assert_eq!(WRITE_LOCK_SENTINEL, 0x400);
        assert_eq!(super::MAGIC, 2);
        // The default slot matches the row layout: free, generation zero.
        assert_eq!(
            Slot::default(),
            Slot {
                ptr: None,
                gen: 0,
                next_free: None
            }
        );
    }
}
