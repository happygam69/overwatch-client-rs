//! The two relink leaves of a 24-byte indexed record array.
//!
//! `0x142d19910` and `0x142d19990`, 122 bytes each, one after the other in the
//! image. Both take the container in `rcx` and a record index in `edx`, read the
//! record array from `[rcx+0x20]`, and rewrite link fields. They differ in one
//! place only: which of `+0x0c` / `+0x08` they start from.
//!
//! A record is 24 bytes. Three of its six words are links: an `i32` at `+0x04`,
//! `+0x08` and `+0x0c`, with `-1` as the null. `+0x00` is the payload key (an
//! edge id the caller stamps and the comparator reads), `+0x10` the one-byte
//! colour, and `+0x14` the row pool's free-list link; the leaves never touch
//! `+0x00`, `+0x10` or `+0x14`.
//!
//! **What the structure is** (read from the image: `0x142d17ee0` stamps every
//! new node's `+0x10` with `1`, the entry case of the fixup below forces a
//! parentless node's colour to `0`, and the delete side `0x142d18c50` carries
//! the same `+0x10` flag through a four-case child ladder): the records are
//! the nodes of an **index-encoded red-black tree** - one of two, inside the
//! Domino engine's constrained-Delaunay edge solver. The fields are:
//!
//! | offset | meaning |
//! |---|---|
//! | `+0x04` | parent (`F4` - the link both leaves "carry") |
//! | `+0x08` | **left** child (`F8`, the comparator's "not-greater" side) |
//! | `+0x0c` | **right** child (`FC`, the "greater" side) |
//! | `+0x10` | colour: `1` = **red**, `0` = **black** |
//!
//! `relink_f8` is a **rotate-left** (it lifts `rec[i].f8` over `i`) and
//! `relink_fc` is a **rotate-right** (it lifts `rec[i].fc`). The fixup loop
//! below (`0x142d19690`) is the CLRS insert-rebalance: red parent + red uncle
//! recolours and iterates at the grandparent, a black uncle takes one or two
//! rotations and ends black-rooted. So: not a splay tree (no colour field
//! exists in one), not a heap repair (a heap has no rotations at all). A twin
//! tree with 0x20-stride rows (colour at `+0x18`) is keyed on vertex lattice
//! positions; its fixup pair is `0x142d197d0` (insert) / `0x142d165f0`
//! (delete).
//!
//! ```text
//! relink_fc(i):                         relink_f8(i):
//!     next = rec[i].fc                      next = rec[i].f8
//!     prev = rec[next].f8                   prev = rec[next].fc
//!     rec[next].f8 = i                      rec[next].fc = i
//!     carried = rec[i].f4                   carried = rec[i].f4
//!     rec[next].f4 = carried                rec[next].f4 = carried
//!     rec[i].fc = prev                      rec[i].f8 = prev
//!     rec[i].f4 = next                      rec[i].f4 = next
//!     if prev != -1: rec[prev].f4 = i       if prev != -1: rec[prev].f4 = i
//!     q = rec[next].f4        ; == carried  q = rec[next].f4        ; == carried
//!     if q != -1:                           if q != -1:
//!         if rec[q].f8 == i: rec[q].f8 = next   if rec[q].f8 == i: rec[q].f8 = next
//!         else:              rec[q].fc = next   else:              rec[q].fc = next
//! ```
//!
//! Five details are the whole function, and each is a place a plausible rewrite
//! diverges:
//!
//! 1. **The write order is load-bearing.** `rec[next]` is read for `prev`
//!    *before* `rec[next].f8` is overwritten, and `carried` is read from
//!    `rec[i]` *after* `rec[next]` was written - so when `next == i` the
//!    sequence still branches on the original `f4`.
//! 2. **`q` is read back out of memory**, not kept in a register: it is
//!    `rec[next].f4`, which this function wrote a few instructions earlier. A
//!    port that uses `carried` directly is the same value only because the store
//!    succeeded.
//! 3. **The `-1` tests are on the sign-extended word**, so `0xffffffff` and
//!    `-1` are the same sentinel.
//! 4. **The last block tests `f8` and writes `f8` or `fc`** - an else-chain, not
//!    two writes. It never writes both.
//! 5. **There is no return value.** The callers read `esi`/`ebp` after the call
//!    and never `eax`, and every path leaves `rax` as a leftover pointer, so the
//!    units contract the return as void.
//!
//! The rewiring itself is pinned byte for byte on the record array, and the
//! three `fn/Promote` / `fn/RelinkFc` / `fn/RelinkF8` units prove it; the
//! structure reading above is what those bytes *are*. Which caller moves a
//! record where stays with the callers.

