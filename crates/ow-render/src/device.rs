//! `pm_dx11::Device`'s resource creators (R1): buffers, shaders, render
//! pipelines, views, samplers and textures, plus `SyncBufferForUsage` and
//! `UploadConstants`.
//!
//! Every creator mirrors one client function and registers what it creates
//! in a [`pm::Resources`] under the [`pm::Handle`] it returns. The handle
//! stands for the pm object pointer the client hands out; `0` is the
//! client's null.
//!
//! | method | client function | address |
//! |---|---|---|
//! | [`DeviceResources::create_buffer`] | `pm_dx11::Device::CreateBuffer` | `0x142665750` |
//! | [`DeviceResources::map_buffer`] | `pm_dx11::Device::Map` (shadow path) | `0x142674220` |
//! | [`DeviceResources::sync_buffer_for_usage`] | `pm_dx11::Device::SyncBufferForUsage` | `0x1426781b0` |
//! | [`DeviceResources::upload_constants`] | `pm_dx11::CmdQueueImpl::UploadConstants` | `0x1426798c0` |
//! | [`DeviceResources::create_shader`] | `pm_dx11::Device::CreateShader` | `0x1426697a0` |
//! | [`DeviceResources::create_render_pipeline`] | `pm_dx11::Device::CreateRenderPipeline` | `0x142667be0` |
//! | [`DeviceResources::create_buffer_view`] | `pm_dx11::Device::CreateBufferView` | `0x142665ce0` |
//! | [`DeviceResources::create_render_target_view`] | `pm_dx11::Device::CreateRenderTargetView` (RTV and DSV) | `0x1426687b0` |
//! | [`DeviceResources::create_rw_buffer_view`] | `pm_dx11::Device::CreateRWBufferView` | `0x142667650` |
//! | [`DeviceResources::create_rw_texture_view`] | `pm_dx11::Device::CreateRWTextureView` | `0x1426678c0` |
//! | [`DeviceResources::create_texture_view`] | `pm_dx11::Device::CreateTextureView` | `0x14266aea0` |
//! | [`DeviceResources::create_texture`] | `pm_dx11::Device::CreateTexture` | `0x14266a6e0` |
//! | [`DeviceResources::create_sampler`] | `pm_dx11::Device::CreateSampler` | `0x142669510` |
//!
//! Every descriptor translation is a pure function with the address of each
//! table and constant it reads; the D3D11 calls are thin `unsafe` wrappers
//! over them. Vtable slots are the SDK `ID3D11Device` / `ID3D11DeviceContext`
//! order (`CreateBuffer` `+0x18`, `CreateShaderResourceView` `+0x38`,
//! `CreateRenderTargetView` `+0x48`, `CreateDepthStencilView` `+0x50`,
//! `CreateInputLayout` `+0x58`, `CreateBlendState` `+0xa0`,
//! `CreateDepthStencilState` `+0xa8`, `CreateRasterizerState` `+0xb0`,
//! `CreateSamplerState` `+0xb8`, `Map` `+0x70`, `Unmap` `+0x78`,
//! `CopySubresourceRegion` `+0x170`, `CopyResource` `+0x178`).
//!
//! **Corrections the disassembly forces on the R1 spec** (each is marked at
//! the code it concerns):
//!
//! - the format table `0x1434965d0` has `0x8a` entries; the dwords the spec
//!   read past entry `0x89` are the typeless table `0x143496800` that follows
//!   it (`CreateTexture` reads both);
//! - the texture view descriptor's `+0x08` byte is the texture *type*
//!   (sentinel `9`) and its `+0x09` byte the *format* (sentinel `0x89`), not
//!   the other way round (`0x14266880f..0x14266883c`);
//! - `FUN_1426687b0` stores its `ID3D11DepthStencilView` at view `+0x20`
//!   (`0x142668a9d`), which closes the spec's "which creator writes `+0x20`";
//! - `UploadConstants` passes the context to `SyncBufferForUsage` on the
//!   whole-buffer path (`0x142679912`) and `NULL` on the dirty-source path
//!   (`0x142679af4`); the spec has the two swapped;
//! - the `+0x170` call is `CopySubresourceRegion` in the SDK's own argument
//!   order (see [`DeviceResources::upload_constants`]);
//! - the `Map` kinds are `5 = D3D11_MAP_WRITE_NO_OVERWRITE`
//!   (`SyncBufferForUsage`) and `4 = D3D11_MAP_WRITE_DISCARD`
//!   (`UploadConstants`); the spec's names are swapped, its values are right;
//! - the raw buffer SRV's `ViewDimension` `0xb` is `D3D11_SRV_DIMENSION_BUFFEREX`
//!   (`TEXTURECUBEARRAY` is `0xa`), as the spec asked to confirm.

use std::collections::HashMap;
use std::ffi::CStr;
use std::fmt;

use windows::core::{ComInterface, Interface, PCSTR};
use windows::Win32::Foundation::BOOL;
use windows::Win32::Graphics::Direct3D::D3D_SRV_DIMENSION;
use windows::Win32::Graphics::Direct3D11::{
    ID3D11BlendState, ID3D11Buffer, ID3D11ClassLinkage, ID3D11ComputeShader,
    ID3D11DepthStencilState, ID3D11DepthStencilView, ID3D11Device, ID3D11DeviceContext,
    ID3D11DomainShader, ID3D11GeometryShader, ID3D11HullShader, ID3D11InputLayout,
    ID3D11PixelShader, ID3D11RasterizerState, ID3D11RenderTargetView, ID3D11Resource,
    ID3D11SamplerState, ID3D11ShaderResourceView, ID3D11UnorderedAccessView, ID3D11VertexShader,
    D3D11_BLEND, D3D11_BLEND_DESC, D3D11_BLEND_OP, D3D11_BOX, D3D11_BUFFEREX_SRV,
    D3D11_BUFFER_DESC, D3D11_BUFFER_SRV, D3D11_BUFFER_SRV_0, D3D11_BUFFER_SRV_1, D3D11_BUFFER_UAV,
    D3D11_COMPARISON_FUNC, D3D11_CULL_MODE, D3D11_DEPTH_STENCILOP_DESC, D3D11_DEPTH_STENCIL_DESC,
    D3D11_DEPTH_STENCIL_VIEW_DESC, D3D11_DEPTH_WRITE_MASK, D3D11_DSV_DIMENSION, D3D11_FILL_MODE,
    D3D11_FILTER, D3D11_INPUT_CLASSIFICATION, D3D11_INPUT_ELEMENT_DESC, D3D11_MAP,
    D3D11_MAPPED_SUBRESOURCE, D3D11_RASTERIZER_DESC, D3D11_RENDER_TARGET_BLEND_DESC,
    D3D11_RENDER_TARGET_VIEW_DESC, D3D11_RTV_DIMENSION, D3D11_SAMPLER_DESC,
    D3D11_SHADER_RESOURCE_VIEW_DESC, D3D11_SHADER_RESOURCE_VIEW_DESC_0, D3D11_STENCIL_OP,
    D3D11_TEX1D_ARRAY_DSV, D3D11_TEX1D_ARRAY_RTV, D3D11_TEX1D_ARRAY_SRV, D3D11_TEX1D_ARRAY_UAV,
    D3D11_TEX1D_DSV, D3D11_TEX1D_RTV, D3D11_TEX1D_SRV, D3D11_TEX1D_UAV, D3D11_TEX2DMS_ARRAY_DSV,
    D3D11_TEX2DMS_ARRAY_RTV, D3D11_TEX2DMS_ARRAY_SRV, D3D11_TEX2DMS_DSV, D3D11_TEX2DMS_RTV,
    D3D11_TEX2DMS_SRV, D3D11_TEX2D_ARRAY_DSV, D3D11_TEX2D_ARRAY_RTV, D3D11_TEX2D_ARRAY_SRV,
    D3D11_TEX2D_ARRAY_UAV, D3D11_TEX2D_DSV, D3D11_TEX2D_RTV, D3D11_TEX2D_SRV, D3D11_TEX2D_UAV,
    D3D11_TEX3D_RTV, D3D11_TEX3D_SRV, D3D11_TEX3D_UAV, D3D11_TEXCUBE_ARRAY_SRV, D3D11_TEXCUBE_SRV,
    D3D11_TEXTURE1D_DESC, D3D11_TEXTURE2D_DESC, D3D11_TEXTURE3D_DESC, D3D11_TEXTURE_ADDRESS_MODE,
    D3D11_UAV_DIMENSION, D3D11_UNORDERED_ACCESS_VIEW_DESC, D3D11_UNORDERED_ACCESS_VIEW_DESC_0,
    D3D11_USAGE,
};
use windows::Win32::Graphics::Dxgi::Common::{DXGI_FORMAT, DXGI_SAMPLE_DESC};

use crate::pm::{BufferObject, Handle, Resource, Resources, SubBuffer, TextureObject, TextureWord};

/// `fmix64` of the resource a view was made of: `GetResource` (`+0x38`),
/// the hash, then the release (`0x142668a7c..0x142668a97`).
macro_rules! view_resource_hash {
    ($view:expr) => {{
        let resource = unsafe { $view.GetResource() }
            .map_err(|e| Error::windows("ID3D11View::GetResource", e))?;
        fmix64(resource.as_raw() as u64)
    }};
}

// ---------------------------------------------------------------------------
// Tables read from the image
// ---------------------------------------------------------------------------

/// The length of the engine format tables: `0x143496800 - 0x1434965d0`.
pub const FORMAT_TABLE_LEN: usize = 0x8a;

/// The engine format byte to DXGI format table at `0x1434965d0`, `0x8a`
/// dwords indexed by the format byte. Entries `0x00..=0x3f` are the crate's
/// [`crate::request::VIEW_FORMAT_TABLE`]; `0x83..=0x87` are the depth
/// formats and `0x88` is YUY2. The dword after entry `0x89` belongs to the
/// typeless table at `0x143496800` (see [`TYPELESS_FORMAT_TABLE`]), so a
/// byte `>= 0x8a` is not a read mapping.
pub const ENGINE_FORMAT_TABLE: [u32; FORMAT_TABLE_LEN] = [
    0, 61, 0, 63, 62, 64, 65, 56, 58, 57, 59, 54, 49, 0, 51, 50, // 0x00
    52, 0, 115, 0, 85, 0, 86, 42, 43, 41, 35, 37, 36, 38, 34, 28, // 0x10
    29, 31, 30, 32, 87, 91, 24, 25, 0, 26, 67, 17, 18, 16, 11, 13, // 0x20
    12, 14, 10, 7, 8, 6, 3, 4, 2, 71, 72, 74, 75, 77, 78, 80, // 0x30
    81, 83, 84, 96, 95, 98, 99, 0, 0, 0, 0, 0, 0, 0, 0, 0, // 0x40
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, // 0x50
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, // 0x60
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, // 0x70
    0, 0, 0, 55, 40, 45, 45, 20, 103, 0, // 0x80
];

/// The typeless twins of [`ENGINE_FORMAT_TABLE`], `0x8a` dwords at
/// `0x143496800`. `CreateTexture` picks a row when the descriptor asks for
/// a typeless texture (`+0x3c != 0`) or binds a depth format as a shader
/// resource (`0x14266a8f6..0x14266a91f`).
pub const TYPELESS_FORMAT_TABLE: [u32; FORMAT_TABLE_LEN] = [
    0, 60, 0, 60, 60, 60, 0, 53, 53, 53, 53, 53, 48, 0, 48, 48, // 0x00
    48, 0, 115, 0, 85, 0, 86, 39, 39, 39, 33, 33, 33, 33, 33, 27, // 0x10
    27, 27, 27, 27, 90, 90, 23, 23, 0, 26, 67, 15, 15, 15, 9, 9, // 0x20
    9, 9, 9, 5, 5, 5, 1, 1, 1, 70, 70, 73, 73, 76, 76, 79, // 0x30
    79, 82, 82, 94, 94, 97, 97, 0, 0, 0, 0, 0, 0, 0, 0, 0, // 0x40
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, // 0x50
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, // 0x60
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, // 0x70
    0, 0, 0, 53, 39, 44, 44, 19, 0, 0, // 0x80
];

/// The low byte of each dword of the per-format flag table at
/// `0x143357d60` (the client tests `testb $0x20, 0x143357d60 + fmt * 4`).
/// Bit `0x20` marks a depth-stencil format and is set for `0x83..=0x87`
/// only.
pub const FORMAT_FLAG_TABLE: [u8; FORMAT_TABLE_LEN] = [
    0x00, 0x01, 0x81, 0x09, 0x02, 0x0a, 0x01, 0x01, 0x09, 0x02, 0x0a, 0x0c, 0x01, 0x81, 0x09, 0x02,
    0x0a, 0x01, 0x01, 0x01, 0x01, 0x01, 0x01, 0x02, 0x0a, 0x0c, 0x01, 0x09, 0x02, 0x0a, 0x0c, 0x01,
    0x81, 0x09, 0x02, 0x0a, 0x01, 0x81, 0x01, 0x02, 0x01, 0x04, 0x04, 0x02, 0x0a, 0x0c, 0x01, 0x09,
    0x02, 0x0a, 0x0c, 0x02, 0x0a, 0x0c, 0x02, 0x0a, 0x0c, 0x11, 0x91, 0x11, 0x91, 0x11, 0x91, 0x11,
    0x19, 0x11, 0x19, 0x1c, 0x14, 0x11, 0x91, 0x11, 0x19, 0x11, 0x19, 0x11, 0x91, 0x11, 0x91, 0x11,
    0x91, 0x91, 0x91, 0x91, 0x91, 0x91, 0x91, 0x91, 0x91, 0x91, 0x91, 0x91, 0x91, 0x91, 0x91, 0x11,
    0x11, 0x11, 0x11, 0x11, 0x11, 0x11, 0x11, 0x11, 0x11, 0x11, 0x11, 0x11, 0x11, 0x11, 0x11, 0x11,
    0x11, 0x11, 0x11, 0x11, 0x11, 0x11, 0x11, 0x11, 0x11, 0x11, 0x11, 0x11, 0x91, 0x11, 0x91, 0x11,
    0x11, 0x91, 0x11, 0x21, 0x2c, 0x21, 0x61, 0x6c, 0x01, 0x00,
];

/// The `D3D11_USAGE` table `0x143496a38`, indexed by the descriptor's
/// memory byte: `DYNAMIC`, `STAGING`, `DEFAULT`, `DEFAULT`.
pub const USAGE_TABLE: [D3D11_USAGE; 4] = [
    D3D11_USAGE(2),
    D3D11_USAGE(3),
    D3D11_USAGE(0),
    D3D11_USAGE(0),
];

/// The `CPUAccessFlags` table `0x143496a28`: `WRITE`, `READ | WRITE`, 0, 0.
pub const CPU_ACCESS_TABLE: [u32; 4] = [0x1_0000, 0x3_0000, 0, 0];

/// The blend factor table `0x143496aa0` (12 dwords): `ZERO`, `ONE`,
/// `SRC_COLOR`, `INV_SRC_COLOR`, `SRC_ALPHA`, `INV_SRC_ALPHA`, `DEST_COLOR`,
/// `INV_DEST_COLOR`, `DEST_ALPHA`, `INV_DEST_ALPHA`, `SRC_ALPHA_SAT`,
/// `BLEND_FACTOR`.
pub const BLEND_FACTOR_TABLE: [D3D11_BLEND; 12] = [
    D3D11_BLEND(1),
    D3D11_BLEND(2),
    D3D11_BLEND(3),
    D3D11_BLEND(4),
    D3D11_BLEND(5),
    D3D11_BLEND(6),
    D3D11_BLEND(9),
    D3D11_BLEND(10),
    D3D11_BLEND(7),
    D3D11_BLEND(8),
    D3D11_BLEND(11),
    D3D11_BLEND(14),
];

/// The blend operation table `0x143496ae8` (6 dwords): `ADD`, `SUBTRACT`,
/// `REV_SUBTRACT`, `MIN`, `MAX`, 0.
pub const BLEND_OP_TABLE: [D3D11_BLEND_OP; 6] = [
    D3D11_BLEND_OP(1),
    D3D11_BLEND_OP(2),
    D3D11_BLEND_OP(3),
    D3D11_BLEND_OP(4),
    D3D11_BLEND_OP(5),
    D3D11_BLEND_OP(0),
];

/// The cull mode table `0x143496b00` (4 dwords): `NONE`, `FRONT`, `BACK`, 0.
/// Only the table's index and stride are image-read (`chunk_1817.txt:3431`);
/// the dword values live in `.rdata`, which the flood corpus does not dump,
/// so the 1/2/3 D3D11-enum order and the trailing 0 are inference.
pub const CULL_TABLE: [D3D11_CULL_MODE; 4] = [
    D3D11_CULL_MODE(1),
    D3D11_CULL_MODE(2),
    D3D11_CULL_MODE(3),
    D3D11_CULL_MODE(0),
];

/// The primitive topology table `0x143496b10` (6 dwords): `POINTLIST`,
/// `LINELIST`, `LINESTRIP`, `TRIANGLELIST`, `TRIANGLESTRIP`, `0x21`. Index 5
/// is overridden by the control-point count (`0x20 + n`).
pub const TOPOLOGY_TABLE: [u32; 6] = [1, 2, 3, 4, 5, 0x21];

/// The stencil operation table `0x143496b28` (8 dwords): `KEEP`, `ZERO`,
/// `REPLACE`, `INCR_SAT`, `DECR_SAT`, `INVERT`, `INCR`, `DECR`.
pub const STENCIL_OP_TABLE: [D3D11_STENCIL_OP; 8] = [
    D3D11_STENCIL_OP(1),
    D3D11_STENCIL_OP(2),
    D3D11_STENCIL_OP(3),
    D3D11_STENCIL_OP(4),
    D3D11_STENCIL_OP(5),
    D3D11_STENCIL_OP(6),
    D3D11_STENCIL_OP(7),
    D3D11_STENCIL_OP(8),
];

/// The comparison function table `0x143496a78` (8 dwords): `NEVER`, `LESS`,
/// `EQUAL`, `LESS_EQUAL`, `GREATER`, `NOT_EQUAL`, `GREATER_EQUAL`, `ALWAYS`.
pub const COMPARISON_TABLE: [D3D11_COMPARISON_FUNC; 8] = [
    D3D11_COMPARISON_FUNC(1),
    D3D11_COMPARISON_FUNC(2),
    D3D11_COMPARISON_FUNC(3),
    D3D11_COMPARISON_FUNC(4),
    D3D11_COMPARISON_FUNC(5),
    D3D11_COMPARISON_FUNC(6),
    D3D11_COMPARISON_FUNC(7),
    D3D11_COMPARISON_FUNC(8),
];

/// The filter table `0x143496a48` (2 dwords) for the mip, mag and min
/// filter bytes of a sampler descriptor: point 0, linear 1.
pub const FILTER_TABLE: [u32; 2] = [0, 1];

/// The comparison filter table `0x143496a50` (4 dwords) for the sampler's
/// comparison byte.
pub const COMPARISON_FILTER_TABLE: [u32; 4] = [0, 1, 2, 3];

/// The address mode table `0x143496a60` (6 dwords): `WRAP`, `CLAMP`,
/// `MIRROR`, `MIRROR_ONCE`, `BORDER`, 0.
pub const ADDRESS_TABLE: [D3D11_TEXTURE_ADDRESS_MODE; 6] = [
    D3D11_TEXTURE_ADDRESS_MODE(1),
    D3D11_TEXTURE_ADDRESS_MODE(3),
    D3D11_TEXTURE_ADDRESS_MODE(2),
    D3D11_TEXTURE_ADDRESS_MODE(5),
    D3D11_TEXTURE_ADDRESS_MODE(4),
    D3D11_TEXTURE_ADDRESS_MODE(0),
];

/// The border colour table `0x1434965a0`: three rows of four floats
/// (transparent black, opaque black, white). A fourth index reads into the
/// format table that follows, which is not a read mapping.
pub const BORDER_COLOR_TABLE: [[f32; 4]; 3] = [
    [0.0, 0.0, 0.0, 0.0],
    [0.0, 0.0, 0.0, 1.0],
    [1.0, 1.0, 1.0, 1.0],
];

/// The semantic name an input element without a name gets: `"Attr"` at
/// `0x14349310c` (NUL-terminated).
pub const ATTR_SEMANTIC: &[u8; 5] = b"Attr\0";

/// `D3D11_PRIMITIVE_TOPOLOGY_n_CONTROL_POINT_PATCHLIST` is `0x20 + n`
/// (`0x142668633`, inferred from the SDK enum).
pub const PATCHLIST_TOPOLOGY_BASE: u32 = 0x20;

/// The `flags2` bit `CreateBuffer` sets on the large-constant-buffer path
/// (`0x1426657c9..0x1426657e0`); the shadow is then always allocated.
pub const FLAG2_LARGE_CONSTANT_BUFFER: u32 = 4;

/// The `flags2` bit that suppresses the CPU shadow of a DYNAMIC buffer
/// (`0x142665a34`).
pub const FLAG2_NO_CPU_SHADOW: u32 = 1;

/// The aligned size above which a constant buffer takes the large-buffer
/// path (`0x1426657d8`).
pub const LARGE_CONSTANT_BUFFER_BYTES: u32 = 0x1000;

/// The pm bind-mask bit that marks a constant buffer (`F & 4`).
pub const BIND_CONSTANT_BUFFER: u32 = 0x4;

/// The usage mask `SyncBufferForUsage` treats as "any row" (`0x142678237`).
pub const SYNC_ANY: u32 = 0x3fff;

/// The usage mask a fresh multi-row buffer narrows `SYNC_ANY` to
/// (`0x14267825f`): index, vertex and constant buffer.
pub const SYNC_NARROWED: u32 = 7;

/// The `D3D11_MAP` kind of `SyncBufferForUsage`'s shadow upload
/// (`0x142678444`): `D3D11_MAP_WRITE_NO_OVERWRITE`.
pub const SYNC_MAP_KIND: D3D11_MAP = D3D11_MAP(5);

/// The `D3D11_MAP` kind of `UploadConstants`' range upload (`0x142679a93`):
/// `D3D11_MAP_WRITE_DISCARD`.
pub const UPLOAD_MAP_KIND: D3D11_MAP = D3D11_MAP(4);

/// The code-object version `CreateShader` accepts (`cmp $3` at `0x1426697c9`).
pub const SHADER_CODE_VERSION: u32 = 3;

/// `D3D_FEATURE_LEVEL_10_0`, below which `CreateSampler` clamps `MaxLOD`
/// to `FLT_MAX` (`0x14266960c`, `device+0x398`).
pub const FEATURE_LEVEL_10_0: u32 = 0xa000;

/// `FLT_MAX`, the `MaxLOD` `CreateSampler` substitutes below feature level
/// 10_0 (`0x7f7fffff`, `0x142669626`).
pub const FLT_MAX_BITS: u32 = 0x7f7f_ffff;

/// The HRESULT every creator re-reads `GetDeviceRemovedReason` for
/// (`cmp $0x887a0005`, e.g. `0x1426684ee`).
pub const DEVICE_REMOVED_HRESULT: i32 = 0x887a_0005u32 as i32;

// ---------------------------------------------------------------------------
// Table lookups
// ---------------------------------------------------------------------------

/// `ENGINE_FORMAT_TABLE[byte]`, `None` past the table.
pub fn engine_format(byte: u8) -> Option<DXGI_FORMAT> {
    ENGINE_FORMAT_TABLE
        .get(byte as usize)
        .map(|value| DXGI_FORMAT(*value as i32))
}

/// `TYPELESS_FORMAT_TABLE[byte]`, `None` past the table.
pub fn typeless_format(byte: u8) -> Option<DXGI_FORMAT> {
    TYPELESS_FORMAT_TABLE
        .get(byte as usize)
        .map(|value| DXGI_FORMAT(*value as i32))
}

/// `FORMAT_FLAG_TABLE[byte]`, `None` past the table.
pub fn format_flags(byte: u8) -> Option<u8> {
    FORMAT_FLAG_TABLE.get(byte as usize).copied()
}

/// Whether the format byte is a depth-stencil format: bit `0x20` of
/// `FORMAT_FLAG_TABLE`. A byte past the table is not a depth format (the
/// client would read the next table; no shipped path produces one).
pub fn is_depth_stencil_format(byte: u8) -> bool {
    format_flags(byte).is_some_and(|flags| flags & 0x20 != 0)
}

