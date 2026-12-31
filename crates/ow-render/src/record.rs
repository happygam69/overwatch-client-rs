//! The replay-record writers of R4 §2: one [`Recorder`] method per writer,
//! each writing the exact bytes the client's writer writes at `P`.
//!
//! Every writer is the leaf pattern `P = FUN_142675e70(S1, size, 8)`,
//! `P[0] = opcode (u32)`, `P[4] = size (u32)`, payload at `P+8` in the
//! field order and widths of the table below (writer frame; `q` = qword,
//! `d` = dword, `b` = byte, `f` = f32). `S1` is the main stream
//! (`cmdlist+0x28`). Where the writer stores a pointer to an array in the
//! data stream `S2` (`cmdlist+0x50`), the recorder allocates the array in
//! the side stream through the client's copier and stores the
//! [`SideArrays`] handle that stands for the address; the one pointer that
//! aims at a pm object instead (`0x1c`'s `&row[+8]`) is registered without
//! an `S2` allocation, as in the client. A record's size is a multiple of 8
//! while its fields need not fill it; the bytes the writer leaves unwritten
//! (the dword after a bind's count at `+0x14`, the seven bytes after the
//! `0x2b` reference byte, the dword after `0x26`'s `start_instance`) read `0`.
//!
//! | op | method | writer | size | payload from `+8` |
//! |---|---|---|---|---|
//! | 0x00 | [`Recorder::end`] | `FUN_14266c4e0` | 8 | none |
//! | 0x01 | [`Recorder::copy_resource_words`], [`Recorder::copy_resource`] | `FUN_1426654c0`, `FUN_1426656c0` | 0x28 | q dst, q src, q word, d size |
//! | 0x02 | [`Recorder::copy_texture_region`] | `FUN_1426655e0` | 0x50 | q source, q destination, 6 q params, d params[6] |
//! | 0x03 | [`Recorder::update_subresource`] | `FUN_142665520` | 0x40 | q buffer, q texture, 5 q params |
//! | 0x04 | [`Recorder::copy_subresource_region`] | `FUN_142665650` | 0x40 | same as 0x03 |
//! | 0x05 | [`Recorder::copy_resource`] | `FUN_1426656c0` | 0x18 | q dst, q src |
//! | 0x06 | [`Recorder::copy_resource_objects`] | `FUN_142665590` | 0x18 | q a, q b |
//! | 0x07 | [`Recorder::clear_render_target_view`] | `FUN_142665270` | 0x20 | q view[+0x10], 16 B colour |
//! | 0x08 | [`Recorder::clear_depth_stencil_view`] | `FUN_1426652c0` | 0x20 | q view[+0x20], d flags, f depth, b stencil |
//! | 0x09 | [`Recorder::clear_unordered_access_view_float`] | `FUN_1426651a0`, `FUN_142665210` | 0x30 | q view[+8], 16 B values, q view[+0x20], d view[+0x28] |
//! | 0x0a | [`Recorder::clear_unordered_access_view_uint`] | `FUN_142665330` | 0x30 | same fields, values by format |
//! | 0x0b | [`Recorder::resolve_subresource`] | `FUN_142676020` | 0x18 | q source, q destination |
//! | 0x0c | [`Recorder::om_set_render_targets`] | `FUN_1426649a0` | 0x28 | d count, q S2 rows, q S2 block or 0 |
//! | 0x0d | [`Recorder::apply_render_targets`] | `FUN_14266c640` | 8 | none |
//! | 0x0e | [`Recorder::set_pipeline_state`] | `FUN_142677890` | 0x10 (+0x1c rows) | q pipeline |
//! | 0x0f | [`Recorder::set_render_state`] | `FUN_1426777d0` | 0x10 | q state |
//! | 0x10–0x15 | [`Recorder::set_constant_buffers`] | `FUN_1426600c0` and siblings | 0x20 (+S2) | b stage, d start, d count, q S2 elements |
//! | 0x16–0x1b | [`Recorder::set_shader_resources`] | same | 0x20 (+S2) | same |
//! | 0x1c | [`Recorder::set_pipeline_state`], [`Recorder::set_compute_pipeline_state`] | `FUN_142677890` / `FUN_142676eb0` per row | 0x20 | b row[0], d row[+4], d 1, q &row[+8] |
//! | 0x1e/0x1f | [`Recorder::set_unordered_access_views`] | same | 0x20 (+S2) | same |
//! | any row | [`Recorder::bind_row`] | `FUN_1426600c0` | 0x20 (+S2) | b stage, d base + offset, d count, q S2 elements |
//! | 0x22 | [`Recorder::ia_set_index_buffer`] | `FUN_1426772b0` | 0x20 | q buffer, d offset, d format, d tag |
//! | 0x23 | [`Recorder::ia_set_vertex_buffers`] | `FUN_142677af0`, `FUN_142677bb0` | 0x30 | d slot, d count, 4 × q S2 arrays |
//! | 0x24 | [`Recorder::commit_bank`] | `FUN_142677a60` | 0x20 | d count, q S2 qwords, q S2 dwords |
//! | 0x25 | [`Recorder::draw`] | `FUN_14266bf90` | 0x18 | 4 d |
//! | 0x26 | [`Recorder::draw_indexed`] | `FUN_14266bfd0` | 0x20 | 5 d |
//! | 0x27 | [`Recorder::dynamic_alloc_pair_a`] | `FUN_14266c080` | 0x28 | q a, d, d, q d, d e |
//! | 0x28 | [`Recorder::dynamic_alloc_pair_b`] | `FUN_14266c010` | 0x28 | same |
//! | 0x29 | [`Recorder::set_viewports`] | `FUN_142677ca0` | 0x20 | 6 f |
//! | 0x2a | [`Recorder::set_scissor_rects`] | `FUN_1426779e0` | 0x18 | 4 d |
//! | 0x2b | [`Recorder::set_stencil_ref`] | `FUN_142677a20` | 0x10 | b |
//! | 0x2c | [`Recorder::set_blend_factor`] | `FUN_142676260` | 0x18 | 4 f |
//! | 0x2d | [`Recorder::profiler_method_48`] | `FUN_142677080` | 0x10 | f, f |
//! | 0x2e | [`Recorder::set_compute_pipeline_state`] | `FUN_142676eb0` | 0x10 (+0x1c rows) | q pipeline |
//! | 0x2f | [`Recorder::set_compute_shader`] | `FUN_142676de0` | 0x10 | q state |
//! | 0x30 | [`Recorder::dispatch`] | `FUN_14266bee0` | 0x18 | 3 d |
//! | 0x31 | [`Recorder::dispatch_indirect`] | `FUN_14266bf40` | 0x18 | q buffer, d offset |
//! | 0x32 | [`Recorder::generate_mips`] | `FUN_142672b70` | 0x10 | q srv |
//! | 0x33 | [`Recorder::begin_event`], [`Recorder::begin_event_at`] | `FUN_142664840`, `FUN_1426647f0` | 0x10 | q name |
//! | 0x34 | [`Recorder::end_event`] | `FUN_14266c5b0` | 8 | none |
//! | 0x35 | [`Recorder::set_marker`], [`Recorder::set_marker_at`] | `FUN_142677370`, `FUN_142677320` | 0x10 | q name |
//! | 0x36 | [`Recorder::begin_query`] | `FUN_142664940` | 0x18 | q set, b slot, d sub |
//! | 0x37 | [`Recorder::end_query`] | `FUN_14266c5e0` | 0x18 | q set, b slot, d sub |
//! | 0x38/0x3b | [`Recorder::append_query_row`] | `FUN_142676080` | 0x28 | q desc, d, d, q, d |
//! | 0x39 | [`Recorder::begin_disjoint_query`] | `FUN_142679f50` | 0x18 | q set, d index |
//! | 0x3a | [`Recorder::end_disjoint_query`] | `FUN_142679fa0` | 0x18 | q set, d index |
//! | 0x3c | [`Recorder::profiler_method_30_at`] | `FUN_1426647a0` | 0x18 | q a[+8], b |
//! | 0x3d | [`Recorder::profiler_method_30`] | `FUN_142664750` | 0x18 | q a, b |
//! | 0x3e | [`Recorder::profiler_method_38_at`] | `FUN_14266c570` | 0x10 | q a[+8] |
//! | 0x3f | [`Recorder::profiler_method_38`] | `FUN_14266c530` | 0x10 | q a |
//!
//! Left out on purpose:
//!
//! - **`0x1d`** has no writer of its own. It is produced only by the
//!   table-driven UAV rows of stages VS/HS/DS/GS (`0x143496bd0` =
//!   `{1d,1d,1d,1d,0,0,1e,1f}`), and the replay treats it as a no-op
//!   (`0x14266c736`). [`Recorder::set_unordered_access_views`] refuses
//!   those stages with [`RecordError::OpcodeHasNoWriter`];
//!   [`Recorder::bind_row`] writes whatever opcode its row carries.
//! - **`0x20` / `0x21`** are produced by the root-signature bind row:
//!   `CreateRootSignature` (`FUN_142668d40`, `chunk_1817.txt:4173`) writes
//!   the constant-slot row with opcode `0x20 | ((device+0x390 >> 0x1d) &
//!   1)`, so [`Recorder::bind_row`] carries them like any other row; the
//!   record layout is the shared bind shape. What the image does not have
//!   is the engine-tier caller that drives the row from the engine ring.
//!
//! Two rows of R4 §2 are corrected against the bodies they cite: `0x03`/`0x04`
//! copy `p[0..5]` as five consecutive qwords (`0x142665566..0x14266557f`,
//! three straight moves filling the 0x40 record), and `0x08` stores the
//! flags (a zero-extended byte) at `+0x10` and the depth at `+0x14`
//! (`0x14266530c`, `0x142665319`; the handler reads them in that order at
//! `0x14266d1ed`). The other divergences from the spec's table, all read
//! from the cited writer, are noted on the methods: `0x2d` is two f32, not
//! two qwords; `0x39`/`0x3a` store a dword and are gated on `byte[+4] == 1`;
//! `0x0a` copies into the record itself (no S2 rows); `0x0c` does not write
//! `+0x20` and copies each row straight.

use std::fmt;

use crate::pm::{BindDescriptor, BindRow, Handle, PipelineState, SideArrays};
use crate::state::Stage;
use crate::stream::{CommandStream, RecordWriter, StreamError, StreamOffset};

/// `0x143496b48`: the constant-buffer opcode per stage byte (0 VS, 1 HS,
/// 2 DS, 3 GS, 6 PS, 7 CS), read by `FUN_142668d40`.
pub const CB_OPCODES: [u32; 8] = [0x10, 0x11, 0x12, 0x13, 0, 0, 0x14, 0x15];
/// `0x143496b68`: the shader-resource opcode per stage byte.
pub const SRV_OPCODES: [u32; 8] = [0x16, 0x17, 0x18, 0x19, 0, 0, 0x1a, 0x1b];
/// `0x143496bd0`: the unordered-access opcode per stage byte.
pub const UAV_OPCODES: [u32; 8] = [0x1d, 0x1d, 0x1d, 0x1d, 0, 0, 0x1e, 0x1f];
/// The UAV row opcode the replay no-ops; it has no method here.
pub const UAV_ROW_OPCODE: u32 = 0x1d;
/// The 0x400-byte buffer `FUN_142664840` / `FUN_142677370` format a name
/// into before copying `len + 1` bytes.
pub const NAME_BUFFER_BYTES: usize = 0x400;
/// One render-target row of a `0x0c` record as `FUN_1426649a0` copies it.
pub const RTV_ROW_BYTES: usize = 0x30;
/// The depth-stencil block of a `0x0c` record (`FUN_142675e70(S2, 0x40, 8)`).
pub const DSV_BLOCK_BYTES: usize = 0x40;
/// The 0x20-byte element the `0x1c` handler strides
/// (`0x14266f2d3: lea 0x20(%rdx),%rdx`), whose first qword is the sampler.
pub const SAMPLER_ELEMENT_BYTES: usize = 0x20;

/// The formats for which `dword(0x143357d60 + format * 4) & 0x100` is set,
/// with the element count `dword(0x14348fbfc + format * 0x10)` the `0x0a`
/// writer copies (`0x14266537b..0x1426653a6`); every other format below
/// 0x89 takes the 16-byte copy.
const UAV_ELEMENT_FORMATS: [(u8, u32); 11] = [
    (0x11, 4),
    (0x12, 4),
    (0x13, 4),
    (0x14, 3),
    (0x15, 4),
    (0x16, 4),
    (0x26, 4),
    (0x27, 4),
    (0x28, 4),
    (0x29, 3),
    (0x2a, 4),
];

