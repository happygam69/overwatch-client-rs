//! The scene-node hierarchy walks, read from `Overwatch.exe`.
//!
//! The three leaves here are recursive walks of the node records the client
//! threads through `FUN_141ffe590` (the camera chain scale, `chain.rs`) and its
//! neighbours. They share a **parent link at `+0x298`** and nothing else:
//!
//! | leaf | record | walk |
//! |---|---|---|
//! | `0x140eb05b0` | `+0xe0` vec4 scale, `+0x230` flags | product of the chain, in place |
//! | `0x1405c2ea0` | the same record | the same product, built on the stack |
//! | `0x14203e290` | `+0x2e4`/`+0x2f0`/`+0x2f1`, `+0x248` flags | a predicate over the chain |
//! | `0x141c69090` | `+0x20` mask, `+0x12e` count, `+0x12f` layer, `+0xa8[]` children | OR of `1 << layer`, memoised |
//!
//! The first two read the **same** node as `chain.rs` and differ from it only
//! in the field the walk accumulates (a vec4 rather than the `+0x270` scalar)
//! and in the stop mask (`0x180000000` rather than `0x400000000`). The client
//! tests the link before the flags, so a node with no link never reads them.
//!
//! `block` is the pointee the probe hands over, and every link is read as a
//! **byte offset into it**: the fixture writes the offset and the oracle/`c`
//! wrapper rebase it to a real address, so subtracting the pointee base here is
//! the same arithmetic one translation earlier. A link outside `block` panics
//! rather than returning a made-up result.

/// Byte offset of the link to the parent inside a scale node.
pub const LINK: usize = 0x298;
/// Byte offset of the flags inside a scale node.
pub const SCALE_FLAGS: usize = 0x230;
/// The bits that stop the scale walk.
pub const SCALE_STOP: u64 = 0x1_8000_0000;
/// Byte offset of the vec4 scale inside a scale node.
pub const SCALE_VEC4: usize = 0xe0;

/// Byte offset of the index limit inside a gate node.
pub const GATE_LIMIT: usize = 0x2e4;
/// Byte offset of the divisor's `-1` inside a gate node.
pub const GATE_DIVISOR: usize = 0x2f0;
/// Byte offset of the numerator's constant term inside a gate node.
pub const GATE_OFFSET: usize = 0x2f1;
/// Byte offset of the flags inside a gate node.
pub const GATE_FLAGS: usize = 0x248;
/// The "decided" bit inside the gate flags.
pub const GATE_DECIDED: u16 = 0x4;
/// The "accepted" bit inside the gate flags.
pub const GATE_ACCEPTED: u16 = 0x800;

/// Byte offset of the cached mask inside a layer node.
pub const LAYER_MASK: usize = 0x20;
/// Byte offset of the child count inside a layer node.
pub const LAYER_COUNT: usize = 0x12e;
/// Byte offset of the layer index inside a layer node.
pub const LAYER_BIT: usize = 0x12f;
/// Byte offset of the child pointer array inside a layer node.
pub const LAYER_CHILDREN: usize = 0xa8;

/// Byte offset of the child pointer array inside a tree node.
pub const TREE_CHILDREN: usize = 0x8;
/// Byte offset of the child count inside a tree node.
pub const TREE_COUNT: usize = 0x208;
/// Byte offset of the saved value a node restores itself from.
pub const TREE_SOURCE: usize = 0x26c;
/// Byte offset of the live value a tree walk writes.
pub const TREE_VALUE: usize = 0x270;
/// Byte offset of the flags inside a tree node.
pub const TREE_FLAGS: usize = 0x278;

/// Byte offset of the link to the next sibling.
pub const SIBLING: usize = 0x2a0;
/// Byte offset of the link to the first child.
pub const FIRST_CHILD: usize = 0x2a8;
/// Byte offset of the stored depth, a `u16`.
pub const DEPTH: usize = 0x2e8;

fn bytes(block: &[u8], at: usize, len: usize) -> &[u8] {
    &block[at..at + len]
}

fn u64_at(block: &[u8], at: usize) -> u64 {
    u64::from_le_bytes(bytes(block, at, 8).try_into().unwrap())
}

fn u16_at(block: &[u8], at: usize) -> u16 {
    u16::from_le_bytes(bytes(block, at, 2).try_into().unwrap())
}

fn u32_at(block: &[u8], at: usize) -> u32 {
    u32::from_le_bytes(bytes(block, at, 4).try_into().unwrap())
}

fn f32_at(block: &[u8], at: usize) -> f32 {
    f32::from_le_bytes(bytes(block, at, 4).try_into().unwrap())
}

fn vec4_at(block: &[u8], at: usize) -> [f32; 4] {
    [
        f32_at(block, at),
        f32_at(block, at + 4),
        f32_at(block, at + 8),
        f32_at(block, at + 12),
    ]
}

fn mul4(a: [f32; 4], b: [f32; 4]) -> [f32; 4] {
    [a[0] * b[0], a[1] * b[1], a[2] * b[2], a[3] * b[3]]
}