/// The format a view of a depth texture reads through (`FUN_142653b90`,
/// `0x142653b90`): the depth formats resolve to their plane's view format,
/// selected by `plane`; every other byte is `ENGINE_FORMAT_TABLE[byte]`
/// (the resolver's default table `0x14348f500` is byte-identical to
/// `0x1434965d0`).
pub fn plane_format(byte: u8, plane: u8) -> Option<DXGI_FORMAT> {
    let value = match (byte, plane) {
        (0x83, _) => 56,             // R16_UINT
        (0x84, _) => 41,             // R32_FLOAT
        (0x85, 0) | (0x86, 0) => 46, // R24_UNORM_X8_TYPELESS
        (0x85, 1) | (0x86, 1) => 47, // X24_TYPELESS_G8_UINT
        (0x87, 0) => 21,             // R32_FLOAT_X8X24_TYPELESS
        (0x87, 1) => 22,             // X32_TYPELESS_G8X24_UINT
        (0x88, 1) => 49,             // R8G8_UNORM
        (0x88, _) => 61,             // R8_UINT
        (other, _) => return engine_format(other),
    };
    Some(DXGI_FORMAT(value))
}

// ---------------------------------------------------------------------------
// Hashes and keys
// ---------------------------------------------------------------------------

/// The 64-bit fmix the client hashes a resource pointer with
/// (`0x142668aa1..0x142668ada`, `FUN_142673600`).
pub fn fmix64(mut x: u64) -> u32 {
    x = (x ^ (x >> 33)).wrapping_mul(0xff51_afd7_ed55_8ccd);
    x = (x ^ (x >> 33)).wrapping_mul(0xc4ce_b9fe_1a85_ec53);
    x ^= x >> 33;
    (x as u32) ^ (x >> 32) as u32
}

/// The 32-bit hash `UploadConstants` indexes its per-range table with
/// (`0x142679933..0x142679959`): `id ^ (id >> 16)` through the two
/// multipliers.
pub fn constant_range_hash(id: u32) -> u32 {
    let mut h = id ^ (id >> 16);
    h = h.wrapping_mul(0x85eb_ca6b);
    h ^= h >> 13;
    h = h.wrapping_mul(0xc2b2_ae35);
    h ^ (h >> 16)
}

/// The packed view key of `FUN_142673600` (`0x142673690..0x1426736fb`):
/// bits 0..3 the base mip, 4..7 the last mip, 8..18 the first slice,
/// 19..29 the last slice, 30..31 two flag bits.
pub fn view_key(base: u32, count: u32, first: u32, array: u32, flag_0: bool, flag_1: bool) -> u32 {
    let mips = (base & 0xf) | ((base.wrapping_add(count).wrapping_sub(1) & 0xf) << 4);
    let slices =
        ((first & 0x7ff) << 8) | first.wrapping_add(array).wrapping_sub(1).wrapping_shl(19);
    let flags = (u32::from(flag_0) | u32::from(flag_1) << 1) << 30;
    (mips | slices) & 0x3fff_ffff | flags
}

/// The depth-stencil key `FUN_1426687b0` packs at view `+0x2c`
/// (`0x14266aadc..0x14266b2e`): the base mip in both mip nibbles, the
/// slices as [`view_key`], bit 30 set and bit 31 set when the format byte
/// is 0 (the spec read this bit as `(flags & 3) == 0`; the disassembly
/// compares the format byte).
pub fn depth_stencil_key(base: u32, first: u32, array: u32, format: u8) -> u32 {
    let mips = (base & 0xf) | ((base & 0xf) << 4);
    let slices =
        ((first & 0x7ff) << 8) | first.wrapping_add(array).wrapping_sub(1).wrapping_shl(19);
    let high = 0x4000_0000 | if format == 0 { 0x8000_0000 } else { 0 };
    (mips | slices) & 0x3fff_ffff | high
}

/// The buffer key `CreateBuffer` packs at `+0x1c` (`0x1426659ae..0x14266a2a`):
/// bits 0..1 the memory byte, 2..15 the 14-bit bind mask with `flags2` bit 0
/// at bit 16, 17..28 the low 12 bits of the structure stride.
pub fn buffer_key(memory: u8, bind: u32, flags2: u32, stride: u32) -> u32 {
    (u32::from(memory) & 3)
        | (((bind & 0x3fff) | ((flags2 & 1) << 14)) << 2)
        | ((stride & 0xfff) << 17)
}

// ---------------------------------------------------------------------------
// Errors
// ---------------------------------------------------------------------------

/// A creator's failure. The client logs each of these through
/// `FUN_142636320` and returns its result code; here it is a value.
#[derive(Debug)]
pub enum Error {
    /// A D3D11 call returned a failing HRESULT.
    Windows {
        call: &'static str,
        source: windows::core::Error,
    },
    /// A create call succeeded but left a null COM pointer.
    MissingObject(&'static str),
    /// `CreateBuffer`'s result `{1, 0}` (`0x14266588f`): no sub-buffer row
    /// and no large-buffer flag, i.e. the descriptor has no bind flags.
    NoBindFlags,
    /// The memory byte is past the four-entry usage tables (`0x143496a38`,
    /// `0x143496a28`).
    UnreadMemoryKind(u8),
    /// The engine format byte is past the `0x8a`-entry format tables.
    UnreadFormat(u8),
    /// The shader code object's version is not 3 (`"Invalid Shader Version: %u"`).
    InvalidShaderVersion(u32),
    /// The shader type byte is not one of 0, 1, 2, 3, 6, 7.
    InvalidShaderType(u8),
    /// The texture type byte is not one of `0..=8`.
    InvalidTextureType(u8),
    /// The buffer view kind byte is not one of 0, 1, 2.
    InvalidBufferViewKind(u8),
    /// A state-table index (blend factor, blend op, cull, topology, stencil
    /// op, comparison, sampler filter, address or border) is past its table.
    UnreadTableIndex { table: &'static str, index: usize },
    /// The handle is not a pm object this device created.
    UnknownHandle(Handle),
    /// The pipeline's input layout needs the vertex shader's bytecode, which
    /// only shader types 0 and 3 keep (`0x14266990f`).
    MissingShaderBytecode(Handle),
    /// An upload was asked of a buffer without a CPU shadow.
    MissingShadow(Handle),
    /// `pm_dx11::Device::Map` on a buffer without a CPU shadow. **open:**
    /// that path maps the D3D11 buffer directly through the context at
    /// `device+0x3a0` with a capability check on `device+0x3ec/+0x3ed`;
    /// neither that context nor the capability bytes' producers are read.
    OpenDirectMap(Handle),
    /// A render pipeline with stream-output entries. **open:** the client
    /// copies `0x18`-byte entries (`0x142667f50..0x142667f94`) and passes
    /// the array to `CreateGeometryShaderWithStreamOutput` as
    /// `pSODeclaration`, whose SDK entry is 16 bytes; which read offset is
    /// which field is not in the image.
    OpenStreamOutput,
    /// An operation that needs the immediate context (`device+0x88`) was
    /// asked of a device without one.
    NoContext(&'static str),
    /// `SyncBufferForUsage` found no row for the request and the caller
    /// needs one (`UploadConstants`' dirty-source copy).
    NoSyncRow(Handle),
}

impl Error {
    fn windows(call: &'static str, source: windows::core::Error) -> Self {
        Self::Windows { call, source }
    }

    /// The HRESULT as a signed 32-bit value, when this is a D3D11 failure.
    pub fn hresult(&self) -> Option<i32> {
        match self {
            Self::Windows { source, .. } => Some(source.code().0),
            _ => None,
        }
    }
}

impl fmt::Display for Error {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        match self {
            Self::Windows { call, source } => {
                write!(f, "{call} failed: 0x{:08x} ({source})", source.code().0)
            }
            Self::MissingObject(what) => write!(f, "{what} was null after a successful call"),
            Self::NoBindFlags => write!(f, "no bind flags and not a large constant buffer"),
            Self::UnreadMemoryKind(byte) => {
                write!(
                    f,
                    "memory byte 0x{byte:02x} is past the 4-entry usage tables"
                )
            }
            Self::UnreadFormat(byte) => {
                write!(
                    f,
                    "engine format byte 0x{byte:02x} is past the 0x8a-entry tables"
                )
            }
            Self::InvalidShaderVersion(version) => write!(f, "invalid shader version: {version}"),
            Self::InvalidShaderType(kind) => write!(f, "invalid shader type {kind}"),
            Self::InvalidTextureType(kind) => write!(f, "invalid texture type {kind}"),
            Self::InvalidBufferViewKind(kind) => write!(f, "invalid buffer view kind {kind}"),
            Self::UnreadTableIndex { table, index } => {
                write!(f, "{table} index {index} is past its table")
            }
            Self::UnknownHandle(handle) => write!(f, "pm handle 0x{handle:x} is not registered"),
            Self::MissingShaderBytecode(handle) => {
                write!(
                    f,
                    "shader 0x{handle:x} keeps no bytecode for an input layout"
                )
            }
            Self::MissingShadow(handle) => {
                write!(f, "buffer 0x{handle:x} has no CPU shadow to upload")
            }
            Self::OpenDirectMap(handle) => write!(
                f,
                "buffer 0x{handle:x} has no CPU shadow; the direct Map path is open"
            ),
            Self::OpenStreamOutput => write!(
                f,
                "stream-output pipelines are open: the 0x18-byte entry layout is not read"
            ),
            Self::NoContext(what) => write!(f, "{what} needs the immediate context"),
            Self::NoSyncRow(handle) => {
                write!(f, "SyncBufferForUsage found no row for buffer 0x{handle:x}")
            }
        }
    }
}

impl std::error::Error for Error {
    fn source(&self) -> Option<&(dyn std::error::Error + 'static)> {
        match self {
            Self::Windows { source, .. } => Some(source),
            _ => None,
        }
    }
}

// ---------------------------------------------------------------------------
// Buffers: CreateBuffer (0x142665750) and SyncBufferForUsage (0x1426781b0)
// ---------------------------------------------------------------------------

/// The 0x18-byte pm buffer descriptor `CreateBuffer` reads.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub struct BufferDescriptor {
    /// `+0x00`: 0 = DYNAMIC/upload, 1 = STAGING/readback, 2 or 3 = DEFAULT.
    pub memory: u8,
    /// `+0x04`: the pm bind mask `F`.
    pub bind: u32,
    /// `+0x08`: bit 0 = no CPU shadow for DYNAMIC, bit 1 = suppress
    /// sub-buffer creation at creation time, bit 2 = set by `CreateBuffer`
    /// on the large-buffer path.
    pub flags2: u32,
    /// `+0x0c`: the size in bytes.
    pub size: u32,
    /// `+0x10`: the structure stride (only the low dword is read).
    pub stride: u32,
}

impl BufferDescriptor {
    /// Decode the 0x18 little-endian bytes the client passes.
    pub fn from_bytes(bytes: &[u8; 0x18]) -> Self {
        let dword =
            |at: usize| u32::from_le_bytes(bytes[at..at + 4].try_into().expect("a dword slice"));
        Self {
            memory: bytes[0],
            bind: dword(4),
            flags2: dword(8),
            size: dword(0xc),
            stride: dword(0x10),
        }
    }
}

/// What `CreateBuffer` derives from a descriptor before any D3D11 call.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct BufferPlan {
    /// The sub-buffer rows, in creation order: one usage mask per row
    /// (`obj[0x38 + i * 0x10].flags`).
    pub rows: Vec<u32>,
    /// The aligned byte size every row is created with (`obj+0x20`).
    pub size: u32,
    /// The descriptor's `flags2` after the large-buffer path may have set
    /// bit 2.
    pub flags2: u32,
    /// `obj+0x1c`: memory, bind mask and stride as `SyncBufferForUsage`
    /// reads them back.
    pub key: u32,
    /// Whether a CPU shadow is allocated (`obj+0x28`).
    pub shadow: bool,
    /// Whether the creation loop runs:
    /// `(n == 1 || !(flags2 & 2)) && memory != 1 && n != 0` (`0x142665a6c`).
    pub create_now: bool,
}

/// `CreateBuffer`'s split of a descriptor into sub-buffer rows
/// (`0x1426657b9..0x1426658a3`). `large_constant_buffers` is
/// `device[+0x390] & 0x20000000` (`0x1426657c9`); its producer is **open**
/// (`Device::Init` copies the capability block it comes from), so it is an
/// input.
pub fn plan_buffer(
    desc: &BufferDescriptor,
    large_constant_buffers: bool,
) -> Result<BufferPlan, Error> {
    if desc.memory > 3 {
        return Err(Error::UnreadMemoryKind(desc.memory));
    }
    let bind = desc.bind;
    let mut flags2 = desc.flags2;
    let mut rows: Vec<u32> = Vec::with_capacity(4);
    let rest;
    let size;
    if bind & BIND_CONSTANT_BUFFER == 0 {
        rest = bind;
        size = desc.size;
    } else {
        size = desc.size.wrapping_add(0xf) & !0xf;
        if !large_constant_buffers && size > LARGE_CONSTANT_BUFFER_BYTES {
            flags2 |= FLAG2_LARGE_CONSTANT_BUFFER;
        } else {
            rows.push(BIND_CONSTANT_BUFFER);
        }
        rest = bind & !BIND_CONSTANT_BUFFER;
    }
    let mut remainder = if rest & 0x20 != 0 {
        rows.push(rest & !0x201b);
        let mut low = rest & 0x201b;
        if rest & 0x10 != 0 {
            low |= bind & 0x600;
        }
        low
    } else {
        rest
    };
    if remainder & 0x2400 == 0x2400 {
        rows.push(0x2000);
        remainder &= !0x2000;
    }
    if remainder != 0 {
        rows.push(remainder);
    }
    if rows.is_empty() && flags2 & FLAG2_LARGE_CONSTANT_BUFFER == 0 {
        return Err(Error::NoBindFlags);
    }
    Ok(BufferPlan {
        create_now: (rows.len() == 1 || flags2 & 2 == 0) && desc.memory != 1 && !rows.is_empty(),
        flags2,
        key: buffer_key(desc.memory, bind, flags2, desc.stride),
        rows,
        shadow: flags2 & FLAG2_LARGE_CONSTANT_BUFFER != 0
            || (desc.memory == 0 && flags2 & FLAG2_NO_CPU_SHADOW == 0)
            || desc.memory == 1,
        size,
    })
}

/// The `D3D11_BUFFER_DESC` of one sub-buffer row, the translation both
/// `CreateBuffer` (`0x142665b36..0x142665b8f`) and `SyncBufferForUsage`
/// (`0x1426782b5..0x14267838c`) apply: `row_flags` is the row's pm usage
/// mask, `size` the buffer's aligned byte size, `memory` the key's memory
/// kind (`key & 3`) and `stride` the key's structure stride
/// (`key >> 0x11 & 0xfff`).
pub fn buffer_desc(
    row_flags: u32,
    size: u32,
    memory: u8,
    stride: u32,
) -> Result<D3D11_BUFFER_DESC, Error> {
    let usage = USAGE_TABLE
        .get(memory as usize)
        .copied()
        .ok_or(Error::UnreadMemoryKind(memory))?;
    let cpu_access = CPU_ACCESS_TABLE
        .get(memory as usize)
        .copied()
        .ok_or(Error::UnreadMemoryKind(memory))?;
    let bit = |mask: u32| u32::from(row_flags & mask != 0);
    let indirect = bit(8);
    Ok(D3D11_BUFFER_DESC {
        ByteWidth: if indirect != 0 && size < 12 { 12 } else { size },
        Usage: usage,
        BindFlags: (bit(1) * 2)
            | bit(2)
            | (bit(4) * 4)
            | (bit(0x200) * 8)
            | (bit(0x400) * 0x80)
            | (bit(0x2000) * 0x10),
        CPUAccessFlags: cpu_access,
        MiscFlags: (indirect * 0x10) | (bit(0x10) * 0x20) | (bit(0x20) * 0x40),
        StructureByteStride: stride,
    })
}

/// The low 24 bits of a stamp word (`buffer[+0x14] & 0xffffff`).
const STAMP_MASK: u32 = 0x00ff_ffff;

/// One 0x10-byte sub-buffer row of a pm buffer object.
#[derive(Clone, Debug)]
struct BufferRow {
    /// `+0x00`: the `ID3D11Buffer`, null until created (lazily by
    /// `SyncBufferForUsage` when `CreateBuffer` skipped the row).
    native: Option<ID3D11Buffer>,
    /// `+0x08`: the pm usage mask the replay matches.
    flags: u32,
    /// `+0x0c`: the row's epoch, low 24 bits.
    stamp: u32,
}

/// The pm buffer object `CreateBuffer` allocates (`0x38 + n * 0x10` bytes),
/// the layout `SyncBufferForUsage` reads back.
#[derive(Clone, Debug)]
pub struct BufferState {
    /// `+0x10`: bit 0 the dirty bit, bits 1..7 `n << 1`, bits 8.. the write
    /// epoch `pm_dx11::Device::Map` increments.
    word_10: u32,
    /// `+0x14`: the uploaded epoch, low 24 bits.
    stamp_14: u32,
    /// `+0x18`: the frame serial of the last dirty reset (`device+0x49c`).
    frame_18: u32,
    /// `+0x1c`: memory kind, bind mask and stride, packed.
    pub key: u32,
    /// `+0x20`: the aligned byte size.
    pub size: u32,
    /// `+0x28`: the CPU shadow.
    shadow: Option<Vec<u8>>,
    rows: Vec<BufferRow>,
}

impl BufferState {
    /// `n = (word_10 >> 1) & 0x7f`.
    fn row_count(&self) -> usize {
        ((self.word_10 >> 1) & 0x7f) as usize
    }

    fn stamp(&self) -> u32 {
        self.stamp_14 & STAMP_MASK
    }

    /// The uploaded epoch (`+0x14`, low 24 bits).
    pub fn uploaded_epoch(&self) -> u32 {
        self.stamp()
    }

    /// The write epoch (`+0x10` bits 8..): `pm_dx11::Device::Map` bumps it,
    /// `SyncBufferForUsage` with a context uploads the shadow until the
    /// uploaded epoch catches up.
    pub fn write_epoch(&self) -> u32 {
        self.word_10 >> 8
    }
}

// ---------------------------------------------------------------------------
// Shaders: CreateShader (0x1426697a0)
// ---------------------------------------------------------------------------

/// The shader type byte at shader descriptor `+0x01` and the
/// `ID3D11Device` creator it selects (`0x142669ae8`).
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum ShaderKind {
    /// 0: `CreateVertexShader` `+0x60`.
    Vertex,
    /// 1: `CreateHullShader` `+0x80`.
    Hull,
    /// 2: `CreateDomainShader` `+0x88`.
    Domain,
    /// 3: `CreateGeometryShader` `+0x68`.
    Geometry,
    /// 6: `CreatePixelShader` `+0x78`.
    Pixel,
    /// 7: `CreateComputeShader` `+0x90`.
    Compute,
}

impl ShaderKind {
    pub fn from_u8(byte: u8) -> Option<Self> {
        match byte {
            0 => Some(Self::Vertex),
            1 => Some(Self::Hull),
            2 => Some(Self::Domain),
            3 => Some(Self::Geometry),
            6 => Some(Self::Pixel),
            7 => Some(Self::Compute),
            _ => None,
        }
    }

    /// Types 0 and 3 keep the bytecode pointer and length at shader object
    /// `+0x28/+0x30` (`0x14266990f`), which the pipeline's input layout and
    /// stream-output path read.
    pub fn keeps_bytecode(self) -> bool {
        matches!(self, Self::Vertex | Self::Geometry)
    }
}

/// The shader descriptor: `+0x01` the type, `+0x08` the code object.
#[derive(Clone, Copy, Debug)]
pub struct ShaderDescriptor<'a> {
    pub kind: u8,
    /// The code object's bytes from its start: `+0x00` the version,
    /// `+0x30` the bytecode length, `+0x34` the bytecode's relative offset.
    pub code: &'a [u8],
}

/// The bytecode `CreateShader` hands D3D11: `code + 0x34 + *(i32*)(code + 0x34)`
/// for `*(u32*)(code + 0x30)` bytes (`0x1426698bc..0x1426698c7`), after the
/// version check at `0x1426697c9`.
pub fn shader_bytecode(code: &[u8]) -> Result<&[u8], Error> {
    let dword = |at: usize| -> Option<u32> {
        Some(u32::from_le_bytes(
            code.get(at..at + 4)?.try_into().expect("a dword slice"),
        ))
    };
    let Some(version) = dword(0) else {
        return Err(Error::MissingObject("shader code object"));
    };
    if version != SHADER_CODE_VERSION {
        return Err(Error::InvalidShaderVersion(version));
    }
    let incomplete = || Error::MissingObject("shader code object");
    let length = dword(0x30).ok_or_else(incomplete)? as usize;
    let relative = dword(0x34).ok_or_else(incomplete)? as i32;
    let start = 0x34usize
        .checked_add_signed(relative as isize)
        .ok_or_else(incomplete)?;
    let end = start.checked_add(length).ok_or_else(incomplete)?;
    code.get(start..end)
        .ok_or_else(|| Error::MissingObject("shader bytecode"))
}

// ---------------------------------------------------------------------------
// Render pipeline: CreateRenderPipeline (0x142667be0)
// ---------------------------------------------------------------------------

/// One render target of the blend descriptor, `+0xa + 10 * i`.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub struct BlendTarget {
    pub blend_enable: u8,
    pub src_blend: u8,
    pub dest_blend: u8,
    pub blend_op: u8,
    pub src_blend_alpha: u8,
    pub dest_blend_alpha: u8,
    pub blend_op_alpha: u8,
    pub write_mask: u8,
}

/// The blend bytes of a pipeline descriptor.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub struct BlendDescriptor {
    /// `+0x08`.
    pub alpha_to_coverage: u8,
    /// `+0x09`.
    pub independent_blend: u8,
    /// `+0x0a..+0x51`.
    pub targets: [BlendTarget; 8],
}

fn table_error(table: &'static str, index: usize) -> Error {
    Error::UnreadTableIndex { table, index }
}

fn blend_factor(index: u8) -> Result<D3D11_BLEND, Error> {
    BLEND_FACTOR_TABLE
        .get(index as usize)
        .copied()
        .ok_or_else(|| table_error("blend factor 0x143496aa0", index as usize))
}

fn blend_operation(index: u8) -> Result<D3D11_BLEND_OP, Error> {
    BLEND_OP_TABLE
        .get(index as usize)
        .copied()
        .ok_or_else(|| table_error("blend op 0x143496ae8", index as usize))
}

fn comparison(index: u8) -> Result<D3D11_COMPARISON_FUNC, Error> {
    COMPARISON_TABLE
        .get(index as usize)
        .copied()
        .ok_or_else(|| table_error("comparison 0x143496a78", index as usize))
}

fn stencil_op(index: u8) -> Result<D3D11_STENCIL_OP, Error> {
    STENCIL_OP_TABLE
        .get(index as usize)
        .copied()
        .ok_or_else(|| table_error("stencil op 0x143496b28", index as usize))
}

/// `D3D11_BLEND_DESC` from the pipeline descriptor's bytes
/// (`0x14266802b..0x142668434`).
pub fn blend_desc(desc: &BlendDescriptor) -> Result<D3D11_BLEND_DESC, Error> {
    let mut targets = [D3D11_RENDER_TARGET_BLEND_DESC::default(); 8];
    for (native, target) in targets.iter_mut().zip(&desc.targets) {
        *native = D3D11_RENDER_TARGET_BLEND_DESC {
            BlendEnable: BOOL(i32::from(target.blend_enable)),
            SrcBlend: blend_factor(target.src_blend)?,
            DestBlend: blend_factor(target.dest_blend)?,
            BlendOp: blend_operation(target.blend_op)?,
            SrcBlendAlpha: blend_factor(target.src_blend_alpha)?,
            DestBlendAlpha: blend_factor(target.dest_blend_alpha)?,
            BlendOpAlpha: blend_operation(target.blend_op_alpha)?,
            RenderTargetWriteMask: target.write_mask,
        };
    }
    Ok(D3D11_BLEND_DESC {
        AlphaToCoverageEnable: BOOL(i32::from(desc.alpha_to_coverage)),
        IndependentBlendEnable: BOOL(i32::from(desc.independent_blend)),
        RenderTarget: targets,
    })
}

/// The rasterizer bytes of a pipeline descriptor.
#[derive(Clone, Copy, Debug, Default, PartialEq)]
pub struct RasterizerDescriptor {
    /// `+0x4c`: non-zero = wireframe.
    pub fill_wire: u8,
    /// `+0x4e`: the cull mode table index.
    pub cull: u8,
    /// `+0x4f`.
    pub front_counter_clockwise: u8,
    /// `+0x50`.
    pub depth_bias: i32,
    /// `+0x54`.
    pub slope_scaled_depth_bias: f32,
    /// `+0x58`.
    pub depth_bias_clamp: f32,
    /// `+0x5c`: non-zero disables depth clip.
    pub disable_depth_clip: u8,
}