/// The record writers' refusals. A record of fixed size never fails; only
/// a side array can.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum RecordError {
    /// The side stream refused the allocation.
    Stream(StreamError),
    /// `count` is larger than the slice the caller passed for it.
    LengthMismatch { count: u32, len: usize },
    /// A name of `len` bytes does not fit the 0x400-byte formatting buffer
    /// with its terminator.
    NameTooLong { len: usize },
    /// The stage's table entry is an opcode with no writer here.
    OpcodeHasNoWriter { opcode: u32 },
}

impl fmt::Display for RecordError {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        match self {
            Self::Stream(error) => write!(f, "side stream: {error}"),
            Self::LengthMismatch { count, len } => {
                write!(f, "count {count} exceeds the {len}-element slice")
            }
            Self::NameTooLong { len } => write!(
                f,
                "name of {len} bytes exceeds the 0x{NAME_BUFFER_BYTES:x}-byte formatting buffer"
            ),
            Self::OpcodeHasNoWriter { opcode } => {
                write!(f, "opcode 0x{opcode:02x} has no record writer")
            }
        }
    }
}

impl std::error::Error for RecordError {
    fn source(&self) -> Option<&(dyn std::error::Error + 'static)> {
        match self {
            Self::Stream(error) => Some(error),
            _ => None,
        }
    }
}

/// The fields of a pm unordered-access view record the clear writers read
/// (`FUN_1426651a0`, `FUN_142665210`, `FUN_142665330`): `+0x08` the view,
/// `+0x18` the format byte, `+0x20` the resource record and `+0x28` the
/// usage tag the replay passes to `Sync` (`0x14266d267`).
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct UnorderedAccessView {
    pub view: Handle,
    pub format: u8,
    pub resource: Handle,
    pub usage: u32,
}

/// `D3D11_VIEWPORT` in the client's order: `{x, y, w, h, min, max}`.
#[derive(Clone, Copy, Debug, PartialEq)]
pub struct Viewport {
    pub x: f32,
    pub y: f32,
    pub width: f32,
    pub height: f32,
    pub min_depth: f32,
    pub max_depth: f32,
}

/// `{left, top, right, bottom}` as the `0x2a` writer copies it.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct ScissorRect {
    pub left: u32,
    pub top: u32,
    pub right: u32,
    pub bottom: u32,
}

/// Writes the client's records into the main stream `stream` (`S1`), their
/// side arrays into `side` (`S2`) and the arrays' bytes into `sides`.
pub struct Recorder<'a> {
    pub stream: &'a mut CommandStream,
    pub side: &'a mut CommandStream,
    pub sides: &'a mut SideArrays,
}

