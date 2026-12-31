//! D3D11 rendering backend for the viewer: buffers, textures, depth and the
//! draw loop that consumes `ow_scene` geometry and swap-chain views from
//! `ow_render`.
//!
//! The shaders are embedded from `shaders.hlsl` and compiled at startup with
//! `D3DCompile`; layout and blend/depth/rasterizer state are explicit so the
//! viewer does not depend on the driver defaults.

use std::ffi::{c_void, CString};
use std::fs;
use std::mem::size_of;
use std::ptr;

use bytemuck::{Pod, Zeroable};
use ow_scene::{Scene, SceneTexture, SceneTextureLevel, Vertex};
use windows::core::{s, PCSTR};
use windows::Win32::Foundation::{FALSE, TRUE};
use windows::Win32::Graphics::Direct3D::Fxc::{
    D3DCompile, D3DCOMPILE_ENABLE_STRICTNESS, D3DCOMPILE_OPTIMIZATION_LEVEL3,
};
use windows::Win32::Graphics::Direct3D::{
    ID3DBlob, ID3DInclude, D3D11_SRV_DIMENSION_BUFFER, D3D11_SRV_DIMENSION_TEXTURE2D,
    D3D_PRIMITIVE_TOPOLOGY_TRIANGLELIST,
};
use windows::Win32::Graphics::Direct3D11::{
    ID3D11BlendState, ID3D11Buffer, ID3D11DepthStencilState, ID3D11DepthStencilView, ID3D11Device,
    ID3D11DeviceContext, ID3D11InputLayout, ID3D11PixelShader, ID3D11RasterizerState,
    ID3D11SamplerState, ID3D11ShaderResourceView, ID3D11Texture2D, ID3D11VertexShader,
    D3D11_BIND_CONSTANT_BUFFER, D3D11_BIND_DEPTH_STENCIL, D3D11_BIND_INDEX_BUFFER,
    D3D11_BIND_SHADER_RESOURCE, D3D11_BIND_VERTEX_BUFFER, D3D11_BLEND_DESC, D3D11_BLEND_ONE,
    D3D11_BLEND_OP_ADD, D3D11_BLEND_ZERO, D3D11_BUFFER_DESC, D3D11_BUFFER_SRV, D3D11_BUFFER_SRV_0,
    D3D11_BUFFER_SRV_1, D3D11_CLEAR_DEPTH, D3D11_COLOR_WRITE_ENABLE_ALL, D3D11_COMPARISON_ALWAYS,
    D3D11_COMPARISON_LESS, D3D11_CPU_ACCESS_READ, D3D11_CPU_ACCESS_WRITE, D3D11_CULL_NONE,
    D3D11_DEPTH_STENCILOP_DESC, D3D11_DEPTH_STENCIL_DESC, D3D11_DEPTH_STENCIL_VIEW_DESC,
    D3D11_DEPTH_STENCIL_VIEW_DESC_0, D3D11_DEPTH_WRITE_MASK_ALL, D3D11_DSV_DIMENSION_TEXTURE2D,
    D3D11_FILL_SOLID, D3D11_FILTER_MIN_MAG_MIP_LINEAR, D3D11_INPUT_ELEMENT_DESC,
    D3D11_INPUT_PER_INSTANCE_DATA, D3D11_INPUT_PER_VERTEX_DATA, D3D11_MAPPED_SUBRESOURCE,
    D3D11_MAP_READ, D3D11_MAP_WRITE_DISCARD, D3D11_RASTERIZER_DESC, D3D11_RENDER_TARGET_BLEND_DESC,
    D3D11_RESOURCE_MISC_BUFFER_STRUCTURED, D3D11_SAMPLER_DESC, D3D11_SHADER_RESOURCE_VIEW_DESC,
    D3D11_SHADER_RESOURCE_VIEW_DESC_0, D3D11_STENCIL_OP_KEEP, D3D11_SUBRESOURCE_DATA,
    D3D11_TEX2D_DSV, D3D11_TEX2D_SRV, D3D11_TEXTURE2D_DESC, D3D11_TEXTURE_ADDRESS_WRAP,
    D3D11_USAGE_DEFAULT, D3D11_USAGE_DYNAMIC, D3D11_USAGE_IMMUTABLE, D3D11_USAGE_STAGING,
    D3D11_VIEWPORT,
};
use windows::Win32::Graphics::Dxgi::Common::{
    DXGI_FORMAT, DXGI_FORMAT_B8G8R8A8_UNORM, DXGI_FORMAT_D32_FLOAT, DXGI_FORMAT_R16G16B16A16_FLOAT,
    DXGI_FORMAT_R16_UNORM, DXGI_FORMAT_R32G32B32A32_FLOAT, DXGI_FORMAT_R32G32B32_FLOAT,
    DXGI_FORMAT_R32G32_FLOAT, DXGI_FORMAT_R32_UINT, DXGI_FORMAT_R8G8B8A8_UINT,
    DXGI_FORMAT_R8G8B8A8_UNORM, DXGI_FORMAT_R8G8B8A8_UNORM_SRGB, DXGI_FORMAT_UNKNOWN,
    DXGI_SAMPLE_DESC,
};

const VERTEX_STRIDE: u32 = 40;
const INSTANCE_STRIDE: u32 = 64;
const JOINT_STRIDE: u32 = 64;
const IDENTITY_JOINT: [[f32; 4]; 4] = [
    [1.0, 0.0, 0.0, 0.0],
    [0.0, 1.0, 0.0, 0.0],
    [0.0, 0.0, 1.0, 0.0],
    [0.0, 0.0, 0.0, 1.0],
];

#[derive(Clone, Copy)]
pub struct DrawParams {
    pub view_proj: [[f32; 4]; 4],
    pub eye: [f32; 3],
    pub clear_color: [f32; 4],
}