/// `0x140eb05b0`: the product of a node's `+0xe0` vec4 scale with its chain.
///
/// The client walks the link first - no link, or [`SCALE_STOP`] in the flags,
/// and the node's own scale is the answer - and otherwise recurses **into the
/// caller's destination** and then multiplies this node's scale on the left:
///
/// ```text
/// void scale_accumulate(node, out):
///     if node[0x298] == 0 || node[0x230] & 0x180000000:  out = node[0xe0]
///     else:  scale_accumulate(node[0x298], out); out = node[0xe0] * out
/// ```
///
/// Every path overwrites `out`, so the destination's incoming bytes never reach
/// the result; the client still reads them for the multiply, which is why the
/// unit's destination buffer is compared as well. The client's `rax` on return
/// is whatever the recursion left there - it is not written by the epilogue -
/// so the leaf has no return value at all.
pub fn scale_accumulate(block: &[u8], node: usize) -> [f32; 4] {
    let scale = vec4_at(block, node + SCALE_VEC4);
    let link = u64_at(block, node + LINK);
    if link == 0 || u64_at(block, node + SCALE_FLAGS) & SCALE_STOP != 0 {
        return scale;
    }
    mul4(scale, scale_accumulate(block, link as usize))
}

/// `0x1420b3520`: the scale a subscribed component resolves for its object.
///
/// Four tests, then the chain's own arithmetic:
///
/// ```text
/// if (object[0x138] & 1) == 0:            return (1,0,0,0)   # not subscribed
/// node = holder->[0x298]
/// if node == 0:                           return (1,0,0,0)
/// if node[0x298] == 0 or node[0x230] & 0x180000000:
///                                         return node[0xe0]  # the chain step, inlined
/// return [rsp-accumulator] * node[0xe0]   # mulps, accumulator first
/// ```
///
/// The inlined step is exactly [`scale_accumulate`]'s own body, and the slow
/// path is the client's call to `0x140eb05b0` with the node's own link - so this
/// leaf is the chain product with two pointer hops in front of it: `arg0+0x18`
/// is the object whose `+0x138` bit 0 subscribes the component, and `arg0+0xe0`
/// is the object whose `+0x298` is the chain node.
///
/// The constant `(1,0,0,0)` is the image's `1.0f` at `0x142f7aae4`, loaded with
/// `movss`, which zeroes the rest of the register - so the fallback is not a
/// broadcast of 1.0 but a vector with only lane 0 set. The final multiply is
/// `mulps xmm0, node[0xe0]`, i.e. the accumulator is the **first** operand.
pub fn component_scale(block: &[u8]) -> [f32; 4] {
    /// `arg0+0x18`: the object whose flag subscribes the component.
    const OBJECT: usize = 0x18;
    /// The object's own enable byte.
    const OBJECT_ENABLED: usize = 0x138;
    /// `arg0+0xe0`: the holder whose `+0x298` is the chain node.
    const HOLDER: usize = 0xe0;
    /// The fallback vector: `1.0f` at `0x142f7aae4` plus `movss`'s zero fill.
    const IDENTITY: [f32; 4] = [1.0, 0.0, 0.0, 0.0];

    let object = u64_at(block, OBJECT) as usize;
    if block[object + OBJECT_ENABLED] & 1 == 0 {
        return IDENTITY;
    }
    let holder = u64_at(block, HOLDER) as usize;
    let node = u64_at(block, holder + LINK) as usize;
    if node == 0 {
        return IDENTITY;
    }
    let scale = vec4_at(block, node + SCALE_VEC4);
    let link = u64_at(block, node + LINK);
    if link == 0 || u64_at(block, node + SCALE_FLAGS) & SCALE_STOP != 0 {
        return scale;
    }
    mul4(scale_accumulate(block, link as usize), scale)
}

/// `0x141ceade0`: the two vector reads a kind selects, `bool (block, out,
/// kind)`.
///
/// ```text
/// if kind == 9:    out = broadcast(component_scale(block)[0]); return false
/// if kind != 0x4a: return false                       # out is not written
/// out = block[0x140..0x150];                      return true
/// ```
///
/// The first path reaches this project's [`component_scale`] (the client's
/// `0x1420b3520`) and broadcasts **lane 0** with `shufps xmm0,xmm0,0`, so only
/// the uniform scale survives; the second copies the block's own quad. The
/// answer is one byte in `al`, and `xor al,al` clears it on both the broadcast
/// path and the fall-through - the broadcast path returns **false**, which is
/// worth stating because the write it performs looks like a success.
pub fn kind_vec4(block: &[u8], out: &mut [u8], kind: u32) -> bool {
    /// The quad the second mode copies.
    const QUAD: usize = 0x140;
    /// The kind that broadcasts the component scale.
    const KIND_SCALE: u32 = 9;
    /// The kind that copies the block's own quad.
    const KIND_QUAD: u32 = 0x4a;

    if kind == KIND_SCALE {
        let scale = component_scale(block);
        let broadcast = [scale[0]; 4];
        for (lane, value) in broadcast.iter().enumerate() {
            out[lane * 4..lane * 4 + 4].copy_from_slice(&value.to_le_bytes());
        }
        return false;
    }
    if kind != KIND_QUAD {
        return false;
    }
    let quad = vec4_at(block, QUAD);
    for (lane, value) in quad.iter().enumerate() {
        out[lane * 4..lane * 4 + 4].copy_from_slice(&value.to_le_bytes());
    }
    true
}

