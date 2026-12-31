//! The pm object model the D3D11 command records address.
//!
//! A record never carries a D3D11 pointer directly: it carries a pointer to a
//! pm object (`pm_dx11::Device`'s buffer, texture and view records, the
//! pipeline and render-state objects, the query sets), and the replay resolves
//! it. In this crate that pointer is a [`Handle`]: an opaque `u64` the
//! recorder writes and the D3D11 sink looks up in [`Resources`]. `0` is the
//! client's null.
//!
//! The layouts follow the reads in `docs/formats/renderer.md`:
//!
//! - a pm texture descriptor's word `+0x14` is
//!   `{dim [0..3], format byte [4..11], array_size - 1 [12..22],
//!   mip_count - 1 [23..26]}` (read at `0x14266ca87`, `0x14266ce18`,
//!   `0x14266d326`) — [`TextureWord`];
//! - the 0x20-byte bind descriptor of `0x10..0x1b`, `0x1e`, `0x1f`
//!   (`FUN_142676130`, `0x142676130`) — [`BindDescriptor`];
//! - the render-state object `S` the `0x0f` handler applies at
//!   `0x14266e7a7` — [`RenderState`];
//! - the pipeline object `X` the `0x0e` handler reads at `0x14266e6d3` and
//!   the compute twin `0x2e` at `0x14267067b` — [`PipelineState`];
//! - the compute-shader state object of `0x2f` (`0x1426706e5`) —
//!   [`ComputeState`];
//! - the query set of `0x36..0x3b` (`+0x10 + slot * 0x18` is the slot's
//!   `ID3D11Query*` array, `+0x40 + sub * 8` the last query begun for
//!   `sub`) — [`QuerySet`].

use std::collections::HashMap;

use windows::Win32::Graphics::Direct3D11::{
    ID3D11BlendState, ID3D11Buffer, ID3D11DepthStencilState, ID3D11DepthStencilView,
    ID3D11InputLayout, ID3D11PixelShader, ID3D11Query, ID3D11RasterizerState,
    ID3D11RenderTargetView, ID3D11Resource, ID3D11SamplerState, ID3D11ShaderResourceView,
    ID3D11UnorderedAccessView, ID3D11VertexShader,
};

/// A pm object pointer as a record carries it. `0` is null.
pub type Handle = u64;

/// The pm texture descriptor's word at `+0x14`.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub struct TextureWord {
    pub dim: u8,
    pub format: u8,
    pub array_minus1: u16,
    pub mips_minus1: u8,
}

impl TextureWord {
    /// `dim` is bits 0..3, the format byte 4..11, `array_size - 1` 12..22 and
    /// `mip_count - 1` 23..26 (R2 "Common vocabulary").
    pub const fn from_u32(word: u32) -> Self {
        Self {
            dim: (word & 0xf) as u8,
            format: ((word >> 4) & 0xff) as u8,
            array_minus1: ((word >> 12) & 0x7ff) as u16,
            mips_minus1: ((word >> 23) & 0xf) as u8,
        }
    }

    pub const fn to_u32(self) -> u32 {
        (self.dim as u32)
            | ((self.format as u32) << 4)
            | ((self.array_minus1 as u32) << 12)
            | ((self.mips_minus1 as u32) << 23)
    }

    /// `mips(X) = (([X+0x14] >> 23) & 0xf) + 1` (R2).
    pub const fn mips(self) -> u32 {
        self.mips_minus1 as u32 + 1
    }

    pub const fn array_size(self) -> u32 {
        self.array_minus1 as u32 + 1
    }
}

/// One 0x10-byte row of a buffer record: the `SyncBufferForUsage` row
/// (`FUN_1426781b0`: the row whose `+0xc` usage mask matches the request is
/// the buffer the replay binds).
#[derive(Clone)]
pub struct SubBuffer {
    pub usage_mask: u32,
    pub native: ID3D11Buffer,
}

/// A pm buffer record: `buffer+8` is the row array, `buffer+0x20` the byte
/// size, `buffer+0x28` the CPU data.
pub struct BufferObject {
    pub sub: Vec<SubBuffer>,
}

