//! The client's D3D11 command replay: the record walk, the 64-opcode
//! dispatch, the typed payload of every handler and the sink the handlers
//! call (stages D4 and D5, completed).
//!
//! The replay is `FUN_14266c690` (`0x14266c690`, chunk 1818). It walks the
//! command stream `CmdQueueImpl::Submit` hands it (`FUN_142677da0` →
//! `FUN_142677dc0`: `cmdlist+0x28`): a chain of 0x2000-byte segments, each
//! `{u64 next, u32 used, u32 pad}` then the records back to back. A record
//! is `{u32 opcode, u32 size incl. 8, payload}`; the cursor advances by
//! `size` before the handler runs and follows `next` when the offset reaches
//! `used` (`0x14266c740..0x14266c762`). Opcodes `0x00..=0x3f` jump through
//! the 64-entry dword-RVA table at [`OPCODE_TABLE`] (`0x142671154`, indexed
//! `opcode*4` at `0x14266c7c4`); anything above `0x3f` logs
//! `D3D11: missing op code: %u` (`0x1434983d0`) and the walk continues.
//! Opcode `0x00` is the end record: the 14-helper unbind pass
//! (`0x14267102d..0x142671102`), then the replay returns.
//!
//! Every payload here is the handler's read, in the record frame (the
//! record's first byte is `+0x00`; the docs' replay frame is this frame
//! `+0x10`). The resources are [`crate::pm`] handles.
//!
//! **What is executed.** Every opcode whose `ID3D11DeviceContext` call and
//! arguments are read is a [`Sink`] method the [`D3d11Sink`] runs on the
//! real context through the [`crate::state`] model. The handlers whose
//! target object is not in the image stay [`Handler::Open`] and are logged,
//! never faked: `0x24` (stage-cache apply, `0x14266f919` not decoded),
//! `0x2d` (the profiler's `+0x48`, `0x142670639`), `0x3c..=0x3f` (the
//! profiler's `+0x30`/`+0x38`). `0x21` is the tracked twin of the `0x20`
//! constant upload — the `mapNoOverwriteOnDynamicConstantBuffer` feature
//! bit selects it in the `CreateRootSignature` bind-row writer (opcode
//! `0x20 | ((device+0x390 >> 0x1d) & 1)`, `chunk_1817.txt:4173`) — so it
//! replays as a [`ConstantUpload`]. Inside executed handlers the unresolved
//! pm-internal calls
//! are reported through [`Sink::open_call`] and skipped.
//!
//! **No capture oracle.** A capture of the client is impossible, so the
//! proof is the read expression plus the synthetic streams in this module's
//! tests: a frame written by [`crate::record::Recorder`] is replayed into a
//! recording sink and the call list is compared record for record.

use std::fmt;

use crate::pm::{BindDescriptor, Handle};
use crate::state::Stage;

/// The replay stage.
pub const STAGE: &str = "D4";
/// The clear / bind / viewport handler stage.
pub const HANDLER_STAGE: &str = "D5";
/// The number of opcodes in the client's table.
pub const OPCODE_COUNT: usize = 64;
/// The current-image address of the 64-entry dispatch table.
pub const OPCODE_TABLE: u64 = 0x0001_4267_1154;
/// The current-image address of the `D3D11: missing op code: %u` string.
pub const MISSING_OPCODE_LOG: u64 = 0x0001_4349_83d0;

/// The client's 64-opcode space. The discriminant is the opcode.
#[repr(u8)]
#[derive(Clone, Copy, Debug, PartialEq, Eq, PartialOrd, Ord, Hash)]
pub enum Opcode {
    End = 0x00,
    BufferCopy = 0x01,
    TextureRegionCopy = 0x02,
    UpdateSubresource = 0x03,
    TextureReadback = 0x04,
    CopyResource = 0x05,
    CopyResourceObjects = 0x06,
    ClearRenderTargetView = 0x07,
    ClearDepthStencilView = 0x08,
    ClearUnorderedAccessViewFloat = 0x09,
    ClearUnorderedAccessViewUint = 0x0a,
    ResolveSubresource = 0x0b,
    RenderTargetSet = 0x0c,
    RenderTargetApply = 0x0d,
    GraphicsReset = 0x0e,
    RenderStateApply = 0x0f,
    ConstantBuffersVs = 0x10,
    ConstantBuffersHs = 0x11,
    ConstantBuffersDs = 0x12,
    ConstantBuffersGs = 0x13,
    ConstantBuffersPs = 0x14,
    ConstantBuffersCs = 0x15,
    ShaderResourcesVs = 0x16,
    ShaderResourcesHs = 0x17,
    ShaderResourcesDs = 0x18,
    ShaderResourcesGs = 0x19,
    ShaderResourcesPs = 0x1a,
    ShaderResourcesCs = 0x1b,
    Samplers = 0x1c,
    NoOp = 0x1d,
    UnorderedAccessViewsOm = 0x1e,
    UnorderedAccessViewsCs = 0x1f,
    ConstantUpload = 0x20,
    TrackedConstantUpload = 0x21,
    IndexBuffer = 0x22,
    VertexBuffers = 0x23,
    Op24 = 0x24,
    Draw = 0x25,
    DrawIndexed = 0x26,
    Op27 = 0x27,
    Op28 = 0x28,
    SetViewports = 0x29,
    SetScissorRects = 0x2a,
    StencilRef = 0x2b,
    BlendFactor = 0x2c,
    Op2d = 0x2d,
    ComputeReset = 0x2e,
    ComputeShader = 0x2f,
    Dispatch = 0x30,
    DispatchIndirect = 0x31,
    GenerateMips = 0x32,
    BeginEvent = 0x33,
    EndEvent = 0x34,
    SetMarker = 0x35,
    QueryBegin = 0x36,
    QueryEnd = 0x37,
    QueryRowAppend = 0x38,
    QueryBeginDisjoint = 0x39,
    QueryEndDisjoint = 0x3a,
    QueryMarkerRow = 0x3b,
    Op3c = 0x3c,
    Op3d = 0x3d,
    Op3e = 0x3e,
    Op3f = 0x3f,
}

impl Opcode {
    pub const ALL: [Opcode; OPCODE_COUNT] = [
        Opcode::End,
        Opcode::BufferCopy,
        Opcode::TextureRegionCopy,
        Opcode::UpdateSubresource,
        Opcode::TextureReadback,
        Opcode::CopyResource,
        Opcode::CopyResourceObjects,
        Opcode::ClearRenderTargetView,
        Opcode::ClearDepthStencilView,
        Opcode::ClearUnorderedAccessViewFloat,
        Opcode::ClearUnorderedAccessViewUint,
        Opcode::ResolveSubresource,
        Opcode::RenderTargetSet,
        Opcode::RenderTargetApply,
        Opcode::GraphicsReset,
        Opcode::RenderStateApply,
        Opcode::ConstantBuffersVs,
        Opcode::ConstantBuffersHs,
        Opcode::ConstantBuffersDs,
        Opcode::ConstantBuffersGs,
        Opcode::ConstantBuffersPs,
        Opcode::ConstantBuffersCs,
        Opcode::ShaderResourcesVs,
        Opcode::ShaderResourcesHs,
        Opcode::ShaderResourcesDs,
        Opcode::ShaderResourcesGs,
        Opcode::ShaderResourcesPs,
        Opcode::ShaderResourcesCs,
        Opcode::Samplers,
        Opcode::NoOp,
        Opcode::UnorderedAccessViewsOm,
        Opcode::UnorderedAccessViewsCs,
        Opcode::ConstantUpload,
        Opcode::TrackedConstantUpload,
        Opcode::IndexBuffer,
        Opcode::VertexBuffers,
        Opcode::Op24,
        Opcode::Draw,
        Opcode::DrawIndexed,
        Opcode::Op27,
        Opcode::Op28,
        Opcode::SetViewports,
        Opcode::SetScissorRects,
        Opcode::StencilRef,
        Opcode::BlendFactor,
        Opcode::Op2d,
        Opcode::ComputeReset,
        Opcode::ComputeShader,
        Opcode::Dispatch,
        Opcode::DispatchIndirect,
        Opcode::GenerateMips,
        Opcode::BeginEvent,
        Opcode::EndEvent,
        Opcode::SetMarker,
        Opcode::QueryBegin,
        Opcode::QueryEnd,
        Opcode::QueryRowAppend,
        Opcode::QueryBeginDisjoint,
        Opcode::QueryEndDisjoint,
        Opcode::QueryMarkerRow,
        Opcode::Op3c,
        Opcode::Op3d,
        Opcode::Op3e,
        Opcode::Op3f,
    ];

    /// The opcode byte, or `None` above `0x3f`.
    pub const fn from_u32(value: u32) -> Option<Self> {
        if value > 0x3f {
            return None;
        }
        Some(Self::ALL[value as usize])
    }

    pub const fn as_u32(self) -> u32 {
        self as u32
    }