/// `0x1405c2ea0`: the same chain product, accumulated on the stack.
///
/// This is the same walk as [`scale_accumulate`] with a different destination
/// discipline: the recursion writes into `[rsp+0x20]` and only the last step
/// stores into the caller's pointer, in the other operand order
/// (`chain * node[0xe0]`). Multiplication is exact and commutative, so the two
/// leaves agree bit for bit; they are separate addresses and are proved
/// separately. This one **does** return the destination pointer in `rax`.
pub fn scale_product(block: &[u8], node: usize) -> [f32; 4] {
    let scale = vec4_at(block, node + SCALE_VEC4);
    let link = u64_at(block, node + LINK);
    if link == 0 || u64_at(block, node + SCALE_FLAGS) & SCALE_STOP != 0 {
        return scale;
    }
    mul4(scale_product(block, link as usize), scale)
}

/// `0x14203e290`: a predicate over a gate node and its chain.
///
/// Three tests run before the arithmetic, in this order:
///
/// ```text
/// bool node_gate(node, arg):
///     if node[0x2e4] >= arg:            return false   (unsigned)
///     if node[0x2f0] == 0:              return false
///     if node[0x298] != 0 and not node_gate(node[0x298], arg):  return false
///     if node[0x248] & 4 and node[0x248] & 0x800:  return true
///     return (u32(node[0x2f1]) + arg) % (node[0x2f0] + 1) != 0
/// ```
///
/// The compare is unsigned, so a `arg` with the top bit set fails the first
/// test. The numerator is a 32-bit wrapping add of the byte at `+0x2f1` and
/// `arg`, divided with a 32-bit unsigned `div`; the divisor is a byte plus one
/// and therefore never zero. The client contracts only `al`, so the leaf's
/// value is the byte.
pub fn node_gate(block: &[u8], node: usize, arg: u32) -> bool {
    if u32_at(block, node + GATE_LIMIT) >= arg {
        return false;
    }
    let divisor = u8::from_le_bytes(bytes(block, node + GATE_DIVISOR, 1).try_into().unwrap());
    if divisor == 0 {
        return false;
    }
    let link = u64_at(block, node + LINK);
    if link != 0 && !node_gate(block, link as usize, arg) {
        return false;
    }
    let flags = u16_at(block, node + GATE_FLAGS);
    if flags & GATE_DECIDED != 0 && flags & GATE_ACCEPTED != 0 {
        return true;
    }
    let bias = u8::from_le_bytes(bytes(block, node + GATE_OFFSET, 1).try_into().unwrap());
    (bias as u32).wrapping_add(arg) % (divisor as u32 + 1) != 0
}

/// `0x141c69090`: the OR of `1 << node[0x12f]` over a node and its children.
///
/// ```text
/// u64 layer_mask_fold(node):
///     if node[0x20] != 0:  return node[0x20]          # the memo
///     mask = 1 << (node[0x12f] & 63)
///     node[0x20] = mask
///     for i in 0 .. node[0x12e]:
///         mask |= layer_mask_fold(node[0xa8 + i*8])
///         node[0x20] = mask
///     return mask
/// ```
///
/// The memo is the first test: a node that already carries a mask is neither
/// re-derived nor descended into, and its children are not visited. The shift
/// is the instruction's - `shl rax, cl` masks the count to six bits - so a
/// layer byte of 64 or more sets bit 0. The client stores the running mask back
/// after **every** child, which is why the walk takes the block by `&mut`: the
/// intermediate masks are part of what the call leaves behind.
pub fn layer_mask_fold(block: &mut [u8], node: usize) -> u64 {
    let cached = u64_at(block, node + LAYER_MASK);
    if cached != 0 {
        return cached;
    }
    let layer = u8::from_le_bytes(bytes(block, node + LAYER_BIT, 1).try_into().unwrap());
    let mut mask = 1u64.wrapping_shl(layer as u32);
    block[node + LAYER_MASK..node + LAYER_MASK + 8].copy_from_slice(&mask.to_le_bytes());
    let count = u8::from_le_bytes(bytes(block, node + LAYER_COUNT, 1).try_into().unwrap());
    for i in 0..count as usize {
        let child = u64_at(block, node + LAYER_CHILDREN + i * 8) as usize;
        mask |= layer_mask_fold(block, child);
        block[node + LAYER_MASK..node + LAYER_MASK + 8].copy_from_slice(&mask.to_le_bytes());
    }
    mask
}