/// `D3D11_RASTERIZER_DESC` from the pipeline descriptor's bytes
/// (`0x142668480..0x1426684de`): `FillMode = 3 - (fill != 0)`,
/// `CullMode = 0x143496b00[cull]`, `DepthClipEnable = (byte == 0)`,
/// `ScissorEnable = 1`, `MultisampleEnable = 0`, `AntialiasedLineEnable = 0`.
pub fn rasterizer_desc(desc: &RasterizerDescriptor) -> Result<D3D11_RASTERIZER_DESC, Error> {
    Ok(D3D11_RASTERIZER_DESC {
        FillMode: D3D11_FILL_MODE(if desc.fill_wire != 0 { 2 } else { 3 }),
        CullMode: CULL_TABLE
            .get(desc.cull as usize)
            .copied()
            .ok_or_else(|| table_error("cull 0x143496b00", desc.cull as usize))?,
        FrontCounterClockwise: BOOL(i32::from(desc.front_counter_clockwise)),
        DepthBias: desc.depth_bias,
        DepthBiasClamp: desc.depth_bias_clamp,
        SlopeScaledDepthBias: desc.slope_scaled_depth_bias,
        DepthClipEnable: BOOL(i32::from(desc.disable_depth_clip == 0)),
        ScissorEnable: BOOL(1),
        MultisampleEnable: BOOL(0),
        AntialiasedLineEnable: BOOL(0),
    })
}

/// One stencil face of the depth-stencil bytes.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub struct StencilFace {
    /// The comparison table index.
    pub func: u8,
    /// The stencil op table indices.
    pub fail: u8,
    pub depth_fail: u8,
    pub pass: u8,
}

/// The depth-stencil bytes of a pipeline descriptor.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub struct DepthStencilDescriptor {
    /// `+0x60`.
    pub depth_enable: u8,
    /// `+0x61`: non-zero = write all.
    pub depth_write: u8,
    /// `+0x62`: the comparison table index.
    pub depth_func: u8,
    /// `+0x63`: copied to the pipeline object `+0x40` (meaning **open**).
    pub byte_0x63: u8,
    /// `+0x64`.
    pub stencil_enable: u8,
    /// `+0x65`.
    pub stencil_read_mask: u8,
    /// `+0x66`.
    pub stencil_write_mask: u8,
    /// `+0x67..+0x6a`: func, fail, depth-fail, pass.
    pub front: StencilFace,
    /// `+0x6b..+0x6e`.
    pub back: StencilFace,
}

fn stencil_face(face: &StencilFace) -> Result<D3D11_DEPTH_STENCILOP_DESC, Error> {
    Ok(D3D11_DEPTH_STENCILOP_DESC {
        StencilFailOp: stencil_op(face.fail)?,
        StencilDepthFailOp: stencil_op(face.depth_fail)?,
        StencilPassOp: stencil_op(face.pass)?,
        StencilFunc: comparison(face.func)?,
    })
}

/// `D3D11_DEPTH_STENCIL_DESC` from the pipeline descriptor's bytes
/// (`0x142668527..0x1426685e6`).
pub fn depth_stencil_desc(
    desc: &DepthStencilDescriptor,
) -> Result<D3D11_DEPTH_STENCIL_DESC, Error> {
    Ok(D3D11_DEPTH_STENCIL_DESC {
        DepthEnable: BOOL(i32::from(desc.depth_enable)),
        DepthWriteMask: D3D11_DEPTH_WRITE_MASK(i32::from(desc.depth_write != 0)),
        DepthFunc: comparison(desc.depth_func)?,
        StencilEnable: BOOL(i32::from(desc.stencil_enable)),
        StencilReadMask: desc.stencil_read_mask,
        StencilWriteMask: desc.stencil_write_mask,
        FrontFace: stencil_face(&desc.front)?,
        BackFace: stencil_face(&desc.back)?,
    })
}

/// The pipeline object's `+0x58` topology (`0x142668633`): index 5 is the
/// control-point patch list `0x20 + n`, otherwise `0x143496b10[index]`.
pub fn pipeline_topology(index: u8, control_points: i32) -> Result<u32, Error> {
    if index == 5 {
        return Ok(control_points.wrapping_add(PATCHLIST_TOPOLOGY_BASE as i32) as u32);
    }
    TOPOLOGY_TABLE
        .get(index as usize)
        .copied()
        .ok_or_else(|| table_error("topology 0x143496b10", index as usize))
}

/// One 0x20-byte element record of a stream's element list.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct InputElement<'a> {
    /// `+0x00`: the semantic index when the name pointer is null.
    pub index_when_name_null: u32,
    /// `+0x04`: the engine format byte.
    pub format: u8,
    /// `+0x08`.
    pub aligned_byte_offset: u32,
    /// `+0x10`: the semantic name, null for the fixed `"Attr"`.
    pub name: Option<&'a CStr>,
    /// `+0x18`: the semantic index when the name pointer is set.
    pub index_when_name: u32,
}

/// One stream descriptor: `+0x08` points at its list object.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct InputStream<'a> {
    /// List `+0x00`.
    pub input_slot: u32,
    /// List `+0x08`.
    pub per_instance: bool,
    /// The list's elements.
    pub elements: &'a [InputElement<'a>],
}

/// The `D3D11_INPUT_ELEMENT_DESC` array `CreateRenderPipeline` builds
/// (`0x142667d00..0x142667d76`): every element of every stream, in order.
pub fn input_elements(streams: &[InputStream<'_>]) -> Result<Vec<D3D11_INPUT_ELEMENT_DESC>, Error> {
    let mut out = Vec::new();
    for stream in streams {
        let class = D3D11_INPUT_CLASSIFICATION(i32::from(stream.per_instance));
        let step = u32::from(stream.per_instance);
        for element in stream.elements {
            let (name, index) = match element.name {
                Some(name) => (PCSTR(name.as_ptr().cast::<u8>()), element.index_when_name),
                None => (PCSTR(ATTR_SEMANTIC.as_ptr()), element.index_when_name_null),
            };
            out.push(D3D11_INPUT_ELEMENT_DESC {
                SemanticName: name,
                SemanticIndex: index,
                Format: engine_format(element.format).ok_or(Error::UnreadFormat(element.format))?,
                InputSlot: stream.input_slot,
                AlignedByteOffset: element.aligned_byte_offset,
                InputSlotClass: class,
                InstanceDataStepRate: step,
            });
        }
    }
    Ok(out)
}

/// The render pipeline descriptor `CreateRenderPipeline` reads.
#[derive(Clone, Debug)]
pub struct PipelineDescriptor<'a> {
    /// `+0x08..+0x51`.
    pub blend: BlendDescriptor,
    /// `+0x4c..+0x5c`.
    pub rasterizer: RasterizerDescriptor,
    /// `+0x60..+0x6e`.
    pub depth_stencil: DepthStencilDescriptor,
    /// `+0x88`: the shader whose input signature builds the layout (a
    /// vertex shader, which keeps its bytecode).
    pub vertex_shader: Handle,
    /// `+0x88..+0xa8`: the five shader slots the pipeline object AddRefs.
    pub shaders: [Handle; 5],
    /// `+0xb0`/`+0xb8`: the stream list; empty = no input layout.
    pub streams: &'a [InputStream<'a>],
    /// `+0xc0`.
    pub topology: u8,
    /// `+0xc4`.
    pub control_points: i32,
    /// `+0xc8`: non-zero selects the stream-output path, which is **open**.
    pub stream_output_entry_count: u32,
}

/// The pipeline object `CreateRenderPipeline` returns (`0xc0` bytes), as
/// the handles of the four states it created.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct RenderPipeline {
    /// `+0x08`: absent when the descriptor had no streams.
    pub input_layout: Option<Handle>,
    /// `+0x10..+0x30`: the five shader slots.
    pub shaders: [Option<Handle>; 5],
    /// `+0x38`.
    pub depth_stencil_state: Handle,
    /// `+0x40`.
    pub byte_0x63: u8,
    /// `+0x48`.
    pub blend_state: Handle,
    /// `+0x50`.
    pub rasterizer_state: Handle,
    /// `+0x58`.
    pub topology: u32,
}

// ---------------------------------------------------------------------------
// Texture views: CreateRenderTargetView / DSV (0x1426687b0),
// CreateTextureView (0x14266aea0 + FUN_142673e40), CreateRWTextureView
// (0x1426678c0)
// ---------------------------------------------------------------------------

/// The texture view descriptor the three texture view creators read. The
/// client's byte order is `+0x08` the type and `+0x09` the format; the R1
/// spec names them the other way round, the disassembly
/// (`0x14266880f..0x14266883c`) decides.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct TextureViewDescriptor {
    /// `+0x00`: the pm texture, `0` for none.
    pub texture: Handle,
    /// `+0x08`: the texture type; [`Self::KIND_FROM_TEXTURE`] takes the
    /// texture's own (`word & 0xf`).
    pub kind: u8,
    /// `+0x09`: the engine format byte; [`Self::FORMAT_FROM_TEXTURE`] takes
    /// the texture's own (`word >> 4 & 0xff`).
    pub format: u8,
    /// `+0x0c`: the base mip.
    pub base_mip: u32,
    /// `+0x10`: the mip count; 0 = every mip from the base.
    pub mip_count: u32,
    /// `+0x14`: the first array slice.
    pub first_slice: u32,
    /// `+0x18`: the array size; 0 = every slice from the first.
    pub array_size: u32,
    /// `+0x1c`: the view flags (the depth-stencil view keeps `& 3`).
    pub flags: u32,
    /// `+0x1d`: the depth plane a shader-resource or unordered-access view
    /// of a depth format reads (`FUN_142653b90`).
    pub plane: u8,
}

impl TextureViewDescriptor {
    /// The type byte that means "the texture's own type".
    pub const KIND_FROM_TEXTURE: u8 = 9;
    /// The format byte that means "the texture's own format".
    pub const FORMAT_FROM_TEXTURE: u8 = 0x89;
}

/// A texture view descriptor after its "from the texture" sentinels and
/// zero counts are resolved.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct ResolvedTextureView {
    pub kind: u8,
    pub format: u8,
    pub base_mip: u32,
    pub mip_count: u32,
    pub first_slice: u32,
    pub array_size: u32,
    pub flags: u32,
    pub plane: u8,
}

/// `FUN_14267fcf0`: the array size a texture type has, six faces per
/// cube for types 6 and 7; a 3D texture has one layer.
pub fn texture_layers(word: &TextureWord) -> u32 {
    let layers = if word.dim == 8 { 1 } else { word.array_size() };
    if word.dim == 6 || word.dim == 7 {
        layers * 6
    } else {
        layers
    }
}

/// Resolve a texture view descriptor against its texture (`None` for a
/// null texture pointer): type and format sentinels
/// (`0x14266880f..0x14266883c`), mip count (`0x14266884a`) and array size
/// (`0x14266886c..0x1426688a3`).
pub fn resolve_texture_view(
    desc: &TextureViewDescriptor,
    texture: Option<&TextureWord>,
) -> Result<ResolvedTextureView, Error> {
    let kind = match texture {
        Some(word) if desc.kind == TextureViewDescriptor::KIND_FROM_TEXTURE => word.dim,
        _ => desc.kind,
    };
    let format = match texture {
        Some(word) if desc.format == TextureViewDescriptor::FORMAT_FROM_TEXTURE => word.format,
        _ => desc.format,
    };
    let mip_count = match texture {
        Some(word) if desc.mip_count == 0 => (word.mips_minus1 as u32)
            .wrapping_sub(desc.base_mip)
            .wrapping_add(1),
        None if desc.mip_count == 0 => 1,
        _ => desc.mip_count,
    };
    let array_size = match texture {
        Some(word) if desc.array_size == 0 => texture_layers(word).wrapping_sub(desc.first_slice),
        None if desc.array_size == 0 => 1u32.wrapping_sub(desc.first_slice),
        _ => desc.array_size,
    };
    Ok(ResolvedTextureView {
        kind,
        format,
        base_mip: desc.base_mip,
        mip_count,
        first_slice: desc.first_slice,
        array_size,
        flags: desc.flags,
        plane: desc.plane,
    })
}

// The descriptors below are zeroed first, as the client's stack slots are
// (`0x142668964..0x142668971`), and the union member is written in place so
// the bytes the member does not cover stay zero (the windows 0.52
// `D3D11_TEX3D_SRV` has no `ResourceMinLOD` field; the client leaves that
// dword at 0).

/// `D3D11_DEPTH_STENCIL_VIEW_DESC` (`0x14266898c..0x1426689e4`): the type
/// picks `TEXTURE1D` 1, `TEXTURE1DARRAY` 2, `TEXTURE2D` 3, cube types and
/// `TEXTURE2DARRAY` 4, `TEXTURE2DMS` 5, `TEXTURE2DMSARRAY` 6 (whose union
/// carries `{FirstArraySlice, ArraySize}`); `Flags = flags & 3`.
pub fn depth_stencil_view_desc(
    view: &ResolvedTextureView,
) -> Result<D3D11_DEPTH_STENCIL_VIEW_DESC, Error> {
    let mip = view.base_mip;
    let mut desc = D3D11_DEPTH_STENCIL_VIEW_DESC::default();
    desc.Format = engine_format(view.format).ok_or(Error::UnreadFormat(view.format))?;
    desc.Flags = view.flags & 3;
    desc.ViewDimension = D3D11_DSV_DIMENSION(match view.kind {
        0 => {
            desc.Anonymous.Texture1D = D3D11_TEX1D_DSV { MipSlice: mip };
            1
        }
        1 => {
            desc.Anonymous.Texture1DArray = D3D11_TEX1D_ARRAY_DSV {
                MipSlice: mip,
                FirstArraySlice: view.first_slice,
                ArraySize: view.array_size,
            };
            2
        }
        2 => {
            desc.Anonymous.Texture2D = D3D11_TEX2D_DSV { MipSlice: mip };
            3
        }
        3 | 6 | 7 => {
            desc.Anonymous.Texture2DArray = D3D11_TEX2D_ARRAY_DSV {
                MipSlice: mip,
                FirstArraySlice: view.first_slice,
                ArraySize: view.array_size,
            };
            4
        }
        4 => {
            desc.Anonymous.Texture2DMS = D3D11_TEX2DMS_DSV {
                UnusedField_NothingToDefine: 0,
            };
            5
        }
        5 => {
            desc.Anonymous.Texture2DMSArray = D3D11_TEX2DMS_ARRAY_DSV {
                FirstArraySlice: view.first_slice,
                ArraySize: view.array_size,
            };
            6
        }
        other => return Err(Error::InvalidTextureType(other)),
    });
    Ok(desc)
}

/// `D3D11_RENDER_TARGET_VIEW_DESC` (`0x142668b42..0x142668bb9`): the type
/// picks `TEXTURE1D` 2, `TEXTURE1DARRAY` 3, `TEXTURE2D` 4, cube types and
/// `TEXTURE2DARRAY` 5, `TEXTURE2DMS` 6, `TEXTURE2DMSARRAY` 7, `TEXTURE3D`
/// 8 (with `WSize = 0xffffffff`).
pub fn render_target_view_desc(
    view: &ResolvedTextureView,
) -> Result<D3D11_RENDER_TARGET_VIEW_DESC, Error> {
    let mip = view.base_mip;
    let mut desc = D3D11_RENDER_TARGET_VIEW_DESC::default();
    desc.Format = engine_format(view.format).ok_or(Error::UnreadFormat(view.format))?;
    desc.ViewDimension = D3D11_RTV_DIMENSION(match view.kind {
        0 => {
            desc.Anonymous.Texture1D = D3D11_TEX1D_RTV { MipSlice: mip };
            2
        }
        1 => {
            desc.Anonymous.Texture1DArray = D3D11_TEX1D_ARRAY_RTV {
                MipSlice: mip,
                FirstArraySlice: view.first_slice,
                ArraySize: view.array_size,
            };
            3
        }
        2 => {
            desc.Anonymous.Texture2D = D3D11_TEX2D_RTV { MipSlice: mip };
            4
        }
        3 | 6 | 7 => {
            desc.Anonymous.Texture2DArray = D3D11_TEX2D_ARRAY_RTV {
                MipSlice: mip,
                FirstArraySlice: view.first_slice,
                ArraySize: view.array_size,
            };
            5
        }
        4 => {
            desc.Anonymous.Texture2DMS = D3D11_TEX2DMS_RTV {
                UnusedField_NothingToDefine: 0,
            };
            6
        }
        5 => {
            desc.Anonymous.Texture2DMSArray = D3D11_TEX2DMS_ARRAY_RTV {
                FirstArraySlice: view.first_slice,
                ArraySize: view.array_size,
            };
            7
        }
        8 => {
            desc.Anonymous.Texture3D = D3D11_TEX3D_RTV {
                MipSlice: mip,
                FirstWSlice: view.first_slice,
                WSize: u32::MAX,
            };
            8
        }
        other => return Err(Error::InvalidTextureType(other)),
    });
    Ok(desc)
}

/// `D3D11_SHADER_RESOURCE_VIEW_DESC` of a texture (`FUN_142673e40`,
/// `0x142673e40`): the format is [`plane_format`]; the type picks
/// `TEXTURE1D` 2, `TEXTURE1DARRAY` 3, `TEXTURE2D` 4, `TEXTURE2DARRAY` 5,
/// `TEXTURE2DMS` 6, `TEXTURE2DMSARRAY` 7, `TEXTURECUBE` 9,
/// `TEXTURECUBEARRAY` 10 (`NumCubes = ArraySize / 6`) and `TEXTURE3D` 8
/// (`ResourceMinLOD` stays 0).
pub fn texture_shader_resource_view_desc(
    view: &ResolvedTextureView,
) -> Result<D3D11_SHADER_RESOURCE_VIEW_DESC, Error> {
    let mip = view.base_mip;
    let levels = view.mip_count;
    let mut desc = D3D11_SHADER_RESOURCE_VIEW_DESC::default();
    desc.Format = plane_format(view.format, view.plane).ok_or(Error::UnreadFormat(view.format))?;
    desc.ViewDimension = D3D_SRV_DIMENSION(match view.kind {
        0 => {
            desc.Anonymous.Texture1D = D3D11_TEX1D_SRV {
                MostDetailedMip: mip,
                MipLevels: levels,
            };
            2
        }
        1 => {
            desc.Anonymous.Texture1DArray = D3D11_TEX1D_ARRAY_SRV {
                MostDetailedMip: mip,
                MipLevels: levels,
                FirstArraySlice: view.first_slice,
                ArraySize: view.array_size,
            };
            3
        }
        2 => {
            desc.Anonymous.Texture2D = D3D11_TEX2D_SRV {
                MostDetailedMip: mip,
                MipLevels: levels,
            };
            4
        }
        3 => {
            desc.Anonymous.Texture2DArray = D3D11_TEX2D_ARRAY_SRV {
                MostDetailedMip: mip,
                MipLevels: levels,
                FirstArraySlice: view.first_slice,
                ArraySize: view.array_size,
            };
            5
        }
        4 => {
            desc.Anonymous.Texture2DMS = D3D11_TEX2DMS_SRV {
                UnusedField_NothingToDefine: 0,
            };
            6
        }
        5 => {
            desc.Anonymous.Texture2DMSArray = D3D11_TEX2DMS_ARRAY_SRV {
                FirstArraySlice: view.first_slice,
                ArraySize: view.array_size,
            };
            7
        }
        6 => {
            desc.Anonymous.TextureCube = D3D11_TEXCUBE_SRV {
                MostDetailedMip: mip,
                MipLevels: levels,
            };
            9
        }
        7 => {
            desc.Anonymous.TextureCubeArray = D3D11_TEXCUBE_ARRAY_SRV {
                MostDetailedMip: mip,
                MipLevels: levels,
                First2DArrayFace: view.first_slice,
                NumCubes: view.array_size / 6,
            };
            10
        }
        8 => {
            desc.Anonymous.Texture3D = D3D11_TEX3D_SRV {
                MostDetailedMip: mip,
                MipLevels: levels,
            };
            8
        }
        other => return Err(Error::InvalidTextureType(other)),
    });
    Ok(desc)
}

/// `D3D11_UNORDERED_ACCESS_VIEW_DESC` of a texture (`0x142667a4c`): the
/// format is [`plane_format`]; the type picks `TEXTURE1D` 2,
/// `TEXTURE1DARRAY` 3, `TEXTURE2D` 4, cube types and `TEXTURE2DARRAY` 5,
/// `TEXTURE3D` 8 (`WSize = 0xffffffff`). The multisample types (4, 5) are
/// rejected with "Invalid texture type".
pub fn texture_unordered_access_view_desc(
    view: &ResolvedTextureView,
) -> Result<D3D11_UNORDERED_ACCESS_VIEW_DESC, Error> {
    let mip = view.base_mip;
    let mut desc = D3D11_UNORDERED_ACCESS_VIEW_DESC::default();
    desc.Format = plane_format(view.format, view.plane).ok_or(Error::UnreadFormat(view.format))?;
    desc.ViewDimension = D3D11_UAV_DIMENSION(match view.kind {
        0 => {
            desc.Anonymous.Texture1D = D3D11_TEX1D_UAV { MipSlice: mip };
            2
        }
        1 => {
            desc.Anonymous.Texture1DArray = D3D11_TEX1D_ARRAY_UAV {
                MipSlice: mip,
                FirstArraySlice: view.first_slice,
                ArraySize: view.array_size,
            };
            3
        }
        2 => {
            desc.Anonymous.Texture2D = D3D11_TEX2D_UAV { MipSlice: mip };
            4
        }
        3 | 6 | 7 => {
            desc.Anonymous.Texture2DArray = D3D11_TEX2D_ARRAY_UAV {
                MipSlice: mip,
                FirstArraySlice: view.first_slice,
                ArraySize: view.array_size,
            };
            5
        }
        8 => {
            desc.Anonymous.Texture3D = D3D11_TEX3D_UAV {
                MipSlice: mip,
                FirstWSlice: view.first_slice,
                WSize: u32::MAX,
            };
            8
        }
        other => return Err(Error::InvalidTextureType(other)),
    });
    Ok(desc)
}

/// The pm view object the three texture view creators and the two buffer
/// view creators return.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct ViewRecord {
    /// View `+0x08`: the pm texture or buffer the view is of.
    pub resource: Handle,
    /// The resolved engine format byte (view `+0x30` for a render-target or
    /// depth-stencil view, `+0x18` for a buffer or unordered-access view).
    pub format: u8,
    /// View `+0x31`: `(texture word >> 0x1b) & 7`, the multisample count
    /// log2 of a texture view.
    pub sample_log2: u8,
    /// View `+0x34`: `first_slice * mip_count + base_mip`.
    pub subresource: u32,
    /// Buffer view `+0x20`: the element size the creator synced the buffer
    /// with; 0 for a texture view.
    pub element_size: u32,
    /// View `+0x10`/`+0x28` (low dword): `fmix64` of the view's resource.
    pub hash: u32,
    /// View `+0x14`/`+0x18` (high dword)/`+0x2c`: the packed view key.
    pub key: u32,
}

// ---------------------------------------------------------------------------
// Buffer views: CreateBufferView (0x142665ce0), CreateRWBufferView (0x142667650)
// ---------------------------------------------------------------------------

/// The buffer view descriptor both buffer view creators read.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct BufferViewDescriptor {
    /// `+0x00`: the pm buffer.
    pub buffer: Handle,
    /// `+0x08`: 0 raw, 1 structured, 2 typed.
    pub kind: u8,
    /// `+0x0c`: the first element (a byte offset divided by 4 for a raw view).
    pub first_element: u32,
    /// `+0x10`: the element count (a byte size divided by 4 for a raw view).
    pub num_elements: u32,
    /// `+0x14`: the engine format byte (typed views).
    pub format: u8,
}

/// The element size a buffer view kind syncs its buffer with: raw `0x10`,
/// structured `0x20`, typed `0x40`.
pub fn buffer_view_element_size(kind: u8) -> Result<u32, Error> {
    match kind {
        0 => Ok(0x10),
        1 => Ok(0x20),
        2 => Ok(0x40),
        other => Err(Error::InvalidBufferViewKind(other)),
    }
}