    /// The runtime name used in logs.
    pub const fn name(self) -> &'static str {
        match self {
            Opcode::End => "End",
            Opcode::BufferCopy => "BufferCopy",
            Opcode::TextureRegionCopy => "TextureRegionCopy",
            Opcode::UpdateSubresource => "UpdateSubresource",
            Opcode::TextureReadback => "TextureReadback",
            Opcode::CopyResource => "CopyResource",
            Opcode::CopyResourceObjects => "CopyResourceObjects",
            Opcode::ClearRenderTargetView => "ClearRenderTargetView",
            Opcode::ClearDepthStencilView => "ClearDepthStencilView",
            Opcode::ClearUnorderedAccessViewFloat => "ClearUnorderedAccessViewFloat",
            Opcode::ClearUnorderedAccessViewUint => "ClearUnorderedAccessViewUint",
            Opcode::ResolveSubresource => "ResolveSubresource",
            Opcode::RenderTargetSet => "RenderTargetSet",
            Opcode::RenderTargetApply => "RenderTargetApply",
            Opcode::GraphicsReset => "GraphicsReset",
            Opcode::RenderStateApply => "RenderStateApply",
            Opcode::ConstantBuffersVs => "ConstantBuffersVs",
            Opcode::ConstantBuffersHs => "ConstantBuffersHs",
            Opcode::ConstantBuffersDs => "ConstantBuffersDs",
            Opcode::ConstantBuffersGs => "ConstantBuffersGs",
            Opcode::ConstantBuffersPs => "ConstantBuffersPs",
            Opcode::ConstantBuffersCs => "ConstantBuffersCs",
            Opcode::ShaderResourcesVs => "ShaderResourcesVs",
            Opcode::ShaderResourcesHs => "ShaderResourcesHs",
            Opcode::ShaderResourcesDs => "ShaderResourcesDs",
            Opcode::ShaderResourcesGs => "ShaderResourcesGs",
            Opcode::ShaderResourcesPs => "ShaderResourcesPs",
            Opcode::ShaderResourcesCs => "ShaderResourcesCs",
            Opcode::Samplers => "Samplers",
            Opcode::NoOp => "NoOp",
            Opcode::UnorderedAccessViewsOm => "UnorderedAccessViewsOm",
            Opcode::UnorderedAccessViewsCs => "UnorderedAccessViewsCs",
            Opcode::ConstantUpload => "ConstantUpload",
            Opcode::TrackedConstantUpload => "TrackedConstantUpload",
            Opcode::IndexBuffer => "IndexBuffer",
            Opcode::VertexBuffers => "VertexBuffers",
            Opcode::Op24 => "Op24",
            Opcode::Draw => "Draw",
            Opcode::DrawIndexed => "DrawIndexed",
            Opcode::Op27 => "Op27",
            Opcode::Op28 => "Op28",
            Opcode::SetViewports => "SetViewports",
            Opcode::SetScissorRects => "SetScissorRects",
            Opcode::StencilRef => "StencilRef",
            Opcode::BlendFactor => "BlendFactor",
            Opcode::Op2d => "Op2d",
            Opcode::ComputeReset => "ComputeReset",
            Opcode::ComputeShader => "ComputeShader",
            Opcode::Dispatch => "Dispatch",
            Opcode::DispatchIndirect => "DispatchIndirect",
            Opcode::GenerateMips => "GenerateMips",
            Opcode::BeginEvent => "BeginEvent",
            Opcode::EndEvent => "EndEvent",
            Opcode::SetMarker => "SetMarker",
            Opcode::QueryBegin => "QueryBegin",
            Opcode::QueryEnd => "QueryEnd",
            Opcode::QueryRowAppend => "QueryRowAppend",
            Opcode::QueryBeginDisjoint => "QueryBeginDisjoint",
            Opcode::QueryEndDisjoint => "QueryEndDisjoint",
            Opcode::QueryMarkerRow => "QueryMarkerRow",
            Opcode::Op3c => "Op3c",
            Opcode::Op3d => "Op3d",
            Opcode::Op3e => "Op3e",
            Opcode::Op3f => "Op3f",
        }
    }

    /// `0x10..=0x15`, the six constant-buffer binds.
    pub const fn is_constant_buffers(self) -> bool {
        matches!(
            self,
            Opcode::ConstantBuffersVs
                | Opcode::ConstantBuffersHs
                | Opcode::ConstantBuffersDs
                | Opcode::ConstantBuffersGs
                | Opcode::ConstantBuffersPs
                | Opcode::ConstantBuffersCs
        )
    }

    /// `0x16..=0x1b`, the six shader-resource binds.
    pub const fn is_shader_resources(self) -> bool {
        matches!(
            self,
            Opcode::ShaderResourcesVs
                | Opcode::ShaderResourcesHs
                | Opcode::ShaderResourcesDs
                | Opcode::ShaderResourcesGs
                | Opcode::ShaderResourcesPs
                | Opcode::ShaderResourcesCs
        )
    }

    /// `0x10..0x1c`, `0x1e` and `0x1f`: the records with the stage-bind shape.
    pub const fn is_stage_bind(self) -> bool {
        self.is_constant_buffers()
            || self.is_shader_resources()
            || matches!(
                self,
                Opcode::UnorderedAccessViewsOm | Opcode::UnorderedAccessViewsCs
            )
    }

    /// The stage of the per-stage bind opcodes `0x10..=0x1b`; the stage byte
    /// the replay initializer `FUN_142661c40` writes is 0 VS, 1 HS, 2 DS,
    /// 3 GS, 6 PS, 7 CS.
    pub const fn bind_stage(self) -> Option<Stage> {
        match self {
            Opcode::ConstantBuffersVs | Opcode::ShaderResourcesVs => Some(Stage::Vs),
            Opcode::ConstantBuffersHs | Opcode::ShaderResourcesHs => Some(Stage::Hs),
            Opcode::ConstantBuffersDs | Opcode::ShaderResourcesDs => Some(Stage::Ds),
            Opcode::ConstantBuffersGs | Opcode::ShaderResourcesGs => Some(Stage::Gs),
            Opcode::ConstantBuffersPs | Opcode::ShaderResourcesPs => Some(Stage::Ps),
            Opcode::ConstantBuffersCs | Opcode::ShaderResourcesCs => Some(Stage::Cs),
            _ => None,
        }
    }
}

/// The handler targets of the 64-entry table at `0x142671154` (dword RVAs
/// resolved against the image base), in opcode order.
pub const HANDLER_TARGETS: [u64; OPCODE_COUNT] = [
    0x14267102d,
    0x14266c805,
    0x14266ca72,
    0x14266cc1a,
    0x14266ce03,
    0x14266d0f4,
    0x14266d16b,
    0x14266d1ab,
    0x14266d1ed,
    0x14266d22d,
    0x14266d298,
    0x14266d303,
    0x14266d36b,
    0x14266e55c,
    0x14266e6d3,
    0x14266e7a7,
    0x14266e9da,
    0x14266ea13,
    0x14266ea4c,
    0x14266ea85,
    0x14266eabe,
    0x14266eaf7,
    0x14266eb30,
    0x14266ec66,
    0x14266eda6,
    0x14266eee6,
    0x14266f026,
    0x14266f166,
    0x14266f2a6,
    0x14266c736,
    0x14266f323,
    0x14266f466,
    0x14266f5a6,
    0x14266f659,
    0x14266f71a,
    0x14266f7dd,
    0x14266f919,
    0x1426701c9,
    0x142670267,
    0x142670320,
    0x142670409,
    0x1426704b7,
    0x142670538,
    0x1426705a8,
    0x1426705dc,
    0x142670639,
    0x14267067b,
    0x1426706e5,
    0x14267072a,
    0x142670789,
    0x142670803,
    0x1426709ae,
    0x142670a25,
    0x142670a53,
    0x142670a9d,
    0x142670af9,
    0x142670b49,
    0x142670c3a,
    0x142670c9c,
    0x142670d02,
    0x142670da3,
    0x142670e14,
    0x142670ed8,
    0x142670f3b,
];

/// Whether a handler's D3D11 call is executed by the sink or stays open.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Handler {
    /// The handler is read; the executor parses its payload and calls the
    /// matching [`Sink`] method.
    Implemented,
    /// The handler's target is not in the image; the executor calls
    /// [`Sink::open`] and never an operation method.
    Open(&'static str),
}

impl Opcode {
    /// The handler state of every opcode.
    pub const fn handler(self) -> Handler {
        match self {
            Opcode::Op24 => {
                Handler::Open("the stage-cache apply at 0x14266f919 (0x2b0 bytes) is not decoded")
            }
            Opcode::Op2d => Handler::Open(
                "the profiler method +0x48 on [device+0xa0] (0x142670639) is not in the image",
            ),
            Opcode::Op3c | Opcode::Op3d => {
                Handler::Open("the profiler method +0x30 on [device+0xa0] is not in the image")
            }
            Opcode::Op3e | Opcode::Op3f => {
                Handler::Open("the profiler method +0x38 on [device+0xa0] is not in the image")
            }
            _ => Handler::Implemented,
        }
    }
}

// ---------------------------------------------------------------------------
// Payloads (record frame; the record's first byte is +0x00)
// ---------------------------------------------------------------------------

/// A `D3D11_BOX` as the handlers build it.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct CopyBox {
    pub left: u32,
    pub top: u32,
    pub front: u32,
    pub right: u32,
    pub bottom: u32,
    pub back: u32,
}

/// `0x01` (`0x14266c805`): `+0x08` the source resource the replay syncs
/// (`Sync(S, 0x3fff, 0)`), `+0x10` the destination buffer descriptor,
/// `+0x18` the offset, `+0x1c` the destination x, `+0x20` the byte size.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct BufferCopy {
    pub source: Handle,
    pub destination: Handle,
    pub offset: u32,
    pub x: u32,
    pub size: u64,
}

/// `0x02` (`0x14266ca72`).
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct TextureRegionCopy {
    pub source: Handle,
    pub destination: Handle,
    pub source_array: u32,
    pub source_mip: u32,
    pub left: u32,
    pub top: u32,
    pub front: u32,
    pub destination_array: u32,
    pub destination_mip: u32,
    pub x: u32,
    pub y: u32,
    pub z: u32,
    pub width: u32,
    pub height: u32,
}

/// `0x03` (`0x14266cc1a`).
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct UpdateSubresource {
    pub data: Handle,
    pub destination: Handle,
    pub offset: u32,
    pub row_pitch: u32,
    pub array: u32,
    pub mip: u32,
    pub left: u32,
    pub top: u32,
    pub width: u32,
    pub height: u32,
    pub depth: u32,
}

/// `0x05`/`0x06`: `+0x08` the source, `+0x10` the destination.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct ResourcePair {
    pub source: Handle,
    pub destination: Handle,
}

/// `0x07`: `+0x08` the view, `+0x10` four `f32`.
#[derive(Clone, Copy, Debug, PartialEq)]
pub struct ClearRenderTargetView {
    pub view: Handle,
    pub colour: [f32; 4],
}

/// `0x08` (`0x14266d1ed`): `ClearDepthStencilView(view, flags = dword
/// +0x10, depth = f32 +0x14, stencil = byte +0x18)`.
#[derive(Clone, Copy, Debug, PartialEq)]
pub struct ClearDepthStencilView {
    pub view: Handle,
    pub flags: u32,
    pub depth: f32,
    pub stencil: u8,
}

/// `0x09`/`0x0a`: `+0x08` the native view, `+0x10` four values, `+0x20`
/// the resource the replay syncs with the write flag.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct ClearUnorderedAccessView {
    pub view: Handle,
    pub values: [u32; 4],
    pub resource: Handle,
}

/// `0x0b` (`0x14266d303`): `+0x08` the source, `+0x10` the destination.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct ResolveSubresource {
    pub source: Handle,
    pub destination: Handle,
}

/// `0x0c` (`0x14266d36b`).
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct RenderTargetSet {
    pub count: u32,
    pub render_targets: Handle,
    pub depth_stencil: Handle,
    pub state_id: u64,
}

/// `0x0e`, `0x0f`, `0x2e`, `0x2f`, `0x32`: one object handle at `+0x08`.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct ObjectRecord {
    pub object: Handle,
}

/// `0x10..=0x1b`, `0x1e`, `0x1f` (`FUN_142676130` and the twins): stage
/// byte `+0x08`, start `+0x0c`, count `+0x10`, the 0x20-byte descriptor
/// array `+0x18`.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct StageBind {
    pub kind: BindKind,
    pub stage: Stage,
    pub start: u32,
    pub descriptors: Vec<BindDescriptor>,
}

/// Which of the three stage-bind families a record belongs to.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum BindKind {
    ConstantBuffers,
    ShaderResources,
    UnorderedAccessViews,
}

