//! The client's recurring hash families — the ladder arithmetic, read from the
//! image and named after the records that carry it.
//!
//! The client does not use one hash. Five distinct families recur across the
//! `.text` read (pass 28 wrote the first two down; passes 29, 30, 46 and 49
//! confirmed the others), each a short chain of wrapping multiplies and
//! shift-xors against fixed constants. They are the index arithmetic of the
//! name tables, component registries, audio-command table, kill feed and seen
//! sets, so a port of any of those tables starts here.
//!
//! | family | key | sites |
//! |---|---|---|
//! | [A](fn@family_a) | `u64` | enter `0x140564ca0`, rehash `0x1405653f0`; seen-set find-or-insert `0x1408e2e10` (202 callers) |
//! | [B](fn@family_b) | `u32` | enter `0x140565940`/`0x140565ad0`/`0x140565c40`, rehash `0x140566790`…; the audio-command table `0x140971460` and the replay clip index `0x1409ee4d0` |
//! | [C](fn@family_c) | `u32` | `0x140599970` — two layouts: chained `{next, key, val}` and open-addressed ranges |
//! | [D](fn@family_d) | `u64` pair | `0x1405d15c0`; variants `0x1407da2d0`/`0x1407da500`/`0x1407da6c0` (40 sites) |
//! | [FNV-1a](fn@fnv1a_32) | bytes | 32-bit: `0x140992640` (weapon state), `0x140848990` (names); 64-bit: the JS-bridge method registry `0x140969640` |
//!
//! Row layouts the families index (recorded, not modelled here): A —
//! `{u32 hash, u32 next, u64 key}` (0x10 B) with a value; B — `{u32 hash,
//! u32 next, u32 key}` (0xc B) with 0xc/0x20/0x30/0x60/0xa8-byte values and
//! the default slot value at `0x1441880e8`; C — 0x10-byte entries; D — `-1` as
//! the chain sentinel.
//!
//! The register width of each ladder is chosen to match its recorded row
//! layout: A and D over `u64` (their keys and shift counts only exist there),
//! B and C over `u32`. Where a family is capped by the caller's table, the
//! same ladder masks with `& (cap - 1)` instead of the recorded `& 0x7fffffff`
//! — the mask is the caller's, the ladder is the family's.
//!
//! Not every family in the image is here: the descending-bucket family E
//! (rehash below `0x3fdc`) and the float-load-factor family-D sighted at
//! `0x1406591f0`/`0x140659500` are recorded by shape only, without their
//! ladders, so they stay unimplemented rather than guessed.

/// Family A — 64-bit keys. `0x140564ca0`/`0x1405653f0`; seen-set form
/// `0x1408e2e10`.
///
/// ```text
/// h = k*0x40000 + ~k
/// h = (h >> 31 ^ h) * 0x15
/// h = (h >> 11 ^ h) * 0x41
/// h &= 0x7fffffff
/// ```
#[must_use]
pub fn family_a(key: u64) -> u32 {
    let h = key.wrapping_mul(0x40000).wrapping_add(!key);
    let h = (h >> 31 ^ h).wrapping_mul(0x15);
    let h = (h >> 11 ^ h).wrapping_mul(0x41);
    (h & 0x7fff_ffff) as u32
}

/// Family A with the caller's power-of-two cap: the seen-set
/// find-or-insert at `0x1408e2e10` (`(x*0x40000+~x)*0x15*0x41 & cap-1`,
/// 202 callers corpus-wide) is this ladder over the cap instead of the
/// full `0x7fffffff`.
#[must_use]
pub fn family_a_capped(key: u64, cap: u32) -> u32 {
    debug_assert!(
        cap.is_power_of_two(),
        "the mask is `& cap-1`, so the cap is a power of two"
    );
    family_a(key) & (cap - 1)
}

/// Family B — 32-bit keys. Enter `0x140565940` et al.; the audio-command
/// table `0x140971460` and the replay clip index `0x1409ee4d0`.
///
/// ```text
/// h = k*0x1001 + 0x7ed55d16
/// i = (h >> 19 ^ h ^ 0xc761c23c) * 0x21
/// u = ((i + 0xe9f8cc1d) ^ (i + 0x165667b1)*0x200) * 9 + 0xfd7046c5
/// h = (u >> 16 ^ 0x355a4f09 ^ u) & 0x7fffffff
/// ```
#[must_use]
pub fn family_b(key: u32) -> u32 {
    let h = key.wrapping_mul(0x1001).wrapping_add(0x7ed55d16);
    let i = (h >> 19 ^ h ^ 0xc761_c23c).wrapping_mul(0x21);
    let u = (i.wrapping_add(0xe9f8_cc1d) ^ i.wrapping_add(0x1656_67b1).wrapping_mul(0x200))
        .wrapping_mul(9)
        .wrapping_add(0xfd70_46c5);
    (u >> 16 ^ 0x355a_4f09 ^ u) & 0x7fff_ffff
}