/// `D3D11_SHADER_RESOURCE_VIEW_DESC` of a buffer (`0x142665d61..0x142665deb`)
/// and the element size the creator passes `SyncBufferForUsage`.
pub fn buffer_shader_resource_desc(
    desc: &BufferViewDescriptor,
) -> Result<(D3D11_SHADER_RESOURCE_VIEW_DESC, u32), Error> {
    let element_size = buffer_view_element_size(desc.kind)?;
    let (format, dimension, union) = match desc.kind {
        0 => (
            DXGI_FORMAT(39),       // R32_TYPELESS
            D3D_SRV_DIMENSION(11), // BUFFEREX
            D3D11_SHADER_RESOURCE_VIEW_DESC_0 {
                BufferEx: D3D11_BUFFEREX_SRV {
                    FirstElement: desc.first_element >> 2,
                    NumElements: desc.num_elements >> 2,
                    Flags: 1, // RAW
                },
            },
        ),
        kind => {
            let format = if kind == 2 {
                engine_format(desc.format).ok_or(Error::UnreadFormat(desc.format))?
            } else {
                DXGI_FORMAT(0)
            };
            (
                format,
                D3D_SRV_DIMENSION(1), // BUFFER
                D3D11_SHADER_RESOURCE_VIEW_DESC_0 {
                    Buffer: D3D11_BUFFER_SRV {
                        Anonymous1: D3D11_BUFFER_SRV_0 {
                            FirstElement: desc.first_element,
                        },
                        Anonymous2: D3D11_BUFFER_SRV_1 {
                            NumElements: desc.num_elements,
                        },
                    },
                },
            )
        }
    };
    Ok((
        D3D11_SHADER_RESOURCE_VIEW_DESC {
            Format: format,
            ViewDimension: dimension,
            Anonymous: union,
        },
        element_size,
    ))
}

/// `D3D11_UNORDERED_ACCESS_VIEW_DESC` of a buffer (`0x1426676ce..0x14266772e`)
/// and the element size the creator passes `SyncBufferForUsage`.
pub fn buffer_unordered_access_desc(
    desc: &BufferViewDescriptor,
) -> Result<(D3D11_UNORDERED_ACCESS_VIEW_DESC, u32), Error> {
    let element_size = buffer_view_element_size(desc.kind)?;
    let (format, raw) = match desc.kind {
        0 => (DXGI_FORMAT(39), true), // R32_TYPELESS
        1 => (DXGI_FORMAT(0), false),
        _ => (
            engine_format(desc.format).ok_or(Error::UnreadFormat(desc.format))?,
            false,
        ),
    };
    let union = if raw {
        D3D11_UNORDERED_ACCESS_VIEW_DESC_0 {
            Buffer: D3D11_BUFFER_UAV {
                FirstElement: desc.first_element >> 2,
                NumElements: desc.num_elements >> 2,
                Flags: 1, // RAW
            },
        }
    } else {
        D3D11_UNORDERED_ACCESS_VIEW_DESC_0 {
            Buffer: D3D11_BUFFER_UAV {
                FirstElement: desc.first_element,
                NumElements: desc.num_elements,
                Flags: 0,
            },
        }
    };
    Ok((
        D3D11_UNORDERED_ACCESS_VIEW_DESC {
            Format: format,
            ViewDimension: D3D11_UAV_DIMENSION(1), // BUFFER
            Anonymous: union,
        },
        element_size,
    ))
}

// ---------------------------------------------------------------------------
// Textures: CreateTexture (0x14266a6e0)
// ---------------------------------------------------------------------------

/// The pm texture descriptor `CreateTexture` reads.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct TextureDescriptor {
    /// `+0x00`: 0, 1 = 1D; 2..=7 = 2D (6, 7 cube); 8 = 3D.
    pub kind: u8,
    /// `+0x04`: bit 0 shader resource, bit 1 unordered access, bit 2
    /// render target (or depth stencil for a depth format), bit 5 generate
    /// mips.
    pub flags: u32,
    /// `+0x08`: the engine format byte.
    pub format: u8,
    /// `+0x14`.
    pub width: u32,
    /// `+0x18`.
    pub height: u32,
    /// `+0x1c`.
    pub depth: u32,
    /// `+0x20`.
    pub array_size: u32,
    /// `+0x24`.
    pub mip_count: u32,
    /// `+0x28`: the sample count's base-2 log.
    pub sample_log2: u8,
    /// `+0x3c`: non-zero asks for the typeless format.
    pub typeless: u8,
}

/// Whether a texture type is a cube (`FUN_14267fd30`): types 6 and 7.
pub fn is_cube(kind: u8) -> bool {
    kind == 6 || kind == 7
}

/// The format `CreateTexture` creates the texture with
/// (`0x14266a8f6..0x14266a91f`): the typeless table when the descriptor asks for it or
/// when a depth format is bound as a shader resource, the plain table
/// otherwise (`0x14266a8f6..0x14266a91f`; 3D `0x14266aa14..0x14266aa3f`).
pub fn texture_format(desc: &TextureDescriptor) -> Result<DXGI_FORMAT, Error> {
    let depth = format_flags(desc.format).ok_or(Error::UnreadFormat(desc.format))? & 0x20 != 0;
    if desc.typeless == 0 && (!depth || desc.flags & 1 == 0) {
        engine_format(desc.format).ok_or(Error::UnreadFormat(desc.format))
    } else {
        typeless_format(desc.format).ok_or(Error::UnreadFormat(desc.format))
    }
}

/// The bind flags of a texture (`0x14266a935..0x14266a96d`): bit 0 →
/// `SHADER_RESOURCE` `8`, bit 1 → `UNORDERED_ACCESS` `0x80`, bit 2 →
/// `RENDER_TARGET` `0x20` or `DEPTH_STENCIL` `0x40` for a depth format,
/// bit 5 (generate mips) → `| 0x28` (`0x14266a935..0x14266a96d`).
pub fn texture_bind_flags(flags: u32, depth_format: bool) -> u32 {
    let mut bind = if flags & 1 != 0 { 8 } else { 0 };
    if flags & 2 != 0 {
        bind |= 0x80;
    }
    if flags & 4 != 0 {
        bind |= if depth_format { 0x40 } else { 0x20 };
    }
    if flags & 0x20 != 0 {
        bind |= 0x28;
    }
    bind
}

/// The misc flags of a texture: bit 5 → `GENERATE_MIPS` `1`, cube types →
/// `TEXTURECUBE` `4`.
pub fn texture_misc_flags(flags: u32, kind: u8) -> u32 {
    u32::from(flags & 0x20 != 0) | (u32::from(is_cube(kind)) * 4)
}

/// `FUN_142655320`'s `type+4` word, the texture object's `+0x14` word the
/// view creators read: type `[0..3]`, format `[4..11]`, array size (or
/// depth for a 3D texture) minus one `[12..22]`, mip count minus one
/// `[23..26]`, sample log2 `[27..29]`.
pub fn texture_word(desc: &TextureDescriptor) -> u32 {
    let layers = if desc.kind == 8 {
        desc.depth
    } else {
        desc.array_size
    };
    u32::from(desc.kind & 0xf)
        | (u32::from(desc.format) << 4)
        | ((layers.wrapping_sub(1) & 0x7ff) << 12)
        | ((desc.mip_count.wrapping_sub(1) & 0xf) << 23)
        | (u32::from(desc.sample_log2) << 27)
}

/// `D3D11_TEXTURE1D_DESC` (`0x14266a801..0x14266a853`): width `+0x14`, mip
/// levels `+0x24`, array size `+0x20`, `Usage` `DEFAULT`, no CPU access.
pub fn texture1d_desc(desc: &TextureDescriptor) -> Result<D3D11_TEXTURE1D_DESC, Error> {
    if desc.kind > 1 {
        return Err(Error::InvalidTextureType(desc.kind));
    }
    let depth = is_depth_stencil_format(desc.format);
    Ok(D3D11_TEXTURE1D_DESC {
        Width: desc.width,
        MipLevels: desc.mip_count,
        ArraySize: desc.array_size,
        Format: texture_format(desc)?,
        Usage: D3D11_USAGE(0),
        BindFlags: texture_bind_flags(desc.flags, depth),
        CPUAccessFlags: 0,
        MiscFlags: texture_misc_flags(desc.flags, desc.kind),
    })
}

/// `D3D11_TEXTURE2D_DESC` (`0x14266a8d9..0x14266a9a5`): the array size is
/// [`texture_layers`] of the word (six faces per cube).
pub fn texture2d_desc(desc: &TextureDescriptor) -> Result<D3D11_TEXTURE2D_DESC, Error> {
    if !(2..=7).contains(&desc.kind) {
        return Err(Error::InvalidTextureType(desc.kind));
    }
    let depth = is_depth_stencil_format(desc.format);
    Ok(D3D11_TEXTURE2D_DESC {
        Width: desc.width,
        Height: desc.height,
        MipLevels: desc.mip_count,
        ArraySize: texture_layers(&TextureWord::from_u32(texture_word(desc))),
        Format: texture_format(desc)?,
        SampleDesc: DXGI_SAMPLE_DESC {
            Count: 1u32.wrapping_shl(u32::from(desc.sample_log2 & 0x1f)),
            Quality: 0,
        },
        Usage: D3D11_USAGE(0),
        BindFlags: texture_bind_flags(desc.flags, depth),
        CPUAccessFlags: 0,
        MiscFlags: texture_misc_flags(desc.flags, desc.kind),
    })
}

/// `D3D11_TEXTURE3D_DESC` (`0x14266aa14..0x14266aab9`): depth `+0x1c`.
pub fn texture3d_desc(desc: &TextureDescriptor) -> Result<D3D11_TEXTURE3D_DESC, Error> {
    if desc.kind != 8 {
        return Err(Error::InvalidTextureType(desc.kind));
    }
    let depth = is_depth_stencil_format(desc.format);
    Ok(D3D11_TEXTURE3D_DESC {
        Width: desc.width,
        Height: desc.height,
        Depth: desc.depth,
        MipLevels: desc.mip_count,
        Format: texture_format(desc)?,
        Usage: D3D11_USAGE(0),
        BindFlags: texture_bind_flags(desc.flags, depth),
        CPUAccessFlags: 0,
        MiscFlags: texture_misc_flags(desc.flags, desc.kind),
    })
}

// ---------------------------------------------------------------------------
// Samplers: CreateSampler (0x142669510)
// ---------------------------------------------------------------------------

/// The sampler descriptor `CreateSampler` reads.
#[derive(Clone, Copy, Debug, Default, PartialEq)]
pub struct SamplerDescriptor {
    /// `+0x00`: the mip filter (table `0x143496a48`).
    pub mip_filter: u8,
    /// `+0x01`: the mag filter.
    pub mag_filter: u8,
    /// `+0x02`: the min filter.
    pub min_filter: u8,
    /// `+0x03`: the comparison filter (table `0x143496a50`).
    pub comparison: u8,
    /// `+0x04`, `+0x05`, `+0x06`: address modes (table `0x143496a60`).
    pub address_u: u8,
    pub address_v: u8,
    pub address_w: u8,
    /// `+0x08`.
    pub max_anisotropy: u32,
    /// `+0x0c`: the comparison function (table `0x143496a78`).
    pub comparison_func: u8,
    /// `+0x0d`: the border colour row (table `0x1434965a0`).
    pub border: u8,
    /// `+0x10`.
    pub min_lod: f32,
    /// `+0x14`.
    pub max_lod: f32,
    /// `+0x18`.
    pub mip_lod_bias: f32,
}

fn filter(index: u8) -> Result<u32, Error> {
    FILTER_TABLE
        .get(index as usize)
        .copied()
        .ok_or_else(|| table_error("filter 0x143496a48", index as usize))
}

fn comparison_filter(index: u8) -> Result<u32, Error> {
    COMPARISON_FILTER_TABLE
        .get(index as usize)
        .copied()
        .ok_or_else(|| table_error("comparison filter 0x143496a50", index as usize))
}

fn address_mode(index: u8) -> Result<D3D11_TEXTURE_ADDRESS_MODE, Error> {
    ADDRESS_TABLE
        .get(index as usize)
        .copied()
        .ok_or_else(|| table_error("address mode 0x143496a60", index as usize))
}

fn border_color(index: u8) -> Result<[f32; 4], Error> {
    BORDER_COLOR_TABLE
        .get(index as usize)
        .copied()
        .ok_or_else(|| table_error("border colour 0x1434965a0", index as usize))
}

/// `D3D11_SAMPLER_DESC` (`0x142669542..0x142669626`). Below
/// `feature_level` `0xa000` (`device+0x398`) `MaxLOD` is `FLT_MAX`.
/// `MaxAnisotropy >= 2` selects `D3D11_FILTER_ANISOTROPIC` (`0x55`) with
/// the comparison bits.
pub fn sampler_desc(
    desc: &SamplerDescriptor,
    feature_level: u32,
) -> Result<D3D11_SAMPLER_DESC, Error> {
    let comparison_bits = comparison_filter(desc.comparison)?;
    let filter_bits = if desc.max_anisotropy < 2 {
        (filter(desc.mip_filter)? | (comparison_bits * 8)) << 4
            | (filter(desc.mag_filter)? << 2)
            | filter(desc.min_filter)?
    } else {
        comparison_bits << 7 | 0x55
    };
    Ok(D3D11_SAMPLER_DESC {
        Filter: D3D11_FILTER(filter_bits as i32),
        AddressU: address_mode(desc.address_u)?,
        AddressV: address_mode(desc.address_v)?,
        AddressW: address_mode(desc.address_w)?,
        MipLODBias: desc.mip_lod_bias,
        MaxAnisotropy: desc.max_anisotropy,
        ComparisonFunc: comparison(desc.comparison_func)?,
        BorderColor: border_color(desc.border)?,
        MinLOD: desc.min_lod,
        MaxLOD: if feature_level < FEATURE_LEVEL_10_0 {
            f32::from_bits(FLT_MAX_BITS)
        } else {
            desc.max_lod
        },
    })
}

// ---------------------------------------------------------------------------
// The device
// ---------------------------------------------------------------------------

/// One shader object `CreateShader` returns (`0x60` bytes).
#[derive(Clone, Debug)]
pub struct ShaderState {
    pub kind: ShaderKind,
    /// `+0x08`.
    pub native: Shader,
    /// `+0x28`/`+0x30`: the bytecode, for the kinds that keep it.
    pub bytecode: Option<Vec<u8>>,
}

/// The typed `ID3D11*Shader*` at shader object `+0x08`.
#[derive(Clone, Debug)]
pub enum Shader {
    Vertex(ID3D11VertexShader),
    Hull(ID3D11HullShader),
    Domain(ID3D11DomainShader),
    Geometry(ID3D11GeometryShader),
    Pixel(ID3D11PixelShader),
    Compute(ID3D11ComputeShader),
}

/// The first handle handed out; handles step by 0x10 and never collide with
/// the side arrays' handles (`pm::SideArrays` starts at `0x1_0000`).
const FIRST_HANDLE: Handle = 0x1_0000_0000;

/// `pm_dx11::Device`'s creators over one `ID3D11Device`, registering into a
/// [`pm::Resources`].
pub struct DeviceResources<'a> {
    /// `device+0x60`.
    device: &'a ID3D11Device,
    /// `device+0x88`, the immediate context `SyncBufferForUsage` and
    /// `UploadConstants` upload through.
    context: Option<&'a ID3D11DeviceContext>,
    resources: Resources,
    next_handle: Handle,
    /// `device+0x390` bit 29: constant buffers above 4 KiB need no
    /// sub-buffer row. **open:** which platform capability produces it.
    large_constant_buffers: bool,
    /// `device+0x398`: the feature level (`CreateSampler` compares it with
    /// `0xa000`; `Device::Init` copies it from `+0x22c`).
    feature_level: u32,
    /// `device+0x49c`: the frame serial `SyncBufferForUsage` resets a dirty
    /// buffer with (inferred).
    frame_serial: u32,
    buffers: HashMap<Handle, BufferState>,
    shaders: HashMap<Handle, ShaderState>,
    pipelines: HashMap<Handle, RenderPipeline>,
    views: HashMap<Handle, ViewRecord>,
    /// The per-range constant buffers of `UploadConstants`, keyed by the
    /// 32-bit id (`device+0x3f0`'s table).
    constant_ranges: HashMap<u32, ConstantRange>,
}

/// One row of `UploadConstants`' per-range table (`{u32 id, u32 next, ptr buffer}`)
/// plus the buffer's `ByteWidth`: the client's ring row is never sized to a
/// first upload, so a later larger upload recreates the range buffer.
#[derive(Clone, Debug)]
pub struct ConstantRange {
    pub id: u32,
    pub hash: u32,
    pub byte_width: u32,
    pub buffer: Option<ID3D11Buffer>,
}

impl<'a> DeviceResources<'a> {
    /// Wrap a device. Without a context the upload paths of
    /// [`Self::sync_buffer_for_usage`] and [`Self::upload_constants`] are
    /// unavailable; [`Self::with_context`] adds one.
    pub fn new(device: &'a ID3D11Device) -> Self {
        Self {
            device,
            context: None,
            resources: Resources::new(),
            next_handle: FIRST_HANDLE,
            large_constant_buffers: false,
            feature_level: 0,
            frame_serial: 0,
            buffers: HashMap::new(),
            shaders: HashMap::new(),
            pipelines: HashMap::new(),
            views: HashMap::new(),
            constant_ranges: HashMap::new(),
        }
    }

    /// Add the immediate context (`device+0x88`).
    pub fn with_context(mut self, context: &'a ID3D11DeviceContext) -> Self {
        self.context = Some(context);
        self
    }

    /// Set `device[+0x390] & 0x20000000`, the large-constant-buffer
    /// capability. Its producer is **open**; the caller supplies it.
    pub fn set_large_constant_buffers(&mut self, enabled: bool) {
        self.large_constant_buffers = enabled;
    }

    /// Set `device+0x398`, the feature level.
    pub fn set_feature_level(&mut self, level: u32) {
        self.feature_level = level;
    }

    /// Set `device+0x49c`, the frame serial (inferred).
    pub fn set_frame_serial(&mut self, serial: u32) {
        self.frame_serial = serial;
    }

    pub fn resources(&self) -> &Resources {
        &self.resources
    }

    pub fn resources_mut(&mut self) -> &mut Resources {
        &mut self.resources
    }

    /// The state of a buffer object, for a replay that walks the rows.
    pub fn buffer(&self, handle: Handle) -> Option<&BufferState> {
        self.buffers.get(&handle)
    }

    /// The shader object behind a handle.
    pub fn shader(&self, handle: Handle) -> Option<&ShaderState> {
        self.shaders.get(&handle)
    }

    /// The pipeline object behind a handle.
    pub fn render_pipeline(&self, handle: Handle) -> Option<&RenderPipeline> {
        self.pipelines.get(&handle)
    }

