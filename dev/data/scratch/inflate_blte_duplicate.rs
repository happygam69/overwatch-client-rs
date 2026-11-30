//! The client's own zlib 1.3 inflate (`Overwatch.exe` `0x1425233d0`),
//! ported operation for operation from the current image.
//!
//! The client's BLTE `Z` block reader (`BlteBlockReadZlib`, `0x1424d7ca0`)
//! drives this function through a `z_stream` and the client's
//! `inflateInit2_` (`0x142524d90`). The shipped `flate2` decoder is a
//! reference-derived implementation, not a port of that body; this module is.
//!
//! ## The client's address space
//!
//! The client's structs carry absolute pointers. To make the port testable
//! and memory-safe, every pointer is stored as `base + offset` into one
//! contiguous byte buffer:
//!
//! * `strm` is the 0x58-byte `z_stream` (`next_in`, `avail_in`, `total_in`,
//!   `next_out`, `avail_out`, `total_out`, `msg`, `state`, `zalloc`, `zfree`,
//!   `opaque`, `data_type`, `adler`, `reserved`);
//! * the inflate state is the 0x1bf0-byte `inflate_state` (zlib 1.3 layout,
//!   Windows x64 `long` = 4 bytes);
//! * the window, the input and the output are slices of the same buffer.
//!
//! `inflate(buf, base, strm_off, flush)` resolves a stored pointer `p` as
//! `p - base`. The harness probe assigns `base` to its own buffer's address,
//! so both sides see the same struct bytes.
//!
//! ## Read evidence
//!
//! * `inflate` `0x1425233d0`: the mode jump table at `0x142524c8c` (32
//!   entries, base `0x140000000`), the LOAD/RESTORE/NEEDBITS/PULLBYTE
//!   macros, and every handler from HEAD to SYNC.
//! * `inflate_table` `0x142528700`: the Huffman table builder (CODES/LENS/
//!   DISTS), with `lbase`/`lext` at `0x143477780`/`0x1434777c0` and
//!   `dbase`/`dext` at `0x143477800`/`0x143477840`.
//! * `inflate_fast` `0x142528cc0`: the fast path, called with
//!   `have >= 6 && left >= 258`.
//! * `updatewindow` `0x142525030`, `crc32` `0x142528250`, `adler32`
//!   `0x142527e70`.
//! * The fixed tables at `0x143475650` (512 length entries) and
//!   `0x143475e50` (32 distance entries); the code-length order table at
//!   `0x143475ed0`.

/// The client's `inflate_state` size (`inflateInit2_` allocates `0x1bf0`).
pub const INFLATE_STATE_SIZE: usize = 0x1bf0;
/// The client's `z_stream` size (the `stream_size` check in `inflateInit2_`).
pub const ZSTREAM_SIZE: usize = 0x58;

// ---------------------------------------------------------------------------
// z_stream offsets
// ---------------------------------------------------------------------------
const Z_NEXT_IN: usize = 0x00;
const Z_AVAIL_IN: usize = 0x08;
const Z_TOTAL_IN: usize = 0x0c;
const Z_NEXT_OUT: usize = 0x10;
const Z_AVAIL_OUT: usize = 0x18;
const Z_TOTAL_OUT: usize = 0x1c;
const Z_MSG: usize = 0x20;
const Z_STATE: usize = 0x28;
const Z_ZALLOC: usize = 0x30;
const Z_ZFREE: usize = 0x38;
const Z_OPAQUE: usize = 0x40;
const Z_DATA_TYPE: usize = 0x48;
const Z_ADLER: usize = 0x4c;
const Z_RESERVED: usize = 0x50;

// ---------------------------------------------------------------------------
// inflate_state offsets (zlib 1.3, Windows x64: long = 4 bytes)
// ---------------------------------------------------------------------------
const S_STRM: usize = 0x00;
const S_MODE: usize = 0x08;
const S_LAST: usize = 0x0c;
const S_WRAP: usize = 0x10;
const S_HAVEDICT: usize = 0x14;
const S_FLAGS: usize = 0x18;
const S_DMAX: usize = 0x1c;
const S_CHECK: usize = 0x20;
const S_TOTAL: usize = 0x24;
const S_HEAD: usize = 0x28;
const S_WBITS: usize = 0x30;
const S_WSIZE: usize = 0x34;
const S_WHAVE: usize = 0x38;
const S_WNEXT: usize = 0x3c;
const S_WINDOW: usize = 0x40;
const S_HOLD: usize = 0x48;
const S_BITS: usize = 0x4c;
const S_LENGTH: usize = 0x50;
const S_OFFSET: usize = 0x54;
const S_EXTRA: usize = 0x58;
const S_LENCODE: usize = 0x60;
const S_DISTCODE: usize = 0x68;
const S_LENBITS: usize = 0x70;
const S_DISTBITS: usize = 0x74;
const S_NCODE: usize = 0x78;
const S_NLEN: usize = 0x7c;
const S_NDIST: usize = 0x80;
const S_HAVE: usize = 0x84;
const S_NEXT: usize = 0x88;
const S_LENS: usize = 0x90;
const S_WORK: usize = 0x310;
const S_CODES: usize = 0x550;
const S_SANE: usize = 0x1be0;
const S_BACK: usize = 0x1be4;
const S_WAS: usize = 0x1be8;

// Mode codes (zlib's inflate_mode).
const HEAD: u32 = 0x3f34;
const FLAGS: u32 = 0x3f35;
const TIME: u32 = 0x3f36;
const OS: u32 = 0x3f37;
const EXLEN: u32 = 0x3f38;
const EXTRA: u32 = 0x3f39;
const NAME: u32 = 0x3f3a;
const COMMENT: u32 = 0x3f3b;
const HCRC: u32 = 0x3f3c;
const DICTID: u32 = 0x3f3d;
const DICT: u32 = 0x3f3e;
const TYPE: u32 = 0x3f3f;
const TYPEDO: u32 = 0x3f40;
const STORED: u32 = 0x3f41;
const COPY_: u32 = 0x3f42;
const COPY: u32 = 0x3f43;
const TABLE: u32 = 0x3f44;
const LENLENS: u32 = 0x3f45;
const CODELENS: u32 = 0x3f46;
const LEN_: u32 = 0x3f47;
const LEN: u32 = 0x3f48;
const LENEXT: u32 = 0x3f49;
const DIST: u32 = 0x3f4a;
const DISTEXT: u32 = 0x3f4b;
const MATCH: u32 = 0x3f4c;
const LIT: u32 = 0x3f4d;
const CHECK: u32 = 0x3f4e;
const LENGTH: u32 = 0x3f4f;
const DONE: u32 = 0x3f50;
const BAD: u32 = 0x3f51;
const MEM: u32 = 0x3f52;
const SYNC: u32 = 0x3f53;

// Return codes.
const Z_OK: i32 = 0;
const Z_STREAM_END: i32 = 1;
const Z_NEED_DICT: i32 = 2;
const Z_STREAM_ERROR: i32 = -2;
const Z_DATA_ERROR: i32 = -3;
const Z_MEM_ERROR: i32 = -4;
const Z_BUF_ERROR: i32 = -5;

// Flush values.
const Z_NO_FLUSH: i32 = 0;
const Z_PARTIAL_FLUSH: i32 = 1;
const Z_FINISH: i32 = 4;

const MAX_WBITS: u32 = 15;

/// A contiguous byte buffer holding the client's structs, with every pointer
/// stored as `base + offset`.
thread_local! {
    static DEPTH: std::cell::Cell<usize> = const { std::cell::Cell::new(0) };
}

struct DepthGuard;
impl DepthGuard {
    fn enter() -> Self {
        let d = DEPTH.with(|d| { let v = d.get() + 1; d.set(v); v });
        if d > 60 { eprintln!("DEEP {}
{}", d, std::backtrace::Backtrace::force_capture()); }
        DEPTH.with(|d| d.set(d.get()));
        DepthGuard
    }
}
impl Drop for DepthGuard {
    fn drop(&mut self) {
        DEPTH.with(|d| d.set(d.get() - 1));
    }
}

struct Mem<'a> {
    buf: &'a mut [u8],
    base: u64,
}

impl<'a> Mem<'a> {
    fn new(buf: &'a mut [u8], base: u64) -> Self {
        Mem { buf, base }
    }

    #[inline]
    fn u8(&self, off: usize) -> u8 {
        self.buf[off]
    }
    #[inline]
    fn u16(&self, off: usize) -> u16 {
        u16::from_le_bytes(self.buf[off..off + 2].try_into().unwrap())
    }
    #[inline]
    fn u32(&self, off: usize) -> u32 {
        u32::from_le_bytes(self.buf[off..off + 4].try_into().unwrap())
    }
    #[inline]
    fn u64(&self, off: usize) -> u64 {
        u64::from_le_bytes(self.buf[off..off + 8].try_into().unwrap())
    }
    #[inline]
    fn set_u8(&mut self, off: usize, v: u8) {
        self.buf[off] = v;
    }
    #[inline]
    fn set_u16(&mut self, off: usize, v: u16) {
        self.buf[off..off + 2].copy_from_slice(&v.to_le_bytes());
    }
    #[inline]
    fn set_u32(&mut self, off: usize, v: u32) {
        self.buf[off..off + 4].copy_from_slice(&v.to_le_bytes());
    }
    #[inline]
    fn set_u64(&mut self, off: usize, v: u64) {
        self.buf[off..off + 8].copy_from_slice(&v.to_le_bytes());
    }
    /// Resolve a stored pointer to a buffer offset. A NULL pointer resolves
    /// to offset 0; no live struct sits at offset 0 (the `z_stream` is there,
    /// and only `state->strm` points at it, compared as a raw value).
    ///
    /// The client's fixed Huffman tables are image constants, not buffer
    /// data; those pointers are returned unchanged so `code_at` can resolve
    /// them against `FIXED_CODES`.
    #[inline]
    fn ptr(&self, off: usize) -> usize {
        let p = self.u64(off) as usize;
        if p == 0 {
            return 0;
        }
        if p >= 0x143475650 && p < 0x143475ed0 {
            return p;
        }
        (p - self.base as usize) as usize
    }
    /// Store `base + target` as a pointer.
    #[inline]
    fn set_ptr(&mut self, off: usize, target: usize) {
        self.set_u64(off, self.base + target as u64);
    }
    #[inline]
    fn bytes(&mut self, off: usize, len: usize) -> &mut [u8] {
        &mut self.buf[off..off + len]
    }
}

/// The client's `code` entry: `op`, `bits`, `val`.
#[derive(Clone, Copy)]
struct Code {
    op: u8,
    bits: u8,
    val: u16,
}

impl Code {
    fn read(m: &Mem, off: usize) -> Code {
        Code {
            op: m.u8(off),
            bits: m.u8(off + 1),
            val: m.u16(off + 2),
        }
    }
    fn write(m: &mut Mem, off: usize, c: Code) {
        m.set_u8(off, c.op);
        m.set_u8(off + 1, c.bits);
        m.set_u16(off + 2, c.val);
    }
}

/// Read one `code` entry. The client's fixed tables live in the image at
/// `FIXED_LENCODE_ADDR`; the port keeps them in `FIXED_CODES` and resolves
/// those image addresses here, so the same `base + offset` model covers both
/// the buffer-resident dynamic tables and the static fixed tables.
fn code_at(m: &Mem, off: usize) -> Code {
    let _g = DepthGuard::enter();
    let lo = FIXED_LENCODE_ADDR as usize;
    let hi = lo + FIXED_CODES.len() * 4;
    if off >= lo && off < hi {
        let v = FIXED_CODES[(off - lo) / 4];
        Code {
            op: (v & 0xff) as u8,
            bits: ((v >> 8) & 0xff) as u8,
            val: (v >> 16) as u16,
        }
    } else {
        code_at(m, off)
    }
}

// ---------------------------------------------------------------------------
// crc32 (`0x142528250`)
// ---------------------------------------------------------------------------

/// The client's CRC-32 table (polynomial `0xedb88320`), at `0x143476200`.
fn crc32_table() -> &'static [u32; 256] {
    static TABLE: std::sync::OnceLock<[u32; 256]> = std::sync::OnceLock::new();
    TABLE.get_or_init(|| {
        let mut t = [0u32; 256];
        for (n, slot) in t.iter_mut().enumerate() {
            let mut c = n as u32;
            for _ in 0..8 {
                c = if c & 1 != 0 { 0xedb8_8320 ^ (c >> 1) } else { c >> 1 };
            }
            *slot = c;
        }
        t
    })
}