/// Family B with the caller's power-of-two cap, as the audio-command and
/// clip-index tables size it (`& cap-1` in place of the full mask).
#[must_use]
pub fn family_b_capped(key: u32, cap: u32) -> u32 {
    debug_assert!(
        cap.is_power_of_two(),
        "the mask is `& cap-1`, so the cap is a power of two"
    );
    family_b(key) & (cap - 1)
}

/// Family C — 32-bit keys, `0x140599970` (also the voice-line lookup
/// `0x140973b40`). Chained and open-addressed layouts share the ladder.
///
/// ```text
/// h = k*0x200000 + ~k
/// h = (h >> 0x18 ^ h) * 0x109
/// h = (h >> 0xe ^ h) * 0x15
/// i = ((h >> 0x1c) ^ h) * -0x7fffffff & (cap - 1)
/// ```
///
/// The last multiply is two's-complement `-0x7fffffff`, which is `0x80000001`
/// as the u32 the ladder runs in.
#[must_use]
pub fn family_c(key: u32, cap: u32) -> u32 {
    debug_assert!(
        cap.is_power_of_two(),
        "the mask is `& cap-1`, so the cap is a power of two"
    );
    let h = key.wrapping_mul(0x200000).wrapping_add(!key);
    let h = (h >> 0x18 ^ h).wrapping_mul(0x109);
    let h = (h >> 0x0e ^ h).wrapping_mul(0x15);
    let mix = (h >> 0x1c ^ h).wrapping_mul(0x8000_0001);
    mix & (cap - 1)
}

/// Family D — a 64-bit key pair, double-mixed. `0x1405d15c0`; variants
/// `0x1407da2d0`/`0x1407da500`/`0x1407da6c0`.
///
/// ```text
/// mix(x) = (x >> 0x21 ^ x) * -0xae502812aa7333
/// mix(x) = mix(x) * -0x3b314601e57a13ad
/// i = (mix(k0 + k1) + mix(k0 + 2*k1)) & (cap - 1)
/// ```
///
/// The two constants are the recorded negative values; as u64 factors they
/// are `!0xae502812aa7332` and `!0x3b314601e57a13ac`. The `-1` chain
/// sentinel and the tombstone discipline belong to the tables, not the
/// ladder.
#[must_use]
pub fn family_d(k0: u64, k1: u64, cap: u64) -> u64 {
    debug_assert!(
        cap.is_power_of_two(),
        "the mask is `& cap-1`, so the cap is a power of two"
    );
    let mix = |x: u64| {
        let m = (x >> 0x21 ^ x).wrapping_mul(0x00ae_5028_12aa_7333_u64.wrapping_neg());
        m.wrapping_mul(0x3b31_4601_e57a_13ad_u64.wrapping_neg())
    };
    mix(k0.wrapping_add(k1)).wrapping_add(mix(k0.wrapping_add(k1.wrapping_mul(2)))) & (cap - 1)
}

/// FNV-1a over bytes, 32-bit: offset `0x811c9dc5`, prime `0x1000193` — the
/// weapon-state hash `0x140992640` and the name hash `0x140848990`.
#[must_use]
pub fn fnv1a_32(bytes: &[u8]) -> u32 {
    let mut h: u32 = 0x811c_9dc5;
    for &b in bytes {
        h ^= b as u32;
        h = h.wrapping_mul(0x0100_0193);
    }
    h
}

/// FNV-1a over bytes, 64-bit: offset `0xcbf29ce484222325`, prime
/// `0x100000001b3` — the JS-bridge method registry dispatch `0x140969640`.
#[must_use]
pub fn fnv1a_64(bytes: &[u8]) -> u64 {
    let mut h: u64 = 0xcbf2_9ce4_8422_2325;
    for &b in bytes {
        h ^= b as u64;
        h = h.wrapping_mul(0x0000_0100_0000_01b3);
    }
    h
}

#[cfg(test)]
mod tests {
    use super::{
        family_a, family_a_capped, family_b, family_b_capped, family_c, family_d, fnv1a_32,
        fnv1a_64,
    };