/// A CPU buffer descriptor: `+0x14` the texture word, `+0x1c & 3 == 1`
/// CPU-readable, `+0x20` the byte size, `+0x28` the data (R2 "Summary").
pub struct CpuBufferObject {
    pub word: TextureWord,
    pub readable: bool,
    pub data: Vec<u8>,
}

impl CpuBufferObject {
    pub fn size(&self) -> u32 {
        self.data.len() as u32
    }
}

/// A pm texture descriptor: `+0x08` the native resource, `+0x14` the word;
/// the resolve destination of `0x0b` adds `+0x30` the format byte and `+0x34`
/// the subresource (R2 "opcode 0x0b").
pub struct TextureObject {
    pub native: ID3D11Resource,
    pub word: TextureWord,
    pub format: u8,
    pub subresource: u32,
}

/// A pm resource descriptor, as `Sync(desc, mask, write)` addresses it.
pub enum Resource {
    Buffer(BufferObject),
    CpuBuffer(CpuBufferObject),
    Texture(TextureObject),
}

/// The 0x20-byte descriptor array entry of the per-stage binds
/// (`FUN_142676130` and the byte-identical `0x16..0x1b` handlers):
/// `+0x00` the view (a buffer record for constant buffers, the native
/// `ID3D11ShaderResourceView`/`ID3D11UnorderedAccessView` for SRV/UAV),
/// `+0x08` first constant, `+0x0c` num constants, `+0x10` the resource
/// record the sync reads, `+0x18` the sync's usage tag.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct BindDescriptor {
    pub view: Handle,
    pub first: u32,
    pub num: u32,
    pub resource: Handle,
    pub usage: u32,
}

impl BindDescriptor {
    pub const SIZE: usize = 0x20;

    /// Little-endian, as the side-array copier (`FUN_142660c80`) stores it.
    pub fn to_bytes(self) -> [u8; Self::SIZE] {
        let mut bytes = [0u8; Self::SIZE];
        bytes[0x00..0x08].copy_from_slice(&self.view.to_le_bytes());
        bytes[0x08..0x0c].copy_from_slice(&self.first.to_le_bytes());
        bytes[0x0c..0x10].copy_from_slice(&self.num.to_le_bytes());
        bytes[0x10..0x18].copy_from_slice(&self.resource.to_le_bytes());
        bytes[0x18..0x1c].copy_from_slice(&self.usage.to_le_bytes());
        bytes
    }

    pub fn from_bytes(bytes: &[u8]) -> Option<Self> {
        if bytes.len() < Self::SIZE {
            return None;
        }
        let qword = |at: usize| -> Option<u64> {
            Some(u64::from_le_bytes(bytes.get(at..at + 8)?.try_into().ok()?))
        };
        let dword = |at: usize| -> Option<u32> {
            Some(u32::from_le_bytes(bytes.get(at..at + 4)?.try_into().ok()?))
        };
        Some(Self {
            view: qword(0x00)?,
            first: dword(0x08)?,
            num: dword(0x0c)?,
            resource: qword(0x10)?,
            usage: dword(0x18)?,
        })
    }
}

/// One sampler entry of a pipeline object (0x28 bytes; the `0x1c` writer
/// `FUN_142677890` emits `n = 1`, `start = entry +4`, `stage = entry[0]`,
/// `args[0] = *(entry + 8)`).
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct SamplerEntry {
    pub stage: u8,
    pub start: u32,
    pub sampler: Handle,
}

/// A root-signature bind row of a pipeline (0x14 bytes, `FUN_142668d40`):
/// `+0x00` opcode, `+0x04` stage byte, `+0x08` base slot, `+0x0c`, `+0x10`.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct BindRow {
    pub opcode: u32,
    pub stage: u8,
    pub base: u32,
    pub word_0c: u32,
    pub word_10: u32,
}

