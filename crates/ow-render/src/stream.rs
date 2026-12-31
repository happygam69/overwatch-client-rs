//! The pm_dx11 command stream: `0x2000`-byte segments, the record allocator
//! `FUN_142675e70` (`0x142675e70`), the reset `FUN_1426646d0` (`0x1426646d0`),
//! the end record `FUN_14266c4e0` (`0x14266c4e0`) and the two side-array
//! copiers `FUN_142660c80` / `FUN_142660bd0` (`0x142660c80`, `0x142660bd0`).
//!
//! A command list owns two streams of this shape (R4 §1): the main stream `S1`
//! at `cmdlist+0x28` and the data (side-array) stream `S2` at `cmdlist+0x50`,
//! both drawing their segments from one host allocator.
//!
//! | stream offset | width | meaning |
//! |---|---|---|
//! | `+0x00` | qword | host: `host+0x08` is the free-segment list; `host->vt[+0x18](host, 0x2000, 0x10)` allocates a segment |
//! | `+0x08` | qword | head segment |
//! | `+0x10` | qword | write-cursor segment (the allocator appends here) |
//! | `+0x18` | qword | replay-cursor segment |
//! | `+0x20` | u32 | replay offset inside the replay-cursor segment |
//! | `+0x24` | byte | flag: set by the reset, cleared by `End` |
//!
//! A segment is `0x2000` bytes: `+0x00` `next` (qword), `+0x08` `used` (u32,
//! data bytes only), `+0x0c` pad, data from `+0x10` (`0x1ff0` bytes). Every
//! record is written by the leaf pattern `P = FUN_142675e70(S, size, 8)`,
//! `P[0] = opcode (u32)`, `P[4] = size (u32)`, payload at `P+8`, and the
//! replay (`FUN_14266c690`) reads it back as `opcode @cursor+0x10`, `size
//! @cursor+0x14`, payload `@cursor+0x18` with `cursor = P - 0x10`.
//!
//! [`Segment::image`] is the segment's whole memory image (header then
//! records), so a test can pin a segment byte for byte. The one field that is
//! a client heap address — `next` — holds the index of the next segment in
//! [`CommandStream::segments`]: `0` ends the chain (the client's null), which
//! is unambiguous because the head is index 0 and is never anybody's `next`.
//! The host allocator's zero-initialisation of a fresh segment was not read
//! (`open:` the `vt[+0x18]` body); this crate zero-fills, so the bytes a
//! writer leaves unwritten (record padding, the `+0x0c` pad) read `0`.

use std::fmt;

/// `SEGMENT_BYTES`: the `host->vt[+0x18](host, 0x2000, 0x10)` allocation
/// (`0x142675eba..0x142675ece`).
pub const SEGMENT_BYTES: usize = 0x2000;
/// The segment header `{u64 next, u32 used, u32 pad}`; data starts after it.
pub const SEGMENT_HEADER: usize = 0x10;
/// `0x2000 - 0x10`: the data capacity the allocator checks against
/// (`0x142675ea0`, `cmp %rcx,%r8` with `rcx = 0x1ff0 - size`).
pub const SEGMENT_DATA: usize = 0x1ff0;
/// The `{u32 opcode, u32 size}` prefix of every record; the payload starts
/// at `+8`.
pub const RECORD_PREFIX: usize = 8;
/// The alignment every record writer passes (`FUN_142675e70(S, size, 8)`).
pub const WRITER_ALIGN: u32 = 8;
/// The opcode of the end record `FUN_14266c4e0` writes.
pub const END_OPCODE: u32 = 0x00;
/// The size of the end record (`{0, 8}`).
pub const END_RECORD_SIZE: u32 = 8;
/// The segment header's `next` offset.
const SEGMENT_NEXT: usize = 0x00;
/// The segment header's `used` offset.
const SEGMENT_USED: usize = 0x08;

/// One `0x2000`-byte segment: the header followed by the records.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct Segment {
    bytes: Vec<u8>,
}

impl Segment {
    fn zeroed() -> Self {
        Self {
            bytes: vec![0u8; SEGMENT_BYTES],
        }
    }