/// `crc32(crc, buf, len)` — the client's `0x142528250`.
///
/// The client reads `crc` as a 32-bit value, complements it, walks the table,
/// and complements the result. The table is the standard CRC-32 polynomial.
fn crc32(mut crc: u32, buf: &[u8]) -> u32 {
    let t = crc32_table();
    crc = !crc;
    for &b in buf {
        crc = t[((crc ^ u32::from(b)) & 0xff) as usize] ^ (crc >> 8);
    }
    !crc
}

// ---------------------------------------------------------------------------
// adler32 (`0x142527e70`)
// ---------------------------------------------------------------------------

const ADLER_BASE: u32 = 65521;
const ADLER_NMAX: u32 = 5552;

/// `adler32(adler, buf, len)` — the client's `0x142527e70`.
fn adler32(adler: u32, buf: &[u8]) -> u32 {
    let mut s1 = adler & 0xffff;
    let mut s2 = (adler >> 16) & 0xffff;
    if buf.is_empty() {
        return 1;
    }
    let mut pos = 0;
    while pos < buf.len() {
        let n = ADLER_NMAX.min((buf.len() - pos) as u32) as usize;
        for &b in &buf[pos..pos + n] {
            s1 += u32::from(b);
            s2 += s1;
        }
        s1 %= ADLER_BASE;
        s2 %= ADLER_BASE;
        pos += n;
    }
    (s2 << 16) | s1
}

// ---------------------------------------------------------------------------
// updatewindow (`0x142525030`)
// ---------------------------------------------------------------------------

/// `updatewindow(strm, end, copy)` — the client's `0x142525030`.
///
/// Copies the last `copy` bytes before `end` into the window. Returns 0 on
/// success, 1 on a window allocation failure. The port requires a preloaded
/// window (`state->window != 0`); allocation through `zalloc` is not
/// modelled.
fn updatewindow(m: &mut Mem, strm: usize, end: usize, copy: usize) -> i32 {
    let state = m.ptr(strm + Z_STATE);
    let window = m.ptr(state + S_WINDOW);
    if window == 0 {
        // The client allocates `1 << wbits` here. The port has no allocator:
        // the shipped path always preloads a window.
        return 1;
    }
    let wsize = m.u32(state + S_WSIZE) as usize;
    let wsize = if wsize == 0 {
        let w = 1usize << m.u32(state + S_WBITS);
        m.set_u32(state + S_WSIZE, w as u32);
        m.set_u32(state + S_WHAVE, 0);
        w
    } else {
        wsize
    };
    if copy >= wsize {
        let src = end - wsize;
        m.buf.copy_within(src..src + wsize, window);
        m.set_u32(state + S_WNEXT, 0);
        m.set_u32(state + S_WHAVE, wsize as u32);
    } else {
        let mut wnext = m.u32(state + S_WNEXT) as usize;
        let mut whave = m.u32(state + S_WHAVE) as usize;
        let n = (wsize - wnext).min(copy);
        let src = end - copy;
        m.buf.copy_within(src..src + n, window + wnext);
        if copy > n {
            let rest = copy - n;
            m.buf.copy_within(src + n..src + n + rest, window);
            wnext = rest;
        } else {
            wnext += n;
            if wnext == wsize {
                wnext = 0;
            }
        }
        m.set_u32(state + S_WNEXT, wnext as u32);
        if whave < wsize {
            whave += n;
            if whave > wsize {
                whave = wsize;
            }
        }
        m.set_u32(state + S_WHAVE, whave as u32);
    }
    0
}

// ---------------------------------------------------------------------------
// inflate_table (`0x142528700`)
// ---------------------------------------------------------------------------

const MAXBITS: usize = 15;
const ENOUGH_LENS: usize = 852;
const ENOUGH_DISTS: usize = 592;

const LBASE: [u16; 31] = [
    3, 4, 5, 6, 7, 8, 9, 10, 11, 13, 15, 17, 19, 23, 27, 31, 35, 43, 51, 59,
    67, 83, 99, 115, 131, 163, 195, 227, 258, 0, 0,
];
const LEXT: [u16; 31] = [
    16, 16, 16, 16, 16, 16, 16, 16, 17, 17, 17, 17, 18, 18, 18, 18, 19, 19,
    19, 19, 20, 20, 20, 20, 21, 21, 21, 21, 16, 198, 203,
];
const DBASE: [u16; 32] = [
    1, 2, 3, 4, 5, 7, 9, 13, 17, 25, 33, 49, 65, 97, 129, 193, 257, 385, 513,
    769, 1025, 1537, 2049, 3073, 4097, 6145, 8193, 12289, 16385, 24577, 0, 0,
];
const DEXT: [u16; 32] = [
    16, 16, 16, 16, 17, 17, 18, 18, 19, 19, 20, 20, 21, 21, 22, 22, 23, 23,
    24, 24, 25, 25, 26, 26, 27, 27, 28, 28, 29, 29, 64, 64,
];