/// The pipeline object `X` of opcodes `0x0e` (graphics, `0x14266e6d3`) and
/// `0x2e` (compute, `0x14267067b`).
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct PipelineState {
    /// `[X+0x10]`: the byte that selects the bind-row table.
    pub table_index: u8,
    /// `[X+0x18]`: the 0x14-stride bind rows the table-driven writers read.
    pub bind_rows: Vec<BindRow>,
    /// `[X+0x20]` with count `[X+0xc]`: the sampler entries.
    pub samplers: Vec<SamplerEntry>,
    /// `X+0x28..0x80`, the 0x58-byte block `0x0e` copies: five u64 SRV
    /// re-queue masks (VS, PS, HS, DS, GS) at `+0x28`, `+0x38`, `+0x50`,
    /// `+0x60`, `+0x70`; the six other qwords are copied and never read.
    pub requeue_masks: [u64; 11],
    /// `X+0x80..0x98`, the 0x18 bytes `0x2e` copies (compute masks,
    /// inferred).
    pub compute_masks: [u64; 3],
}

impl PipelineState {
    pub const REQUEUE_STAGE_INDEX: [usize; 6] = [0, 2, 4, 5, 6, usize::MAX];

    /// The re-queue mask of a graphics stage, `0` for a stage the block does
    /// not address.
    pub fn requeue_mask(&self, stage: crate::state::Stage) -> u64 {
        use crate::state::Stage;
        let index = match stage {
            Stage::Vs => 0,
            Stage::Ps => 2,
            Stage::Hs => 4,
            Stage::Ds => 5,
            Stage::Gs => 6,
            Stage::Cs => return 0,
        };
        self.requeue_masks[index]
    }
}

/// The render-state object `S` the `0x0f` handler applies (`0x14266e7a7`).
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct RenderState {
    pub input_layout: Handle,
    pub vertex_shader: Handle,
    pub pixel_shader: Handle,
    pub domain_shader: Handle,
    pub hull_shader: Handle,
    pub geometry_shader: Handle,
    pub depth_stencil_state: Handle,
    /// `S+0x40`: the blend-kind byte the unresolved pm blend call receives.
    pub blend_kind: u8,
    pub blend_state: Handle,
    pub rasterizer_state: Handle,
    /// `S+0x58`: passed to `IASetPrimitiveTopology` unmodified.
    pub topology: u32,
    /// `S+0x60..0xb8`: the pipeline masks the per-draw flush reads
    /// (`sc+0xf228 + i * 8`: 1 VS CB apply mask, 3 OM UAV keep mask, 4 PS CB,
    /// 6 HS CB, 8 DS CB, 10 GS CB; the odd rows are SRV trace flags).
    pub masks: [u64; 11],
}

impl RenderState {
    pub const MASK_VS_CB: usize = 1;
    pub const MASK_OM_UAV_KEEP: usize = 3;
    pub const MASK_PS_CB: usize = 4;
    pub const MASK_HS_CB: usize = 6;
    pub const MASK_DS_CB: usize = 8;
    pub const MASK_GS_CB: usize = 10;
}

/// The compute-shader state object of `0x2f` (`0x1426706e5`): the shader at
/// `+0x08`, then `+0x10..0x28` copied into the replay frame.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct ComputeState {
    pub compute_shader: Handle,
    pub copied: [u8; 0x18],
}

/// The query set of `0x36..0x3b` (R2): `+0x10 + slot * 0x18` is the slot's
/// query array, `+0x40 + sub * 8` the last query begun for `sub`.
#[derive(Default)]
pub struct QuerySet {
    pub slots: [Vec<ID3D11Query>; 3],
    /// `[Q+0x40 + sub * 8]`: the last query begun for `sub`, 0 when none.
    pub last_begun: Vec<Option<ID3D11Query>>,
}

impl QuerySet {
    pub fn query(&self, slot: usize, sub: usize) -> Option<&ID3D11Query> {
        self.slots.get(slot)?.get(sub)
    }
}