    /// The whole `0x2000`-byte memory image: `{next, used, pad}` then data.
    pub fn image(&self) -> &[u8] {
        &self.bytes
    }

    /// The data area `+0x10..+0x2000` (records and unwritten tail).
    pub fn data(&self) -> &[u8] {
        &self.bytes[SEGMENT_HEADER..]
    }

    fn u32_at(&self, at: usize) -> u32 {
        u32::from_le_bytes(
            self.bytes[at..at + 4]
                .try_into()
                .expect("a u32 is four bytes"),
        )
    }

    fn set_u32(&mut self, at: usize, value: u32) {
        self.bytes[at..at + 4].copy_from_slice(&value.to_le_bytes());
    }

    /// `+0x00`: the next segment's index in the stream's chain, `0` for the
    /// last segment (the client stores the next segment's address).
    pub fn next(&self) -> u64 {
        u64::from_le_bytes(
            self.bytes[SEGMENT_NEXT..SEGMENT_NEXT + 8]
                .try_into()
                .expect("a u64 is eight bytes"),
        )
    }

    fn set_next(&mut self, next: u64) {
        self.bytes[SEGMENT_NEXT..SEGMENT_NEXT + 8].copy_from_slice(&next.to_le_bytes());
    }

    /// `+0x08`: the data bytes in use (the allocator's `aligned + size`).
    pub fn used(&self) -> u32 {
        self.u32_at(SEGMENT_USED)
    }

    fn set_used(&mut self, used: u32) {
        self.set_u32(SEGMENT_USED, used);
    }

    /// Shrink the used byte count; a larger value is ignored. The client
    /// never does this (a record past `used` only exists on a corrupt
    /// stream); the executor's truncation test uses it.
    pub fn truncate_used(&mut self, used: u32) {
        if used < self.used() {
            self.set_used(used);
        }
    }
}

/// Where the allocator placed a record: `offset` is the byte offset of `P`
/// inside the segment's image, i.e. `0x10 + aligned` (`0x142675ef1..
/// 0x142675ef8`: `add $0x10,%rbx; mov %r8d,%eax; add %rbx,%rax`).
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct StreamOffset {
    pub segment: usize,
    pub offset: usize,
}

/// `(used - 1 + align) & -align` (`0x142675e90..0x142675e9d`: `mov
/// 0x8(%rbx),%r9d; dec %r9d; add %r8d,%r9d; neg %r8d; and %r9d,%r8d` —
/// computed in 32 bits, so `used == 0` wraps through `0xffffffff` to `0`).
pub const fn round_up(value: u32, align: u32) -> u32 {
    value.wrapping_sub(1).wrapping_add(align) & align.wrapping_neg()
}

/// The allocator's refusals. Neither case occurs in the client: every
/// caller passes `align` 1, 4 or 8, and no record or side array is larger
/// than a segment.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum StreamError {
    /// `size > 0x1ff0`: the client computes `0x1ff0 - size` in 64 bits, so
    /// the comparison never triggers and the writer overruns the segment.
    RecordTooLarge { size: u32 },
    /// `align == 0`: `x & -0` is `0`, every allocation would overlap at the
    /// segment's start.
    InvalidAlign { align: u32 },
}

impl fmt::Display for StreamError {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        match self {
            Self::RecordTooLarge { size } => write!(
                f,
                "allocation of 0x{size:x} bytes exceeds the 0x{SEGMENT_DATA:x}-byte segment data area"
            ),
            Self::InvalidAlign { align } => {
                write!(f, "allocation alignment 0x{align:x} is zero")
            }
        }
    }
}

impl std::error::Error for StreamError {}

/// A record the allocator has placed, with its bytes ready for the writer:
/// `P[0]` and `P[4]` already hold `opcode` and `size`, the payload at `+8`
/// is the writer's to fill. Offsets are record-relative (`P+at`).
#[derive(Debug)]
pub struct RecordWriter<'s> {
    /// The record's `P` in its segment.
    pub at: StreamOffset,
    bytes: &'s mut [u8],
}