    /// The view object behind a handle.
    /// Every view record's `resource` field, for the alias test's
    /// `GetResource` side.
    pub fn view_resources(&self) -> impl Iterator<Item = (Handle, Handle)> + '_ {
        self.views
            .iter()
            .map(|(handle, record)| (*handle, record.resource))
    }

    pub fn view(&self, handle: Handle) -> Option<&ViewRecord> {
        self.views.get(&handle)
    }

    /// A fresh pm handle, stepping by 0x10 as the creators' handles do,
    /// for an object the caller registers itself (a render-state or
    /// pipeline-state object whose creator is open).
    pub fn allocate_handle(&mut self) -> Handle {
        let handle = self.next_handle;
        self.next_handle += 0x10;
        handle
    }

    /// Rebuild the `Resource::Buffer` entry from the rows that have a native
    /// buffer. Rows `CreateBuffer` left for `SyncBufferForUsage` to create
    /// appear here once they are created.
    fn publish_buffer(&mut self, handle: Handle) {
        let Some(state) = self.buffers.get(&handle) else {
            return;
        };
        let sub = state
            .rows
            .iter()
            .filter_map(|row| {
                row.native.clone().map(|native| SubBuffer {
                    usage_mask: row.flags,
                    native,
                })
            })
            .collect();
        self.resources
            .insert_resource(handle, Resource::Buffer(BufferObject { sub }));
    }

    // -- buffers ---------------------------------------------------------

    /// `pm_dx11::Device::CreateBuffer` (`0x142665750`): split the
    /// descriptor into rows, allocate the shadow when the plan says so, and
    /// create every row's `ID3D11Buffer` (`+0x18`) when the creation loop
    /// runs. The buffer is registered as a `Resource::Buffer`; a failure
    /// releases every row already created (`0x142665c1a..0x142665cdb`).
    pub fn create_buffer(&mut self, desc: &BufferDescriptor) -> Result<Handle, Error> {
        let plan = plan_buffer(desc, self.large_constant_buffers)?;
        let mut rows = Vec::with_capacity(plan.rows.len());
        for flags in &plan.rows {
            let native = if plan.create_now {
                let native_desc = buffer_desc(*flags, plan.size, desc.memory, desc.stride)?;
                Some(create_native_buffer(
                    self.device,
                    &native_desc,
                    "CreateBuffer",
                )?)
            } else {
                None
            };
            rows.push(BufferRow {
                native,
                flags: *flags,
                stamp: 0,
            });
        }
        let shadow = plan.shadow.then(|| vec![0u8; plan.size as usize]);
        let handle = self.allocate_handle();
        let count = rows.len() as u32;
        self.buffers.insert(
            handle,
            BufferState {
                word_10: count << 1,
                stamp_14: 0,
                frame_18: 0,
                key: plan.key,
                size: plan.size,
                shadow,
                rows,
            },
        );
        self.publish_buffer(handle);
        Ok(handle)
    }

    /// `pm_dx11::Device::Map` on a buffer with a CPU shadow (`0x14267423b`):
    /// set the dirty bit and bump the write epoch (`+0x100`), resetting the
    /// epoch to the uploaded epoch first when it has fallen behind, and
    /// return the shadow from `offset`. The next `SyncBufferForUsage` with a
    /// context then uploads the shadow (`Map` kind 5, `memcpy`, `Unmap`;
    /// see [`Self::sync_buffer_for_usage`]).
    pub fn map_buffer(&mut self, handle: Handle, offset: usize) -> Result<&mut [u8], Error> {
        let state = self
            .buffers
            .get_mut(&handle)
            .ok_or(Error::UnknownHandle(handle))?;
        if state.shadow.is_none() {
            return Err(Error::OpenDirectMap(handle));
        }
        let stamp = state.stamp();
        let mut word = state.word_10 | 1;
        if word >> 8 < stamp {
            word = (stamp << 8) | (word & 0xff) | 1;
        }
        state.word_10 = word.wrapping_add(0x100);
        let shadow = state.shadow.as_mut().ok_or(Error::MissingShadow(handle))?;
        shadow
            .get_mut(offset..)
            .ok_or(Error::MissingObject("shadow range"))
    }

    /// `pm_dx11::Device::SyncBufferForUsage` (`0x1426781b0`): the
    /// `ID3D11Buffer` of the first row whose usage mask matches
    /// (`SYNC_ANY` = the row at the buffer's epoch, narrowed to
    /// [`SYNC_NARROWED`] for a fresh multi-row buffer with index, vertex or
    /// constant binds at `0x142678244`), created on demand with the
    /// [`buffer_desc`] translation; with a context, a row behind the
    /// buffer's epoch is refreshed from the row at the epoch (`CopyResource`,
    /// more than one row) or just re-stamped, and a buffer whose write epoch
    /// is ahead has its shadow uploaded (`Map` kind 5, `memcpy`, `Unmap`,
    /// `0x142678433..0x14267849e`); `bump` sets the buffer and the row to
    /// the next epoch. `None` when the handle is 0, no row matches, or the
    /// write epoch is ahead and no context was given (`0x14267822e`).
    pub fn sync_buffer_for_usage(
        &mut self,
        buffer: Handle,
        usage_mask: u32,
        bump: bool,
        ctx: Option<&ID3D11DeviceContext>,
    ) -> Result<Option<ID3D11Buffer>, Error> {
        if buffer == 0 {
            return Ok(None);
        }
        let serial = self.frame_serial;
        let found = {
            let state = self
                .buffers
                .get_mut(&buffer)
                .ok_or(Error::UnknownHandle(buffer))?;
            if state.word_10 & 1 != 0 && serial != state.frame_18 {
                state.frame_18 = serial;
                state.word_10 &= !1;
            }
            let stamp = state.stamp();
            if state.write_epoch() > stamp && ctx.is_none() {
                return Ok(None);
            }
            let mut any = usage_mask == SYNC_ANY;
            let mut mask = usage_mask;
            if any && state.word_10 & 0xfe > 2 && stamp == 0 && state.key & 0x1c != 0 {
                any = false;
                mask = SYNC_NARROWED;
            }
            let count = state.row_count();
            let mut matched = None;
            for index in 0..count {
                let row = state
                    .rows
                    .get(index)
                    .ok_or(Error::MissingObject("sub-buffer row"))?;
                let hit = if any {
                    row.stamp & STAMP_MASK == stamp
                } else {
                    row.flags & mask != 0
                };
                if hit {
                    matched = Some(index);
                    break;
                }
            }
            let Some(index) = matched else {
                return Ok(None);
            };
            let create = state.rows[index]
                .native
                .is_none()
                .then(|| (state.rows[index].flags, state.size, state.key));
            (index, create)
        };
        let (index, create) = found;
        if let Some((flags, size, key)) = create {
            let desc = buffer_desc(flags, size, (key & 3) as u8, key >> 0x11 & 0xfff)?;
            let native = create_native_buffer(self.device, &desc, "SyncBufferForUsage")?;
            if let Some(row) = self
                .buffers
                .get_mut(&buffer)
                .and_then(|state| state.rows.get_mut(index))
            {
                row.native = Some(native);
            }
            self.publish_buffer(buffer);
        }
        let native = self
            .buffers
            .get(&buffer)
            .and_then(|state| state.rows.get(index))
            .and_then(|row| row.native.clone())
            .ok_or(Error::MissingObject("sub-buffer row buffer"))?;
        if let Some(ctx) = ctx {
            let state = self
                .buffers
                .get_mut(&buffer)
                .ok_or(Error::UnknownHandle(buffer))?;
            if state.write_epoch() <= state.stamp() {
                if state.rows[index].stamp & STAMP_MASK != state.stamp() {
                    if state.row_count() > 1 {
                        let stamp = state.stamp();
                        let mut source = None;
                        for row in &state.rows {
                            if row.stamp & STAMP_MASK == stamp {
                                source = row.native.clone();
                                break;
                            }
                        }
                        if let Some(source) = source {
                            copy_resource(ctx, &native, &source)?;
                        }
                    }
                    let stamp = state.stamp();
                    let row = &mut state.rows[index];
                    row.stamp = (row.stamp & !STAMP_MASK) | stamp;
                }
                if bump {
                    advance_epoch(state, index);
                }
            } else {
                let (resource, mapped) = map_resource(ctx, &native, SYNC_MAP_KIND)?;
                let size = state.size as usize;
                let bytes = state
                    .shadow
                    .as_ref()
                    .and_then(|shadow| shadow.get(..size))
                    .ok_or(Error::MissingShadow(buffer))?;
                copy_to_mapped(&mapped, bytes);
                unmap_resource(ctx, &resource);
                let epoch = state.word_10 >> 8;
                state.stamp_14 = (state.stamp_14 & !STAMP_MASK) | (epoch & STAMP_MASK);
                let row = &mut state.rows[index];
                row.stamp = (row.stamp & !STAMP_MASK) | (epoch & STAMP_MASK);
                if bump {
                    advance_epoch(state, index);
                }
            }
        } else if bump {
            let state = self
                .buffers
                .get_mut(&buffer)
                .ok_or(Error::UnknownHandle(buffer))?;
            advance_epoch(state, index);
        }
        Ok(Some(native))
    }

    /// `pm_dx11::CmdQueueImpl::UploadConstants` (`0x1426798c0`): the
    /// `ID3D11Buffer` a constant range is uploaded into. A whole-buffer
    /// upload is `SyncBufferForUsage(buffer, 4, 0, ctx)` (`0x142679912`
    /// stores the context in the fifth slot). Otherwise the per-range
    /// dynamic buffer keyed by the id (`key`'s low 32 bits, hashed with
    /// [`constant_range_hash`]) is created on first use as
    /// `{size, DYNAMIC, CONSTANT_BUFFER, WRITE}` (`0x1426799d8..0x142679a06`)
    /// and the range reaches it by one of two paths: a source whose write
    /// epoch is behind its uploaded epoch is copied with the context's
    /// `+0x170` call `(ctx, dst, 0, 0, 0, 0, src, 0, &box)`
    /// (`0x142679b27..0x142679b57`, `SyncBufferForUsage(buffer, 0x3fff, 0,
    /// NULL)` first at `0x142679ae7`); otherwise `Map(dst, 0, 4)`,
    /// `memcpy(mapped, shadow + offset, size)`, `Unmap`
    /// (`0x142679a86..0x142679acf`).
    ///
    /// The `+0x170` slot is `ID3D11DeviceContext::CopySubresourceRegion`
    /// and the nine argument slots are exactly its SDK order
    /// `(dst, DstSubresource, DstX, DstY, DstZ, src, SrcSubresource, pSrcBox)`;
    /// the spec's "would read a NULL pSrc" came from a mis-remembered
    /// signature. The slot's name is the SDK's, not the image's (labelled
    /// inference; the argument values are read).
    pub fn upload_constants(
        &mut self,
        buffer: Handle,
        key: u64,
        offset: u32,
        size: u32,
    ) -> Result<Option<ID3D11Buffer>, Error> {
        let ctx = self.context.ok_or(Error::NoContext("UploadConstants"))?;
        let state = self
            .buffers
            .get(&buffer)
            .ok_or(Error::UnknownHandle(buffer))?;
        if offset == 0 && size == state.size {
            return self.sync_buffer_for_usage(buffer, BIND_CONSTANT_BUFFER, false, Some(ctx));
        }
        let dirty = state.write_epoch() < state.stamp();
        let id = key as u32;
        self.constant_ranges
            .entry(id)
            .or_insert_with(|| ConstantRange {
                id,
                hash: constant_range_hash(id),
                byte_width: 0,
                buffer: None,
            });
        let range = self
            .constant_ranges
            .get_mut(&id)
            .ok_or(Error::MissingObject("constant range"))?;
        // The client's 64-KiB ring is never first-size-capped; a larger
        // upload recreates the range buffer at the new 16-aligned width.
        if range.byte_width < size {
            let desc = D3D11_BUFFER_DESC {
                ByteWidth: (size + 0xf) & !0xf,
                Usage: D3D11_USAGE(2),
                BindFlags: BIND_CONSTANT_BUFFER,
                CPUAccessFlags: 0x1_0000,
                MiscFlags: 0,
                StructureByteStride: 0,
            };
            let native = create_native_buffer(self.device, &desc, "UploadConstants")?;
            range.buffer = Some(native);
            range.byte_width = desc.ByteWidth;
        }
        let byte_width = range.byte_width;
        // Never write past the mapped buffer's ByteWidth.
        let limit = byte_width.saturating_sub(offset).min(size);
        let target = range
            .buffer
            .clone()
            .ok_or(Error::MissingObject("UploadConstants buffer"))?;
        if limit == 0 {
            // Nothing fits; an empty box would only trip the D3D debug layer.
            return Ok(Some(target));
        }
        if dirty {
            let source = self
                .sync_buffer_for_usage(buffer, SYNC_ANY, false, None)?
                .ok_or(Error::NoSyncRow(buffer))?;
            let region = D3D11_BOX {
                left: offset,
                top: 0,
                front: 0,
                right: offset.wrapping_add(limit),
                bottom: 1,
                back: 1,
            };
            copy_subresource_region(ctx, &target, &source, &region)?;
            return Ok(Some(target));
        }
        let (resource, mapped) = map_resource(ctx, &target, UPLOAD_MAP_KIND)?;
        let bytes = self
            .buffers
            .get(&buffer)
            .and_then(|state| state.shadow.as_ref())
            .and_then(|shadow| shadow.get(offset as usize..(offset + limit) as usize))
            .ok_or(Error::MissingShadow(buffer))?;
        copy_to_mapped(&mapped, bytes);
        unmap_resource(ctx, &resource);
        Ok(Some(target))
    }

    // -- shaders ---------------------------------------------------------

    /// `pm_dx11::Device::CreateShader` (`0x1426697a0`): the version check
    /// (`"Invalid Shader Version: %u"`), then the type's
    /// `ID3D11Device::Create*Shader(bytecode, length, NULL, &obj+8)` with
    /// the bytecode at `code + 0x34 + *(i32*)(code + 0x34)`. The shader is
    /// registered in the matching typed table; vertex and geometry shaders
    /// keep their bytecode for the pipeline's input layout.
    pub fn create_shader(&mut self, desc: &ShaderDescriptor<'_>) -> Result<Handle, Error> {
        let bytecode = shader_bytecode(desc.code)?;
        let kind = ShaderKind::from_u8(desc.kind).ok_or(Error::InvalidShaderType(desc.kind))?;
        let native = unsafe {
            match kind {
                ShaderKind::Vertex => {
                    let mut vertex = None;
                    self.device
                        .CreateVertexShader(
                            bytecode,
                            None::<&ID3D11ClassLinkage>,
                            Some(&mut vertex),
                        )
                        .map_err(|e| removed(self.device, "CreateVertexShader", e))?;
                    Shader::Vertex(vertex.ok_or(Error::MissingObject("ID3D11VertexShader"))?)
                }
                ShaderKind::Hull => {
                    let mut hull = None;
                    self.device
                        .CreateHullShader(bytecode, None::<&ID3D11ClassLinkage>, Some(&mut hull))
                        .map_err(|e| removed(self.device, "CreateHullShader", e))?;
                    Shader::Hull(hull.ok_or(Error::MissingObject("ID3D11HullShader"))?)
                }
                ShaderKind::Domain => {
                    let mut domain = None;
                    self.device
                        .CreateDomainShader(
                            bytecode,
                            None::<&ID3D11ClassLinkage>,
                            Some(&mut domain),
                        )
                        .map_err(|e| removed(self.device, "CreateDomainShader", e))?;
                    Shader::Domain(domain.ok_or(Error::MissingObject("ID3D11DomainShader"))?)
                }
                ShaderKind::Geometry => {
                    let mut geometry = None;
                    self.device
                        .CreateGeometryShader(
                            bytecode,
                            None::<&ID3D11ClassLinkage>,
                            Some(&mut geometry),
                        )
                        .map_err(|e| removed(self.device, "CreateGeometryShader", e))?;
                    Shader::Geometry(geometry.ok_or(Error::MissingObject("ID3D11GeometryShader"))?)
                }
                ShaderKind::Pixel => {
                    let mut pixel = None;
                    self.device
                        .CreatePixelShader(bytecode, None::<&ID3D11ClassLinkage>, Some(&mut pixel))
                        .map_err(|e| removed(self.device, "CreatePixelShader", e))?;
                    Shader::Pixel(pixel.ok_or(Error::MissingObject("ID3D11PixelShader"))?)
                }
                ShaderKind::Compute => {
                    let mut compute = None;
                    self.device
                        .CreateComputeShader(
                            bytecode,
                            None::<&ID3D11ClassLinkage>,
                            Some(&mut compute),
                        )
                        .map_err(|e| removed(self.device, "CreateComputeShader", e))?;
                    Shader::Compute(compute.ok_or(Error::MissingObject("ID3D11ComputeShader"))?)
                }
            }
        };
        let handle = self.allocate_handle();
        // `pm::Resources` has typed tables for vertex and pixel shaders
        // only; the other four kinds live in this module's shader table.
        match &native {
            Shader::Vertex(shader) => self.resources.insert_vertex_shader(handle, shader.clone()),
            Shader::Pixel(shader) => self.resources.insert_pixel_shader(handle, shader.clone()),
            _ => {}
        }
        self.shaders.insert(
            handle,
            ShaderState {
                kind,
                native,
                bytecode: kind.keeps_bytecode().then(|| bytecode.to_vec()),
            },
        );
        Ok(handle)
    }

    // -- render pipeline -------------------------------------------------

    /// `pm_dx11::Device::CreateRenderPipeline` (`0x142667be0`) in the
    /// client's order: the input layout when the descriptor has streams
    /// (`CreateInputLayout` with the vertex shader's bytecode,
    /// `0x142667dbc`), then `CreateBlendState` (`0x14266843d`), then
    /// `CreateRasterizerState` (`0x1426684e4`), then
    /// `CreateDepthStencilState` (`0x1426685f0`). The four states are
    /// registered in their typed tables under the handles the returned
    /// [`RenderPipeline`] names; the stream-output path is **open**
    /// ([`Error::OpenStreamOutput`]).
    pub fn create_render_pipeline(
        &mut self,
        desc: &PipelineDescriptor<'_>,
    ) -> Result<Handle, Error> {
        if desc.stream_output_entry_count != 0 {
            return Err(Error::OpenStreamOutput);
        }
        let mut input_layout = None;
        if !desc.streams.is_empty() {
            let elements = input_elements(desc.streams)?;
            let bytecode = self
                .shaders
                .get(&desc.vertex_shader)
                .ok_or(Error::MissingShaderBytecode(desc.vertex_shader))?
                .bytecode
                .as_deref()
                .ok_or(Error::MissingShaderBytecode(desc.vertex_shader))?;
            let native = create_input_layout(self.device, &elements, bytecode)?;
            let handle = self.allocate_handle();
            self.resources.insert_input_layout(handle, native);
            input_layout = Some(handle);
        }
        let mut shaders = [None; 5];
        for (slot, shader) in desc.shaders.iter().enumerate() {
            shaders[slot] = (*shader != 0).then_some(*shader);
        }
        let blend_handle = self.allocate_handle();
        self.resources.insert_blend_state(
            blend_handle,
            create_blend_state(self.device, &blend_desc(&desc.blend)?)?,
        );
        let rasterizer_handle = self.allocate_handle();
        self.resources.insert_rasterizer_state(
            rasterizer_handle,
            create_rasterizer_state(self.device, &rasterizer_desc(&desc.rasterizer)?)?,
        );
        let depth_handle = self.allocate_handle();
        self.resources.insert_depth_stencil_state(
            depth_handle,
            create_depth_stencil_state(self.device, &depth_stencil_desc(&desc.depth_stencil)?)?,
        );
        let handle = self.allocate_handle();
        self.pipelines.insert(
            handle,
            RenderPipeline {
                input_layout,
                shaders,
                depth_stencil_state: depth_handle,
                byte_0x63: desc.depth_stencil.byte_0x63,
                blend_state: blend_handle,
                rasterizer_state: rasterizer_handle,
                topology: pipeline_topology(desc.topology, desc.control_points)?,
            },
        );
        Ok(handle)
    }

    // -- buffer views ----------------------------------------------------

    fn publish_buffer_view(
        &mut self,
        record: ViewRecord,
        native: Option<ID3D11ShaderResourceView>,
    ) -> Handle {
        let handle = self.allocate_handle();
        if let Some(srv) = native {
            self.resources.insert_shader_resource(handle, srv);
        }
        self.views.insert(handle, record);
        handle
    }

    /// `pm_dx11::Device::CreateBufferView` (`0x142665ce0`): the descriptor
    /// through [`buffer_shader_resource_desc`], the buffer synced with the
    /// kind's element size (`SyncBufferForUsage(buffer, size, 0, NULL)`),
    /// `CreateShaderResourceView` (`+0x38`) and the view record
    /// `{hash = fmix64(resource), key = 0x40000000, buffer, element size}`.
    /// A null buffer handle makes an empty record without a D3D11 call.
    pub fn create_buffer_view(&mut self, desc: &BufferViewDescriptor) -> Result<Handle, Error> {
        let (native_desc, element_size) = buffer_shader_resource_desc(desc)?;
        let mut record = ViewRecord {
            resource: desc.buffer,
            format: 0,
            sample_log2: 0,
            subresource: 0,
            element_size,
            hash: 0,
            key: 0x4000_0000,
        };
        let mut native = None;
        if desc.buffer != 0 {
            let buffer = self
                .sync_buffer_for_usage(desc.buffer, element_size, false, None)?
                .ok_or(Error::NoSyncRow(desc.buffer))?;
            let resource = buffer_resource(&buffer)?;
            let srv = create_shader_resource_view(
                self.device,
                &resource,
                &native_desc,
                "CreateBufferView",
            )?;
            record.hash = view_resource_hash!(srv);
            native = Some(srv);
        }
        Ok(self.publish_buffer_view(record, native))
    }

    /// `pm_dx11::Device::CreateRWBufferView` (`0x142667650`): as
    /// [`Self::create_buffer_view`] through [`buffer_unordered_access_desc`]
    /// with `CreateUnorderedAccessView` (`+0x40`), key `0xc0000000` and the
    /// typed format byte kept at view `+0x18`.
    pub fn create_rw_buffer_view(&mut self, desc: &BufferViewDescriptor) -> Result<Handle, Error> {
        let (native_desc, element_size) = buffer_unordered_access_desc(desc)?;
        let mut record = ViewRecord {
            resource: desc.buffer,
            format: if desc.kind == 2 { desc.format } else { 0 },
            sample_log2: 0,
            subresource: 0,
            element_size,
            hash: 0,
            key: 0xc000_0000,
        };
        let mut native = None;
        if desc.buffer != 0 {
            let buffer = self
                .sync_buffer_for_usage(desc.buffer, element_size, false, None)?
                .ok_or(Error::NoSyncRow(desc.buffer))?;
            let resource = buffer_resource(&buffer)?;
            let uav = create_unordered_access_view(
                self.device,
                &resource,
                &native_desc,
                "CreateRWBufferView",
            )?;
            record.hash = view_resource_hash!(uav);
            native = Some(uav);
        }
        let handle = self.allocate_handle();
        if let Some(uav) = native {
            self.resources.insert_unordered_access(handle, uav);
        }
        self.views.insert(handle, record);
        Ok(handle)
    }

    // -- texture views ---------------------------------------------------

    fn texture_of(&self, handle: Handle) -> Result<Option<(ID3D11Resource, TextureWord)>, Error> {
        if handle == 0 {
            return Ok(None);
        }
        match self.resources.resource(handle) {
            Some(Resource::Texture(texture)) => Ok(Some((texture.native.clone(), texture.word))),
            Some(_) | None => Err(Error::UnknownHandle(handle)),
        }
    }

    /// `pm_dx11::Device::CreateRenderTargetView` (`0x1426687b0`), which is
    /// also the depth-stencil view creator: the format byte's flag
    /// `0x143357d60[fmt] & 0x20` selects the `CreateDepthStencilView` path
    /// (`+0x50`, view `+0x20`, key [`depth_stencil_key`]) from the
    /// `CreateRenderTargetView` path (`+0x48`, view `+0x10`, key
    /// [`view_key`] with both flag bits). The view records the texture, its
    /// resolved format byte, `(word >> 0x1b) & 7` and
    /// `first_slice * mip_count + base_mip`. A null texture makes the record
    /// without a D3D11 call.
    pub fn create_render_target_view(
        &mut self,
        desc: &TextureViewDescriptor,
    ) -> Result<Handle, Error> {
        let texture = self.texture_of(desc.texture)?;
        let resolved = resolve_texture_view(desc, texture.as_ref().map(|(_, word)| word))?;
        let sample_log2 = texture
            .as_ref()
            .map(|(_, word)| ((word.to_u32() >> 0x1b) & 7) as u8)
            .unwrap_or(0);
        let mut record = ViewRecord {
            resource: desc.texture,
            format: resolved.format,
            sample_log2,
            subresource: resolved
                .first_slice
                .wrapping_mul(resolved.mip_count)
                .wrapping_add(resolved.base_mip),
            element_size: 0,
            hash: 0,
            key: 0,
        };
        let handle = self.allocate_handle();
        if is_depth_stencil_format(resolved.format) {
            record.key = depth_stencil_key(
                resolved.base_mip,
                resolved.first_slice,
                resolved.array_size,
                resolved.format,
            );
            let native_desc = depth_stencil_view_desc(&resolved)?;
            if let Some((resource, _)) = texture.as_ref() {
                let dsv = create_depth_stencil_view(self.device, resource, &native_desc)?;
                record.hash = view_resource_hash!(dsv);
                self.resources.insert_depth_stencil(handle, dsv);
            }
        } else {
            let native_desc = render_target_view_desc(&resolved)?;
            record.key = view_key(
                resolved.base_mip,
                1,
                resolved.first_slice,
                resolved.array_size,
                true,
                true,
            );
            if let Some((resource, _)) = texture.as_ref() {
                let rtv = create_render_target_view(self.device, resource, &native_desc)?;
                record.hash = view_resource_hash!(rtv);
                self.resources.insert_render_target(handle, rtv);
            }
        }
        self.views.insert(handle, record);
        Ok(handle)
    }

    /// `pm_dx11::Device::CreateRWTextureView` (`0x1426678c0`): the
    /// descriptor through [`texture_unordered_access_view_desc`],
    /// `CreateUnorderedAccessView` (`+0x40`) on the texture's resource, the
    /// record `{hash, key = view_key(base, 1, first, array, 1, 1),
    /// format}`.
    pub fn create_rw_texture_view(
        &mut self,
        desc: &TextureViewDescriptor,
    ) -> Result<Handle, Error> {
        let texture = self.texture_of(desc.texture)?;
        let resolved = resolve_texture_view(desc, texture.as_ref().map(|(_, word)| word))?;
        let native_desc = texture_unordered_access_view_desc(&resolved)?;
        let mut record = ViewRecord {
            resource: desc.texture,
            format: resolved.format,
            sample_log2: 0,
            subresource: 0,
            element_size: 0,
            hash: 0,
            key: view_key(
                resolved.base_mip,
                1,
                resolved.first_slice,
                resolved.array_size,
                true,
                true,
            ),
        };
        let handle = self.allocate_handle();
        if let Some((resource, _)) = texture.as_ref() {
            let uav = create_unordered_access_view(
                self.device,
                resource,
                &native_desc,
                "CreateRWTextureView",
            )?;
            record.hash = view_resource_hash!(uav);
            self.resources.insert_unordered_access(handle, uav);
        }
        self.views.insert(handle, record);
        Ok(handle)
    }

    /// `pm_dx11::Device::CreateTextureView` (`0x14266aea0`): the descriptor
    /// through [`texture_shader_resource_view_desc`] (`FUN_142673e40`),
    /// `CreateShaderResourceView` (`+0x38`) on the texture's resource, the
    /// record `{hash, key = view_key(base, mip_count, first, array, 1, 0),
    /// format}`.
    pub fn create_texture_view(&mut self, desc: &TextureViewDescriptor) -> Result<Handle, Error> {
        let texture = self.texture_of(desc.texture)?;
        let resolved = resolve_texture_view(desc, texture.as_ref().map(|(_, word)| word))?;
        let native_desc = texture_shader_resource_view_desc(&resolved)?;
        let mut record = ViewRecord {
            resource: desc.texture,
            format: resolved.format,
            sample_log2: 0,
            subresource: 0,
            element_size: 0,
            hash: 0,
            key: view_key(
                resolved.base_mip,
                resolved.mip_count,
                resolved.first_slice,
                resolved.array_size,
                true,
                false,
            ),
        };
        let handle = self.allocate_handle();
        if let Some((resource, _)) = texture.as_ref() {
            let srv = create_shader_resource_view(
                self.device,
                resource,
                &native_desc,
                "CreateTextureView",
            )?;
            record.hash = view_resource_hash!(srv);
            self.resources.insert_shader_resource(handle, srv);
        }
        self.views.insert(handle, record);
        Ok(handle)
    }

    // -- textures and samplers -------------------------------------------

    /// `pm_dx11::Device::CreateTexture` (`0x14266a6e0`): types 0 and 1 call
    /// `CreateTexture1D` (`+0x20`), 2..=7 `CreateTexture2D` (`+0x28`), 8
    /// `CreateTexture3D` (`+0x30`), each with no initial data; the texture
    /// is registered as a `Resource::Texture` whose word is
    /// [`texture_word`]. The record's `format` is the descriptor's format
    /// byte and its `subresource` 0: the client's texture object carries
    /// neither (only a `0x0b` resolve destination does).
    pub fn create_texture(&mut self, desc: &TextureDescriptor) -> Result<Handle, Error> {
        let word = TextureWord::from_u32(texture_word(desc));
        let native: ID3D11Resource = unsafe {
            match desc.kind {
                0 | 1 => {
                    let mut texture = None;
                    self.device
                        .CreateTexture1D(&texture1d_desc(desc)?, None, Some(&mut texture))
                        .map_err(|e| removed(self.device, "CreateTexture1D", e))?;
                    texture
                        .ok_or(Error::MissingObject("ID3D11Texture1D"))?
                        .cast()
                        .map_err(|e| Error::windows("ID3D11Texture1D as ID3D11Resource", e))?
                }
                2..=7 => {
                    let mut texture = None;
                    self.device
                        .CreateTexture2D(&texture2d_desc(desc)?, None, Some(&mut texture))
                        .map_err(|e| removed(self.device, "CreateTexture2D", e))?;
                    texture
                        .ok_or(Error::MissingObject("ID3D11Texture2D"))?
                        .cast()
                        .map_err(|e| Error::windows("ID3D11Texture2D as ID3D11Resource", e))?
                }
                8 => {
                    let mut texture = None;
                    self.device
                        .CreateTexture3D(&texture3d_desc(desc)?, None, Some(&mut texture))
                        .map_err(|e| removed(self.device, "CreateTexture3D", e))?;
                    texture
                        .ok_or(Error::MissingObject("ID3D11Texture3D"))?
                        .cast()
                        .map_err(|e| Error::windows("ID3D11Texture3D as ID3D11Resource", e))?
                }
                other => return Err(Error::InvalidTextureType(other)),
            }
        };
        let handle = self.allocate_handle();
        self.resources.insert_resource(
            handle,
            Resource::Texture(TextureObject {
                native,
                word,
                format: desc.format,
                subresource: 0,
            }),
        );
        Ok(handle)
    }

    /// `pm_dx11::Device::CreateSampler` (`0x142669510`): the descriptor
    /// through [`sampler_desc`] with `device+0x398`, then
    /// `CreateSamplerState` (`+0xb8`).
    pub fn create_sampler(&mut self, desc: &SamplerDescriptor) -> Result<Handle, Error> {
        let native = create_sampler_state(self.device, &sampler_desc(desc, self.feature_level)?)?;
        let handle = self.allocate_handle();
        self.resources.insert_sampler(handle, native);
        Ok(handle)
    }

    // -- destruction ------------------------------------------------

    /// `pm_dx11`'s per-type destroy belt (`FUN_14266b580..be10`): release
    /// the native object behind `handle` — dropping its row releases the
    /// COM reference — and remove the row from every table that owns it.
    /// An unknown handle is an error, never a guessed release.
    pub fn destroy_object(&mut self, handle: Handle) -> Result<(), Error> {
        let mut known = false;
        known |= self.buffers.remove(&handle).is_some();
        known |= self.shaders.remove(&handle).is_some();
        known |= self.pipelines.remove(&handle).is_some();
        known |= self.views.remove(&handle).is_some();
        let tables = &mut self.resources;
        known |= tables.resources.remove(&handle).is_some();
        known |= tables.render_targets.remove(&handle).is_some();
        known |= tables.depth_stencils.remove(&handle).is_some();
        known |= tables.shader_resources.remove(&handle).is_some();
        known |= tables.unordered_accesss.remove(&handle).is_some();
        known |= tables.samplers.remove(&handle).is_some();
        known |= tables.input_layouts.remove(&handle).is_some();
        known |= tables.vertex_shaders.remove(&handle).is_some();
        known |= tables.pixel_shaders.remove(&handle).is_some();
        known |= tables.depth_stencil_states.remove(&handle).is_some();
        known |= tables.blend_states.remove(&handle).is_some();
        known |= tables.rasterizer_states.remove(&handle).is_some();
        known |= tables.queries.remove(&handle).is_some();
        known |= tables.pipelines.remove(&handle).is_some();
        known |= tables.render_states.remove(&handle).is_some();
        known |= tables.compute_states.remove(&handle).is_some();
        if known {
            Ok(())
        } else {
            Err(Error::UnknownHandle(handle))
        }
    }

    /// The belt's constant-range row, keyed by the range id rather than a
    /// handle: dropping the row releases its upload buffer.
    pub fn destroy_constant_range(&mut self, id: u32) -> Option<ConstantRange> {
        self.constant_ranges.remove(&id)
    }
}