/// Every pm object the replay addresses, by handle. An unregistered handle is
/// an error, never a guessed pointer.
#[derive(Default)]
pub struct Resources {
    pub resources: HashMap<Handle, Resource>,
    pub render_targets: HashMap<Handle, ID3D11RenderTargetView>,
    pub depth_stencils: HashMap<Handle, ID3D11DepthStencilView>,
    pub shader_resources: HashMap<Handle, ID3D11ShaderResourceView>,
    pub unordered_accesss: HashMap<Handle, ID3D11UnorderedAccessView>,
    pub samplers: HashMap<Handle, ID3D11SamplerState>,
    pub input_layouts: HashMap<Handle, ID3D11InputLayout>,
    pub vertex_shaders: HashMap<Handle, ID3D11VertexShader>,
    pub pixel_shaders: HashMap<Handle, ID3D11PixelShader>,
    pub depth_stencil_states: HashMap<Handle, ID3D11DepthStencilState>,
    pub blend_states: HashMap<Handle, ID3D11BlendState>,
    pub rasterizer_states: HashMap<Handle, ID3D11RasterizerState>,
    pub queries: HashMap<Handle, QuerySet>,
    pub pipelines: HashMap<Handle, PipelineState>,
    pub render_states: HashMap<Handle, RenderState>,
    pub compute_states: HashMap<Handle, ComputeState>,
}

macro_rules! typed_table {
    ($insert:ident, $get:ident, $field:ident, $ty:ty) => {
        pub fn $insert(&mut self, handle: Handle, object: $ty) {
            self.$field.insert(handle, object);
        }

        pub fn $get(&self, handle: Handle) -> Option<&$ty> {
            self.$field.get(&handle)
        }
    };
}

impl Resources {
    pub fn new() -> Self {
        Self::default()
    }

    typed_table!(insert_resource, resource, resources, Resource);
    typed_table!(
        insert_render_target,
        render_target,
        render_targets,
        ID3D11RenderTargetView
    );
    typed_table!(
        insert_depth_stencil,
        depth_stencil,
        depth_stencils,
        ID3D11DepthStencilView
    );
    typed_table!(
        insert_shader_resource,
        shader_resource,
        shader_resources,
        ID3D11ShaderResourceView
    );
    typed_table!(
        insert_unordered_access,
        unordered_access,
        unordered_accesss,
        ID3D11UnorderedAccessView
    );
    typed_table!(insert_sampler, sampler, samplers, ID3D11SamplerState);
    typed_table!(
        insert_input_layout,
        input_layout,
        input_layouts,
        ID3D11InputLayout
    );
    typed_table!(
        insert_vertex_shader,
        vertex_shader,
        vertex_shaders,
        ID3D11VertexShader
    );
    typed_table!(
        insert_pixel_shader,
        pixel_shader,
        pixel_shaders,
        ID3D11PixelShader
    );
    typed_table!(
        insert_depth_stencil_state,
        depth_stencil_state,
        depth_stencil_states,
        ID3D11DepthStencilState
    );
    typed_table!(
        insert_blend_state,
        blend_state,
        blend_states,
        ID3D11BlendState
    );
    typed_table!(
        insert_rasterizer_state,
        rasterizer_state,
        rasterizer_states,
        ID3D11RasterizerState
    );
    typed_table!(insert_query_set, query_set, queries, QuerySet);

    pub fn query_set_mut(&mut self, handle: Handle) -> Option<&mut QuerySet> {
        self.queries.get_mut(&handle)
    }

    pub fn resource_mut(&mut self, handle: Handle) -> Option<&mut Resource> {
        self.resources.get_mut(&handle)
    }
    typed_table!(insert_pipeline, pipeline, pipelines, PipelineState);
    typed_table!(
        insert_render_state,
        render_state,
        render_states,
        RenderState
    );
    typed_table!(
        insert_compute_state,
        compute_state,
        compute_states,
        ComputeState
    );
}

/// The data stream (S2) arrays the records point at. The client's records
/// carry raw pointers into the side stream; here the recorder stores each
/// array's bytes under a fresh handle and writes that handle instead.
#[derive(Default)]
pub struct SideArrays {
    arrays: HashMap<Handle, Vec<u8>>,
    next: Handle,
}

impl SideArrays {
    pub fn new() -> Self {
        Self {
            arrays: HashMap::new(),
            next: 0x1_0000,
        }
    }

    /// Store `bytes` and return the handle that stands for its address.
    pub fn insert(&mut self, bytes: Vec<u8>) -> Handle {
        let handle = self.next;
        self.next += 0x10;
        self.arrays.insert(handle, bytes);
        handle
    }