#[repr(C)]
#[derive(Clone, Copy, Pod, Zeroable)]
struct FrameConstants {
    view_proj: [[f32; 4]; 4],
    eye_pos: [f32; 4],
    sun_dir: [f32; 4],
    params: [f32; 4],
}

pub struct Renderer {
    width: u32,
    height: u32,
    vertex_buffer: ID3D11Buffer,
    index_buffer: ID3D11Buffer,
    instance_buffer: ID3D11Buffer,
    instance_cap: usize,
    joint_buffer: ID3D11Buffer,
    joint_srv: ID3D11ShaderResourceView,
    joint_cap: usize,
    constant_buffer: ID3D11Buffer,
    input_layout: ID3D11InputLayout,
    vertex_shader: ID3D11VertexShader,
    pixel_shader: ID3D11PixelShader,
    sampler: ID3D11SamplerState,
    rasterizer: ID3D11RasterizerState,
    depth_stencil_state: ID3D11DepthStencilState,
    blend_state: ID3D11BlendState,
    _depth_texture: ID3D11Texture2D,
    depth_view: ID3D11DepthStencilView,
    textures: Vec<ID3D11ShaderResourceView>,
}

impl Renderer {
    pub fn new(
        device: &ID3D11Device,
        context: &ID3D11DeviceContext,
        width: u32,
        height: u32,
        scene: &Scene,
    ) -> Result<Self, String> {
        let width = width.max(1);
        let height = height.max(1);

        let vertex_buffer = create_vertex_buffer(device, &scene.vertices)?;
        let index_buffer = create_index_buffer(device, &scene.indices)?;
        let instance_cap = scene.instances.len().max(1);
        let instance_buffer = create_dynamic_buffer(
            device,
            (instance_cap * INSTANCE_STRIDE as usize) as u32,
            D3D11_BIND_VERTEX_BUFFER.0 as u32,
            0,
            0,
        )?;
        upload_instances(context, &instance_buffer, instance_cap, &scene.instances)?;

        let joint_cap = required_joint_count(scene);
        let joint_buffer = create_dynamic_buffer(
            device,
            (joint_cap * JOINT_STRIDE as usize) as u32,
            D3D11_BIND_SHADER_RESOURCE.0 as u32,
            D3D11_RESOURCE_MISC_BUFFER_STRUCTURED.0 as u32,
            16,
        )?;
        let joint_srv = create_joint_srv(device, &joint_buffer, joint_cap)?;
        upload_joints(context, &joint_buffer, joint_cap, &scene.joints)?;

        let constant_buffer = create_dynamic_buffer(
            device,
            size_of::<FrameConstants>() as u32,
            D3D11_BIND_CONSTANT_BUFFER.0 as u32,
            0,
            0,
        )?;

        let source = include_str!("shaders.hlsl");
        let vs_blob = compile_shader(source, "VSMain", "vs_5_0")?;
        let ps_blob = compile_shader(source, "PSMain", "ps_5_0")?;
        let vs_bytes = blob_bytes(&vs_blob);
        let ps_bytes = blob_bytes(&ps_blob);

        let mut vertex_shader: Option<ID3D11VertexShader> = None;
        let mut pixel_shader: Option<ID3D11PixelShader> = None;
        let mut input_layout: Option<ID3D11InputLayout> = None;
        unsafe {
            device
                .CreateVertexShader(vs_bytes, None, Some(&mut vertex_shader))
                .map_err(|e| format!("CreateVertexShader failed: {e}"))?;
            device
                .CreatePixelShader(ps_bytes, None, Some(&mut pixel_shader))
                .map_err(|e| format!("CreatePixelShader failed: {e}"))?;
            let elements = input_elements();
            device
                .CreateInputLayout(&elements, vs_bytes, Some(&mut input_layout))
                .map_err(|e| format!("CreateInputLayout failed: {e}"))?;
        }

        let mut sampler: Option<ID3D11SamplerState> = None;
        let mut rasterizer: Option<ID3D11RasterizerState> = None;
        let mut depth_stencil_state: Option<ID3D11DepthStencilState> = None;
        let mut blend_state: Option<ID3D11BlendState> = None;
        unsafe {
            let sampler_desc = D3D11_SAMPLER_DESC {
                Filter: D3D11_FILTER_MIN_MAG_MIP_LINEAR,
                AddressU: D3D11_TEXTURE_ADDRESS_WRAP,
                AddressV: D3D11_TEXTURE_ADDRESS_WRAP,
                AddressW: D3D11_TEXTURE_ADDRESS_WRAP,
                MipLODBias: 0.0,
                MaxAnisotropy: 1,
                ComparisonFunc: D3D11_COMPARISON_ALWAYS,
                BorderColor: [0.0; 4],
                MinLOD: 0.0,
                MaxLOD: f32::MAX,
            };
            device
                .CreateSamplerState(&sampler_desc, Some(&mut sampler))
                .map_err(|e| format!("CreateSamplerState failed: {e}"))?;

            let rasterizer_desc = D3D11_RASTERIZER_DESC {
                FillMode: D3D11_FILL_SOLID,
                CullMode: D3D11_CULL_NONE,
                FrontCounterClockwise: FALSE,
                DepthBias: 0,
                DepthBiasClamp: 0.0,
                SlopeScaledDepthBias: 0.0,
                DepthClipEnable: TRUE,
                ScissorEnable: FALSE,
                MultisampleEnable: FALSE,
                AntialiasedLineEnable: FALSE,
            };
            device
                .CreateRasterizerState(&rasterizer_desc, Some(&mut rasterizer))
                .map_err(|e| format!("CreateRasterizerState failed: {e}"))?;

            let stencil_op = D3D11_DEPTH_STENCILOP_DESC {
                StencilFailOp: D3D11_STENCIL_OP_KEEP,
                StencilDepthFailOp: D3D11_STENCIL_OP_KEEP,
                StencilPassOp: D3D11_STENCIL_OP_KEEP,
                StencilFunc: D3D11_COMPARISON_ALWAYS,
            };
            let depth_desc = D3D11_DEPTH_STENCIL_DESC {
                DepthEnable: TRUE,
                DepthWriteMask: D3D11_DEPTH_WRITE_MASK_ALL,
                DepthFunc: D3D11_COMPARISON_LESS,
                StencilEnable: FALSE,
                StencilReadMask: 0xff,
                StencilWriteMask: 0xff,
                FrontFace: stencil_op,
                BackFace: stencil_op,
            };
            device
                .CreateDepthStencilState(&depth_desc, Some(&mut depth_stencil_state))
                .map_err(|e| format!("CreateDepthStencilState failed: {e}"))?;

            let mut blend_desc = D3D11_BLEND_DESC::default();
            blend_desc.RenderTarget[0] = D3D11_RENDER_TARGET_BLEND_DESC {
                BlendEnable: FALSE,
                SrcBlend: D3D11_BLEND_ONE,
                DestBlend: D3D11_BLEND_ZERO,
                BlendOp: D3D11_BLEND_OP_ADD,
                SrcBlendAlpha: D3D11_BLEND_ONE,
                DestBlendAlpha: D3D11_BLEND_ZERO,
                BlendOpAlpha: D3D11_BLEND_OP_ADD,
                RenderTargetWriteMask: D3D11_COLOR_WRITE_ENABLE_ALL.0 as u8,
            };
            device
                .CreateBlendState(&blend_desc, Some(&mut blend_state))
                .map_err(|e| format!("CreateBlendState failed: {e}"))?;
        }

        let (depth_texture, depth_view) = create_depth_resources(device, width, height)?;

        let mut textures = Vec::with_capacity(scene.textures.len().max(1));
        for texture in &scene.textures {
            textures.push(upload_texture(device, texture)?);
        }
        if textures.is_empty() {
            textures.push(upload_texture(device, &SceneTexture::white())?);
        }

        Ok(Self {
            width,
            height,
            vertex_buffer,
            index_buffer,
            instance_buffer,
            instance_cap,
            joint_buffer,
            joint_srv,
            joint_cap,
            constant_buffer,
            input_layout: input_layout.ok_or("CreateInputLayout returned no layout")?,
            vertex_shader: vertex_shader.ok_or("CreateVertexShader returned no shader")?,
            pixel_shader: pixel_shader.ok_or("CreatePixelShader returned no shader")?,
            sampler: sampler.ok_or("CreateSamplerState returned no state")?,
            rasterizer: rasterizer.ok_or("CreateRasterizerState returned no state")?,
            depth_stencil_state: depth_stencil_state
                .ok_or("CreateDepthStencilState returned no state")?,
            blend_state: blend_state.ok_or("CreateBlendState returned no state")?,
            _depth_texture: depth_texture,
            depth_view,
            textures,
        })
    }