/// `SyncBufferForUsage`'s `bump` (`0x142678535..0x142678560`): the buffer's
/// stamp and the matched row's low 24 bits both become the buffer's old
/// stamp plus one.
fn advance_epoch(state: &mut BufferState, index: usize) {
    let next = state.stamp_14.wrapping_add(1) & STAMP_MASK;
    state.stamp_14 = (state.stamp_14 & !STAMP_MASK) | next;
    if let Some(row) = state.rows.get_mut(index) {
        row.stamp = (row.stamp & !STAMP_MASK) | next;
    }
}

// ---------------------------------------------------------------------------
// D3D11 call sites
// ---------------------------------------------------------------------------

/// The client re-reads `GetDeviceRemovedReason` (`+0x138`) when a creator
/// fails with `0x887A0005` and logs that instead.
fn removed(device: &ID3D11Device, call: &'static str, source: windows::core::Error) -> Error {
    if source.code().0 == DEVICE_REMOVED_HRESULT {
        return match unsafe { device.GetDeviceRemovedReason() } {
            Ok(()) => Error::windows(call, source),
            Err(reason) => Error::windows("ID3D11Device::GetDeviceRemovedReason", reason),
        };
    }
    Error::windows(call, source)
}

fn create_native_buffer(
    device: &ID3D11Device,
    desc: &D3D11_BUFFER_DESC,
    call: &'static str,
) -> Result<ID3D11Buffer, Error> {
    let mut out = None;
    unsafe { device.CreateBuffer(desc, None, Some(&mut out)) }
        .map_err(|e| removed(device, call, e))?;
    out.ok_or(Error::MissingObject(call))
}

fn create_input_layout(
    device: &ID3D11Device,
    elements: &[D3D11_INPUT_ELEMENT_DESC],
    bytecode: &[u8],
) -> Result<ID3D11InputLayout, Error> {
    let mut out = None;
    unsafe { device.CreateInputLayout(elements, bytecode, Some(&mut out)) }
        .map_err(|e| removed(device, "CreateInputLayout", e))?;
    out.ok_or(Error::MissingObject("ID3D11InputLayout"))
}

fn create_blend_state(
    device: &ID3D11Device,
    desc: &D3D11_BLEND_DESC,
) -> Result<ID3D11BlendState, Error> {
    let mut out = None;
    unsafe { device.CreateBlendState(desc, Some(&mut out)) }
        .map_err(|e| removed(device, "CreateBlendState", e))?;
    out.ok_or(Error::MissingObject("ID3D11BlendState"))
}

fn create_rasterizer_state(
    device: &ID3D11Device,
    desc: &D3D11_RASTERIZER_DESC,
) -> Result<ID3D11RasterizerState, Error> {
    let mut out = None;
    unsafe { device.CreateRasterizerState(desc, Some(&mut out)) }
        .map_err(|e| removed(device, "CreateRasterizerState", e))?;
    out.ok_or(Error::MissingObject("ID3D11RasterizerState"))
}

fn create_depth_stencil_state(
    device: &ID3D11Device,
    desc: &D3D11_DEPTH_STENCIL_DESC,
) -> Result<ID3D11DepthStencilState, Error> {
    let mut out = None;
    unsafe { device.CreateDepthStencilState(desc, Some(&mut out)) }
        .map_err(|e| removed(device, "CreateDepthStencilState", e))?;
    out.ok_or(Error::MissingObject("ID3D11DepthStencilState"))
}

fn create_sampler_state(
    device: &ID3D11Device,
    desc: &D3D11_SAMPLER_DESC,
) -> Result<ID3D11SamplerState, Error> {
    let mut out = None;
    unsafe { device.CreateSamplerState(desc, Some(&mut out)) }
        .map_err(|e| removed(device, "CreateSamplerState", e))?;
    out.ok_or(Error::MissingObject("ID3D11SamplerState"))
}

fn create_shader_resource_view(
    device: &ID3D11Device,
    resource: &ID3D11Resource,
    desc: &D3D11_SHADER_RESOURCE_VIEW_DESC,
    call: &'static str,
) -> Result<ID3D11ShaderResourceView, Error> {
    let mut out = None;
    unsafe { device.CreateShaderResourceView(resource, Some(desc), Some(&mut out)) }
        .map_err(|e| removed(device, call, e))?;
    out.ok_or(Error::MissingObject("ID3D11ShaderResourceView"))
}

fn create_unordered_access_view(
    device: &ID3D11Device,
    resource: &ID3D11Resource,
    desc: &D3D11_UNORDERED_ACCESS_VIEW_DESC,
    call: &'static str,
) -> Result<ID3D11UnorderedAccessView, Error> {
    let mut out = None;
    unsafe { device.CreateUnorderedAccessView(resource, Some(desc), Some(&mut out)) }
        .map_err(|e| removed(device, call, e))?;
    out.ok_or(Error::MissingObject("ID3D11UnorderedAccessView"))
}

fn create_render_target_view(
    device: &ID3D11Device,
    resource: &ID3D11Resource,
    desc: &D3D11_RENDER_TARGET_VIEW_DESC,
) -> Result<ID3D11RenderTargetView, Error> {
    let mut out = None;
    unsafe { device.CreateRenderTargetView(resource, Some(desc), Some(&mut out)) }
        .map_err(|e| removed(device, "CreateRenderTargetView", e))?;
    out.ok_or(Error::MissingObject("ID3D11RenderTargetView"))
}

fn create_depth_stencil_view(
    device: &ID3D11Device,
    resource: &ID3D11Resource,
    desc: &D3D11_DEPTH_STENCIL_VIEW_DESC,
) -> Result<ID3D11DepthStencilView, Error> {
    let mut out = None;
    unsafe { device.CreateDepthStencilView(resource, Some(desc), Some(&mut out)) }
        .map_err(|e| removed(device, "CreateDepthStencilView", e))?;
    out.ok_or(Error::MissingObject("ID3D11DepthStencilView"))
}

/// A buffer as the `ID3D11Resource` the view creators and the context
/// calls take.
fn buffer_resource(buffer: &ID3D11Buffer) -> Result<ID3D11Resource, Error> {
    buffer
        .cast()
        .map_err(|e| Error::windows("ID3D11Buffer as ID3D11Resource", e))
}

/// Map `buffer` and return the `ID3D11Resource` mapped with it, so the
/// unmap needs no second fallible cast (the client's Map/Unmap pair
/// `FUN_1426781b0` operates on the one resource).
fn map_resource(
    ctx: &ID3D11DeviceContext,
    resource: &ID3D11Buffer,
    kind: D3D11_MAP,
) -> Result<(ID3D11Resource, D3D11_MAPPED_SUBRESOURCE), Error> {
    let resource: ID3D11Resource = resource
        .cast()
        .map_err(|e| Error::windows("ID3D11Buffer as ID3D11Resource", e))?;
    let mut mapped = D3D11_MAPPED_SUBRESOURCE::default();
    unsafe { ctx.Map(&resource, 0, kind, 0, Some(&mut mapped)) }
        .map_err(|e| Error::windows("ID3D11DeviceContext::Map", e))?;
    if mapped.pData.is_null() {
        return Err(Error::MissingObject("D3D11_MAPPED_SUBRESOURCE pData"));
    }
    Ok((resource, mapped))
}

fn unmap_resource(ctx: &ID3D11DeviceContext, resource: &ID3D11Resource) {
    unsafe { ctx.Unmap(resource, 0) };
}

/// The client's `memcpy` (`FUN_142efe2b0`) into a mapped buffer.
fn copy_to_mapped(mapped: &D3D11_MAPPED_SUBRESOURCE, bytes: &[u8]) {
    unsafe {
        std::ptr::copy_nonoverlapping(bytes.as_ptr(), mapped.pData.cast::<u8>(), bytes.len())
    };
}

fn copy_resource(
    ctx: &ID3D11DeviceContext,
    destination: &ID3D11Buffer,
    source: &ID3D11Buffer,
) -> Result<(), Error> {
    let destination: ID3D11Resource = destination
        .cast()
        .map_err(|e| Error::windows("ID3D11Buffer as ID3D11Resource", e))?;
    let source: ID3D11Resource = source
        .cast()
        .map_err(|e| Error::windows("ID3D11Buffer as ID3D11Resource", e))?;
    unsafe { ctx.CopyResource(&destination, &source) };
    Ok(())
}

fn copy_subresource_region(
    ctx: &ID3D11DeviceContext,
    destination: &ID3D11Buffer,
    source: &ID3D11Buffer,
    region: &D3D11_BOX,
) -> Result<(), Error> {
    let destination: ID3D11Resource = destination
        .cast()
        .map_err(|e| Error::windows("ID3D11Buffer as ID3D11Resource", e))?;
    let source: ID3D11Resource = source
        .cast()
        .map_err(|e| Error::windows("ID3D11Buffer as ID3D11Resource", e))?;
    unsafe { ctx.CopySubresourceRegion(&destination, 0, 0, 0, 0, &source, 0, Some(region)) };
    Ok(())
}

#[cfg(test)]
mod tests {
    use super::*;
    use std::error::Error as _;

    use windows::Win32::Graphics::Direct3D11::{
        D3D11_INPUT_PER_INSTANCE_DATA, D3D11_MAP_WRITE_DISCARD, D3D11_MAP_WRITE_NO_OVERWRITE,
    };

    fn buffer(memory: u8, bind: u32, flags2: u32, size: u32, stride: u32) -> BufferDescriptor {
        BufferDescriptor {
            memory,
            bind,
            flags2,
            size,
            stride,
        }
    }

    fn native_desc(
        byte_width: u32,
        usage: i32,
        bind: u32,
        cpu: u32,
        misc: u32,
        stride: u32,
    ) -> D3D11_BUFFER_DESC {
        D3D11_BUFFER_DESC {
            ByteWidth: byte_width,
            Usage: D3D11_USAGE(usage),
            BindFlags: bind,
            CPUAccessFlags: cpu,
            MiscFlags: misc,
            StructureByteStride: stride,
        }
    }

    // -- spec test vector 1 ------------------------------------------------

    #[test]
    fn device_vertex_buffer_is_one_default_row() {
        let desc = buffer(2, 0x2, 0, 0x1000, 0);
        let plan = plan_buffer(&desc, false).unwrap();
        assert_eq!(plan.rows, [0x2]);
        assert_eq!(plan.size, 0x1000);
        assert_eq!(plan.flags2, 0);
        assert_eq!(plan.key, 0xa);
        assert!(!plan.shadow);
        assert!(plan.create_now);
        assert_eq!(
            buffer_desc(0x2, 0x1000, 2, 0).unwrap(),
            native_desc(0x1000, 0, 1, 0, 0, 0)
        );
    }

    // -- spec test vector 2 ------------------------------------------------

    #[test]
    fn device_small_constant_buffer_aligns_and_shadows() {
        let desc = buffer(0, 0x4, 0, 0x3c, 0);
        let plan = plan_buffer(&desc, false).unwrap();
        assert_eq!(plan.rows, [0x4]);
        assert_eq!(plan.size, 0x40);
        assert!(plan.shadow);
        assert!(plan.create_now);
        // The key packs the descriptor's bind mask, bit 2 included
        // (`0x142665a06`: `and $0x3fff` of the descriptor copy's `+4`).
        assert_eq!(plan.key, 0x10);
        assert_eq!(
            buffer_desc(0x4, 0x40, 0, 0).unwrap(),
            native_desc(0x40, 2, 4, 0x1_0000, 0, 0)
        );
    }

    #[test]
    fn device_dynamic_buffer_without_shadow_flag_gets_no_shadow() {
        let desc = buffer(0, 0x1, 1, 0x10, 0);
        let plan = plan_buffer(&desc, false).unwrap();
        assert!(!plan.shadow);
        assert_eq!(plan.key & (1 << 16), 1 << 16);
    }

    #[test]
    fn device_staging_buffer_shadows_and_defers_creation() {
        let desc = buffer(1, 0x210, 0, 0x100, 0);
        let plan = plan_buffer(&desc, false).unwrap();
        assert_eq!(plan.rows, [0x210]);
        assert!(plan.shadow);
        assert!(!plan.create_now);
        assert_eq!(
            buffer_desc(0x210, 0x100, 1, 0).unwrap(),
            native_desc(0x100, 3, 8, 0x3_0000, 0x20, 0)
        );
    }

    // -- spec test vector 3 ------------------------------------------------

    #[test]
    fn device_large_constant_buffer_follows_the_capability_bit() {
        let desc = buffer(0, 0x4, 0, 0x2000, 0);
        let plan = plan_buffer(&desc, false).unwrap();
        assert!(plan.rows.is_empty());
        assert_eq!(plan.flags2, 4);
        assert!(plan.shadow);
        assert!(!plan.create_now);
        let plan = plan_buffer(&desc, true).unwrap();
        assert_eq!(plan.rows, [0x4]);
        assert_eq!(plan.flags2, 0);
        assert_eq!(
            buffer_desc(0x4, 0x2000, 0, 0).unwrap(),
            native_desc(0x2000, 2, 4, 0x1_0000, 0, 0)
        );
        // Exactly 0x1000 bytes is not "above 0x1000".
        let desc = buffer(0, 0x4, 0, 0x1000, 0);
        assert_eq!(plan_buffer(&desc, false).unwrap().rows, [0x4]);
    }

    // -- spec test vector 4 ------------------------------------------------

    #[test]
    fn device_empty_bind_is_result_1() {
        let desc = buffer(2, 0, 0, 0x10, 0);
        assert!(matches!(plan_buffer(&desc, false), Err(Error::NoBindFlags)));
        assert!(matches!(plan_buffer(&desc, true), Err(Error::NoBindFlags)));
    }

    #[test]
    fn device_memory_byte_past_the_tables_is_unread() {
        assert!(matches!(
            plan_buffer(&buffer(4, 1, 0, 8, 0), false),
            Err(Error::UnreadMemoryKind(4))
        ));
        assert!(matches!(
            buffer_desc(1, 8, 4, 0),
            Err(Error::UnreadMemoryKind(4))
        ));
    }

    // -- spec test vector 5 ------------------------------------------------

    #[test]
    fn device_raw_srv_buffer_is_one_row() {
        let desc = buffer(2, 0x210, 0, 0x100, 0);
        let plan = plan_buffer(&desc, false).unwrap();
        assert_eq!(plan.rows, [0x210]);
        assert_eq!(
            buffer_desc(0x210, 0x100, 2, 0).unwrap(),
            native_desc(0x100, 0, 8, 0, 0x20, 0)
        );
    }

    // -- spec test vector 6 ------------------------------------------------

    #[test]
    fn device_indirect_args_buffer_clamps_to_12_bytes() {
        let desc = buffer(2, 0x8, 0, 0x4, 0);
        let plan = plan_buffer(&desc, false).unwrap();
        assert_eq!(plan.rows, [0x8]);
        assert_eq!(
            buffer_desc(0x8, 0x4, 2, 0).unwrap(),
            native_desc(12, 0, 0, 0, 0x10, 0)
        );
        assert_eq!(buffer_desc(0x8, 0x20, 2, 0).unwrap().ByteWidth, 0x20);
    }

    // -- the split rules of 0x14266583c..0x142665883 -------------------------

    #[test]
    fn device_structured_buffer_splits_off_its_raw_views() {
        // F = 0x2230 (bits 13, 9, 5, 4): bit 5 splits the mask into the
        // structured part `f & ~0x201b` (bits 9, 5) and the low part
        // `f & 0x201b | (f & 0x10 ? F & 0x600 : 0)` (bits 13, 4 | bit 9).
        let desc = buffer(2, 0x2230, 0, 0x100, 0);
        let plan = plan_buffer(&desc, false).unwrap();
        assert_eq!(plan.rows, [0x220, 0x2210]);
        assert_eq!(
            buffer_desc(0x220, 0x100, 2, 0).unwrap(),
            native_desc(0x100, 0, 8, 0, 0x40, 0)
        );
        assert_eq!(
            buffer_desc(0x2210, 0x100, 2, 0).unwrap(),
            native_desc(0x100, 0, 0x18, 0, 0x20, 0)
        );
    }

    #[test]
    fn device_constant_and_render_target_buffer_gets_three_rows() {
        // F = 0x2414: the constant row, then `r & 0x2400 == 0x2400` moves
        // 0x2000 into its own row and leaves 0x410.
        let desc = buffer(2, 0x2414, 0, 0x100, 0);
        let plan = plan_buffer(&desc, false).unwrap();
        assert_eq!(plan.rows, [0x4, 0x2000, 0x410]);
        assert!(
            plan.create_now,
            "without the suppress bit every row is created"
        );
        // The suppress bit matters only past one row: `n == 1` creates
        // whatever `flags2` says.
        let desc = buffer(2, 0x2414, 2, 0x100, 0);
        assert!(!plan_buffer(&desc, false).unwrap().create_now);
        let desc = buffer(2, 0x2, 2, 0x100, 0);
        assert!(plan_buffer(&desc, false).unwrap().create_now);
        // F = 0x2634: with bit 4 set the low part also takes `F & 0x600`.
        let desc = buffer(2, 0x2634, 0, 0x100, 0);
        let plan = plan_buffer(&desc, false).unwrap();
        assert_eq!(plan.rows, [0x4, 0x620, 0x2000, 0x610]);
    }

    #[test]
    fn device_uav_and_structured_rows_split_the_0x2400_pair() {
        // F = 0x2420 (bits 13, 10, 5): the structured part keeps bit 10, the
        // low part is bit 13 alone, so the 0x2400 pair never forms.
        let desc = buffer(2, 0x2420, 0, 0x100, 0);
        let plan = plan_buffer(&desc, false).unwrap();
        assert_eq!(plan.rows, [0x420, 0x2000]);
        // F = 0x2402: no structured bit, so r = 0x2402 carries the pair:
        // one 0x2000 row and the rest.
        let desc = buffer(2, 0x2402, 0, 0x100, 0);
        let plan = plan_buffer(&desc, false).unwrap();
        assert_eq!(plan.rows, [0x2000, 0x402]);
        assert_eq!(
            buffer_desc(0x2000, 0x100, 2, 0).unwrap(),
            native_desc(0x100, 0, 0x10, 0, 0, 0)
        );
    }

    #[test]
    fn device_buffer_key_packs_memory_bind_and_stride() {
        assert_eq!(buffer_key(3, 0x3fff, 1, 0xffffffff), 0x1fff_ffff);
        assert_eq!(buffer_key(1, 0, 0, 0x10), 1 | 0x20_0000);
        let bytes: [u8; 0x18] = [
            2, 0, 0, 0, 0x10, 0x00, 0x00, 0x20, 0, 0, 0, 0, 0x00, 0x10, 0, 0, 0x40, 0, 0, 0, 0, 0,
            0, 0,
        ];
        assert_eq!(
            BufferDescriptor::from_bytes(&bytes),
            buffer(2, 0x2000_0010, 0, 0x1000, 0x40)
        );
    }

    // -- spec test vectors 7 -----------------------------------------------

    fn code_object(version: u32, length: u32, relative: i32, code: &[u8]) -> Vec<u8> {
        let mut object = vec![0u8; 0x38];
        object[0..4].copy_from_slice(&version.to_le_bytes());
        object[0x30..0x34].copy_from_slice(&length.to_le_bytes());
        object[0x34..0x38].copy_from_slice(&relative.to_le_bytes());
        object.extend_from_slice(code);
        object
    }

    #[test]
    fn device_shader_bytecode_follows_the_relative_offset() {
        let object = code_object(3, 0x10, 0x10, &[0xab; 0x40]);
        let bytecode = shader_bytecode(&object).unwrap();
        assert_eq!(bytecode.len(), 0x10);
        assert_eq!(bytecode.as_ptr(), object[0x44..].as_ptr());
        assert!(bytecode.iter().all(|byte| *byte == 0xab));
        let negative = code_object(3, 4, -0x10, &[0xcd; 8]);
        // 0x34 - 0x10 = 0x24 is inside the code object's header.
        assert_eq!(shader_bytecode(&negative).unwrap(), &[0, 0, 0, 0]);
        let beyond = code_object(3, 0x100, 0x10, &[0xab; 0x40]);
        assert!(matches!(
            shader_bytecode(&beyond),
            Err(Error::MissingObject(_))
        ));
    }

    #[test]
    fn device_shader_version_2_is_rejected() {
        let object = code_object(2, 0x10, 0x10, &[0xab; 0x40]);
        assert!(matches!(
            shader_bytecode(&object),
            Err(Error::InvalidShaderVersion(2))
        ));
        assert_eq!(ShaderKind::from_u8(6), Some(ShaderKind::Pixel));
        assert_eq!(ShaderKind::from_u8(4), None);
        assert!(ShaderKind::Vertex.keeps_bytecode());
        assert!(ShaderKind::Geometry.keeps_bytecode());
        assert!(!ShaderKind::Pixel.keeps_bytecode());
    }

    #[test]
    fn device_map_kinds_match_the_sdk_constants() {
        assert_eq!(SYNC_MAP_KIND, D3D11_MAP_WRITE_NO_OVERWRITE);
        assert_eq!(UPLOAD_MAP_KIND, D3D11_MAP_WRITE_DISCARD);
    }

    // -- spec test vector 8 ------------------------------------------------