/// `inflate_table(type, lens, codes, table*, bits*, work*)` — the client's
/// `0x142528700`. Returns 0 on success, -1 on an over-subscribed or incomplete
/// code set, 1 on a table-space overflow.
///
/// `lens`, `work` and the table are buffer offsets. The client passes
/// `state->lens`, `state->work` and `&state->lencode` / `&state->distcode`.
fn inflate_table(
    m: &mut Mem,
    ty: u32,
    lens: usize,
    codes: usize,
    table_ptr: usize,
    bits_ptr: usize,
    work: usize,
) -> i32 {
    let _g = DepthGuard::enter();
    let mut count = [0u16; MAXBITS + 1];
    let mut offs = [0u16; MAXBITS + 1];

    /* accumulate lengths for codes */
    for sym in 0..codes {
        let len = m.u16(lens + sym * 2) as usize;
        count[len] = count[len].wrapping_add(1);
    }

    /* bound code lengths, force root to be within code lengths */
    let mut root = m.u32(bits_ptr);
    let mut max = MAXBITS;
    while max >= 1 && count[max] == 0 {
        max -= 1;
    }
    if root > max as u32 {
        root = max as u32;
    }
    if max == 0 {
        /* no symbols to code at all */
        let here = Code { op: 64, bits: 1, val: 0 };
        let t = m.ptr(table_ptr);
        Code::write(m, t, here);
        m.set_ptr(table_ptr, t + 4);
        let t = m.ptr(table_ptr);
        Code::write(m, t, here);
        m.set_ptr(table_ptr, t + 4);
        m.set_u32(bits_ptr, 1);
        return 0;
    }
    let mut min = 1;
    while min < max && count[min] == 0 {
        min += 1;
    }
    if root < min as u32 {
        root = min as u32;
    }

    /* check for an over-subscribed or incomplete set of lengths */
    let mut left: i32 = 1;
    for len in 1..=MAXBITS {
        left <<= 1;
        left -= i32::from(count[len]);
        if left < 0 {
            return -1;
        }
    }
    if left > 0 && (ty == 0 || max != 1) {
        return -1;
    }

    /* generate offsets into symbol table for sorting by length */
    offs[1] = 0;
    for len in 1..MAXBITS {
        offs[len + 1] = offs[len] + count[len];
    }
    /* sort symbols by length, by symbol order within each length */
    for sym in 0..codes {
        let len = m.u16(lens + sym * 2) as usize;
        if len != 0 {
            let off = offs[len] as usize;
            m.set_u16(work + off * 2, sym as u16);
            offs[len] = offs[len].wrapping_add(1);
        }
    }

    /* set up for code decoding */
    let match_: u16 = match ty {
        0 => 20,
        1 => 257,
        _ => 0,
    };
    let base_off: Option<usize> = match ty {
        0 => Some(work),
        1 => None,
        _ => None,
    };
    let extra_off: Option<usize> = match ty {
        0 => Some(work),
        1 => None,
        _ => None,
    };
    let base_table: &[u16] = match ty {
        1 => &LBASE,
        2 => &DBASE,
        _ => &[],
    };
    let extra_table: &[u16] = match ty {
        1 => &LEXT,
        2 => &DEXT,
        _ => &[],
    };

    /* initialize state for loop */
    let mut huff: u32 = 0;
    let mut sym: usize = 0;
    let mut len = min;
    let mut next = m.ptr(table_ptr);
    let mut curr = root;
    let mut drop: u32 = 0;
    let mut low: u32 = u32::MAX;
    let mut used: usize = 1 << root;
    let mask: u32 = (1 << root) - 1;

    if (ty == 1 && used > ENOUGH_LENS) || (ty == 2 && used > ENOUGH_DISTS) {
        return 1;
    }

    /* process all codes and make table entries */
    loop {
        /* create table entry */
        let w = m.u16(work + sym * 2);
        let here = if u32::from(w) + 1 < u32::from(match_) {
            Code { op: 0, bits: (len as u32 - drop) as u8, val: w }
        } else if u32::from(w) >= u32::from(match_) {
            let idx = w as usize - match_ as usize;
            let (op, val) = match ty {
                0 => (0u8, 0u16),
                _ => {
                    let ev = if ty == 1 { LEXT[idx] } else { DEXT[idx] };
                    let bv = if ty == 1 { LBASE[idx] } else { DBASE[idx] };
                    (ev as u8, bv)
                }
            };
            Code { op, bits: (len as u32 - drop) as u8, val }
        } else {
            Code { op: 32 + 64, bits: (len as u32 - drop) as u8, val: 0 }
        };

        /* replicate for those indices with low len bits equal to huff */
        let incr: u32 = 1 << (len as u32 - drop);
        let fill: usize = 1 << curr;
        let min_fill = fill;
        let mut f = fill;
        loop {
            f -= incr as usize;
            Code::write(m, next + (((huff >> drop) as usize) + f) * 4, here);
            if f == 0 {
                break;
            }
        }

        /* backwards increment the len-bit code huff */
        let mut incr2: u32 = 1 << (len as u32 - 1);
        while huff & incr2 != 0 {
            incr2 >>= 1;
        }
        if incr2 != 0 {
            huff &= incr2 - 1;
            huff += incr2;
        } else {
            huff = 0;
        }

        /* go to next symbol, update count, len */
        sym += 1;
        count[len] -= 1;
        if count[len] == 0 {
            if len == max {
                break;
            }
            let sym_val = m.u16(work + sym * 2) as usize;
            len = m.u16(lens + sym_val * 2) as usize;
        }

        /* create new sub-table if needed */
        if (len as u32) > root && (huff & mask) != low {
            /* if first time, transition to sub-tables */
            if drop == 0 {
                drop = root;
            }

            /* increment past last table */
            next += min_fill * 4;

            /* determine length of next table */
            curr = len as u32 - drop;
            let mut left2: i32 = 1 << curr;
            while len < max {
                left2 -= i32::from(count[len]);
                if left2 <= 0 {
                    break;
                }
                curr += 1;
                len += 1;
                left2 <<= 1;
            }

            /* check for enough space */
            used += 1 << curr;
            if (ty == 1 && used > ENOUGH_LENS) || (ty == 2 && used > ENOUGH_DISTS) {
                return 1;
            }

            /* point entry in root table to sub-table */
            low = huff & mask;
            let t = m.ptr(table_ptr);
            Code::write(
                m,
                t + (low as usize) * 4,
                Code {
                    op: curr as u8,
                    bits: root as u8,
                    val: ((next - t) / 4) as u16,
                },
            );
        }
    }

    /* fill in remaining table entry if code is incomplete */
    if huff != 0 {
        let here = Code {
            op: 64,
            bits: (len as u32 - drop) as u8,
            val: 0,
        };
        Code::write(m, next + (huff as usize) * 4, here);
    }

    /* set return parameters */
    let _ = (base_off, extra_off, base_table, extra_table);
    m.set_ptr(table_ptr, next + used * 4);
    m.set_u32(bits_ptr, root);
    0
}
pub static FIXED_CODES: [u32; 544] = [
    0x00000760, 0x00500800, 0x00100800, 0x00730814, 0x001f0712, 0x00700800, 0x00300800, 0x00c00900,
    0x000a0710, 0x00600800, 0x00200800, 0x00a00900, 0x00000800, 0x00800800, 0x00400800, 0x00e00900,
    0x00060710, 0x00580800, 0x00180800, 0x00900900, 0x003b0713, 0x00780800, 0x00380800, 0x00d00900,
    0x00110711, 0x00680800, 0x00280800, 0x00b00900, 0x00080800, 0x00880800, 0x00480800, 0x00f00900,
    0x00040710, 0x00540800, 0x00140800, 0x00e30815, 0x002b0713, 0x00740800, 0x00340800, 0x00c80900,
    0x000d0711, 0x00640800, 0x00240800, 0x00a80900, 0x00040800, 0x00840800, 0x00440800, 0x00e80900,
    0x00080710, 0x005c0800, 0x001c0800, 0x00980900, 0x00530714, 0x007c0800, 0x003c0800, 0x00d80900,
    0x00170712, 0x006c0800, 0x002c0800, 0x00b80900, 0x000c0800, 0x008c0800, 0x004c0800, 0x00f80900,
    0x00030710, 0x00520800, 0x00120800, 0x00a30815, 0x00230713, 0x00720800, 0x00320800, 0x00c40900,
    0x000b0711, 0x00620800, 0x00220800, 0x00a40900, 0x00020800, 0x00820800, 0x00420800, 0x00e40900,
    0x00070710, 0x005a0800, 0x001a0800, 0x00940900, 0x00430714, 0x007a0800, 0x003a0800, 0x00d40900,
    0x00130712, 0x006a0800, 0x002a0800, 0x00b40900, 0x000a0800, 0x008a0800, 0x004a0800, 0x00f40900,
    0x00050710, 0x00560800, 0x00160800, 0x00000840, 0x00330713, 0x00760800, 0x00360800, 0x00cc0900,
    0x000f0711, 0x00660800, 0x00260800, 0x00ac0900, 0x00060800, 0x00860800, 0x00460800, 0x00ec0900,
    0x00090710, 0x005e0800, 0x001e0800, 0x009c0900, 0x00630714, 0x007e0800, 0x003e0800, 0x00dc0900,
    0x001b0712, 0x006e0800, 0x002e0800, 0x00bc0900, 0x000e0800, 0x008e0800, 0x004e0800, 0x00fc0900,
    0x00000760, 0x00510800, 0x00110800, 0x00830815, 0x001f0712, 0x00710800, 0x00310800, 0x00c20900,
    0x000a0710, 0x00610800, 0x00210800, 0x00a20900, 0x00010800, 0x00810800, 0x00410800, 0x00e20900,
    0x00060710, 0x00590800, 0x00190800, 0x00920900, 0x003b0713, 0x00790800, 0x00390800, 0x00d20900,
    0x00110711, 0x00690800, 0x00290800, 0x00b20900, 0x00090800, 0x00890800, 0x00490800, 0x00f20900,
    0x00040710, 0x00550800, 0x00150800, 0x01020810, 0x002b0713, 0x00750800, 0x00350800, 0x00ca0900,
    0x000d0711, 0x00650800, 0x00250800, 0x00aa0900, 0x00050800, 0x00850800, 0x00450800, 0x00ea0900,
    0x00080710, 0x005d0800, 0x001d0800, 0x009a0900, 0x00530714, 0x007d0800, 0x003d0800, 0x00da0900,
    0x00170712, 0x006d0800, 0x002d0800, 0x00ba0900, 0x000d0800, 0x008d0800, 0x004d0800, 0x00fa0900,
    0x00030710, 0x00530800, 0x00130800, 0x00c30815, 0x00230713, 0x00730800, 0x00330800, 0x00c60900,
    0x000b0711, 0x00630800, 0x00230800, 0x00a60900, 0x00030800, 0x00830800, 0x00430800, 0x00e60900,
    0x00070710, 0x005b0800, 0x001b0800, 0x00960900, 0x00430714, 0x007b0800, 0x003b0800, 0x00d60900,
    0x00130712, 0x006b0800, 0x002b0800, 0x00b60900, 0x000b0800, 0x008b0800, 0x004b0800, 0x00f60900,
    0x00050710, 0x00570800, 0x00170800, 0x00000840, 0x00330713, 0x00770800, 0x00370800, 0x00ce0900,
    0x000f0711, 0x00670800, 0x00270800, 0x00ae0900, 0x00070800, 0x00870800, 0x00470800, 0x00ee0900,
    0x00090710, 0x005f0800, 0x001f0800, 0x009e0900, 0x00630714, 0x007f0800, 0x003f0800, 0x00de0900,
    0x001b0712, 0x006f0800, 0x002f0800, 0x00be0900, 0x000f0800, 0x008f0800, 0x004f0800, 0x00fe0900,
    0x00000760, 0x00500800, 0x00100800, 0x00730814, 0x001f0712, 0x00700800, 0x00300800, 0x00c10900,
    0x000a0710, 0x00600800, 0x00200800, 0x00a10900, 0x00000800, 0x00800800, 0x00400800, 0x00e10900,
    0x00060710, 0x00580800, 0x00180800, 0x00910900, 0x003b0713, 0x00780800, 0x00380800, 0x00d10900,
    0x00110711, 0x00680800, 0x00280800, 0x00b10900, 0x00080800, 0x00880800, 0x00480800, 0x00f10900,
    0x00040710, 0x00540800, 0x00140800, 0x00e30815, 0x002b0713, 0x00740800, 0x00340800, 0x00c90900,
    0x000d0711, 0x00640800, 0x00240800, 0x00a90900, 0x00040800, 0x00840800, 0x00440800, 0x00e90900,
    0x00080710, 0x005c0800, 0x001c0800, 0x00990900, 0x00530714, 0x007c0800, 0x003c0800, 0x00d90900,
    0x00170712, 0x006c0800, 0x002c0800, 0x00b90900, 0x000c0800, 0x008c0800, 0x004c0800, 0x00f90900,
    0x00030710, 0x00520800, 0x00120800, 0x00a30815, 0x00230713, 0x00720800, 0x00320800, 0x00c50900,
    0x000b0711, 0x00620800, 0x00220800, 0x00a50900, 0x00020800, 0x00820800, 0x00420800, 0x00e50900,
    0x00070710, 0x005a0800, 0x001a0800, 0x00950900, 0x00430714, 0x007a0800, 0x003a0800, 0x00d50900,
    0x00130712, 0x006a0800, 0x002a0800, 0x00b50900, 0x000a0800, 0x008a0800, 0x004a0800, 0x00f50900,
    0x00050710, 0x00560800, 0x00160800, 0x00000840, 0x00330713, 0x00760800, 0x00360800, 0x00cd0900,
    0x000f0711, 0x00660800, 0x00260800, 0x00ad0900, 0x00060800, 0x00860800, 0x00460800, 0x00ed0900,
    0x00090710, 0x005e0800, 0x001e0800, 0x009d0900, 0x00630714, 0x007e0800, 0x003e0800, 0x00dd0900,
    0x001b0712, 0x006e0800, 0x002e0800, 0x00bd0900, 0x000e0800, 0x008e0800, 0x004e0800, 0x00fd0900,
    0x00000760, 0x00510800, 0x00110800, 0x00830815, 0x001f0712, 0x00710800, 0x00310800, 0x00c30900,
    0x000a0710, 0x00610800, 0x00210800, 0x00a30900, 0x00010800, 0x00810800, 0x00410800, 0x00e30900,
    0x00060710, 0x00590800, 0x00190800, 0x00930900, 0x003b0713, 0x00790800, 0x00390800, 0x00d30900,
    0x00110711, 0x00690800, 0x00290800, 0x00b30900, 0x00090800, 0x00890800, 0x00490800, 0x00f30900,
    0x00040710, 0x00550800, 0x00150800, 0x01020810, 0x002b0713, 0x00750800, 0x00350800, 0x00cb0900,
    0x000d0711, 0x00650800, 0x00250800, 0x00ab0900, 0x00050800, 0x00850800, 0x00450800, 0x00eb0900,
    0x00080710, 0x005d0800, 0x001d0800, 0x009b0900, 0x00530714, 0x007d0800, 0x003d0800, 0x00db0900,
    0x00170712, 0x006d0800, 0x002d0800, 0x00bb0900, 0x000d0800, 0x008d0800, 0x004d0800, 0x00fb0900,
    0x00030710, 0x00530800, 0x00130800, 0x00c30815, 0x00230713, 0x00730800, 0x00330800, 0x00c70900,
    0x000b0711, 0x00630800, 0x00230800, 0x00a70900, 0x00030800, 0x00830800, 0x00430800, 0x00e70900,
    0x00070710, 0x005b0800, 0x001b0800, 0x00970900, 0x00430714, 0x007b0800, 0x003b0800, 0x00d70900,
    0x00130712, 0x006b0800, 0x002b0800, 0x00b70900, 0x000b0800, 0x008b0800, 0x004b0800, 0x00f70900,
    0x00050710, 0x00570800, 0x00170800, 0x00000840, 0x00330713, 0x00770800, 0x00370800, 0x00cf0900,
    0x000f0711, 0x00670800, 0x00270800, 0x00af0900, 0x00070800, 0x00870800, 0x00470800, 0x00ef0900,
    0x00090710, 0x005f0800, 0x001f0800, 0x009f0900, 0x00630714, 0x007f0800, 0x003f0800, 0x00df0900,
    0x001b0712, 0x006f0800, 0x002f0800, 0x00bf0900, 0x000f0800, 0x008f0800, 0x004f0800, 0x00ff0900,
    0x00010510, 0x01010517, 0x00110513, 0x1001051b, 0x00050511, 0x04010519, 0x00410515, 0x4001051d,
    0x00030510, 0x02010518, 0x00210514, 0x2001051c, 0x00090512, 0x0801051a, 0x00810516, 0x00000540,
    0x00020510, 0x01810517, 0x00190513, 0x1801051b, 0x00070511, 0x06010519, 0x00610515, 0x6001051d,
    0x00040510, 0x03010518, 0x00310514, 0x3001051c, 0x000d0512, 0x0c01051a, 0x00c10516, 0x00000540,
];