    pub fn resize(
        &mut self,
        device: &ID3D11Device,
        _context: &ID3D11DeviceContext,
        width: u32,
        height: u32,
    ) -> Result<(), String> {
        let width = width.max(1);
        let height = height.max(1);
        let (depth_texture, depth_view) = create_depth_resources(device, width, height)?;
        self._depth_texture = depth_texture;
        self.depth_view = depth_view;
        self.width = width;
        self.height = height;
        Ok(())
    }

    pub fn update_joints(&mut self, context: &ID3D11DeviceContext, joints: &[[[f32; 4]; 4]]) {
        let _ = upload_joints(context, &self.joint_buffer, self.joint_cap, joints);
    }

    pub fn update_instances(
        &mut self,
        context: &ID3D11DeviceContext,
        instances: &[ow_scene::Instance],
    ) {
        let _ = upload_instances(context, &self.instance_buffer, self.instance_cap, instances);
    }

    pub fn render(
        &mut self,
        context: &ID3D11DeviceContext,
        surface: &ow_render::WindowSurface,
        scene: &Scene,
        params: &DrawParams,
    ) -> Result<(), String> {
        let rtv = surface
            .render_target_view()
            .ok_or_else(|| "window surface has no render target view".to_string())?
            .clone();
        let joint_count = required_joint_count(scene).min(self.joint_cap);
        let constants = FrameConstants {
            view_proj: params.view_proj,
            eye_pos: [params.eye[0], params.eye[1], params.eye[2], 1.0],
            sun_dir: [0.45, 0.8, 0.35, 0.0],
            params: [joint_count as f32, 0.0, 0.0, 0.0],
        };

        unsafe {
            context.ClearRenderTargetView(&rtv, &params.clear_color);
            context.ClearDepthStencilView(&self.depth_view, D3D11_CLEAR_DEPTH.0, 1.0, 0);

            let mut mapped = D3D11_MAPPED_SUBRESOURCE::default();
            context
                .Map(
                    &self.constant_buffer,
                    0,
                    D3D11_MAP_WRITE_DISCARD,
                    0,
                    Some(&mut mapped),
                )
                .map_err(|e| format!("Map constant buffer failed: {e}"))?;
            ptr::copy_nonoverlapping(
                &constants as *const FrameConstants as *const u8,
                mapped.pData as *mut u8,
                size_of::<FrameConstants>(),
            );
            context.Unmap(&self.constant_buffer, 0);

            let viewport = D3D11_VIEWPORT {
                TopLeftX: 0.0,
                TopLeftY: 0.0,
                Width: self.width as f32,
                Height: self.height as f32,
                MinDepth: 0.0,
                MaxDepth: 1.0,
            };
            context.OMSetRenderTargets(Some(&[Some(rtv)]), &self.depth_view);
            context.RSSetState(&self.rasterizer);
            context.RSSetViewports(Some(&[viewport]));
            context.OMSetDepthStencilState(&self.depth_stencil_state, 0);
            context.OMSetBlendState(&self.blend_state, None, u32::MAX);
            context.IASetInputLayout(&self.input_layout);

            let vertex_buffers = [
                Some(self.vertex_buffer.clone()),
                Some(self.instance_buffer.clone()),
            ];
            let strides = [VERTEX_STRIDE, INSTANCE_STRIDE];
            let offsets = [0u32, 0u32];
            context.IASetVertexBuffers(
                0,
                2,
                Some(vertex_buffers.as_ptr()),
                Some(strides.as_ptr()),
                Some(offsets.as_ptr()),
            );
            context.IASetIndexBuffer(&self.index_buffer, DXGI_FORMAT_R32_UINT, 0);
            context.IASetPrimitiveTopology(D3D_PRIMITIVE_TOPOLOGY_TRIANGLELIST);

            context.VSSetShader(&self.vertex_shader, None);
            context.PSSetShader(&self.pixel_shader, None);
            context.VSSetConstantBuffers(0, Some(&[Some(self.constant_buffer.clone())]));
            context.PSSetConstantBuffers(0, Some(&[Some(self.constant_buffer.clone())]));
            context.PSSetSamplers(0, Some(&[Some(self.sampler.clone())]));
            context.VSSetShaderResources(0, Some(&[Some(self.joint_srv.clone())]));

            for draw in &scene.draws {
                if draw.index_count == 0 || draw.instance_count == 0 {
                    continue;
                }
                let srv = self
                    .textures
                    .get(draw.texture as usize)
                    .unwrap_or(&self.textures[0])
                    .clone();
                context.PSSetShaderResources(0, Some(&[Some(srv)]));
                context.DrawIndexedInstanced(
                    draw.index_count,
                    draw.instance_count,
                    draw.first_index,
                    draw.base_vertex,
                    draw.instance_start,
                );
            }
        }
        Ok(())
    }