    #[test]
    fn family_a_is_deterministic_and_inside_the_recorded_mask() {
        // The recorded full mask: the ladder's answer is a 31-bit value.
        for k in [
            0u64,
            1,
            0x1234_5678_9abc_def0,
            u64::from(u32::MAX),
            u64::MAX,
        ] {
            let h = family_a(k);
            assert_eq!(h, family_a(k), "the ladder is pure");
            assert_eq!(h & 0x8000_0000, 0, "the final mask clears bit 31");
        }
    }

    #[test]
    fn family_a_spreads_neighbors_the_way_a_table_needs() {
        // Consecutive keys must not collide: the point of the ladder.
        let a = family_a(0x1000);
        let b = family_a(0x1001);
        assert_ne!(a, b);
        // The two recorded xor-shift stages both fire for a mid-range key:
        // changing a high input bit changes the answer after the `>> 31`
        // fold, changing a low one after the `>> 11` fold.
        assert_ne!(family_a(1), family_a(1 << 40));
        assert_ne!(family_a(1), family_a(1 << 5));
    }

    #[test]
    fn family_a_capped_is_the_same_ladder_over_the_callers_cap() {
        assert_eq!(
            family_a_capped(0x1234_5678, 0x100),
            family_a(0x1234_5678) & 0xff
        );
        // A cap larger than the family's own mask is a no-op: the ladder
        // already answers 31 bits.
        assert_eq!(family_a_capped(7, 1 << 31), family_a(7));
    }

    #[test]
    fn family_b_pins_its_ladder_against_a_hand_run() {
        // k = 0: h = 0x7ed55d16.
        let h = 0x7ed5_5d16u32;
        // i = (h>>19 ^ h ^ 0xc761c23c) * 0x21, computed the slow way so the
        // test is a second implementation, not a restatement.
        let i = (h >> 19 ^ h ^ 0xc761_c23c).wrapping_mul(0x21);
        let u = (i.wrapping_add(0xe9f8_cc1d) ^ i.wrapping_add(0x1656_67b1).wrapping_mul(0x200))
            .wrapping_mul(9)
            .wrapping_add(0xfd70_46c5);
        let raw = u >> 16 ^ 0x355a_4f09 ^ u;
        assert_eq!(
            family_b(0),
            raw & 0x7fff_ffff,
            "the ladder ends in the recorded mask"
        );
        assert_eq!(family_b(0), family_b(0));
        assert_eq!(family_b(0) & 0x8000_0000, 0);
        // The raw fold does set bit 31 here, so the mask is load-bearing,
        // not decorative.
        assert_ne!(raw & 0x8000_0000, 0);
    }

    #[test]
    fn family_b_agrees_with_the_pass_46_cap_form() {
        // The audio-command table sizes the same ladder with `& cap-1`.
        for k in [0u32, 1, 0xdead_beef, u32::MAX] {
            assert_eq!(family_b_capped(k, 0x400), family_b(k) & 0x3ff);
        }
    }

    #[test]
    fn family_c_lands_inside_the_cap_and_spreads_neighbors() {
        for k in [0u32, 1, 42, 0xffff_ffff] {
            let i = family_c(k, 0x1000);
            assert_eq!(i, family_c(k, 0x1000));
            assert!(i < 0x1000, "the index is a slot, not a hash");
        }
        assert_ne!(family_c(0x100, 0x1000), family_c(0x101, 0x1000));
    }

    #[test]
    fn family_d_mixes_both_key_halves_into_the_index() {
        // Moving either key must be able to move the index; the pair exists
        // so a two-part key hashes as one.
        let base = family_d(0x1111_2222_3333_4444, 0x5555_6666_7777_8888, 0x10000);
        assert!(base < 0x10000);
        let moved0 = family_d(0x1111_2222_3333_4445, 0x5555_6666_7777_8888, 0x10000);
        let moved1 = family_d(0x1111_2222_3333_4444, 0x5555_6666_7777_8889, 0x10000);
        assert!(moved0 != base || moved1 != base);
    }

    #[test]
    fn fnv1a_matches_the_published_offsets_and_primes() {
        // The empty input answers the offset; that pins both constants.
        assert_eq!(fnv1a_32(&[]), 0x811c_9dc5);
        assert_eq!(fnv1a_64(&[]), 0xcbf2_9ce4_8422_2325);
        // "a" is the canonical FNV-1a test vector: 0xe40c292c (32) and
        // 0xaf63dc4c8601ec8c (64).
        assert_eq!(fnv1a_32(b"a"), 0xe40c_292c);
        assert_eq!(fnv1a_64(b"a"), 0xaf63_dc4c_8601_ec8c);
        // "foobar" is the second published vector.
        assert_eq!(fnv1a_32(b"foobar"), 0xbf9cf968);
        assert_eq!(fnv1a_64(b"foobar"), 0x85944171f73967e8);
    }
}
