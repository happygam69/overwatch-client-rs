//! The descriptor field visitor, read from `Overwatch.exe`.
//!
//! `0x1421cdfd0`, 179 bytes, one call site for every class the runtime
//! registers, so it is the traversal every descriptor-based object goes
//! through. The walk:
//!
//! ```text
//! visit_fields(desc, object):
//!     if desc[0x20] != 0:                    ; the parent chain
//!         visit_fields(desc[0x20], object)    ; same object base, walked first
//!     count = desc[0x98]                      ; re-read every step
//!     if count == 0: return
//!     if desc[0x28] == 0: return              ; the table pointer
//!     i = 0
//!     do:
//!         e      = desc[0x28] + i * 0x38      ; base re-read every step
//!         offset = u32 e[0x08]                ; zero-extended
//!         type   = qword e[0x10]
//!         [[type] + 0x48](type, object + offset)
//!         i += 1
//!     while i < desc[0x98]
//! ```
//!
//! Three details the shape explains and a decompiler would not:
//!
//! 1. **The parent chain is walked before the descriptor's own table**, with
//!    the caller's object base unchanged: the recursion at `0x1421cdfe9`
//!    passes `rcx = [rcx+0x20]` and leaves `rdx` alone.
//! 2. **Count and table are re-read on every step** (`cmp ecx,[rdx+0x98]` and
//!    `add rax,[rdx+0x28]`), so a visit slot that edits the descriptor is
//!    followed by the next step. Neither is hoisted.
//! 3. The `[desc+0x20]` continuation *inside* the loop (the block at
//!    `0x1421ce051`) is **dead**: it is guarded by `cmp byte [rsp+0x2c], bl`
//!    where `[rsp+0x2c]` is stored as `0` at `0x1421cdff3` and never written
//!    again, and `bl` is the low byte of the `xor ebx,ebx` at `0x1421ce012`.
//!    The comparison is `0 == 0`, so the jump always leaves. The only live
//!    parent walk is the recursive call at the top.
//!
//! The visit call is a **virtual slot** (`mov rax,[rcx]; call [rax+0x48]`).
//! The client cannot tell what runs there, and neither can this port: the
//! slot is supplied by the caller as [`Visit`], which is the whole of the
//! dispatch contract. Slot `0x48` is the caller's business, exactly as it is
//! the vtable's in the client.
//!
//! No null check guards the type pointer in the client: it dereferences
//! `[type]` unconditionally. The port does not invent one either.

/// Bytes per field entry.
pub const FIELD_STRIDE: usize = 0x38;
/// The descriptor's parent-chain link.
pub const PARENT: usize = 0x20;
/// The descriptor's field-table pointer.
pub const TABLE: usize = 0x28;
/// The descriptor's field count.
pub const COUNT: usize = 0x98;

/// The object offset at `+0x08` and the field type at `+0x10` of one entry.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct FieldEntry {
    /// Added to the object base as an unsigned 32-bit value.
    pub offset: u32,
    /// The field type's object pointer; its vtable slot `0x48` is called.
    pub type_ptr: u64,
}

/// Reads one `0x38`-byte entry at `index` from the table bytes.
///
/// `None` when the bytes do not reach that far: the client would fault, and a
/// fixture that cannot express the entry is better off stopping.
#[must_use]
pub fn entry(table: &[u8], index: u32) -> Option<FieldEntry> {
    let at = (index as usize).checked_mul(FIELD_STRIDE)?;
    let end = at.checked_add(FIELD_STRIDE)?;
    let bytes = table.get(at..end)?;
    Some(FieldEntry {
        offset: u32::from_le_bytes(bytes[0x08..0x0c].try_into().ok()?),
        type_ptr: u64::from_le_bytes(bytes[0x10..0x18].try_into().ok()?),
    })
}

/// The descriptor's parent link at `+0x20`, `0` when absent.
#[must_use]
pub fn parent_ptr(desc: &[u8]) -> u64 {
    desc.get(PARENT..PARENT + 8)
        .map_or(0, |b| u64::from_le_bytes(b.try_into().unwrap_or([0; 8])))
}

/// The descriptor's field-table pointer at `+0x28`, `0` when absent.
#[must_use]
pub fn table_ptr(desc: &[u8]) -> u64 {
    desc.get(TABLE..TABLE + 8)
        .map_or(0, |b| u64::from_le_bytes(b.try_into().unwrap_or([0; 8])))
}