/// `0x141c2ff20`: restore every descendant from its own saved source.
///
/// ```text
/// void tree_reset(node):
///     for i in 0 .. node[0x208]:          # u32, tested for zero first
///         child = node[0x8 + i*8]
///         child[0x270] = child[0x26c]     # the CHILD's source, not this node's
///         child[0x278] &= ~1
///         tree_reset(child)
/// ```
///
/// The source is read from the **child** (`mov rcx, [rbx]` loads the child into
/// `rcx` and the very next instruction reads `[rcx+0x26c]`), so the leaf is a
/// revert: each descendant's live value at `+0x270` is overwritten by its own
/// saved value at `+0x26c` and its bit 0 is cleared. The call's own node is not
/// touched - only its descendants are.
///
/// The count is read once, before the loop, and the loop is a
/// decrement-and-branch, so the walk visits exactly `[0x208]` children. The
/// child pointer is re-loaded from the array for each of the three accesses.
pub fn tree_reset(block: &mut [u8], node: usize) {
    let count = u32_at(block, node + TREE_COUNT);
    for i in 0..count as usize {
        let child = u64_at(block, node + TREE_CHILDREN + i * 8) as usize;
        let source = u32_at(block, child + TREE_SOURCE);
        block[child + TREE_VALUE..child + TREE_VALUE + 4].copy_from_slice(&source.to_le_bytes());
        let flags = u32_at(block, child + TREE_FLAGS) & !1;
        block[child + TREE_FLAGS..child + TREE_FLAGS + 4].copy_from_slice(&flags.to_le_bytes());
        tree_reset(block, child);
    }
}

/// `0x141c2ff80`: push the **root's** `+0x270` onto every unflagged descendant.
///
/// ```text
/// void tree_stamp(node):
///     for i in 0 .. node[0x208]:
///         child = node[0x8 + i*8]
///         if child[0x278] & 1: continue      # the subtree is skipped
///         child[0x270] = ROOT[0x270]
///         tree_stamp(child)
/// ```
///
/// The value pushed down is read from `rsi`, which is set once at entry and
/// never advanced, so every level pushes the **root of the call's** value and
/// not its own. That coincides with "the parent's" only because the parent was
/// overwritten by the same value one step earlier; the port threads the value
/// the way the register does instead of relying on that.
///
/// Bit 0 of the child's flags ends the walk at that child: the child keeps its
/// own value and none of its descendants are visited. The call's own node is
/// never written.
pub fn tree_stamp(block: &mut [u8], node: usize) {
    let value = u32_at(block, node + TREE_VALUE);
    tree_stamp_from(block, node, value);
}

fn tree_stamp_from(block: &mut [u8], node: usize, value: u32) {
    let count = u32_at(block, node + TREE_COUNT);
    for i in 0..count as usize {
        let child = u64_at(block, node + TREE_CHILDREN + i * 8) as usize;
        if u32_at(block, child + TREE_FLAGS) & 1 != 0 {
            continue;
        }
        block[child + TREE_VALUE..child + TREE_VALUE + 4].copy_from_slice(&value.to_le_bytes());
        tree_stamp_from(block, child, value);
    }
}

/// `0x142005ec0`: stamp a depth on a node and, one deeper, on every descendant.
///
/// ```text
/// void set_depth(node, uint32 depth):
///     (u16)node[0x2e8] = depth          # the node itself, before the walk
///     for child = node[0x2a8]; child; child = child[0x2a0]:
///         set_depth(child, depth + 1)
/// ```
///
/// The two links are a **sibling chain**: `+0x2a8` is the first child and
/// `+0x2a0` the child's next sibling, so the loop walks sideways and the
/// recursion walks down. Every sibling of a level gets the same depth, which is
/// why the incremented value is computed once (`lea edi, [rdx+1]`) and reused.
///
/// The depth is a **u32** in the register and a **u16** in memory:
/// `lea edi, [rdx+1]` wraps at 32 bits and `mov word ptr [...]` truncates it, so
/// a call at `0xffff` stores `0xffff` and recurses with `0x10000`.
pub fn set_depth(block: &mut [u8], node: usize, depth: u32) {
    block[node + DEPTH..node + DEPTH + 2].copy_from_slice(&(depth as u16).to_le_bytes());
    let mut child = u64_at(block, node + FIRST_CHILD) as usize;
    let next = depth.wrapping_add(1);
    while child != 0 {
        set_depth(block, child, next);
        child = u64_at(block, child + SIBLING) as usize;
    }
}

/// `0x141ffa420`: is `target` strictly below `node`?
///
/// ```text
/// bool is_descendant(node, target):
///     for child = node[0x2a8]; child; child = child[0x2a0]:
///         if child == target:                 return true
///         if is_descendant(child, target):    return true
///     return false
/// ```
///
/// The node itself is **never** compared, so a node is not its own descendant.
/// The equality test runs before the recursion, so a match on a child stops the
/// walk without descending into it.
pub fn is_descendant(block: &[u8], node: usize, target: usize) -> bool {
    let mut child = u64_at(block, node + FIRST_CHILD) as usize;
    while child != 0 {
        if child == target || is_descendant(block, child, target) {
            return true;
        }
        child = u64_at(block, child + SIBLING) as usize;
    }
    false
}

