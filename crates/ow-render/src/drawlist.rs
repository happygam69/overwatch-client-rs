//! The 0xd0-byte draw rows, their builder `FUN_141f5ea30` (`0x141f5ea30`),
//! the sort wrapper `0x141e6ae90` / comparator `0x141e6ae70`, the general
//! quicksort `FUN_141e62270` (`0x141e62270`), the light depth sort
//! `FUN_141e63960` (`0x141e63960`) and its key producer `FUN_141e568b0`
//! (`0x141e568b0`). Pure memory: no D3D11 call. Addresses are current-image
//! instruction addresses (`dev/data/render_units.csv` rows 208–248).
//!
//! **Rows.** A row is [`DRAW_ROW_BYTES`] little-endian bytes modelled as a
//! byte array with one accessor per offset; every accessor's doc comment
//! names the store that fills it (`0x141f5f24d..0x141f5f33d`). The draw sort
//! keys on the `f32` at `+0xb4` (the `(vt+0x50)(item)` result), the light sort
//! on the `f32` at `+0xb8` (`FUN_141e568b0`'s box-corner minimum). The last
//! twelve bytes (`+0xc4..+0xcf`) are zeroed by the row acquire;
//! `FUN_141e568b0` writes `+0xcc` on the box path (`0x141e5694b`), the rest
//! are never written; `FUN_141e62270` moves `0xc4` bytes per row, so they stay
//! with the
//! array slot, while `FUN_141e63960` moves the whole row.
//!
//! **The sorts** are median-of-three quicksorts with threshold 30 (`n > 30`
//! enters the quick phase), an explicit stack of 31 `{end, begin}` pairs that
//! is only left through a pop, and a final insertion sort guarded by a
//! 30-row sentinel pass (`first + 0x1860`). Neither is an introsort. The
//! quick-phase scans are bounded by the client's own tests against the
//! *original* first and last rows; the insertion walk has no lower bound and
//! relies on the sentinel. The draw comparator returns true when either key
//! is NaN (`comiss` + `setb`/`jb` take `CF = 1` from the unordered result), so
//! a NaN key makes the client walk below `first`; the port returns
//! [`SortError::InsertionWalkBelowFirst`] there instead of reading outside the
//! array, and [`SortError::RowOutOfRange`] where a NaN-driven inverted range
//! would make the quick phase touch a row outside `[first, last)`. The light
//! sort's inlined quick-phase compares differ: its median-of-three skips the
//! swap on NaN (`comiss` + `jbe`, `0x141e642a4`) and its right scan enters the
//! loop on NaN and walks it down to the first row (`comiss` + `ja`/`jbe`,
//! `0x141e64b4a..0x141e64b72`), so a NaN key never drives the light quick
//! phase outside the array; its left scan and insertion walk keep the draw
//! NaN-true rules.
//!
//! **Open.** What `(vt+0x50)` computes; the item source layout behind
//! `param_3+0x28` (the fields are named by offset); the frustum test that
//! gates each row acquire (`0x141f5f1c1..0x141f5f1d0`); `func_0x000141eaedd0`
//! (`0x141f5f3ff`); the allocator behind `func_0x000141c23490`, whose failure
//! path the client handles by storing through a null row (`0x141f5f1f7`) —
//! the port's allocation is infallible and [`DrawList::acquire_row`] never
//! returns `None` for it; what `FUN_141f52220` computes for the box-light `+0xcc`
//! dword and the `FUN_141e57920` side effect (`0x141e568e6..0x141e568f5`,
//! `0x141e56c04..0x141e56c13`).

use std::fmt;

/// One row: `last - first` is a multiple of it (`imul $0xd0`, `0x141e6aea9`).
pub const DRAW_ROW_BYTES: usize = 0xd0;
/// `ctx+0x2080`: the row array base (`mov 0x2080(%rcx),%rcx`, `0x141e6ae9b`).
pub const DRAW_LIST_BASE: usize = 0x2080;
/// `ctx+0x2088`: the row count (`movslq 0x2088(%rcx),%rax`, `0x141e6ae90`).
pub const DRAW_LIST_COUNT: usize = 0x2088;
/// `ctx+0x208c`: the capacity (`mov 0xc(%r14),%eax` on the list at
/// `ctx+0x2080`, `0x141f5f1d9`).
pub const DRAW_LIST_CAPACITY: usize = 0x208c;
/// The draw sort key: the `f32` the builder stores at `0x141f5f320`.
pub const ROW_SORT_KEY: usize = 0xb4;
/// The light depth key: the `f32` the light sort compares (`movss
/// 0xb8(%rdx),%xmm11`, `0x141e63a6c`).
pub const LIGHT_DEPTH_KEY: usize = 0xb8;
/// The box light's maximum projection (`FUN_141e568b0`).
pub const LIGHT_DEPTH_MAX: usize = 0xbc;
/// The acquire's clear starts here (`memset(row+0x10, 0, 0xc0)`, `0x141f5f218`).
pub const ROW_CLEAR_START: usize = 0x10;
/// The acquire's clear length.
pub const ROW_CLEAR_BYTES: usize = 0xc0;
/// The bytes `FUN_141e62270` swaps and copies: `+0x00..+0xc3` (last transfer
/// `mov -0x20(%rbp),%eax; mov %eax,0xc0(...)`, `0x141e634ac..0x141e634be`;
/// `func_0x000141e660f0` ends at `+0xc0`, `0x141e661d4`).
pub const DRAW_SWAP_BYTES: usize = 0xc4;
/// The rows the insertion sort's sentinel scans: `first + 0x1860` (`lea
/// 0x1860(%r13)`, `0x141e635e4`; `0x1860 / 0xd0`).
pub const SENTINEL_ROWS: isize = 30;
/// The explicit stack of `{end, begin}` pairs (`rbp+0x170..rbp+0x35f` in
/// `FUN_141e62270`, `0x141e6230f`; `rbp+0x210` in `FUN_141e63960`,
/// `0x141e63a1b`). No overflow check exists (`0x141e635b4` only tests empty).
pub const SORT_STACK_PAIRS: usize = 31;
/// The quick phase runs only above this many rows (`cmp $0x1e,%ecx; jle`,
/// `0x141e622f9`; `cmp $0x1e,%r8/%rdx` for the two sides, `0x141e6355a`).
pub const SORT_THRESHOLD: isize = 30;

/// One client row.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct DrawRow([u8; DRAW_ROW_BYTES]);

impl Default for DrawRow {
    fn default() -> Self {
        Self::new()
    }
}