    pub fn get(&self, handle: Handle) -> Option<&[u8]> {
        self.arrays.get(&handle).map(Vec::as_slice)
    }

    /// The `count` qwords at `handle` (the `FUN_142660c80` copy). The count
    /// is stream-supplied, so it is capped by the array's bytes before the
    /// vector is allocated (the client trusts its own memory).
    pub fn qwords(&self, handle: Handle, count: usize) -> Option<Vec<Handle>> {
        let bytes = self.get(handle)?;
        if count * 8 > bytes.len() {
            return None;
        }
        let mut out = Vec::with_capacity(count);
        for index in 0..count {
            let at = index * 8;
            out.push(u64::from_le_bytes(bytes.get(at..at + 8)?.try_into().ok()?));
        }
        Some(out)
    }

    /// The `count` dwords at `handle` (the `FUN_142660bd0` copy); the
    /// count is capped by the array's bytes before allocating, as
    /// [`Self::qwords`].
    pub fn dwords(&self, handle: Handle, count: usize) -> Option<Vec<u32>> {
        let bytes = self.get(handle)?;
        if count * 4 > bytes.len() {
            return None;
        }
        let mut out = Vec::with_capacity(count);
        for index in 0..count {
            let at = index * 4;
            out.push(u32::from_le_bytes(bytes.get(at..at + 4)?.try_into().ok()?));
        }
        Some(out)
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn the_texture_word_round_trips_its_fields() {
        let word = TextureWord {
            dim: 4,
            format: 0x1f,
            array_minus1: 2,
            mips_minus1: 3,
        };
        assert_eq!(TextureWord::from_u32(word.to_u32()), word);
        assert_eq!(word.mips(), 4);
        assert_eq!(word.array_size(), 3);
    }

    #[test]
    fn the_bind_descriptor_is_0x20_bytes_little_endian() {
        let descriptor = BindDescriptor {
            view: 0x1111_2222_3333_4444,
            first: 5,
            num: 7,
            resource: 0x5555_6666_7777_8888,
            usage: 4,
        };
        let bytes = descriptor.to_bytes();
        assert_eq!(bytes.len(), 0x20);
        assert_eq!(&bytes[..8], &0x1111_2222_3333_4444u64.to_le_bytes());
        assert_eq!(BindDescriptor::from_bytes(&bytes), Some(descriptor));
        assert_eq!(BindDescriptor::from_bytes(&bytes[..0x1f]), None);
    }

    #[test]
    fn side_arrays_hand_out_distinct_aligned_handles() {
        let mut sides = SideArrays::new();
        let first = sides.insert(vec![1u8; 16]);
        let second = sides.insert(vec![2u8; 8]);
        assert_ne!(first, second);
        assert_eq!(second - first, 0x10);
        assert_eq!(sides.qwords(first, 2).unwrap()[1], 0x0101_0101_0101_0101);
        assert_eq!(sides.dwords(second, 2).unwrap()[1], 0x0202_0202);
        assert!(sides.qwords(second, 3).is_none());
    }

    #[test]
    fn the_requeue_mask_follows_the_block_layout() {
        use crate::state::Stage;
        let mut pipeline = PipelineState {
            table_index: 0,
            bind_rows: Vec::new(),
            samplers: Vec::new(),
            requeue_masks: [0; 11],
            compute_masks: [0; 3],
        };
        pipeline.requeue_masks[0] = 1;
        pipeline.requeue_masks[2] = 2;
        pipeline.requeue_masks[4] = 4;
        pipeline.requeue_masks[5] = 8;
        pipeline.requeue_masks[6] = 16;
        pipeline.requeue_masks[1] = 99;
        assert_eq!(pipeline.requeue_mask(Stage::Vs), 1);
        assert_eq!(pipeline.requeue_mask(Stage::Ps), 2);
        assert_eq!(pipeline.requeue_mask(Stage::Hs), 4);
        assert_eq!(pipeline.requeue_mask(Stage::Ds), 8);
        assert_eq!(pipeline.requeue_mask(Stage::Gs), 16);
        assert_eq!(pipeline.requeue_mask(Stage::Cs), 0);
    }
}