#[cfg(test)]
mod tests {
    use super::{
        is_descendant, layer_mask_fold, node_gate, scale_accumulate, scale_product, set_depth,
        tree_reset, tree_stamp, DEPTH, FIRST_CHILD, GATE_ACCEPTED, GATE_DECIDED, GATE_DIVISOR,
        GATE_FLAGS, GATE_LIMIT, GATE_OFFSET, LAYER_BIT, LAYER_CHILDREN, LAYER_COUNT, LAYER_MASK,
        LINK, SCALE_FLAGS, SCALE_STOP, SCALE_VEC4, SIBLING, TREE_CHILDREN, TREE_COUNT, TREE_FLAGS,
        TREE_SOURCE, TREE_VALUE,
    };

    const STRIDE: usize = 0x400;

    /// A chain of `scales`, node 0 at `at`; `stop_at` sets the stop bit.
    fn chain(at: usize, len: usize, scales: &[[f32; 4]], stop_at: Option<usize>) -> Vec<u8> {
        let mut block = vec![0u8; at + STRIDE * len];
        for (i, scale) in scales.iter().enumerate() {
            let node = at + i * STRIDE;
            for (lane, value) in scale.iter().enumerate() {
                let o = node + SCALE_VEC4 + lane * 4;
                block[o..o + 4].copy_from_slice(&value.to_le_bytes());
            }
            if i + 1 < len {
                let next = (at + (i + 1) * STRIDE) as u64;
                block[node + LINK..node + LINK + 8].copy_from_slice(&next.to_le_bytes());
            }
            if stop_at == Some(i) {
                block[node + SCALE_FLAGS..node + SCALE_FLAGS + 8]
                    .copy_from_slice(&SCALE_STOP.to_le_bytes());
            }
        }
        block
    }

    #[test]
    fn a_lone_node_returns_its_own_scale() {
        let block = chain(0, 1, &[[2.0, 3.0, 4.0, 1.0]], None);
        assert_eq!(scale_accumulate(&block, 0), [2.0, 3.0, 4.0, 1.0]);
        assert_eq!(scale_product(&block, 0), [2.0, 3.0, 4.0, 1.0]);
    }

    #[test]
    fn a_chain_multiplies_every_scale() {
        let scales = [
            [2.0, 1.0, 1.0, 1.0],
            [0.5, 4.0, 1.0, 1.0],
            [3.0, 0.25, 1.0, 1.0],
        ];
        let block = chain(0, 3, &scales, None);
        assert_eq!(scale_accumulate(&block, 0), [3.0, 1.0, 1.0, 1.0]);
        assert_eq!(scale_product(&block, 0), [3.0, 1.0, 1.0, 1.0]);
    }

    #[test]
    fn the_stop_bit_keeps_its_own_scale_and_drops_the_ancestors() {
        let scales = [
            [2.0, 1.0, 1.0, 1.0],
            [10.0, 10.0, 10.0, 10.0],
            [4.0, 4.0, 4.0, 4.0],
        ];
        let block = chain(0, 3, &scales, Some(1));
        assert_eq!(scale_accumulate(&block, 0), [20.0, 10.0, 10.0, 10.0]);
        assert_eq!(scale_product(&block, 0), [20.0, 10.0, 10.0, 10.0]);
    }

    #[test]
    fn a_mid_chain_start_uses_only_the_tail() {
        let scales = [[2.0, 1.0, 1.0, 1.0], [5.0, 1.0, 1.0, 1.0]];
        let block = chain(0, 2, &scales, None);
        assert_eq!(scale_accumulate(&block, STRIDE), [5.0, 1.0, 1.0, 1.0]);
    }

    /// A gate node at `at` with the given fields and an optional link.
    ///
    /// The buffer is sized for the link target too, so a chained case reaches a
    /// second node at `STRIDE`.
    fn gate(node: (u32, u8, u8, u16), link: Option<usize>) -> Vec<u8> {
        let (limit, divisor, bias, flags) = node;
        let mut block = vec![0u8; link.map(|l| l + 0x300).unwrap_or(0x300)];
        block[GATE_LIMIT..GATE_LIMIT + 4].copy_from_slice(&limit.to_le_bytes());
        block[GATE_DIVISOR] = divisor;
        block[GATE_OFFSET] = bias;
        block[GATE_FLAGS..GATE_FLAGS + 2].copy_from_slice(&flags.to_le_bytes());
        if let Some(next) = link {
            block[LINK..LINK + 8].copy_from_slice(&(next as u64).to_le_bytes());
            // the linked node starts with the same fields and no link of its own
            block[next + GATE_LIMIT..next + GATE_LIMIT + 4].copy_from_slice(&limit.to_le_bytes());
            block[next + GATE_DIVISOR] = divisor;
            block[next + GATE_OFFSET] = bias;
            block[next + GATE_FLAGS..next + GATE_FLAGS + 2].copy_from_slice(&flags.to_le_bytes());
        }
        block
    }