impl<'a> Recorder<'a> {
    pub fn new(
        stream: &'a mut CommandStream,
        side: &'a mut CommandStream,
        sides: &'a mut SideArrays,
    ) -> Recorder<'a> {
        Recorder {
            stream,
            side,
            sides,
        }
    }

    /// The leaf pattern for a record of a writer constant `SIZE`.
    fn open<const SIZE: u32>(&mut self, opcode: u32) -> RecordWriter<'_> {
        self.stream.alloc_record::<SIZE>(opcode)
    }

    /// `FUN_142660c80(S2, src, count)` (`0x142660c80`): `count` qwords
    /// copied into an allocation of `count * 8` bytes, align 8
    /// (`0x142660c95: mov $0x8,%r8d`).
    pub fn copy_qwords(&mut self, qwords: &[Handle], count: u32) -> Result<Handle, RecordError> {
        let items = slice_of(qwords, count)?;
        let mut bytes = Vec::with_capacity(items.len() * 8);
        for word in items {
            bytes.extend_from_slice(&word.to_le_bytes());
        }
        self.copy_raw(&bytes, 8)
    }

    /// `FUN_142660bd0(S2, src, count)` (`0x142660bd0`): `count` dwords
    /// copied into an allocation of `count * 4` bytes, align 4
    /// (`0x142660be5: mov $0x4,%r8d`).
    pub fn copy_dwords(&mut self, dwords: &[u32], count: u32) -> Result<Handle, RecordError> {
        let items = slice_of(dwords, count)?;
        let mut bytes = Vec::with_capacity(items.len() * 4);
        for word in items {
            bytes.extend_from_slice(&word.to_le_bytes());
        }
        self.copy_raw(&bytes, 4)
    }

    /// The writers' inline `FUN_142675e70(S2, len, align)` + memcpy: the
    /// `count * 0x20` bind elements (`FUN_1426600c0`), the 0x0c rows and
    /// block (`FUN_1426649a0`) and the `len + 1` name bytes with align 1
    /// (`FUN_142664840`, `FUN_142677370`).
    pub fn copy_raw(&mut self, bytes: &[u8], align: u32) -> Result<Handle, RecordError> {
        let at = self
            .side
            .alloc(bytes.len() as u32, align)
            .map_err(RecordError::Stream)?;
        self.side.bytes_mut(at, bytes.len()).copy_from_slice(bytes);
        Ok(self.sides.insert(bytes.to_vec()))
    }

    /// A pointer the writer stores into a pm object rather than an `S2`
    /// array (the `0x1c` rows' `&row[+8]`): no side-stream allocation, the
    /// pointed-to bytes are registered so the replay can read through it.
    pub fn pointer_to(&mut self, bytes: impl Into<Vec<u8>>) -> Handle {
        self.sides.insert(bytes.into())
    }

    fn copy_descriptors(
        &mut self,
        descriptors: &[BindDescriptor],
        count: u32,
    ) -> Result<Handle, RecordError> {
        let items = slice_of(descriptors, count)?;
        let mut bytes = Vec::with_capacity(items.len() * BindDescriptor::SIZE);
        for descriptor in items {
            bytes.extend_from_slice(&descriptor.to_bytes());
        }
        self.copy_raw(&bytes, 8)
    }

    /// `FUN_14266c4e0` (`0x14266c4e0`): the `{0, 8}` end record in `S1`
    /// (`FUN_142675e70(ctx + 0x28, 8, 8)`), then both stream flags cleared
    /// (`ctx + 0x4c`, `ctx + 0x74`).
    pub fn end(&mut self) -> StreamOffset {
        let at = self.stream.end();
        self.side.flag = false;
        at
    }

    /// `FUN_1426654c0(ctx, source, destination, p)` (`0x1426654c0`), opcode
    /// `0x01`: `+8 q source`, `+0x10 q destination`, `+0x18 q p[0]`,
    /// `+0x20 d p[1]`. The replay syncs `+8` as the copy's source and
    /// reads `+0x10` as the destination buffer (`0x14266c805`); R4's
    /// "dst, src" labels were reversed.
    pub fn copy_resource_words(
        &mut self,
        source: Handle,
        destination: Handle,
        word: u64,
        size: u32,
    ) {
        let mut p = self.open::<0x28>(0x01);
        p.u64(8, source);
        p.u64(0x10, destination);
        p.u64(0x18, word);
        p.u32(0x20, size);
    }

    /// `FUN_1426656c0(ctx, source, destination)` (`0x1426656c0`): opcode
    /// `0x05` `{source, destination}` by default (`0x14266d0f4` syncs
    /// `+8` with mask `0x3fff`/0 and `+0x10` with `0x3fff`/1, then
    /// `CopyResource`); when `(source[+0x1c] & 3) == 1`, opcode `0x01`
    /// with `+0x18 q 0` and `+0x20 d source[+0x20]`. `src_class` is the
    /// byte at `source + 0x1c` and `src_size` the dword at `source + 0x20`.
    pub fn copy_resource(
        &mut self,
        source: Handle,
        destination: Handle,
        src_class: u8,
        src_size: u32,
    ) {
        if src_class & 3 != 1 {
            let mut p = self.open::<0x18>(0x05);
            p.u64(8, source);
            p.u64(0x10, destination);
        } else {
            self.copy_resource_words(source, destination, 0, src_size);
        }
    }

    /// `FUN_1426655e0(ctx, a, b, p)` (`0x1426655e0`), opcode `0x02`:
    /// `+8 q a`, `+0x10 q b`, `+0x18` the 16 bytes `p[0..2]`, `+0x28`
    /// `p[2..4]`, `+0x38` `p[4..6]` and `+0x48 d *(p + 6)`. The replay
    /// reads `a` as the source texture and `b` as the destination (R2
    /// `0x14266ca72`).
    pub fn copy_texture_region(&mut self, source: Handle, destination: Handle, params: &[u64; 7]) {
        let mut p = self.open::<0x50>(0x02);
        p.u64(8, source);
        p.u64(0x10, destination);
        for (index, word) in params.iter().take(6).enumerate() {
            p.u64(0x18 + index * 8, *word);
        }
        p.u32(0x48, params[6] as u32);
    }

    /// `FUN_142665520(ctx, a, b, p)` (`0x142665520`), opcode `0x03`:
    /// `+8 q a`, `+0x10 q b`, `+0x18` the 0x28 bytes `p[0..5]` (`0x142665566..
    /// 0x14266557f`: `movups (%rsi)`, `movups 0x10(%rsi)`, `movsd 0x20(%rsi)`).
    /// The replay reads `a` as the CPU buffer and `b` as the destination
    /// texture (R2 `0x14266cc1a`).
    pub fn update_subresource(&mut self, cpu_buffer: Handle, texture: Handle, params: &[u64; 5]) {
        self.update_like(0x03, cpu_buffer, texture, params);
    }

    /// `FUN_142665650` (`0x142665650`), opcode `0x04`: the `0x03` shape.
    pub fn copy_subresource_region(
        &mut self,
        cpu_buffer: Handle,
        texture: Handle,
        params: &[u64; 5],
    ) {
        self.update_like(0x04, cpu_buffer, texture, params);
    }

    fn update_like(&mut self, opcode: u32, a: Handle, b: Handle, params: &[u64; 5]) {
        let mut p = self.open::<0x40>(opcode);
        p.u64(8, a);
        p.u64(0x10, b);
        for (index, word) in params.iter().enumerate() {
            p.u64(0x18 + index * 8, *word);
        }
    }

    /// `FUN_142665590(ctx, a, b)` (`0x142665590`), opcode `0x06`:
    /// `+8 q a`, `+0x10 q b`.
    pub fn copy_resource_objects(&mut self, a: Handle, b: Handle) {
        let mut p = self.open::<0x18>(0x06);
        p.u64(8, a);
        p.u64(0x10, b);
    }

    /// `FUN_142665270(ctx, view, colour)` (`0x142665270`), opcode `0x07`:
    /// `+8 q view[+0x10]`, `+0x10` the 16 colour bytes. `view` is the qword
    /// the pm view record holds at `+0x10`.
    pub fn clear_render_target_view(&mut self, view: Handle, colour: [f32; 4]) {
        let mut p = self.open::<0x20>(0x07);
        p.u64(8, view);
        for (index, value) in colour.iter().enumerate() {
            p.f32(0x10 + index * 4, *value);
        }
    }

    /// `FUN_1426652c0(ctx, view, flags, depth, stencil)` (`0x1426652c0`),
    /// opcode `0x08`: `+8 q view[+0x20]`, `+0x10 d flags` (the byte
    /// argument zero-extended, `0x1426652ca: movzbl %r8b,%edi`),
    /// `+0x14 f depth` (`0x14266530c: movss %xmm6,0x14(%rax)`), `+0x18 b
    /// stencil` (`0x142665316`). The handler reads them in this order
    /// (`0x14266d1ed`).
    pub fn clear_depth_stencil_view(&mut self, view: Handle, flags: u8, depth: f32, stencil: u8) {
        let mut p = self.open::<0x20>(0x08);
        p.u64(8, view);
        p.u32(0x10, flags as u32);
        p.f32(0x14, depth);
        p.u8(0x18, stencil);
    }

    /// `FUN_1426651a0(ctx, view, values)` (`0x1426651a0`), opcode `0x09`:
    /// `+8 q view[+8]`, `+0x10` the 16 value bytes, `+0x20 q view[+0x20]`,
    /// `+0x28 d view[+0x28]`. `FUN_142665210` (`0x142665210`) is the same
    /// record with a null resource: pass `resource: 0, usage: 0` for it.
    pub fn clear_unordered_access_view_float(
        &mut self,
        view: UnorderedAccessView,
        values: [f32; 4],
    ) {
        let mut p = self.open::<0x30>(0x09);
        p.u64(8, view.view);
        for (index, value) in values.iter().enumerate() {
            p.f32(0x10 + index * 4, *value);
        }
        p.u64(0x20, view.resource);
        p.u32(0x28, view.usage);
    }

    /// `FUN_142665330(ctx, view, values)` (`0x142665330`), opcode `0x0a`:
    /// the `0x09` fields, with the values copied by the view's format byte
    /// `view[+0x18]`: for a format in [`UAV_ELEMENT_FORMATS`] the writer
    /// copies `n` dwords backwards from `values + n` (`0x1426653b0..
    /// 0x1426653c3`: `mov -0x4(%r8),%ecx` into `(%r10,%r9,4)`), so
    /// `+0x10 + 4 * i` gets `values[n - 1 - i]` and the rest of the 16
    /// bytes is left as it was; every other format takes the 16 bytes
    /// straight (`0x1426653d5`). No side array is written.
    pub fn clear_unordered_access_view_uint(
        &mut self,
        view: UnorderedAccessView,
        values: [u32; 4],
    ) {
        let mut p = self.open::<0x30>(0x0a);
        p.u64(8, view.view);
        p.u64(0x20, view.resource);
        p.u32(0x28, view.usage);
        match uav_element_count(view.format) {
            Some(count) => {
                let count = count as usize;
                for index in 0..count {
                    p.u32(0x10 + index * 4, values[count - 1 - index]);
                }
            }
            None => {
                for (index, value) in values.iter().enumerate() {
                    p.u32(0x10 + index * 4, *value);
                }
            }
        }
    }

    /// `FUN_142676020(ctx, a, b)` (`0x142676020`), opcode `0x0b`:
    /// `+8 q a`, `+0x10 q b`. The replay passes `b` as `pDstResource` and
    /// `a` as `pSrcResource` (`0x14266d31c..0x14266d353`).
    pub fn resolve_subresource(&mut self, source: Handle, destination: Handle) {
        let mut p = self.open::<0x18>(0x0b);
        p.u64(8, source);
        p.u64(0x10, destination);
    }

    /// `FUN_1426649a0(ctx, {count, rows, block})` (`0x1426649a0`), opcode
    /// `0x0c`: `+8 d count`; then `S2` gets `count * 0x30` bytes (align 8)
    /// holding the rows copied field for field (`0x142664a20..0x142664a42`,
    /// three 16-byte moves each) and, when a block is given, 0x40 bytes
    /// (align 8) holding it (`0x142664a53..0x142664a86`); `+0x10 q` the
    /// rows' handle, `+0x18 q` the block's handle or `0`. `+0x20` is not
    /// written by the writer. The writer also caches, outside the record,
    /// `count` at `ctx+0x88`, each row's bytes `+0x30`/`+0x31` at
    /// `ctx+0x8c+i`/`ctx+0x95` and the block's at `ctx+0x94`/`ctx+0x95`
    /// (`0x142664a8f..0x142664ae8`) for the `0x0d` apply; those bytes are
    /// not part of the record.
    pub fn om_set_render_targets(
        &mut self,
        rtv_rows: &[[u8; RTV_ROW_BYTES]],
        dsv_block: Option<&[u8; DSV_BLOCK_BYTES]>,
    ) -> Result<(), RecordError> {
        let mut rows = Vec::with_capacity(rtv_rows.len() * RTV_ROW_BYTES);
        for row in rtv_rows {
            rows.extend_from_slice(row);
        }
        let count = rtv_rows.len() as u32;
        let rows = self.copy_raw(&rows, 8)?;
        let block = match dsv_block {
            Some(block) => self.copy_raw(block, 8)?,
            None => 0,
        };
        let mut p = self.open::<0x28>(0x0c);
        p.u32(8, count);
        p.u64(0x10, rows);
        p.u64(0x18, block);
        Ok(())
    }

    /// `FUN_14266c640(ctx)` (`0x14266c640`), opcode `0x0d`: no payload.
    /// The writer also clears the pending-target cache at `ctx+0x88`.
    pub fn apply_render_targets(&mut self) {
        self.open::<8>(0x0d);
    }

    /// `FUN_142677890(ctx, pipeline)` (`0x142677890`), opcode `0x0e`:
    /// `+8 q pipeline`, then one `0x1c` record per 0x28-byte sampler row of
    /// `[pipeline+0x20]` (count `[pipeline+0xc]`). The writer also stores
    /// the pipeline at `ctx+0x78`, where the table-driven bind writers read
    /// their rows from.
    pub fn set_pipeline_state(&mut self, pipeline: Handle, state: &PipelineState) {
        let mut p = self.open::<0x10>(0x0e);
        p.u64(8, pipeline);
        self.sampler_rows(state);
    }

    /// `FUN_1426777d0(ctx, state)` (`0x1426777d0`), opcode `0x0f`:
    /// `+8 q state`.
    pub fn set_render_state(&mut self, state: Handle) {
        let mut p = self.open::<0x10>(0x0f);
        p.u64(8, state);
    }

    fn sampler_rows(&mut self, state: &PipelineState) {
        for entry in &state.samplers {
            // `*(puVar2 + 6) = puVar3 + 8`: the address of the sampler
            // handle inside the row; the handler reads `count` (= 1)
            // qwords at 0x20 stride through it.
            let mut element = Vec::with_capacity(SAMPLER_ELEMENT_BYTES);
            element.extend_from_slice(&entry.sampler.to_le_bytes());
            element.resize(SAMPLER_ELEMENT_BYTES, 0);
            let sampler = self.pointer_to(element);
            let mut p = self.open::<0x20>(0x1c);
            p.u8(8, entry.stage);
            p.u32(0xc, entry.start);
            p.u32(0x10, 1);
            p.u64(0x18, sampler);
        }
    }

    /// The table-driven bind (`FUN_1426600c0(ctx + 8, pipeline, class,
    /// slot, offset, count, rows)`, `0x1426600c0`) for a whole stage:
    /// opcode and stage byte from `table[stage]`. `+8 b stage`, `+0xc d
    /// start`, `+0x10 d count`, `+0x18 q` the `S2` array of `count`
    /// 0x20-byte elements (`FUN_142675e70(S2, count << 5, 8)`).
    fn bind_table(
        &mut self,
        table: &[u32; 8],
        stage: Stage,
        start: u32,
        count: u32,
        descriptors: &[BindDescriptor],
    ) -> Result<(), RecordError> {
        self.bind_record(
            table[stage.id() as usize],
            stage.id(),
            start,
            count,
            descriptors,
        )
    }

    fn bind_record(
        &mut self,
        opcode: u32,
        stage: u8,
        start: u32,
        count: u32,
        descriptors: &[BindDescriptor],
    ) -> Result<(), RecordError> {
        let array = self.copy_descriptors(descriptors, count)?;
        let mut p = self.open::<0x20>(opcode);
        p.u8(8, stage);
        p.u32(0xc, start);
        p.u32(0x10, count);
        p.u64(0x18, array);
        Ok(())
    }

    /// `SetConstantBuffers(stage, start, count, views)`: opcode
    /// `CB_OPCODES[stage]` (`0x143496b48`).
    pub fn set_constant_buffers(
        &mut self,
        stage: Stage,
        start: u32,
        count: u32,
        descriptors: &[BindDescriptor],
    ) -> Result<(), RecordError> {
        self.bind_table(&CB_OPCODES, stage, start, count, descriptors)
    }

    /// `SetShaderResources(stage, start, count, views)`: opcode
    /// `SRV_OPCODES[stage]` (`0x143496b68`).
    pub fn set_shader_resources(
        &mut self,
        stage: Stage,
        start: u32,
        count: u32,
        descriptors: &[BindDescriptor],
    ) -> Result<(), RecordError> {
        self.bind_table(&SRV_OPCODES, stage, start, count, descriptors)
    }

    /// `SetUnorderedAccessViews(stage, start, count, views)`: opcode
    /// `UAV_OPCODES[stage]` (`0x143496bd0`), `0x1e` for PS and `0x1f` for
    /// CS. VS/HS/DS/GS map to `0x1d`, which has no writer here (see the
    /// module notes); the call is refused.
    pub fn set_unordered_access_views(
        &mut self,
        stage: Stage,
        start: u32,
        count: u32,
        descriptors: &[BindDescriptor],
    ) -> Result<(), RecordError> {
        let opcode = UAV_OPCODES[stage.id() as usize];
        if opcode == UAV_ROW_OPCODE {
            return Err(RecordError::OpcodeHasNoWriter { opcode });
        }
        self.bind_record(opcode, stage.id(), start, count, descriptors)
    }

    /// The table-driven bind for one root-signature row
    /// (`FUN_1426600c0`): opcode and stage byte from the row, `+0xc` the
    /// row's base slot `[+8]` plus `start_offset`, as the writer adds them
    /// (`*(int *)(lVar4 + 8) + param_5`).
    pub fn bind_row(
        &mut self,
        row: &BindRow,
        start_offset: u32,
        count: u32,
        descriptors: &[BindDescriptor],
    ) -> Result<(), RecordError> {
        self.bind_record(
            row.opcode,
            row.stage,
            row.base.wrapping_add(start_offset),
            count,
            descriptors,
        )
    }

    /// `FUN_1426772b0(ctx, a, b, c, tracked)` (`0x1426772b0`), opcode
    /// `0x22`: `+8 q a`, `+0x10 d b`, `+0x14 d c`, `+0x18 d` the
    /// `0x2a`/`0x39` tag, `0x2a` when the last argument is non-zero and
    /// `0x39` otherwise. The replay reads `b` as the offset and `c` as the
    /// format of `IASetIndexBuffer` (R2 `0x14266f71a`).
    pub fn ia_set_index_buffer(&mut self, buffer: Handle, offset: u32, format: u32, tracked: bool) {
        let mut p = self.open::<0x20>(0x22);
        p.u64(8, buffer);
        p.u32(0x10, offset);
        p.u32(0x14, format);
        p.u32(0x18, if tracked { 0x2a } else { 0x39 });
    }

    /// `FUN_142677af0(ctx, slot, count, buffers, offsets, words_28,
    /// strides)` (`0x142677af0`), opcode `0x23`: `+8 d slot`, `+0xc d
    /// count`, `+0x10 q` the `S2` copy of `count` qwords (`FUN_142660c80`),
    /// `+0x18 q`, `+0x20 q` and `+0x28 q` the `S2` copies of `count`
    /// dwords each (`FUN_142660bd0`); the `S2` allocations run in that
    /// order. The replay reads `+0x18` as the offsets and `+0x20` as the
    /// strides of `IASetVertexBuffers` (R2 `0x14266f7dd`); `+0x28` is not
    /// read there. `FUN_142677bb0` (`0x142677bb0`) writes the same record,
    /// building the `+0x20` array from `*(*(rows[i] + 8) + 4)` — pass those
    /// dwords as `strides`.
    pub fn ia_set_vertex_buffers(
        &mut self,
        start_slot: u32,
        count: u32,
        buffers: &[Handle],
        offsets: &[u32],
        strides: &[u32],
        words_28: &[u32],
    ) -> Result<(), RecordError> {
        let buffers = self.copy_qwords(buffers, count)?;
        let offsets = self.copy_dwords(offsets, count)?;
        let strides = self.copy_dwords(strides, count)?;
        let words_28 = self.copy_dwords(words_28, count)?;
        let mut p = self.open::<0x30>(0x23);
        p.u32(8, start_slot);
        p.u32(0xc, count);
        p.u64(0x10, buffers);
        p.u64(0x18, offsets);
        p.u64(0x20, strides);
        p.u64(0x28, words_28);
        Ok(())
    }

    /// `FUN_142677a60(ctx, count, q, d)` (`0x142677a60`), opcode `0x24`:
    /// `+8 d count`, `+0x10 q` the `S2` copy of `count` qwords
    /// (`FUN_142660c80`), `+0x18 q` the `S2` copy of `count` dwords
    /// (`FUN_142660bd0`).
    pub fn commit_bank(
        &mut self,
        count: u32,
        qwords: &[Handle],
        dwords: &[u32],
    ) -> Result<(), RecordError> {
        let qwords = self.copy_qwords(qwords, count)?;
        let dwords = self.copy_dwords(dwords, count)?;
        let mut p = self.open::<0x20>(0x24);
        p.u32(8, count);
        p.u64(0x10, qwords);
        p.u64(0x18, dwords);
        Ok(())
    }

    /// `FUN_14266bf90(ctx, args)` (`0x14266bf90`), opcode `0x25`: the
    /// 16-byte argument block copied as two qwords — `+8 d vertex_count`,
    /// `+0xc d instance_count`, `+0x10 d start_vertex`, `+0x14 d
    /// start_instance`.
    pub fn draw(
        &mut self,
        vertex_count: u32,
        instance_count: u32,
        start_vertex: u32,
        start_instance: u32,
    ) {
        let mut p = self.open::<0x18>(0x25);
        p.u32(8, vertex_count);
        p.u32(0xc, instance_count);
        p.u32(0x10, start_vertex);
        p.u32(0x14, start_instance);
    }

    /// `FUN_14266bfd0(ctx, args)` (`0x14266bfd0`), opcode `0x26`:
    /// `+8 d index_count`, `+0xc d instance_count`, `+0x10 d start_index`,
    /// `+0x14 d base_vertex`, `+0x18 d start_instance` (`*(param_2 + 2)`).
    pub fn draw_indexed(
        &mut self,
        index_count: u32,
        instance_count: u32,
        start_index: u32,
        base_vertex: i32,
        start_instance: u32,
    ) {
        let mut p = self.open::<0x20>(0x26);
        p.u32(8, index_count);
        p.u32(0xc, instance_count);
        p.u32(0x10, start_index);
        p.u32(0x14, base_vertex as u32);
        p.u32(0x18, start_instance);
    }

    /// `FUN_14266c080(ctx, a, b, c, d, e)` (`0x14266c080`), opcode `0x27`:
    /// `+8 q a`, `+0x10 d b`, `+0x14 d c`, `+0x18 q d`, `+0x20 d e`.
    pub fn dynamic_alloc_pair_a(&mut self, a: Handle, b: u32, c: u32, d: Handle, e: u32) {
        self.pair_like(0x27, a, b, c, d, e);
    }

    /// `FUN_14266c010` (`0x14266c010`), opcode `0x28`: the `0x27` shape.
    pub fn dynamic_alloc_pair_b(&mut self, a: Handle, b: u32, c: u32, d: Handle, e: u32) {
        self.pair_like(0x28, a, b, c, d, e);
    }

    fn pair_like(&mut self, opcode: u32, a: Handle, b: u32, c: u32, d: Handle, e: u32) {
        let mut p = self.open::<0x28>(opcode);
        p.u64(8, a);
        p.u32(0x10, b);
        p.u32(0x14, c);
        p.u64(0x18, d);
        p.u32(0x20, e);
    }

    /// `FUN_142677ca0(ctx, vp)` (`0x142677ca0`), opcode `0x29`: the
    /// 24-byte viewport copied as three qwords.
    pub fn set_viewports(&mut self, viewport: &Viewport) {
        let mut p = self.open::<0x20>(0x29);
        p.f32(8, viewport.x);
        p.f32(0xc, viewport.y);
        p.f32(0x10, viewport.width);
        p.f32(0x14, viewport.height);
        p.f32(0x18, viewport.min_depth);
        p.f32(0x1c, viewport.max_depth);
    }

    /// `FUN_1426779e0(ctx, rect)` (`0x1426779e0`), opcode `0x2a`: the
    /// 16-byte rectangle copied as two qwords.
    pub fn set_scissor_rects(&mut self, rect: &ScissorRect) {
        let mut p = self.open::<0x18>(0x2a);
        p.u32(8, rect.left);
        p.u32(0xc, rect.top);
        p.u32(0x10, rect.right);
        p.u32(0x14, rect.bottom);
    }

    /// `FUN_142677a20(ctx, ref)` (`0x142677a20`), opcode `0x2b`:
    /// `+8 b ref`.
    pub fn set_stencil_ref(&mut self, reference: u8) {
        let mut p = self.open::<0x10>(0x2b);
        p.u8(8, reference);
    }

    /// `FUN_142676260(ctx, factor)` (`0x142676260`), opcode `0x2c`: the
    /// 16-byte blend factor copied as two qwords.
    pub fn set_blend_factor(&mut self, factor: [f32; 4]) {
        let mut p = self.open::<0x18>(0x2c);
        for (index, value) in factor.iter().enumerate() {
            p.f32(8 + index * 4, *value);
        }
    }

    /// `FUN_142677080(ctx, a, b)` (`0x142677080`), opcode `0x2d`:
    /// `+8 f a`, `+0xc f b` (`0x1426770a8: movss %xmm6,0x8(%rax)`,
    /// `0x1426770b2: movss %xmm7,0xc(%rax)` — both arguments arrive in XMM
    /// registers). The replay hands the two floats to the profiler object's
    /// `+0x48` method (R2 `0x142670639`).
    pub fn profiler_method_48(&mut self, a: f32, b: f32) {
        let mut p = self.open::<0x10>(0x2d);
        p.f32(8, a);
        p.f32(0xc, b);
    }

    /// `FUN_142676eb0(ctx, pipeline)` (`0x142676eb0`), the compute
    /// pipeline set, opcode `0x2e`: `+8 q pipeline` and the same `0x1c`
    /// sampler rows as `0x0e`.
    pub fn set_compute_pipeline_state(&mut self, pipeline: Handle, state: &PipelineState) {
        let mut p = self.open::<0x10>(0x2e);
        p.u64(8, pipeline);
        self.sampler_rows(state);
    }

    /// `FUN_142676de0(ctx, state)` (`0x142676de0`), opcode `0x2f`:
    /// `+8 q state`, the compute-shader state object the replay reads the
    /// shader from.
    pub fn set_compute_shader(&mut self, state: Handle) {
        let mut p = self.open::<0x10>(0x2f);
        p.u64(8, state);
    }

    /// `FUN_14266bee0(ctx, x, y, z)` (`0x14266bee0`), opcode `0x30`:
    /// `+8 d x`, `+0xc d y`, `+0x10 d z`.
    pub fn dispatch(&mut self, x: u32, y: u32, z: u32) {
        let mut p = self.open::<0x18>(0x30);
        p.u32(8, x);
        p.u32(0xc, y);
        p.u32(0x10, z);
    }

    /// `FUN_14266bf40(ctx, buffer, offset)` (`0x14266bf40`), opcode
    /// `0x31`: `+8 q buffer`, `+0x10 d offset`.
    pub fn dispatch_indirect(&mut self, buffer: Handle, offset: u32) {
        let mut p = self.open::<0x18>(0x31);
        p.u64(8, buffer);
        p.u32(0x10, offset);
    }

    /// `FUN_142672b70(ctx, srv)` (`0x142672b70`), opcode `0x32`:
    /// `+8 q srv`.
    pub fn generate_mips(&mut self, srv: Handle) {
        let mut p = self.open::<0x10>(0x32);
        p.u64(8, srv);
    }

    /// `FUN_142664840(ctx + 8)` (`0x142664840`), opcode `0x33`: `+8 q`
    /// the `S2` copy of the name as `len + 1` bytes with align 1
    /// (`FUN_142675e70(S2, len + 1, 1)`). Returns the handle that stands
    /// for the copy. The client formats the name into a 0x400-byte buffer
    /// first (`FUN_142693640(buf, 0x400)`); how that formatter truncates a
    /// longer name was not read (`open:`), so a name that does not fit is
    /// refused rather than cut.
    pub fn begin_event(&mut self, name: &str) -> Result<Handle, RecordError> {
        self.marker_like(0x33, name)
    }

    /// `FUN_1426647f0(ctx, a, name)` (`0x1426647f0`), opcode `0x33` with
    /// an existing name pointer: `+8 q name`.
    pub fn begin_event_at(&mut self, name: Handle) {
        let mut p = self.open::<0x10>(0x33);
        p.u64(8, name);
    }

    /// `FUN_14266c5b0(ctx)` (`0x14266c5b0`), opcode `0x34`: no payload.
    pub fn end_event(&mut self) {
        self.open::<8>(0x34);
    }

    /// `FUN_142677370(ctx + 8)` (`0x142677370`), opcode `0x35`: the
    /// `0x33` string copy.
    pub fn set_marker(&mut self, name: &str) -> Result<Handle, RecordError> {
        self.marker_like(0x35, name)
    }

    /// `FUN_142677320(ctx, a, name)` (`0x142677320`), opcode `0x35` with
    /// an existing name pointer: `+8 q name`.
    pub fn set_marker_at(&mut self, name: Handle) {
        let mut p = self.open::<0x10>(0x35);
        p.u64(8, name);
    }

    fn marker_like(&mut self, opcode: u32, name: &str) -> Result<Handle, RecordError> {
        let bytes = name.as_bytes();
        if bytes.len() + 1 > NAME_BUFFER_BYTES {
            return Err(RecordError::NameTooLong { len: bytes.len() });
        }
        let mut copy = Vec::with_capacity(bytes.len() + 1);
        copy.extend_from_slice(bytes);
        copy.push(0);
        let handle = self.copy_raw(&copy, 1)?;
        let mut p = self.open::<0x10>(opcode);
        p.u64(8, handle);
        Ok(handle)
    }

    /// `FUN_142664940(ctx, set, slot, sub)` (`0x142664940`), opcode
    /// `0x36`: `+8 q set`, `+0x10 b slot`, `+0x14 d sub`. The replay begins
    /// the query `[[set + 0x10 + slot * 0x18][sub]]` (R2 `0x142670a9d`).
    pub fn begin_query(&mut self, set: Handle, slot: u8, sub: u32) {
        self.query_like(0x36, set, slot, sub);
    }

    /// `FUN_14266c5e0(ctx, set, slot, sub)` (`0x14266c5e0`), opcode
    /// `0x37`: the `0x36` shape; the replay ends the query.
    pub fn end_query(&mut self, set: Handle, slot: u8, sub: u32) {
        self.query_like(0x37, set, slot, sub);
    }

    fn query_like(&mut self, opcode: u32, set: Handle, slot: u8, sub: u32) {
        let mut p = self.open::<0x18>(opcode);
        p.u64(8, set);
        p.u8(0x10, slot);
        p.u32(0x14, sub);
    }

    /// `FUN_142676080(ctx + 8, desc, w0, w1, q, w2)` (`0x142676080`): the
    /// kind byte `desc[+4]` selects opcode `0x38` (0) or `0x3b` (1); any
    /// other value writes nothing, and the method returns `false`. The
    /// record is `+8 q desc`, `+0x10 d w0`, `+0x14 d w1`, `+0x18 q q`,
    /// `+0x20 d w2`.
    pub fn append_query_row(
        &mut self,
        desc: Handle,
        kind: u8,
        w0: u32,
        w1: u32,
        q: Handle,
        w2: u32,
    ) -> bool {
        let opcode = match kind {
            0 => 0x38,
            1 => 0x3b,
            _ => return false,
        };
        self.pair_like(opcode, desc, w0, w1, q, w2);
        true
    }

    /// `FUN_142679f50(ctx, set, index)` (`0x142679f50`), opcode `0x39`:
    /// written only when `byte[set + 4] == 1` (`0x142679f5a: cmpb
    /// $0x1,0x4(%rdx)`); `+8 q set`, `+0x10 d index`
    /// (`0x142679f8b: mov %edi,0x10(%rax)`). Returns whether a record was
    /// written. The replay begins `[set + 0x28][index]` and ends the two
    /// timestamp queries `[set + 0x10][2 * index]` and `[2 * index + 1]`
    /// (R2 `0x142670c3a`).
    pub fn begin_disjoint_query(&mut self, set: Handle, kind: u8, index: u32) -> bool {
        self.disjoint_like(0x39, set, kind, index)
    }

    /// `FUN_142679fa0` (`0x142679fa0`), opcode `0x3a`: the `0x39` shape
    /// and gate; the replay ends those three queries.
    pub fn end_disjoint_query(&mut self, set: Handle, kind: u8, index: u32) -> bool {
        self.disjoint_like(0x3a, set, kind, index)
    }

    fn disjoint_like(&mut self, opcode: u32, set: Handle, kind: u8, index: u32) -> bool {
        if kind != 1 {
            return false;
        }
        let mut p = self.open::<0x18>(opcode);
        p.u64(8, set);
        p.u32(0x10, index);
        true
    }

    /// `FUN_1426647a0(ctx, a, b)` (`0x1426647a0`), opcode `0x3c`:
    /// `+8 q a[+8]`, `+0x10 b b`. `object` is the qword at `a + 8`.
    pub fn profiler_method_30_at(&mut self, object: Handle, index: u8) {
        let mut p = self.open::<0x18>(0x3c);
        p.u64(8, object);
        p.u8(0x10, index);
    }

    /// `FUN_142664750(ctx, a, b)` (`0x142664750`), opcode `0x3d`:
    /// `+8 q a`, `+0x10 b b`.
    pub fn profiler_method_30(&mut self, a: Handle, index: u8) {
        let mut p = self.open::<0x18>(0x3d);
        p.u64(8, a);
        p.u8(0x10, index);
    }

    /// `FUN_14266c570(ctx, a)` (`0x14266c570`), opcode `0x3e`:
    /// `+8 q a[+8]`.
    pub fn profiler_method_38_at(&mut self, object: Handle) {
        let mut p = self.open::<0x10>(0x3e);
        p.u64(8, object);
    }

    /// `FUN_14266c530(ctx, a)` (`0x14266c530`), opcode `0x3f`: `+8 q a`.
    pub fn profiler_method_38(&mut self, a: Handle) {
        let mut p = self.open::<0x10>(0x3f);
        p.u64(8, a);
    }
}