    pub fn save_backbuffer_bmp(
        &mut self,
        device: &ID3D11Device,
        context: &ID3D11DeviceContext,
        surface: &ow_render::WindowSurface,
        path: &str,
    ) -> Result<(), String> {
        let back_buffer = surface
            .back_buffer()
            .ok_or_else(|| "window surface has no back buffer".to_string())?;
        let mut back_desc = D3D11_TEXTURE2D_DESC::default();
        unsafe {
            back_buffer.GetDesc(&mut back_desc);
        }
        // Match the back buffer's own format (the swap-chain BufferDesc.Format)
        // for the staging copy; fall back to RGBA8 only if the desc came back
        // unset (the windows-rs GetDesc binding returns no HRESULT).
        let staging_format = if back_desc.Format != DXGI_FORMAT(0) {
            back_desc.Format
        } else {
            DXGI_FORMAT_R8G8B8A8_UNORM
        };
        let (width, height) = (back_desc.Width, back_desc.Height);
        if width == 0 || height == 0 {
            return Err(format!("back buffer is empty ({width}x{height})"));
        }

        let staging_desc = D3D11_TEXTURE2D_DESC {
            Width: width,
            Height: height,
            MipLevels: 1,
            ArraySize: 1,
            Format: staging_format,
            SampleDesc: DXGI_SAMPLE_DESC {
                Count: 1,
                Quality: 0,
            },
            Usage: D3D11_USAGE_STAGING,
            BindFlags: 0,
            CPUAccessFlags: D3D11_CPU_ACCESS_READ.0 as u32,
            MiscFlags: 0,
        };
        let mut staging: Option<ID3D11Texture2D> = None;
        unsafe {
            device
                .CreateTexture2D(&staging_desc, None, Some(&mut staging))
                .map_err(|e| format!("CreateTexture2D (staging) failed: {e}"))?;
        }
        let staging = staging.ok_or("CreateTexture2D (staging) returned no texture")?;

        // D3D11 requires the copy source not be bound as a render target;
        // render() re-binds targets every frame, so no re-bind is needed here.
        // The RGBA readback below assumes a 4-bytes-per-pixel format — fail
        // loud if the swap chain reports anything else.
        if staging_format != DXGI_FORMAT_R8G8B8A8_UNORM
            && staging_format != DXGI_FORMAT_B8G8R8A8_UNORM
        {
            return Err(format!(
                "unsupported back-buffer format {staging_format:?} (assumed 4 Bpp)"
            ));
        }
        let row_bytes = width as usize * 4;
        let mut rgba = vec![0u8; row_bytes * height as usize];
        unsafe {
            context.OMSetRenderTargets(None, None);
            context.CopyResource(&staging, back_buffer);
            let mut mapped = D3D11_MAPPED_SUBRESOURCE::default();
            context
                .Map(&staging, 0, D3D11_MAP_READ, 0, Some(&mut mapped))
                .map_err(|e| format!("Map (staging) failed: {e}"))?;
            let src = mapped.pData as *const u8;
            let pitch = mapped.RowPitch as usize;
            if pitch < row_bytes {
                context.Unmap(&staging, 0);
                return Err(format!(
                    "staging row pitch {pitch} is smaller than {row_bytes} bytes"
                ));
            }
            for y in 0..height as usize {
                ptr::copy_nonoverlapping(
                    src.add(y * pitch),
                    rgba.as_mut_ptr().add(y * row_bytes),
                    row_bytes,
                );
            }
            context.Unmap(&staging, 0);
        }

        let bmp = encode_bmp(&rgba, width, height);
        fs::write(path, &bmp).map_err(|e| format!("write {path}: {e}"))
    }
}

/// Number of joints the palette buffer must hold: the scene palette, every
/// vertex-referenced joint index plus one, and at least one slot.
fn required_joint_count(scene: &Scene) -> usize {
    let mut need = scene.joints.len().max(1);
    for vertex in &scene.vertices {
        for &joint in &vertex.joints {
            need = need.max(joint as usize + 1);
        }
    }
    need
}

fn blob_bytes(blob: &ID3DBlob) -> &[u8] {
    unsafe {
        let size = blob.GetBufferSize();
        let pointer = blob.GetBufferPointer() as *const u8;
        if size == 0 || pointer.is_null() {
            &[]
        } else {
            std::slice::from_raw_parts(pointer, size)
        }
    }
}