macro_rules! dword_accessors {
    ($($(#[$meta:meta])* $get:ident, $set:ident, $offset:expr;)*) => {
        $(
            $(#[$meta])*
            pub const fn $get(&self) -> u32 {
                u32::from_le_bytes([
                    self.0[$offset],
                    self.0[$offset + 1],
                    self.0[$offset + 2],
                    self.0[$offset + 3],
                ])
            }

            $(#[$meta])*
            pub fn $set(&mut self, value: u32) {
                self.0[$offset..$offset + 4].copy_from_slice(&value.to_le_bytes());
            }
        )*
    };
}

macro_rules! qword_accessors {
    ($($(#[$meta:meta])* $get:ident, $set:ident, $offset:expr;)*) => {
        $(
            $(#[$meta])*
            pub const fn $get(&self) -> u64 {
                u64::from_le_bytes([
                    self.0[$offset],
                    self.0[$offset + 1],
                    self.0[$offset + 2],
                    self.0[$offset + 3],
                    self.0[$offset + 4],
                    self.0[$offset + 5],
                    self.0[$offset + 6],
                    self.0[$offset + 7],
                ])
            }

            $(#[$meta])*
            pub fn $set(&mut self, value: u64) {
                self.0[$offset..$offset + 8].copy_from_slice(&value.to_le_bytes());
            }
        )*
    };
}

macro_rules! block_accessors {
    ($($(#[$meta:meta])* $get:ident, $set:ident, $offset:expr;)*) => {
        $(
            $(#[$meta])*
            pub const fn $get(&self) -> [u8; 16] {
                let mut block = [0u8; 16];
                let mut index = 0;
                while index < 16 {
                    block[index] = self.0[$offset + index];
                    index += 1;
                }
                block
            }

            $(#[$meta])*
            pub fn $set(&mut self, block: &[u8; 16]) {
                self.0[$offset..$offset + 16].copy_from_slice(block);
            }
        )*
    };
}

impl DrawRow {
    /// A zeroed row.
    pub const fn new() -> Self {
        Self([0; DRAW_ROW_BYTES])
    }

    /// The row's bytes.
    pub const fn bytes(&self) -> &[u8; DRAW_ROW_BYTES] {
        &self.0
    }

    /// The row's bytes, mutable.
    pub fn bytes_mut(&mut self) -> &mut [u8; DRAW_ROW_BYTES] {
        &mut self.0
    }

    /// The draw sort key (`f32` bits at `+0xb4`).
    pub const fn sort_key(&self) -> f32 {
        f32::from_bits(self.sort_key_bits())
    }

    /// Sets the draw sort key.
    pub fn set_sort_key(&mut self, key: f32) {
        self.set_sort_key_bits(key.to_bits());
    }

    /// The light depth key (`f32` bits at `+0xb8`).
    pub const fn light_depth_key(&self) -> f32 {
        f32::from_bits(self.light_depth_key_bits())
    }

    /// Sets the light depth key.
    pub fn set_light_depth_key(&mut self, key: f32) {
        self.set_light_depth_key_bits(key.to_bits());
    }

    /// The trailing twelve bytes `FUN_141e62270` never moves.
    pub const fn tail(&self) -> [u8; 12] {
        let mut tail = [0u8; 12];
        let mut index = 0;
        while index < 12 {
            tail[index] = self.0[DRAW_SWAP_BYTES + index];
            index += 1;
        }
        tail
    }

    qword_accessors! {
        /// `+0x00` (qword): `item+0x98` (`mov 0x98(%rsi),%rax; mov %rax,(%rbx)`,
        /// `0x141f5f24d`, `0x141f5f257`); the acquire first stores `-1`
        /// (`movq $0xffffffffffffffff,(%rdi,%rbx,1)`, `0x141f5f21d`).
        ptr_0x00, set_ptr_0x00, 0x00;
        /// `+0x08` (qword): `item+0x90` (`0x141f5f25a`, store `0x141f5f261`);
        /// the acquire first stores `-1` (`0x141f5f225`).
        ptr_0x08, set_ptr_0x08, 0x08;
    }

    block_accessors! {
        /// `+0x10` (16 bytes): `item+0xb0` (`movups 0xb0(%rsi),%xmm0; movups
        /// %xmm0,0x10(%rbx)`, `0x141f5f265`, `0x141f5f26c`).
        block_0x10, set_block_0x10, 0x10;
        /// `+0x20` (16 bytes): `item+0xc0` (`0x141f5f270`, `0x141f5f277`).
        block_0x20, set_block_0x20, 0x20;
        /// `+0x30` (16 bytes): `item+0xd0` (`0x141f5f27b`, `0x141f5f282`).
        block_0x30, set_block_0x30, 0x30;
        /// `+0x40` (16 bytes): `item+0xe0` (`0x141f5f286`, `0x141f5f28d`).
        block_0x40, set_block_0x40, 0x40;
        /// `+0x50` (16 bytes): `item+0xf0` (`0x141f5f291`, `0x141f5f298`).
        block_0x50, set_block_0x50, 0x50;
        /// `+0x60` (16 bytes): `item+0x100` (`0x141f5f29c`, `0x141f5f2a3`).
        block_0x60, set_block_0x60, 0x60;
        /// `+0x70` (16 bytes): `item+0x110` (`0x141f5f2a7`, `0x141f5f2ae`).
        block_0x70, set_block_0x70, 0x70;
        /// `+0x80` (16 bytes): `item+0x120` (`0x141f5f2b2`, `0x141f5f2b9`).
        /// On a light row `+0x80` is the light pointer `FUN_141e568b0` reads
        /// (`mov 0x80(%rbx),...`, `0x141e56c13`); its producer is open.
        block_0x80, set_block_0x80, 0x80;
    }

    dword_accessors! {
        /// `+0x90` (dword): `item+0x58` (`0x141f5f2c0`, store `0x141f5f2c3`).
        dword_0x90, set_dword_0x90, 0x90;
        /// `+0x94` (dword): `item+0x5c` (`0x141f5f2c9`, `0x141f5f2cc`).
        dword_0x94, set_dword_0x94, 0x94;
        /// `+0x98` (dword): `item+0x60` (`0x141f5f2d2`, `0x141f5f2d5`).
        dword_0x98, set_dword_0x98, 0x98;
        /// `+0x9c` (dword): `item+0x64` (`0x141f5f2db`, `0x141f5f2de`).
        dword_0x9c, set_dword_0x9c, 0x9c;
        /// `+0xa0` (dword): `item+0x68` (`0x141f5f2e4`, `0x141f5f2e7`).
        dword_0xa0, set_dword_0xa0, 0xa0;
        /// `+0xa4` (dword): `item+0x6c` (`0x141f5f2ed`, `0x141f5f2f0`).
        dword_0xa4, set_dword_0xa4, 0xa4;
        /// `+0xa8` (dword): `item+0x130` (`0x141f5f2f6`, `0x141f5f2fc`).
        dword_0xa8, set_dword_0xa8, 0xa8;
        /// `+0xac` (dword): `item+0x134` (`0x141f5f302`, `0x141f5f308`).
        dword_0xac, set_dword_0xac, 0xac;
        /// `+0xb0` (dword): `item+0x138` (`0x141f5f30e`, `0x141f5f314`).
        dword_0xb0, set_dword_0xb0, 0xb0;
        /// `+0xb4` (dword): the `f32` `(vt+0x50)(item)` returns in `xmm0`
        /// (`call *0x50(%rax)` at `0x141f5f31d`, `movss %xmm0,0xb4(%rbx)` at
        /// `0x141f5f320`); the draw sort key (`0x141e6ae70`).
        sort_key_bits, set_sort_key_bits, ROW_SORT_KEY;
        /// `+0xb8` (dword): `item+0x70` (`0x141f5f328`, `0x141f5f32b`); on a
        /// light row the depth key `FUN_141e568b0` writes (`0x141e5698d`).
        light_depth_key_bits, set_light_depth_key_bits, LIGHT_DEPTH_KEY;
        /// `+0xbc` (dword): `item+0x74` (`0x141f5f331`, `0x141f5f334`); on a
        /// light row the box maximum (`0x141e56995`).
        dword_0xbc, set_dword_0xbc, 0xbc;
        /// `+0xc0` (dword): `item+0x78` (`0x141f5f33a`, `0x141f5f33d`); the
        /// last dword `FUN_141e62270` moves.
        dword_0xc0, set_dword_0xc0, 0xc0;
        /// `+0xcc` (dword): zeroed by the acquire, never written by the fill;
        /// on the box path `FUN_141e568b0` stores the `FUN_141f52220` result
        /// here (`0x141e5694b`).
        dword_0xcc, set_dword_0xcc, 0xcc;
    }
}

/// The item the builder reads (`rsi` in `0x141f5f24d..0x141f5f33d`): the
/// fields are named by offset; the layout behind `param_3+0x28` is open. The
/// builder reads `+0x58..+0x78` and `+0x90..+0x138`.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct DrawItem([u8; 0x140]);

impl Default for DrawItem {
    fn default() -> Self {
        Self::new()
    }
}

impl DrawItem {
    /// A zeroed item.
    pub const fn new() -> Self {
        Self([0; 0x140])
    }

    /// The item's bytes.
    pub const fn bytes(&self) -> &[u8; 0x140] {
        &self.0
    }

    /// An item from its bytes (at least `0x140`).
    pub fn from_bytes(bytes: &[u8]) -> Option<Self> {
        if bytes.len() < 0x140 {
            return None;
        }
        let block: [u8; 0x140] = bytes[..0x140].try_into().ok()?;
        Some(Self(block))
    }

    /// Writes a little-endian `u64` at `offset`.
    pub fn set_qword(&mut self, offset: usize, value: u64) {
        self.0[offset..offset + 8].copy_from_slice(&value.to_le_bytes());
    }

    /// Writes a little-endian `u32` at `offset`.
    pub fn set_dword(&mut self, offset: usize, value: u32) {
        self.0[offset..offset + 4].copy_from_slice(&value.to_le_bytes());
    }

    /// Writes 16 bytes at `offset`.
    pub fn set_block(&mut self, offset: usize, block: &[u8; 16]) {
        self.0[offset..offset + 16].copy_from_slice(block);
    }

    fn qword(&self, offset: usize) -> u64 {
        let mut bytes = [0u8; 8];
        bytes.copy_from_slice(&self.0[offset..offset + 8]);
        u64::from_le_bytes(bytes)
    }

    fn dword(&self, offset: usize) -> u32 {
        let mut bytes = [0u8; 4];
        bytes.copy_from_slice(&self.0[offset..offset + 4]);
        u32::from_le_bytes(bytes)
    }

    fn block(&self, offset: usize) -> [u8; 16] {
        let mut block = [0u8; 16];
        block.copy_from_slice(&self.0[offset..offset + 16]);
        block
    }
}

/// The field-by-field row fill of `FUN_141f5ea30` (`0x141f5f24d..0x141f5f33d`):
/// every store of the table in [`DrawRow`]'s accessors, in the client's order,
/// with `key` the `(vt+0x50)(item)` result (`0x141f5f31d`). The trailing
/// `+0xc4..+0xcf` are not written.
pub fn fill_draw_row(row: &mut DrawRow, item: &DrawItem, key: f32) {
    row.set_ptr_0x00(item.qword(0x98));
    row.set_ptr_0x08(item.qword(0x90));
    row.set_block_0x10(&item.block(0xb0));
    row.set_block_0x20(&item.block(0xc0));
    row.set_block_0x30(&item.block(0xd0));
    row.set_block_0x40(&item.block(0xe0));
    row.set_block_0x50(&item.block(0xf0));
    row.set_block_0x60(&item.block(0x100));
    row.set_block_0x70(&item.block(0x110));
    row.set_block_0x80(&item.block(0x120));
    row.set_dword_0x90(item.dword(0x58));
    row.set_dword_0x94(item.dword(0x5c));
    row.set_dword_0x98(item.dword(0x60));
    row.set_dword_0x9c(item.dword(0x64));
    row.set_dword_0xa0(item.dword(0x68));
    row.set_dword_0xa4(item.dword(0x6c));
    row.set_dword_0xa8(item.dword(0x130));
    row.set_dword_0xac(item.dword(0x134));
    row.set_dword_0xb0(item.dword(0x138));
    row.set_sort_key(key);
    row.set_light_depth_key_bits(item.dword(0x70));
    row.set_dword_0xbc(item.dword(0x74));
    row.set_dword_0xc0(item.dword(0x78));
}

/// A failure of the sorts where the client's behaviour is undefined.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum SortError {
    /// The insertion walk compared the saved row against `first` and the
    /// comparator said "less": the client evaluates the comparator on
    /// `first - 1` (`0x141e63841..0x141e6384e` has no bound test). `next` is
    /// the row the walk started from.
    InsertionWalkBelowFirst { next: usize },
    /// The quick phase would touch row `index` of `rows` (a NaN comparator
    /// can leave an inverted range on the stack); `site` names the access.
    RowOutOfRange {
        index: isize,
        rows: usize,
        site: &'static str,
    },
    /// The 31-pair stack is full: the client writes past `rbp+0x35f`.
    StackOverflow,
}

impl fmt::Display for SortError {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        match self {
            Self::InsertionWalkBelowFirst { next } => write!(
                f,
                "the insertion walk left the array below `first` from row {} \
                 (the comparator reports NaN or an inverted order; the client reads first - 1)",
                next
            ),
            Self::RowOutOfRange { index, rows, site } => {
                write!(
                    f,
                    "the quick phase would touch row {} of {} at {}",
                    index, rows, site
                )
            }
            Self::StackOverflow => write!(f, "the 31-pair sort stack overflowed"),
        }
    }
}

impl std::error::Error for SortError {}

/// `comiss` + `setb` (`0x141e6ae70`): true when `a < b` **or either is NaN**
/// (the unordered compare sets `CF = 1`).
pub const fn comiss_setb(a: f32, b: f32) -> bool {
    a.is_nan() || b.is_nan() || a < b
}

/// The draw comparator `0x141e6ae70`: the `f32` at `+0xb4`, `a < b`, no
/// tie-break.
pub fn draw_comparator(a: &DrawRow, b: &DrawRow) -> bool {
    comiss_setb(a.sort_key(), b.sort_key())
}

/// The light comparator `FUN_141e63960` inlines for its left scan
/// (`movss 0xb8(%rdx),%xmm11; comiss 0xb8(%r8),%xmm11` + `jb`,
/// `0x141e64b18`): the `f32` at `+0xb8`, `a < b`, NaN true.
pub fn light_comparator(a: &DrawRow, b: &DrawRow) -> bool {
    comiss_setb(a.light_depth_key(), b.light_depth_key())
}

/// The light quicksort's inlined median-of-three and right-scan compare
/// (`comiss` + `jbe`, `0x141e642a4`; `comiss` + `ja`, `0x141e64b4a`): true
/// only on an ordered strict `a < b` — a NaN key compares false, so the
/// median does not swap and the right scan enters its loop (Rust's `f32 <`
/// is exactly the ordered strict compare).
pub fn light_comparator_ordered(a: &DrawRow, b: &DrawRow) -> bool {
    a.light_depth_key() < b.light_depth_key()
}

/// The draw list at `ctx+0x2080`: `{ row* base; int count @+0x2088; int
/// capacity @+0x208c }` (`0x141f5f1d2`).
#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct DrawList {
    rows: Vec<DrawRow>,
    count: usize,
    capacity: i32,
}

impl DrawList {
    /// An empty list (base null, count 0, capacity 0).
    pub fn new() -> Self {
        Self::default()
    }

    /// `*(int*)(ctx+0x2088)`.
    pub fn count(&self) -> usize {
        self.count
    }

    /// `*(int*)(ctx+0x208c)`.
    pub fn capacity(&self) -> i32 {
        self.capacity
    }

    /// The `count` rows the list holds.
    pub fn rows(&self) -> &[DrawRow] {
        &self.rows[..self.count]
    }

    /// The whole allocated array, including the unused tail.
    pub fn all_rows(&self) -> &[DrawRow] {
        &self.rows
    }

    /// The row acquire of `FUN_141f5ea30` (`0x141f5f1d2..0x141f5f249`): when
    /// `count + 1 > (capacity * 2 >> 1)` the list grows through
    /// `FUN_141f5ffe0(&list, count + 1)`; the new row is `base + count*0xd0`,
    /// cleared with `memset(row+0x10, 0, 0xc0)` (`0x141f5f218`), given `-1` at
    /// `+0x00` and `+0x08` (`0x141f5f21d`, `0x141f5f225`) and counted
    /// (`0x141f5f249`).
    pub fn acquire_row(&mut self) -> Option<&mut DrawRow> {
        let count = self.count as i32;
        let half = self.capacity.wrapping_mul(2) >> 1;
        if half < count + 1 {
            self.grow(count as usize + 1);
        }
        let row = self.rows.get_mut(count as usize)?;
        row.0[ROW_CLEAR_START..].fill(0);
        row.set_ptr_0x00(u64::MAX);
        row.set_ptr_0x08(u64::MAX);
        self.count += 1;
        Some(row)
    }

    /// The builder's per-item step: acquire a row and fill it from `item`
    /// with `key`.
    pub fn push_item(&mut self, item: &DrawItem, key: f32) -> Option<usize> {
        let index = self.count;
        let row = self.acquire_row()?;
        fill_draw_row(row, item, key);
        Some(index)
    }

    /// `FUN_141f5ffe0(list, min_count)` (`0x141f5ffe0`): the new capacity is
    /// `max(min_count, half + half / 2)` when `half = capacity * 2 >> 1` is
    /// not zero, else `min_count`; `min(count, new_capacity)` rows are kept.
    fn grow(&mut self, min_count: usize) {
        let half = self.capacity.wrapping_mul(2) >> 1;
        let new_capacity = if half != 0 {
            let grown = half + half / 2;
            if grown < min_count as i32 {
                min_count as i32
            } else {
                grown
            }
        } else {
            min_count as i32
        };
        self.rows
            .resize(new_capacity.max(0) as usize, DrawRow::new());
        self.capacity = new_capacity;
    }

    /// The sort wrapper `0x141e6ae90`: `n = (int)count`; return when `n <= 0`
    /// (`test %eax,%eax; jle`, `0x141e6ae97`); `FUN_141e62270(base, base +
    /// n*0xd0, 0x141e6ae70)` (tail call at `0x141e6aeb3`).
    pub fn sort(&mut self) -> Result<(), SortError> {
        let count = self.count as i32;
        if count <= 0 {
            return Ok(());
        }
        let n = count as usize;
        sort_rows(&mut self.rows[..n], draw_comparator)
    }
}

/// `FUN_141e62270(first, last, cmp)` (`0x141e62270`): the general quicksort
/// over `0xd0`-stride rows with a `0xc4`-byte swap. `n = (last - first) /
/// 0xd0`; `n <= 1` returns (`0x141e622d2`); the quick phase runs for `n > 30`.
pub fn sort_rows(
    rows: &mut [DrawRow],
    cmp: impl Fn(&DrawRow, &DrawRow) -> bool,
) -> Result<(), SortError> {
    let n = rows.len() as isize;
    if n <= 1 {
        return Ok(());
    }
    if n > SORT_THRESHOLD {
        quick_phase(rows, &cmp, &cmp, DRAW_SWAP_BYTES)?;
    }
    insertion_sort(rows, &cmp, DRAW_SWAP_BYTES)
}

/// `FUN_141e63960(first, last)` (`0x141e63960`): the light depth sort — the
/// same quicksort keyed on `+0xb8` with full `0xd0`-byte row moves and a
/// sentinel pass unrolled four rows at a time.
pub fn sort_light_rows(rows: &mut [DrawRow]) -> Result<(), SortError> {
    let n = rows.len() as isize;
    if n <= 1 {
        return Ok(());
    }
    if n > SORT_THRESHOLD {
        quick_phase(
            rows,
            &light_comparator,
            &light_comparator_ordered,
            DRAW_ROW_BYTES,
        )?;
    }
    light_insertion_sort(rows)
}

/// Swaps the first `width` bytes of two rows (the inline three-way copy in
/// `FUN_141e62270`, e.g. `0x141e624eb..0x141e6254c`, and its sentinel swap
/// through three `func_0x000141e660f0` copies at `0x141e6362d..0x141e6364d`;
/// the full-row version in `FUN_141e63960`, e.g. `0x141e63ca4..` and
/// `0x141e65150..0x141e65174`).
fn swap_rows(rows: &mut [DrawRow], a: usize, b: usize, width: usize) {
    if a == b {
        return;
    }
    if a < b {
        let (left, right) = rows.split_at_mut(b);
        left[a].0[..width].swap_with_slice(&mut right[0].0[..width]);
    } else {
        let (left, right) = rows.split_at_mut(a);
        left[b].0[..width].swap_with_slice(&mut right[0].0[..width]);
    }
}

/// Copies the first `width` bytes of `src` into a zeroed row (the `val`
/// buffer `rsp+0x20` of `FUN_141e62270`, `0x141e63670..`; `FUN_141e63960`
/// keeps `val` in registers, `0x141e65190..`).
fn copy_row(rows: &[DrawRow], index: usize, width: usize) -> DrawRow {
    let mut copy = DrawRow::new();
    copy.0[..width].copy_from_slice(&rows[index].0[..width]);
    copy
}

fn row_at(rows: &[DrawRow], index: isize, site: &'static str) -> Result<usize, SortError> {
    if index < 0 || index >= rows.len() as isize {
        return Err(SortError::RowOutOfRange {
            index,
            rows: rows.len(),
            site,
        });
    }
    Ok(index as usize)
}

/// The quick phase both sorts share (`0x141e62330..0x141e635c4` in
/// `FUN_141e62270`, `0x141e63a40..0x141e65054` in `FUN_141e63960`): the
/// ranges are inclusive `[lo, hi]` row indices. `cmp` is the left-scan
/// comparison; `ordered` is the median-of-three and right-scan comparison —
/// the same callback for the draw sort, but the light sort inlines a
/// NaN-false `comiss` there (`0x141e642a4`, `0x141e64b4a`).
fn quick_phase(
    rows: &mut [DrawRow],
    cmp: &impl Fn(&DrawRow, &DrawRow) -> bool,
    ordered: &impl Fn(&DrawRow, &DrawRow) -> bool,
    width: usize,
) -> Result<(), SortError> {
    let n = rows.len() as isize;
    // `{end, begin}` pairs; the client's loop exits only through a pop that
    // empties the stack (`lea 0x160(%rbp); cmp %r12,%rax; jb`, `0x141e635b4`).
    let mut stack = [(0isize, 0isize); SORT_STACK_PAIRS];
    let mut depth = 0usize;
    let mut lo = 0isize;
    let mut hi = n - 1;
    loop {
        // Median of three: mid = first + ((last - first)/0xd0 >> 1) rows
        // (`0x141e62330..0x141e62354`); then `if (mid < first) swap`,
        // `if (last < mid) swap`, `if (mid < first) swap` (`0x141e624eb`,
        // `0x141e62ad1`, `0x141e62de4`).
        let mid_index = row_at(rows, lo + ((hi - lo) >> 1), "median of three")?;
        let lo_index = row_at(rows, lo, "median of three")?;
        let hi_index = row_at(rows, hi, "median of three")?;
        if ordered(&rows[mid_index], &rows[lo_index]) {
            swap_rows(rows, mid_index, lo_index, width);
        }
        if ordered(&rows[hi_index], &rows[mid_index]) {
            swap_rows(rows, hi_index, mid_index, width);
        }
        if ordered(&rows[mid_index], &rows[lo_index]) {
            swap_rows(rows, mid_index, lo_index, width);
        }
        let mut pivot = mid_index;
        // `left = first + 1 row`, `right = last - 1 row` (`0x141e64aee`,
        // `0x141e64af5`).
        let mut left = lo + 1;
        let mut right = hi - 1;
        row_at(rows, left, "partition start")?;
        row_at(rows, right, "partition start")?;
        loop {
            // Left scan while `!(pivot < left)`, bounded by the ORIGINAL last
            // row (`0x141e6318d..0x141e631b7`: `cmp %r12,%rdi; jae`).
            if !cmp(&rows[pivot], &rows[row_at(rows, left, "left scan")?]) {
                while left < n - 1 {
                    left += 1;
                    if cmp(&rows[pivot], &rows[row_at(rows, left, "left scan")?]) {
                        break;
                    }
                }
            }
            // Right scan while `!(right < pivot)`, bounded by the ORIGINAL
            // first row (`0x141e631c6..0x141e631dd`: `cmp %r13,%rbx; jbe`);
            // the light scan's `ja` gate enters the loop on NaN and its
            // `jbe` loop walks the unordered compare down to the first row
            // (`0x141e64b4a..0x141e64b72`).
            let mut scan = right;
            if !ordered(&rows[row_at(rows, scan, "right scan")?], &rows[pivot]) {
                while scan > 0 {
                    scan -= 1;
                    if ordered(&rows[row_at(rows, scan, "right scan")?], &rows[pivot]) {
                        break;
                    }
                }
            }
            right = scan;
            if left < right {
                let left_index = row_at(rows, left, "partition swap")?;
                let right_index = row_at(rows, right, "partition swap")?;
                swap_rows(rows, left_index, right_index, width);
                // The pivot row pointer follows the swap (`0x141e634c4`,
                // `0x141e634dc`), then both scans advance.
                if pivot == left_index {
                    pivot = right_index;
                } else if pivot == right_index {
                    pivot = left_index;
                }
                left += 1;
                right -= 1;
                // `while (left <= right)` (`0x141e634f5`).
                if left > right {
                    break;
                }
            } else {
                // The scans met: step over each other and stop (`0x141e63500`).
                if left == right {
                    left += 1;
                    right -= 1;
                }
                break;
            }
        }
        // `lsize = (right - first)/0xd0`, `rsize = (last - left)/0xd0`
        // (`0x141e63523..0x141e63557`).
        let lsize = right - lo;
        let rsize = hi - left;
        if lsize <= SORT_THRESHOLD {
            lo = left;
            if rsize <= SORT_THRESHOLD {
                // Pop a pair (`0x141e63566`); an empty stack ends the phase.
                if depth == 0 {
                    return Ok(());
                }
                depth -= 1;
                lo = stack[depth].1;
                hi = stack[depth].0;
            }
            // Else continue with `[left, last]`.
        } else if rsize > SORT_THRESHOLD {
            // Push the larger side, continue with the other (`0x141e6357f`).
            if depth == SORT_STACK_PAIRS {
                return Err(SortError::StackOverflow);
            }
            if rsize < lsize {
                stack[depth] = (right, lo);
                lo = left;
            } else {
                stack[depth] = (hi, left);
                hi = right;
            }
            depth += 1;
        } else {
            // `lsize > 30` and `rsize <= 30`: continue with `[first, right]`.
            hi = right;
        }
    }
}

/// The insertion sort of `FUN_141e62270` (`0x141e635d3..0x141e6386c`).
fn insertion_sort(
    rows: &mut [DrawRow],
    cmp: &impl Fn(&DrawRow, &DrawRow) -> bool,
    width: usize,
) -> Result<(), SortError> {
    let n = rows.len() as isize;
    let last = n - 1;
    // `ubound = min(first + 0x1860, last row)` (`0x141e635e4..0x141e635fe`).
    let ubound = SENTINEL_ROWS.min(last);
    if 1 <= ubound {
        // Find the minimum of rows 1..ubound and swap it into row 0 through
        // three `func_0x000141e660f0` copies (`0x141e6362d..0x141e6364d`).
        let mut minimum = 0usize;
        for candidate in 1..=ubound as usize {
            if cmp(&rows[candidate], &rows[minimum]) {
                minimum = candidate;
            }
        }
        if minimum != 0 {
            swap_rows(rows, minimum, 0, width);
        }
    }
    for next in 1..=last as usize {
        let value = copy_row(rows, next, width);
        let mut previous = next as isize - 1;
        while cmp(&value, &rows[row_at(rows, previous, "insertion walk")?]) {
            // The shift copies row `previous` up into `previous + 1`
            // (`0x141e63730..0x141e63850`).
            let target = row_at(rows, previous + 1, "insertion shift")?;
            let (lower, upper) = rows.split_at_mut(target);
            upper[0].0[..width].copy_from_slice(&lower[previous as usize].0[..width]);
            previous -= 1;
            if previous < 0 {
                return Err(SortError::InsertionWalkBelowFirst { next });
            }
        }
        let target = (previous + 1) as usize;
        rows[target].0[..width].copy_from_slice(&value.0[..width]);
    }
    Ok(())
}

/// The insertion sort of `FUN_141e63960` (`0x141e65068..0x141e65481`): full
/// row moves; the sentinel scan is unrolled four rows at a time and its
/// compares differ on NaN (`cmovb` on the first of four, `jbe`-skip on the
/// other three and `cmovb` again in the scalar tail).
fn light_insertion_sort(rows: &mut [DrawRow]) -> Result<(), SortError> {
    let n = rows.len() as isize;
    let last = n - 1;
    let ubound = SENTINEL_ROWS.min(last);
    if 1 <= ubound {
        let ubound = ubound as usize;
        let mut minimum = 0usize;
        let mut candidate = 1usize;
        // `(ubound - first) >= 0x340` bytes: four rows or more
        // (`0x141e650a3..0x141e650b2`).
        if ubound >= 4 {
            loop {
                // `comiss 0xb8(%rbx),%xmm0; cmovb %rcx,%rbx` (`0x141e650c0`):
                // key(candidate) < key(minimum) or unordered.
                if comiss_setb(
                    rows[candidate].light_depth_key(),
                    rows[minimum].light_depth_key(),
                ) {
                    minimum = candidate;
                }
                // `movss 0xb8(%rbx),%xmm0; comiss 0x188(%rcx),%xmm0; jbe`
                // (`0x141e650d3..`): skip when key(minimum) <= key(x) or
                // unordered, so update only on an ordered `key(minimum) >
                // key(x)`.
                for step in 1..=3 {
                    let x = candidate + step;
                    let minimum_key = rows[minimum].light_depth_key();
                    let x_key = rows[x].light_depth_key();
                    if !(comiss_setb(minimum_key, x_key) || minimum_key == x_key) {
                        minimum = x;
                    }
                }
                candidate += 4;
                // `add $0x340,%rcx; cmp %r8,%rcx; jbe` with `r8 = ubound - 3`
                // rows (`0x141e6511b..`).
                if candidate + 3 > ubound {
                    break;
                }
            }
        }
        // The scalar tail (`0x141e6512c..0x141e65149`).
        while candidate <= ubound {
            if comiss_setb(
                rows[candidate].light_depth_key(),
                rows[minimum].light_depth_key(),
            ) {
                minimum = candidate;
            }
            candidate += 1;
        }
        if minimum != 0 {
            swap_rows(rows, minimum, 0, DRAW_ROW_BYTES);
        }
    }
    for next in 1..=last as usize {
        let value = copy_row(rows, next, DRAW_ROW_BYTES);
        let mut previous = next as isize - 1;
        // `comiss 0xb8(%rcx),%xmm2; jb` (`0x141e6539a`): value < previous or
        // unordered.
        while comiss_setb(
            value.light_depth_key(),
            rows[row_at(rows, previous, "insertion walk")?].light_depth_key(),
        ) {
            let target = row_at(rows, previous + 1, "insertion shift")?;
            let (lower, upper) = rows.split_at_mut(target);
            upper[0].0.copy_from_slice(&lower[previous as usize].0);
            previous -= 1;
            if previous < 0 {
                return Err(SortError::InsertionWalkBelowFirst { next });
            }
        }
        rows[(previous + 1) as usize].0.copy_from_slice(&value.0);
    }
    Ok(())
}

/// `minss dst, src` (`0x141e56985`): the second operand when either is NaN
/// or both are zero, else the smaller.
pub fn minss(dst: f32, src: f32) -> f32 {
    if (dst == 0.0 && src == 0.0) || dst.is_nan() || src.is_nan() {
        src
    } else if dst < src {
        dst
    } else {
        src
    }
}

/// `maxss dst, src` (`0x141e56989`): the second operand when either is NaN
/// or both are zero, else the larger.
pub fn maxss(dst: f32, src: f32) -> f32 {
    if (dst == 0.0 && src == 0.0) || dst.is_nan() || src.is_nan() {
        src
    } else if dst > src {
        dst
    } else {
        src
    }
}

/// The camera basis `FUN_141e568b0` reads (inferred names): `position` is
/// `f32[ctx+0x1570], [ctx+0x1574], [ctx+0x1578]`, `direction` is
/// `f32[ctx+0x1560], [ctx+0x1564], [ctx+0x1568]`.
#[derive(Clone, Copy, Debug, PartialEq)]
pub struct CameraBasis {
    /// `ctx+0x1570..0x1578`.
    pub position: [f32; 3],
    /// `ctx+0x1560..0x1568`.
    pub direction: [f32; 3],
}

/// The light shape `FUN_141e568b0` branches on: `*(u32*)(*(*light+0xd0) +
/// 200)` with `(char) == 1` selects the box.
#[derive(Clone, Copy, Debug, PartialEq)]
pub enum LightShape {
    /// A box light: the eight corners `light+0x1a0 + i*0x10` (`i < 8`; the
    /// fourth float of each corner is not read).
    Box { corners: [[f32; 3]; 8] },
    /// Any other type: position `light+0x80..0x88` and radius
    /// `f32[light+0x90]`.
    Sphere { position: [f32; 3], radius: f32 },
}

/// The dot product `(corner - camera) · direction` as the packed `subps` /
/// `mulps` / two `addps` compute it (`0x141e56951..0x141e5697b`): lanes 0
/// and 1 are added first, lane 2 last.
fn dot_relative(point: [f32; 3], basis: &CameraBasis) -> f32 {
    let x = (point[0] - basis.position[0]) * basis.direction[0];
    let y = (point[1] - basis.position[1]) * basis.direction[1];
    let z = (point[2] - basis.position[2]) * basis.direction[2];
    (x + y) + z
}

/// `FUN_141e568b0(ctx, row, light)` (`0x141e568b0`): the light depth key.
/// A box light starts at `+FLT_MAX` / `-FLT_MAX` (loads `0x141e56927` and
/// `0x141e5692f`, stores `0x141e56937`/`0x141e56941`) and folds the eight
/// corners with `minss` / `maxss`, storing `+0xb8` and `+0xbc` after each;
/// any other type stores `dot - radius` and `dot + radius` (`0x141e56c43`,
/// `0x141e56c53`).
pub fn write_light_depth_key(row: &mut DrawRow, basis: &CameraBasis, light: &LightShape) {
    match light {
        LightShape::Box { corners } => {
            row.set_light_depth_key(f32::MAX);
            row.set_dword_0xbc((-f32::MAX).to_bits());
            let mut minimum = f32::MAX;
            let mut maximum = -f32::MAX;
            for corner in corners {
                let projection = dot_relative(*corner, basis);
                minimum = minss(minimum, projection);
                maximum = maxss(maximum, projection);
                row.set_light_depth_key(minimum);
                row.set_dword_0xbc(maximum.to_bits());
            }
        }
        LightShape::Sphere { position, radius } => {
            let projection = dot_relative(*position, basis);
            row.set_light_depth_key(projection - radius);
            row.set_dword_0xbc((projection + radius).to_bits());
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    /// A 12-byte tail marker for slot `slot`.
    fn tail_tag(slot: usize) -> [u8; 12] {
        let mut tail = [0u8; 12];
        tail[..8].copy_from_slice(&(slot as u64).to_le_bytes());
        tail
    }

    fn key_row(key: f32, tag: u64) -> DrawRow {
        let mut row = DrawRow::new();
        row.set_sort_key(key);
        row.set_ptr_0x00(tag);
        row.set_dword_0xc0(tag as u32);
        row
    }

    fn keys(rows: &[DrawRow]) -> Vec<f32> {
        rows.iter().map(DrawRow::sort_key).collect()
    }

    fn light_keys(rows: &[DrawRow]) -> Vec<f32> {
        rows.iter().map(DrawRow::light_depth_key).collect()
    }

    /// A small deterministic generator (xorshift64*), so the tests need no
    /// rand crate.
    struct Rng(u64);

    impl Rng {
        fn next(&mut self) -> u64 {
            self.0 ^= self.0 << 13;
            self.0 ^= self.0 >> 7;
            self.0 ^= self.0 << 17;
            self.0
        }

        fn key(&mut self, spread: u32) -> f32 {
            (self.next() % spread as u64) as f32
        }
    }

    fn assert_ascending(keys: &[f32]) {
        for pair in keys.windows(2) {
            assert!(pair[0] <= pair[1], "{:?}", keys);
        }
    }

    #[test]
    fn drawlist_row_fill_from_a_synthetic_item() {
        let mut item = DrawItem::new();
        item.set_qword(0x98, 0x1111_2222_3333_4444);
        item.set_qword(0x90, 0x5555_6666_7777_8888);
        for (index, offset) in [0xb0, 0xc0, 0xd0, 0xe0, 0xf0, 0x100, 0x110, 0x120]
            .iter()
            .enumerate()
        {
            item.set_block(*offset, &[0xa0 + index as u8; 16]);
        }
        for offset in [
            0x58, 0x5c, 0x60, 0x64, 0x68, 0x6c, 0x130, 0x134, 0x138, 0x70, 0x74, 0x78,
        ] {
            item.set_dword(offset, 0xb000_0000 + offset as u32);
        }
        // Fields the fill never reads.
        item.set_qword(0x00, 0xdead_beef_dead_beef);
        item.set_dword(0x80, 0x1234);

        let mut list = DrawList::new();
        assert_eq!(list.count(), 0);
        assert_eq!(list.capacity(), 0);
        let index = list.push_item(&item, 7.25).expect("row");
        assert_eq!(index, 0);
        assert_eq!(list.count(), 1);
        assert_eq!(list.capacity(), 1);
        let row = &list.rows()[0];
        assert_eq!(row.ptr_0x00(), 0x1111_2222_3333_4444);
        assert_eq!(row.ptr_0x08(), 0x5555_6666_7777_8888);
        assert_eq!(row.block_0x10(), [0xa0; 16]);
        assert_eq!(row.block_0x20(), [0xa1; 16]);
        assert_eq!(row.block_0x30(), [0xa2; 16]);
        assert_eq!(row.block_0x40(), [0xa3; 16]);
        assert_eq!(row.block_0x50(), [0xa4; 16]);
        assert_eq!(row.block_0x60(), [0xa5; 16]);
        assert_eq!(row.block_0x70(), [0xa6; 16]);
        assert_eq!(row.block_0x80(), [0xa7; 16]);
        assert_eq!(row.dword_0x90(), 0xb000_0058);
        assert_eq!(row.dword_0x94(), 0xb000_005c);
        assert_eq!(row.dword_0x98(), 0xb000_0060);
        assert_eq!(row.dword_0x9c(), 0xb000_0064);
        assert_eq!(row.dword_0xa0(), 0xb000_0068);
        assert_eq!(row.dword_0xa4(), 0xb000_006c);
        assert_eq!(row.dword_0xa8(), 0xb000_0130);
        assert_eq!(row.dword_0xac(), 0xb000_0134);
        assert_eq!(row.dword_0xb0(), 0xb000_0138);
        assert_eq!(row.sort_key(), 7.25);
        assert_eq!(row.sort_key_bits(), 7.25f32.to_bits());
        assert_eq!(row.light_depth_key_bits(), 0xb000_0070);
        assert_eq!(row.dword_0xbc(), 0xb000_0074);
        assert_eq!(row.dword_0xc0(), 0xb000_0078);
        // The acquire's clear and `-1` stores, and the untouched tail.
        assert_eq!(&row.bytes()[0xc4..], &[0; 12]);
        assert_eq!(row.dword_0xcc(), 0);
        // A bare acquire leaves the `-1` qwords and the clear in place.
        let row = list.acquire_row().expect("row");
        assert_eq!(row.ptr_0x00(), u64::MAX);
        assert_eq!(row.ptr_0x08(), u64::MAX);
        assert!(row.bytes()[0x10..].iter().all(|byte| *byte == 0));
        fill_draw_row(row, &DrawItem::new(), 1.0);
        assert_eq!(list.count(), 2);
        assert_eq!(list.capacity(), 2);
        assert_eq!(list.rows()[1].ptr_0x00(), 0);
        assert_eq!(list.rows()[1].sort_key(), 1.0);
        // The grow policy `max(count + 1, cap + cap / 2)` takes the
        // capacity 1 -> 2 -> 3 -> 4.
        assert_eq!(list.push_item(&DrawItem::new(), 2.0), Some(2));
        assert_eq!(list.capacity(), 3);
        assert_eq!(list.push_item(&DrawItem::new(), 3.0), Some(3));
        assert_eq!(list.capacity(), 4);
        assert_eq!(list.all_rows().len(), 4);
        assert_eq!(list.rows().len(), 4);
        assert!(DrawItem::from_bytes(&[0; 0x13f]).is_none());
        assert_eq!(DrawItem::from_bytes(&item.bytes()[..0x140]), Some(item));
    }

    #[test]
    fn drawlist_comparator_is_a_lt_b_with_nan_true() {
        let a = key_row(1.0, 0);
        let b = key_row(2.0, 0);
        let nan = key_row(f32::NAN, 0);
        assert!(draw_comparator(&a, &b));
        assert!(!draw_comparator(&b, &a));
        assert!(!draw_comparator(&a, &a));
        assert!(draw_comparator(&nan, &a));
        assert!(draw_comparator(&a, &nan));
        assert!(draw_comparator(&nan, &nan));
        assert!(comiss_setb(f32::NEG_INFINITY, 0.0));
        assert!(!comiss_setb(0.0, -0.0));
        assert!(!comiss_setb(f32::INFINITY, f32::INFINITY));
    }

    #[test]
    fn drawlist_sort_matches_sort_by_on_random_inputs() {
        let mut rng = Rng(0x9e37_79b9_7f4a_7c15);
        for n in [2usize, 3, 5, 16, 30, 31, 32, 33, 64, 100, 257, 1000] {
            let mut rows: Vec<DrawRow> = (0..n)
                .map(|tag| key_row(rng.key(1000), tag as u64))
                .collect();
            let mut expected = keys(&rows);
            expected.sort_by(f32::total_cmp);
            sort_rows(&mut rows, draw_comparator).expect("sort");
            assert_eq!(keys(&rows), expected, "n = {}", n);
            assert_ascending(&keys(&rows));
            // Every row survived exactly once, tag and last dword intact.
            let mut tags: Vec<u64> = rows.iter().map(DrawRow::ptr_0x00).collect();
            tags.sort_unstable();
            let mut all: Vec<u64> = (0..n as u64).collect();
            all.sort_unstable();
            assert_eq!(tags, all);
            assert!(rows
                .iter()
                .all(|row| row.ptr_0x00() as u32 == row.dword_0xc0()));
        }
        // Through the wrapper: count 0 and 1 are no-ops.
        let mut list = DrawList::new();
        assert_eq!(list.sort(), Ok(()));
        list.push_item(&DrawItem::new(), 3.0);
        assert_eq!(list.sort(), Ok(()));
        list.push_item(&DrawItem::new(), -1.0);
        list.push_item(&DrawItem::new(), 2.0);
        assert_eq!(list.sort(), Ok(()));
        assert_eq!(keys(list.rows()), [-1.0, 2.0, 3.0]);
    }

    #[test]
    fn drawlist_sort_handles_equal_keys_organ_pipes_and_reversed_inputs() {
        // All equal.
        let mut rows: Vec<DrawRow> = (0..200).map(|tag| key_row(4.0, tag)).collect();
        sort_rows(&mut rows, draw_comparator).expect("sort");
        assert!(rows.iter().all(|row| row.sort_key() == 4.0));
        assert_ascending(&keys(&rows));
        // Organ pipe and reversed with many ties.
        for n in [31usize, 32, 100, 10_000] {
            let mut organ: Vec<DrawRow> = (0..n)
                .map(|i| key_row((i.min(n - 1 - i) / 7) as f32, i as u64))
                .collect();
            let mut expected = keys(&organ);
            expected.sort_by(f32::total_cmp);
            sort_rows(&mut organ, draw_comparator).expect("sort");
            assert_eq!(keys(&organ), expected, "organ n = {}", n);
            let mut reversed: Vec<DrawRow> =
                (0..n).map(|i| key_row((n - i) as f32, i as u64)).collect();
            let mut expected = keys(&reversed);
            expected.sort_by(f32::total_cmp);
            sort_rows(&mut reversed, draw_comparator).expect("sort");
            assert_eq!(keys(&reversed), expected, "reversed n = {}", n);
            let mut sorted: Vec<DrawRow> = (0..n).map(|i| key_row(i as f32, i as u64)).collect();
            sort_rows(&mut sorted, draw_comparator).expect("sort");
            assert_eq!(keys(&sorted), (0..n).map(|i| i as f32).collect::<Vec<_>>());
            // Two values only.
            let mut two: Vec<DrawRow> = (0..n)
                .map(|i| key_row(((i * 7919) % 2) as f32, i as u64))
                .collect();
            sort_rows(&mut two, draw_comparator).expect("sort");
            assert_eq!(
                keys(&two).iter().filter(|key| **key == 0.0).count(),
                (0..n).filter(|i| i * 7919 % 2 == 0).count()
            );
            assert_ascending(&keys(&two));
        }
    }

    #[test]
    fn drawlist_sort_sentinel_bound_is_30_rows() {
        // 30 rows (no quick phase): the sentinel scans rows 1..=29, so the
        // minimum of the whole list (row 29, key 21) is swapped into row 0
        // before the main pass; row 0's 100 lands at the end.
        let mut rows: Vec<DrawRow> = (0..30)
            .map(|i| key_row(if i == 0 { 100.0 } else { 50.0 - i as f32 }, i as u64))
            .collect();
        sort_rows(&mut rows, draw_comparator).expect("sort");
        assert_eq!(rows[0].ptr_0x00(), 29);
        assert_eq!(rows[0].sort_key(), 21.0);
        assert_eq!(rows[1].ptr_0x00(), 28);
        assert_eq!(rows[28].ptr_0x00(), 1);
        assert_eq!(rows[29].ptr_0x00(), 0);
        assert_eq!(
            keys(&rows),
            (0..30)
                .map(|i| if i == 29 { 100.0 } else { 21.0 + i as f32 })
                .collect::<Vec<_>>()
        );
        // 31 rows run the quick phase first; a permutation still ends sorted.
        let mut rows: Vec<DrawRow> = (0..31)
            .map(|i| key_row(((i * 13) % 31) as f32, i as u64))
            .collect();
        sort_rows(&mut rows, draw_comparator).expect("sort");
        assert_eq!(keys(&rows), (0..31).map(|i| i as f32).collect::<Vec<_>>());
        // A minimum outside the sentinel's 30 rows is still placed by the
        // main pass: the smallest key sits in row 100 of 101 rows.
        let mut rows: Vec<DrawRow> = (0..101)
            .map(|i| key_row(if i == 100 { -1.0 } else { 1000.0 + i as f32 }, i as u64))
            .collect();
        sort_rows(&mut rows, draw_comparator).expect("sort");
        assert_eq!(rows[0].sort_key(), -1.0);
        assert_eq!(rows[0].ptr_0x00(), 100);
        assert_eq!(
            keys(&rows)[1..],
            (0..100).map(|i| 1000.0 + i as f32).collect::<Vec<_>>()
        );
        // 31 light rows: the sentinel bound `first + 0x1860` is row 30, so
        // the unrolled body and its scalar tail cover exactly rows 1..=30.
        let mut rows: Vec<DrawRow> = (0..31)
            .map(|i| {
                let mut row = DrawRow::new();
                row.set_light_depth_key(if i == 30 { -5.0 } else { i as f32 });
                row.set_ptr_0x00(i as u64);
                row
            })
            .collect();
        sort_light_rows(&mut rows).expect("sort");
        assert_eq!(rows[0].ptr_0x00(), 30);
        assert_eq!(
            light_keys(&rows),
            (0..31)
                .map(|i| if i == 0 { -5.0 } else { i as f32 - 1.0 })
                .collect::<Vec<_>>()
        );
        assert_eq!(SENTINEL_ROWS, 0x1860 / DRAW_ROW_BYTES as isize);
    }

    #[test]
    fn drawlist_general_sort_leaves_the_trailing_12_bytes_in_place() {
        let mut rng = Rng(0x1234_5678_9abc_def0);
        let n = 500;
        let mut rows: Vec<DrawRow> = (0..n)
            .map(|i| {
                let mut row = key_row(rng.key(50), i as u64);
                // The tail carries the slot index: it must stay with the slot.
                row.bytes_mut()[0xc4..].copy_from_slice(&tail_tag(i));
                row
            })
            .collect();
        let tails: Vec<[u8; 12]> = rows.iter().map(DrawRow::tail).collect();
        sort_rows(&mut rows, draw_comparator).expect("sort");
        assert_ascending(&keys(&rows));
        for (slot, row) in rows.iter().enumerate() {
            assert_eq!(row.tail(), tails[slot], "slot {}", slot);
            assert_eq!(row.tail(), tail_tag(slot));
        }
        // The light sort, by contrast, moves the whole row: slot `s` ends up
        // holding origin slot `499 - s`, tail included.
        let mut rows: Vec<DrawRow> = (0..500)
            .map(|i| {
                let mut row = DrawRow::new();
                row.set_light_depth_key(499.0 - i as f32);
                row.bytes_mut()[0xc4..].copy_from_slice(&tail_tag(i));
                row
            })
            .collect();
        sort_light_rows(&mut rows).expect("sort");
        assert_eq!(
            light_keys(&rows),
            (0..500).map(|i| i as f32).collect::<Vec<_>>()
        );
        for (slot, row) in rows.iter().enumerate() {
            assert_eq!(row.tail(), tail_tag(499 - slot), "slot {}", slot);
        }
    }

    #[test]
    fn drawlist_light_sort_matches_sort_by() {
        let mut rng = Rng(0xdead_beef_cafe_1234);
        for n in [2usize, 3, 4, 5, 31, 32, 33, 64, 100, 257, 1000] {
            let mut rows: Vec<DrawRow> = (0..n)
                .map(|tag| {
                    let mut row = DrawRow::new();
                    row.set_light_depth_key(rng.key(997) / 8.0);
                    row.set_ptr_0x00(tag as u64);
                    row
                })
                .collect();
            let mut expected = light_keys(&rows);
            expected.sort_by(f32::total_cmp);
            sort_light_rows(&mut rows).expect("sort");
            assert_eq!(light_keys(&rows), expected, "n = {}", n);
            let mut tags: Vec<u64> = rows.iter().map(DrawRow::ptr_0x00).collect();
            tags.sort_unstable();
            assert_eq!(tags, (0..n as u64).collect::<Vec<_>>());
        }
        // The sentinel's four-row unroll: 4..=30 rows all take the scalar
        // tail after the unrolled body; every permutation of a small set
        // sorts.
        let mut rng = Rng(77);
        for n in 1..=40usize {
            let mut rows: Vec<DrawRow> = (0..n)
                .map(|i| {
                    let mut row = DrawRow::new();
                    row.set_light_depth_key(((i * 7919 + rng.next() as usize) % 11) as f32);
                    row
                })
                .collect();
            let mut expected = light_keys(&rows);
            expected.sort_by(f32::total_cmp);
            sort_light_rows(&mut rows).expect("sort");
            assert_eq!(light_keys(&rows), expected, "n = {}", n);
        }
    }

    #[test]
    fn drawlist_nan_key_is_pinned_as_the_client_behaves() {
        // The comparator reports NaN as "less" either way. Two rows: the
        // sentinel pass swaps the NaN row into row 0 (cmp(NaN, 1.0) is true),
        // then the main walk compares 1.0 against it, shifts it down and
        // would read row -1: the port stops with the error and the array as
        // the client left it.
        let mut rows = [key_row(1.0, 10), key_row(f32::NAN, 20)];
        rows[0].bytes_mut()[0xc4..].copy_from_slice(&tail_tag(1));
        rows[1].bytes_mut()[0xc4..].copy_from_slice(&tail_tag(2));
        let error = sort_rows(&mut rows, draw_comparator).unwrap_err();
        assert_eq!(error, SortError::InsertionWalkBelowFirst { next: 1 });
        assert!(error.to_string().contains("below `first`"));
        // Row 0 now holds the NaN row; row 1 was overwritten by the shift of
        // row 0's 0xc4 bytes, so its tag moved with it.
        assert!(rows[0].sort_key().is_nan());
        assert!(rows[1].sort_key().is_nan());
        assert_eq!(rows[0].ptr_0x00(), 20);
        assert_eq!(rows[1].ptr_0x00(), 20);
        assert_eq!(rows[1].dword_0xc0(), 20);
        // The trailing 12 bytes stayed with their slots.
        assert_eq!(rows[0].tail(), tail_tag(1));
        assert_eq!(rows[1].tail(), tail_tag(2));
        // A NaN as the only row never sorts (n <= 1).
        assert_eq!(
            sort_rows(&mut [key_row(f32::NAN, 1)], draw_comparator),
            Ok(())
        );
        // With the NaN already in row 0 and every later key larger, the
        // sentinel pass still swaps (cmp(p, NaN) is true for p = 1) and the
        // walk for the swapped row meets the NaN again.
        let mut rows = [key_row(f32::NAN, 0), key_row(5.0, 1), key_row(6.0, 2)];
        assert_eq!(
            sort_rows(&mut rows, draw_comparator),
            Err(SortError::InsertionWalkBelowFirst { next: 1 })
        );
        // The light sort behaves the same on its key.
        let mut rows = [DrawRow::new(), DrawRow::new()];
        rows[0].set_light_depth_key(1.0);
        rows[1].set_light_depth_key(f32::NAN);
        assert_eq!(
            sort_light_rows(&mut rows),
            Err(SortError::InsertionWalkBelowFirst { next: 1 })
        );
        assert!(rows[0].light_depth_key().is_nan() && rows[1].light_depth_key().is_nan());
    }

    #[test]
    fn drawlist_light_depth_key_box_and_sphere() {
        let basis = CameraBasis {
            position: [1.0, 2.0, 3.0],
            direction: [0.0, 0.0, 2.0],
        };
        // Box: corner z projections (z - 3) * 2 over the eight corners.
        let mut corners = [[0.0f32; 3]; 8];
        for (index, corner) in corners.iter_mut().enumerate() {
            *corner = [10.0 + index as f32, -4.0, 1.0 + index as f32];
        }
        let mut row = DrawRow::new();
        write_light_depth_key(&mut row, &basis, &LightShape::Box { corners });
        assert_eq!(row.light_depth_key(), (1.0 - 3.0) * 2.0);
        assert_eq!(
            row.light_depth_key_bits(),
            f32::to_bits(row.light_depth_key())
        );
        assert_eq!(row.dword_0xbc(), 10.0f32.to_bits());
        // The box path writes only +0xb8 and +0xbc (the +0xcc dword is open).
        assert_eq!(row.dword_0xcc(), 0);
        assert_eq!(&row.bytes()[..0xb8], &[0; 0xb8]);
        // Sphere: dot - radius and dot + radius.
        let mut row = DrawRow::new();
        write_light_depth_key(
            &mut row,
            &basis,
            &LightShape::Sphere {
                position: [100.0, 100.0, 5.0],
                radius: 1.5,
            },
        );
        assert_eq!(row.light_depth_key(), (5.0 - 3.0) * 2.0 - 1.5);
        assert_eq!(row.dword_0xbc(), 5.5f32.to_bits());
        // The dot adds lanes 0 and 1 before lane 2; the SSE min/max rules.
        assert_eq!(minss(1.0, f32::NAN).to_bits(), f32::NAN.to_bits());
        assert!(minss(f32::NAN, 1.0) == 1.0);
        assert!(minss(-0.0, 0.0).to_bits() == 0.0f32.to_bits());
        assert!(minss(0.0, -0.0).to_bits() == (-0.0f32).to_bits());
        assert!(maxss(2.0, 1.0) == 2.0 && maxss(1.0, 2.0) == 2.0);
        assert!(maxss(1.0, f32::NAN).is_nan());
        // `minss`/`maxss dst, src` hand the second operand through on NaN: a
        // NaN corner makes both running values NaN, and the next corner
        // replaces them with its own projection (corner 4 -> 4.0 and 4.0),
        // so the fold restarts from there; a NaN in the last corner stays.
        let mut corners = [[0.0f32; 3]; 8];
        for (index, corner) in corners.iter_mut().enumerate() {
            *corner = [10.0 + index as f32, -4.0, 1.0 + index as f32];
        }
        corners[3] = [f32::NAN, 0.0, 0.0];
        let mut row = DrawRow::new();
        write_light_depth_key(&mut row, &basis, &LightShape::Box { corners });
        assert_eq!(row.light_depth_key(), 4.0);
        assert_eq!(row.dword_0xbc(), 10.0f32.to_bits());
        corners[3] = [10.0, -4.0, 4.0];
        corners[7] = [f32::NAN, 0.0, 0.0];
        let mut row = DrawRow::new();
        write_light_depth_key(&mut row, &basis, &LightShape::Box { corners });
        assert!(row.light_depth_key().is_nan());
        assert!(f32::from_bits(row.dword_0xbc()).is_nan());
    }

    #[test]
    fn drawlist_ten_thousand_rows() {
        let mut rng = Rng(42);
        let n = 10_000;
        let mut rows: Vec<DrawRow> = (0..n)
            .map(|i| key_row(if i % 1000 == 0 { 0.5 } else { rng.key(64) }, i as u64))
            .collect();
        let mut expected = keys(&rows);
        expected.sort_by(f32::total_cmp);
        sort_rows(&mut rows, draw_comparator).expect("sort");
        assert_eq!(keys(&rows), expected);
        let mut rows: Vec<DrawRow> = (0..n)
            .map(|i| {
                let mut row = DrawRow::new();
                row.set_light_depth_key(rng.key(64));
                row.set_dword_0xc0(i as u32);
                row
            })
            .collect();
        let mut expected = light_keys(&rows);
        expected.sort_by(f32::total_cmp);
        sort_light_rows(&mut rows).expect("sort");
        assert_eq!(light_keys(&rows), expected);
    }

    #[test]
    fn drawlist_light_quick_phase_comparator_nan_rules_match_the_client() {
        let light_row = |key: f32| {
            let mut row = DrawRow::new();
            row.set_light_depth_key(key);
            row
        };
        let one = light_row(1.0);
        let two = light_row(2.0);
        let nan = light_row(f32::NAN);
        // The left scan keeps the draw NaN-true rule (`comiss` + `jb`).
        assert!(light_comparator(&nan, &one));
        assert!(light_comparator(&one, &nan));
        assert!(light_comparator(&one, &two));
        assert!(!light_comparator(&one, &one));
        // The median-of-three and right-scan compare is an ordered strict
        // `a < b` (`comiss` + `jbe`/`ja`): NaN compares false, so the light
        // median does not swap on NaN and the right scan enters its loop.
        assert!(light_comparator_ordered(&one, &two));
        assert!(!light_comparator_ordered(&two, &one));
        assert!(!light_comparator_ordered(&one, &one));
        assert!(!light_comparator_ordered(&nan, &one));
        assert!(!light_comparator_ordered(&one, &nan));
        assert!(!light_comparator_ordered(&nan, &nan));
    }

    #[test]
    fn drawlist_light_sort_with_a_nan_key_stays_inside_the_array() {
        // With a NaN key among 40 rows the light quick phase (median no
        // swap on NaN, right scan entering the loop and stopping at the
        // first row) never reads outside `[first, last)`: the only failure
        // mode is the client's own NaN-true insertion walk below `first`.
        for nan_at in [0usize, 1, 10, 20, 31, 39] {
            let mut rows: Vec<DrawRow> = (0..40)
                .map(|i| {
                    let mut row = DrawRow::new();
                    row.set_light_depth_key(if i == nan_at {
                        f32::NAN
                    } else {
                        (i * 37 % 41) as f32
                    });
                    row.set_ptr_0x00(i as u64);
                    row
                })
                .collect();
            match sort_light_rows(&mut rows) {
                Err(SortError::InsertionWalkBelowFirst { .. }) => {}
                Err(other) => panic!("nan_at {nan_at}: {other:?}"),
                // The quick phase can leave the NaN far enough right that
                // the walk never crosses it.
                Ok(()) => {}
            }
        }
    }
}