/// Bytes per record: the client indexes with `index * 3 * 8`.
pub const STRIDE: usize = 0x18;
/// The `i32` at this offset is the parent link - the one both leaves "carry".
pub const F4: usize = 0x04;
/// The **left** child link (`1`-colour side of the comparator): the link
/// `relink_f8` lifts, so `relink_f8` is a rotate-left.
pub const F8: usize = 0x08;
/// The **right** child link: the one `relink_fc` lifts, so `relink_fc` is a
/// rotate-right.
pub const FC: usize = 0x0c;
/// The null link.
pub const NULL: i32 = -1;
/// The one-byte colour the promote loop reads and writes: `1` = red,
/// `0` = black. The insert path `0x142d17ee0` stamps every new node `1`.
pub const FLAG: usize = 0x10;

/// Byte offset of record `k`. A negative index panics: the client would read
/// before the array, and the harness refuses to record a read outside the
/// declared pointee, so no such input exists in a unit's corpus.
#[inline]
fn at(k: i32) -> usize {
    (k as isize as usize) * STRIDE
}

#[inline]
fn get(array: &[u8], k: i32, field: usize) -> i32 {
    let o = at(k) + field;
    i32::from_le_bytes(array[o..o + 4].try_into().unwrap())
}

#[inline]
fn set(array: &mut [u8], k: i32, field: usize, value: i32) {
    let o = at(k) + field;
    array[o..o + 4].copy_from_slice(&value.to_le_bytes());
}