    #[test]
    fn device_input_layout_uses_attr_for_nameless_elements() {
        let texcoord = c"TEXCOORD";
        let elements = [
            InputElement {
                index_when_name_null: 0,
                format: 0x1f,
                aligned_byte_offset: 0,
                name: None,
                index_when_name: u32::MAX,
            },
            InputElement {
                index_when_name_null: 9,
                format: 0x19,
                aligned_byte_offset: 0x10,
                name: Some(texcoord),
                index_when_name: 3,
            },
        ];
        let streams = [InputStream {
            input_slot: 0,
            per_instance: false,
            elements: &elements,
        }];
        let layout = input_elements(&streams).unwrap();
        assert_eq!(layout.len(), 2);
        assert_eq!(
            unsafe { CStr::from_ptr(layout[0].SemanticName.0.cast()) },
            c"Attr"
        );
        assert_eq!(layout[0].SemanticIndex, 0);
        assert_eq!(layout[0].Format, DXGI_FORMAT(28));
        assert_eq!(layout[0].InputSlot, 0);
        assert_eq!(layout[0].AlignedByteOffset, 0);
        assert_eq!(layout[0].InputSlotClass, D3D11_INPUT_CLASSIFICATION(0));
        assert_eq!(layout[0].InstanceDataStepRate, 0);
        assert_eq!(
            unsafe { CStr::from_ptr(layout[1].SemanticName.0.cast()) },
            texcoord
        );
        assert_eq!(layout[1].SemanticIndex, 3);
        assert_eq!(layout[1].Format, DXGI_FORMAT(41));
        assert_eq!(layout[1].AlignedByteOffset, 0x10);
    }

    #[test]
    fn device_per_instance_stream_steps_by_one() {
        let elements = [InputElement {
            index_when_name_null: 2,
            format: 0x1f,
            aligned_byte_offset: 8,
            name: None,
            index_when_name: 0,
        }];
        let streams = [
            InputStream {
                input_slot: 1,
                per_instance: true,
                elements: &elements,
            },
            InputStream {
                input_slot: 0,
                per_instance: false,
                elements: &elements[..],
            },
        ];
        let layout = input_elements(&streams).unwrap();
        assert_eq!(layout[0].InputSlot, 1);
        assert_eq!(layout[0].InputSlotClass, D3D11_INPUT_PER_INSTANCE_DATA);
        assert_eq!(layout[0].InstanceDataStepRate, 1);
        assert_eq!(layout[1].InputSlot, 0);
        assert_eq!(layout[1].InstanceDataStepRate, 0);
        assert_eq!(layout[1].SemanticIndex, 2);
        let bad = [InputElement {
            index_when_name_null: 0,
            format: 0x8a,
            aligned_byte_offset: 0,
            name: None,
            index_when_name: 0,
        }];
        assert!(matches!(
            input_elements(&[InputStream {
                input_slot: 0,
                per_instance: false,
                elements: &bad
            }]),
            Err(Error::UnreadFormat(0x8a))
        ));
    }

    // -- spec test vectors 9 and 10 ------------------------------------------

    #[test]
    fn device_rasterizer_from_zero_bytes() {
        let desc = RasterizerDescriptor::default();
        let native = rasterizer_desc(&desc).unwrap();
        assert_eq!(native.FillMode, D3D11_FILL_MODE(3));
        assert_eq!(native.CullMode, D3D11_CULL_MODE(1));
        assert_eq!(native.FrontCounterClockwise, BOOL(0));
        assert_eq!(native.DepthBias, 0);
        assert_eq!(native.DepthBiasClamp, 0.0);
        assert_eq!(native.SlopeScaledDepthBias, 0.0);
        assert_eq!(native.DepthClipEnable, BOOL(1));
        assert_eq!(native.ScissorEnable, BOOL(1));
        assert_eq!(native.MultisampleEnable, BOOL(0));
        assert_eq!(native.AntialiasedLineEnable, BOOL(0));
        let back = RasterizerDescriptor {
            cull: 2,
            ..RasterizerDescriptor::default()
        };
        assert_eq!(rasterizer_desc(&back).unwrap().CullMode, D3D11_CULL_MODE(3));
        let wire = RasterizerDescriptor {
            fill_wire: 1,
            ..RasterizerDescriptor::default()
        };
        assert_eq!(rasterizer_desc(&wire).unwrap().FillMode, D3D11_FILL_MODE(2));
        let clip = RasterizerDescriptor {
            disable_depth_clip: 1,
            ..RasterizerDescriptor::default()
        };
        assert_eq!(rasterizer_desc(&clip).unwrap().DepthClipEnable, BOOL(0));
        assert!(matches!(
            rasterizer_desc(&RasterizerDescriptor {
                cull: 4,
                ..RasterizerDescriptor::default()
            }),
            Err(Error::UnreadTableIndex { .. })
        ));
    }

    #[test]
    fn device_depth_stencil_from_zero_bytes() {
        // The comparison table `0x143496a78` is `[1..8]`: the byte is the
        // index, so byte 2 is `EQUAL` (3); the spec's vector names `LESS`.
        let desc = DepthStencilDescriptor {
            depth_write: 1,
            depth_func: 2,
            ..DepthStencilDescriptor::default()
        };
        let native = depth_stencil_desc(&desc).unwrap();
        assert_eq!(native.DepthEnable, BOOL(0));
        assert_eq!(native.DepthWriteMask, D3D11_DEPTH_WRITE_MASK(1));
        assert_eq!(native.DepthFunc, D3D11_COMPARISON_FUNC(3));
        assert_eq!(native.StencilEnable, BOOL(0));
        assert_eq!(native.StencilReadMask, 0);
        assert_eq!(native.StencilWriteMask, 0);
        for face in [native.FrontFace, native.BackFace] {
            assert_eq!(face.StencilFailOp, D3D11_STENCIL_OP(1));
            assert_eq!(face.StencilDepthFailOp, D3D11_STENCIL_OP(1));
            assert_eq!(face.StencilPassOp, D3D11_STENCIL_OP(1));
            assert_eq!(face.StencilFunc, D3D11_COMPARISON_FUNC(1));
        }
        let full = DepthStencilDescriptor {
            depth_enable: 1,
            depth_write: 0,
            depth_func: 7,
            stencil_enable: 1,
            stencil_read_mask: 0xff,
            stencil_write_mask: 0x0f,
            front: StencilFace {
                func: 6,
                fail: 2,
                depth_fail: 3,
                pass: 7,
            },
            back: StencilFace {
                func: 4,
                fail: 5,
                depth_fail: 6,
                pass: 7,
            },
            ..DepthStencilDescriptor::default()
        };
        let native = depth_stencil_desc(&full).unwrap();
        assert_eq!(native.DepthEnable, BOOL(1));
        assert_eq!(native.DepthWriteMask, D3D11_DEPTH_WRITE_MASK(0));
        assert_eq!(native.DepthFunc, D3D11_COMPARISON_FUNC(8));
        assert_eq!(native.StencilEnable, BOOL(1));
        assert_eq!(native.StencilReadMask, 0xff);
        assert_eq!(native.StencilWriteMask, 0x0f);
        assert_eq!(native.FrontFace.StencilFunc, D3D11_COMPARISON_FUNC(7));
        assert_eq!(native.FrontFace.StencilFailOp, D3D11_STENCIL_OP(3));
        assert_eq!(native.FrontFace.StencilDepthFailOp, D3D11_STENCIL_OP(4));
        assert_eq!(native.FrontFace.StencilPassOp, D3D11_STENCIL_OP(8));
        assert_eq!(native.BackFace.StencilFunc, D3D11_COMPARISON_FUNC(5));
        assert_eq!(native.BackFace.StencilFailOp, D3D11_STENCIL_OP(6));
        assert_eq!(native.BackFace.StencilDepthFailOp, D3D11_STENCIL_OP(7));
        assert_eq!(native.BackFace.StencilPassOp, D3D11_STENCIL_OP(8));
    }

    #[test]
    fn device_blend_tables() {
        let mut targets = [BlendTarget::default(); 8];
        targets[0] = BlendTarget {
            blend_enable: 1,
            src_blend: 4,
            dest_blend: 5,
            blend_op: 0,
            src_blend_alpha: 1,
            dest_blend_alpha: 1,
            blend_op_alpha: 0,
            write_mask: 0xf,
        };
        targets[7] = BlendTarget {
            src_blend: 11,
            dest_blend: 2,
            blend_op: 4,
            src_blend_alpha: 10,
            dest_blend_alpha: 7,
            blend_op_alpha: 1,
            write_mask: 8,
            ..BlendTarget::default()
        };
        let desc = BlendDescriptor {
            alpha_to_coverage: 1,
            independent_blend: 2,
            targets,
        };
        let native = blend_desc(&desc).unwrap();
        assert_eq!(native.AlphaToCoverageEnable, BOOL(1));
        assert_eq!(native.IndependentBlendEnable, BOOL(2));
        assert_eq!(native.RenderTarget[0].BlendEnable, BOOL(1));
        assert_eq!(native.RenderTarget[0].SrcBlend, D3D11_BLEND(5));
        assert_eq!(native.RenderTarget[0].DestBlend, D3D11_BLEND(6));
        assert_eq!(native.RenderTarget[0].BlendOp, D3D11_BLEND_OP(1));
        assert_eq!(native.RenderTarget[0].SrcBlendAlpha, D3D11_BLEND(2));
        assert_eq!(native.RenderTarget[0].DestBlendAlpha, D3D11_BLEND(2));
        assert_eq!(native.RenderTarget[0].RenderTargetWriteMask, 0xf);
        assert_eq!(native.RenderTarget[7].BlendEnable, BOOL(0));
        assert_eq!(native.RenderTarget[7].SrcBlend, D3D11_BLEND(14));
        assert_eq!(native.RenderTarget[7].DestBlend, D3D11_BLEND(3));
        assert_eq!(native.RenderTarget[7].BlendOp, D3D11_BLEND_OP(5));
        assert_eq!(native.RenderTarget[7].SrcBlendAlpha, D3D11_BLEND(11));
        assert_eq!(native.RenderTarget[7].DestBlendAlpha, D3D11_BLEND(10));
        assert_eq!(native.RenderTarget[7].BlendOpAlpha, D3D11_BLEND_OP(2));
        assert_eq!(native.RenderTarget[7].RenderTargetWriteMask, 8);
        // A zero descriptor maps through the tables: ONE / ADD everywhere.
        assert_eq!(
            native.RenderTarget[1],
            D3D11_RENDER_TARGET_BLEND_DESC {
                BlendEnable: BOOL(0),
                SrcBlend: D3D11_BLEND(1),
                DestBlend: D3D11_BLEND(1),
                BlendOp: D3D11_BLEND_OP(1),
                SrcBlendAlpha: D3D11_BLEND(1),
                DestBlendAlpha: D3D11_BLEND(1),
                BlendOpAlpha: D3D11_BLEND_OP(1),
                RenderTargetWriteMask: 0,
            }
        );
        let bad = BlendDescriptor {
            targets: [BlendTarget {
                src_blend: 12,
                ..BlendTarget::default()
            }; 8],
            ..BlendDescriptor::default()
        };
        assert!(matches!(
            blend_desc(&bad),
            Err(Error::UnreadTableIndex { .. })
        ));
    }

    #[test]
    fn device_topology_table_and_patch_list() {
        assert_eq!(pipeline_topology(0, 0).unwrap(), 1);
        assert_eq!(pipeline_topology(4, 0).unwrap(), 5);
        assert_eq!(pipeline_topology(5, 3).unwrap(), 0x23);
        assert!(matches!(
            pipeline_topology(6, 0),
            Err(Error::UnreadTableIndex {
                table: "topology 0x143496b10",
                index: 6
            })
        ));
    }

    // -- the format tables ---------------------------------------------------

    #[test]
    fn device_format_tables_pin_the_image() {
        assert_eq!(ENGINE_FORMAT_TABLE.len(), FORMAT_TABLE_LEN);
        assert_eq!(ENGINE_FORMAT_TABLE[..64], crate::request::VIEW_FORMAT_TABLE);
        assert_eq!(
            &ENGINE_FORMAT_TABLE[0x40..0x47],
            &[81, 83, 84, 96, 95, 98, 99]
        );
        assert_eq!(
            &ENGINE_FORMAT_TABLE[0x83..0x8a],
            &[55, 40, 45, 45, 20, 103, 0]
        );
        assert_eq!(
            &TYPELESS_FORMAT_TABLE[0x83..0x8a],
            &[53, 39, 44, 44, 19, 0, 0]
        );
        assert_eq!(engine_format(0x1f), Some(DXGI_FORMAT(28)));
        assert_eq!(engine_format(0x8a), None);
        assert_eq!(typeless_format(0x8a), None);
    }

    #[test]
    fn device_depth_flag_bit_selects_the_depth_formats() {
        for byte in 0..0x8a {
            assert_eq!(
                is_depth_stencil_format(byte),
                (0x83..=0x87).contains(&byte),
                "byte 0x{byte:02x}"
            );
        }
        assert!(!is_depth_stencil_format(0x8a));
        assert_eq!(format_flags(0x84), Some(0x2c));
    }

    #[test]
    fn device_plane_format_resolver() {
        assert_eq!(plane_format(0x83, 0), Some(DXGI_FORMAT(56)));
        assert_eq!(plane_format(0x84, 1), Some(DXGI_FORMAT(41)));
        assert_eq!(plane_format(0x85, 0), Some(DXGI_FORMAT(46)));
        assert_eq!(plane_format(0x86, 1), Some(DXGI_FORMAT(47)));
        assert_eq!(plane_format(0x85, 2), Some(DXGI_FORMAT(45)));
        assert_eq!(plane_format(0x87, 0), Some(DXGI_FORMAT(21)));
        assert_eq!(plane_format(0x87, 1), Some(DXGI_FORMAT(22)));
        assert_eq!(plane_format(0x87, 3), Some(DXGI_FORMAT(20)));
        assert_eq!(plane_format(0x88, 1), Some(DXGI_FORMAT(49)));
        assert_eq!(plane_format(0x88, 0), Some(DXGI_FORMAT(61)));
        assert_eq!(plane_format(0x1f, 7), Some(DXGI_FORMAT(28)));
        assert_eq!(plane_format(0x90, 0), None);
    }

    // -- spec test vectors 12 and 13 -------------------------------------------

    fn view(texture: Handle, kind: u8, format: u8) -> TextureViewDescriptor {
        TextureViewDescriptor {
            texture,
            kind,
            format,
            base_mip: 0,
            mip_count: 0,
            first_slice: 0,
            array_size: 0,
            flags: 0,
            plane: 0,
        }
    }

    #[test]
    fn device_render_target_view_of_a_2d_texture() {
        let resolved = resolve_texture_view(&view(1, 2, 0x1f), None).unwrap();
        assert_eq!(
            (
                resolved.kind,
                resolved.format,
                resolved.mip_count,
                resolved.array_size
            ),
            (2, 0x1f, 1, 1)
        );
        let native = render_target_view_desc(&resolved).unwrap();
        assert_eq!(native.Format, DXGI_FORMAT(28));
        assert_eq!(native.ViewDimension, D3D11_RTV_DIMENSION(4));
        assert_eq!(unsafe { native.Anonymous.Texture2D.MipSlice }, 0);
        assert_eq!(
            unsafe { native.Anonymous.Texture2DArray.ArraySize },
            0,
            "zeroed first"
        );
    }

    #[test]
    fn device_depth_stencil_view_of_a_depth_format() {
        let word = TextureWord {
            dim: 2,
            format: 0x84,
            array_minus1: 0,
            mips_minus1: 1,
        };
        let desc = TextureViewDescriptor {
            texture: 1,
            kind: TextureViewDescriptor::KIND_FROM_TEXTURE,
            format: TextureViewDescriptor::FORMAT_FROM_TEXTURE,
            base_mip: 1,
            mip_count: 0,
            first_slice: 0,
            array_size: 0,
            flags: 0xffffffff,
            plane: 0,
        };
        let resolved = resolve_texture_view(&desc, Some(&word)).unwrap();
        assert_eq!((resolved.kind, resolved.format), (2, 0x84));
        assert_eq!((resolved.mip_count, resolved.array_size), (1, 1));
        assert!(is_depth_stencil_format(resolved.format));
        let native = depth_stencil_view_desc(&resolved).unwrap();
        assert_eq!(native.Format, DXGI_FORMAT(40));
        assert_eq!(native.ViewDimension, D3D11_DSV_DIMENSION(3));
        assert_eq!(native.Flags, 3);
        assert_eq!(unsafe { native.Anonymous.Texture2D.MipSlice }, 1);
        assert_eq!(depth_stencil_key(1, 0, 1, 0x84), 0x11 | 0x4000_0000);
        assert_eq!(depth_stencil_key(0, 0, 1, 0) & 0x8000_0000, 0x8000_0000);
    }

    #[test]
    fn device_depth_stencil_view_dimensions() {
        let mut desc = view(1, 3, 0x85);
        desc.first_slice = 4;
        desc.array_size = 6;
        let native = depth_stencil_view_desc(&resolve_texture_view(&desc, None).unwrap()).unwrap();
        assert_eq!(native.ViewDimension, D3D11_DSV_DIMENSION(4));
        assert_eq!(
            unsafe { native.Anonymous.Texture2DArray.FirstArraySlice },
            4
        );
        assert_eq!(unsafe { native.Anonymous.Texture2DArray.ArraySize }, 6);
        desc.kind = 5;
        let native = depth_stencil_view_desc(&resolve_texture_view(&desc, None).unwrap()).unwrap();
        assert_eq!(native.ViewDimension, D3D11_DSV_DIMENSION(6));
        assert_eq!(
            unsafe { native.Anonymous.Texture2DMSArray.FirstArraySlice },
            4
        );
        assert_eq!(unsafe { native.Anonymous.Texture2DMSArray.ArraySize }, 6);
        desc.kind = 4;
        let native = depth_stencil_view_desc(&resolve_texture_view(&desc, None).unwrap()).unwrap();
        assert_eq!(native.ViewDimension, D3D11_DSV_DIMENSION(5));
        desc.kind = 6;
        assert_eq!(
            depth_stencil_view_desc(&resolve_texture_view(&desc, None).unwrap())
                .unwrap()
                .ViewDimension,
            D3D11_DSV_DIMENSION(4)
        );
        desc.kind = 9;
        assert!(matches!(
            depth_stencil_view_desc(&resolve_texture_view(&desc, None).unwrap()),
            Err(Error::InvalidTextureType(9))
        ));
    }

    #[test]
    fn device_render_target_view_dimensions() {
        let mut desc = view(1, 8, 0x21);
        desc.first_slice = 2;
        desc.base_mip = 3;
        let native = render_target_view_desc(&resolve_texture_view(&desc, None).unwrap()).unwrap();
        assert_eq!(native.ViewDimension, D3D11_RTV_DIMENSION(8));
        assert_eq!(unsafe { native.Anonymous.Texture3D.MipSlice }, 3);
        assert_eq!(unsafe { native.Anonymous.Texture3D.FirstWSlice }, 2);
        assert_eq!(unsafe { native.Anonymous.Texture3D.WSize }, u32::MAX);
        desc.kind = 5;
        let native = render_target_view_desc(&resolve_texture_view(&desc, None).unwrap()).unwrap();
        assert_eq!(native.ViewDimension, D3D11_RTV_DIMENSION(7));
        assert_eq!(
            unsafe { native.Anonymous.Texture2DMSArray.FirstArraySlice },
            2
        );
        desc.kind = 4;
        let native = render_target_view_desc(&resolve_texture_view(&desc, None).unwrap()).unwrap();
        assert_eq!(native.ViewDimension, D3D11_RTV_DIMENSION(6));
        desc.kind = 7;
        assert_eq!(
            render_target_view_desc(&resolve_texture_view(&desc, None).unwrap())
                .unwrap()
                .ViewDimension,
            D3D11_RTV_DIMENSION(5)
        );
    }

    #[test]
    fn device_texture_view_sentinels_and_derived_counts() {
        let word = TextureWord {
            dim: 7,
            format: 0x2b,
            array_minus1: 2,
            mips_minus1: 5,
        };
        let desc = TextureViewDescriptor {
            texture: 7,
            kind: TextureViewDescriptor::KIND_FROM_TEXTURE,
            format: TextureViewDescriptor::FORMAT_FROM_TEXTURE,
            base_mip: 2,
            mip_count: 0,
            first_slice: 5,
            array_size: 0,
            flags: 0,
            plane: 0,
        };
        let resolved = resolve_texture_view(&desc, Some(&word)).unwrap();
        assert_eq!((resolved.kind, resolved.format), (7, 0x2b));
        assert_eq!(resolved.mip_count, 4);
        assert_eq!(resolved.array_size, 18 - 5);
        // Without a texture the sentinels stay and the counts are 1.
        let resolved = resolve_texture_view(&desc, None).unwrap();
        assert_eq!((resolved.kind, resolved.format), (9, 0x89));
        assert_eq!(
            (resolved.mip_count, resolved.array_size),
            (1, 1u32.wrapping_sub(5))
        );
        // A 3D texture has one layer; explicit counts pass through.
        let word = TextureWord {
            dim: 8,
            format: 0x21,
            array_minus1: 7,
            mips_minus1: 0,
        };
        let mut desc = view(1, 8, 0x21);
        desc.array_size = 0;
        assert_eq!(
            resolve_texture_view(&desc, Some(&word)).unwrap().array_size,
            1
        );
        desc.array_size = 3;
        desc.mip_count = 2;
        let resolved = resolve_texture_view(&desc, Some(&word)).unwrap();
        assert_eq!((resolved.array_size, resolved.mip_count), (3, 2));
        assert_eq!(texture_layers(&TextureWord::from_u32(0)), 1);
    }

    #[test]
    fn device_texture_shader_resource_view_dimensions() {
        let mut desc = view(1, 7, 0x21);
        desc.first_slice = 6;
        desc.array_size = 12;
        desc.mip_count = 3;
        let native =
            texture_shader_resource_view_desc(&resolve_texture_view(&desc, None).unwrap()).unwrap();
        assert_eq!(native.ViewDimension, D3D_SRV_DIMENSION(10));
        assert_eq!(unsafe { native.Anonymous.TextureCubeArray.NumCubes }, 2);
        assert_eq!(unsafe { native.Anonymous.TextureCubeArray.MipLevels }, 3);
        desc.kind = 5;
        desc.array_size = 4;
        let native =
            texture_shader_resource_view_desc(&resolve_texture_view(&desc, None).unwrap()).unwrap();
        assert_eq!(native.ViewDimension, D3D_SRV_DIMENSION(7));
        assert_eq!(unsafe { native.Anonymous.Texture2DMSArray.ArraySize }, 4);
        desc.kind = 8;
        let native =
            texture_shader_resource_view_desc(&resolve_texture_view(&desc, None).unwrap()).unwrap();
        assert_eq!(native.ViewDimension, D3D_SRV_DIMENSION(8));
        assert_eq!(unsafe { native.Anonymous.Texture3D.MipLevels }, 3);
        // A depth texture reads through its plane's format.
        let mut depth = view(1, 2, 0x84);
        depth.plane = 1;
        let native =
            texture_shader_resource_view_desc(&resolve_texture_view(&depth, None).unwrap())
                .unwrap();
        assert_eq!(native.Format, DXGI_FORMAT(41));
        assert_eq!(native.ViewDimension, D3D_SRV_DIMENSION(4));
        desc.kind = 9;
        assert!(matches!(
            texture_shader_resource_view_desc(&resolve_texture_view(&desc, None).unwrap()),
            Err(Error::InvalidTextureType(9))
        ));
    }

    #[test]
    fn device_texture_unordered_access_view_dimensions() {
        let mut desc = view(1, 8, 0x21);
        desc.first_slice = 1;
        let native =
            texture_unordered_access_view_desc(&resolve_texture_view(&desc, None).unwrap())
                .unwrap();
        assert_eq!(native.ViewDimension, D3D11_UAV_DIMENSION(8));
        assert_eq!(unsafe { native.Anonymous.Texture3D.WSize }, u32::MAX);
        assert_eq!(unsafe { native.Anonymous.Texture3D.FirstWSlice }, 1);
        desc.kind = 1;
        desc.array_size = 5;
        let native =
            texture_unordered_access_view_desc(&resolve_texture_view(&desc, None).unwrap())
                .unwrap();
        assert_eq!(native.ViewDimension, D3D11_UAV_DIMENSION(3));
        assert_eq!(unsafe { native.Anonymous.Texture1DArray.ArraySize }, 5);
        desc.kind = 4;
        assert!(matches!(
            texture_unordered_access_view_desc(&resolve_texture_view(&desc, None).unwrap()),
            Err(Error::InvalidTextureType(4))
        ));
    }

    // -- buffer views -----------------------------------------------------------

    fn buffer_view(kind: u8) -> BufferViewDescriptor {
        BufferViewDescriptor {
            buffer: 1,
            kind,
            first_element: 0x20,
            num_elements: 0x100,
            format: 0x19,
        }
    }

