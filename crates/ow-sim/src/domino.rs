//! The node-type registry's visited-marking walk, read at `0x141c57ba0`.
//!
//! The registry (`NodeTypeRegistryLookup`, `0x141c57970`) allocates a bit
//! array and hands it to this leaf, which marks the node types it visits and
//! walks their children. The body is short and the order of its tests is the
//! contract:
//!
//! ```text
//! void mark(bits, nodes, index):
//!     word = bits[index >> 5]                 # a u32 per 32 node types
//!     if (word >> (index & 0x1f)) & 1:         # already marked
//!         return
//!     bits[index >> 5] = word | (1 << (index & 0x1f))
//!     node = nodes[index]                     # a 0x18-byte record
//!     for i in 0..node.count:
//!         mark(bits, nodes, node.data[i])      # the child index is a BYTE
//! ```
//!
//! Two details the shape explains and a decompiler would not:
//!
//! 1. The **child index is a byte** (`movzx r8d, byte ptr [rax + rdi]`), so
//!    the walk can only reach the first 256 node types.
//! 2. The child is read from the record's own data pointer, and that pointer
//!    is an **absolute** address, so the port is given the blob's base and
//!    subtracts it - the same translation one step earlier than the
//!    client's dereference.
//!
//! The recursion is the client's: the leaf calls itself, and the visited bit
//! is what stops a cycle.

/// The node record's stride: `lea rcx, [rax + rax*2]` then `rcx * 8`.
pub const NODE_STRIDE: usize = 0x18;
/// The record's data pointer: the bytes the child indices are read from.
pub const NODE_DATA: usize = 0x00;
/// The record's child count.
pub const NODE_COUNT: usize = 0x08;
/// Bits per word in the visited array.
pub const BITS_PER_WORD: u32 = 32;

/// `0x141c57ba0`: mark `index` as visited and walk its children.
///
/// `bits` is the visited array (a u32 per [`BITS_PER_WORD`] node types),
/// `blob` holds the node records at offset 0 and the child-index bytes
/// behind them, and `base` is the guest address `blob` starts at - the
/// records' data pointers are absolute, so the port translates them the way
/// the client's dereference does.
pub fn mark_visited(bits: &mut [u8], blob: &[u8], index: u32, base: u64) {
    // `0x141c57bb1`: the word index, and `0x141c57bc5`: the bit in it.
    let word_index = index >> 5;
    let bit = index & 0x1f;
    let at = word_index as usize * 4;
    let mut word = u32::from_le_bytes(bits[at..at + 4].try_into().unwrap());
    // `0x141c57bc8`: the test is the bit itself, and a marked node stops the
    // walk - which is what stops a cycle.
    if (word >> bit) & 1 != 0 {
        return;
    }
    // `0x141c57bce`: `bts edx, ecx`.
    word |= 1 << bit;
    bits[at..at + 4].copy_from_slice(&word.to_le_bytes());
    // `0x141c57be3`: the record is `3 * index * 8` bytes in.
    let record = &blob[index as usize * NODE_STRIDE..];
    let data = u64::from_le_bytes(record[NODE_DATA..NODE_DATA + 8].try_into().unwrap());
    let count = u32::from_le_bytes(record[NODE_COUNT..NODE_COUNT + 4].try_into().unwrap());
    // `0x141c57c00`: the child's index is a byte of the record's own data.
    let children = &blob[(data - base) as usize..];
    for slot in 0..count as usize {
        let child = u32::from(children[slot]);
        mark_visited(bits, blob, child, base);
    }
}
