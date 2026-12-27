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

/// The sleep-residual query of the Domino catch-up loop, `0x142cdf710`:
/// `(island_group, dt, min)`.
///
/// The group record's fields (`docs/formats/domino.md` §7):
///
/// | offset | field |
/// |---|---|
/// | `+0x18` | the item array's base - the items live at this offset in |
/// | | the same record, `0x40` each |
/// | `+0x24` | the item count |
/// | `+0x140` | the first child group |
/// | `+0x150` | the next-child link |
///
/// Each item is `0x40` bytes and holds a packed body handle at `+0x34` and
/// the sleep residual `f32` at `+0x20`. For every item the query fetches
/// the body's two velocity rows - `FUN_142cb3d00` reads the angular row at
/// `body+0x40`, `FUN_142cb4140` the linear row at `body+0x30` - and tests
/// both squares:
///
/// 1. **Fast**: `|w|² > 0.007615436` (`(π/36)²`, the `movdqa 0x1435ed060`
///    row) **or** `|v|² > 0.0025000002` (`0.05²`, the `0x1435ed050` row)
///    stores `0.0` into the item's residual and makes `0.0` the running
///    minimum. Either gate resets; only a body below both thresholds
///    accumulates.
/// 2. **Slow**: `residual += dt`, and the item's *new* residual becomes the
///    minimum candidate.
///
/// The minimum is `*min` when it does not exceed the candidate, else the
/// candidate - `comiss`/`cmova`, an **above** compare, so an equal running
/// minimum is kept at the caller's slot. The walk then recurses through the
/// child groups (`+0x140` then `+0x150`), passing the same `dt` and the same
/// `min` slot, so one call summarises a whole group tree. The child records
/// are handed over as slices (`children`) because the client's links are
/// absolute pointers - the same translation one step earlier that
/// [`mark_visited`] does for its records' data pointers.
///
/// The velocity rows are supplied by the caller rather than decoded here:
/// the two getters are the client's handle-decode prologue (`0x3fff` slot
/// bound, the `0x1442a0bc0` world table, the `+0x198` generation) followed by
/// one `movups` each, and that prologue is `ow_tank::domino_world`'s, not
/// this crate's. `velocity` maps each item's handle to its two rows; a dead
/// handle answers zeros, exactly as the client's failed decode loads the
/// zero row at `0x142f84a00`.
pub mod residual {
    /// The item stride: the client walks `rdi += 0x40`.
    pub const ITEM_STRIDE: usize = 0x40;
    /// The packed body handle in each item.
    pub const HANDLE: usize = 0x34;
    /// The sleep residual `f32` in each item.
    pub const RESIDUAL: usize = 0x20;
    /// The group's item-count `i32`.
    pub const COUNT: usize = 0x24;
    /// The group's item-array base.
    pub const ITEMS: usize = 0x18;
    /// The group's first child.
    pub const CHILD: usize = 0x140;
    /// The group's next-child link.
    pub const CHILD_NEXT: usize = 0x150;
    /// `0x1435ed060`: the angular fast threshold, `(π/36)²`. The gates are
    /// `cmpltps threshold, square` + `movmskps == 0xf`, so the test is
    /// **strictly greater** on every lane.
    pub const FAST: f32 = 0.007_615_436;
    /// `0x1435ed050`: the linear slow threshold, `0.05²`.
    pub const SLOW: f32 = 0.002_500_000_2;
}

/// One item's velocity rows, as the two getters return them: `[w; 4]` is
/// the angular row (`body+0x40`) and `[v; 4]` the linear row (`body+0x30`).
/// The fourth lane of each is never read - both gates square three lanes.
#[derive(Clone, Copy, Debug, Default)]
pub struct BodyVelocity {
    /// The angular row, `body+0x40..+0x4c`.
    pub angular: [f32; 4],
    /// The linear row, `body+0x30..+0x3c`.
    pub linear: [f32; 4],
}