// ---------------------------------------------------------------------------
// inflate_fast (`0x142528cc0`)
// ---------------------------------------------------------------------------

/// The client's fast path. Called from `inflate` when `have >= 6` and
/// `left >= 258`. `start` is the original `avail_out` (the output position
/// at entry).
fn inflate_fast(m: &mut Mem, strm: usize, start: u32) {
    let _g = DepthGuard::enter();
    let state = m.ptr(strm + Z_STATE);
    let mut in_ = m.ptr(strm + Z_NEXT_IN);
    let avail_in = m.u32(strm + Z_AVAIL_IN) as usize;
    let last = in_ + avail_in - 5;
    let mut out = m.ptr(strm + Z_NEXT_OUT);
    let avail_out = m.u32(strm + Z_AVAIL_OUT) as usize;
    let beg = out - (start as usize - avail_out);
    let end = out + avail_out - 257;
    let wsize = m.u32(state + S_WSIZE) as usize;
    let whave = m.u32(state + S_WHAVE) as usize;
    let wnext = m.u32(state + S_WNEXT) as usize;
    let window = m.ptr(state + S_WINDOW);
    let mut hold = m.u32(state + S_HOLD);
    let mut bits = m.u32(state + S_BITS);
    let lcode = m.ptr(state + S_LENCODE);
    let dcode = m.ptr(state + S_DISTCODE);
    let lmask = (1u32 << m.u32(state + S_LENBITS)) - 1;
    let dmask = (1u32 << m.u32(state + S_DISTBITS)) - 1;
    let sane = m.u32(state + S_SANE);

    'outer: loop {
        if in_ >= last || out >= end {
            break;
        }
        // NEEDBITS(15)
        while bits < 15 {
            hold |= u32::from(m.buf[in_]) << bits;
            bits += 8;
            in_ += 1;
        }
        let mut here = code_at(m, lcode + ((hold & lmask) as usize) * 4);
        bits -= here.bits as u32;
        hold >>= here.bits;
        loop {
            if here.op == 0 {
                m.buf[out] = here.val as u8;
                out += 1;
                continue 'outer;
            }
            if here.op & 0x10 != 0 {
                // length code
                let mut len = here.val as usize;
                let op = here.op & 0x0f;
                if op != 0 {
                    while bits < u32::from(op) {
                        hold |= u32::from(m.buf[in_]) << bits;
                        bits += 8;
                        in_ += 1;
                    }
                    len += (hold & ((1u32 << op) - 1)) as usize;
                    hold >>= op;
                    bits -= u32::from(op);
                }
                // distance code
                while bits < 15 {
                    hold |= u32::from(m.buf[in_]) << bits;
                    bits += 8;
                    in_ += 1;
                }
                here = code_at(m, dcode + ((hold & dmask) as usize) * 4);
                bits -= here.bits as u32;
                hold >>= here.bits;
                let mut dist;
                loop {
                    if here.op & 0x10 != 0 {
                        dist = here.val as usize;
                        let op = here.op & 0x0f;
                        while bits < u32::from(op) {
                            hold |= u32::from(m.buf[in_]) << bits;
                            bits += 8;
                            in_ += 1;
                        }
                        dist += (hold & ((1u32 << op) - 1)) as usize;
                        hold >>= op;
                        bits -= u32::from(op);
                        break;
                    }
                    if here.op & 0x40 != 0 {
                        m.set_u32(state + S_MODE, BAD);
                        break 'outer;
                    }
                    // sub-table pointer
                    let op = here.op as u32;
                    let index = ((hold & ((1u32 << op) - 1)) as usize) + here.val as usize;
                    here = code_at(m, dcode + index * 4);
                    bits -= here.bits as u32;
                    hold >>= here.bits;
                }
                // copy the match
                if dist > out - beg {
                    let mut op = dist - (out - beg);
                    if op > whave && sane != 0 {
                        m.set_u32(state + S_MODE, BAD);
                        break 'outer;
                    }
                    let mut from = window;
                    if wnext == 0 {
                        from += wsize - op;
                        if op < len {
                            len -= op;
                            copy_bytes(m, from, out, op);
                            out += op;
                            from = out - dist;
                        }
                    } else if wnext < op {
                        from += wsize + wnext - op;
                        op -= wnext;
                        if op < len {
                            len -= op;
                            copy_bytes(m, from, out, op);
                            out += op;
                            from = window;
                            if wnext < len {
                                op = wnext;
                                len -= op;
                                copy_bytes(m, from, out, op);
                                out += op;
                                from = out - dist;
                            }
                        }
                    } else {
                        from += wnext - op;
                        if op < len {
                            len -= op;
                            copy_bytes(m, from, out, op);
                            out += op;
                            from = out - dist;
                        }
                    }
                    while len > 2 {
                        m.buf[out] = m.buf[from];
                        m.buf[out + 1] = m.buf[from + 1];
                        m.buf[out + 2] = m.buf[from + 2];
                        out += 3;
                        from += 3;
                        len -= 3;
                    }
                    if len == 2 {
                        m.buf[out] = m.buf[from];
                        m.buf[out + 1] = m.buf[from + 1];
                        out += 2;
                    } else if len == 1 {
                        m.buf[out] = m.buf[from];
                        out += 1;
                    }
                } else {
                    let mut from = out - dist;
                    while len > 2 {
                        m.buf[out] = m.buf[from];
                        m.buf[out + 1] = m.buf[from + 1];
                        m.buf[out + 2] = m.buf[from + 2];
                        out += 3;
                        from += 3;
                        len -= 3;
                    }
                    if len == 2 {
                        m.buf[out] = m.buf[from];
                        m.buf[out + 1] = m.buf[from + 1];
                        out += 2;
                    } else if len == 1 {
                        m.buf[out] = m.buf[from];
                        out += 1;
                    }
                }
                continue 'outer;
            }
            if here.op & 0x40 != 0 {
                if here.op & 0x20 != 0 {
                    m.set_u32(state + S_MODE, TYPE);
                } else {
                    m.set_u32(state + S_MODE, BAD);
                }
                break 'outer;
            }
            // sub-table pointer
            let op = here.op as u32;
            let index = ((hold & ((1u32 << op) - 1)) as usize) + here.val as usize;
            here = code_at(m, lcode + index * 4);
            bits -= here.bits as u32;
            hold >>= here.bits;
        }
    }

    // store back
    let whole = (bits / 8) as usize;
    in_ -= whole;
    bits -= (whole as u32) * 8;
    m.set_u64(strm + Z_NEXT_IN, m.base + in_ as u64);
    m.set_u32(strm + Z_AVAIL_IN, (last - in_ + 5) as u32);
    m.set_u64(strm + Z_NEXT_OUT, m.base + out as u64);
    m.set_u32(strm + Z_AVAIL_OUT, (end - out + 257) as u32);
    m.set_u32(state + S_HOLD, hold & ((1u32 << bits) - 1));
    m.set_u32(state + S_BITS, bits);
}

/// Copy `n` bytes from `src` to `dst` within the buffer, with memmove
/// semantics (the ranges may overlap).
fn copy_bytes(m: &mut Mem, src: usize, dst: usize, n: usize) {
    if n == 0 {
        return;
    }
    m.buf.copy_within(src..src + n, dst);
}
// ---------------------------------------------------------------------------
// inflate (`0x1425233d0`)
// ---------------------------------------------------------------------------

// Error message addresses in the client's image (only the pointer is stored).
const MSG_INCORRECT_HEADER: u64 = 0x143475ef8;
const MSG_UNKNOWN_METHOD: u64 = 0x143475f10;
const MSG_INVALID_WINDOW: u64 = 0x143475f30;
const MSG_UNKNOWN_FLAGS: u64 = 0x143475f48;
const MSG_HEADER_CRC: u64 = 0x143475f68;
const MSG_INVALID_BLOCK: u64 = 0x143475f80;
const MSG_INVALID_STORED: u64 = 0x143475f98;
const MSG_TOO_MANY: u64 = 0x143475fa8;
const MSG_INVALID_CODELENS: u64 = 0x143475fe0;
const MSG_INVALID_REPEAT: u64 = 0x143476000;
const MSG_MISSING_EOB: u64 = 0x143476020;
const MSG_INVALID_LENS: u64 = 0x143476048;
const MSG_INVALID_DISTS: u64 = 0x143476068;
const MSG_INVALID_LITLEN: u64 = 0x143476080;
const MSG_INVALID_DIST: u64 = 0x1434760a0;
const MSG_DIST_TOO_FAR: u64 = 0x1434760b8;
const MSG_DATA_CHECK: u64 = 0x1434760d8;
const MSG_LENGTH_CHECK: u64 = 0x1434760f0;

// The client's fixed Huffman tables (read from the image at 0x143475650 and
// 0x143475e50). `lencode` has 512 entries, `distcode` 32.
const FIXED_LENCODE_ADDR: u64 = 0x143475650;
const FIXED_DISTCODE_ADDR: u64 = 0x143475e50;

// The client's code-length order table at 0x143475ed0 (19 entries).
const ORDER: [u16; 19] = [
    16, 17, 18, 0, 8, 7, 9, 6, 10, 5, 11, 4, 12, 3, 13, 2, 14, 1, 15,
];

// gzip header struct field offsets (the `head` pointer in inflate_state).
const H_TEXT: usize = 0x00;
const H_TIME: usize = 0x04;
const H_XFLAGS: usize = 0x08;
const H_OS: usize = 0x0c;
const H_EXTRA: usize = 0x10;
const H_EXTRA_LEN: usize = 0x18;
const H_EXTRA_MAX: usize = 0x1c;
const H_NAME: usize = 0x20;
const H_NAME_MAX: usize = 0x28;
const H_COMMENT: usize = 0x30;
const H_COMM_MAX: usize = 0x38;
const H_HCRC: usize = 0x3c;
const H_DONE: usize = 0x40;

const INFLATE_FAST_MIN_HAVE: u32 = 6;
const INFLATE_FAST_MIN_LEFT: u32 = 258;