impl RecordWriter<'_> {
    pub fn u8(&mut self, at: usize, value: u8) {
        self.bytes[at] = value;
    }

    pub fn u32(&mut self, at: usize, value: u32) {
        self.bytes[at..at + 4].copy_from_slice(&value.to_le_bytes());
    }

    pub fn u64(&mut self, at: usize, value: u64) {
        self.bytes[at..at + 8].copy_from_slice(&value.to_le_bytes());
    }

    /// The float's bit pattern (so `-0.0` and NaN payloads survive).
    pub fn f32(&mut self, at: usize, value: f32) {
        self.u32(at, value.to_bits());
    }

    pub fn bytes(&mut self, at: usize, value: &[u8]) {
        self.bytes[at..at + value.len()].copy_from_slice(value);
    }
}

/// One located record as [`CommandStream::records`] yields it.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct RecordRef {
    pub segment: usize,
    /// The record's `P` in [`Segment::image`].
    pub offset: usize,
    pub opcode: u32,
    /// The record's total size including the 8-byte prefix.
    pub size: u32,
}

impl RecordRef {
    /// The record's `P`, for [`CommandStream::record_bytes`].
    pub const fn at(self) -> StreamOffset {
        StreamOffset {
            segment: self.segment,
            offset: self.offset,
        }
    }

    /// The record's bytes, `{opcode, size, payload}`.
    pub fn bytes<'s>(&self, stream: &'s CommandStream) -> &'s [u8] {
        stream.record_bytes(self.at(), self.size as usize)
    }
}

/// A command stream: the chain of segments, the write cursor and the flag.
///
/// The client object also keeps the replay cursor (`+0x18`, `+0x20`); the
/// replay of a fresh chain starts at the head, offset `0x10` in this frame,
/// which is where [`CommandStream::records`] starts.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct CommandStream {
    /// The segment chain, head first. Every segment is exactly
    /// [`SEGMENT_BYTES`] long.
    pub segments: Vec<Segment>,
    /// The index in `segments` of the write-cursor segment (`+0x10`).
    pub write: usize,
    /// `+0x24`: `1` after the reset, `0` after [`CommandStream::end`]
    /// (`IsRecording`, `FUN_142674070` reads `ctx+0x4c`).
    pub flag: bool,
    /// The host's free-segment list (`host+0x08`), top of stack last. The
    /// client's two streams draw from one shared host list; keeping one per
    /// stream here only changes which physical segment is reused, never the
    /// bytes a writer puts in it.
    free: Vec<Segment>,
}

impl Default for CommandStream {
    fn default() -> Self {
        Self::new()
    }
}

impl CommandStream {
    /// A stream in its reset state: one empty segment, flag set.
    pub fn new() -> Self {
        Self {
            segments: vec![Segment::zeroed()],
            write: 0,
            flag: true,
            free: Vec::new(),
        }
    }

    /// `FUN_1426646d0(S, host)` (`0x1426646d0`): every segment of the chain
    /// is returned to the host's free list in chain order (`0x1426646e2..
    /// 0x1426646f9`, so the last segment is the next one popped), one
    /// segment is popped or allocated, its `next` and `used` are zeroed
    /// (`*seg = 0`, `seg->used = 0` — the data area is not cleared), and the
    /// stream restarts on it with the flag set (`0x14266472f..0x14266473e`).
    pub fn reset(&mut self) {
        self.free.append(&mut self.segments);
        let mut segment = self.free.pop().unwrap_or_else(Segment::zeroed);
        segment.set_next(0);
        segment.set_used(0);
        self.segments.push(segment);
        self.write = 0;
        self.flag = true;
    }