/// `0x142d19690`: the promote loop that walks parents and rotates - the
/// red-black **insert fixup**, CLRS shape.
///
/// The records are the same 24-byte array the two leaves relink: `+0x04` is the
/// parent, `+0x08` and `+0x0c` the two children, `+0x10` the colour byte
/// (`1` = red, `0` = black). The body climbs from `index` toward the root:
/// a **red parent with a red uncle** (`c`) recolours both to black and the
/// grandparent to red, then iterates at the grandparent (the CLRS case 1);
/// a black or absent uncle takes one or two rotations and ends with the new
/// subtree root black (the CLRS cases 2-3). The entry case forces a
/// parentless node black, which is the root invariant. The body
/// demoting/promoting through the parents and calling the two leaves to
/// rotate when the sibling's colour says the two children do not agree.
///
/// ```text
/// promote(i):
///     if rec[i].f4 == -1: rec[i].flag = 0; return        ; nothing to climb
///     loop:
///         p = rec[i].f4
///         if rec[p].flag == 0: return                    ; the parent is settled
///         gp = rec[p].f4
///         a  = rec[gp].f8
///         c  = rec[gp].fc if a == p else a               ; the sibling
///         if c != -1 && rec[c].flag == 1:
///             rec[p].flag = 0; i = gp; rec[c].flag = 0; rec[gp].flag = 1
///             if rec[gp].f4 == -1: rec[gp].flag = 0; return
///             continue
///         e = rec[p].f8
///         s = p
///         if a == p:                                     ; p is the f8 child
///             if e != i: relink_fc(p); s = i
///             relink_f8(gp)
///         else:                                          ; p is the fc child
///             if e == i: relink_f8(p); s = i            ; - the opposite test
///             relink_fc(gp)
///         rec[s].flag = 0; rec[gp].flag = 1; return
/// ```
///
/// The two details that a rewrite gets wrong:
///
/// 1. **The two branches test `e` opposite ways.** On the `f8` side the rotation
///    runs when `e != i` (`je` skips it); on the `fc` side it runs when `e == i`
///    (`jne` skips it). Reading them as the same shape is the mistake the
///    oracle caught on the first run.
/// 2. **`s` is `p` unless a relink ran.** The tail's `flag = 0` lands on the
///    *parent* when the sibling test said no rotation was needed, and on `i`
///    when one ran - the register (`esi`) is only reassigned inside the branch.
/// 3. **The falling-out path clears the flag it just set.** After the promote
///    block sets `rec[gp].flag = 1`, a `rec[gp].f4 == -1` sends the body to the
///    exit that writes `rec[gp].flag = 0`, so a root ends with a clear flag.
///
/// The intent is read: this is a red-black rebalance, not a splay or a heap
/// repair (see the module comment for the evidence); the unit pins the walk,
/// the colour transitions and the two rotations it delegates to the verified
/// leaves.
pub fn promote(array: &mut [u8], index: i32) {
    if get(array, index, F4) == NULL {
        set_byte(array, index, FLAG, 0);
        return;
    }
    let mut i = index;
    loop {
        let p = get(array, i, F4);
        if get_byte(array, p, FLAG) == 0 {
            return;
        }
        let gp = get(array, p, F4);
        let a = get(array, gp, F8);
        let c = if a == p { get(array, gp, FC) } else { a };
        if c != NULL && get_byte(array, c, FLAG) == 1 {
            set_byte(array, p, FLAG, 0);
            i = gp;
            set_byte(array, c, FLAG, 0);
            set_byte(array, gp, FLAG, 1);
            if get(array, gp, F4) == NULL {
                set_byte(array, i, FLAG, 0);
                return;
            }
            continue;
        }
        let e = get(array, p, F8);
        let mut s = p;
        if a == p {
            if e != i {
                relink_fc(array, p);
                s = i;
            }
            relink_f8(array, gp);
        } else {
            if e == i {
                relink_f8(array, p);
                s = i;
            }
            relink_fc(array, gp);
        }
        set_byte(array, s, FLAG, 0);
        set_byte(array, gp, FLAG, 1);
        return;
    }
}

#[inline]
fn get_byte(array: &[u8], k: i32, field: usize) -> u8 {
    array[at(k) + field]
}

#[inline]
fn set_byte(array: &mut [u8], k: i32, field: usize, value: u8) {
    array[at(k) + field] = value;
}

