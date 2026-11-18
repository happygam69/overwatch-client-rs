//! The client's own memory leaves, read from `Overwatch.exe`.
//!
//! These are the bodies the client uses where a compiler would emit a call to
//! its own runtime: they are ordinary functions in the image with a stable
//! address, so the port is a function and not a `memset` call.
//!
//! ## The region, and what in it is not ours
//!
//! Two clusters supply the client's memory work, and only part of each is
//! client code:
//!
//! | address | what it is | here? |
//! |---|---|---|
//! | `0x142efe2a0` | `copy_bytes`, the `rep movsb` leaf | [`copy_bytes`], verified |
//! | `0x142efe940` | `fill_raw`, the `rep stosb` leaf | [`fill_raw`], proved inside `fn/FillBytes` |
//! | `0x142efe2b0` | the CRT **memcpy**, 1,645 B of SSE/AVX dispatch | no: its large path calls `0x142efe2a0` |
//! | `0x142efe950` | the CRT **memset**, 904 B of SSE/AVX dispatch | no: its tail jumps into `0x142efe940` |
//! | `0x141c23430` | `zero_fill`, the client's own two-step fill | [`zero_fill`], verified |
//! | `0x141c233c0` | `fill_bytes`, the client's memset wrapper, 122 callers | [`fill_bytes`], verified |
//!
//! So the two CRT bodies are dispatch machinery around the leaves: they are why
//! the leaves are the provable part, not a gap in the port. Their neighbours in
//! the same region are not memory work at all - `0x141c234b0` installs a vtable
//! and calls a singleton's `[rax+0x40]` (the object-init class),
//! `0x141c234f0` spreads one byte per 64-byte record, and `0x141c235e0` is an
//! XOR obfuscation loop over ambient globals.

/// `0x141c23430`: zero `len` bytes at `dst`, in the client's two steps.
///
/// ```text
/// void *zero_fill(void *dst, uint32 len):
///     head = (len >> 2) << 2
///     tail = len & 3
///     if head != 0:  memset(dst, 0, head)
///     if tail != 0:  memset(dst + head, 0, tail)
///     return dst
/// ```
///
/// The split is the body's, not an optimisation: the first length is
/// `len & ~3`, the second is the low two bits, and the second call is given
/// `dst + head` rather than `dst`. `len` is a **u32** - the shift is 32-bit -
/// so a length above `0xffffffff` is not representable at all.
///
/// The client returns `dst` in `rax`, which is an arena address on one side of
/// the harness and a host address on the other; the unit's compared channel is
/// the destination, and the bytes past `len` are part of it (the leaf must not
/// touch them).
pub fn zero_fill(dst: &mut [u8], len: u32) {
    let head = ((len >> 2) as usize) * 4;
    let tail = (len & 3) as usize;
    if head != 0 {
        dst[..head].fill(0);
    }
    if tail != 0 {
        dst[head..head + tail].fill(0);
    }
}

/// `0x141bb83c0`: copy a NUL-terminated source into a bounded destination, then
/// zero the rest of the bound.
///
/// ```text
/// void *bounded_copy(char *dst, const char *src, uint32 n):
///     if src == 0 or src[0] == 0:            memset(dst, 0, n);        return dst
///     i = 0
///     while i < n:
///         dst[i] = src[i]
///         i += 1
///         if src[i] == 0:                    memset(dst + i, 0, n - i); return dst
///     return dst
/// ```
///
/// The source pointer is advanced as `src - dst` (`rdx = rdx - rcx`) and read as
/// `[rdx + rcx + 1]`, so the walk is one index into both buffers rather than two
/// pointers; the port uses the same single index. The zero fill is
/// [`zero_fill`], called with `n - i` bytes at `dst + i` - launched **after** the
/// NUL was copied, so the tail's first byte is the terminator.
///
/// **The source's extent is the declared pointee.** A source with no NUL inside
/// it makes the client read past the buffer, which the harness reports as an
/// undeclared read and rejects, so no such case can be recorded; the port reads
/// a byte past the slice as a terminator instead of faulting.
pub fn bounded_copy(dst: &mut [u8], src: &[u8], n: u32) {
    let n = n as usize;
    let mut at = 0usize;
    let mut left = n;
    let mut next = src.first().copied().unwrap_or(0);
    if next != 0 {
        loop {
            if left == 0 {
                return;
            }
            dst[at] = next;
            left -= 1;
            at += 1;
            next = src.get(at).copied().unwrap_or(0);
            if next == 0 {
                break;
            }
        }
    }
    if left != 0 {
        zero_fill(&mut dst[at..at + left], left as u32);
    }
}