fn compile_shader(source: &str, entry: &str, target: &str) -> Result<ID3DBlob, String> {
    let entry = CString::new(entry).map_err(|e| format!("invalid entry name: {e}"))?;
    let target = CString::new(target).map_err(|e| format!("invalid target name: {e}"))?;
    let mut code: Option<ID3DBlob> = None;
    let mut errors: Option<ID3DBlob> = None;
    let result = unsafe {
        D3DCompile(
            source.as_ptr() as *const c_void,
            source.len(),
            s!("shaders.hlsl"),
            None,
            None::<&ID3DInclude>,
            PCSTR::from_raw(entry.as_ptr() as *const u8),
            PCSTR::from_raw(target.as_ptr() as *const u8),
            D3DCOMPILE_ENABLE_STRICTNESS | D3DCOMPILE_OPTIMIZATION_LEVEL3,
            0,
            &mut code,
            Some(&mut errors),
        )
    };
    if let Err(error) = result {
        let details = errors
            .as_ref()
            .map(|blob| {
                String::from_utf8_lossy(blob_bytes(blob))
                    .trim_end_matches('\0')
                    .to_string()
            })
            .unwrap_or_else(|| error.to_string());
        return Err(format!("D3DCompile {target:?} failed: {details}"));
    }

    code.ok_or_else(|| "D3DCompile returned no bytecode".to_string())
}

fn input_elements() -> [D3D11_INPUT_ELEMENT_DESC; 9] {
    let vertex = D3D11_INPUT_PER_VERTEX_DATA;
    let instance = D3D11_INPUT_PER_INSTANCE_DATA;
    [
        D3D11_INPUT_ELEMENT_DESC {
            SemanticName: s!("POSITION"),
            SemanticIndex: 0,
            Format: DXGI_FORMAT_R32G32B32_FLOAT,
            InputSlot: 0,
            AlignedByteOffset: 0,
            InputSlotClass: vertex,
            InstanceDataStepRate: 0,
        },
        D3D11_INPUT_ELEMENT_DESC {
            SemanticName: s!("NORMAL"),
            SemanticIndex: 0,
            Format: DXGI_FORMAT_R32G32B32_FLOAT,
            InputSlot: 0,
            AlignedByteOffset: 12,
            InputSlotClass: vertex,
            InstanceDataStepRate: 0,
        },
        D3D11_INPUT_ELEMENT_DESC {
            SemanticName: s!("TEXCOORD"),
            SemanticIndex: 0,
            Format: DXGI_FORMAT_R32G32_FLOAT,
            InputSlot: 0,
            AlignedByteOffset: 24,
            InputSlotClass: vertex,
            InstanceDataStepRate: 0,
        },
        D3D11_INPUT_ELEMENT_DESC {
            SemanticName: s!("BLENDINDICES"),
            SemanticIndex: 0,
            Format: DXGI_FORMAT_R8G8B8A8_UINT,
            InputSlot: 0,
            AlignedByteOffset: 32,
            InputSlotClass: vertex,
            InstanceDataStepRate: 0,
        },
        D3D11_INPUT_ELEMENT_DESC {
            SemanticName: s!("BLENDWEIGHT"),
            SemanticIndex: 0,
            Format: DXGI_FORMAT_R8G8B8A8_UNORM,
            InputSlot: 0,
            AlignedByteOffset: 36,
            InputSlotClass: vertex,
            InstanceDataStepRate: 0,
        },
        D3D11_INPUT_ELEMENT_DESC {
            SemanticName: s!("INSTANCE"),
            SemanticIndex: 0,
            Format: DXGI_FORMAT_R32G32B32A32_FLOAT,
            InputSlot: 1,
            AlignedByteOffset: 0,
            InputSlotClass: instance,
            InstanceDataStepRate: 1,
        },
        D3D11_INPUT_ELEMENT_DESC {
            SemanticName: s!("INSTANCE"),
            SemanticIndex: 1,
            Format: DXGI_FORMAT_R32G32B32A32_FLOAT,
            InputSlot: 1,
            AlignedByteOffset: 16,
            InputSlotClass: instance,
            InstanceDataStepRate: 1,
        },
        D3D11_INPUT_ELEMENT_DESC {
            SemanticName: s!("INSTANCE"),
            SemanticIndex: 2,
            Format: DXGI_FORMAT_R32G32B32A32_FLOAT,
            InputSlot: 1,
            AlignedByteOffset: 32,
            InputSlotClass: instance,
            InstanceDataStepRate: 1,
        },
        D3D11_INPUT_ELEMENT_DESC {
            SemanticName: s!("INSTANCE"),
            SemanticIndex: 3,
            Format: DXGI_FORMAT_R32G32B32A32_FLOAT,
            InputSlot: 1,
            AlignedByteOffset: 48,
            InputSlotClass: instance,
            InstanceDataStepRate: 1,
        },
    ]
}

fn create_vertex_buffer(device: &ID3D11Device, data: &[Vertex]) -> Result<ID3D11Buffer, String> {
    let bytes: &[u8] = bytemuck::cast_slice(data);
    let desc = D3D11_BUFFER_DESC {
        ByteWidth: (bytes.len().max(VERTEX_STRIDE as usize)) as u32,
        Usage: D3D11_USAGE_IMMUTABLE,
        BindFlags: D3D11_BIND_VERTEX_BUFFER.0 as u32,
        CPUAccessFlags: 0,
        MiscFlags: 0,
        StructureByteStride: 0,
    };
    create_static_buffer(device, &desc, bytes, VERTEX_STRIDE as usize)
}

fn create_index_buffer(device: &ID3D11Device, data: &[u32]) -> Result<ID3D11Buffer, String> {
    let bytes: &[u8] = bytemuck::cast_slice(data);
    let desc = D3D11_BUFFER_DESC {
        ByteWidth: (bytes.len().max(4)) as u32,
        Usage: D3D11_USAGE_IMMUTABLE,
        BindFlags: D3D11_BIND_INDEX_BUFFER.0 as u32,
        CPUAccessFlags: 0,
        MiscFlags: 0,
        StructureByteStride: 0,
    };
    create_static_buffer(device, &desc, bytes, 4)
}