/// `0x142d167e0`: the insert repair - climb, recolour, and rotate through the
/// two leaves.
///
/// Four arguments: the container in `rcx`, then three record indices in `edx`
/// (the direction word `x`), `r8d` (the node whose colour is tested first) and
/// `r9d` (the node the walk starts from).
///
/// The body is a loop with three groups, and the flags are the colours: a byte at
/// `+0x10` that is `1` for one colour and `0` for the other.
///
/// ```text
/// loop:
///     if rec[p].flag == 1:                        ; the parent is "red"
///         rec[z].flag = 1; rec[p].flag = 0
///         if rec[z].f8 == x: relink_fc(z); p = rec[z].fc
///         else:              relink_f8(z); p = rec[z].f8
///     a8 = rec[p].f8 ; ac = rec[p].fc             ; the two uncles
///     f8 = (a8 != -1) ? rec[a8].flag : 0
///     fc = (ac != -1) ? rec[ac].flag : 0
///     if rec[z].flag == 0:                        ; z is "black"
///         if rec[p].flag != 0 || f8 != 0 || fc != 0: goto CASE_C
///         rec[p].flag = 1
///         x = z ; z = rec[z].f4
///         if z == -1: return
///         p = (rec[z].f8 != x) ? rec[z].f8 : rec[z].fc
///         continue
///     if rec[z].flag == 1 && rec[p].flag == 0 && f8 == 0 && fc == 0:
///         rec[p].flag = 1 ; rec[z].flag = 0 ; return
/// CASE_C:
///     t = p                                       ; the flag target, default
///     if rec[z].f8 == x && fc == 0:
///         rec[p].flag = 1 ; t = a8 ; rec[a8].flag = 0
///         relink_f8(p) ; r11 = rec[a8].f8 ; r9 = p
///     elif rec[z].fc == x && f8 == 0:
///         rec[p].flag = 1 ; t = ac ; rec[ac].flag = 0
///         relink_fc(p) ; r9 = rec[ac].fc ; r11 = p
///     rec[t].flag = rec[z].flag
///     rec[z].flag = 0
///     if rec[z].f8 == x: (r9 != -1) && rec[r9].flag = 0 ; relink_fc(z)
///     else:              (r11 != -1) && rec[r11].flag = 0 ; relink_f8(z)
///     return
/// ```
///
/// The details that decide the result:
///
/// 1. **`t` (the register `rbp`) is `p` unless one of the two rotations ran.** In
///    the fall-through, `rbp` still holds `&rec[p]` from the top of the group, so
///    `p` takes `z`'s old colour.
/// 2. **`r11`/`r9` are `rec[p]`'s children by default** and become the rotated
///    node's own child of the same side afterwards - the two cases pair them the
///    other way round (`r11 = rec[a8].f8, r9 = p` vs `r9 = rec[ac].fc, r11 = p`).
/// 3. **The two `-1` guards are on the *second* group only.** The first group's
///    `rec[a8]`/`rec[ac]` writes are unconditional in the client, so an index
///    there must be real; the fixture keeps it so.
/// 4. **The last branch swaps sides**: `rec[z].f8 == x` clears `r9` and calls
///    `relink_fc(z)`; otherwise it clears `r11` and calls `relink_f8(z)`.
///
/// The tree is the red-black tree of the module comment and colour `1` is
/// **red**; the unit pins the walk, the recolouring and the rotations.
pub fn insert_fixup(array: &mut [u8], x: i32, p0: i32, z0: i32) {
    let mut x = x;
    let mut p = p0;
    let mut z = z0;
    loop {
        if get_byte(array, p, FLAG) == 1 {
            set_byte(array, z, FLAG, 1);
            set_byte(array, p, FLAG, 0);
            if get(array, z, F8) != x {
                relink_f8(array, z);
                p = get(array, z, F8);
            } else {
                relink_fc(array, z);
                p = get(array, z, FC);
            }
        }
        let a8 = get(array, p, F8);
        let ac = get(array, p, FC);
        let f8 = if a8 == NULL {
            0
        } else {
            get_byte(array, a8, FLAG)
        };
        let fc = if ac == NULL {
            0
        } else {
            get_byte(array, ac, FLAG)
        };
        let zblack = (get_byte(array, z, FLAG) == 0, get_byte(array, z, FLAG) == 1);
        if zblack.0 {
            if get_byte(array, p, FLAG) != 0 || f8 != 0 || fc != 0 {
                case_c(array, x, p, z, a8, ac, f8, fc);
                return;
            }
            set_byte(array, p, FLAG, 1);
            x = z;
            z = get(array, z, F4);
            if z == NULL {
                return;
            }
            let z8 = get(array, z, F8);
            p = if z8 != x { z8 } else { get(array, z, FC) };
            continue;
        }
        if zblack.1 && get_byte(array, p, FLAG) == 0 && f8 == 0 && fc == 0 {
            set_byte(array, p, FLAG, 1);
            set_byte(array, z, FLAG, 0);
            return;
        }
        case_c(array, x, p, z, a8, ac, f8, fc);
        return;
    }
}

/// The fourth group of [`insert_fixup`], kept apart so the loop reads as a loop.
#[allow(clippy::too_many_arguments)]
fn case_c(array: &mut [u8], x: i32, p: i32, z: i32, a8: i32, ac: i32, f8: u8, fc: u8) {
    let mut t = p;
    let mut r11 = a8;
    let mut r9 = ac;
    if get(array, z, F8) == x && fc == 0 {
        set_byte(array, p, FLAG, 1);
        t = a8;
        set_byte(array, a8, FLAG, 0);
        relink_f8(array, p);
        r11 = get(array, a8, F8);
        r9 = p;
    } else if get(array, z, FC) == x && f8 == 0 {
        set_byte(array, p, FLAG, 1);
        t = ac;
        set_byte(array, ac, FLAG, 0);
        relink_fc(array, p);
        r9 = get(array, ac, FC);
        r11 = p;
    }
    let zflag = get_byte(array, z, FLAG);
    set_byte(array, t, FLAG, zflag);
    set_byte(array, z, FLAG, 0);
    if get(array, z, F8) == x {
        if r9 != NULL {
            set_byte(array, r9, FLAG, 0);
        }
        relink_fc(array, z);
    } else {
        if r11 != NULL {
            set_byte(array, r11, FLAG, 0);
        }
        relink_f8(array, z);
    }
}