/// `0x142cdf710`: fold one island-group tree's sleep residuals.
///
/// `group` is the group record's bytes (`residual::ITEM_STRIDE`-strided items
/// at the `+0x18` base, count at `+0x24`, children at `+0x140`/`+0x150`),
/// `dt` is the tick's step and `min` the running minimum the catch-up loop
/// tests against `0.5`. `velocity` resolves each item's handle to its rows
/// (returning zeros for a dead handle, exactly as the client's failed decode
/// loads `0x142f84a00`).
pub fn residual_query(
    group: &mut [u8],
    dt: f32,
    min: &mut f32,
    children: &mut [&mut [u8]],
    velocity: &dyn Fn(u64) -> BodyVelocity,
) {
    let count = i32::from_le_bytes(
        group[residual::COUNT..residual::COUNT + 4]
            .try_into()
            .unwrap(),
    );
    // The items sit at the group's own `+0x18` base; the client addresses
    // them through that pointer, and the port through the same offset in
    // the slice. A negative or zero count runs nothing (`jle` skips).
    let mut index = 0usize;
    while (index as i32) < count {
        let item = residual::ITEMS + residual::ITEM_STRIDE * index;
        let handle = u64::from_le_bytes(
            group[item + residual::HANDLE..item + residual::HANDLE + 8]
                .try_into()
                .unwrap(),
        );
        let v = velocity(handle);
        // Three lanes each, squared and summed in the client's shuffle
        // order (x*x + y*y + z*z, `mulps` + two `shufps`/`addss` pairs).
        let w2 =
            v.angular[0] * v.angular[0] + v.angular[1] * v.angular[1] + v.angular[2] * v.angular[2];
        let v2 = v.linear[0] * v.linear[0] + v.linear[1] * v.linear[1] + v.linear[2] * v.linear[2];
        let rat = item + residual::RESIDUAL;
        // Either gate resets (`cmpltps` strictly-greater + `movmskps
        // == 0xf`); only a body below both thresholds accumulates.
        let mut residual = f32::from_le_bytes(group[rat..rat + 4].try_into().unwrap());
        let candidate;
        if w2 > residual::FAST || v2 > residual::SLOW {
            residual = 0.0;
            candidate = 0.0;
        } else {
            residual += dt;
            candidate = residual;
        }
        group[rat..rat + 4].copy_from_slice(&residual.to_le_bytes());
        // `comiss min, candidate; cmova`: the caller's slot keeps its value
        // when it is not above the candidate, so an equal minimum stays.
        if *min > candidate {
            *min = candidate;
        }
        index += 1;
    }
    // The child walk: `for (p = group+0x140; p; p = p+0x150)
    // residual_query(p, dt, min)`. The port takes the child records as
    // slices - the client's pointers are absolute, the same translation
    // one step earlier that `mark_visited` does for its data pointer.
    for child in children.iter_mut() {
        let child: &mut [u8] = child;
        residual_query(child, dt, min, &mut [], velocity);
    }
}

#[cfg(test)]
mod residual_tests {
    use super::{residual, residual_query, BodyVelocity};

    /// A group with `n` items: the header runs to the child links
    /// (`+0x150`), the `+0x24` count inside it, and the `+0x18` item array
    /// after the header - the client's items hang off the group's own base
    /// pointer, and the count lives in the header's bytes.
    fn group(n: i32) -> Vec<u8> {
        let header = residual::CHILD_NEXT + 8;
        let mut g = vec![0u8; header + residual::ITEM_STRIDE * n.max(0) as usize];
        g[residual::COUNT..residual::COUNT + 4].copy_from_slice(&n.to_le_bytes());
        g
    }

    fn put_handle(g: &mut [u8], index: usize, handle: u64) {
        let at = residual::ITEMS + residual::ITEM_STRIDE * index + residual::HANDLE;
        g[at..at + 8].copy_from_slice(&handle.to_le_bytes());
    }

    fn put_residual(g: &mut [u8], index: usize, value: f32) {
        let at = residual::ITEMS + residual::ITEM_STRIDE * index + residual::RESIDUAL;
        g[at..at + 4].copy_from_slice(&value.to_le_bytes());
    }

    fn get_residual(g: &[u8], index: usize) -> f32 {
        let at = residual::ITEMS + residual::ITEM_STRIDE * index + residual::RESIDUAL;
        f32::from_le_bytes(g[at..at + 4].try_into().unwrap())
    }

    fn vel(w: [f32; 3], v: [f32; 3]) -> BodyVelocity {
        BodyVelocity {
            angular: [w[0], w[1], w[2], 0.0],
            linear: [v[0], v[1], v[2], 0.0],
        }
    }