/// `0x142efe2a0`: copy `count` bytes forward, one at a time.
///
/// ```text
/// copy_bytes(dst, src, count):
///     rdi = dst; rsi = src; rcx = count      ; both saved first
///     rep movsb
/// ```
///
/// Two details the caller cannot supply for itself:
///
/// - `rep movsb` with DF clear walks **up**, so overlapping ranges are not a
///   move: with `dst > src` every byte is read before it is overwritten and the
///   result repeats the first bytes, with `dst < src` the copy smears the last
///   ones. This is the client's behaviour, not `memmove`'s.
/// - `rdi`/`rsi` are non-volatile: the body pushes and pops them, so the leaf
///   is callable from code that keeps live pointers in them.
///
/// The port models one guest buffer, since `dst` and `src` are addresses in the
/// same memory and the overlap is the interesting case.
pub fn copy_bytes(buf: &mut [u8], dst: usize, src: usize, count: usize) {
    for i in 0..count {
        let byte = match buf.get(src + i) {
            Some(b) => *b,
            None => break,
        };
        match buf.get_mut(dst + i) {
            Some(slot) => *slot = byte,
            None => break,
        }
    }
}

/// `0x141c233c0`: `memset(dst, value, len)` in the client's two steps.
///
/// ```text
/// void *fill(void *dst, uint8 value, uint32 len):
///     dword = 0x01010101 * value           ; shl 8 / or, four times
///     head  = len >> 2                     ; dwords
///     tail  = len & 3
///     if head: rep stosd dst, dword        ; head dwords
///     if tail: memset(dst + head*4, value, tail)
///     return dst
/// ```
///
/// The tail is the CRT's own `memset` (`0x142efe950`, 904 bytes of AVX
/// dispatch) rather than a second loop here - the client calls it, and the call
/// site is what makes the two spans differ in shape. Its effect is a plain
/// store, so the port stores in the same two spans: `head` bytes four at a time
/// and `tail` bytes singly. The return value (`rax = dst`) is dropped, as
/// [`zero_fill`] drops its own.
pub fn fill_bytes(dst: &mut [u8], value: u8, len: u32) {
    let len = len as usize;
    let head = len & !3;
    let tail = len & 3;
    dst[..head].fill(value);
    dst[head..head + tail].fill(value);
}

/// `0x142efe940`: the bare byte fill, `rep stosb`.
///
/// ```text
/// fill_raw(dst, byte, count):
///     rdi = dst; al = byte; rcx = count
///     rep stosb
///     rax = r9              ; the caller's fifth argument, untouched
/// ```
///
/// The return is not this function's: it hands back whatever `r9` held on
/// entry, which is the CRT `memset`'s idiom for returning a caller-supplied
/// value (it is reached by the tail jumps inside `0x142efe950`). The port
/// fills and returns nothing.
pub fn fill_raw(dst: &mut [u8], byte: u8, count: usize) {
    // The client has no bound: `rep stosb` writes `count` bytes wherever they
    // land. The port's slice is the bound, so the clamp is explicit - and it is
    // the only decision this body makes.
    let n = if count < dst.len() { count } else { dst.len() };
    // `rep stosb` is a byte loop; writing it as one keeps the stride visible.
    for i in 0..n {
        dst[i] = byte;
    }
}

/// `0x141c233c0`: the byte fill - `len & ~3` bytes with a repeating 32-bit
/// pattern, then the low two bits through the client's `memset`.
///
/// ```text
/// void *byte_fill(dst, byte, len):
///     pattern = byte * 0x01010101                # b, b<<8|b, ... three shifts
///     if len >> 2:  fill len & ~3 bytes with pattern (rep stosd)
///     if len & 3:   memset(dst + (len & ~3), byte, len & 3)
///     return dst
/// ```
///
/// The leaf is the byte-valued twin of [`zero_fill`] (`0x141c23430`) and has the
/// same two-step shape: the head is `len & ~3` bytes written as dwords, the tail
/// is the low two bits written by the CRT from `dst + head`. The length is 32-bit
/// (the shift is `shr eax,2` on the low half of `r8d`), so a length above
/// `0xffffffff` is not representable.
pub fn byte_fill(dst: &mut [u8], byte: u8, len: u32) {
    let head = ((len >> 2) as usize) * 4;
    let tail = (len & 3) as usize;
    if head != 0 {
        dst[..head].fill(byte);
    }
    if tail != 0 {
        dst[head..head + tail].fill(byte);
    }
}