    #[test]
    fn a_limit_at_or_above_the_argument_declines() {
        // the compare is unsigned `>=`: 7 declines for 7 and for 8
        let block = gate((7, 3, 1, 0), None);
        assert!(!node_gate(&block, 0, 7));
        let block = gate((8, 3, 1, 0), None);
        assert!(!node_gate(&block, 0, 8));
        // one below passes the limit and reaches the division
        let block = gate((7, 3, 1, 0), None);
        assert!(node_gate(&block, 0, 8));
    }

    #[test]
    fn the_limit_compare_is_unsigned() {
        // 0x80000000 >= 1 unsigned, so it declines; a signed compare would pass
        let block = gate((0x8000_0000, 3, 1, 0), None);
        assert!(!node_gate(&block, 0, 1));
        // and a huge argument passes, because 100 < 0x80000000
        let block = gate((100, 3, 1, 0), None);
        assert!(node_gate(&block, 0, 0x8000_0000));
    }

    #[test]
    fn a_zero_divisor_declines_before_the_link() {
        let block = gate((0, 0, 9, 0), None);
        assert!(!node_gate(&block, 0, 1));
    }

    #[test]
    fn the_decided_and_accepted_bits_accept_directly() {
        let block = gate((0, 3, 1, GATE_DECIDED | GATE_ACCEPTED), None);
        assert!(node_gate(&block, 0, 1));
        // decided alone falls through to the division: (1 + 1) % 4 = 2
        let block = gate((0, 3, 1, GATE_DECIDED), None);
        assert!(node_gate(&block, 0, 1));
        // accepted alone skips the bit test; (3 + 1) % 4 = 0 declines
        let block = gate((0, 3, 3, GATE_ACCEPTED), None);
        assert!(!node_gate(&block, 0, 1));
    }

    #[test]
    fn a_chain_must_pass_on_every_node() {
        // the child declines (its limit is 100 and the argument is 1)
        let mut block = gate((0, 3, 1, GATE_DECIDED | GATE_ACCEPTED), Some(STRIDE));
        block[STRIDE + GATE_LIMIT..STRIDE + GATE_LIMIT + 4].copy_from_slice(&100u32.to_le_bytes());
        assert!(!node_gate(&block, 0, 1));
        // with the child accepting, the parent's own bits decide
        block[STRIDE + GATE_LIMIT..STRIDE + GATE_LIMIT + 4].copy_from_slice(&0u32.to_le_bytes());
        block[STRIDE + GATE_FLAGS..STRIDE + GATE_FLAGS + 2]
            .copy_from_slice(&(GATE_DECIDED | GATE_ACCEPTED).to_le_bytes());
        assert!(node_gate(&block, 0, 1));
    }

    #[test]
    fn the_remainder_decides_when_the_flags_do_not() {
        // (10 + 3) % (4 + 1) = 13 % 5 = 3
        let block = gate((0, 4, 10, 0), None);
        assert!(node_gate(&block, 0, 3));
        // (2 + 3) % 5 = 0
        let block = gate((0, 4, 2, 0), None);
        assert!(!node_gate(&block, 0, 3));
    }

    #[test]
    fn the_numerator_wraps_at_thirty_two_bits() {
        // 0xff + 1 = 0x100; 256 % 256 = 0
        let block = gate((0, 255, 0xff, 0), None);
        assert!(!node_gate(&block, 0, 1));
    }

    #[test]
    fn the_layer_mask_folds_every_child() {
        let mut block = vec![0u8; 0x1000];
        block[LAYER_BIT] = 3;
        block[LAYER_COUNT] = 2;
        let children = [0x400usize, 0x800];
        for (i, child) in children.iter().enumerate() {
            let at = LAYER_CHILDREN + i * 8;
            block[at..at + 8].copy_from_slice(&(*child as u64).to_le_bytes());
            block[*child + LAYER_BIT] = 5 + i as u8;
        }
        // 1 << 3 | 1 << 5 | 1 << 6
        assert_eq!(layer_mask_fold(&mut block, 0), 0b0110_1000);
        // every node's mask is left behind, the running one after each child
        assert_eq!(
            u64::from_le_bytes(block[LAYER_MASK..LAYER_MASK + 8].try_into().unwrap()),
            0b0110_1000
        );
        assert_eq!(
            u64::from_le_bytes(
                block[0x400 + LAYER_MASK..0x400 + LAYER_MASK + 8]
                    .try_into()
                    .unwrap()
            ),
            0b0010_0000
        );
    }

    #[test]
    fn a_memo_is_returned_without_descending() {
        let mut block = vec![0u8; 0x800];
        block[LAYER_MASK..LAYER_MASK + 8].copy_from_slice(&0x77u64.to_le_bytes());
        block[LAYER_COUNT] = 1;
        block[LAYER_CHILDREN..LAYER_CHILDREN + 8].copy_from_slice(&0x400u64.to_le_bytes());
        block[0x400 + LAYER_BIT] = 9;
        assert_eq!(layer_mask_fold(&mut block, 0), 0x77);
        // the child was never visited
        assert_eq!(
            &block[0x400 + LAYER_MASK..0x400 + LAYER_MASK + 8],
            &[0u8; 8]
        );
    }