    /// `FUN_142675e70(S, size, align)` (`0x142675e70`):
    ///
    /// ```text
    /// cur     = S->write_seg                        0x142675e7f  mov 0x10(%rcx),%rbx
    /// rcx     = 0x1ff0 - size (64 bits)             0x142675e88..0x142675e8d
    /// aligned = (cur->used - 1 + align) & -align   0x142675e90..0x142675e9d
    /// if aligned > rcx:                            0x142675ea0  cmp %rcx,%r8 ; jbe 0x142675ee5
    ///     seg = host->free ? pop : vt[+0x18](host, 0x2000, 0x10)
    ///                                              0x142675ea5..0x142675ece
    ///     seg->next = 0                            0x142675ed1
    ///     cur->next = seg                          0x142675edb
    ///     S->write_seg = seg ; cur = seg ; aligned = 0
    ///                                              0x142675ed8..0x142675ee1
    /// cur->used = aligned + size                   0x142675ee5..0x142675eee
    /// return cur + 0x10 + aligned                  0x142675ef1..0x142675ef8
    /// ```
    pub fn alloc(&mut self, size: u32, align: u32) -> Result<StreamOffset, StreamError> {
        if align == 0 {
            return Err(StreamError::InvalidAlign { align });
        }
        if size > SEGMENT_DATA as u32 {
            return Err(StreamError::RecordTooLarge { size });
        }
        Ok(self.alloc_unchecked(size, align))
    }

    /// The arithmetic of `FUN_142675e70` with its two guards already
    /// decided: `align != 0` and `size <= 0x1ff0`.
    fn alloc_unchecked(&mut self, size: u32, align: u32) -> StreamOffset {
        let mut current = self.write;
        let mut aligned = round_up(self.segments[current].used(), align);
        if aligned > SEGMENT_DATA as u32 - size {
            let mut segment = self.free.pop().unwrap_or_else(Segment::zeroed);
            segment.set_next(0);
            let next = self.segments.len();
            self.segments.push(segment);
            self.segments[current].set_next(next as u64);
            self.write = next;
            current = next;
            aligned = 0;
        }
        self.segments[current].set_used(aligned + size);
        StreamOffset {
            segment: current,
            offset: SEGMENT_HEADER + aligned as usize,
        }
    }

    /// The record writers' leaf pattern `P = FUN_142675e70(S, SIZE, 8)` with
    /// `P[0] = opcode`, `P[4] = SIZE`. `SIZE` is checked at compile time to
    /// be a multiple of 8 no larger than the data area, which is what keeps
    /// every main-stream record 8-aligned (`aligned == used` always) and
    /// makes the allocation infallible.
    pub fn alloc_record<const SIZE: u32>(&mut self, opcode: u32) -> RecordWriter<'_> {
        const {
            assert!(
                SIZE >= RECORD_PREFIX as u32
                    && SIZE <= SEGMENT_DATA as u32
                    && SIZE % WRITER_ALIGN == 0,
                "a main-stream record size is a multiple of 8 no larger than 0x1ff0"
            );
        }
        let at = self.alloc_unchecked(SIZE, WRITER_ALIGN);
        let bytes = &mut self.segments[at.segment].bytes[at.offset..at.offset + SIZE as usize];
        bytes[..4].copy_from_slice(&opcode.to_le_bytes());
        bytes[4..8].copy_from_slice(&SIZE.to_le_bytes());
        RecordWriter { at, bytes }
    }

    /// `FUN_14266c4e0` (`0x14266c4e0`): appends the end record `{0, 8}`
    /// (`FUN_142675e70(ctx + 0x28, 8, 8)` then `*P = 0`, `P[1] = 8`) and
    /// clears this stream's flag (`stream + 0x24`). The client zeroes the
    /// caller's 16-byte output on the same path; the second stream's flag is
    /// cleared by [`crate::record::Recorder::end`].
    pub fn end(&mut self) -> StreamOffset {
        let at = self.alloc_record::<{ END_RECORD_SIZE }>(END_OPCODE).at;
        self.flag = false;
        at
    }

    /// The `used` field (`+0x08`) of segment `index`.
    pub fn used(&self, segment: usize) -> usize {
        self.segments[segment].used() as usize
    }

    /// The `size` bytes of the record placed at `at`.
    pub fn record_bytes(&self, at: StreamOffset, size: usize) -> &[u8] {
        &self.segments[at.segment].bytes[at.offset..at.offset + size]
    }

    /// Writable access to the `len` bytes the allocator placed at `at`
    /// (a side array, or a record before [`Self::alloc_record`] existed).
    pub fn bytes_mut(&mut self, at: StreamOffset, len: usize) -> &mut [u8] {
        &mut self.segments[at.segment].bytes[at.offset..at.offset + len]
    }

    /// Every record of the chain, the way the replay loop walks it
    /// (`0x14266c740..0x14266c762`): start at the head's first record
    /// (`offset 0x10`), read `{opcode, size}`, advance by `size`, and when
    /// the offset reaches the segment's `used` continue at `+0x10` of the
    /// next segment. `used` counts data bytes, so the comparison is made on
    /// `offset - 0x10` (the replay's cursor is `P - 0x10`). A record whose
    /// prefix lies past `used` ends the walk; a prefix inside `used` with a
    /// `size` below 8 is yielded once (the client dispatches it — opcode 0
    /// is its end) and then ends the walk, since nothing could advance.
    pub fn records(&self) -> Records<'_> {
        Records {
            stream: self,
            segment: 0,
            offset: SEGMENT_HEADER,
            poisoned: false,
        }
    }
}