/// The first `count` elements of `items`, or [`RecordError::LengthMismatch`].
fn slice_of<T>(items: &[T], count: u32) -> Result<&[T], RecordError> {
    let Some(head) = items.get(..count as usize) else {
        return Err(RecordError::LengthMismatch {
            count,
            len: items.len(),
        });
    };
    Ok(head)
}

/// The element count `FUN_142665330` copies for a format whose
/// `0x143357d60` flag `0x100` is set; `None` for the 16-byte copy.
fn uav_element_count(format: u8) -> Option<u32> {
    UAV_ELEMENT_FORMATS
        .iter()
        .find(|(candidate, _)| *candidate == format)
        .map(|(_, count)| *count)
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::pm::SamplerEntry;
    use crate::stream::{SEGMENT_DATA, SEGMENT_HEADER};

    const A: Handle = 0x0000_0001_1111_1111;
    const B: Handle = 0x0000_0002_2222_2222;
    const C: Handle = 0x0000_0003_3333_3333;
    /// The handles `SideArrays::new()` hands out in order.
    const SIDE: [Handle; 4] = [0x1_0000, 0x1_0010, 0x1_0020, 0x1_0030];

    /// Parse the spec's byte notation: hex bytes separated by spaces or
    /// `·`, with `A`, `B`, `C` for the test handles, `S1`..`S4` for the
    /// first four side-array handles (little-endian) and `00*8` for eight
    /// copies of a byte.
    fn hex(text: &str) -> Vec<u8> {
        let mut bytes = Vec::new();
        for token in text.split_whitespace() {
            let token = token.trim_matches('·');
            if token.is_empty() || token == "·" {
                continue;
            }
            let word = match token {
                "A" => Some(A),
                "B" => Some(B),
                "C" => Some(C),
                "S1" => Some(SIDE[0]),
                "S2" => Some(SIDE[1]),
                "S3" => Some(SIDE[2]),
                "S4" => Some(SIDE[3]),
                _ => None,
            };
            match word {
                Some(word) => bytes.extend_from_slice(&word.to_le_bytes()),
                None => {
                    // "00*8": eight copies of the byte.
                    let (digits, repeat) = token
                        .split_once('*')
                        .map_or((token, 1u32), |(digits, repeat)| {
                            (digits, repeat.parse().expect("repeat count"))
                        });
                    assert_eq!(digits.len(), 2, "token {token:?}");
                    let byte = u8::from_str_radix(digits, 16).expect("hex byte");
                    bytes.extend(std::iter::repeat_n(byte, repeat as usize));
                }
            }
        }
        bytes
    }

    /// A recorder over fresh streams.
    struct Frame {
        stream: CommandStream,
        side: CommandStream,
        sides: SideArrays,
    }

    impl Frame {
        fn new() -> Self {
            Self {
                stream: CommandStream::new(),
                side: CommandStream::new(),
                sides: SideArrays::new(),
            }
        }

        fn recorder(&mut self) -> Recorder<'_> {
            Recorder::new(&mut self.stream, &mut self.side, &mut self.sides)
        }

        /// The `size` bytes of the main stream's first record.
        fn first(&self, size: usize) -> &[u8] {
            self.at(SEGMENT_HEADER, size)
        }

        /// The `size` bytes at `offset` of the main stream's first segment.
        fn at(&self, offset: usize, size: usize) -> &[u8] {
            &self.stream.segments[0].image()[offset..offset + size]
        }

        fn side_bytes(&self, handle: Handle) -> &[u8] {
            self.sides.get(handle).expect("the handle is registered")
        }

        fn side_used(&self) -> usize {
            self.side.used(0)
        }

        /// The side stream's data area up to `used`.
        fn side_data(&self) -> &[u8] {
            &self.side.segments[0].data()[..self.side_used()]
        }
    }

    /// Run one writer on a fresh frame and return its first `size` bytes
    /// together with the frame (for the side arrays).
    fn recorded(size: usize, write: impl FnOnce(&mut Recorder<'_>)) -> (Vec<u8>, Frame) {
        let mut frame = Frame::new();
        {
            let mut recorder = frame.recorder();
            write(&mut recorder);
        }
        (frame.first(size).to_vec(), frame)
    }

    fn descriptor(
        view: Handle,
        first: u32,
        num: u32,
        resource: Handle,
        usage: u32,
    ) -> BindDescriptor {
        BindDescriptor {
            view,
            first,
            num,
            resource,
            usage,
        }
    }

    fn pipeline(samplers: Vec<SamplerEntry>) -> PipelineState {
        PipelineState {
            table_index: 0,
            bind_rows: Vec::new(),
            samplers,
            requeue_masks: [0; 11],
            compute_masks: [0; 3],
        }
    }

    #[test]
    fn record_end_is_the_opcode_0_record() {
        let (bytes, frame) = recorded(8, |recorder| {
            recorder.end();
        });
        assert_eq!(bytes, hex("00 00 00 00 08 00 00 00"));
        assert!(!frame.stream.flag);
        assert!(!frame.side.flag);
        assert_eq!(frame.stream.used(0), 8);
    }

    #[test]
    fn record_copy_resource_01_and_05() {
        // R4 §10: CopyResource(A, B) with (B[+0x1c]&3)==1, B[+0x20]=0x40.
        let (bytes, _) = recorded(0x28, |recorder| {
            recorder.copy_resource(A, B, 1, 0x40);
        });
        assert_eq!(
            bytes,
            hex("01 00 00 00 28 00 00 00 · A · B · 00 00 00 00 00 00 00 00 · 40 00 00 00 · 00 00 00 00")
        );
        // FUN_1426654c0: {dst, src, p[0], p[1]}.
        let (bytes, _) = recorded(0x28, |recorder| {
            recorder.copy_resource_words(A, B, C, 0x1234);
        });
        assert_eq!(
            bytes,
            hex("01 00 00 00 28 00 00 00 · A · B · C · 34 12 00 00 · 00 00 00 00")
        );
        // R4 §10: the default is opcode 0x05; (src[+0x1c] & 3) is 0 or 2.
        for class in [0u8, 2, 3, 0xfe] {
            let (bytes, _) = recorded(0x18, move |recorder| {
                recorder.copy_resource(A, B, class, 0x40);
            });
            assert_eq!(
                bytes,
                hex("05 00 00 00 18 00 00 00 · A · B"),
                "class {class}"
            );
        }
        // The class test masks with 3: 5 is 1.
        let (bytes, _) = recorded(0x28, |recorder| {
            recorder.copy_resource(A, B, 5, 7);
        });
        assert_eq!(
            bytes,
            hex("01 00 00 00 28 00 00 00 · A · B · 00*8 · 07 00 00 00 · 00 00 00 00")
        );
    }

    #[test]
    fn record_copy_texture_region_02() {
        // R4 §10: FUN_1426655e0(A, B, p={1,2,3,4,5,6,7}).
        let params = [1u64, 2, 3, 4, 5, 6, 7];
        let (bytes, _) = recorded(0x50, |recorder| {
            recorder.copy_texture_region(A, B, &params);
        });
        assert_eq!(
            bytes,
            hex(
                "02 00 00 00 50 00 00 00 · A · B · 01 00 00 00 00 00 00 00 · 02 00 00 00 00 00 00 00 \
                 · 03 00 00 00 00 00 00 00 · 04 00 00 00 00 00 00 00 · 05 00 00 00 00 00 00 00 \
                 · 06 00 00 00 00 00 00 00 · 07 00 00 00 · 00 00 00 00"
            )
        );
        // The seventh parameter is cut to its low dword.
        let params = [0u64, 0, 0, 0, 0, 0, 0x1_2345_6789];
        let (bytes, _) = recorded(0x50, |recorder| {
            recorder.copy_texture_region(A, B, &params);
        });
        assert_eq!(&bytes[0x48..0x4c], &hex("89 67 45 23"));
    }

    #[test]
    fn record_update_subresource_03_and_04() {
        // FUN_142665520(A, B, p): five consecutive qwords fill the record.
        let params = [0x1u64, 0x1_0000_0002, 0x3, 0x4_0000_0005, 0x6];
        let (bytes, _) = recorded(0x40, |recorder| {
            recorder.update_subresource(A, B, &params);
        });
        assert_eq!(
            bytes,
            hex(
                "03 00 00 00 40 00 00 00 · A · B · 01 00 00 00 00 00 00 00 · 02 00 00 00 01 00 00 00 \
                 · 03 00 00 00 00 00 00 00 · 05 00 00 00 04 00 00 00 · 06 00 00 00 00 00 00 00"
            )
        );
        assert_eq!(bytes.len(), 0x40);
        let (bytes, _) = recorded(0x40, |recorder| {
            recorder.copy_subresource_region(A, B, &params);
        });
        assert_eq!(
            bytes,
            hex(
                "04 00 00 00 40 00 00 00 · A · B · 01 00 00 00 00 00 00 00 · 02 00 00 00 01 00 00 00 \
                 · 03 00 00 00 00 00 00 00 · 05 00 00 00 04 00 00 00 · 06 00 00 00 00 00 00 00"
            )
        );
    }

    #[test]
    fn record_copy_resource_objects_06() {
        let (bytes, _) = recorded(0x18, |recorder| {
            recorder.copy_resource_objects(A, B);
        });
        assert_eq!(bytes, hex("06 00 00 00 18 00 00 00 · A · B"));
    }

    #[test]
    fn record_clear_render_target_view_07() {
        let (bytes, _) = recorded(0x20, |recorder| {
            recorder.clear_render_target_view(A, [1.0, 0.0, 0.0, 1.0]);
        });
        assert_eq!(
            bytes,
            hex("07 00 00 00 20 00 00 00 · A · 00 00 80 3f 00 00 00 00 00 00 00 00 00 00 80 3f")
        );
        // Negative zero and a NaN keep their bit patterns.
        let (bytes, _) = recorded(0x20, |recorder| {
            recorder.clear_render_target_view(A, [-0.0, f32::NAN, 0.5, 1.0]);
        });
        assert_eq!(&bytes[0x10..0x18], &hex("00 00 00 80 00 00 c0 7f"));
    }

    #[test]
    fn record_clear_depth_stencil_view_08() {
        // R4 §10: view={+0x20:A}, depth=1.0f, flags=3, stencil=0 — with the
        // verified order: flags at +0x10, depth at +0x14.
        let (bytes, _) = recorded(0x20, |recorder| {
            recorder.clear_depth_stencil_view(A, 3, 1.0, 0);
        });
        assert_eq!(
            bytes,
            hex("08 00 00 00 20 00 00 00 · A · 03 00 00 00 00 00 80 3f 00 · 00*7")
        );
        let (bytes, _) = recorded(0x20, |recorder| {
            recorder.clear_depth_stencil_view(A, 2, 0.5, 0x7f);
        });
        assert_eq!(
            bytes,
            hex("08 00 00 00 20 00 00 00 · A · 02 00 00 00 00 00 00 3f 7f · 00*7")
        );
    }

    #[test]
    fn record_clear_unordered_access_view_float_09() {
        let view = UnorderedAccessView {
            view: A,
            format: 0x1f,
            resource: B,
            usage: 7,
        };
        // R4 §10: view={+8:A,+0x20:B,+0x28:7}, values {0,1,2,3}.
        let (bytes, _) = recorded(0x30, |recorder| {
            recorder.clear_unordered_access_view_float(view, [0.0, 1.0, 2.0, 3.0]);
        });
        assert_eq!(
            bytes,
            hex("09 00 00 00 30 00 00 00 · A · 00 00 00 00 00 00 80 3f 00 00 00 40 00 00 40 40 · B · 07 00 00 00 · 00 00 00 00")
        );
        // FUN_142665210: the resource pair is zero.
        let (bytes, _) = recorded(0x30, |recorder| {
            recorder.clear_unordered_access_view_float(
                UnorderedAccessView {
                    view: A,
                    format: 0x1f,
                    resource: 0,
                    usage: 0,
                },
                [0.0; 4],
            );
        });
        assert_eq!(
            bytes,
            hex("09 00 00 00 30 00 00 00 · A · 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 · 00 00 00 00 00 00 00 00 · 00 00 00 00 · 00 00 00 00")
        );
    }

    #[test]
    fn record_clear_unordered_access_view_uint_0a() {
        let view = UnorderedAccessView {
            view: A,
            format: 0x1f,
            resource: B,
            usage: 7,
        };
        // A format without the 0x100 flag: the 16 bytes straight.
        let (bytes, _) = recorded(0x30, |recorder| {
            recorder.clear_unordered_access_view_uint(view, [1, 2, 3, 4]);
        });
        assert_eq!(
            bytes,
            hex("0a 00 00 00 30 00 00 00 · A · 01 00 00 00 02 00 00 00 03 00 00 00 04 00 00 00 · B · 07 00 00 00 · 00 00 00 00")
        );
        // Format 0x11 (flag 0x100, four elements): copied backwards.
        let (bytes, _) = recorded(0x30, |recorder| {
            recorder.clear_unordered_access_view_uint(
                UnorderedAccessView {
                    format: 0x11,
                    ..view
                },
                [1, 2, 3, 4],
            );
        });
        assert_eq!(
            bytes,
            hex("0a 00 00 00 30 00 00 00 · A · 04 00 00 00 03 00 00 00 02 00 00 00 01 00 00 00 · B · 07 00 00 00 · 00 00 00 00")
        );
        // Format 0x14 (flag 0x100, three elements): three dwords backwards,
        // the fourth left as it was.
        let (bytes, _) = recorded(0x30, |recorder| {
            recorder.clear_unordered_access_view_uint(
                UnorderedAccessView {
                    format: 0x14,
                    ..view
                },
                [1, 2, 3, 4],
            );
        });
        assert_eq!(
            bytes,
            hex("0a 00 00 00 30 00 00 00 · A · 03 00 00 00 02 00 00 00 01 00 00 00 00 00 00 00 · B · 07 00 00 00 · 00 00 00 00")
        );
        // The whole flagged set, from the two tables.
        for (format, count) in UAV_ELEMENT_FORMATS {
            let mut values = [0u32; 4];
            for (index, value) in values.iter_mut().enumerate() {
                *value = 0x10 * (index as u32 + 1);
            }
            let (bytes, _) = recorded(0x30, |recorder| {
                recorder.clear_unordered_access_view_uint(
                    UnorderedAccessView { format, ..view },
                    values,
                );
            });
            for index in 0..count as usize {
                let expected = values[count as usize - 1 - index].to_le_bytes();
                assert_eq!(
                    &bytes[0x10 + index * 4..0x14 + index * 4],
                    &expected[..],
                    "format {format:#x}"
                );
            }
        }
        assert_eq!(
            UAV_ELEMENT_FORMATS.iter().map(|(_, count)| *count).max(),
            Some(4)
        );
    }

    #[test]
    fn record_resolve_subresource_0b() {
        let (bytes, _) = recorded(0x18, |recorder| {
            recorder.resolve_subresource(A, B);
        });
        assert_eq!(bytes, hex("0b 00 00 00 18 00 00 00 · A · B"));
    }

    #[test]
    fn record_om_set_render_targets_0c() {
        let mut row = [0u8; RTV_ROW_BYTES];
        row[0..8].copy_from_slice(&A.to_le_bytes());
        row[0x10] = 2;
        row[0x20..0x30].copy_from_slice(&1.0f32.to_le_bytes().repeat(4));
        let mut block = [0u8; DSV_BLOCK_BYTES];
        block[0..8].copy_from_slice(&C.to_le_bytes());
        block[0x38] = 9;
        let (bytes, frame) = recorded(0x28, |recorder| {
            recorder
                .om_set_render_targets(&[row], Some(&block))
                .expect("fits");
        });
        assert_eq!(
            bytes,
            hex("0c 00 00 00 28 00 00 00 · 01 00 00 00 00 00 00 00 · S1 · S2 · 00 00 00 00 00 00 00 00")
        );
        // The rows, then the block: field for field, 0x30 + 0x40 bytes.
        assert_eq!(frame.side_bytes(SIDE[0]), &row[..]);
        assert_eq!(frame.side_bytes(SIDE[1]), &block[..]);
        assert_eq!(
            frame.side_data(),
            &[row.as_slice(), block.as_slice()].concat()
        );
        assert_eq!(frame.side_used(), 0x70);

        // Two rows and no block: the block pointer is 0.
        let (bytes, frame) = recorded(0x28, |recorder| {
            recorder
                .om_set_render_targets(&[row, [0x55; RTV_ROW_BYTES]], None)
                .expect("fits");
        });
        assert_eq!(
            bytes,
            hex("0c 00 00 00 28 00 00 00 · 02 00 00 00 00 00 00 00 · S1 · 00 00 00 00 00 00 00 00 · 00 00 00 00 00 00 00 00")
        );
        let mut expected = row.to_vec();
        expected.extend_from_slice(&[0x55; RTV_ROW_BYTES]);
        assert_eq!(frame.side_bytes(SIDE[0]), &expected[..]);
        assert_eq!(frame.side_used(), 0x60);
        assert_eq!(frame.sides.get(SIDE[1]), None);
    }

    #[test]
    fn record_apply_render_targets_0d() {
        let (bytes, _) = recorded(8, |recorder| {
            recorder.apply_render_targets();
        });
        assert_eq!(bytes, hex("0d 00 00 00 08 00 00 00"));
    }

    #[test]
    fn record_set_pipeline_state_0e_emits_one_1c_per_sampler() {
        let state = pipeline(vec![
            SamplerEntry {
                stage: 0,
                start: 3,
                sampler: B,
            },
            SamplerEntry {
                stage: 6,
                start: 0,
                sampler: C,
            },
        ]);
        let (bytes, frame) = recorded(0x50, |recorder| {
            recorder.set_pipeline_state(A, &state);
        });
        assert_eq!(
            bytes,
            hex(
                "0e 00 00 00 10 00 00 00 · A \
                 · 1c 00 00 00 20 00 00 00 · 00 00 00 00 · 03 00 00 00 · 01 00 00 00 · 00 00 00 00 · S1 \
                 · 1c 00 00 00 20 00 00 00 · 06 00 00 00 · 00 00 00 00 · 01 00 00 00 · 00 00 00 00 · S2"
            )
        );
        // &row[+8]: the sampler is the first qword of the 0x20-byte element
        // the handler strides; no S2 allocation backs it.
        assert_eq!(frame.side_bytes(SIDE[0]), &hex("B · 00*24")[..]);
        assert_eq!(frame.side_bytes(SIDE[1]), &hex("C · 00*24")[..]);
        assert_eq!(frame.side_used(), 0);
        assert_eq!(frame.stream.used(0), 0x50);
        // No samplers: the 0x0e record alone.
        let (bytes, frame) = recorded(0x10, |recorder| {
            recorder.set_pipeline_state(A, &pipeline(Vec::new()));
        });
        assert_eq!(bytes, hex("0e 00 00 00 10 00 00 00 · A"));
        assert_eq!(frame.stream.used(0), 0x10);
    }

    #[test]
    fn record_set_render_state_0f() {
        let (bytes, _) = recorded(0x10, |recorder| {
            recorder.set_render_state(A);
        });
        assert_eq!(bytes, hex("0f 00 00 00 10 00 00 00 · A"));
    }

    #[test]
    fn record_set_constant_buffers_10_to_15() {
        // R4 §10: SetConstantBuffers(VS, start=0, count=1, [E]).
        let descriptors = [descriptor(A, 5, 2, B, 4)];
        let (bytes, frame) = recorded(0x20, |recorder| {
            recorder
                .set_constant_buffers(Stage::Vs, 0, 1, &descriptors)
                .expect("fits");
        });
        assert_eq!(
            bytes,
            hex("10 00 00 00 20 00 00 00 · 00 00 00 00 · 00 00 00 00 · 01 00 00 00 · 00 00 00 00 · S1")
        );
        assert_eq!(frame.side_bytes(SIDE[0]), &descriptors[0].to_bytes());
        assert_eq!(frame.side_used(), 0x20);
        assert_eq!(
            frame.side.segments[0].image()[0x10..0x30],
            descriptors[0].to_bytes()
        );
        // 0x143496b48: {10,11,12,13,0,0,14,15} by stage byte.
        for (stage, opcode) in [
            (Stage::Vs, 0x10u32),
            (Stage::Hs, 0x11),
            (Stage::Ds, 0x12),
            (Stage::Gs, 0x13),
            (Stage::Ps, 0x14),
            (Stage::Cs, 0x15),
        ] {
            let (bytes, _) = recorded(0x20, |recorder| {
                recorder
                    .set_constant_buffers(stage, 2, 1, &descriptors)
                    .expect("fits");
            });
            assert_eq!(
                bytes,
                hex(&format!("{opcode:02x} 00 00 00 20 00 00 00 · {:02x} 00 00 00 · 02 00 00 00 · 01 00 00 00 · 00 00 00 00 · S1", stage.id()))
            );
        }
        // Two elements: back to back in S2, one array.
        let descriptors = [descriptor(A, 1, 2, B, 3), descriptor(C, 4, 5, A, 6)];
        let (bytes, frame) = recorded(0x20, |recorder| {
            recorder
                .set_constant_buffers(Stage::Cs, 7, 2, &descriptors)
                .expect("fits");
        });
        assert_eq!(
            bytes,
            hex("15 00 00 00 20 00 00 00 · 07 00 00 00 · 07 00 00 00 · 02 00 00 00 · 00 00 00 00 · S1")
        );
        let mut expected = descriptors[0].to_bytes().to_vec();
        expected.extend_from_slice(&descriptors[1].to_bytes());
        assert_eq!(frame.side_bytes(SIDE[0]), &expected[..]);
        assert_eq!(frame.side_used(), 0x40);
    }

    #[test]
    fn record_set_shader_resources_16_to_1b() {
        // R4 §10: SetShaderResources(VS, start=2, count=1, [E]).
        let descriptors = [descriptor(A, 0, 1, B, 2)];
        let (bytes, _) = recorded(0x20, |recorder| {
            recorder
                .set_shader_resources(Stage::Vs, 2, 1, &descriptors)
                .expect("fits");
        });
        assert_eq!(
            bytes,
            hex("16 00 00 00 20 00 00 00 · 00 00 00 00 · 02 00 00 00 · 01 00 00 00 · 00 00 00 00 · S1")
        );
        // 0x143496b68: {16,17,18,19,0,0,1a,1b} by stage byte.
        for (stage, opcode) in [
            (Stage::Vs, 0x16u32),
            (Stage::Hs, 0x17),
            (Stage::Ds, 0x18),
            (Stage::Gs, 0x19),
            (Stage::Ps, 0x1a),
            (Stage::Cs, 0x1b),
        ] {
            let (bytes, _) = recorded(0x20, |recorder| {
                recorder
                    .set_shader_resources(stage, 0, 1, &descriptors)
                    .expect("fits");
            });
            assert_eq!(&bytes[..4], &opcode.to_le_bytes(), "{stage:?}");
            assert_eq!(bytes[8], stage.id());
        }
        // R4 §10: count 0 is an empty array, still referenced.
        let (bytes, frame) = recorded(0x20, |recorder| {
            recorder
                .set_shader_resources(Stage::Ps, 4, 0, &[])
                .expect("fits");
        });
        assert_eq!(
            bytes,
            hex("1a 00 00 00 20 00 00 00 · 06 00 00 00 · 04 00 00 00 · 00 00 00 00 · 00 00 00 00 · S1")
        );
        assert_eq!(frame.side_bytes(SIDE[0]), &[]);
        assert_eq!(frame.side_used(), 0);
    }

    #[test]
    fn record_set_unordered_access_views_1e_1f_and_refuses_1d() {
        let descriptors = [descriptor(A, 0, 0, B, 9)];
        let (bytes, _) = recorded(0x20, |recorder| {
            recorder
                .set_unordered_access_views(Stage::Ps, 1, 1, &descriptors)
                .expect("fits");
        });
        assert_eq!(
            bytes,
            hex("1e 00 00 00 20 00 00 00 · 06 00 00 00 · 01 00 00 00 · 01 00 00 00 · 00 00 00 00 · S1")
        );
        let (bytes, _) = recorded(0x20, |recorder| {
            recorder
                .set_unordered_access_views(Stage::Cs, 1, 1, &descriptors)
                .expect("fits");
        });
        assert_eq!(
            bytes,
            hex("1f 00 00 00 20 00 00 00 · 07 00 00 00 · 01 00 00 00 · 01 00 00 00 · 00 00 00 00 · S1")
        );
        // 0x143496bd0 maps VS/HS/DS/GS to 0x1d, which has no writer here.
        for stage in [Stage::Vs, Stage::Hs, Stage::Ds, Stage::Gs] {
            let mut frame = Frame::new();
            {
                let mut recorder = frame.recorder();
                assert_eq!(
                    recorder.set_unordered_access_views(stage, 0, 1, &descriptors),
                    Err(RecordError::OpcodeHasNoWriter { opcode: 0x1d })
                );
            }
            assert_eq!(frame.stream.used(0), 0);
            assert_eq!(frame.side_used(), 0);
        }
        assert_eq!(
            RecordError::OpcodeHasNoWriter { opcode: 0x1d }.to_string(),
            "opcode 0x1d has no record writer"
        );
    }

    #[test]
    fn record_bind_row_takes_opcode_stage_and_base_from_the_row() {
        let row = BindRow {
            opcode: 0x1d,
            stage: 0,
            base: 0x10,
            word_0c: 0,
            word_10: 0,
        };
        let descriptors = [descriptor(A, 0, 4, B, 1)];
        let (bytes, _) = recorded(0x20, |recorder| {
            recorder.bind_row(&row, 3, 1, &descriptors).expect("fits");
        });
        assert_eq!(
            bytes,
            hex("1d 00 00 00 20 00 00 00 · 00 00 00 00 · 13 00 00 00 · 01 00 00 00 · 00 00 00 00 · S1")
        );
        // The base add is the writer's 32-bit add.
        let row = BindRow {
            base: 0xffff_fff0,
            ..row
        };
        let (bytes, _) = recorded(0x20, |recorder| {
            recorder
                .bind_row(&row, 0x20, 1, &descriptors)
                .expect("fits");
        });
        assert_eq!(&bytes[0xc..0x10], &0x10u32.to_le_bytes());
    }

    #[test]
    fn record_ia_set_index_buffer_22() {
        // R4 §10: FUN_1426772b0(A, 2, 3, 0) -> tag 0x39; non-zero -> 0x2a.
        let (bytes, _) = recorded(0x20, |recorder| {
            recorder.ia_set_index_buffer(A, 2, 3, false);
        });
        assert_eq!(
            bytes,
            hex("22 00 00 00 20 00 00 00 · A · 02 00 00 00 03 00 00 00 39 00 00 00 · 00 00 00 00")
        );
        let (bytes, _) = recorded(0x20, |recorder| {
            recorder.ia_set_index_buffer(A, 2, 3, true);
        });
        assert_eq!(&bytes[0x18..0x1c], &hex("2a 00 00 00"));
    }

    #[test]
    fn record_ia_set_vertex_buffers_23() {
        // R4 §10: FUN_142677af0(slot=1, count=1, q[], d[], d[], d[]).
        let (bytes, frame) = recorded(0x30, |recorder| {
            recorder
                .ia_set_vertex_buffers(1, 1, &[A], &[0x11], &[0x22], &[0x33])
                .expect("fits");
        });
        assert_eq!(
            bytes,
            hex("23 00 00 00 30 00 00 00 · 01 00 00 00 01 00 00 00 · S1 S2 S3 S4")
        );
        // S2 order: the qwords (align 8), then three dword arrays (align 4).
        assert_eq!(
            frame.side_data(),
            &hex("A · 11 00 00 00 · 22 00 00 00 · 33 00 00 00")
        );
        assert_eq!(frame.side_bytes(SIDE[1]), &hex("11 00 00 00"));
        assert_eq!(frame.side_bytes(SIDE[2]), &hex("22 00 00 00"));
        assert_eq!(frame.side_bytes(SIDE[3]), &hex("33 00 00 00"));
        assert_eq!(frame.side_used(), 0x14);
        // Three buffers: the qword array stays 8-aligned after the dwords.
        let (bytes, frame) = recorded(0x30, |recorder| {
            recorder
                .ia_set_vertex_buffers(0, 3, &[A, B, C], &[1, 2, 3], &[4, 5, 6], &[7, 8, 9])
                .expect("fits");
        });
        assert_eq!(
            bytes,
            hex("23 00 00 00 30 00 00 00 · 00 00 00 00 03 00 00 00 · S1 S2 S3 S4")
        );
        assert_eq!(
            frame.side_data(),
            &hex("A B C · 01 00 00 00 02 00 00 00 03 00 00 00 · 04 00 00 00 05 00 00 00 06 00 00 00 · 07 00 00 00 08 00 00 00 09 00 00 00")
        );
        assert_eq!(frame.side_used(), 0x3c);
    }

    #[test]
    fn record_commit_bank_24() {
        // R4 §10: FUN_142677a60(1, q[], d[]).
        let (bytes, frame) = recorded(0x20, |recorder| {
            recorder.commit_bank(1, &[A], &[0x44]).expect("fits");
        });
        assert_eq!(
            bytes,
            hex("24 00 00 00 20 00 00 00 · 01 00 00 00 00 00 00 00 · S1 · S2")
        );
        assert_eq!(frame.side_data(), &hex("A · 44 00 00 00"));
        assert_eq!(frame.side_used(), 0xc);
    }

    #[test]
    fn record_draw_25() {
        // R4 §10: Draw(6, 1, 0, 0).
        let (bytes, _) = recorded(0x18, |recorder| {
            recorder.draw(6, 1, 0, 0);
        });
        assert_eq!(
            bytes,
            hex("25 00 00 00 18 00 00 00 · 06 00 00 00 01 00 00 00 00 00 00 00 00 00 00 00")
        );
        let (bytes, _) = recorded(0x18, |recorder| {
            recorder.draw(0xdead_beef, 0xcafe_babe, 3, 4);
        });
        assert_eq!(
            bytes,
            hex("25 00 00 00 18 00 00 00 · ef be ad de be ba fe ca 03 00 00 00 04 00 00 00")
        );
    }

    #[test]
    fn record_draw_indexed_26() {
        // R4 §10: DrawIndexed(12, 4, 0, 0, 0).
        let (bytes, _) = recorded(0x20, |recorder| {
            recorder.draw_indexed(12, 4, 0, 0, 0);
        });
        assert_eq!(bytes, hex("26 00 00 00 20 00 00 00 · 0c 00 00 00 04 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 · 00 00 00 00"));
        // A negative base vertex is its two's complement.
        let (bytes, _) = recorded(0x20, |recorder| {
            recorder.draw_indexed(12, 1, 5, -1, 2);
        });
        assert_eq!(&bytes[0x14..0x1c], &hex("ff ff ff ff 02 00 00 00"));
    }

    #[test]
    fn record_dynamic_alloc_pair_27_28() {
        // R4 §10: FUN_14266c080(A, 2, 3, B, 4).
        let (bytes, _) = recorded(0x28, |recorder| {
            recorder.dynamic_alloc_pair_a(A, 2, 3, B, 4);
        });
        assert_eq!(bytes, hex("27 00 00 00 28 00 00 00 · A · 02 00 00 00 03 00 00 00 · B · 04 00 00 00 · 00 00 00 00"));
        let (bytes, _) = recorded(0x28, |recorder| {
            recorder.dynamic_alloc_pair_b(A, 2, 3, B, 4);
        });
        assert_eq!(bytes, hex("28 00 00 00 28 00 00 00 · A · 02 00 00 00 03 00 00 00 · B · 04 00 00 00 · 00 00 00 00"));
    }

    #[test]
    fn record_set_viewports_29() {
        // R4 §10: {x=0, y=0, w=1280, h=720, min=0, max=1}.
        let viewport = Viewport {
            x: 0.0,
            y: 0.0,
            width: 1280.0,
            height: 720.0,
            min_depth: 0.0,
            max_depth: 1.0,
        };
        let (bytes, _) = recorded(0x20, |recorder| {
            recorder.set_viewports(&viewport);
        });
        assert_eq!(bytes, hex("29 00 00 00 20 00 00 00 · 00 00 00 00 · 00 00 00 00 · 00 00 a0 44 · 00 00 34 44 · 00 00 00 00 · 00 00 80 3f"));
    }

    #[test]
    fn record_set_scissor_rects_2a() {
        // R4 §10: {left=0, top=0, right=1280, bottom=720}.
        let rect = ScissorRect {
            left: 0,
            top: 0,
            right: 1280,
            bottom: 720,
        };
        let (bytes, _) = recorded(0x18, |recorder| {
            recorder.set_scissor_rects(&rect);
        });
        assert_eq!(
            bytes,
            hex("2a 00 00 00 18 00 00 00 · 00 00 00 00 · 00 00 00 00 · 00 05 00 00 · d0 02 00 00")
        );
    }

    #[test]
    fn record_set_stencil_ref_2b() {
        let (bytes, _) = recorded(0x10, |recorder| {
            recorder.set_stencil_ref(0x7f);
        });
        assert_eq!(bytes, hex("2b 00 00 00 10 00 00 00 · 7f · 00*7"));
    }

    #[test]
    fn record_set_blend_factor_2c() {
        let (bytes, _) = recorded(0x18, |recorder| {
            recorder.set_blend_factor([1.0; 4]);
        });
        assert_eq!(
            bytes,
            hex("2c 00 00 00 18 00 00 00 · 00 00 80 3f 00 00 80 3f 00 00 80 3f 00 00 80 3f")
        );
    }

    #[test]
    fn record_profiler_method_48_2d() {
        // Two floats, not two qwords: 0x10 bytes hold both.
        let (bytes, _) = recorded(0x10, |recorder| {
            recorder.profiler_method_48(1.0, 0.5);
        });
        assert_eq!(
            bytes,
            hex("2d 00 00 00 10 00 00 00 · 00 00 80 3f 00 00 00 3f")
        );
    }

    #[test]
    fn record_set_compute_pipeline_state_2e() {
        let state = pipeline(vec![SamplerEntry {
            stage: 7,
            start: 1,
            sampler: B,
        }]);
        let (bytes, frame) = recorded(0x30, |recorder| {
            recorder.set_compute_pipeline_state(A, &state);
        });
        assert_eq!(
            bytes,
            hex("2e 00 00 00 10 00 00 00 · A · 1c 00 00 00 20 00 00 00 · 07 00 00 00 · 01 00 00 00 · 01 00 00 00 · 00 00 00 00 · S1")
        );
        assert_eq!(frame.side_bytes(SIDE[0]), &hex("B · 00*24")[..]);
    }

    #[test]
    fn record_set_compute_shader_2f() {
        let (bytes, _) = recorded(0x10, |recorder| {
            recorder.set_compute_shader(A);
        });
        assert_eq!(bytes, hex("2f 00 00 00 10 00 00 00 · A"));
    }

    #[test]
    fn record_dispatch_30() {
        let (bytes, _) = recorded(0x18, |recorder| {
            recorder.dispatch(8, 4, 1);
        });
        assert_eq!(
            bytes,
            hex("30 00 00 00 18 00 00 00 · 08 00 00 00 04 00 00 00 01 00 00 00 · 00 00 00 00")
        );
    }

    #[test]
    fn record_dispatch_indirect_31() {
        let (bytes, _) = recorded(0x18, |recorder| {
            recorder.dispatch_indirect(A, 16);
        });
        assert_eq!(
            bytes,
            hex("31 00 00 00 18 00 00 00 · A · 10 00 00 00 · 00 00 00 00")
        );
    }

    #[test]
    fn record_generate_mips_32() {
        let (bytes, _) = recorded(0x10, |recorder| {
            recorder.generate_mips(A);
        });
        assert_eq!(bytes, hex("32 00 00 00 10 00 00 00 · A"));
    }

    #[test]
    fn record_begin_event_33_and_set_marker_35_copy_the_name() {
        // R4 §10: BeginEvent("pass") -> S2 bytes "pass\0"; SetMarker("m").
        let (bytes, frame) = recorded(0x10, |recorder| {
            recorder.begin_event("pass").expect("fits");
        });
        assert_eq!(bytes, hex("33 00 00 00 10 00 00 00 · S1"));
        assert_eq!(frame.side_bytes(SIDE[0]), b"pass\0");
        assert_eq!(frame.side_data(), b"pass\0");
        assert_eq!(frame.side_used(), 5);
        // Strings are align 1: the next one starts right after.
        let (bytes, frame) = recorded(0x10, |recorder| {
            recorder.begin_event("pass").expect("fits");
            recorder.set_marker("m").expect("fits");
        });
        assert_eq!(bytes, hex("33 00 00 00 10 00 00 00 · S1"));
        assert_eq!(
            frame.at(0x20, 0x10),
            &hex("35 00 00 00 10 00 00 00 · S2")[..]
        );
        assert_eq!(frame.side_data(), b"pass\0m\0");
        assert_eq!(frame.side_bytes(SIDE[1]), b"m\0");
        assert_eq!(frame.side.segments[0].image()[0x10 + 5], b'm');
        // The pointer forms (FUN_1426647f0 / FUN_142677320) copy nothing.
        let (bytes, frame) = recorded(0x10, |recorder| {
            recorder.begin_event_at(SIDE[0]);
            recorder.set_marker_at(SIDE[0]);
        });
        assert_eq!(bytes, hex("33 00 00 00 10 00 00 00 · S1"));
        assert_eq!(
            frame.at(0x20, 0x10),
            &hex("35 00 00 00 10 00 00 00 · S1")[..]
        );
        assert_eq!(frame.side_used(), 0);
        assert!(frame.sides.get(SIDE[0]).is_none());
        // A name the 0x400-byte buffer cannot hold is refused, not cut.
        let mut frame = Frame::new();
        {
            let mut recorder = frame.recorder();
            let longest = "x".repeat(NAME_BUFFER_BYTES - 1);
            assert_eq!(recorder.begin_event(&longest), Ok(SIDE[0]));
            assert_eq!(
                recorder.set_marker(&format!("{longest}x")),
                Err(RecordError::NameTooLong {
                    len: NAME_BUFFER_BYTES
                })
            );
            assert_eq!(
                RecordError::NameTooLong { len: 0x400 }.to_string(),
                "name of 1024 bytes exceeds the 0x400-byte formatting buffer"
            );
        }
        assert_eq!(frame.side_used(), NAME_BUFFER_BYTES);
        assert_eq!(frame.stream.used(0), 0x10);
    }

    #[test]
    fn record_end_event_34() {
        let (bytes, _) = recorded(8, |recorder| {
            recorder.end_event();
        });
        assert_eq!(bytes, hex("34 00 00 00 08 00 00 00"));
    }

    #[test]
    fn record_begin_and_end_query_36_37() {
        // R4 §10: FUN_142664940(A, 1, 2).
        let (bytes, _) = recorded(0x18, |recorder| {
            recorder.begin_query(A, 1, 2);
        });
        assert_eq!(
            bytes,
            hex("36 00 00 00 18 00 00 00 · A · 01 00 00 00 · 02 00 00 00")
        );
        let (bytes, _) = recorded(0x18, |recorder| {
            recorder.end_query(A, 1, 2);
        });
        assert_eq!(
            bytes,
            hex("37 00 00 00 18 00 00 00 · A · 01 00 00 00 · 02 00 00 00")
        );
    }

    #[test]
    fn record_append_query_row_38_3b() {
        // R4 §10: desc{+4:0}, 1, 2, A, 3 -> 0x38; desc{+4:1} -> 0x3b.
        let (bytes, _) = recorded(0x28, |recorder| {
            assert!(recorder.append_query_row(B, 0, 1, 2, A, 3));
        });
        assert_eq!(bytes, hex("38 00 00 00 28 00 00 00 · B · 01 00 00 00 02 00 00 00 · A · 03 00 00 00 · 00 00 00 00"));
        let (bytes, _) = recorded(0x28, |recorder| {
            assert!(recorder.append_query_row(B, 1, 1, 2, A, 3));
        });
        assert_eq!(bytes, hex("3b 00 00 00 28 00 00 00 · B · 01 00 00 00 02 00 00 00 · A · 03 00 00 00 · 00 00 00 00"));
        // Any other kind writes nothing.
        let mut frame = Frame::new();
        {
            let mut recorder = frame.recorder();
            for kind in [2u8, 3, 0xff] {
                assert!(!recorder.append_query_row(B, kind, 1, 2, A, 3));
            }
        }
        assert_eq!(frame.stream.used(0), 0);
    }

    #[test]
    fn record_disjoint_queries_39_3a_are_gated_on_the_kind_byte() {
        let (bytes, _) = recorded(0x18, |recorder| {
            assert!(recorder.begin_disjoint_query(A, 1, 5));
        });
        assert_eq!(
            bytes,
            hex("39 00 00 00 18 00 00 00 · A · 05 00 00 00 · 00 00 00 00")
        );
        let (bytes, _) = recorded(0x18, |recorder| {
            assert!(recorder.end_disjoint_query(A, 1, 5));
        });
        assert_eq!(
            bytes,
            hex("3a 00 00 00 18 00 00 00 · A · 05 00 00 00 · 00 00 00 00")
        );
        let mut frame = Frame::new();
        {
            let mut recorder = frame.recorder();
            for kind in [0u8, 2, 0xff] {
                assert!(!recorder.begin_disjoint_query(A, kind, 5));
                assert!(!recorder.end_disjoint_query(A, kind, 5));
            }
        }
        assert_eq!(frame.stream.used(0), 0);
    }

    #[test]
    fn record_profiler_methods_3c_to_3f() {
        let (bytes, _) = recorded(0x18, |recorder| {
            recorder.profiler_method_30_at(A, 1);
        });
        assert_eq!(
            bytes,
            hex("3c 00 00 00 18 00 00 00 · A · 01 00 00 00 · 00 00 00 00")
        );
        let (bytes, _) = recorded(0x18, |recorder| {
            recorder.profiler_method_30(A, 1);
        });
        assert_eq!(
            bytes,
            hex("3d 00 00 00 18 00 00 00 · A · 01 00 00 00 · 00 00 00 00")
        );
        let (bytes, _) = recorded(0x10, |recorder| {
            recorder.profiler_method_38_at(A);
        });
        assert_eq!(bytes, hex("3e 00 00 00 10 00 00 00 · A"));
        let (bytes, _) = recorded(0x10, |recorder| {
            recorder.profiler_method_38(A);
        });
        assert_eq!(bytes, hex("3f 00 00 00 10 00 00 00 · A"));
    }

    #[test]
    fn record_a_frame_lands_back_to_back_in_one_segment() {
        let state = pipeline(vec![SamplerEntry {
            stage: 6,
            start: 0,
            sampler: B,
        }]);
        let descriptors = [descriptor(A, 0, 1, B, 1), descriptor(C, 0, 1, A, 1)];
        let viewport = Viewport {
            x: 0.0,
            y: 0.0,
            width: 1280.0,
            height: 720.0,
            min_depth: 0.0,
            max_depth: 1.0,
        };
        let rect = ScissorRect {
            left: 0,
            top: 0,
            right: 1280,
            bottom: 720,
        };
        let mut frame = Frame::new();
        {
            let mut recorder = frame.recorder();
            recorder.set_pipeline_state(A, &state);
            recorder.set_render_state(B);
            recorder
                .set_constant_buffers(Stage::Vs, 0, 2, &descriptors)
                .expect("fits");
            recorder.clear_render_target_view(A, [0.0; 4]);
            recorder.clear_depth_stencil_view(B, 3, 1.0, 0);
            recorder.ia_set_index_buffer(A, 0, 43, false);
            recorder.draw_indexed(12, 4, 0, 0, 0);
            recorder.set_viewports(&viewport);
            recorder.set_scissor_rects(&rect);
            recorder.draw(6, 1, 0, 0);
            recorder.end();
        }

        // Every record but the last is followed immediately by the next.
        let sizes = [
            0x10u32, 0x20, 0x10, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x18, 0x18, 8,
        ];
        let opcodes = [
            0x0eu32, 0x1c, 0x0f, 0x10, 0x07, 0x08, 0x22, 0x26, 0x29, 0x2a, 0x25, 0x00,
        ];
        let records: Vec<_> = frame.stream.records().map(Result::unwrap).collect();
        let expected: Vec<_> = sizes
            .iter()
            .scan(SEGMENT_HEADER, |offset, size| {
                let at = *offset;
                *offset += *size as usize;
                Some(at)
            })
            .collect();
        assert_eq!(
            records
                .iter()
                .map(|record| record.offset)
                .collect::<Vec<_>>(),
            expected
        );
        assert_eq!(
            records.iter().map(|record| record.size).collect::<Vec<_>>(),
            sizes
        );
        assert_eq!(
            records
                .iter()
                .map(|record| record.opcode)
                .collect::<Vec<_>>(),
            opcodes
        );
        assert_eq!(frame.stream.segments.len(), 1);
        let total: u32 = sizes.iter().sum();
        assert_eq!(frame.stream.used(0), total as usize);
        // The image is exactly the records: every byte up to `used` is one
        // record's, and the tail is untouched.
        let image = frame.stream.segments[0].image();
        assert!(image[SEGMENT_HEADER + total as usize..]
            .iter()
            .all(|byte| *byte == 0));
        assert_eq!(image[8..12], total.to_le_bytes());
        // Two side arrays: the sampler element and the two descriptors.
        // The 0x1c sampler element is a pointer into the pipeline object,
        // not an S2 allocation: only the two descriptors are in the side
        // stream.
        assert_eq!(frame.side_used(), 2 * BindDescriptor::SIZE);
        assert_eq!(frame.side.segments.len(), 1);
        assert!(frame.side.segments[0].image()[0x10 + frame.side_used()..]
            .iter()
            .all(|byte| *byte == 0));
    }

    #[test]
    fn record_length_mismatch_and_oversized_arrays_are_refused() {
        let descriptors = [descriptor(A, 0, 1, B, 1)];
        let mut frame = Frame::new();
        {
            let mut recorder = frame.recorder();
            assert_eq!(
                recorder.set_constant_buffers(Stage::Vs, 0, 2, &descriptors),
                Err(RecordError::LengthMismatch { count: 2, len: 1 })
            );
            assert_eq!(
                recorder.ia_set_vertex_buffers(0, 1, &[], &[0], &[0], &[0]),
                Err(RecordError::LengthMismatch { count: 1, len: 0 })
            );
            assert_eq!(
                recorder.commit_bank(3, &[A, B], &[1]),
                Err(RecordError::LengthMismatch { count: 3, len: 2 })
            );
            assert_eq!(
                recorder.copy_qwords(&[A], 5),
                Err(RecordError::LengthMismatch { count: 5, len: 1 })
            );
            assert_eq!(
                recorder.copy_dwords(&[1], u32::MAX),
                Err(RecordError::LengthMismatch {
                    count: u32::MAX,
                    len: 1
                })
            );
            // An array no segment can hold.
            let huge = vec![0u8; SEGMENT_DATA + 1];
            assert_eq!(
                recorder.copy_raw(&huge, 8),
                Err(RecordError::Stream(StreamError::RecordTooLarge {
                    size: 0x1ff1
                }))
            );
        }
        assert_eq!(frame.stream.used(0), 0);
        assert_eq!(frame.side_used(), 0);
        assert_eq!(
            RecordError::LengthMismatch { count: 2, len: 1 }.to_string(),
            "count 2 exceeds the 1-element slice"
        );
        assert_eq!(
            RecordError::Stream(StreamError::RecordTooLarge { size: 0x2000 }).to_string(),
            "side stream: allocation of 0x2000 bytes exceeds the 0x1ff0-byte segment data area"
        );
    }

    #[test]
    fn record_side_arrays_roll_the_side_stream_over_on_their_own() {
        // Enough 0x20-byte arrays to cross a side segment: each bind's
        // array lands whole in one segment, in allocation order, and the
        // main stream rolls over on its own at its own pace.
        let descriptors = [descriptor(A, 0, 1, B, 1)];
        let mut frame = Frame::new();
        {
            let mut recorder = frame.recorder();
            for index in 0..300u32 {
                recorder
                    .set_shader_resources(Stage::Ps, index, 1, &descriptors)
                    .expect("fits");
            }
        }
        // 255 arrays of 0x20 fill 0x1fe0 of segment 0; the 256th does not fit
        // beside them (0x1fe0 > 0x1ff0 - 0x20) and starts segment 1.
        assert_eq!(frame.side.segments.len(), 2);
        assert_eq!(frame.side.segments[0].used(), 0x1fe0);
        assert_eq!(frame.side.segments[1].used(), (300 - 255) * 0x20);
        // The same count of 0x20-byte records rolls the main stream alike.
        assert_eq!(frame.stream.segments.len(), 2);
        let records: Vec<_> = frame.stream.records().map(Result::unwrap).collect();
        assert_eq!(records.len(), 300);
        for (index, record) in records.iter().enumerate() {
            let bytes = record.bytes(&frame.stream);
            assert_eq!(
                &bytes[0x18..0x20],
                &(SIDE[0] + index as u64 * 0x10).to_le_bytes()
            );
            assert_eq!(
                frame.side_bytes(SIDE[0] + index as u64 * 0x10),
                &descriptors[0].to_bytes()
            );
        }
        // The arrays sit consecutively: segment 0's data is 255 copies,
        // segment 1's the remaining 45.
        let one = descriptors[0].to_bytes();
        let mut expected = Vec::new();
        for _ in 0..255 {
            expected.extend_from_slice(&one);
        }
        assert_eq!(&frame.side.segments[0].data()[..0x1fe0], &expected[..]);
        let mut expected = Vec::new();
        for _ in 0..45 {
            expected.extend_from_slice(&one);
        }
        assert_eq!(&frame.side.segments[1].data()[..45 * 0x20], &expected[..]);
    }
}