fn create_static_buffer(
    device: &ID3D11Device,
    desc: &D3D11_BUFFER_DESC,
    bytes: &[u8],
    min_bytes: usize,
) -> Result<ID3D11Buffer, String> {
    let mut buffer: Option<ID3D11Buffer> = None;
    if bytes.is_empty() {
        let zero = vec![0u8; min_bytes];
        let init = D3D11_SUBRESOURCE_DATA {
            pSysMem: zero.as_ptr() as *const c_void,
            SysMemPitch: 0,
            SysMemSlicePitch: 0,
        };
        unsafe {
            device
                .CreateBuffer(desc, Some(&init), Some(&mut buffer))
                .map_err(|e| format!("CreateBuffer failed: {e}"))?;
        }
    } else {
        let init = D3D11_SUBRESOURCE_DATA {
            pSysMem: bytes.as_ptr() as *const c_void,
            SysMemPitch: 0,
            SysMemSlicePitch: 0,
        };
        unsafe {
            device
                .CreateBuffer(desc, Some(&init), Some(&mut buffer))
                .map_err(|e| format!("CreateBuffer failed: {e}"))?;
        }
    }
    buffer.ok_or_else(|| "CreateBuffer returned no buffer".to_string())
}

fn create_dynamic_buffer(
    device: &ID3D11Device,
    byte_width: u32,
    bind_flags: u32,
    misc_flags: u32,
    structure_stride: u32,
) -> Result<ID3D11Buffer, String> {
    let desc = D3D11_BUFFER_DESC {
        ByteWidth: byte_width,
        Usage: D3D11_USAGE_DYNAMIC,
        BindFlags: bind_flags,
        CPUAccessFlags: D3D11_CPU_ACCESS_WRITE.0 as u32,
        MiscFlags: misc_flags,
        StructureByteStride: structure_stride,
    };
    let mut buffer: Option<ID3D11Buffer> = None;
    unsafe {
        device
            .CreateBuffer(&desc, None, Some(&mut buffer))
            .map_err(|e| format!("CreateBuffer (dynamic) failed: {e}"))?;
    }
    buffer.ok_or_else(|| "CreateBuffer (dynamic) returned no buffer".to_string())
}

fn create_joint_srv(
    device: &ID3D11Device,
    buffer: &ID3D11Buffer,
    joint_cap: usize,
) -> Result<ID3D11ShaderResourceView, String> {
    let desc = D3D11_SHADER_RESOURCE_VIEW_DESC {
        Format: DXGI_FORMAT_UNKNOWN,
        ViewDimension: D3D11_SRV_DIMENSION_BUFFER,
        Anonymous: D3D11_SHADER_RESOURCE_VIEW_DESC_0 {
            Buffer: D3D11_BUFFER_SRV {
                Anonymous1: D3D11_BUFFER_SRV_0 { FirstElement: 0 },
                Anonymous2: D3D11_BUFFER_SRV_1 {
                    NumElements: (joint_cap * 4) as u32,
                },
            },
        },
    };
    let mut srv: Option<ID3D11ShaderResourceView> = None;
    unsafe {
        device
            .CreateShaderResourceView(buffer, Some(&desc), Some(&mut srv))
            .map_err(|e| format!("CreateShaderResourceView (joints) failed: {e}"))?;
    }
    srv.ok_or_else(|| "CreateShaderResourceView (joints) returned no view".to_string())
}

fn upload_joints(
    context: &ID3D11DeviceContext,
    buffer: &ID3D11Buffer,
    joint_cap: usize,
    joints: &[[[f32; 4]; 4]],
) -> Result<(), String> {
    unsafe {
        let mut mapped = D3D11_MAPPED_SUBRESOURCE::default();
        context
            .Map(buffer, 0, D3D11_MAP_WRITE_DISCARD, 0, Some(&mut mapped))
            .map_err(|e| format!("Map (joints) failed: {e}"))?;
        let dst = mapped.pData as *mut u8;
        let copy_count = joints.len().min(joint_cap);
        for (i, matrix) in joints.iter().take(copy_count).enumerate() {
            ptr::copy_nonoverlapping(
                matrix.as_ptr() as *const u8,
                dst.add(i * JOINT_STRIDE as usize),
                JOINT_STRIDE as usize,
            );
        }
        for i in copy_count..joint_cap {
            ptr::copy_nonoverlapping(
                IDENTITY_JOINT.as_ptr() as *const u8,
                dst.add(i * JOINT_STRIDE as usize),
                JOINT_STRIDE as usize,
            );
        }
        context.Unmap(buffer, 0);
    }
    Ok(())
}

fn upload_instances(
    context: &ID3D11DeviceContext,
    buffer: &ID3D11Buffer,
    instance_cap: usize,
    instances: &[ow_scene::Instance],
) -> Result<(), String> {
    unsafe {
        let mut mapped = D3D11_MAPPED_SUBRESOURCE::default();
        context
            .Map(buffer, 0, D3D11_MAP_WRITE_DISCARD, 0, Some(&mut mapped))
            .map_err(|e| format!("Map (instances) failed: {e}"))?;
        let copy_count = instances.len().min(instance_cap);
        if copy_count > 0 {
            let src: &[u8] = bytemuck::cast_slice(&instances[..copy_count]);
            ptr::copy_nonoverlapping(
                src.as_ptr(),
                mapped.pData as *mut u8,
                copy_count * INSTANCE_STRIDE as usize,
            );
        }
        context.Unmap(buffer, 0);
    }
    Ok(())
}