    #[test]
    fn device_raw_buffer_views_divide_by_four() {
        let (srv, size) = buffer_shader_resource_desc(&buffer_view(0)).unwrap();
        assert_eq!(size, 0x10);
        assert_eq!(srv.Format, DXGI_FORMAT(39));
        assert_eq!(srv.ViewDimension, D3D_SRV_DIMENSION(11));
        assert_eq!(unsafe { srv.Anonymous.BufferEx.FirstElement }, 8);
        assert_eq!(unsafe { srv.Anonymous.BufferEx.NumElements }, 0x40);
        assert_eq!(unsafe { srv.Anonymous.BufferEx.Flags }, 1);
        let (uav, size) = buffer_unordered_access_desc(&buffer_view(0)).unwrap();
        assert_eq!(size, 0x10);
        assert_eq!(uav.Format, DXGI_FORMAT(39));
        assert_eq!(uav.ViewDimension, D3D11_UAV_DIMENSION(1));
        assert_eq!(unsafe { uav.Anonymous.Buffer.FirstElement }, 8);
        assert_eq!(unsafe { uav.Anonymous.Buffer.NumElements }, 0x40);
        assert_eq!(unsafe { uav.Anonymous.Buffer.Flags }, 1);
    }

    #[test]
    fn device_structured_and_typed_buffer_views() {
        let (srv, size) = buffer_shader_resource_desc(&buffer_view(1)).unwrap();
        assert_eq!(size, 0x20);
        assert_eq!(srv.Format, DXGI_FORMAT(0));
        assert_eq!(srv.ViewDimension, D3D_SRV_DIMENSION(1));
        assert_eq!(
            unsafe { srv.Anonymous.Buffer.Anonymous1.FirstElement },
            0x20
        );
        assert_eq!(
            unsafe { srv.Anonymous.Buffer.Anonymous2.NumElements },
            0x100
        );
        let (srv, size) = buffer_shader_resource_desc(&buffer_view(2)).unwrap();
        assert_eq!(size, 0x40);
        assert_eq!(srv.Format, DXGI_FORMAT(41));
        let (uav, _) = buffer_unordered_access_desc(&buffer_view(2)).unwrap();
        assert_eq!(uav.Format, DXGI_FORMAT(41));
        assert_eq!(unsafe { uav.Anonymous.Buffer.Flags }, 0);
        let (uav, _) = buffer_unordered_access_desc(&buffer_view(1)).unwrap();
        assert_eq!(uav.Format, DXGI_FORMAT(0));
        assert_eq!(unsafe { uav.Anonymous.Buffer.Flags }, 0);
        assert!(matches!(
            buffer_shader_resource_desc(&buffer_view(3)),
            Err(Error::InvalidBufferViewKind(3))
        ));
        let mut bad = buffer_view(2);
        bad.format = 0x8a;
        assert!(matches!(
            buffer_unordered_access_desc(&bad),
            Err(Error::UnreadFormat(0x8a))
        ));
    }

    // -- textures ------------------------------------------------------------------

    fn texture(kind: u8, flags: u32, format: u8) -> TextureDescriptor {
        TextureDescriptor {
            kind,
            flags,
            format,
            width: 64,
            height: 32,
            depth: 4,
            array_size: 6,
            mip_count: 3,
            sample_log2: 0,
            typeless: 0,
        }
    }

    #[test]
    fn device_texture_words_and_layers() {
        let desc = texture(2, 1, 0x1f);
        assert_eq!(texture_word(&desc), 0x2 | 0x1f << 4 | 5 << 12 | 2 << 23);
        let word = TextureWord::from_u32(texture_word(&desc));
        assert_eq!(
            (word.dim, word.format, word.array_minus1, word.mips_minus1),
            (2, 0x1f, 5, 2)
        );
        let cube = texture(6, 0x24, 0x84);
        assert_eq!(
            texture_layers(&TextureWord::from_u32(texture_word(&cube))),
            36
        );
        let volume = texture(8, 1, 0x1f);
        assert_eq!(
            texture_layers(&TextureWord::from_u32(texture_word(&volume))),
            1
        );
        assert_eq!(
            TextureWord::from_u32(texture_word(&volume)).array_minus1,
            3,
            "a 3D word packs the depth"
        );
        let msaa = TextureDescriptor {
            sample_log2: 2,
            ..texture(2, 1, 0x1f)
        };
        assert_eq!(texture_word(&msaa) >> 27 & 7, 2);
        assert_eq!(texture2d_desc(&msaa).unwrap().SampleDesc.Count, 4);
    }

    #[test]
    fn device_texture_descriptors() {
        let desc = texture(2, 0x25, 0x1f);
        let native = texture2d_desc(&desc).unwrap();
        assert_eq!(
            (
                native.Width,
                native.Height,
                native.MipLevels,
                native.ArraySize
            ),
            (64, 32, 3, 6)
        );
        assert_eq!(native.Format, DXGI_FORMAT(28));
        assert_eq!(native.Usage, D3D11_USAGE(0));
        assert_eq!(native.BindFlags, 0x28);
        assert_eq!(native.CPUAccessFlags, 0);
        assert_eq!(native.MiscFlags, 1);
        assert_eq!(native.SampleDesc.Count, 1);
        let cube = texture(6, 0x2, 0x1f);
        let native = texture2d_desc(&cube).unwrap();
        assert_eq!(native.ArraySize, 36);
        assert_eq!(native.BindFlags, 0x80);
        assert_eq!(native.MiscFlags, 4);
        let depth = texture(2, 4, 0x84);
        let native = texture2d_desc(&depth).unwrap();
        assert_eq!(native.Format, DXGI_FORMAT(40));
        assert_eq!(native.BindFlags, 0x40);
        let depth_srv = texture(2, 5, 0x84);
        let native = texture2d_desc(&depth_srv).unwrap();
        assert_eq!(native.Format, DXGI_FORMAT(39), "depth + SRV binds typeless");
        assert_eq!(native.BindFlags, 0x40 | 8);
        let typeless = TextureDescriptor {
            typeless: 1,
            ..texture(2, 0, 0x1f)
        };
        assert_eq!(texture2d_desc(&typeless).unwrap().Format, DXGI_FORMAT(27));
        let volume = texture3d_desc(&texture(8, 1, 0x1f)).unwrap();
        assert_eq!(
            (volume.Width, volume.Height, volume.Depth, volume.MipLevels),
            (64, 32, 4, 3)
        );
        assert_eq!(volume.Format, DXGI_FORMAT(28));
        assert_eq!(volume.MiscFlags, 0);
        let one = texture1d_desc(&texture(0, 1, 0x1f)).unwrap();
        assert_eq!((one.Width, one.ArraySize, one.MipLevels), (64, 6, 3));
        assert!(matches!(
            texture1d_desc(&texture(2, 1, 0x1f)),
            Err(Error::InvalidTextureType(2))
        ));
        assert!(matches!(
            texture2d_desc(&texture(8, 1, 0x1f)),
            Err(Error::InvalidTextureType(8))
        ));
        assert!(matches!(
            texture3d_desc(&texture(2, 1, 0x1f)),
            Err(Error::InvalidTextureType(2))
        ));
        assert!(matches!(
            texture_format(&texture(2, 1, 0x8a)),
            Err(Error::UnreadFormat(0x8a))
        ));
    }

    // -- samplers ------------------------------------------------------------------

    #[test]
    fn device_sampler_filter_and_addresses() {
        let desc = SamplerDescriptor {
            mip_filter: 1,
            mag_filter: 1,
            min_filter: 0,
            comparison: 1,
            address_u: 0,
            address_v: 1,
            address_w: 4,
            max_anisotropy: 1,
            comparison_func: 2,
            border: 2,
            min_lod: 0.0,
            max_lod: 3.5,
            mip_lod_bias: -0.5,
        };
        let native = sampler_desc(&desc, 0xb000).unwrap();
        assert_eq!(native.Filter, D3D11_FILTER(0x94));
        assert_eq!(native.AddressU, D3D11_TEXTURE_ADDRESS_MODE(1));
        assert_eq!(native.AddressV, D3D11_TEXTURE_ADDRESS_MODE(3));
        assert_eq!(native.AddressW, D3D11_TEXTURE_ADDRESS_MODE(4));
        assert_eq!(native.MaxAnisotropy, 1);
        assert_eq!(native.ComparisonFunc, D3D11_COMPARISON_FUNC(3));
        assert_eq!(native.BorderColor, [1.0, 1.0, 1.0, 1.0]);
        assert_eq!(native.MaxLOD, 3.5);
        assert_eq!(native.MipLODBias, -0.5);
        let native = sampler_desc(&desc, FEATURE_LEVEL_10_0).unwrap();
        assert_eq!(native.MaxLOD, 3.5, "0xa000 is not below 0xa000");
        let native = sampler_desc(&desc, 0x9300).unwrap();
        assert_eq!(native.MaxLOD, f32::MAX);
        let anisotropic = SamplerDescriptor {
            max_anisotropy: 8,
            ..desc
        };
        let native = sampler_desc(&anisotropic, 0xb000).unwrap();
        assert_eq!(native.Filter, D3D11_FILTER(0x55 | 0x80));
        assert_eq!(native.MaxAnisotropy, 8);
        let plain = SamplerDescriptor {
            comparison: 0,
            ..anisotropic
        };
        assert_eq!(
            sampler_desc(&plain, 0xb000).unwrap().Filter,
            D3D11_FILTER(0x55)
        );
        assert_eq!(
            sampler_desc(&SamplerDescriptor::default(), 0xb000)
                .unwrap()
                .Filter,
            D3D11_FILTER(0)
        );
        let bad = SamplerDescriptor {
            address_u: 6,
            ..SamplerDescriptor::default()
        };
        assert!(matches!(
            sampler_desc(&bad, 0xb000),
            Err(Error::UnreadTableIndex { .. })
        ));
        let bad = SamplerDescriptor {
            border: 3,
            ..SamplerDescriptor::default()
        };
        assert!(matches!(
            sampler_desc(&bad, 0xb000),
            Err(Error::UnreadTableIndex { .. })
        ));
    }

    // -- hashes and keys --------------------------------------------------------------

    #[test]
    fn device_hashes() {
        assert_eq!(constant_range_hash(1), 0x514e_28b7);
        assert_eq!(constant_range_hash(0), 0);
        assert_eq!(constant_range_hash(0x1234_5678), 0xe37c_d1bc);
        assert_eq!(fmix64(0), 0);
        assert_eq!(fmix64(1), {
            let mut x = 1u64;
            x = (x ^ (x >> 33)).wrapping_mul(0xff51_afd7_ed55_8ccd);
            x = (x ^ (x >> 33)).wrapping_mul(0xc4ce_b9fe_1a85_ec53);
            x ^= x >> 33;
            (x as u32) ^ (x >> 32) as u32
        });
        assert_eq!(view_key(0, 1, 0, 1, true, true), 0xc000_0000);
        assert_eq!(
            view_key(2, 3, 5, 7, true, false) & 0x3fff_ffff,
            0x2 | 0x40 | 0x500 | 11 << 19
        );
        assert_eq!(view_key(0, 1, 0, 1, true, false) >> 30, 1);
    }

    #[test]
    fn device_errors_display_their_cause() {
        assert!(format!("{}", Error::NoBindFlags).contains("no bind flags"));
        assert!(format!("{}", Error::InvalidShaderVersion(2)).contains('2'));
        assert!(format!("{}", Error::UnknownHandle(0x10)).contains("0x10"));
        assert!(Error::NoBindFlags.source().is_none());
    }

    // -- the creators on a live device (skipped when the host has no D3D11) --

    fn live_device() -> Option<(ID3D11Device, ID3D11DeviceContext)> {
        use windows::Win32::Foundation::HMODULE;
        use windows::Win32::Graphics::Direct3D::{D3D_DRIVER_TYPE_UNKNOWN, D3D_FEATURE_LEVEL};
        use windows::Win32::Graphics::Direct3D11::{
            D3D11CreateDevice, D3D11_CREATE_DEVICE_FLAG, D3D11_SDK_VERSION,
        };
        use windows::Win32::Graphics::Dxgi::{CreateDXGIFactory1, IDXGIAdapter1, IDXGIFactory1};
        let factory: IDXGIFactory1 = match unsafe { CreateDXGIFactory1() } {
            Ok(factory) => factory,
            Err(error) => {
                eprintln!("no D3D11 device here (CreateDXGIFactory1: {error})");
                return None;
            }
        };
        let adapter: IDXGIAdapter1 = match unsafe { factory.EnumAdapters1(0) } {
            Ok(adapter) => adapter,
            Err(error) => {
                eprintln!("no D3D11 device here (EnumAdapters1: {error})");
                return None;
            }
        };
        let levels = [D3D_FEATURE_LEVEL(0xb000), D3D_FEATURE_LEVEL(0xa000)];
        let mut device = None;
        let mut context = None;
        let mut level = D3D_FEATURE_LEVEL(0);
        let created = unsafe {
            D3D11CreateDevice(
                &adapter,
                D3D_DRIVER_TYPE_UNKNOWN,
                HMODULE(0),
                D3D11_CREATE_DEVICE_FLAG(0),
                Some(&levels),
                D3D11_SDK_VERSION,
                Some(&mut device),
                Some(&mut level),
                Some(&mut context),
            )
        };
        if let Err(error) = created {
            eprintln!("no D3D11 device here (D3D11CreateDevice: {error})");
            return None;
        }
        Some((device?, context?))
    }

    #[test]
    fn device_creators_on_a_live_d3d11_device() {
        let Some((device, context)) = live_device() else {
            return;
        };
        let mut resources = DeviceResources::new(&device).with_context(&context);
        resources.set_feature_level(0xb000);

        // Vector 1: one DEFAULT vertex-buffer row.
        let vertex = resources
            .create_buffer(&buffer(2, 0x2, 0, 0x1000, 0))
            .unwrap();
        assert!(matches!(
            resources.resources().resource(vertex),
            Some(Resource::Buffer(object)) if object.sub.len() == 1 && object.sub[0].usage_mask == 2
        ));

        // Vector 2 and 11: a small constant buffer with a shadow; the
        // whole-buffer upload is one sync and the range upload a Map.
        let constants = resources
            .create_buffer(&buffer(0, 0x4, 0, 0x3c, 0))
            .unwrap();
        let row = resources
            .sync_buffer_for_usage(constants, BIND_CONSTANT_BUFFER, false, None)
            .unwrap()
            .unwrap();
        let whole = resources
            .upload_constants(constants, 0x1234_0001_0000_0001, 0, 0x40)
            .unwrap()
            .unwrap();
        assert!(whole == row);
        let shadow = resources.map_buffer(constants, 0).unwrap();
        shadow[0x10] = 0x5a;
        assert_eq!(resources.buffer(constants).unwrap().write_epoch(), 1);
        let range = resources
            .upload_constants(constants, 0x1234_0001_0000_0002, 0x10, 0x10)
            .unwrap()
            .unwrap();
        assert!(range != row);
        // The write epoch is ahead: the next sync with the context uploads
        // the shadow and the epochs meet again.
        let synced = resources
            .sync_buffer_for_usage(constants, BIND_CONSTANT_BUFFER, false, Some(&context))
            .unwrap()
            .unwrap();
        assert!(synced == row);
        let state = resources.buffer(constants).unwrap();
        assert_eq!(state.write_epoch(), state.uploaded_epoch());
        assert_eq!(state.size, 0x40);
        assert_eq!(state.key, 0x10);
        // A bump with the context advances both epochs; the write epoch is
        // then behind, so a range upload copies from the synced row.
        resources
            .sync_buffer_for_usage(constants, BIND_CONSTANT_BUFFER, true, Some(&context))
            .unwrap()
            .unwrap();
        assert_eq!(resources.buffer(constants).unwrap().uploaded_epoch(), 2);
        resources
            .upload_constants(constants, 0x1234_0001_0000_0003, 0, 0x10)
            .unwrap()
            .unwrap();
        // A pending write offers no row without a context (`0x14267822e`);
        // with one, the shadow is uploaded.
        resources.map_buffer(constants, 0).unwrap()[0] = 2;
        assert!(resources
            .sync_buffer_for_usage(constants, BIND_CONSTANT_BUFFER, false, None)
            .unwrap()
            .is_none());
        resources
            .sync_buffer_for_usage(constants, BIND_CONSTANT_BUFFER, false, Some(&context))
            .unwrap()
            .unwrap();
        assert_eq!(resources.buffer(constants).unwrap().uploaded_epoch(), 3);

        // A STAGING buffer creates its row lazily. The translation has no
        // staging case (`0x142665b74` reads `usage_tab[1]` with whatever
        // bind bits the row carries), and D3D11 rejects a bound STAGING
        // buffer, so the row carries only unmapped bits (bit 6).
        let staging = resources
            .create_buffer(&buffer(1, 0x40, 0, 0x100, 0))
            .unwrap();
        assert!(matches!(
            resources.resources().resource(staging),
            Some(Resource::Buffer(object)) if object.sub.is_empty()
        ));
        resources
            .sync_buffer_for_usage(staging, 0x40, false, None)
            .unwrap()
            .unwrap();
        assert!(matches!(
            resources.resources().resource(staging),
            Some(Resource::Buffer(object)) if object.sub.len() == 1
        ));
        assert!(resources
            .sync_buffer_for_usage(0, SYNC_ANY, false, None)
            .unwrap()
            .is_none());
        assert!(matches!(
            resources.sync_buffer_for_usage(0x1234_0000, 4, false, None),
            Err(Error::UnknownHandle(0x1234_0000))
        ));

        // A render pipeline without streams: the three states, no layout.
        let streams: [InputStream<'_>; 0] = [];
        let pipeline = resources
            .create_render_pipeline(&PipelineDescriptor {
                blend: BlendDescriptor::default(),
                rasterizer: RasterizerDescriptor::default(),
                depth_stencil: DepthStencilDescriptor::default(),
                vertex_shader: 0,
                shaders: [0; 5],
                streams: &streams,
                topology: 4,
                control_points: 0,
                stream_output_entry_count: 0,
            })
            .unwrap();
        let pipeline = resources.render_pipeline(pipeline).unwrap();
        assert!(pipeline.input_layout.is_none());
        assert_eq!(pipeline.topology, 5);
        assert!(resources
            .resources()
            .blend_state(pipeline.blend_state)
            .is_some());
        assert!(resources
            .resources()
            .rasterizer_state(pipeline.rasterizer_state)
            .is_some());
        assert!(resources
            .resources()
            .depth_stencil_state(pipeline.depth_stencil_state)
            .is_some());
        assert!(matches!(
            resources.create_render_pipeline(&PipelineDescriptor {
                stream_output_entry_count: 1,
                ..PipelineDescriptor {
                    blend: BlendDescriptor::default(),
                    rasterizer: RasterizerDescriptor::default(),
                    depth_stencil: DepthStencilDescriptor::default(),
                    vertex_shader: 0,
                    shaders: [0; 5],
                    streams: &streams,
                    topology: 4,
                    control_points: 0,
                    stream_output_entry_count: 1,
                }
            }),
            Err(Error::OpenStreamOutput)
        ));

        // A 2D texture with generate-mips flags, its RTV and SRV.
        let texture_desc = TextureDescriptor {
            kind: 2,
            flags: 0x25,
            format: 0x1f,
            width: 8,
            height: 8,
            depth: 1,
            array_size: 1,
            mip_count: 1,
            sample_log2: 0,
            typeless: 0,
        };
        let texture = resources.create_texture(&texture_desc).unwrap();
        let rtv = resources
            .create_render_target_view(&view(texture, 2, 0x1f))
            .unwrap();
        assert!(resources.resources().render_target(rtv).is_some());
        assert_eq!(resources.view(rtv).unwrap().key >> 30, 3);
        let srv = resources
            .create_texture_view(&view(texture, 2, 0x1f))
            .unwrap();
        assert!(resources.resources().shader_resource(srv).is_some());
        assert_eq!(resources.view(srv).unwrap().key >> 30, 1);
        // A texture without the unordered-access bind is rejected by
        // D3D11, as the client's "CreateUnorderedAccessView Failed" log
        // would be.
        let uav_desc = TextureViewDescriptor {
            texture,
            kind: 2,
            format: 0x1f,
            base_mip: 0,
            mip_count: 0,
            first_slice: 0,
            array_size: 0,
            flags: 0,
            plane: 0,
        };
        assert!(matches!(
            resources.create_rw_texture_view(&uav_desc),
            Err(Error::Windows {
                call: "CreateRWTextureView",
                ..
            })
        ));
        let unordered_texture = resources
            .create_texture(&TextureDescriptor {
                flags: 0x3,
                ..texture_desc
            })
            .unwrap();
        let uav = resources
            .create_rw_texture_view(&TextureViewDescriptor {
                texture: unordered_texture,
                ..uav_desc
            })
            .unwrap();
        assert!(resources.resources().unordered_access(uav).is_some());

        // A depth texture bound as SRV and DSV: typeless, read by plane.
        let depth_desc = TextureDescriptor {
            flags: 5,
            format: 0x84,
            ..texture_desc
        };
        let depth = resources.create_texture(&depth_desc).unwrap();
        let dsv = resources
            .create_render_target_view(&view(depth, 2, 0x84))
            .unwrap();
        assert!(resources.resources().depth_stencil(dsv).is_some());
        assert_eq!(resources.view(dsv).unwrap().key & 0xc000_0000, 0x4000_0000);
        let depth_srv = resources
            .create_texture_view(&TextureViewDescriptor {
                plane: 1,
                ..view(depth, 2, 0x84)
            })
            .unwrap();
        assert!(resources.resources().shader_resource(depth_srv).is_some());

        // Buffer views: a raw SRV, a structured SRV and a raw UAV.
        let raw = resources
            .create_buffer(&buffer(2, 0x210, 0, 0x100, 0))
            .unwrap();
        let raw_view = resources
            .create_buffer_view(&BufferViewDescriptor {
                buffer: raw,
                kind: 0,
                first_element: 0x10,
                num_elements: 0x40,
                format: 0,
            })
            .unwrap();
        assert!(resources.resources().shader_resource(raw_view).is_some());
        assert_eq!(resources.view(raw_view).unwrap().element_size, 0x10);
        let structured = resources
            .create_buffer(&buffer(2, 0x220, 0, 0x100, 16))
            .unwrap();
        let structured_view = resources
            .create_buffer_view(&BufferViewDescriptor {
                buffer: structured,
                kind: 1,
                first_element: 0,
                num_elements: 8,
                format: 0,
            })
            .unwrap();
        assert!(resources
            .resources()
            .shader_resource(structured_view)
            .is_some());
        let unordered = resources
            .create_buffer(&buffer(2, 0x610, 0, 0x100, 0))
            .unwrap();
        let unordered_view = resources
            .create_rw_buffer_view(&BufferViewDescriptor {
                buffer: unordered,
                kind: 0,
                first_element: 0,
                num_elements: 0x40,
                format: 0,
            })
            .unwrap();
        assert!(resources
            .resources()
            .unordered_access(unordered_view)
            .is_some());

        // A sampler.
        let sampler = resources
            .create_sampler(&SamplerDescriptor {
                mip_filter: 1,
                mag_filter: 1,
                min_filter: 1,
                ..SamplerDescriptor::default()
            })
            .unwrap();
        assert!(resources.resources().sampler(sampler).is_some());

        // A larger upload recreates the range buffer at the new 16-aligned
        // width instead of capping at the first-seen size.
        let grown = resources
            .upload_constants(constants, 0x1234_0001_0000_0002, 0, 0x30)
            .unwrap()
            .unwrap();
        let range = resources.constant_ranges.get(&2).unwrap();
        assert_eq!(range.byte_width, 0x30);
        assert!(grown == *range.buffer.as_ref().unwrap());
        resources.destroy_constant_range(2).unwrap();
        assert!(resources.constant_ranges.get(&2).is_none());

        // A null-texture depth view packs a non-zero DSV key with no D3D11
        // call, and the destroy belt (`FUN_14266b580..be10`) removes every
        // row it owns.
        let views_before = resources.views.len();
        let mut hollow = Vec::new();
        for _ in 0..4 {
            hollow.push(
                resources
                    .create_render_target_view(&view(0, 2, 0x84))
                    .unwrap(),
            );
        }
        for handle in &hollow {
            let record = resources.view(*handle).unwrap();
            assert_ne!(record.key, 0);
            assert_eq!(record.key & 0xc000_0000, 0x4000_0000);
        }
        assert_eq!(resources.views.len(), views_before + 4);
        for handle in hollow {
            resources.destroy_object(handle).unwrap();
        }
        assert_eq!(resources.views.len(), views_before);
        assert!(matches!(
            resources.destroy_object(0x1234_0000),
            Err(Error::UnknownHandle(0x1234_0000))
        ));
        resources.destroy_object(sampler).unwrap();
        assert!(resources.resources().sampler(sampler).is_none());
        resources.destroy_object(staging).unwrap();
        assert!(resources.buffer(staging).is_none());
        assert!(resources.resources().resource(staging).is_none());
    }
}