#[cfg(test)]
mod tests {
    use super::{bounded_copy, copy_bytes, fill_bytes, fill_raw};

    #[test]
    fn a_bounded_copy_is_the_string_then_zeros() {
        let mut dst = [0xAAu8; 8];
        bounded_copy(&mut dst, b"ab ", 8);
        assert_eq!(&dst, b"ab      ");
    }

    #[test]
    fn a_source_longer_than_the_bound_is_truncated_with_no_terminator() {
        let mut dst = [0xAAu8; 4];
        bounded_copy(&mut dst, b"abcdef ", 4);
        assert_eq!(&dst, b"abcd");
    }

    #[test]
    fn an_empty_source_zeroes_the_whole_bound() {
        let mut dst = [0xAAu8; 4];
        bounded_copy(&mut dst, b" ", 4);
        assert_eq!(&dst, b"    ");
        let mut dst = [0xAAu8; 4];
        bounded_copy(&mut dst, b"", 4);
        assert_eq!(&dst, b"    ");
    }

    #[test]
    fn a_zero_bound_writes_nothing() {
        let mut dst = [0xAAu8; 4];
        bounded_copy(&mut dst, b"ab ", 0);
        assert_eq!(dst, [0xAAu8; 4]);
    }

    #[test]
    fn a_source_with_no_nul_in_the_bound_still_terminates_at_it() {
        // the source's NUL is outside the bound but inside the slice
        let mut dst = [0xAAu8; 3];
        bounded_copy(&mut dst, b"abcd ", 3);
        assert_eq!(&dst, b"abc");
    }

    #[test]
    fn copy_bytes_is_a_forward_byte_copy() {
        let mut buf = *b"abcdefgh";
        copy_bytes(&mut buf, 0, 4, 4);
        assert_eq!(&buf, b"efghefgh", "disjoint ranges");
    }

    #[test]
    fn an_overlap_upwards_repeats_the_first_bytes() {
        let mut buf = *b"abcdefgh";
        copy_bytes(&mut buf, 1, 0, 7);
        assert_eq!(&buf, b"aaaaaaaa");
    }

    #[test]
    fn an_overlap_downwards_smears_the_last_byte() {
        let mut buf = *b"abcdefgh";
        copy_bytes(&mut buf, 0, 1, 7);
        // every step reads a byte the copy has not reached yet, so the tail
        // repeats rather than smearing: the last two bytes are h,h
        assert_eq!(&buf, b"bcdefghh");
    }

    #[test]
    fn copy_bytes_stops_at_the_end_of_the_buffer() {
        let mut buf = *b"abcd";
        copy_bytes(&mut buf, 2, 0, 10);
        assert_eq!(&buf, b"abab");
        let mut buf = *b"abcd";
        copy_bytes(&mut buf, 0, 2, 10);
        assert_eq!(&buf, b"cdcd");
    }

    #[test]
    fn fill_bytes_covers_both_spans() {
        for len in 0u32..9 {
            let mut dst = [0xAAu8; 8];
            fill_bytes(&mut dst, 0x5A, len);
            let want: Vec<u8> = std::iter::repeat_n(0x5Au8, len as usize)
                .chain(std::iter::repeat_n(0xAAu8, 8 - len as usize))
                .collect();
            assert_eq!(dst.to_vec(), want, "len {len}");
        }
    }

    #[test]
    fn fill_bytes_replicates_the_byte() {
        let mut dst = [0u8; 4];
        fill_bytes(&mut dst, 0xFF, 4);
        assert_eq!(
            dst, [0xFF; 4],
            "the dword replication is a plain store of 4"
        );
        let mut dst = [0xFFu8; 4];
        fill_bytes(&mut dst, 0, 4);
        assert_eq!(dst, [0u8; 4]);
    }

    #[test]
    fn fill_raw_fills_and_stops_at_the_buffer() {
        let mut dst = [0xAAu8; 6];
        fill_raw(&mut dst, 0x11, 4);
        assert_eq!(dst, [0x11, 0x11, 0x11, 0x11, 0xAA, 0xAA]);
        let mut dst = [0xAAu8; 2];
        fill_raw(&mut dst, 0x22, 9);
        assert_eq!(
            dst,
            [0x22, 0x22],
            "a count past the buffer stops at its end"
        );
        let mut dst = [0xAAu8; 2];
        fill_raw(&mut dst, 0x33, 0);
        assert_eq!(dst, [0xAA, 0xAA], "count zero writes nothing");
    }
}