    #[test]
    fn the_shift_masks_its_count_to_six_bits() {
        let mut block = vec![0u8; 0x200];
        block[LAYER_BIT] = 64;
        assert_eq!(layer_mask_fold(&mut block, 0), 1);
        let mut block = vec![0u8; 0x200];
        block[LAYER_BIT] = 63;
        assert_eq!(layer_mask_fold(&mut block, 0), 1u64 << 63);
    }

    const SSTRIDE: usize = 0x300;

    /// A tree from `nodes[i] = (children, )`: node 0's children are `children`,
    /// and each child's own children come from the same table.
    fn sibling_tree(nodes: &[Vec<usize>]) -> Vec<u8> {
        let mut block = vec![0u8; SSTRIDE * nodes.len()];
        for (i, children) in nodes.iter().enumerate() {
            let at = i * SSTRIDE;
            if let Some(first) = children.first() {
                let o = at + FIRST_CHILD;
                block[o..o + 8].copy_from_slice(&((first * SSTRIDE) as u64).to_le_bytes());
            }
            for (slot, sibling) in children.iter().skip(1).enumerate() {
                let o = (children[slot]) * SSTRIDE + SIBLING;
                block[o..o + 8].copy_from_slice(&((sibling * SSTRIDE) as u64).to_le_bytes());
            }
        }
        block
    }

    fn depth_of(block: &[u8], node: usize) -> u16 {
        u16::from_le_bytes(block[node * SSTRIDE + DEPTH..][..2].try_into().unwrap())
    }

    #[test]
    fn a_lone_node_gets_the_callers_depth() {
        let mut block = sibling_tree(&[vec![]]);
        set_depth(&mut block, 0, 7);
        assert_eq!(depth_of(&block, 0), 7);
    }

    #[test]
    fn every_sibling_of_a_level_shares_a_depth() {
        // 0 -> {1, 2}, 1 -> {3}
        let mut block = sibling_tree(&[vec![1, 2], vec![3], vec![], vec![]]);
        set_depth(&mut block, 0, 0);
        assert_eq!(depth_of(&block, 0), 0);
        assert_eq!(depth_of(&block, 1), 1);
        assert_eq!(depth_of(&block, 2), 1);
        assert_eq!(depth_of(&block, 3), 2);
    }

    #[test]
    fn the_depth_store_is_a_u16() {
        let mut block = sibling_tree(&[vec![1], vec![]]);
        set_depth(&mut block, 0, 0x1_0007);
        assert_eq!(depth_of(&block, 0), 7);
        // and the recursion carries the full u32: 0x10008 truncates to 8
        assert_eq!(depth_of(&block, 1), 8);
    }

    #[test]
    fn the_depth_wraps_at_thirty_two_bits() {
        // 0 -> 1 -> 2: 0xffffffff + 1 == 0 in `lea edi, [rdx+1]`
        let mut block = sibling_tree(&[vec![1], vec![2], vec![]]);
        set_depth(&mut block, 0, u32::MAX);
        assert_eq!(depth_of(&block, 0), 0xffff);
        assert_eq!(depth_of(&block, 1), 0);
        assert_eq!(depth_of(&block, 2), 1);
    }

    #[test]
    fn a_node_is_not_its_own_descendant() {
        let block = sibling_tree(&[vec![1], vec![]]);
        assert!(!is_descendant(&block, 0, 0));
        // and a subtree cannot contain its own root either
        assert!(!is_descendant(&block, SSTRIDE, SSTRIDE));
    }

    #[test]
    fn a_child_and_a_grandchild_are_descendants() {
        // 0 -> {1, 2}, 1 -> {3}; the links are byte offsets into the pointee
        let block = sibling_tree(&[vec![1, 2], vec![3], vec![], vec![]]);
        assert!(is_descendant(&block, 0, SSTRIDE));
        assert!(is_descendant(&block, 0, 2 * SSTRIDE));
        assert!(is_descendant(&block, 0, 3 * SSTRIDE));
        assert!(!is_descendant(&block, 3 * SSTRIDE, 0));
        assert!(!is_descendant(&block, 2 * SSTRIDE, 3 * SSTRIDE));
    }

    #[test]
    fn a_match_on_a_sibling_does_not_stop_the_search_below_it() {
        // 0 -> {1, 2}, 2 -> {3}: node 3 is found only after node 1's subtree
        let block = sibling_tree(&[vec![1, 2], vec![], vec![3], vec![]]);
        assert!(is_descendant(&block, 0, 3 * SSTRIDE));
    }

    const TSTRIDE: usize = 0x300;