/// The tail both leaves share: fix the record that `rec[next].f4` points at.
fn fix_backing(array: &mut [u8], index: i32, next: i32) {
    let q = get(array, next, F4);
    if q == NULL {
        return;
    }
    if get(array, q, F8) == index {
        set(array, q, F8, next);
    } else {
        set(array, q, FC, next);
    }
}

/// `0x142d19910`: relink starting from the `+0x0c` link.
pub fn relink_fc(array: &mut [u8], index: i32) {
    let next = get(array, index, FC);
    let prev = get(array, next, F8);
    set(array, next, F8, index);
    let carried = get(array, index, F4);
    set(array, next, F4, carried);
    set(array, index, FC, prev);
    set(array, index, F4, next);
    if prev != NULL {
        set(array, prev, F4, index);
    }
    fix_backing(array, index, next);
}

/// `0x142d19990`: relink starting from the `+0x08` link.
pub fn relink_f8(array: &mut [u8], index: i32) {
    let next = get(array, index, F8);
    let prev = get(array, next, FC);
    set(array, next, FC, index);
    let carried = get(array, index, F4);
    set(array, next, F4, carried);
    set(array, index, F8, prev);
    set(array, index, F4, next);
    if prev != NULL {
        set(array, prev, F4, index);
    }
    fix_backing(array, index, next);
}

#[cfg(test)]
mod tests {
    use super::{relink_f8, relink_fc, F4, F8, FC, NULL, STRIDE};

    /// A record array of `n` records, every field filled with a recognisable
    /// value so an untouched byte and a written one are told apart.
    fn array(n: usize) -> Vec<u8> {
        let mut a = vec![0u8; n * STRIDE];
        for k in 0..n {
            a[k * STRIDE] = 0xa5;
            a[k * STRIDE + 1..k * STRIDE + 4].copy_from_slice(&[0xa5, 0xa5, 0xa5]);
            a[k * STRIDE + 0x10] = 0x5a;
            a[k * STRIDE + 0x14] = 0x5a;
        }
        a
    }

    fn put(a: &mut [u8], k: usize, field: usize, v: i32) {
        a[k * STRIDE + field..k * STRIDE + field + 4].copy_from_slice(&v.to_le_bytes());
    }

    fn get(a: &[u8], k: usize, field: usize) -> i32 {
        i32::from_le_bytes(
            a[k * STRIDE + field..k * STRIDE + field + 4]
                .try_into()
                .unwrap(),
        )
    }

    #[test]
    fn the_simple_case_rewires_the_two_links() {
        let mut a = array(4);
        put(&mut a, 0, FC, 1); // next
        put(&mut a, 1, F8, NULL); // prev
        put(&mut a, 0, F4, NULL); // carried
        relink_fc(&mut a, 0);
        assert_eq!(get(&a, 1, F8), 0, "rec[next].f8 = i");
        assert_eq!(get(&a, 1, F4), NULL, "rec[next].f4 = carried");
        assert_eq!(get(&a, 0, FC), NULL, "rec[i].fc = prev");
        assert_eq!(get(&a, 0, F4), 1, "rec[i].f4 = next");
    }

    #[test]
    fn a_null_prev_skips_the_third_record_and_a_null_carried_skips_the_fourth() {
        let mut a = array(4);
        put(&mut a, 0, FC, 1);
        put(&mut a, 1, F8, NULL);
        put(&mut a, 0, F4, NULL);
        let before = a.clone();
        relink_fc(&mut a, 0);
        // records 2 and 3 are untouched, byte for byte
        assert_eq!(&a[2 * STRIDE..], &before[2 * STRIDE..]);
    }