/// `0x1c` (`0x14266f2a6`).
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct SamplerBind {
    pub stage_index: u8,
    pub start: u32,
    pub samplers: Vec<Handle>,
}

/// `0x20` (`0x14266f5a6`), and its tracked twin `0x21`
/// (`chunk_1818.txt:4763-4780`): the `CreateRootSignature` bind-row writer
/// emits `0x20 | ((device+0x390 >> 0x1d) & 1)` — the
/// `mapNoOverwriteOnDynamicConstantBuffer` feature bit picks `0x21`, whose
/// handler does `SyncBufferForUsage` plus the `PTR_LAB_143496c30` stage
/// call. Same decode shape.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct ConstantUpload {
    pub stage: u8,
    pub start: u32,
    pub key: u64,
    pub size: u32,
}

/// `0x22` (`0x14266f71a`).
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct IndexBuffer {
    pub buffer: Handle,
    pub offset: u32,
    pub format: u32,
    pub tracked: u8,
}

/// `0x23` (`0x14266f7dd`).
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct VertexBuffers {
    pub start: u32,
    pub buffers: Vec<Handle>,
    pub strides: Vec<u32>,
    pub offsets: Vec<u32>,
}

/// `0x25`.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Draw {
    pub vertex_count: u32,
    pub instance_count: u32,
    pub start_vertex: u32,
    pub start_instance: u32,
}

/// `0x26`.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct DrawIndexed {
    pub index_count: u32,
    pub instance_count: u32,
    pub start_index: u32,
    pub base_vertex: i32,
    pub start_instance: u32,
}

/// `0x27`/`0x28` (`0x142670320`, `0x142670409`).
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct DynamicAllocPair {
    pub a: Handle,
    pub w0: u32,
    pub w1: u32,
    pub b: Handle,
    pub state_id: u32,
}

/// `0x29`: six `f32` at `+0x08`.
#[derive(Clone, Copy, Debug, PartialEq)]
pub struct Viewport {
    pub x: f32,
    pub y: f32,
    pub width: f32,
    pub height: f32,
    pub min_depth: f32,
    pub max_depth: f32,
}

/// `0x2a`: left, top, right, bottom at `+0x08`.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct ScissorRect {
    pub left: i32,
    pub top: i32,
    pub right: i32,
    pub bottom: i32,
}

/// `0x31`.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct DispatchIndirect {
    pub buffer: Handle,
    pub offset: u32,
}

/// `0x36`/`0x37`: the query set at `+0x08`, the slot byte at `+0x10`, the
/// sub index at `+0x14`.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct QuerySlot {
    pub set: Handle,
    pub slot: u8,
    pub sub: u32,
}

/// `0x38` (`0x142670af9`): the 0x28-byte result row appended to the list
/// at `this+0x88`, whose sub-vector then prepends `n` last-begun queries
/// `[Q+0x40][first_sub..]` (`FUN_142388210`).
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct QueryRow {
    /// `+0x08`: the query set the row's queries come from.
    pub set: Handle,
    /// Row `+0x00` = the writer's `w0 | w1 << 32` (record `+0x10`).
    pub word_00: u64,
    /// Record `+0x18` low: the first sub index of `[Q+0x40]` the prepend
    /// copies from.
    pub first_sub: u32,
    /// Record `+0x1c` high: `n`, the number of queries prepended.
    pub count: u32,
    /// Row `+0x08` = the writer's `w2` (record `+0x20`).
    pub word_08: u32,
}

/// `0x39`/`0x3a`.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct DisjointQuery {
    pub set: Handle,
    pub index: u32,
}

/// `0x3b`: the 0x20-byte marker row.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct QueryMarkerRow {
    pub word_00: u64,
    pub word_08: u64,
    pub word_10: u32,
    pub word_14: u32,
    pub word_18: u32,
}

/// One parsed record handed to the sink.
#[derive(Clone, Debug, PartialEq)]
pub enum Payload {
    BufferCopy(BufferCopy),
    TextureRegionCopy(TextureRegionCopy),
    UpdateSubresource(UpdateSubresource),
    TextureReadback(std::boxed::Box<UpdateSubresource>),
    CopyResource(ResourcePair),
    CopyResourceObjects(ResourcePair),
    ClearRenderTargetView(ClearRenderTargetView),
    ClearDepthStencilView(ClearDepthStencilView),
    ClearUnorderedAccessViewFloat(ClearUnorderedAccessView),
    ClearUnorderedAccessViewUint(ClearUnorderedAccessView),
    ResolveSubresource(ResolveSubresource),
    RenderTargetSet(RenderTargetSet),
    GraphicsReset(ObjectRecord),
    RenderStateApply(ObjectRecord),
    ConstantBuffers(StageBind),
    ShaderResources(StageBind),
    UnorderedAccessViews(StageBind),
    Samplers(SamplerBind),
    ConstantUpload(ConstantUpload),
    IndexBuffer(IndexBuffer),
    VertexBuffers(VertexBuffers),
    Draw(Draw),
    DrawIndexed(DrawIndexed),
    DynamicAllocPair(DynamicAllocPair),
    Viewport(Viewport),
    ScissorRect(ScissorRect),
    StencilRef(u8),
    BlendFactor([f32; 4]),
    ComputeReset(ObjectRecord),
    ComputeShader(ObjectRecord),
    Dispatch([u32; 3]),
    DispatchIndirect(DispatchIndirect),
    GenerateMips(ObjectRecord),
    BeginEvent(Handle),
    SetMarker(Handle),
    QueryBegin(QuerySlot),
    QueryEnd(QuerySlot),
    QueryRowAppend(QueryRow),
    QueryBeginDisjoint(DisjointQuery),
    QueryEndDisjoint(DisjointQuery),
    QueryMarkerRow(QueryMarkerRow),
}

/// A record the walk yields: its opcode and its parsed payload (`None` for
/// the records without one and the open handlers).
#[derive(Clone, Debug, PartialEq)]
pub struct Record {
    pub opcode: Opcode,
    pub payload: Option<Payload>,
}

// ---------------------------------------------------------------------------
// The sink
// ---------------------------------------------------------------------------

/// An unresolved pm-internal call inside an executed handler.
#[derive(Clone, Copy, Debug, PartialEq)]
pub enum OpenCall {
    /// `0x0f` step 9: `[device+0xa0]->vtbl[0x48](obj, kind, [sc+0x68],
    /// [sc+0x6c])` at `0x14266e91f`.
    PmBlend { kind: u8, arg_68: f32, arg_6c: f32 },
    /// `0x22`/`0x23`: the dirty-cache note `FUN_1426608a0(&cache, ctx,
    /// &{buf, fmix64(buf)}, ...)` after the IA bind.
    DirtyCacheNote { buffer: Handle },
    /// `0x27`/`0x28`: `[this+0x38]->vtbl[+0x50 | +0x58](obj, ctx, a, w0,
    /// w1, b, state_id)` after the per-draw flush.
    PmCacheMethod {
        opcode: Opcode,
        a: Handle,
        w0: u32,
        w1: u32,
        b: Handle,
        state_id: u32,
    },
    /// `0x04`: the staging texture create `FUN_142669b10` (body not read);
    /// the readback is skipped. Also reported when a block-compressed
    /// copy's extent rounding (`FUN_14265b2c0`/`FUN_141f122f0`) is unread.
    StagingTextureCreate,
    /// `SyncBufferForUsage` returned null: the handler skips the record
    /// (`0x142670c30`).
    SyncFailed { resource: Handle, usage: u32 },
}

/// The sink the executor calls. Every method mirrors one read client call;
/// the executor never calls an operation method for an [`Handler::Open`]
/// opcode.
pub trait Sink {
    /// The end record `0x00`: the 14-helper unbind pass.
    fn end(&mut self) -> Result<(), Error>;
    /// `0x1d`: the table entry is the replay loop head.
    fn no_op(&mut self) -> Result<(), Error> {
        Ok(())
    }
    /// An opcode above `0x3f`: the client logs and continues.
    fn missing_opcode(&mut self, opcode: u32) -> Result<(), Error>;
    /// A read handler whose target is not in the image.
    fn open(&mut self, opcode: Opcode, reason: &'static str) -> Result<(), Error>;
    /// An unresolved pm-internal call inside an executed handler.
    fn open_call(&mut self, call: OpenCall) -> Result<(), Error>;

    fn buffer_copy(&mut self, record: BufferCopy) -> Result<(), Error>;
    fn texture_region_copy(&mut self, record: TextureRegionCopy) -> Result<(), Error>;
    fn update_subresource(&mut self, record: UpdateSubresource) -> Result<(), Error>;
    fn texture_readback(&mut self, record: UpdateSubresource) -> Result<(), Error>;
    fn copy_resource(&mut self, record: ResourcePair) -> Result<(), Error>;
    fn copy_resource_objects(&mut self, record: ResourcePair) -> Result<(), Error>;
    fn clear_render_target_view(&mut self, record: ClearRenderTargetView) -> Result<(), Error>;
    fn clear_depth_stencil_view(&mut self, record: ClearDepthStencilView) -> Result<(), Error>;
    fn clear_unordered_access_view_float(
        &mut self,
        record: ClearUnorderedAccessView,
    ) -> Result<(), Error>;
    fn clear_unordered_access_view_uint(
        &mut self,
        record: ClearUnorderedAccessView,
    ) -> Result<(), Error>;
    fn resolve_subresource(&mut self, record: ResolveSubresource) -> Result<(), Error>;
    fn render_target_set(&mut self, record: RenderTargetSet) -> Result<(), Error>;
    fn render_target_apply(&mut self) -> Result<(), Error>;
    fn graphics_reset(&mut self, record: ObjectRecord) -> Result<(), Error>;
    fn render_state_apply(&mut self, record: ObjectRecord) -> Result<(), Error>;
    fn constant_buffers(&mut self, record: StageBind) -> Result<(), Error>;
    fn shader_resources(&mut self, record: StageBind) -> Result<(), Error>;
    fn unordered_access_views(&mut self, record: StageBind) -> Result<(), Error>;
    fn samplers(&mut self, record: SamplerBind) -> Result<(), Error>;
    fn constant_upload(&mut self, record: ConstantUpload) -> Result<(), Error>;
    fn index_buffer(&mut self, record: IndexBuffer) -> Result<(), Error>;
    fn vertex_buffers(&mut self, record: VertexBuffers) -> Result<(), Error>;
    fn draw(&mut self, record: Draw) -> Result<(), Error>;
    fn draw_indexed(&mut self, record: DrawIndexed) -> Result<(), Error>;
    fn dynamic_alloc_pair(&mut self, opcode: Opcode, record: DynamicAllocPair)
        -> Result<(), Error>;
    fn set_viewport(&mut self, viewport: Viewport) -> Result<(), Error>;
    fn set_scissor_rect(&mut self, rect: ScissorRect) -> Result<(), Error>;
    fn set_stencil_ref(&mut self, reference: u8) -> Result<(), Error>;
    fn set_blend_factor(&mut self, factor: [f32; 4]) -> Result<(), Error>;
    fn compute_reset(&mut self, record: ObjectRecord) -> Result<(), Error>;
    fn compute_shader(&mut self, record: ObjectRecord) -> Result<(), Error>;
    fn dispatch(&mut self, counts: [u32; 3]) -> Result<(), Error>;
    fn dispatch_indirect(&mut self, record: DispatchIndirect) -> Result<(), Error>;
    fn generate_mips(&mut self, record: ObjectRecord) -> Result<(), Error>;
    fn begin_event(&mut self, name: Handle) -> Result<(), Error>;
    fn end_event(&mut self) -> Result<(), Error>;
    fn set_marker(&mut self, name: Handle) -> Result<(), Error>;
    fn query_begin(&mut self, record: QuerySlot) -> Result<(), Error>;
    fn query_end(&mut self, record: QuerySlot) -> Result<(), Error>;
    fn query_row_append(&mut self, record: QueryRow) -> Result<(), Error>;
    fn query_begin_disjoint(&mut self, record: DisjointQuery) -> Result<(), Error>;
    fn query_end_disjoint(&mut self, record: DisjointQuery) -> Result<(), Error>;
    fn query_marker_row(&mut self, record: QueryMarkerRow) -> Result<(), Error>;
}

/// One replayed frame's counts.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub struct Summary {
    /// Records walked, including the end record.
    pub records: usize,
    /// Records whose handler executed.
    pub implemented: usize,
    /// Open handlers.
    pub open: usize,
    /// Opcodes above `0x3f`.
    pub missing: usize,
    /// Whether the end record was reached.
    pub ended: bool,
}