fn create_depth_resources(
    device: &ID3D11Device,
    width: u32,
    height: u32,
) -> Result<(ID3D11Texture2D, ID3D11DepthStencilView), String> {
    let desc = D3D11_TEXTURE2D_DESC {
        Width: width,
        Height: height,
        MipLevels: 1,
        ArraySize: 1,
        Format: DXGI_FORMAT_D32_FLOAT,
        SampleDesc: DXGI_SAMPLE_DESC {
            Count: 1,
            Quality: 0,
        },
        Usage: D3D11_USAGE_DEFAULT,
        BindFlags: D3D11_BIND_DEPTH_STENCIL.0 as u32,
        CPUAccessFlags: 0,
        MiscFlags: 0,
    };
    let mut texture: Option<ID3D11Texture2D> = None;
    unsafe {
        device
            .CreateTexture2D(&desc, None, Some(&mut texture))
            .map_err(|e| format!("CreateTexture2D (depth) failed: {e}"))?;
    }
    let texture = texture.ok_or("CreateTexture2D (depth) returned no texture")?;

    let view_desc = D3D11_DEPTH_STENCIL_VIEW_DESC {
        Format: DXGI_FORMAT_D32_FLOAT,
        ViewDimension: D3D11_DSV_DIMENSION_TEXTURE2D,
        Flags: 0,
        Anonymous: D3D11_DEPTH_STENCIL_VIEW_DESC_0 {
            Texture2D: D3D11_TEX2D_DSV { MipSlice: 0 },
        },
    };
    let mut view: Option<ID3D11DepthStencilView> = None;
    unsafe {
        device
            .CreateDepthStencilView(&texture, Some(&view_desc), Some(&mut view))
            .map_err(|e| format!("CreateDepthStencilView failed: {e}"))?;
    }
    let view = view.ok_or("CreateDepthStencilView returned no view")?;
    Ok((texture, view))
}

#[derive(Clone, Copy, PartialEq, Eq)]
enum TextureKind {
    Rgba16Float,
    R16Unorm,
    Rgba8,
}

impl TextureKind {
    fn of(texture: &SceneTexture) -> Self {
        if texture.has_exact_half() {
            Self::Rgba16Float
        } else if texture.has_exact_r16_unorm() {
            Self::R16Unorm
        } else {
            Self::Rgba8
        }
    }

    fn dxgi_format(self, srgb: bool) -> DXGI_FORMAT {
        match self {
            Self::Rgba16Float => DXGI_FORMAT_R16G16B16A16_FLOAT,
            Self::R16Unorm => DXGI_FORMAT_R16_UNORM,
            Self::Rgba8 if srgb => DXGI_FORMAT_R8G8B8A8_UNORM_SRGB,
            Self::Rgba8 => DXGI_FORMAT_R8G8B8A8_UNORM,
        }
    }

    fn bytes_per_pixel(self) -> usize {
        match self {
            Self::Rgba16Float => 8,
            Self::R16Unorm => 2,
            Self::Rgba8 => 4,
        }
    }
}

/// Source bytes, row pitch and slice pitch for one texture level, or `None`
/// when the level's payload does not cover its declared size.
fn level_sysmem(level: &SceneTextureLevel, kind: TextureKind) -> Option<(*const c_void, u32, u32)> {
    let width = level.width as usize;
    let height = level.height as usize;
    if width == 0 || height == 0 {
        return None;
    }
    let bpp = kind.bytes_per_pixel();
    let (pointer, len) = match kind {
        TextureKind::Rgba16Float => {
            let data = level.rgba16.as_ref()?;
            (data.as_ptr() as *const c_void, data.len() * 2)
        }
        TextureKind::R16Unorm => {
            let data = level.r16_unorm.as_ref()?;
            (data.as_ptr() as *const c_void, data.len() * 2)
        }
        TextureKind::Rgba8 => {
            let data = &level.rgba;
            (data.as_ptr() as *const c_void, data.len())
        }
    };
    if len < width * height * bpp {
        return None;
    }
    let pitch = (width * bpp) as u32;
    let slice = pitch as usize * height;
    Some((pointer, pitch, slice as u32))
}