/// The client's `inflate(strm, flush)` — the whole state machine.
fn inflate(m: &mut Mem, strm: usize, flush: i32) -> i32 {
    let _g = DepthGuard::enter();
    // inflateStateCheck
    if m.u64(strm + Z_ZALLOC) == 0
        || m.u64(strm + Z_ZFREE) == 0
        || m.u64(strm + Z_STATE) == 0
        || m.u64(m.ptr(strm + Z_STATE) + S_STRM) != (m.base + strm as u64)
    {
        return Z_STREAM_ERROR;
    }
    let state = m.ptr(strm + Z_STATE);
    let mode0 = m.u32(state + S_MODE);
    if mode0 < HEAD || mode0 > SYNC {
        return Z_STREAM_ERROR;
    }
    if m.u64(strm + Z_NEXT_OUT) == 0 {
        return Z_STREAM_ERROR;
    }
    if m.u64(strm + Z_NEXT_IN) == 0 && m.u32(strm + Z_AVAIL_IN) != 0 {
        return Z_STREAM_ERROR;
    }

    let mut mode = if mode0 == TYPE { TYPEDO } else { mode0 };
    m.set_u32(state + S_MODE, mode);

    // LOAD
    let mut put = m.ptr(strm + Z_NEXT_OUT);
    let mut left = m.u32(strm + Z_AVAIL_OUT);
    let mut next = m.ptr(strm + Z_NEXT_IN);
    let mut have = m.u32(strm + Z_AVAIL_IN);
    let mut hold = m.u32(state + S_HOLD);
    let mut bits = m.u32(state + S_BITS);
    let in_ = have;
    let out = left;
    let mut ret = Z_OK;

    macro_rules! needbits {
        ($n:expr, $l:lifetime) => {
            while bits < ($n) as u32 {
                if have == 0 {
                    break $l;
                }
                hold |= u32::from(m.buf[next]) << bits;
                bits += 8;
                next += 1;
                have -= 1;
            }
        };
    }

    'outer: loop {
        match mode {
            // ---------------------------------------------------------- HEAD
            HEAD => {
                if m.u32(state + S_WRAP) == 0 {
                    mode = TYPEDO;
                    continue 'outer;
                }
                needbits!(16, 'outer);
                if m.u32(state + S_WRAP) & 2 != 0 && hold == 0x8b1f {
                    // gzip header
                    if m.u32(state + S_WBITS) == 0 {
                        m.set_u32(state + S_WBITS, 15);
                    }
                    if m.u32(strm + Z_RESERVED) & 1 == 0 {
                        let c = crc32(0, &[]);
                        m.set_u32(state + S_CHECK, c);
                        let c = crc32(c, &[0x1f, 0x8b]);
                        m.set_u32(state + S_CHECK, c);
                    }
                    hold = 0;
                    bits = 0;
                    mode = FLAGS;
                    continue 'outer;
                }
                let head = m.ptr(state + S_HEAD);
                if head != 0 {
                    m.set_u32(head + H_DONE, 0xffff_ffff);
                }
                if m.u32(state + S_WRAP) & 1 == 0
                    || (((hold & 0xff) << 8) + (hold >> 8)) % 31 != 0
                {
                    m.set_u64(strm + Z_MSG, MSG_INCORRECT_HEADER);
                    mode = BAD;
                    continue 'outer;
                }
                if hold & 0xf != 8 {
                    m.set_u64(strm + Z_MSG, MSG_UNKNOWN_METHOD);
                    mode = BAD;
                    continue 'outer;
                }
                let fdict = hold & 0x2000 != 0;
                hold >>= 4;
                bits -= 4;
                let len = (hold & 0xf) + 8;
                if m.u32(state + S_WBITS) == 0 {
                    m.set_u32(state + S_WBITS, len);
                }
                if len > MAX_WBITS || len > m.u32(state + S_WBITS) {
                    m.set_u64(strm + Z_MSG, MSG_INVALID_WINDOW);
                    mode = BAD;
                    continue 'outer;
                }
                m.set_u32(state + S_DMAX, 1 << len);
                m.set_u32(state + S_FLAGS, 0);
                if m.u32(strm + Z_RESERVED) & 1 == 0 {
                    let a = adler32(0, &[]);
                    m.set_u32(state + S_CHECK, a);
                    m.set_u32(strm + Z_ADLER, a);
                }
                hold = 0;
                bits = 0;
                mode = if fdict { DICTID } else { TYPE };
                continue 'outer;
            }
            // --------------------------------------------------------- FLAGS
            FLAGS => {
                needbits!(16, 'outer);
                let flags = hold;
                m.set_u32(state + S_FLAGS, flags);
                if flags & 0xff != 8 {
                    m.set_u64(strm + Z_MSG, MSG_UNKNOWN_METHOD);
                    mode = BAD;
                    continue 'outer;
                }
                if flags & 0xe000 != 0 {
                    m.set_u64(strm + Z_MSG, MSG_UNKNOWN_FLAGS);
                    mode = BAD;
                    continue 'outer;
                }
                let head = m.ptr(state + S_HEAD);
                if head != 0 {
                    m.set_u32(head + H_TEXT, (hold >> 8) & 1);
                }
                if flags & 0x0200 != 0 && m.u32(state + S_WRAP) & 4 != 0 {
                    let c = crc32(m.u32(state + S_CHECK), &[(hold & 0xff) as u8, (hold >> 8) as u8]);
                    m.set_u32(state + S_CHECK, c);
                }
                hold = 0;
                bits = 0;
                mode = TIME;
            }
            // ---------------------------------------------------------- TIME
            TIME => {
                needbits!(32, 'outer);
                let head = m.ptr(state + S_HEAD);
                if head != 0 {
                    m.set_u32(head + H_TIME, hold);
                }
                if m.u32(state + S_FLAGS) & 0x0200 != 0 && m.u32(state + S_WRAP) & 4 != 0 {
                    let b = hold.to_le_bytes();
                    let c = crc32(m.u32(state + S_CHECK), &b);
                    m.set_u32(state + S_CHECK, c);
                }
                hold = 0;
                bits = 0;
                mode = OS;
            }
            // ------------------------------------------------------------ OS
            OS => {
                needbits!(16, 'outer);
                let head = m.ptr(state + S_HEAD);
                if head != 0 {
                    m.set_u32(head + H_XFLAGS, hold & 0xff);
                    m.set_u32(head + H_OS, hold >> 8);
                }
                if m.u32(state + S_FLAGS) & 0x0200 != 0 && m.u32(state + S_WRAP) & 4 != 0 {
                    let b = [(hold & 0xff) as u8, (hold >> 8) as u8];
                    let c = crc32(m.u32(state + S_CHECK), &b);
                    m.set_u32(state + S_CHECK, c);
                }
                hold = 0;
                bits = 0;
                mode = EXLEN;
            }
            // -------------------------------------------------------- EXLEN
            EXLEN => {
                if m.u32(state + S_FLAGS) & 0x0400 != 0 {
                    needbits!(16, 'outer);
                    m.set_u32(state + S_LENGTH, hold);
                    let head = m.ptr(state + S_HEAD);
                    if head != 0 {
                        m.set_u32(head + H_EXTRA_LEN, hold);
                    }
                    if m.u32(state + S_FLAGS) & 0x0200 != 0 && m.u32(state + S_WRAP) & 4 != 0 {
                        let b = [(hold & 0xff) as u8, (hold >> 8) as u8];
                        let c = crc32(m.u32(state + S_CHECK), &b);
                        m.set_u32(state + S_CHECK, c);
                    }
                    hold = 0;
                    bits = 0;
                } else {
                    let head = m.ptr(state + S_HEAD);
                    if head != 0 {
                        m.set_u64(head + H_EXTRA, 0);
                    }
                }
                mode = EXTRA;
            }
            // -------------------------------------------------------- EXTRA
            EXTRA => {
                if m.u32(state + S_FLAGS) & 0x0400 != 0 {
                    let mut copy = m.u32(state + S_LENGTH);
                    if copy > have {
                        copy = have;
                    }
                    if copy != 0 {
                        let head = m.ptr(state + S_HEAD);
                        if head != 0 && m.u64(head + H_EXTRA) != 0 {
                            let elen = m.u32(head + H_EXTRA_LEN);
                            let emax = m.u32(head + H_EXTRA_MAX);
                            let len = elen.wrapping_sub(m.u32(state + S_LENGTH));
                            let n = copy.min(emax.saturating_sub(len));
                            let dst = m.ptr(head + H_EXTRA) + len as usize;
                            m.buf.copy_within(next..next + n as usize, dst);
                        }
                        if m.u32(state + S_FLAGS) & 0x0200 != 0 && m.u32(state + S_WRAP) & 4 != 0 {
                            let c = crc32(m.u32(state + S_CHECK), &m.buf[next..next + copy as usize]);
                            m.set_u32(state + S_CHECK, c);
                        }
                        have -= copy;
                        next += copy as usize;
                        let l = m.u32(state + S_LENGTH);
                        m.set_u32(state + S_LENGTH, l - copy);
                    }
                    if m.u32(state + S_LENGTH) != 0 {
                        break 'outer;
                    }
                }
                m.set_u32(state + S_LENGTH, 0);
                mode = NAME;
            }
            // ---------------------------------------------------------- NAME
            NAME => {
                if m.u32(state + S_FLAGS) & 0x0800 != 0 {
                    if have == 0 {
                        break 'outer;
                    }
                    let mut copy = 0u32;
                    let mut len;
                    loop {
                        let b = m.buf[next + copy as usize];
                        len = u16::from(b);
                        copy += 1;
                        let head = m.ptr(state + S_HEAD);
                        if head != 0
                            && m.u64(head + H_NAME) != 0
                            && m.u32(state + S_LENGTH) < m.u32(head + H_NAME_MAX)
                        {
                            let l = m.u32(state + S_LENGTH) as usize;
                            m.set_u8(m.ptr(head + H_NAME) + l, b);
                            m.set_u32(state + S_LENGTH, l as u32 + 1);
                        }
                        if len == 0 || copy >= have {
                            break;
                        }
                    }
                    if m.u32(state + S_FLAGS) & 0x0200 != 0 && m.u32(state + S_WRAP) & 4 != 0 {
                        let c = crc32(m.u32(state + S_CHECK), &m.buf[next..next + copy as usize]);
                        m.set_u32(state + S_CHECK, c);
                    }
                    have -= copy;
                    next += copy as usize;
                    if len != 0 {
                        break 'outer;
                    }
                } else {
                    let head = m.ptr(state + S_HEAD);
                    if head != 0 {
                        m.set_u64(head + H_NAME, 0);
                    }
                }
                m.set_u32(state + S_LENGTH, 0);
                mode = COMMENT;
            }
            // ------------------------------------------------------- COMMENT
            COMMENT => {
                if m.u32(state + S_FLAGS) & 0x1000 != 0 {
                    if have == 0 {
                        break 'outer;
                    }
                    let mut copy = 0u32;
                    let mut len;
                    loop {
                        let b = m.buf[next + copy as usize];
                        len = u16::from(b);
                        copy += 1;
                        let head = m.ptr(state + S_HEAD);
                        if head != 0
                            && m.u64(head + H_COMMENT) != 0
                            && m.u32(state + S_LENGTH) < m.u32(head + H_COMM_MAX)
                        {
                            let l = m.u32(state + S_LENGTH) as usize;
                            m.set_u8(m.ptr(head + H_COMMENT) + l, b);
                            m.set_u32(state + S_LENGTH, l as u32 + 1);
                        }
                        if len == 0 || copy >= have {
                            break;
                        }
                    }
                    if m.u32(state + S_FLAGS) & 0x0200 != 0 && m.u32(state + S_WRAP) & 4 != 0 {
                        let c = crc32(m.u32(state + S_CHECK), &m.buf[next..next + copy as usize]);
                        m.set_u32(state + S_CHECK, c);
                    }
                    have -= copy;
                    next += copy as usize;
                    if len != 0 {
                        break 'outer;
                    }
                } else {
                    let head = m.ptr(state + S_HEAD);
                    if head != 0 {
                        m.set_u64(head + H_COMMENT, 0);
                    }
                }
                mode = HCRC;
            }
            // ---------------------------------------------------------- HCRC
            HCRC => {
                if m.u32(state + S_FLAGS) & 0x0200 != 0 {
                    needbits!(16, 'outer);
                    if m.u32(state + S_WRAP) & 4 != 0
                        && hold != (m.u32(state + S_CHECK) & 0xffff)
                    {
                        m.set_u64(strm + Z_MSG, MSG_HEADER_CRC);
                        mode = BAD;
                        continue 'outer;
                    }
                    hold = 0;
                    bits = 0;
                }
                let head = m.ptr(state + S_HEAD);
                if head != 0 {
                    m.set_u32(head + H_HCRC, (m.u32(state + S_FLAGS) >> 9) & 1);
                    m.set_u32(head + H_DONE, 1);
                }
                if m.u32(strm + Z_RESERVED) & 1 == 0 {
                    let c = crc32(0, &[]);
                    m.set_u32(state + S_CHECK, c);
                    m.set_u32(strm + Z_ADLER, c);
                }
                mode = TYPE;
            }
            // ------------------------------------------------------- DICTID
            DICTID => {
                needbits!(32, 'outer);
                if m.u32(strm + Z_RESERVED) & 1 == 0 {
                    m.set_u32(state + S_CHECK, hold.swap_bytes());
                    m.set_u32(strm + Z_ADLER, hold.swap_bytes());
                }
                hold = 0;
                bits = 0;
                mode = DICT;
            }
            // --------------------------------------------------------- DICT
            DICT => {
                if m.u32(state + S_HAVEDICT) == 0 {
                    // RESTORE and return Z_NEED_DICT
                    m.set_u64(strm + Z_NEXT_OUT, m.base + put as u64);
                    m.set_u32(strm + Z_AVAIL_OUT, left);
                    m.set_u64(strm + Z_NEXT_IN, m.base + next as u64);
                    m.set_u32(strm + Z_AVAIL_IN, have);
                    m.set_u32(state + S_HOLD, hold);
                    m.set_u32(state + S_BITS, bits);
                    return Z_NEED_DICT;
                }
                if m.u32(strm + Z_RESERVED) & 1 == 0 {
                    let a = adler32(0, &[]);
                    m.set_u32(state + S_CHECK, a);
                    m.set_u32(strm + Z_ADLER, a);
                }
                mode = TYPE;
            }
            // --------------------------------------------------------- TYPE
            TYPE => {
                if flush == 5 || flush == 6 {
                    break 'outer;
                }
                mode = TYPEDO;
            }
            // ------------------------------------------------------- TYPEDO
            TYPEDO => {
                if m.u32(state + S_LAST) != 0 {
                    hold >>= bits & 7;
                    bits -= bits & 7;
                    mode = CHECK;
                    continue 'outer;
                }
                needbits!(3, 'outer);
                m.set_u32(state + S_LAST, hold & 1);
                hold >>= 1;
                bits -= 1;
                let ty = hold & 3;
                match ty {
                    0 => {
                        mode = STORED;
                    }
                    1 => {
                        m.set_u32(state + S_LENBITS, 9);
                        m.set_u64(state + S_LENCODE, FIXED_LENCODE_ADDR);
                        m.set_u64(state + S_DISTCODE, FIXED_DISTCODE_ADDR);
                        m.set_u32(state + S_DISTBITS, 5);
                        mode = LEN_;
                        if flush == 6 {
                            break 'outer;
                        }
                    }
                    2 => {
                        mode = TABLE;
                    }
                    _ => {
                        m.set_u64(strm + Z_MSG, MSG_INVALID_BLOCK);
                        mode = BAD;
                    }
                }
                hold >>= 2;
                bits -= 2;
            }
            // ------------------------------------------------------- STORED
            STORED => {
                hold >>= bits & 7;
                bits -= bits & 7;
                needbits!(32, 'outer);
                if (hold & 0xffff) != ((hold >> 16) ^ 0xffff) {
                    m.set_u64(strm + Z_MSG, MSG_INVALID_STORED);
                    mode = BAD;
                    continue 'outer;
                }
                m.set_u32(state + S_LENGTH, hold & 0xffff);
                hold = 0;
                bits = 0;
                mode = COPY_;
                if flush == 6 {
                    break 'outer;
                }
            }
            // --------------------------------------------------------- COPY_
            COPY_ => {
                mode = COPY;
            }
            // --------------------------------------------------------- COPY
            COPY => {
                let mut copy = m.u32(state + S_LENGTH);
                if copy != 0 {
                    if copy > have {
                        copy = have;
                    }
                    if copy > left {
                        copy = left;
                    }
                    if copy == 0 {
                        break 'outer;
                    }
                    m.buf.copy_within(next..next + copy as usize, put);
                    have -= copy;
                    next += copy as usize;
                    left -= copy;
                    put += copy as usize;
                    let l = m.u32(state + S_LENGTH);
                    m.set_u32(state + S_LENGTH, l - copy);
                } else {
                    mode = TYPE;
                }
            }
            // --------------------------------------------------------- TABLE
            TABLE => {
                needbits!(14, 'outer);
                let nlen = (hold & 0x1f) + 257;
                hold >>= 5;
                bits -= 5;
                let ndist = (hold & 0x1f) + 1;
                hold >>= 5;
                bits -= 5;
                let ncode = (hold & 0xf) + 4;
                hold >>= 4;
                bits -= 4;
                m.set_u32(state + S_NLEN, nlen);
                m.set_u32(state + S_NDIST, ndist);
                m.set_u32(state + S_NCODE, ncode);
                if nlen > 286 || ndist > 30 {
                    m.set_u64(strm + Z_MSG, MSG_TOO_MANY);
                    mode = BAD;
                    continue 'outer;
                }
                m.set_u32(state + S_HAVE, 0);
                mode = LENLENS;
            }
            // ------------------------------------------------------ LENLENS
            LENLENS => {
                let ncode = m.u32(state + S_NCODE);
                while m.u32(state + S_HAVE) < ncode {
                    needbits!(3, 'outer);
                    let idx = m.u32(state + S_HAVE) as usize;
                    let sym = ORDER[idx] as usize;
                    let v = hold & 7;
                    m.set_u16(state + S_LENS + sym * 2, v as u16);
                    hold >>= 3;
                    bits -= 3;
                    m.set_u32(state + S_HAVE, idx as u32 + 1);
                }
                while m.u32(state + S_HAVE) < 19 {
                    let idx = m.u32(state + S_HAVE) as usize;
                    let sym = ORDER[idx] as usize;
                    m.set_u16(state + S_LENS + sym * 2, 0);
                    m.set_u32(state + S_HAVE, idx as u32 + 1);
                }
                m.set_u64(state + S_NEXT, m.base + (state + S_CODES) as u64);
                m.set_u64(state + S_LENCODE, m.base + (state + S_CODES) as u64);
                m.set_u32(state + S_LENBITS, 7);
                let next_ptr = m.ptr(state + S_NEXT);
                let r = inflate_table(
                    m,
                    0,
                    state + S_LENS,
                    19,
                    state + S_NEXT,
                    state + S_LENBITS,
                    state + S_WORK,
                );
                let _ = next_ptr;
                if r != 0 {
                    ret = r;
                    m.set_u64(strm + Z_MSG, MSG_INVALID_CODELENS);
                    mode = BAD;
                    continue 'outer;
                }
                m.set_u32(state + S_HAVE, 0);
                mode = CODELENS;
            }
            // ------------------------------------------------------ CODELENS
            CODELENS => {
                let nlen = m.u32(state + S_NLEN);
                let ndist = m.u32(state + S_NDIST);
                let mut bad = false;
                while m.u32(state + S_HAVE) < nlen + ndist {
                    // resolve the code
                    let mut here;
                    loop {
                        let lenbits = m.u32(state + S_LENBITS);
                        let mask = (1u32 << lenbits) - 1;
                        let lcode = m.ptr(state + S_LENCODE);
                        here = code_at(m, lcode + ((hold & mask) as usize) * 4);
                        if here.bits as u32 <= bits {
                            if here.op != 0 && here.op & 0xf0 == 0 {
                                // sub-table
                                let last = here;
                                loop {
                                    let idx = (((hold & ((1u32 << (last.bits as u32 + last.op as u32)) - 1))
                                        >> last.bits)
                                        + last.val as u32) as usize;
                                    here = code_at(m, lcode + idx * 4);
                                    if last.bits as u32 + here.bits as u32 <= bits {
                                        break;
                                    }
                                    if have == 0 {
                                        break 'outer;
                                    }
                                    hold |= u32::from(m.buf[next]) << bits;
                                    bits += 8;
                                    next += 1;
                                    have -= 1;
                                }
                                hold >>= last.bits;
                                bits -= last.bits as u32;
                            }
                            break;
                        }
                        if have == 0 {
                            break 'outer;
                        }
                        hold |= u32::from(m.buf[next]) << bits;
                        bits += 8;
                        next += 1;
                        have -= 1;
                    }
                    if here.val < 16 {
                        hold >>= here.bits;
                        bits -= here.bits as u32;
                        let h = m.u32(state + S_HAVE) as usize;
                        m.set_u16(state + S_LENS + h * 2, here.val);
                        m.set_u32(state + S_HAVE, h as u32 + 1);
                    } else {
                        let (len, copy) = if here.val == 16 {
                            needbits!(here.bits as u32 + 2, 'outer);
                            hold >>= here.bits;
                            bits -= here.bits as u32;
                            if m.u32(state + S_HAVE) == 0 {
                                m.set_u64(strm + Z_MSG, MSG_INVALID_REPEAT);
                                mode = BAD;
                                bad = true;
                                break;
                            }
                            let h = m.u32(state + S_HAVE) as usize;
                            let l = m.u16(state + S_LENS + (h - 1) * 2);
                            let c = 3 + (hold & 3);
                            hold >>= 2;
                            bits -= 2;
                            (l, c)
                        } else if here.val == 17 {
                            needbits!(here.bits as u32 + 3, 'outer);
                            hold >>= here.bits;
                            bits -= here.bits as u32;
                            let c = 3 + (hold & 7);
                            hold >>= 3;
                            bits -= 3;
                            (0u16, c)
                        } else {
                            needbits!(here.bits as u32 + 7, 'outer);
                            hold >>= here.bits;
                            bits -= here.bits as u32;
                            let c = 11 + (hold & 0x7f);
                            hold >>= 7;
                            bits -= 7;
                            (0u16, c)
                        };
                        if m.u32(state + S_HAVE) + copy > nlen + ndist {
                            m.set_u64(strm + Z_MSG, MSG_INVALID_REPEAT);
                            mode = BAD;
                            bad = true;
                            break;
                        }
                        let mut c = copy;
                        while c > 0 {
                            let h = m.u32(state + S_HAVE) as usize;
                            m.set_u16(state + S_LENS + h * 2, len);
                            m.set_u32(state + S_HAVE, h as u32 + 1);
                            c -= 1;
                        }
                    }
                }
                if bad {
                    continue 'outer;
                }
                if m.u16(state + S_LENS + 256 * 2) == 0 {
                    m.set_u64(strm + Z_MSG, MSG_MISSING_EOB);
                    mode = BAD;
                    continue 'outer;
                }
                m.set_u64(state + S_NEXT, m.base + (state + S_CODES) as u64);
                m.set_u64(state + S_LENCODE, m.base + (state + S_CODES) as u64);
                m.set_u32(state + S_LENBITS, 9);
                let r = inflate_table(
                    m,
                    1,
                    state + S_LENS,
                    nlen as usize,
                    state + S_NEXT,
                    state + S_LENBITS,
                    state + S_WORK,
                );
                if r != 0 {
                    ret = r;
                    m.set_u64(strm + Z_MSG, MSG_INVALID_LENS);
                    mode = BAD;
                    continue 'outer;
                }
                m.set_u64(state + S_DISTCODE, m.u64(state + S_NEXT));
                m.set_u32(state + S_DISTBITS, 6);
                let r = inflate_table(
                    m,
                    2,
                    state + S_LENS + nlen as usize * 2,
                    ndist as usize,
                    state + S_NEXT,
                    state + S_DISTBITS,
                    state + S_WORK,
                );
                if r != 0 {
                    ret = r;
                    m.set_u64(strm + Z_MSG, MSG_INVALID_DISTS);
                    mode = BAD;
                    continue 'outer;
                }
                mode = LEN_;
                if flush == 6 {
                    break 'outer;
                }
            }
            // ---------------------------------------------------------- LEN_
            LEN_ => {
                mode = LEN;
            }
            // ---------------------------------------------------------- LEN
            LEN => {
                if have >= INFLATE_FAST_MIN_HAVE && left >= INFLATE_FAST_MIN_LEFT {
                    // RESTORE
                    m.set_u64(strm + Z_NEXT_OUT, m.base + put as u64);
                    m.set_u32(strm + Z_AVAIL_OUT, left);
                    m.set_u64(strm + Z_NEXT_IN, m.base + next as u64);
                    m.set_u32(strm + Z_AVAIL_IN, have);
                    m.set_u32(state + S_HOLD, hold);
                    m.set_u32(state + S_BITS, bits);
                    inflate_fast(m, strm, out);
                    // LOAD
                    put = m.ptr(strm + Z_NEXT_OUT);
                    left = m.u32(strm + Z_AVAIL_OUT);
                    next = m.ptr(strm + Z_NEXT_IN);
                    have = m.u32(strm + Z_AVAIL_IN);
                    hold = m.u32(state + S_HOLD);
                    bits = m.u32(state + S_BITS);
                    mode = m.u32(state + S_MODE);
                    if mode == TYPE {
                        m.set_u32(state + S_BACK, 0xffff_ffff);
                    }
                    continue 'outer;
                }
                m.set_u32(state + S_BACK, 0);
                // resolve the code
                let mut here;
                loop {
                    let lenbits = m.u32(state + S_LENBITS);
                    let mask = (1u32 << lenbits) - 1;
                    let lcode = m.ptr(state + S_LENCODE);
                    here = code_at(m, lcode + ((hold & mask) as usize) * 4);
                    if here.bits as u32 <= bits {
                        if here.op != 0 && here.op & 0xf0 == 0 {
                            let last = here;
                            loop {
                                let idx = (((hold & ((1u32 << (last.bits as u32 + last.op as u32)) - 1))
                                    >> last.bits)
                                    + last.val as u32) as usize;
                                here = code_at(m, lcode + idx * 4);
                                if last.bits as u32 + here.bits as u32 <= bits {
                                    break;
                                }
                                if have == 0 {
                                    break 'outer;
                                }
                                hold |= u32::from(m.buf[next]) << bits;
                                bits += 8;
                                next += 1;
                                have -= 1;
                            }
                            hold >>= last.bits;
                            bits -= last.bits as u32;
                            m.set_u32(state + S_BACK, m.u32(state + S_BACK) + last.bits as u32);
                        }
                        break;
                    }
                    if have == 0 {
                        break 'outer;
                    }
                    hold |= u32::from(m.buf[next]) << bits;
                    bits += 8;
                    next += 1;
                    have -= 1;
                }
                hold >>= here.bits;
                bits -= here.bits as u32;
                m.set_u32(state + S_BACK, m.u32(state + S_BACK) + here.bits as u32);
                m.set_u32(state + S_LENGTH, here.val as u32);
                if here.op == 0 {
                    mode = LIT;
                    continue 'outer;
                }
                if here.op & 0x20 != 0 {
                    m.set_u32(state + S_BACK, 0xffff_ffff);
                    mode = TYPE;
                    continue 'outer;
                }
                if here.op & 0x40 != 0 {
                    m.set_u64(strm + Z_MSG, MSG_INVALID_LITLEN);
                    mode = BAD;
                    continue 'outer;
                }
                m.set_u32(state + S_EXTRA, here.op as u32 & 0xf);
                mode = LENEXT;
            }
            // ------------------------------------------------------- LENEXT
            LENEXT => {
                let extra = m.u32(state + S_EXTRA);
                if extra != 0 {
                    needbits!(extra, 'outer);
                    let add = hold & ((1u32 << extra) - 1);
                    hold >>= extra;
                    bits -= extra;
                    let l = m.u32(state + S_LENGTH);
                    m.set_u32(state + S_LENGTH, l + add);
                    m.set_u32(state + S_BACK, m.u32(state + S_BACK) + extra);
                }
                let l = m.u32(state + S_LENGTH);
                m.set_u32(state + S_WAS, l);
                mode = DIST;
            }
            // --------------------------------------------------------- DIST
            DIST => {
                let mut here;
                loop {
                    let distbits = m.u32(state + S_DISTBITS);
                    let mask = (1u32 << distbits) - 1;
                    let dcode = m.ptr(state + S_DISTCODE);
                    here = code_at(m, dcode + ((hold & mask) as usize) * 4);
                    if here.bits as u32 <= bits {
                        if here.op != 0 && here.op & 0xf0 == 0 {
                            let last = here;
                            loop {
                                let idx = (((hold & ((1u32 << (last.bits as u32 + last.op as u32)) - 1))
                                    >> last.bits)
                                    + last.val as u32) as usize;
                                here = code_at(m, dcode + idx * 4);
                                if last.bits as u32 + here.bits as u32 <= bits {
                                    break;
                                }
                                if have == 0 {
                                    break 'outer;
                                }
                                hold |= u32::from(m.buf[next]) << bits;
                                bits += 8;
                                next += 1;
                                have -= 1;
                            }
                            hold >>= last.bits;
                            bits -= last.bits as u32;
                            m.set_u32(state + S_BACK, m.u32(state + S_BACK) + last.bits as u32);
                        }
                        break;
                    }
                    if have == 0 {
                        break 'outer;
                    }
                    hold |= u32::from(m.buf[next]) << bits;
                    bits += 8;
                    next += 1;
                    have -= 1;
                }
                hold >>= here.bits;
                bits -= here.bits as u32;
                m.set_u32(state + S_BACK, m.u32(state + S_BACK) + here.bits as u32);
                if here.op & 0x40 != 0 {
                    m.set_u64(strm + Z_MSG, MSG_INVALID_DIST);
                    mode = BAD;
                    continue 'outer;
                }
                m.set_u32(state + S_OFFSET, here.val as u32);
                m.set_u32(state + S_EXTRA, here.op as u32 & 0xf);
                mode = DISTEXT;
            }
            // ------------------------------------------------------ DISTEXT
            DISTEXT => {
                let extra = m.u32(state + S_EXTRA);
                if extra != 0 {
                    needbits!(extra, 'outer);
                    let add = hold & ((1u32 << extra) - 1);
                    hold >>= extra;
                    bits -= extra;
                    let o = m.u32(state + S_OFFSET);
                    m.set_u32(state + S_OFFSET, o + add);
                    m.set_u32(state + S_BACK, m.u32(state + S_BACK) + extra);
                }
                mode = MATCH;
            }
            // ------------------------------------------------------- MATCH
            MATCH => {
                if left == 0 {
                    break 'outer;
                }
                let copy = (out - left) as usize;
                let offset = m.u32(state + S_OFFSET) as usize;
                let mut len = m.u32(state + S_LENGTH) as usize;
                if offset > copy {
                    let mut op = offset - copy;
                    if op > m.u32(state + S_WHAVE) as usize && m.u32(state + S_SANE) != 0 {
                        m.set_u64(strm + Z_MSG, MSG_DIST_TOO_FAR);
                        mode = BAD;
                        continue 'outer;
                    }
                    let window = m.ptr(state + S_WINDOW);
                    let wsize = m.u32(state + S_WSIZE) as usize;
                    let wnext = m.u32(state + S_WNEXT) as usize;
                    let mut from = window;
                    if wnext == 0 {
                        from += wsize - op;
                        op = op.min(len);
                    } else if wnext < op {
                        from += wsize + wnext - op;
                        op -= wnext;
                        op = op.min(len);
                    } else {
                        from += wnext - op;
                        op = op.min(len);
                    }
                    let n = op.min(left as usize);
                    left -= n as u32;
                    m.buf.copy_within(from..from + n, put);
                    put += n;
                    len -= n;
                    m.set_u32(state + S_LENGTH, len as u32);
                } else {
                    let from = put - offset;
                    let n = len.min(left as usize);
                    left -= n as u32;
                    m.buf.copy_within(from..from + n, put);
                    put += n;
                    len -= n;
                    m.set_u32(state + S_LENGTH, len as u32);
                }
                if m.u32(state + S_LENGTH) == 0 {
                    mode = LEN;
                }
            }
            // ---------------------------------------------------------- LIT
            LIT => {
                if left == 0 {
                    break 'outer;
                }
                let v = m.u32(state + S_LENGTH) as u8;
                m.buf[put] = v;
                put += 1;
                left -= 1;
                mode = LEN;
            }
            // ------------------------------------------------------- CHECK
            CHECK => {
                if m.u32(state + S_WRAP) != 0 {
                    needbits!(32, 'outer);
                    let copy = out - left;
                    m.set_u32(strm + Z_TOTAL_OUT, m.u32(strm + Z_TOTAL_OUT) + copy);
                    m.set_u32(state + S_TOTAL, m.u32(state + S_TOTAL) + copy);
                    if m.u32(state + S_WRAP) & 4 != 0 && copy != 0 {
                        if m.u32(strm + Z_RESERVED) & 1 == 0 {
                            let head = m.u64(state + S_HEAD);
                            let from = put - copy as usize;
                            let c = if head != 0 {
                                crc32(m.u32(state + S_CHECK), &m.buf[from..from + copy as usize])
                            } else {
                                adler32(m.u32(state + S_CHECK), &m.buf[from..from + copy as usize])
                            };
                            m.set_u32(state + S_CHECK, c);
                            m.set_u32(strm + Z_ADLER, c);
                        }
                    }
                    if m.u32(state + S_WRAP) & 4 != 0 && m.u32(strm + Z_RESERVED) & 1 == 0 {
                        let head = m.u64(state + S_HEAD);
                        let hv = if head != 0 { hold } else { hold.swap_bytes() };
                        if hv != m.u32(state + S_CHECK) {
                            m.set_u64(strm + Z_MSG, MSG_DATA_CHECK);
                            mode = BAD;
                            continue 'outer;
                        }
                    }
                    hold = 0;
                    bits = 0;
                }
                mode = LENGTH;
            }
            // ------------------------------------------------------ LENGTH
            LENGTH => {
                if m.u32(state + S_WRAP) != 0 && m.u64(state + S_HEAD) != 0 {
                    needbits!(32, 'outer);
                    if m.u32(state + S_WRAP) & 4 != 0 && hold != m.u32(state + S_TOTAL) {
                        m.set_u64(strm + Z_MSG, MSG_LENGTH_CHECK);
                        mode = BAD;
                        continue 'outer;
                    }
                    hold = 0;
                    bits = 0;
                }
                mode = DONE;
            }
            // -------------------------------------------------------- DONE
            DONE => {
                ret = Z_STREAM_END;
                break 'outer;
            }
            // --------------------------------------------------------- BAD
            BAD => {
                ret = Z_DATA_ERROR;
                break 'outer;
            }
            // --------------------------------------------------------- MEM
            MEM => {
                return Z_MEM_ERROR;
            }
            // -------------------------------------------------------- SYNC
            SYNC => {
                return Z_STREAM_ERROR;
            }
            _ => {
                return Z_STREAM_ERROR;
            }
        }
    }

    // ------------------------------------------------------------- inf_leave
    m.set_u64(strm + Z_NEXT_OUT, m.base + put as u64);
    m.set_u32(strm + Z_AVAIL_OUT, left);
    m.set_u64(strm + Z_NEXT_IN, m.base + next as u64);
    m.set_u32(strm + Z_AVAIL_IN, have);
    m.set_u32(state + S_HOLD, hold);
    m.set_u32(state + S_BITS, bits);

    let produced = out - left;
    if m.u32(state + S_WSIZE) != 0
        || (produced != 0
            && mode < BAD
            && (mode < CHECK || flush != Z_FINISH))
    {
        let nw = m.ptr(strm + Z_NEXT_OUT);
        if updatewindow(m, strm, nw, produced as usize) != 0 {
            m.set_u32(state + S_MODE, MEM);
            return Z_MEM_ERROR;
        }
    }

    let consumed = in_ - have;
    let produced = out - left;
    m.set_u32(strm + Z_TOTAL_IN, m.u32(strm + Z_TOTAL_IN) + consumed);
    m.set_u32(strm + Z_TOTAL_OUT, m.u32(strm + Z_TOTAL_OUT) + produced);
    m.set_u32(state + S_TOTAL, m.u32(state + S_TOTAL) + produced);
    if m.u32(state + S_WRAP) & 4 != 0 && produced != 0 && m.u32(strm + Z_RESERVED) & 1 == 0 {
        let head = m.u64(state + S_HEAD);
        let from = put - produced as usize;
        let c = if head != 0 {
            crc32(m.u32(state + S_CHECK), &m.buf[from..from + produced as usize])
        } else {
            adler32(m.u32(state + S_CHECK), &m.buf[from..from + produced as usize])
        };
        m.set_u32(state + S_CHECK, c);
        m.set_u32(strm + Z_ADLER, c);
    }
    let mut dt = bits;
    if m.u32(state + S_LAST) != 0 {
        dt += 0x40;
    }
    if mode == TYPE {
        dt += 0x80;
    }
    if mode == LEN_ || mode == COPY_ {
        dt += 0x100;
    }
    m.set_u32(strm + Z_DATA_TYPE, dt);
    if (consumed == 0 && produced == 0) || flush == Z_FINISH {
        if ret == Z_OK {
            ret = Z_BUF_ERROR;
        }
    }
    ret
}

// ---------------------------------------------------------------------------
// inflateInit2_ (`0x142524d90`) and the public wrapper
// ---------------------------------------------------------------------------

/// The client's `inflateInit2_(strm, windowBits, version, stream_size)`.
///
/// The port has no allocator: the state and the window are already in the
/// buffer. Returns 0 on success, `Z_STREAM_ERROR` on a bad argument.
pub fn inflate_init2(m: &mut Mem, strm: usize, window_bits: i32) -> i32 {
    if m.u64(strm + Z_ZALLOC) == 0 || m.u64(strm + Z_ZFREE) == 0 {
        return Z_STREAM_ERROR;
    }
    let state = m.ptr(strm + Z_STATE);
    if state == 0 {
        return Z_STREAM_ERROR;
    }
    let (wrap, wbits) = if window_bits < 0 {
        (0u32, (-window_bits) as u32)
    } else {
        let mut wb = window_bits as u32;
        let wrap = (wb >> 4) + 5;
        if wb < 0x30 {
            wb &= 0xf;
        }
        (wrap, wb)
    };
    if wbits != 0 && wbits.wrapping_sub(8) > 7 {
        return Z_STREAM_ERROR;
    }
    // The client frees the old window when the window size changes; the port
    // reuses the caller's buffer, so a stale window pointer is dropped.
    if m.ptr(state + S_WINDOW) != 0 && m.u32(state + S_WBITS) != wbits {
        m.set_u64(state + S_WINDOW, 0);
    }
    m.set_u32(state + S_WRAP, wrap);
    m.set_u32(state + S_WBITS, wbits);
    m.set_u32(state + S_WSIZE, 0);
    m.set_u32(state + S_WNEXT, 0);
    m.set_u32(state + S_TOTAL, 0);
    m.set_u32(strm + Z_TOTAL_OUT, 0);
    m.set_u32(strm + Z_TOTAL_IN, 0);
    m.set_u64(strm + Z_MSG, 0);
    if wrap != 0 {
        m.set_u32(strm + Z_ADLER, wrap & 1);
    }
    let codes = m.base + (state + S_CODES) as u64;
    m.set_u64(state + S_LENCODE, codes);
    m.set_u64(state + S_DISTCODE, codes);
    m.set_u64(state + S_NEXT, codes);
    m.set_u32(state + S_MODE, HEAD);
    m.set_u32(state + S_HAVEDICT, 0);
    m.set_u32(state + S_FLAGS, 0xffff_ffff);
    m.set_u32(state + S_DMAX, 0x8000);
    m.set_u64(state + S_HEAD, 0);
    m.set_u32(state + S_HOLD, 0);
    m.set_u32(state + S_BITS, 0);
    m.set_u32(state + S_SANE, 1);
    m.set_u32(state + S_BACK, 0xffff_ffff);
    m.set_u32(state + S_WAS, 0);
    m.set_u32(state + S_LENGTH, 0);
    m.set_u32(state + S_OFFSET, 0);
    m.set_u32(state + S_EXTRA, 0);
    m.set_u32(state + S_NCODE, 0);
    m.set_u32(state + S_NLEN, 0);
    m.set_u32(state + S_NDIST, 0);
    m.set_u32(state + S_HAVE, 0);
    m.set_u32(state + S_LAST, 0);
    m.set_u32(state + S_CHECK, 0);
    m.set_u64(state + S_STRM, m.base + strm as u64);
    0
}

/// Decode one zlib stream with the client's own inflate.
///
/// `expected` is the declared decoded size (the BLTE frame header's value).
/// The window is preallocated; the client's `reserved` bit 0 is set, exactly
/// as the BLTE constructor (`0x1424d8030`) does, so the adler32 is neither
/// computed nor verified.
pub fn decode_zlib(body: &[u8], expected: usize) -> Result<Vec<u8>, String> {
    let cap = expected.max(1);
    let window_size = 1 << 15;
    let z_off = 0usize;
    let st_off = z_off + ZSTREAM_SIZE;
    let win_off = st_off + INFLATE_STATE_SIZE;
    let in_off = win_off + window_size;
    let out_off = in_off + body.len();
    let total = out_off + cap;
    let mut buf = vec![0u8; total];
    buf[in_off..in_off + body.len()].copy_from_slice(body);
    let base = buf.as_mut_ptr() as u64;
    let produced;
    {
        let mut m = Mem::new(&mut buf, base);
        m.set_u64(z_off + Z_NEXT_IN, base + in_off as u64);
        m.set_u32(z_off + Z_AVAIL_IN, body.len() as u32);
        m.set_u64(z_off + Z_NEXT_OUT, base + out_off as u64);
        m.set_u32(z_off + Z_AVAIL_OUT, cap as u32);
        m.set_u64(z_off + Z_STATE, base + st_off as u64);
        m.set_u64(z_off + Z_ZALLOC, 1);
        m.set_u64(z_off + Z_ZFREE, 1);
        m.set_u32(z_off + Z_RESERVED, 1);
        m.set_u64(st_off + S_WINDOW, base + win_off as u64);
        if inflate_init2(&mut m, z_off, 15) != 0 {
            return Err("inflateInit2 failed".into());
        }
        let mut ret;
        loop {
            ret = inflate(&mut m, z_off, Z_FINISH);
            if ret != Z_OK {
                break;
            }
        }
        if ret != Z_STREAM_END {
            return Err(format!("inflate did not finish: {ret}"));
        }
        let out_pos = m.ptr(z_off + Z_NEXT_OUT);
        produced = out_pos - out_off;
    }
    Ok(buf[out_off..out_off + produced].to_vec())
}

#[cfg(test)]
mod tests {
    use super::decode_zlib;
    use flate2::write::ZlibEncoder;
    use flate2::Compression;
    use std::io::Write;

    fn roundtrip(payload: &[u8]) {
        let mut e = ZlibEncoder::new(Vec::new(), Compression::default());
        e.write_all(payload).unwrap();
        let compressed = e.finish().unwrap();
        let out = decode_zlib(&compressed, payload.len()).unwrap();
        assert_eq!(out, payload, "payload len {}", payload.len());
    }

    #[test]
    fn zlib_roundtrip() {
        roundtrip(b"");
        roundtrip(b"a");
        roundtrip(b"hello world");
        roundtrip(&[0u8; 1000]);
        roundtrip(&b"abcabcabcabc".repeat(500));
        let mut big = Vec::new();
        for i in 0..50000u32 {
            big.extend_from_slice(&i.to_le_bytes());
        }
        roundtrip(&big);
        let mut rand = Vec::new();
        let mut x = 0x1234_5678u32;
        for _ in 0..20000 {
            x = x.wrapping_mul(1664525).wrapping_add(1013904223);
            rand.push((x >> 24) as u8);
        }
        roundtrip(&rand);
    }
}