/// A replay error: the stream's safety checks and unresolved handles. The
/// client trusts the record size and the pointers; this executor does not.
#[derive(Clone, Debug, PartialEq, Eq)]
pub enum Error {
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
    /// A payload field lies outside its record.
    FieldOutOfRange {
        opcode: Opcode,
        field_offset: usize,
        width: usize,
        record_size: usize,
    },
    /// A side-array handle is not in the side table or too short.
    SideArrayOutOfRange { handle: Handle, needed: usize },
    /// A handle is not in the resource table.
    UnresolvedHandle { opcode: Opcode, handle: Handle },
    /// `0x0c` names more render targets than its array holds.
    TargetCountOutOfRange { count: u32, available: usize },
    /// `0x0d` without a pending `0x0c`.
    NoPendingTargets,
    /// A stage byte the client's tables do not address.
    UnknownStage { opcode: Opcode, stage: u8 },
    /// A sink-reported failure.
    Sink(String),
}

impl fmt::Display for Error {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        match self {
            Self::InvalidRecordSize { segment, offset, size } => write!(
                f,
                "record at segment {segment} offset 0x{offset:x} has size 0x{size:x}, below the 8-byte prefix"
            ),
            Self::TruncatedRecord { segment, offset, size, used } => write!(
                f,
                "record at segment {segment} offset 0x{offset:x} declares 0x{size:x} bytes, \
                 only 0x{used:x} used"
            ),
            Self::FieldOutOfRange { opcode, field_offset, width, record_size } => write!(
                f,
                "opcode 0x{:02x} ({}) field at 0x{field_offset:x} (+0x{width:x}) is outside the \
                 0x{record_size:x}-byte record",
                opcode.as_u32(),
                opcode.name()
            ),
            Self::SideArrayOutOfRange { handle, needed } => write!(
                f,
                "side array 0x{handle:016x} is absent or shorter than 0x{needed:x} bytes"
            ),
            Self::UnresolvedHandle { opcode, handle } => write!(
                f,
                "opcode 0x{:02x} ({}) handle 0x{handle:016x} is not in the resource table",
                opcode.as_u32(),
                opcode.name()
            ),
            Self::TargetCountOutOfRange { count, available } => write!(
                f,
                "0x0c target count {count} exceeds the {available}-entry array"
            ),
            Self::NoPendingTargets => f.write_str("0x0d has no pending 0x0c target set"),
            Self::UnknownStage { opcode, stage } => write!(
                f,
                "opcode 0x{:02x} ({}) carries stage byte {stage}, which the tables do not address",
                opcode.as_u32(),
                opcode.name()
            ),
            Self::Sink(message) => write!(f, "{message}"),
        }
    }
}

impl std::error::Error for Error {}

// ---------------------------------------------------------------------------
// The walk
// ---------------------------------------------------------------------------

/// Parse every record of `stream` in replay order.
pub fn records(
    stream: &crate::stream::CommandStream,
    sides: &crate::pm::SideArrays,
) -> Result<Vec<Record>, Error> {
    let mut out = Vec::new();
    for reference in stream.records() {
        let reference = reference.map_err(stream_error)?;
        let bytes = reference.bytes(stream);
        let Some(opcode) = Opcode::from_u32(reference.opcode) else {
            // The client logs `D3D11: missing op code: %u` and the walk
            // continues over the fixed-stride record ring.
            eprintln!("D3D11: missing op code: {}", reference.opcode);
            continue;
        };
        let payload = match opcode.handler() {
            Handler::Open(_) => None,
            Handler::Implemented => parse(opcode, bytes, sides)?,
        };
        out.push(Record { opcode, payload });
        if opcode == Opcode::End {
            break;
        }
    }
    Ok(out)
}

/// Map the stream's record-safety error to the replay error of the same
/// shape (the iterator has performed the check before yielding).
fn stream_error(error: crate::stream::RecordsError) -> Error {
    match error {
        crate::stream::RecordsError::InvalidRecordSize {
            segment,
            offset,
            size,
        } => Error::InvalidRecordSize {
            segment,
            offset,
            size,
        },
        crate::stream::RecordsError::TruncatedRecord {
            segment,
            offset,
            size,
            used,
        } => Error::TruncatedRecord {
            segment,
            offset,
            size,
            used,
        },
    }
}

fn field(bytes: &[u8], opcode: Opcode, at: usize, width: usize) -> Result<&[u8], Error> {
    bytes.get(at..at + width).ok_or(Error::FieldOutOfRange {
        opcode,
        field_offset: at,
        width,
        record_size: bytes.len(),
    })
}

fn u32_at(bytes: &[u8], opcode: Opcode, at: usize) -> Result<u32, Error> {
    Ok(u32::from_le_bytes(
        field(bytes, opcode, at, 4)?.try_into().expect("four bytes"),
    ))
}

fn i32_at(bytes: &[u8], opcode: Opcode, at: usize) -> Result<i32, Error> {
    Ok(i32::from_le_bytes(
        field(bytes, opcode, at, 4)?.try_into().expect("four bytes"),
    ))
}

fn u64_at(bytes: &[u8], opcode: Opcode, at: usize) -> Result<u64, Error> {
    Ok(u64::from_le_bytes(
        field(bytes, opcode, at, 8)?
            .try_into()
            .expect("eight bytes"),
    ))
}

fn f32_at(bytes: &[u8], opcode: Opcode, at: usize) -> Result<f32, Error> {
    Ok(f32::from_bits(u32_at(bytes, opcode, at)?))
}

fn f32x4_at(bytes: &[u8], opcode: Opcode, at: usize) -> Result<[f32; 4], Error> {
    Ok([
        f32_at(bytes, opcode, at)?,
        f32_at(bytes, opcode, at + 4)?,
        f32_at(bytes, opcode, at + 8)?,
        f32_at(bytes, opcode, at + 12)?,
    ])
}

fn u32x4_at(bytes: &[u8], opcode: Opcode, at: usize) -> Result<[u32; 4], Error> {
    Ok([
        u32_at(bytes, opcode, at)?,
        u32_at(bytes, opcode, at + 4)?,
        u32_at(bytes, opcode, at + 8)?,
        u32_at(bytes, opcode, at + 12)?,
    ])
}

fn object(bytes: &[u8], opcode: Opcode) -> Result<Payload, Error> {
    Ok(Payload::from_object(opcode, u64_at(bytes, opcode, 0x08)?))
}

impl Payload {
    fn from_object(opcode: Opcode, object: Handle) -> Payload {
        let record = ObjectRecord { object };
        match opcode {
            Opcode::GraphicsReset => Payload::GraphicsReset(record),
            Opcode::ComputeReset => Payload::ComputeReset(record),
            Opcode::RenderStateApply => Payload::RenderStateApply(record),
            Opcode::ComputeShader => Payload::ComputeShader(record),
            Opcode::GenerateMips => Payload::GenerateMips(record),
            Opcode::BeginEvent => Payload::BeginEvent(object),
            Opcode::SetMarker => Payload::SetMarker(object),
            _ => unreachable!("{opcode:?} carries no object"),
        }
    }
}

fn side_array<T>(
    sides: &crate::pm::SideArrays,
    handle: Handle,
    count: usize,
    each: impl Fn(&[u8]) -> Option<T>,
) -> Result<Vec<T>, Error> {
    let Some(bytes) = sides.get(handle) else {
        return Err(Error::SideArrayOutOfRange { handle, needed: 0 });
    };
    // The count comes off the stream: the client trusts its own memory, the
    // port replays a file, so cap it by the array's bytes before allocating.
    let needed = count * crate::pm::BindDescriptor::SIZE;
    if needed > bytes.len() {
        return Err(Error::SideArrayOutOfRange { handle, needed });
    }
    let mut out = Vec::with_capacity(count);
    for index in 0..count {
        let at = index * crate::pm::BindDescriptor::SIZE;
        let Some(item) = bytes.get(at..).and_then(&each) else {
            return Err(Error::SideArrayOutOfRange {
                handle,
                needed: at + crate::pm::BindDescriptor::SIZE,
            });
        };
        out.push(item);
    }
    Ok(out)
}

fn side_qwords(
    sides: &crate::pm::SideArrays,
    handle: Handle,
    count: usize,
) -> Result<Vec<Handle>, Error> {
    sides
        .qwords(handle, count)
        .ok_or(Error::SideArrayOutOfRange {
            handle,
            needed: count * 8,
        })
}

fn side_dwords(
    sides: &crate::pm::SideArrays,
    handle: Handle,
    count: usize,
) -> Result<Vec<u32>, Error> {
    sides
        .dwords(handle, count)
        .ok_or(Error::SideArrayOutOfRange {
            handle,
            needed: count * 4,
        })
}

fn stage(bytes: &[u8], opcode: Opcode) -> Result<Stage, Error> {
    let stage = field(bytes, opcode, 0x08, 1)?[0];
    match stage {
        0 => Ok(Stage::Vs),
        1 => Ok(Stage::Hs),
        2 => Ok(Stage::Ds),
        3 => Ok(Stage::Gs),
        6 => Ok(Stage::Ps),
        7 => Ok(Stage::Cs),
        other => Err(Error::UnknownStage {
            opcode,
            stage: other,
        }),
    }
}