    #[test]
    fn a_valid_prev_gets_its_f4_pointed_back_at_i() {
        let mut a = array(4);
        put(&mut a, 0, FC, 1);
        put(&mut a, 1, F8, 2); // prev
        put(&mut a, 0, F4, NULL);
        relink_fc(&mut a, 0);
        assert_eq!(get(&a, 2, F4), 0);
    }

    #[test]
    fn the_backing_fix_tests_f8_and_writes_whichever_link_matched() {
        // the carried record's f8 names i: f8 is rewritten
        let mut a = array(5);
        put(&mut a, 0, FC, 1);
        put(&mut a, 1, F8, NULL);
        put(&mut a, 0, F4, 3);
        put(&mut a, 3, F8, 0);
        put(&mut a, 3, FC, 9);
        relink_fc(&mut a, 0);
        assert_eq!(get(&a, 3, F8), 1, "f8 matched i, so f8 becomes next");
        assert_eq!(get(&a, 3, FC), 9, "and fc is left alone");

        // and when f8 does not name i, it is fc that is rewritten
        let mut b = array(5);
        put(&mut b, 0, FC, 1);
        put(&mut b, 1, F8, NULL);
        put(&mut b, 0, F4, 3);
        put(&mut b, 3, F8, 4);
        put(&mut b, 3, FC, 9);
        relink_fc(&mut b, 0);
        assert_eq!(get(&b, 3, F8), 4, "f8 did not match, so it is untouched");
        assert_eq!(get(&b, 3, FC), 1, "fc becomes next");
    }

    #[test]
    fn the_f8_leaf_mirrors_the_fc_leaf() {
        let mut a = array(4);
        put(&mut a, 0, F8, 1); // next
        put(&mut a, 1, FC, 2); // prev
        put(&mut a, 0, F4, 3); // carried
        put(&mut a, 3, F8, 0); // the backing test matches i
        relink_f8(&mut a, 0);
        assert_eq!(get(&a, 1, FC), 0, "rec[next].fc = i");
        assert_eq!(get(&a, 1, F4), 3, "rec[next].f4 = carried");
        assert_eq!(get(&a, 0, F8), 2, "rec[i].f8 = prev");
        assert_eq!(get(&a, 0, F4), 1, "rec[i].f4 = next");
        assert_eq!(get(&a, 2, F4), 0, "rec[prev].f4 = i");
        assert_eq!(get(&a, 3, F8), 1, "rec[q].f8 = next");
    }

    #[test]
    fn a_self_link_reads_the_original_fields_in_order() {
        // next == i: the writes to rec[next] land on rec[i], so the order of the
        // loads decides the result. The client reads prev from rec[i].f8 before
        // it overwrites it, then carried from rec[i].f4 (still the original),
        // then writes fc and f4.
        let mut a = array(4);
        put(&mut a, 0, FC, 0);
        put(&mut a, 0, F8, 2);
        put(&mut a, 0, F4, NULL);
        relink_fc(&mut a, 0);
        assert_eq!(get(&a, 0, FC), 2, "prev was read before the overwrite");
        assert_eq!(get(&a, 0, F4), 0, "carried was NULL, so f4 = next = 0");
        assert_eq!(get(&a, 2, F4), 0, "prev still gets its f4 pointed back");
    }

    #[test]
    fn the_untouched_words_of_a_record_survive() {
        let mut a = array(3);
        put(&mut a, 0, FC, 1);
        put(&mut a, 1, F8, NULL);
        put(&mut a, 0, F4, NULL);
        relink_fc(&mut a, 0);
        for k in 0..3 {
            assert_eq!(a[k * STRIDE], 0xa5, "record {k} word 0");
            assert_eq!(a[k * STRIDE + 0x10], 0x5a, "record {k} word 4");
            assert_eq!(a[k * STRIDE + 0x14], 0x5a, "record {k} word 5");
        }
    }
}