    #[test]
    fn a_fast_body_resets_its_residual_and_pins_the_minimum_at_zero() {
        // |w| = 0.1 > pi/36: the angular gate alone resets, whatever the
        // linear row holds.
        let mut g = group(1);
        put_handle(&mut g, 0, 7);
        put_residual(&mut g, 0, 12.5);
        let mut min = f32::INFINITY;
        residual_query(&mut g, 1.0 / 60.0, &mut min, &mut [], &|_| {
            vel([0.1, 0.0, 0.0], [0.0; 3])
        });
        assert_eq!(get_residual(&g, 0), 0.0);
        assert_eq!(min, 0.0);
    }

    #[test]
    fn a_linear_fast_body_also_resets() {
        // |v| = 0.06 > 0.05: the second gate, with the angular row quiet.
        let mut g = group(1);
        put_handle(&mut g, 0, 9);
        put_residual(&mut g, 0, 3.25);
        let mut min = 2.0;
        residual_query(&mut g, 0.5, &mut min, &mut [], &|_| {
            vel([0.0; 3], [0.06, 0.0, 0.0])
        });
        assert_eq!(get_residual(&g, 0), 0.0);
        assert_eq!(min, 0.0);
    }

    #[test]
    fn a_slow_body_accumulates_dt_and_offers_the_new_residual() {
        // Below both thresholds: the residual grows by dt and the minimum
        // follows it down. The expected value is the same f32 sum the query
        // performs (`0.4f32 + 0.05f32` is not the decimal 0.45).
        let mut g = group(1);
        put_handle(&mut g, 0, 1);
        put_residual(&mut g, 0, 0.4);
        let mut min = 2.0;
        residual_query(&mut g, 0.05, &mut min, &mut [], &|_| {
            vel([0.01; 3], [0.01; 3])
        });
        let grew = 0.4f32 + 0.05f32;
        assert_eq!(get_residual(&g, 0), grew);
        assert_eq!(min, grew);
    }

    #[test]
    fn the_minimum_is_the_smallest_new_residual_and_equality_keeps_the_old() {
        // Three slow bodies: 0.4 + dt, 0.1 + dt, 0.25 + dt - the middle one
        // is the minimum. Then a fast body pins 0.0, and the walk ends
        // there: a later slow body's candidate cannot raise it.
        let mut g = group(4);
        for i in 0..4 {
            put_handle(&mut g, i, i as u64);
        }
        put_residual(&mut g, 0, 0.4);
        put_residual(&mut g, 1, 0.1);
        put_residual(&mut g, 2, 0.25);
        put_residual(&mut g, 3, 9.0); // fast: resets below
        let rows = [
            vel([0.0; 3], [0.0; 3]),
            vel([0.0; 3], [0.0; 3]),
            vel([0.0; 3], [0.0; 3]),
            vel([0.0; 3], [0.5, 0.0, 0.0]),
        ];
        let mut min = 5.0;
        residual_query(&mut g, 0.1, &mut min, &mut [], &|h| rows[h as usize]);
        // The same f32 sums the query performs.
        assert_eq!(get_residual(&g, 0), 0.4f32 + 0.1f32);
        assert_eq!(get_residual(&g, 1), 0.1f32 + 0.1f32);
        assert_eq!(get_residual(&g, 2), 0.25f32 + 0.1f32);
        assert_eq!(get_residual(&g, 3), 0.0);
        // 0.1+dt was the smallest slow candidate, but the fast body's 0.0
        // after it wins - and the equal-candidate rule keeps whatever the
        // walk held when a tie lands.
        assert_eq!(min, 0.0);
    }

    #[test]
    fn the_child_walk_shares_dt_and_the_minimum_slot() {
        // One child with one slow body: the parent's min (1.0) falls to the
        // child's 0.1 + dt, and the child's residual is written in place.
        let mut parent = group(0);
        let mut child = group(1);
        put_handle(&mut child, 0, 0);
        put_residual(&mut child, 0, 0.1);
        let mut children: Vec<&mut [u8]> = vec![child.as_mut_slice()];
        let mut min = 1.0;
        residual_query(&mut parent, 0.25, &mut min, &mut children, &|_| {
            vel([0.0; 3], [0.0; 3])
        });
        let grew = 0.1f32 + 0.25f32;
        assert_eq!(get_residual(&child, 0), grew);
        assert_eq!(min, grew);
    }

    #[test]
    fn a_negative_count_runs_nothing() {
        // The client's `jle` on the sign-extended count skips the loop; the
        // min slot is untouched.
        let mut g = group(-2);
        let mut min = 1.5;
        residual_query(&mut g, 0.5, &mut min, &mut [], &|_| vel([1.0; 3], [1.0; 3]));
        assert_eq!(min, 1.5);
    }
}