fn stage_bind(
    bytes: &[u8],
    opcode: Opcode,
    sides: &crate::pm::SideArrays,
) -> Result<Payload, Error> {
    let stage = stage(bytes, opcode)?;
    let start = u32_at(bytes, opcode, 0x0c)?;
    let count = u32_at(bytes, opcode, 0x10)?;
    let array = u64_at(bytes, opcode, 0x18)?;
    let descriptors = side_array(sides, array, count as usize, BindDescriptor::from_bytes)?;
    let kind = if opcode.is_constant_buffers() {
        BindKind::ConstantBuffers
    } else if opcode.is_shader_resources() {
        BindKind::ShaderResources
    } else if matches!(
        opcode,
        Opcode::UnorderedAccessViewsOm | Opcode::UnorderedAccessViewsCs
    ) {
        BindKind::UnorderedAccessViews
    } else {
        unreachable!("{opcode:?} is not a stage bind")
    };
    let bind = StageBind {
        kind,
        stage,
        start,
        descriptors,
    };
    Ok(match kind {
        BindKind::ConstantBuffers => Payload::ConstantBuffers(bind),
        BindKind::ShaderResources => Payload::ShaderResources(bind),
        BindKind::UnorderedAccessViews => Payload::UnorderedAccessViews(bind),
    })
}

/// Parse one record's payload.
pub fn parse(
    opcode: Opcode,
    bytes: &[u8],
    sides: &crate::pm::SideArrays,
) -> Result<Option<Payload>, Error> {
    let payload = match opcode {
        Opcode::End | Opcode::NoOp | Opcode::RenderTargetApply | Opcode::EndEvent => {
            return Ok(None)
        }
        Opcode::BufferCopy => Payload::BufferCopy(BufferCopy {
            source: u64_at(bytes, opcode, 0x08)?,
            destination: u64_at(bytes, opcode, 0x10)?,
            offset: u32_at(bytes, opcode, 0x18)?,
            x: u32_at(bytes, opcode, 0x1c)?,
            size: u64_at(bytes, opcode, 0x20)?,
        }),
        Opcode::TextureRegionCopy => Payload::TextureRegionCopy(TextureRegionCopy {
            source: u64_at(bytes, opcode, 0x08)?,
            destination: u64_at(bytes, opcode, 0x10)?,
            source_array: u32_at(bytes, opcode, 0x18)?,
            source_mip: u32_at(bytes, opcode, 0x1c)?,
            left: u32_at(bytes, opcode, 0x20)?,
            top: u32_at(bytes, opcode, 0x24)?,
            front: u32_at(bytes, opcode, 0x28)?,
            destination_array: u32_at(bytes, opcode, 0x2c)?,
            destination_mip: u32_at(bytes, opcode, 0x30)?,
            x: u32_at(bytes, opcode, 0x34)?,
            y: u32_at(bytes, opcode, 0x38)?,
            z: u32_at(bytes, opcode, 0x3c)?,
            width: u32_at(bytes, opcode, 0x40)?,
            height: u32_at(bytes, opcode, 0x44)?,
        }),
        Opcode::UpdateSubresource | Opcode::TextureReadback => {
            let record = UpdateSubresource {
                data: u64_at(bytes, opcode, 0x08)?,
                destination: u64_at(bytes, opcode, 0x10)?,
                offset: u32_at(bytes, opcode, 0x18)?,
                row_pitch: u32_at(bytes, opcode, 0x1c)?,
                array: u32_at(bytes, opcode, 0x20)?,
                mip: u32_at(bytes, opcode, 0x24)?,
                left: u32_at(bytes, opcode, 0x28)?,
                top: u32_at(bytes, opcode, 0x2c)?,
                width: u32_at(bytes, opcode, 0x30)?,
                height: u32_at(bytes, opcode, 0x34)?,
                depth: u32_at(bytes, opcode, 0x38)?,
            };
            if opcode == Opcode::UpdateSubresource {
                Payload::UpdateSubresource(record)
            } else {
                Payload::TextureReadback(Box::new(record))
            }
        }
        Opcode::CopyResource | Opcode::CopyResourceObjects => {
            let pair = ResourcePair {
                source: u64_at(bytes, opcode, 0x08)?,
                destination: u64_at(bytes, opcode, 0x10)?,
            };
            if opcode == Opcode::CopyResource {
                Payload::CopyResource(pair)
            } else {
                Payload::CopyResourceObjects(pair)
            }
        }
        Opcode::ClearRenderTargetView => Payload::ClearRenderTargetView(ClearRenderTargetView {
            view: u64_at(bytes, opcode, 0x08)?,
            colour: f32x4_at(bytes, opcode, 0x10)?,
        }),
        Opcode::ClearDepthStencilView => Payload::ClearDepthStencilView(ClearDepthStencilView {
            view: u64_at(bytes, opcode, 0x08)?,
            flags: u32_at(bytes, opcode, 0x10)?,
            depth: f32_at(bytes, opcode, 0x14)?,
            stencil: field(bytes, opcode, 0x18, 1)?[0],
        }),
        Opcode::ClearUnorderedAccessViewFloat | Opcode::ClearUnorderedAccessViewUint => {
            let record = ClearUnorderedAccessView {
                view: u64_at(bytes, opcode, 0x08)?,
                values: u32x4_at(bytes, opcode, 0x10)?,
                resource: u64_at(bytes, opcode, 0x20)?,
            };
            if opcode == Opcode::ClearUnorderedAccessViewFloat {
                Payload::ClearUnorderedAccessViewFloat(record)
            } else {
                Payload::ClearUnorderedAccessViewUint(record)
            }
        }
        Opcode::ResolveSubresource => Payload::ResolveSubresource(ResolveSubresource {
            source: u64_at(bytes, opcode, 0x08)?,
            destination: u64_at(bytes, opcode, 0x10)?,
        }),
        Opcode::RenderTargetSet => Payload::RenderTargetSet(RenderTargetSet {
            count: u32_at(bytes, opcode, 0x08)?,
            render_targets: u64_at(bytes, opcode, 0x10)?,
            depth_stencil: u64_at(bytes, opcode, 0x18)?,
            state_id: if bytes.len() >= 0x28 {
                u64_at(bytes, opcode, 0x20)?
            } else {
                0
            },
        }),
        Opcode::GraphicsReset
        | Opcode::RenderStateApply
        | Opcode::ComputeReset
        | Opcode::ComputeShader
        | Opcode::GenerateMips
        | Opcode::BeginEvent
        | Opcode::SetMarker => object(bytes, opcode)?,
        opcode if opcode.is_stage_bind() => stage_bind(bytes, opcode, sides)?,
        Opcode::Samplers => {
            let stage_index = field(bytes, opcode, 0x08, 1)?[0];
            let start = u32_at(bytes, opcode, 0x0c)?;
            let count = u32_at(bytes, opcode, 0x10)? as usize;
            let array = u64_at(bytes, opcode, 0x18)?;
            let samplers = side_array(sides, array, count, |entry| {
                entry
                    .get(..8)
                    .and_then(|q| <[u8; 8]>::try_from(q).ok())
                    .map(u64::from_le_bytes)
            })?;
            Payload::Samplers(SamplerBind {
                stage_index,
                start,
                samplers,
            })
        }
        Opcode::ConstantUpload | Opcode::TrackedConstantUpload => {
            Payload::ConstantUpload(ConstantUpload {
                stage: field(bytes, opcode, 0x08, 1)?[0],
                start: u32_at(bytes, opcode, 0x0c)?,
                key: u64_at(bytes, opcode, 0x10)?,
                size: u32_at(bytes, opcode, 0x1c)?,
            })
        }
        Opcode::IndexBuffer => Payload::IndexBuffer(IndexBuffer {
            buffer: u64_at(bytes, opcode, 0x08)?,
            offset: u32_at(bytes, opcode, 0x10)?,
            format: u32_at(bytes, opcode, 0x14)?,
            tracked: field(bytes, opcode, 0x18, 1)?[0],
        }),
        Opcode::VertexBuffers => {
            let count = u32_at(bytes, opcode, 0x0c)? as usize;
            let buffers = side_qwords(sides, u64_at(bytes, opcode, 0x10)?, count)?;
            let offsets = side_dwords(sides, u64_at(bytes, opcode, 0x18)?, count)?;
            let strides = side_dwords(sides, u64_at(bytes, opcode, 0x20)?, count)?;
            Payload::VertexBuffers(VertexBuffers {
                start: u32_at(bytes, opcode, 0x08)?,
                buffers,
                strides,
                offsets,
            })
        }
        Opcode::Draw => Payload::Draw(Draw {
            vertex_count: u32_at(bytes, opcode, 0x08)?,
            instance_count: u32_at(bytes, opcode, 0x0c)?,
            start_vertex: u32_at(bytes, opcode, 0x10)?,
            start_instance: u32_at(bytes, opcode, 0x14)?,
        }),
        Opcode::DrawIndexed => Payload::DrawIndexed(DrawIndexed {
            index_count: u32_at(bytes, opcode, 0x08)?,
            instance_count: u32_at(bytes, opcode, 0x0c)?,
            start_index: u32_at(bytes, opcode, 0x10)?,
            base_vertex: i32_at(bytes, opcode, 0x14)?,
            start_instance: u32_at(bytes, opcode, 0x18)?,
        }),
        // `0x27` (`FUN_14266c080`) and `0x28` (`FUN_14266c010`) share the
        // record shape; the opcode itself is kept on `Record`.
        Opcode::Op27 | Opcode::Op28 => Payload::DynamicAllocPair(DynamicAllocPair {
            a: u64_at(bytes, opcode, 0x08)?,
            w0: u32_at(bytes, opcode, 0x10)?,
            w1: u32_at(bytes, opcode, 0x14)?,
            b: u64_at(bytes, opcode, 0x18)?,
            state_id: u32_at(bytes, opcode, 0x20)?,
        }),
        Opcode::SetViewports => Payload::Viewport(Viewport {
            x: f32_at(bytes, opcode, 0x08)?,
            y: f32_at(bytes, opcode, 0x0c)?,
            width: f32_at(bytes, opcode, 0x10)?,
            height: f32_at(bytes, opcode, 0x14)?,
            min_depth: f32_at(bytes, opcode, 0x18)?,
            max_depth: f32_at(bytes, opcode, 0x1c)?,
        }),
        Opcode::SetScissorRects => Payload::ScissorRect(ScissorRect {
            left: i32_at(bytes, opcode, 0x08)?,
            top: i32_at(bytes, opcode, 0x0c)?,
            right: i32_at(bytes, opcode, 0x10)?,
            bottom: i32_at(bytes, opcode, 0x14)?,
        }),
        Opcode::StencilRef => Payload::StencilRef(field(bytes, opcode, 0x08, 1)?[0]),
        Opcode::BlendFactor => Payload::BlendFactor(f32x4_at(bytes, opcode, 0x08)?),
        Opcode::Dispatch => Payload::Dispatch([
            u32_at(bytes, opcode, 0x08)?,
            u32_at(bytes, opcode, 0x0c)?,
            u32_at(bytes, opcode, 0x10)?,
        ]),
        Opcode::DispatchIndirect => Payload::DispatchIndirect(DispatchIndirect {
            buffer: u64_at(bytes, opcode, 0x08)?,
            offset: u32_at(bytes, opcode, 0x10)?,
        }),
        Opcode::QueryBegin | Opcode::QueryEnd => {
            let record = QuerySlot {
                set: u64_at(bytes, opcode, 0x08)?,
                slot: field(bytes, opcode, 0x10, 1)?[0],
                sub: u32_at(bytes, opcode, 0x14)?,
            };
            if opcode == Opcode::QueryBegin {
                Payload::QueryBegin(record)
            } else {
                Payload::QueryEnd(record)
            }
        }
        Opcode::QueryRowAppend => Payload::QueryRowAppend(QueryRow {
            set: u64_at(bytes, opcode, 0x08)?,
            word_00: u64_at(bytes, opcode, 0x10)?,
            first_sub: u32_at(bytes, opcode, 0x18)?,
            count: u32_at(bytes, opcode, 0x1c)?,
            word_08: u32_at(bytes, opcode, 0x20)?,
        }),
        Opcode::QueryBeginDisjoint | Opcode::QueryEndDisjoint => {
            let record = DisjointQuery {
                set: u64_at(bytes, opcode, 0x08)?,
                index: u32_at(bytes, opcode, 0x10)?,
            };
            if opcode == Opcode::QueryBeginDisjoint {
                Payload::QueryBeginDisjoint(record)
            } else {
                Payload::QueryEndDisjoint(record)
            }
        }
        Opcode::QueryMarkerRow => Payload::QueryMarkerRow(QueryMarkerRow {
            word_00: u64_at(bytes, opcode, 0x08)?,
            word_08: u64_at(bytes, opcode, 0x10)?,
            word_10: u32_at(bytes, opcode, 0x18)?,
            word_14: u32_at(bytes, opcode, 0x1c)?,
            word_18: u32_at(bytes, opcode, 0x20)?,
        }),
        Opcode::Op24 | Opcode::Op2d | Opcode::Op3c | Opcode::Op3d | Opcode::Op3e | Opcode::Op3f => {
            return Ok(None)
        }
        _ => unreachable!("the stage-bind records are matched by their guard"),
    };
    Ok(Some(payload))
}