    /// Nodes 0..`layers.len()`, each a child of every node before it: node 0's
    /// children are 1 and 2, node 1's is 3, and so on. `flags` sets +0x278.
    fn tree(layers: &[(u32, Vec<usize>, u32)], flags: &[(usize, u32)]) -> Vec<u8> {
        let mut block = vec![0u8; TSTRIDE * layers.len()];
        for (i, (value, children, source)) in layers.iter().enumerate() {
            let at = i * TSTRIDE;
            block[at + TREE_COUNT..at + TREE_COUNT + 4]
                .copy_from_slice(&(children.len() as u32).to_le_bytes());
            block[at + TREE_VALUE..at + TREE_VALUE + 4].copy_from_slice(&value.to_le_bytes());
            block[at + TREE_SOURCE..at + TREE_SOURCE + 4].copy_from_slice(&source.to_le_bytes());
            for (slot, child) in children.iter().enumerate() {
                let o = at + TREE_CHILDREN + slot * 8;
                block[o..o + 8].copy_from_slice(&((child * TSTRIDE) as u64).to_le_bytes());
            }
        }
        for (at, value) in flags {
            let o = at * TSTRIDE + TREE_FLAGS;
            block[o..o + 4].copy_from_slice(&value.to_le_bytes());
        }
        block
    }

    fn value(block: &[u8], node: usize) -> u32 {
        u32::from_le_bytes(
            block[node * TSTRIDE + TREE_VALUE..][..4]
                .try_into()
                .unwrap(),
        )
    }

    #[test]
    fn a_zero_count_visits_nothing() {
        let mut block = tree(&[(7, vec![], 3)], &[]);
        tree_reset(&mut block, 0);
        assert_eq!(value(&block, 0), 7);
        tree_stamp(&mut block, 0);
        assert_eq!(value(&block, 0), 7);
    }

    #[test]
    fn tree_reset_restores_each_child_from_its_own_source() {
        // node 0 (value 1, source 42) has children 1 and 2, each with its own source
        let mut block = tree(
            &[(1, vec![1, 2], 42), (9, vec![], 5), (8, vec![], 6)],
            &[(1, 3)],
        );
        tree_reset(&mut block, 0);
        // each child takes ITS OWN source, not the parent's 42
        assert_eq!(value(&block, 1), 5);
        assert_eq!(value(&block, 2), 6);
        // the root keeps its own value and its own source
        assert_eq!(value(&block, 0), 1);
        // and bit 0 is cleared, not set
        let f = u32::from_le_bytes(block[TSTRIDE + TREE_FLAGS..][..4].try_into().unwrap());
        assert_eq!(f, 2);
    }

    #[test]
    fn tree_reset_descends() {
        // 0 -> 1 -> 2, each node's source different
        let mut block = tree(&[(0, vec![1], 42), (0, vec![2], 43), (0, vec![], 44)], &[]);
        tree_reset(&mut block, 0);
        assert_eq!(value(&block, 1), 43);
        assert_eq!(value(&block, 2), 44);
    }

    #[test]
    fn tree_stamp_pushes_the_parent_value_down() {
        let mut block = tree(&[(1, vec![1, 2], 0), (9, vec![], 0), (8, vec![], 0)], &[]);
        tree_stamp(&mut block, 0);
        assert_eq!(value(&block, 1), 1);
        assert_eq!(value(&block, 2), 1);
        assert_eq!(value(&block, 0), 1);
    }

    #[test]
    fn tree_stamp_skips_a_flagged_subtree() {
        // 0 -> 1 -> 2, and node 1 carries bit 0
        let mut block = tree(
            &[(5, vec![1], 0), (0, vec![2], 0), (0, vec![], 0)],
            &[(1, 1)],
        );
        tree_stamp(&mut block, 0);
        // node 1 is untouched, so node 2 is never reached
        assert_eq!(value(&block, 1), 0);
        assert_eq!(value(&block, 2), 0);
    }

    #[test]
    fn tree_stamp_reads_the_root_value_per_child() {
        // node 0 has two children; node 1's value must not leak into node 2
        let mut block = tree(&[(4, vec![1, 2], 0), (0, vec![], 0), (0, vec![], 0)], &[]);
        tree_stamp(&mut block, 0);
        assert_eq!(value(&block, 1), 4);
        assert_eq!(value(&block, 2), 4);
    }

    #[test]
    fn tree_stamp_pushes_the_root_value_not_the_parent_value() {
        // 0 -> 1 -> 2; node 1 says 9 before the call, so a port that read the
        // parent at depth 2 would write 4 at both levels only by accident -
        // this reads the ROOT's value, which is 4.
        let mut block = tree(&[(4, vec![1], 0), (9, vec![2], 0), (8, vec![], 0)], &[]);
        tree_stamp(&mut block, 0);
        assert_eq!(value(&block, 1), 4);
        assert_eq!(value(&block, 2), 4);
        // and a call rooted at node 1 pushes node 1's value instead
        let mut block = tree(&[(4, vec![1], 0), (9, vec![2], 0), (8, vec![], 0)], &[]);
        let one = TSTRIDE;
        tree_stamp(&mut block, one);
        assert_eq!(value(&block, 2), 9);
    }
}