/// The descriptor's field count at `+0x98`, `0` when absent.
#[must_use]
pub fn count(desc: &[u8]) -> u32 {
    desc.get(COUNT..COUNT + 4)
        .map_or(0, |b| u32::from_le_bytes(b.try_into().unwrap_or([0; 4])))
}

/// The visit slot: `[[type_ptr] + 0x48](type_ptr, field_ptr)`.
///
/// Called once per field entry with the field type object and the object base
/// plus the entry's offset. Whatever the slot does with them is the slot's,
/// not the walk's.
pub type Visit<'v> = &'v mut dyn FnMut(u64, u64);

/// Walks `desc` (its parent chain first, then its own table), calling
/// [`Visit`] for every field entry.
///
/// `resolve` maps a descriptor or table pointer to its bytes, standing in for
/// the guest memory the client dereferences. A pointer `resolve` does not
/// know stops the walk there: the client would fault, and a port that kept
/// walking would invent fields.
pub fn visit_fields(
    desc: &[u8],
    object: u64,
    resolve: &dyn Fn(u64) -> Option<Vec<u8>>,
    visit: Visit<'_>,
) {
    let parent = parent_ptr(desc);
    if parent != 0 {
        if let Some(parent_bytes) = resolve(parent) {
            visit_fields(&parent_bytes, object, resolve, visit);
        }
    }

    // Read once for the two early exits only; the loop re-reads both.
    if count(desc) == 0 || table_ptr(desc) == 0 {
        return;
    }

    let mut index: u32 = 0;
    loop {
        // `mov rax,[rdx+0x28]`, re-read, so a slot that moved the base sends
        // the next step to wherever it now points.
        let Some(bytes) = resolve(table_ptr(desc)) else {
            return;
        };
        let Some(field) = entry(&bytes, index) else {
            return;
        };
        visit(field.type_ptr, object.wrapping_add(u64::from(field.offset)));

        index = index.wrapping_add(1);
        // `cmp ecx,[rdx+0x98] / jae`: the count is the descriptor's, re-read.
        if index >= count(desc) {
            return;
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use std::collections::HashMap;

    fn descriptor(parent: Option<u64>, table: u64, count: u32) -> Vec<u8> {
        let mut d = vec![0u8; COUNT + 4];
        if let Some(p) = parent {
            d[PARENT..PARENT + 8].copy_from_slice(&p.to_le_bytes());
        }
        d[TABLE..TABLE + 8].copy_from_slice(&table.to_le_bytes());
        d[COUNT..COUNT + 4].copy_from_slice(&count.to_le_bytes());
        d
    }

    fn table(entries: &[(u32, u64)]) -> Vec<u8> {
        let mut t = vec![0u8; entries.len().max(1) * FIELD_STRIDE];
        for (i, (off, ty)) in entries.iter().enumerate() {
            let at = i * FIELD_STRIDE;
            t[at + 0x08..at + 0x0c].copy_from_slice(&off.to_le_bytes());
            t[at + 0x10..at + 0x18].copy_from_slice(&ty.to_le_bytes());
        }
        t
    }

    /// A resolver that owns its pointer to bytes map.
    fn memory(pairs: Vec<(u64, Vec<u8>)>) -> impl Fn(u64) -> Option<Vec<u8>> {
        let map: HashMap<u64, Vec<u8>> = pairs.into_iter().collect();
        move |p| map.get(&p).cloned()
    }

    fn seen(desc: &[u8], object: u64, resolve: &dyn Fn(u64) -> Option<Vec<u8>>) -> Vec<(u64, u64)> {
        let mut out = Vec::new();
        visit_fields(desc, object, resolve, &mut |ty, f| out.push((ty, f)));
        out
    }

    #[test]
    fn walks_own_table_in_index_order() {
        let mem = memory(vec![(
            0x1000,
            table(&[(0x10, 0xAA), (0x20, 0xBB), (0x30, 0xCC)]),
        )]);
        let d = descriptor(None, 0x1000, 3);
        assert_eq!(
            seen(&d, 0x5000, &mem),
            vec![(0xAA, 0x5010), (0xBB, 0x5020), (0xCC, 0x5030)],
            "entries in order, offset added to the object base"
        );
    }

    #[test]
    fn parent_chain_is_walked_first_with_the_same_base() {
        let mem = memory(vec![
            (0x1000, table(&[(0x08, 0x22)])),
            (0x2000, table(&[(0x04, 0x11)])),
            (0x9000, descriptor(None, 0x2000, 1)),
        ]);
        let child = descriptor(Some(0x9000), 0x1000, 1);
        assert_eq!(
            seen(&child, 0x4000, &mem),
            vec![(0x11, 0x4004), (0x22, 0x4008)],
            "the parent's fields come first, both against the caller's base"
        );
    }

    #[test]
    fn zero_count_and_null_table_return_after_the_parent_walk() {
        let mem = memory(vec![
            (0x1000, table(&[(0x08, 0x22)])),
            (0x9000, descriptor(None, 0x1000, 1)),
        ]);
        for (t, c) in [(0u64, 0u32), (0x1000, 0), (0xdead, 0)] {
            let d = descriptor(Some(0x9000), t, c);
            assert_eq!(
                seen(&d, 0, &mem).len(),
                1,
                "only the parent's: t={t:#x} c={c}"
            );
        }
    }

    #[test]
    fn the_offset_is_unsigned_32_bit() {
        let mem = memory(vec![(0x1000, table(&[(0xFFFF_FFFF, 0xAA)]))]);
        let d = descriptor(None, 0x1000, 1);
        assert_eq!(
            seen(&d, 0x1000_0000_0000_0002, &mem),
            vec![(0xAA, 0x1000_0001_0000_0001)],
            "zero-extended and wrapping"
        );
    }

    #[test]
    fn a_short_table_stops_the_walk() {
        // count claims 3, the table holds 1 entry and then memory ends.
        let mem = memory(vec![(0x1000, table(&[(0x01, 0xA1)]))]);
        let d = descriptor(None, 0x1000, 3);
        assert_eq!(seen(&d, 0, &mem), vec![(0xA1, 1)], "one entry present");
    }

    #[test]
    fn an_unknown_pointer_stops_the_walk() {
        let mem = memory(vec![]);
        let d = descriptor(None, 0x7777, 2);
        assert_eq!(
            seen(&d, 0, &mem),
            vec![],
            "the client would fault; the port stops"
        );

        let mem = memory(vec![(0x9000, descriptor(None, 0x1000, 1))]);
        let d = descriptor(Some(0x9000), 0x7777, 2);
        assert_eq!(
            seen(&d, 0, &mem),
            vec![],
            "the parent's table 0x1000 is unknown too"
        );
    }

    #[test]
    fn entry_reads_the_documented_fields_of_the_stride() {
        let t = table(&[(0x1122_3344, 0x5566_7788_99AA_BBCC)]);
        assert_eq!(t.len(), FIELD_STRIDE, "one entry is 0x38 bytes");
        assert_eq!(
            entry(&t, 0),
            Some(FieldEntry {
                offset: 0x1122_3344,
                type_ptr: 0x5566_7788_99AA_BBCC
            })
        );
        assert_eq!(entry(&t, 1), None, "past the end");
    }

    #[test]
    fn header_reads_tolerate_short_buffers() {
        assert_eq!(parent_ptr(&[]), 0);
        assert_eq!(table_ptr(&[0; 4]), 0);
        assert_eq!(count(&[0; 4]), 0);
    }

    #[test]
    fn a_three_deep_chain_walks_outer_most_first() {
        let mem = memory(vec![
            (0x10, table(&[(0x0, 0x1), (0x4, 0x2), (0x8, 0x3)])),
            (0x20, table(&[(0x10, 0x4), (0x14, 0x5), (0x18, 0x6)])),
            (0x3000, descriptor(Some(0x4000), 0x20, 3)),
            (0x4000, descriptor(None, 0x10, 3)),
        ]);
        let child = descriptor(Some(0x3000), 0x10, 3);
        assert_eq!(
            seen(&child, 0x100, &mem),
            vec![
                (0x1, 0x100),
                (0x2, 0x104),
                (0x3, 0x108),
                (0x4, 0x110),
                (0x5, 0x114),
                (0x6, 0x118),
                (0x1, 0x100),
                (0x2, 0x104),
                (0x3, 0x108),
            ],
            "grandparent, then parent, then own, each in index order"
        );
    }
}