/// Replay `stream` into `sink`. The walk stops at the end record, as the
/// client's replay does.
pub fn execute<S: Sink>(
    stream: &crate::stream::CommandStream,
    sides: &crate::pm::SideArrays,
    sink: &mut S,
) -> Result<Summary, Error> {
    let mut summary = Summary::default();
    for reference in stream.records() {
        let reference = reference.map_err(stream_error)?;
        summary.records += 1;
        let Some(opcode) = Opcode::from_u32(reference.opcode) else {
            sink.missing_opcode(reference.opcode)?;
            summary.missing += 1;
            continue;
        };
        if let Handler::Open(reason) = opcode.handler() {
            sink.open(opcode, reason)?;
            summary.open += 1;
            continue;
        }
        let bytes = reference.bytes(stream);
        let payload = parse(opcode, bytes, sides)?;
        summary.implemented += 1;
        if opcode == Opcode::End {
            sink.end()?;
            summary.ended = true;
            return Ok(summary);
        }
        dispatch(opcode, payload, sink)?;
    }
    Ok(summary)
}

fn dispatch<S: Sink>(opcode: Opcode, payload: Option<Payload>, sink: &mut S) -> Result<(), Error> {
    macro_rules! take {
        ($variant:ident) => {
            match payload {
                Some(Payload::$variant(record)) => record,
                _ => unreachable!("{opcode:?} parses to {}", stringify!($variant)),
            }
        };
    }
    match opcode {
        Opcode::NoOp | Opcode::RenderTargetApply | Opcode::EndEvent => match opcode {
            Opcode::NoOp => sink.no_op(),
            Opcode::RenderTargetApply => sink.render_target_apply(),
            _ => sink.end_event(),
        },
        Opcode::BufferCopy => sink.buffer_copy(take!(BufferCopy)),
        Opcode::TextureRegionCopy => sink.texture_region_copy(take!(TextureRegionCopy)),
        Opcode::UpdateSubresource => sink.update_subresource(take!(UpdateSubresource)),
        Opcode::TextureReadback => sink.texture_readback(*take!(TextureReadback)),
        Opcode::CopyResource => sink.copy_resource(take!(CopyResource)),
        Opcode::CopyResourceObjects => sink.copy_resource_objects(take!(CopyResourceObjects)),
        Opcode::ClearRenderTargetView => {
            sink.clear_render_target_view(take!(ClearRenderTargetView))
        }
        Opcode::ClearDepthStencilView => {
            sink.clear_depth_stencil_view(take!(ClearDepthStencilView))
        }
        Opcode::ClearUnorderedAccessViewFloat => {
            sink.clear_unordered_access_view_float(take!(ClearUnorderedAccessViewFloat))
        }
        Opcode::ClearUnorderedAccessViewUint => {
            sink.clear_unordered_access_view_uint(take!(ClearUnorderedAccessViewUint))
        }
        Opcode::ResolveSubresource => sink.resolve_subresource(take!(ResolveSubresource)),
        Opcode::RenderTargetSet => sink.render_target_set(take!(RenderTargetSet)),
        Opcode::GraphicsReset => sink.graphics_reset(take!(GraphicsReset)),
        Opcode::RenderStateApply => sink.render_state_apply(take!(RenderStateApply)),
        opcode if opcode.is_constant_buffers() => sink.constant_buffers(take!(ConstantBuffers)),
        opcode if opcode.is_shader_resources() => sink.shader_resources(take!(ShaderResources)),
        Opcode::UnorderedAccessViewsOm | Opcode::UnorderedAccessViewsCs => {
            sink.unordered_access_views(take!(UnorderedAccessViews))
        }
        Opcode::Samplers => sink.samplers(take!(Samplers)),
        Opcode::ConstantUpload | Opcode::TrackedConstantUpload => {
            sink.constant_upload(take!(ConstantUpload))
        }
        Opcode::IndexBuffer => sink.index_buffer(take!(IndexBuffer)),
        Opcode::VertexBuffers => sink.vertex_buffers(take!(VertexBuffers)),
        Opcode::Draw => sink.draw(take!(Draw)),
        Opcode::DrawIndexed => sink.draw_indexed(take!(DrawIndexed)),
        Opcode::Op27 | Opcode::Op28 => sink.dynamic_alloc_pair(opcode, take!(DynamicAllocPair)),
        Opcode::SetViewports => sink.set_viewport(take!(Viewport)),
        Opcode::SetScissorRects => sink.set_scissor_rect(take!(ScissorRect)),
        Opcode::StencilRef => sink.set_stencil_ref(take!(StencilRef)),
        Opcode::BlendFactor => sink.set_blend_factor(take!(BlendFactor)),
        Opcode::ComputeReset => sink.compute_reset(take!(ComputeReset)),
        Opcode::ComputeShader => sink.compute_shader(take!(ComputeShader)),
        Opcode::Dispatch => sink.dispatch(take!(Dispatch)),
        Opcode::DispatchIndirect => sink.dispatch_indirect(take!(DispatchIndirect)),
        Opcode::GenerateMips => sink.generate_mips(take!(GenerateMips)),
        Opcode::BeginEvent => sink.begin_event(take!(BeginEvent)),
        Opcode::SetMarker => sink.set_marker(take!(SetMarker)),
        Opcode::QueryBegin => sink.query_begin(take!(QueryBegin)),
        Opcode::QueryEnd => sink.query_end(take!(QueryEnd)),
        Opcode::QueryRowAppend => sink.query_row_append(take!(QueryRowAppend)),
        Opcode::QueryBeginDisjoint => sink.query_begin_disjoint(take!(QueryBeginDisjoint)),
        Opcode::QueryEndDisjoint => sink.query_end_disjoint(take!(QueryEndDisjoint)),
        Opcode::QueryMarkerRow => sink.query_marker_row(take!(QueryMarkerRow)),
        Opcode::End
        | Opcode::Op24
        | Opcode::Op2d
        | Opcode::Op3c
        | Opcode::Op3d
        | Opcode::Op3e
        | Opcode::Op3f => unreachable!("handled before dispatch"),
        _ => unreachable!("the stage-bind records are matched by their guard"),
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::pm::{BindDescriptor, BindRow, SideArrays};
    use crate::record::Recorder;
    use crate::stream::CommandStream;

    /// A sink that logs every call it is asked to make.
    #[derive(Default)]
    struct Log {
        calls: Vec<String>,
    }

    macro_rules! log {
        ($self:ident, $($arg:tt)*) => {{
            $self.calls.push(format!($($arg)*));
            Ok(())
        }};
    }

    impl Sink for Log {
        fn end(&mut self) -> Result<(), Error> {
            log!(self, "End")
        }
        fn missing_opcode(&mut self, opcode: u32) -> Result<(), Error> {
            log!(self, "Missing {opcode:#x}")
        }
        fn open(&mut self, opcode: Opcode, reason: &'static str) -> Result<(), Error> {
            log!(self, "Open {} {reason}", opcode.name())
        }
        fn open_call(&mut self, call: OpenCall) -> Result<(), Error> {
            log!(self, "OpenCall {call:?}")
        }
        fn buffer_copy(&mut self, record: BufferCopy) -> Result<(), Error> {
            log!(self, "BufferCopy {record:?}")
        }
        fn texture_region_copy(&mut self, record: TextureRegionCopy) -> Result<(), Error> {
            log!(self, "TextureRegionCopy {record:?}")
        }
        fn update_subresource(&mut self, record: UpdateSubresource) -> Result<(), Error> {
            log!(self, "UpdateSubresource {record:?}")
        }
        fn texture_readback(&mut self, record: UpdateSubresource) -> Result<(), Error> {
            log!(self, "TextureReadback {record:?}")
        }
        fn copy_resource(&mut self, record: ResourcePair) -> Result<(), Error> {
            log!(self, "CopyResource {record:?}")
        }
        fn copy_resource_objects(&mut self, record: ResourcePair) -> Result<(), Error> {
            log!(self, "CopyResourceObjects {record:?}")
        }
        fn clear_render_target_view(&mut self, record: ClearRenderTargetView) -> Result<(), Error> {
            log!(
                self,
                "ClearRenderTargetView {:?} {:?}",
                record.view,
                record.colour
            )
        }
        fn clear_depth_stencil_view(&mut self, record: ClearDepthStencilView) -> Result<(), Error> {
            log!(
                self,
                "ClearDepthStencilView {} {} {} {}",
                record.view,
                record.flags,
                record.depth,
                record.stencil
            )
        }
        fn clear_unordered_access_view_float(
            &mut self,
            record: ClearUnorderedAccessView,
        ) -> Result<(), Error> {
            log!(self, "ClearUAVFloat {record:?}")
        }
        fn clear_unordered_access_view_uint(
            &mut self,
            record: ClearUnorderedAccessView,
        ) -> Result<(), Error> {
            log!(self, "ClearUAVUint {record:?}")
        }
        fn resolve_subresource(&mut self, record: ResolveSubresource) -> Result<(), Error> {
            log!(self, "ResolveSubresource {record:?}")
        }
        fn render_target_set(&mut self, record: RenderTargetSet) -> Result<(), Error> {
            log!(
                self,
                "RenderTargetSet {} {:#x} {:#x}",
                record.count,
                record.render_targets,
                record.depth_stencil
            )
        }
        fn render_target_apply(&mut self) -> Result<(), Error> {
            log!(self, "RenderTargetApply")
        }
        fn graphics_reset(&mut self, record: ObjectRecord) -> Result<(), Error> {
            log!(self, "GraphicsReset {:#x}", record.object)
        }
        fn render_state_apply(&mut self, record: ObjectRecord) -> Result<(), Error> {
            log!(self, "RenderStateApply {:#x}", record.object)
        }
        fn constant_buffers(&mut self, record: StageBind) -> Result<(), Error> {
            log!(
                self,
                "ConstantBuffers {:?} {} {} {}",
                record.stage,
                record.start,
                record.descriptors.len(),
                record.descriptors[0].view
            )
        }
        fn shader_resources(&mut self, record: StageBind) -> Result<(), Error> {
            log!(
                self,
                "ShaderResources {:?} {} {} {}",
                record.stage,
                record.start,
                record.descriptors.len(),
                record.descriptors[0].view
            )
        }
        fn unordered_access_views(&mut self, record: StageBind) -> Result<(), Error> {
            log!(
                self,
                "UnorderedAccessViews {:?} {} {}",
                record.stage,
                record.start,
                record.descriptors.len()
            )
        }
        fn samplers(&mut self, record: SamplerBind) -> Result<(), Error> {
            log!(
                self,
                "Samplers {} {} {:?}",
                record.stage_index,
                record.start,
                record.samplers
            )
        }
        fn constant_upload(&mut self, record: ConstantUpload) -> Result<(), Error> {
            log!(
                self,
                "ConstantUpload {} {} {:#x} {}",
                record.stage,
                record.start,
                record.key,
                record.size
            )
        }
        fn index_buffer(&mut self, record: IndexBuffer) -> Result<(), Error> {
            log!(self, "IndexBuffer {record:?}")
        }
        fn vertex_buffers(&mut self, record: VertexBuffers) -> Result<(), Error> {
            log!(
                self,
                "VertexBuffers {} {:?} {:?} {:?}",
                record.start,
                record.buffers,
                record.strides,
                record.offsets
            )
        }
        fn draw(&mut self, record: Draw) -> Result<(), Error> {
            log!(
                self,
                "Draw {} {} {} {}",
                record.vertex_count,
                record.instance_count,
                record.start_vertex,
                record.start_instance
            )
        }
        fn draw_indexed(&mut self, record: DrawIndexed) -> Result<(), Error> {
            log!(
                self,
                "DrawIndexed {} {} {} {} {}",
                record.index_count,
                record.instance_count,
                record.start_index,
                record.base_vertex,
                record.start_instance
            )
        }
        fn dynamic_alloc_pair(
            &mut self,
            opcode: Opcode,
            record: DynamicAllocPair,
        ) -> Result<(), Error> {
            log!(self, "DynamicAllocPair {} {record:?}", opcode.name())
        }
        fn set_viewport(&mut self, viewport: Viewport) -> Result<(), Error> {
            log!(
                self,
                "Viewport {:?} {:?} {:?} {:?}",
                viewport.x,
                viewport.y,
                viewport.width,
                viewport.height
            )
        }
        fn set_scissor_rect(&mut self, rect: ScissorRect) -> Result<(), Error> {
            log!(
                self,
                "Scissor {:?} {:?} {:?} {:?}",
                rect.left,
                rect.top,
                rect.right,
                rect.bottom
            )
        }
        fn set_stencil_ref(&mut self, reference: u8) -> Result<(), Error> {
            log!(self, "StencilRef {reference}")
        }
        fn set_blend_factor(&mut self, factor: [f32; 4]) -> Result<(), Error> {
            log!(self, "BlendFactor {factor:?}")
        }
        fn compute_reset(&mut self, record: ObjectRecord) -> Result<(), Error> {
            log!(self, "ComputeReset {:#x}", record.object)
        }
        fn compute_shader(&mut self, record: ObjectRecord) -> Result<(), Error> {
            log!(self, "ComputeShader {:#x}", record.object)
        }
        fn dispatch(&mut self, counts: [u32; 3]) -> Result<(), Error> {
            log!(self, "Dispatch {counts:?}")
        }
        fn dispatch_indirect(&mut self, record: DispatchIndirect) -> Result<(), Error> {
            log!(self, "DispatchIndirect {record:?}")
        }
        fn generate_mips(&mut self, record: ObjectRecord) -> Result<(), Error> {
            log!(self, "GenerateMips {:#x}", record.object)
        }
        fn begin_event(&mut self, name: Handle) -> Result<(), Error> {
            log!(self, "BeginEvent {name:#x}")
        }
        fn end_event(&mut self) -> Result<(), Error> {
            log!(self, "EndEvent")
        }
        fn set_marker(&mut self, name: Handle) -> Result<(), Error> {
            log!(self, "SetMarker {name:#x}")
        }
        fn query_begin(&mut self, record: QuerySlot) -> Result<(), Error> {
            log!(self, "QueryBegin {record:?}")
        }
        fn query_end(&mut self, record: QuerySlot) -> Result<(), Error> {
            log!(self, "QueryEnd {record:?}")
        }
        fn query_row_append(&mut self, record: QueryRow) -> Result<(), Error> {
            log!(self, "QueryRow {record:?}")
        }
        fn query_begin_disjoint(&mut self, record: DisjointQuery) -> Result<(), Error> {
            log!(self, "QueryBeginDisjoint {record:?}")
        }
        fn query_end_disjoint(&mut self, record: DisjointQuery) -> Result<(), Error> {
            log!(self, "QueryEndDisjoint {record:?}")
        }
        fn query_marker_row(&mut self, record: QueryMarkerRow) -> Result<(), Error> {
            log!(self, "QueryMarkerRow {record:?}")
        }
    }

    fn descriptor(view: Handle, first: u32, num: u32) -> BindDescriptor {
        BindDescriptor {
            view,
            first,
            num,
            resource: 0x100,
            usage: 0,
        }
    }

    #[test]
    fn constant_upload_bind_rows_round_trip() {
        // `CreateRootSignature` (`chunk_1817.txt:4173`) writes the
        // constant-slot bind row with opcode `0x20 |
        // ((device+0x390 >> 0x1d) & 1)`: `0x20` untracked, `0x21` the
        // mapNoOverwrite tracked twin. `Recorder::bind_row` copies the
        // row's opcode into the record, so the round trip is the evidence
        // both reach the replay as constant uploads. The record's `+0x10`
        // count dword is the key the `0x20` handler reads at `+0x10`.
        let row = BindRow {
            opcode: 0x20,
            stage: 6,
            base: 0x10,
            word_0c: 0,
            word_10: 0,
        };
        let descriptors = [descriptor(0x21, 0, 4)];
        let mut stream = CommandStream::new();
        let mut side = CommandStream::new();
        let mut sides = SideArrays::new();
        {
            let mut recorder = Recorder::new(&mut stream, &mut side, &mut sides);
            recorder.bind_row(&row, 3, 1, &descriptors).expect("fits");
            let tracked = BindRow {
                opcode: 0x21,
                ..row
            };
            recorder
                .bind_row(&tracked, 3, 1, &descriptors)
                .expect("fits");
            recorder.end();
        }
        let mut log = Log::default();
        let summary = execute(&stream, &sides, &mut log).expect("the frame replays");
        assert_eq!(summary.implemented, 3);
        assert_eq!(summary.open, 0);
        assert!(summary.ended);
        assert_eq!(
            log.calls,
            [
                "ConstantUpload 6 19 0x1 0",
                "ConstantUpload 6 19 0x1 0",
                "End",
            ]
        );
    }

    #[test]
    fn a_recorded_frame_replays_to_the_same_calls() {
        let mut stream = CommandStream::new();
        let mut side = CommandStream::new();
        let mut sides = SideArrays::new();
        {
            let mut recorder = Recorder::new(&mut stream, &mut side, &mut sides);
            recorder.clear_render_target_view(0x11, [0.25, 0.5, 0.75, 1.0]);
            recorder.clear_depth_stencil_view(0x22, 3, 1.0, 0);
            recorder.set_viewports(&crate::record::Viewport {
                x: 0.0,
                y: 0.0,
                width: 1280.0,
                height: 720.0,
                min_depth: 0.0,
                max_depth: 1.0,
            });
            recorder.set_scissor_rects(&crate::record::ScissorRect {
                left: 0,
                top: 0,
                right: 1280,
                bottom: 720,
            });
            recorder.set_stencil_ref(0x7f);
            recorder.set_blend_factor([0.5, 0.5, 0.5, 1.0]);
            recorder.draw(3, 1, 0, 0);
            recorder.draw_indexed(6, 4, 2, -1, 0);
            recorder.dispatch(8, 4, 1);
            recorder.end();
        }
        let mut log = Log::default();
        let summary = execute(&stream, &sides, &mut log).expect("the frame replays");
        assert!(summary.ended);
        assert_eq!(summary.records, 10);
        assert_eq!(summary.implemented, 10);
        assert_eq!(summary.open, 0);
        assert_eq!(
            log.calls,
            [
                "ClearRenderTargetView 17 [0.25, 0.5, 0.75, 1.0]",
                "ClearDepthStencilView 34 3 1 0",
                "Viewport 0.0 0.0 1280.0 720.0",
                "Scissor 0 0 1280 720",
                "StencilRef 127",
                "BlendFactor [0.5, 0.5, 0.5, 1.0]",
                "Draw 3 1 0 0",
                "DrawIndexed 6 4 2 -1 0",
                "Dispatch [8, 4, 1]",
                "End",
            ]
        );
    }

    #[test]
    fn the_depth_clear_keeps_the_handler_field_order() {
        // `0x14266d1ed`: flags = dword +0x10, depth = f32 +0x14, stencil =
        // byte +0x18 of the record.
        let mut stream = CommandStream::new();
        let mut side = CommandStream::new();
        let mut sides = SideArrays::new();
        {
            let mut recorder = Recorder::new(&mut stream, &mut side, &mut sides);
            recorder.clear_depth_stencil_view(0x22, 3, 1.0, 0x5a);
            recorder.end();
        }
        let records = records(&stream, &sides).unwrap();
        match &records[0].payload {
            Some(Payload::ClearDepthStencilView(record)) => {
                assert_eq!(record.flags, 3);
                assert_eq!(record.depth, 1.0);
                assert_eq!(record.stencil, 0x5a);
            }
            other => panic!("unexpected payload {other:?}"),
        }
    }

    #[test]
    fn the_stage_binds_round_trip_with_their_descriptors() {
        let mut stream = CommandStream::new();
        let mut side = CommandStream::new();
        let mut sides = SideArrays::new();
        let descriptors = [descriptor(0x1000, 0, 16), descriptor(0x2000, 4, 8)];
        {
            let mut recorder = Recorder::new(&mut stream, &mut side, &mut sides);
            recorder
                .set_constant_buffers(Stage::Vs, 2, 2, &descriptors)
                .unwrap();
            recorder
                .set_shader_resources(Stage::Ps, 0, 1, &[descriptor(0x3000, 0, 0)])
                .unwrap();
            recorder
                .set_unordered_access_views(Stage::Ps, 1, 1, &[descriptor(0x4000, 0, 0)])
                .unwrap();
            recorder
                .set_unordered_access_views(Stage::Cs, 0, 1, &[descriptor(0x5000, 0, 0)])
                .unwrap();
            recorder.end();
        }
        let mut log = Log::default();
        let summary = execute(&stream, &sides, &mut log).unwrap();
        assert_eq!(summary.implemented, 5);
        assert_eq!(
            log.calls,
            [
                "ConstantBuffers Vs 2 2 4096",
                "ShaderResources Ps 0 1 12288",
                "UnorderedAccessViews Ps 1 1",
                "UnorderedAccessViews Cs 0 1",
                "End",
            ]
        );
        let records = records(&stream, &sides).unwrap();
        match &records[0].payload {
            Some(Payload::ConstantBuffers(bind)) => {
                assert_eq!(bind.kind, BindKind::ConstantBuffers);
                assert_eq!(bind.start, 2);
                assert_eq!(bind.descriptors, descriptors);
            }
            other => panic!("unexpected payload {other:?}"),
        }
    }

    #[test]
    fn the_ia_records_round_trip() {
        let mut stream = CommandStream::new();
        let mut side = CommandStream::new();
        let mut sides = SideArrays::new();
        {
            let mut recorder = Recorder::new(&mut stream, &mut side, &mut sides);
            recorder.ia_set_index_buffer(0x77, 0, 43, false);
            recorder
                .ia_set_vertex_buffers(0, 2, &[0x88, 0x99], &[0, 16], &[24, 24], &[0, 0])
                .unwrap();
            recorder.end();
        }
        let mut log = Log::default();
        execute(&stream, &sides, &mut log).unwrap();
        assert_eq!(
            log.calls,
            [
                "IndexBuffer IndexBuffer { buffer: 119, offset: 0, format: 43, tracked: 57 }",
                "VertexBuffers 0 [136, 153] [24, 24] [0, 16]",
                "End",
            ]
        );
    }

    #[test]
    fn the_pipeline_records_carry_their_sampler_rows() {
        let mut stream = CommandStream::new();
        let mut side = CommandStream::new();
        let mut sides = SideArrays::new();
        let pipeline = crate::pm::PipelineState {
            table_index: 0,
            bind_rows: Vec::new(),
            samplers: vec![
                crate::pm::SamplerEntry {
                    stage: 6,
                    start: 3,
                    sampler: 0xab,
                },
                crate::pm::SamplerEntry {
                    stage: 0,
                    start: 0,
                    sampler: 0xcd,
                },
            ],
            requeue_masks: [!0; 11],
            compute_masks: [0; 3],
        };
        {
            let mut recorder = Recorder::new(&mut stream, &mut side, &mut sides);
            recorder.set_pipeline_state(0x50, &pipeline);
            recorder.set_render_state(0x60);
            recorder.set_compute_pipeline_state(0x51, &pipeline);
            recorder.set_compute_shader(0x61);
            recorder.end();
        }
        let mut log = Log::default();
        execute(&stream, &sides, &mut log).unwrap();
        assert_eq!(
            log.calls,
            [
                "GraphicsReset 0x50",
                "Samplers 6 3 [171]",
                "Samplers 0 0 [205]",
                "RenderStateApply 0x60",
                "ComputeReset 0x51",
                "Samplers 6 3 [171]",
                "Samplers 0 0 [205]",
                "ComputeShader 0x61",
                "End",
            ]
        );
    }

    #[test]
    fn the_query_records_round_trip() {
        let mut stream = CommandStream::new();
        let mut side = CommandStream::new();
        let mut sides = SideArrays::new();
        {
            let mut recorder = Recorder::new(&mut stream, &mut side, &mut sides);
            recorder.begin_query(0x10, 1, 0);
            recorder.end_query(0x10, 1, 0);
            assert!(recorder.append_query_row(0x11, 0, 7, 9, 0x12, 11));
            assert!(recorder.begin_disjoint_query(0x10, 1, 2));
            assert!(recorder.end_disjoint_query(0x10, 1, 2));
            assert!(recorder.append_query_row(0x13, 1, 1, 2, 0x14, 3));
            recorder.end();
        }
        let mut log = Log::default();
        execute(&stream, &sides, &mut log).unwrap();
        assert_eq!(
            log.calls,
            [
                "QueryBegin QuerySlot { set: 16, slot: 1, sub: 0 }",
                "QueryEnd QuerySlot { set: 16, slot: 1, sub: 0 }",
                // `+0x18` is the writer's `q`: low = first sub, high = count.
                "QueryRow QueryRow { set: 17, word_00: 38654705671, first_sub: 18, count: 0, word_08: 11 }",
                "QueryBeginDisjoint DisjointQuery { set: 16, index: 2 }",
                "QueryEndDisjoint DisjointQuery { set: 16, index: 2 }",
                "QueryMarkerRow QueryMarkerRow { word_00: 19, word_08: 8589934593, word_10: 20, word_14: 0, word_18: 3 }",
                "End",
            ]
        );
    }

    #[test]
    fn open_handlers_are_logged_and_never_executed() {
        let mut stream = CommandStream::new();
        {
            let mut writer = stream.alloc_record::<0x20>(0x24);
            writer.u32(8, 1);
            let mut writer = stream.alloc_record::<0x10>(0x2d);
            writer.f32(8, 1.0);
            let mut writer = stream.alloc_record::<0x18>(0x3c);
            writer.u64(8, 0x10);
            writer.u8(0x10, 1);
            stream.end();
        }
        let sides = SideArrays::new();
        let mut log = Log::default();
        let summary = execute(&stream, &sides, &mut log).unwrap();
        assert_eq!(summary.open, 3);
        assert_eq!(summary.implemented, 1);
        assert_eq!(
            log.calls
                .iter()
                .filter(|call| call.starts_with("Open"))
                .count(),
            3
        );
        assert_eq!(log.calls.last().unwrap(), "End");
    }

    #[test]
    fn missing_opcodes_are_logged_and_the_walk_continues() {
        let mut stream = CommandStream::new();
        {
            stream.alloc_record::<8>(0x40);
            stream.alloc_record::<8>(0xff);
            stream.end();
        }
        let sides = SideArrays::new();
        let mut log = Log::default();
        let summary = execute(&stream, &sides, &mut log).unwrap();
        assert_eq!(summary.missing, 2);
        assert_eq!(log.calls, ["Missing 0x40", "Missing 0xff", "End"]);
    }

    #[test]
    fn the_walk_follows_the_segments_in_order() {
        let mut stream = CommandStream::new();
        let mut side = CommandStream::new();
        let mut sides = SideArrays::new();
        {
            let mut recorder = Recorder::new(&mut stream, &mut side, &mut sides);
            // 0x18 bytes each: more than one 0x1ff0-byte segment holds.
            for index in 0..600u32 {
                recorder.draw(index, 1, 0, 0);
            }
            recorder.end();
        }
        assert!(stream.segments.len() > 1, "the frame spans segments");
        let mut log = Log::default();
        let summary = execute(&stream, &sides, &mut log).unwrap();
        assert_eq!(summary.implemented, 601);
        assert_eq!(log.calls[599], "Draw 599 1 0 0");
        assert_eq!(log.calls.last().unwrap(), "End");
    }

    #[test]
    fn a_record_past_its_segment_is_an_error() {
        let mut stream = CommandStream::new();
        {
            let mut writer = stream.alloc_record::<0x18>(0x25);
            writer.u32(8, 3);
            // Pretend the segment holds fewer bytes than the record needs.
            stream.end();
        }
        let segment = stream.segments.last_mut().unwrap();
        let used = segment.used();
        segment.truncate_used(used - 12);
        let sides = SideArrays::new();
        let mut log = Log::default();
        let error = execute(&stream, &sides, &mut log).unwrap_err();
        assert!(matches!(error, Error::TruncatedRecord { .. }), "{error}");
    }

    #[test]
    fn a_record_below_the_prefix_is_an_error_and_ends_the_walk() {
        let mut stream = CommandStream::new();
        {
            let mut writer = stream.alloc_record::<8>(0x1d);
            // Corrupt the record's size below the 8-byte prefix.
            writer.u32(4, 4);
        }
        stream.end();
        let mut records = stream.records();
        assert!(matches!(
            records.next(),
            Some(Err(crate::stream::RecordsError::InvalidRecordSize {
                size: 4,
                ..
            }))
        ));
        // The walk cannot advance past a record it cannot size: the
        // iterator is poisoned.
        assert_eq!(records.next(), None);
    }

    #[test]
    fn a_side_array_count_past_its_bytes_is_an_error() {
        let mut stream = CommandStream::new();
        let mut sides = SideArrays::new();
        {
            let array = sides.insert(vec![0u8; 0x20]);
            let mut writer = stream.alloc_record::<0x20>(0x10);
            writer.u32(0x08, 0); // stage byte 0 = VS
            writer.u32(0x0c, 0); // start
            writer.u32(0x10, 2); // count: 2 * 0x20 descriptors, array holds one
            writer.u64(0x18, array);
            stream.end();
        }
        let mut log = Log::default();
        let error = execute(&stream, &sides, &mut log).unwrap_err();
        assert!(
            matches!(error, Error::SideArrayOutOfRange { .. }),
            "{error}"
        );
    }
}