/// A record the walk refuses: the port replays a file while the client
/// replays its own trusted memory, so a record below the 8-byte prefix or
/// past its segment's `used` bytes is an error instead of an OOB slice.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum RecordsError {
    /// A record's size is below the 8-byte prefix, so the walk cannot advance.
    InvalidRecordSize {
        segment: usize,
        offset: usize,
        size: u32,
    },
    /// A record runs past its segment's `used` bytes.
    TruncatedRecord {
        segment: usize,
        offset: usize,
        size: u32,
        used: usize,
    },
}

impl std::error::Error for RecordsError {}

impl fmt::Display for RecordsError {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        match self {
            Self::InvalidRecordSize { segment, offset, size } => write!(
                f,
                "record at segment {segment} offset 0x{offset:x} has size 0x{size:x}, below the 8-byte prefix"
            ),
            Self::TruncatedRecord { segment, offset, size, used } => write!(
                f,
                "record at segment {segment} offset 0x{offset:x} declares 0x{size:x} bytes, only 0x{used:x} used"
            ),
        }
    }
}

/// The iterator behind [`CommandStream::records`].
#[derive(Clone, Debug)]
pub struct Records<'s> {
    stream: &'s CommandStream,
    segment: usize,
    /// The next record's `P` in its segment's image.
    offset: usize,
    /// Set once a record fails validation: the walk cannot advance past it.
    poisoned: bool,
}