fn upload_texture(
    device: &ID3D11Device,
    texture: &SceneTexture,
) -> Result<ID3D11ShaderResourceView, String> {
    let kind = TextureKind::of(texture);
    let format = kind.dxgi_format(texture.srgb);
    let width = u32::from(texture.width).max(1);
    let height = u32::from(texture.height).max(1);
    let mut mip_levels = u32::from(texture.mip_count).max(1);
    let mut array_size = u32::from(texture.surfaces).max(1);

    let total = (mip_levels as usize) * (array_size as usize);
    let mut slots: Vec<Option<&SceneTextureLevel>> = vec![None; total];
    for level in &texture.levels {
        if level.mip as u32 >= mip_levels || level.surface as u32 >= array_size {
            continue;
        }
        let index = level.mip as usize + level.surface as usize * mip_levels as usize;
        if slots[index].is_none() && level_sysmem(level, kind).is_some() {
            slots[index] = Some(level);
        }
    }

    let selected: Vec<&SceneTextureLevel> = if slots.iter().all(|slot| slot.is_some()) {
        slots.into_iter().map(|slot| slot.unwrap()).collect()
    } else {
        // An incomplete mip/layer set would leave holes; bind mip 0 of layer 0
        // alone instead.
        let mip0 = texture
            .levels
            .iter()
            .find(|level| {
                level.mip == 0 && level.surface == 0 && level_sysmem(level, kind).is_some()
            })
            .ok_or_else(|| {
                format!(
                    "texture 0x{:016x} ({}) has no usable mip 0 surface 0 level",
                    texture.guid, texture.format
                )
            })?;
        mip_levels = 1;
        array_size = 1;
        vec![mip0]
    };

    let initial: Vec<D3D11_SUBRESOURCE_DATA> = selected
        .iter()
        .map(|level| {
            let (pointer, pitch, slice) = level_sysmem(level, kind).unwrap();
            D3D11_SUBRESOURCE_DATA {
                pSysMem: pointer,
                SysMemPitch: pitch,
                SysMemSlicePitch: slice,
            }
        })
        .collect();

    let desc = D3D11_TEXTURE2D_DESC {
        Width: width,
        Height: height,
        MipLevels: mip_levels,
        ArraySize: array_size,
        Format: format,
        SampleDesc: DXGI_SAMPLE_DESC {
            Count: 1,
            Quality: 0,
        },
        Usage: D3D11_USAGE_DEFAULT,
        BindFlags: D3D11_BIND_SHADER_RESOURCE.0 as u32,
        CPUAccessFlags: 0,
        MiscFlags: 0,
    };
    let mut resource: Option<ID3D11Texture2D> = None;
    unsafe {
        device
            .CreateTexture2D(&desc, Some(initial.as_ptr()), Some(&mut resource))
            .map_err(|e| {
                format!(
                    "CreateTexture2D for 0x{:016x} ({}) failed: {e}",
                    texture.guid, texture.format
                )
            })?;
    }
    let resource = resource.ok_or_else(|| {
        format!(
            "CreateTexture2D for 0x{:016x} returned no texture",
            texture.guid
        )
    })?;

    let view_desc = D3D11_SHADER_RESOURCE_VIEW_DESC {
        Format: format,
        ViewDimension: D3D11_SRV_DIMENSION_TEXTURE2D,
        Anonymous: D3D11_SHADER_RESOURCE_VIEW_DESC_0 {
            Texture2D: D3D11_TEX2D_SRV {
                MostDetailedMip: 0,
                MipLevels: mip_levels,
            },
        },
    };
    let mut srv: Option<ID3D11ShaderResourceView> = None;
    unsafe {
        device
            .CreateShaderResourceView(&resource, Some(&view_desc), Some(&mut srv))
            .map_err(|e| {
                format!(
                    "CreateShaderResourceView for 0x{:016x} ({}) failed: {e}",
                    texture.guid, texture.format
                )
            })?;
    }
    srv.ok_or_else(|| {
        format!(
            "CreateShaderResourceView for 0x{:016x} returned no view",
            texture.guid
        )
    })
}

fn encode_bmp(rgba: &[u8], width: u32, height: u32) -> Vec<u8> {
    // 24-bit BI_RGB (the client's FUN_14074a990 drops alpha to w*h*3):
    // bottom-up BGR rows padded to a 4-byte boundary.
    let src_row_bytes = width as usize * 4;
    let stride = (width as usize * 3 + 3) & !3;
    let pad = stride - width as usize * 3;
    let image_size = stride * height as usize;
    let mut out = Vec::with_capacity(54 + image_size);

    out.extend_from_slice(b"BM");
    out.extend_from_slice(&(54u32 + image_size as u32).to_le_bytes());
    out.extend_from_slice(&0u32.to_le_bytes());
    out.extend_from_slice(&54u32.to_le_bytes());

    out.extend_from_slice(&40u32.to_le_bytes());
    out.extend_from_slice(&(width as i32).to_le_bytes());
    out.extend_from_slice(&(height as i32).to_le_bytes()); // positive: bottom-up
    out.extend_from_slice(&1u16.to_le_bytes());
    out.extend_from_slice(&24u16.to_le_bytes());
    out.extend_from_slice(&0u32.to_le_bytes()); // BI_RGB
    out.extend_from_slice(&(image_size as u32).to_le_bytes());
    out.extend_from_slice(&2835i32.to_le_bytes());
    out.extend_from_slice(&2835i32.to_le_bytes());
    out.extend_from_slice(&0u32.to_le_bytes());
    out.extend_from_slice(&0u32.to_le_bytes());

    for y in (0..height as usize).rev() {
        let row = &rgba[y * src_row_bytes..(y + 1) * src_row_bytes];
        for pixel in row.chunks_exact(4) {
            out.extend_from_slice(&[pixel[2], pixel[1], pixel[0]]);
        }
        out.extend_from_slice(&[0u8; 3][..pad]);
    }
    out
}

#[cfg(test)]
mod tests {
    use super::*;
    use ow_scene::Vertex;

    #[test]
    fn bmp_layout_is_24bit_bottom_up_bgr() {
        // Two pixels: top row red, bottom row blue.
        let rgba = [255, 0, 0, 255, 0, 0, 255, 255];
        let bmp = encode_bmp(&rgba, 1, 2);
        // 1-pixel 24-bit rows are padded to a 4-byte stride: 2 * 4 = 8.
        assert_eq!(bmp.len(), 54 + 8);
        assert_eq!(&bmp[0..2], b"BM");
        assert_eq!(u32::from_le_bytes(bmp[2..6].try_into().unwrap()), 62);
        assert_eq!(u32::from_le_bytes(bmp[10..14].try_into().unwrap()), 54);
        assert_eq!(i32::from_le_bytes(bmp[18..22].try_into().unwrap()), 1);
        assert_eq!(i32::from_le_bytes(bmp[22..26].try_into().unwrap()), 2);
        assert_eq!(u16::from_le_bytes(bmp[26..28].try_into().unwrap()), 1);
        assert_eq!(u16::from_le_bytes(bmp[28..30].try_into().unwrap()), 24);
        // First stored row is the bottom row (blue) as BGR, then pad.
        assert_eq!(&bmp[54..58], &[255, 0, 0, 0]);
        // Second stored row is the top row (red) as BGR, then pad.
        assert_eq!(&bmp[58..62], &[0, 0, 255, 0]);
    }

    #[test]
    fn joint_count_covers_palette_and_referenced_indices() {
        let mut scene = Scene::empty();
        assert_eq!(required_joint_count(&scene), 1);

        scene.joints = vec![IDENTITY_JOINT; 3];
        assert_eq!(required_joint_count(&scene), 3);

        scene.vertices.push(Vertex {
            joints: [7, 0, 0, 0],
            ..Vertex::default()
        });
        assert_eq!(required_joint_count(&scene), 8);
    }
}