impl Iterator for Records<'_> {
    type Item = Result<RecordRef, RecordsError>;

    fn next(&mut self) -> Option<Self::Item> {
        if self.poisoned {
            return None;
        }
        let segment = self.stream.segments.get(self.segment)?;
        let used = segment.used() as usize;
        let cursor = self.offset - SEGMENT_HEADER;
        if cursor + RECORD_PREFIX > used {
            return None;
        }
        let record = RecordRef {
            segment: self.segment,
            offset: self.offset,
            opcode: segment.u32_at(self.offset),
            size: segment.u32_at(self.offset + 4),
        };
        if record.size < RECORD_PREFIX as u32 {
            self.poisoned = true;
            return Some(Err(RecordsError::InvalidRecordSize {
                segment: self.segment,
                offset: self.offset,
                size: record.size,
            }));
        }
        if cursor + record.size as usize > used {
            self.poisoned = true;
            return Some(Err(RecordsError::TruncatedRecord {
                segment: self.segment,
                offset: self.offset,
                size: record.size,
                used,
            }));
        }
        self.offset += record.size as usize;
        if self.offset - SEGMENT_HEADER >= used {
            self.segment += 1;
            self.offset = SEGMENT_HEADER;
        }
        Some(Ok(record))
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    /// Run `alloc` and return `(offset, used of the record's segment)`.
    fn place(stream: &mut CommandStream, size: u32, align: u32) -> (usize, u32) {
        let at = stream.alloc(size, align).expect("the allocation fits");
        (at.offset, stream.segments[at.segment].used())
    }

    #[test]
    fn stream_round_up_is_the_allocator_arithmetic() {
        assert_eq!(round_up(0, 8), 0);
        assert_eq!(round_up(0x18, 8), 0x18);
        assert_eq!(round_up(1, 8), 8);
        assert_eq!(round_up(0x1fe0, 8), 0x1fe0);
        assert_eq!(round_up(0x1ff0, 8), 0x1ff0);
        // R4 §10: the only padding case, data stream only.
        assert_eq!(round_up(0x1a, 4), 0x1c);
        assert_eq!(round_up(0x1c, 4), 0x1c);
        assert_eq!(round_up(0, 1), 0);
        assert_eq!(round_up(0x1a, 1), 0x1a);
    }

    #[test]
    fn stream_allocator_walks_the_section_1_vectors() {
        let mut stream = CommandStream::new();
        assert_eq!(stream.segments.len(), 1);
        assert_eq!(place(&mut stream, 0x18, 8), (0x10, 0x18));
        assert_eq!(place(&mut stream, 0x20, 8), (0x28, 0x38));
        assert_eq!(stream.segments[0].next(), 0);
        assert_eq!(stream.write, 0);
    }

    #[test]
    fn stream_rollover_appends_a_linked_segment() {
        let mut stream = CommandStream::new();
        // Fill to used 0x1fe0 (0x1ff0 - 0x10) exactly, then ask for 0x18.
        assert_eq!(place(&mut stream, 0x1fe0, 8), (0x10, 0x1fe0));
        assert_eq!(place(&mut stream, 0x10, 8), (0x1ff0, 0x1ff0));
        // R4 §10: (0x18, 8) at used 0x1fe0 -> aligned 0x1fe0 > 0x1ff0 - 0x18.
        let mut full = CommandStream::new();
        assert_eq!(place(&mut full, 0x1fe0, 8), (0x10, 0x1fe0));
        assert_eq!(place(&mut full, 0x18, 8), (0x10, 0x18));
        assert_eq!(full.segments.len(), 2);
        assert_eq!(full.segments[0].next(), 1);
        assert_eq!(full.segments[1].next(), 0);
        assert_eq!(full.segments[0].used(), 0x1fe0);
        assert_eq!(full.write, 1);
        // The exact fit (aligned == 0x1ff0 - size) stays in the segment.
        let mut exact = CommandStream::new();
        assert_eq!(place(&mut exact, 0x1fd8, 8), (0x10, 0x1fd8));
        assert_eq!(place(&mut exact, 0x18, 8), (0x1ff0 - 0x18 + 0x10, 0x1ff0));
        assert_eq!(exact.segments.len(), 1);
        assert_eq!(exact.segments[0].next(), 0);
        // The alignment takes part in the comparison (data stream, align 4):
        // at used 0x1fdd the dword array 0x14 long aligns to 0x1fe0, which is
        // over 0x1ff0 - 0x14 = 0x1fdc, although 0x1fdd + 0x14 would fit.
        let mut padded = CommandStream::new();
        assert_eq!(place(&mut padded, 0x1fdd, 1), (0x10, 0x1fdd));
        assert_eq!(place(&mut padded, 0x14, 4), (0x10, 0x14));
        assert_eq!(padded.segments.len(), 2);
        assert_eq!(padded.segments[0].used(), 0x1fdd);
    }

    #[test]
    fn stream_dword_copier_pads_by_alignment() {
        // R4 §10: (4, 4) at used 0x1a -> aligned 0x1c.
        let mut side = CommandStream::new();
        assert_eq!(place(&mut side, 0x1a, 1), (0x10, 0x1a));
        assert_eq!(place(&mut side, 4, 4), (0x10 + 0x1c, 0x20));
        assert_eq!(place(&mut side, 8, 8), (0x10 + 0x20, 0x28));
    }

    #[test]
    fn stream_every_main_stream_record_is_8_aligned() {
        let sizes = [8u32, 0x10, 0x18, 0x20, 0x28, 0x30, 0x40, 0x50];
        let mut stream = CommandStream::new();
        for round in 0..2000 {
            let size = sizes[round % sizes.len()];
            let at = stream.alloc(size, 8).expect("fits");
            assert_eq!(
                at.offset - SEGMENT_HEADER,
                stream.segments[at.segment].used() as usize - size as usize
            );
            assert_eq!((at.offset - SEGMENT_HEADER) % 8, 0, "round {round}");
            assert_eq!(stream.segments[at.segment].used() % 8, 0);
            assert!(at.offset + size as usize <= SEGMENT_BYTES);
        }
        assert!(stream.segments.len() > 1);
        for (index, segment) in stream.segments.iter().enumerate() {
            assert_eq!(
                segment.next(),
                if index + 1 < stream.segments.len() {
                    index as u64 + 1
                } else {
                    0
                }
            );
            assert_eq!(segment.image().len(), SEGMENT_BYTES);
        }
    }

    #[test]
    fn stream_end_record_is_the_opcode_0_record_and_clears_the_flag() {
        let mut stream = CommandStream::new();
        assert!(stream.flag);
        let at = stream.end();
        assert_eq!(at.offset, 0x10);
        assert_eq!(stream.record_bytes(at, 8), &[0, 0, 0, 0, 8, 0, 0, 0]);
        assert_eq!(stream.used(0), 8);
        assert!(!stream.flag);
        // At the very end of a segment the end record rolls over too.
        let mut full = CommandStream::new();
        assert_eq!(place(&mut full, 0x1ff0, 8), (0x10, 0x1ff0));
        let at = full.end();
        assert_eq!((at.segment, at.offset), (1, 0x10));
        assert_eq!(full.segments[0].next(), 1);
    }

    #[test]
    fn stream_reset_reuses_the_last_segment_first() {
        let mut stream = CommandStream::new();
        // Three segments, each with a one-byte marker at its data start.
        while stream.segments.len() < 3 {
            let size = if stream.segments.len() < 2 {
                0x1ff0
            } else {
                0x18
            };
            let at = stream.alloc(size, 8).expect("fits");
            let index = at.segment as u8;
            stream.bytes_mut(at, 1)[0] = b'a' + index;
        }
        assert_eq!(stream.segments.len(), 3);
        let stale = stream.segments[0].data()[0];
        assert_eq!(stale, b'a');
        stream.reset();
        assert_eq!(stream.segments.len(), 1);
        assert_eq!(stream.write, 0);
        assert!(stream.flag);
        assert_eq!(stream.segments[0].next(), 0);
        assert_eq!(stream.segments[0].used(), 0);
        // The popped segment is the chain's last one; its data is not cleared.
        assert_eq!(stream.segments[0].data()[0], b'c');
        // The free list pops in reverse chain order: b, then a.
        assert_eq!(place(&mut stream, 0x1ff0, 8), (0x10, 0x1ff0));
        let second = stream.alloc(8, 8).expect("fits");
        assert_eq!(second.segment, 1);
        assert_eq!(stream.segments[1].data()[0], b'b');
        assert_eq!(place(&mut stream, 0x1ff0 - 8, 8), (0x18, 0x1ff0));
        let third = stream.alloc(8, 8).expect("fits");
        assert_eq!(third.segment, 2);
        assert_eq!(stream.segments[2].data()[0], b'a');
        // A fourth segment is freshly allocated (zero).
        assert_eq!(place(&mut stream, 0x1ff0 - 8, 8), (0x18, 0x1ff0));
        let fourth = stream.alloc(8, 8).expect("fits");
        assert_eq!(fourth.segment, 3);
        assert_eq!(stream.segments[3].data()[0], 0);
        assert_eq!(stream.segments[2].next(), 3);
    }

    #[test]
    fn stream_segment_image_is_header_then_records() {
        let mut stream = CommandStream::new();
        let mut draw = stream.alloc_record::<0x18>(0x25);
        draw.u32(8, 6);
        draw.u32(0xc, 1);
        draw.u32(0x10, 0);
        draw.u32(0x14, 0);
        let mut clear = stream.alloc_record::<0x20>(0x07);
        clear.u64(8, 0x0000_0001_1111_1111);
        clear.f32(0x10, 1.0);
        clear.f32(0x14, 0.0);
        clear.f32(0x18, 0.0);
        clear.f32(0x1c, 1.0);
        let mut stencil = stream.alloc_record::<0x10>(0x2b);
        stencil.u8(8, 0x7f);
        let end = stream.alloc_record::<8>(0x00).at;
        assert_eq!(end.offset, 0x58);
        assert_eq!(stream.record_bytes(end, 8), &[0, 0, 0, 0, 8, 0, 0, 0]);

        let mut expected = vec![0u8; SEGMENT_BYTES];
        let records: &[&[u8]] = &[
            &[
                0x25, 0, 0, 0, 0x18, 0, 0, 0, 6, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
            ],
            &[
                0x07, 0, 0, 0, 0x20, 0, 0, 0, 0x11, 0x11, 0x11, 0x11, 1, 0, 0, 0, 0, 0, 0x80, 0x3f,
                0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0x80, 0x3f,
            ],
            &[0x2b, 0, 0, 0, 0x10, 0, 0, 0, 0x7f, 0, 0, 0, 0, 0, 0, 0],
            &[0, 0, 0, 0, 8, 0, 0, 0],
        ];
        let mut at = SEGMENT_HEADER;
        for record in records {
            expected[at..at + record.len()].copy_from_slice(record);
            at += record.len();
        }
        // Data bytes only: 0x18 + 0x20 + 0x10 + 8.
        expected[8..12].copy_from_slice(&0x50u32.to_le_bytes());
        assert_eq!(stream.segments[0].image(), &expected[..]);
        assert_eq!(stream.records().count(), 4);
    }

    #[test]
    fn stream_records_walk_every_segment_like_the_replay_loop() {
        let mut stream = CommandStream::new();
        let mut placed = Vec::new();
        for opcode in 1..=12u32 {
            let record = stream.alloc_record::<0x20>(opcode);
            placed.push((record.at.segment, record.at.offset, opcode, 0x20u32));
        }
        // Fill the rest of segment 0 with one record so the chain grows to
        // two segments.
        let tail = stream.alloc_record::<{ 0x1ff0 - 12 * 0x20 }>(0x3f).at;
        assert_eq!(tail.segment, 0);
        assert_eq!(tail.offset, 0x10 + 12 * 0x20);
        assert_eq!(stream.used(0), 0x1ff0);
        let mut expected = placed;
        expected.push((tail.segment, tail.offset, 0x3f, 0x1ff0 - 12 * 0x20));
        let third = stream.alloc_record::<8>(0x00).at;
        assert_eq!(third.segment, 1);
        let records: Vec<RecordRef> = stream.records().map(Result::unwrap).collect();
        expected.push((third.segment, third.offset, 0, 8));
        let expected: Vec<RecordRef> = expected
            .into_iter()
            .map(|(segment, offset, opcode, size)| RecordRef {
                segment,
                offset,
                opcode,
                size,
            })
            .collect();
        assert_eq!(records, expected);
        assert_eq!(records[0].bytes(&stream)[..4], [1, 0, 0, 0]);
        assert_eq!(
            records[0].at(),
            StreamOffset {
                segment: 0,
                offset: 0x10
            }
        );
    }

    #[test]
    fn stream_alloc_refuses_what_the_client_cannot_hold() {
        let mut stream = CommandStream::new();
        assert_eq!(
            stream.alloc(0x1ff1, 8),
            Err(StreamError::RecordTooLarge { size: 0x1ff1 })
        );
        assert_eq!(
            stream.alloc(8, 0),
            Err(StreamError::InvalidAlign { align: 0 })
        );
        assert_eq!(stream.used(0), 0);
        assert_eq!(
            StreamError::RecordTooLarge { size: 0x2000 }.to_string(),
            "allocation of 0x2000 bytes exceeds the 0x1ff0-byte segment data area"
        );
        assert_eq!(
            StreamError::InvalidAlign { align: 0 }.to_string(),
            "allocation alignment 0x0 is zero"
        );
    }
}
