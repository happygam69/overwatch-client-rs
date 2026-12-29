//! D4 visual check: one **synthetic** frame written with the client's record
//! writers, replayed through [`ow_render::D3d11Sink`] on the client's D3D11
//! device, then read back for pixel assertions and an optional screenshot.
//!
//! ```text
//! cargo run -p ow-render --example d3d11_frame -- --screenshot frame.bmp
//! ```
//!
//! Every resource in the frame comes from the pm creators in
//! [`ow_render::device`] and every record from [`ow_render::record`]; the
//! replay issues the D3D11 calls. Nothing here is a client asset: the
//! shaders are compiled at run time from the HLSL below, the geometry is
//! three triangles, and the two objects whose client creators are open (the
//! `0x0f` render-state object and the `0x0e` pipeline-state object) are
//! registered by hand from the values the created pipeline holds, with the
//! constant-buffer apply masks given explicitly. The readback at the end is
//! a harness: it inspects what the replay produced and is not a client call.
//!
//! The scene and what each pixel proves:
//!
//! | pixel (x, y) | expected | proves |
//! |---|---|---|
//! | (10, 10) | clear colour | the `0x0c` action-2 clear of the render target |
//! | (38, 38) | red | the first draw reaches the render target |
//! | (192, 128) | green | the vertex shader read the constant buffer bound by `0x10` (it moves the second triangle) |
//! | (64, 128) | clear colour | the same offset moved the triangle away from where it would be without the buffer |
//! | (217, 217) | blue | the third draw lands inside the scissor rect set by `0x2a` |
//! | (64, 230) | clear colour | the same draw is clipped outside the scissor rect |
//! | (179, 198) | green | depth test: the nearer second triangle keeps the pixel against the farther third one drawn after it |
//!
//! Environment inputs, all diagnostics of this check and none of them client
//! values: `OW_TRACKED_CB` runs the ranged `xxSetConstantBuffers1` bind path
//! instead of the plain `xxSetConstantBuffers` one (the selecting device
//! capability bit is open), `OW_DEPTH_ACTION=d,s` overrides the `0x0c`
//! depth-stencil block's two action bytes, and `OW_DIAG` drives the created
//! objects through the raw context API as well, to separate the D3D11
//! implementation's behaviour from the renderer's.

#[cfg(windows)]
mod frame {
    use windows::core::{s, w, ComInterface, PCSTR, PCWSTR};
    use windows::Win32::Foundation::{HINSTANCE, HWND};
    use windows::Win32::Graphics::Direct3D::{Fxc::D3DCompile, ID3DBlob};
    use windows::Win32::Graphics::Direct3D11::{
        ID3D11Device, ID3D11DeviceContext, ID3D11RenderTargetView, ID3D11Texture2D,
        D3D11_CPU_ACCESS_READ, D3D11_MAPPED_SUBRESOURCE, D3D11_MAP_READ, D3D11_TEXTURE2D_DESC,
        D3D11_USAGE_DEFAULT, D3D11_USAGE_STAGING,
    };
    use windows::Win32::Graphics::Dxgi::Common::{
        DXGI_FORMAT_R32_UINT, DXGI_FORMAT_R8G8B8A8_UNORM, DXGI_SAMPLE_DESC,
    };
    use windows::Win32::System::LibraryLoader::GetModuleHandleW;
    use windows::Win32::UI::WindowsAndMessaging::{
        CreateWindowExW, DestroyWindow, HMENU, WINDOW_EX_STYLE, WS_POPUP,
    };

    use ow_render::device::{
        engine_format, input_elements, BlendDescriptor, BlendTarget, BufferDescriptor,
        DepthStencilDescriptor, DeviceResources, InputElement, InputStream, PipelineDescriptor,
        RasterizerDescriptor, ShaderDescriptor, TextureDescriptor, TextureViewDescriptor,
        SHADER_CODE_VERSION,
    };
    use ow_render::frame::{self, FrameStream};
    use ow_render::pm::{
        BindDescriptor, BindRow, Handle, PipelineState, RenderState, Resource, SideArrays,
    };
    use ow_render::record::{Recorder, ScissorRect, Viewport};
    use ow_render::request::{DeviceRequest, SwapChainRequest};
    use ow_render::stream::CommandStream;
    use ow_render::WindowSurface;

    /// The render target's edge; the swap chain is larger only because the
    /// client's default is.
    const SIZE: u32 = 256;
    const WINDOW_WIDTH: u32 = 640;
    const WINDOW_HEIGHT: u32 = 360;

    /// The engine format bytes ([`engine_format`]): `0x38` is
    /// `R32G32B32A32_FLOAT`, `0x1f` is `R8G8B8A8_UNORM` and `0x85` is
    /// `D24_UNORM_S8_UINT`, the byte the flag table marks as depth-stencil.
    /// The mapping is asserted against the windows crate's DXGI constants
    /// before use (byte `0x17`, for one, is `R32_UINT`, not RGBA8).
    const FORMAT_RGBA32F: u8 = 0x38;
    const FORMAT_RGBA8: u8 = 0x1f;
    const FORMAT_D24S8: u8 = 0x85;
    /// `DXGI_FORMAT_R32_UINT` (42), passed through by the `0x22` handler.
    const INDEX_FORMAT_R32_UINT: u32 = 42;

    /// The pm bind-mask bits of a buffer descriptor.
    const BIND_INDEX: u32 = 0x1;
    const BIND_VERTEX: u32 = 0x2;
    const BIND_CONSTANT: u32 = 0x4;
    /// The `Sync` usage mask of a constant-buffer bind (`FUN_142676130`).
    const SYNC_CONSTANT: u32 = 0x4;

    const CLEAR_COLOUR: [f32; 4] = [0.2, 0.4, 0.6, 1.0];

    const HLSL: &str = r#"
cbuffer Frame : register(b0) { float2 offset : packoffset(c0); float2 pad : packoffset(c1); };
struct VSIn { float4 pos : ATTR0; float4 colour : ATTR1; };
struct VSOut { float4 pos : SV_Position; float4 colour : COLOR0; };
VSOut VSMain(VSIn i) {
    VSOut o;
    o.pos = float4(i.pos.xy + offset * i.pos.w, i.pos.z, 1.0);
    o.colour = i.colour;
    return o;
}
float4 PSMain(VSOut i) : SV_Target { return i.colour; }
"#;

    /// A vertex as the input layout reads it: 16 bytes of position (the
    /// fourth component is the offset weight), 16 of colour.
    #[derive(Clone, Copy)]
    struct Vertex {
        position: [f32; 4],
        colour: [u8; 4],
    }

    impl Vertex {
        /// `weight` is the fourth position component: how much of the
        /// constant buffer's offset applies to the vertex (1 for the second
        /// triangle, 0 for the others).
        const fn new(position: [f32; 3], colour: [u8; 3], weight: f32) -> Self {
            Self {
                position: [position[0], position[1], position[2], weight],
                colour: [colour[0], colour[1], colour[2], 255],
            }
        }

        fn bytes(self) -> [u8; 32] {
            let mut out = [0u8; 32];
            for (at, value) in self.position.iter().enumerate() {
                out[at * 4..at * 4 + 4].copy_from_slice(&value.to_le_bytes());
            }
            out[16..20].copy_from_slice(&self.colour);
            out
        }
    }

    const RED: [u8; 3] = [255, 0, 0];
    const GREEN: [u8; 3] = [0, 255, 0];
    const BLUE: [u8; 3] = [0, 0, 255];

    pub fn main() -> Result<(), Box<dyn std::error::Error>> {
        let screenshot = screenshot_path()?;

        let module = unsafe { GetModuleHandleW(PCWSTR::null())? };
        let hwnd: HWND = unsafe {
            CreateWindowExW(
                WINDOW_EX_STYLE(0),
                w!("STATIC"),
                w!("ow-render D4 synthetic frame"),
                WS_POPUP,
                0,
                0,
                WINDOW_WIDTH as i32,
                WINDOW_HEIGHT as i32,
                HWND(0),
                HMENU(0),
                HINSTANCE(module.0),
                None,
            )
        };
        if hwnd.0 == 0 {
            return Err("CreateWindowExW returned a null HWND".into());
        }
        let result = run(hwnd.0, &screenshot);
        unsafe {
            let _ = DestroyWindow(hwnd);
        }
        result
    }

    fn run(
        hwnd: isize,
        screenshot: &Option<std::path::PathBuf>,
    ) -> Result<(), Box<dyn std::error::Error>> {
        let diag = std::env::var("OW_DIAG").is_ok();
        println!("D1 device and swap chain:");
        let surface = WindowSurface::new(
            hwnd,
            DeviceRequest::default(),
            SwapChainRequest::client_default(WINDOW_WIDTH, WINDOW_HEIGHT, 1),
        )
        .map_err(|e| format!("D1 creation failed: {e}"))?;
        println!("{}", surface.describe());

        let device = surface.device().raw();
        let context = surface.device().context();
        if diag {
            for size in [4u32, SIZE] {
                probe(device, context, &format!("at start, {size}x{size}"), size)?;
            }
        }

        let mut resources = DeviceResources::new(device).with_context(context);
        resources.set_feature_level(surface.device().feature_level());

        // -- creators ----------------------------------------------------------
        let shaders = compile_shaders()?;
        let vertex_shader = resources.create_shader(&ShaderDescriptor {
            kind: 0,
            code: &code_object(&shaders.vertex),
        })?;
        let pixel_shader = resources.create_shader(&ShaderDescriptor {
            kind: 6,
            code: &code_object(&shaders.pixel),
        })?;

        // Triangle A (red, z 0.5) in the upper left; triangle B (green, z
        // 0.25, the nearest) around the centre once the constant buffer
        // shifts it by +0.3 in x; triangle C (blue, z 0.75, the farthest)
        // over the lower right. All three are wound clockwise on screen.
        let vertices = [
            Vertex::new([-0.9, 0.9, 0.5], RED, 0.0),
            Vertex::new([-0.9, 0.1, 0.5], RED, 0.0),
            Vertex::new([-0.1, 0.9, 0.5], RED, 0.0),
            Vertex::new([-0.6, -0.6, 0.25], GREEN, 1.0),
            Vertex::new([0.6, -0.6, 0.25], GREEN, 1.0),
            Vertex::new([0.0, 0.6, 0.25], GREEN, 1.0),
            Vertex::new([-0.9, -0.9, 0.75], BLUE, 0.0),
            Vertex::new([0.9, -0.9, 0.75], BLUE, 0.0),
            Vertex::new([0.9, -0.1, 0.75], BLUE, 0.0),
        ];
        let vertex_buffer = create_dynamic_buffer(&mut resources, BIND_VERTEX, 9 * 32)?;
        resources
            .map_buffer(vertex_buffer, 0)?
            .copy_from_slice(&vertices.iter().flat_map(|v| v.bytes()).collect::<Vec<u8>>());
        let index_buffer = create_dynamic_buffer(&mut resources, BIND_INDEX, 9 * 4)?;
        resources
            .map_buffer(index_buffer, 0)?
            .copy_from_slice(&(0..9u32).flat_map(|i| i.to_le_bytes()).collect::<Vec<u8>>());
        let constants = create_dynamic_buffer(&mut resources, BIND_CONSTANT, 64)?;
        let mut constant_bytes = [0u8; 64];
        constant_bytes[0..4].copy_from_slice(&0.3f32.to_le_bytes());
        resources
            .map_buffer(constants, 0)?
            .copy_from_slice(&constant_bytes);

        let render_target_desc = TextureDescriptor {
            kind: 2,
            flags: 4 | 1,
            format: FORMAT_RGBA8,
            width: SIZE,
            height: SIZE,
            depth: 1,
            array_size: 1,
            mip_count: 1,
            sample_log2: 0,
            typeless: 0,
        };
        let depth_desc = TextureDescriptor {
            flags: 4,
            format: FORMAT_D24S8,
            ..render_target_desc
        };
        let (Some(rgba32f), Some(rgba8), Some(d24s8)) = (
            engine_format(FORMAT_RGBA32F),
            engine_format(FORMAT_RGBA8),
            engine_format(FORMAT_D24S8),
        ) else {
            return Err("an engine format byte is outside the read table".into());
        };
        use windows::Win32::Graphics::Dxgi::Common::{
            DXGI_FORMAT_D24_UNORM_S8_UINT, DXGI_FORMAT_R32G32B32A32_FLOAT,
        };
        if (rgba32f, rgba8, d24s8)
            != (
                DXGI_FORMAT_R32G32B32A32_FLOAT,
                DXGI_FORMAT_R8G8B8A8_UNORM,
                DXGI_FORMAT_D24_UNORM_S8_UINT,
            )
        {
            return Err(format!(
                "engine format bytes map to {}, {}, {}, not the DXGI formats {}, {}, {}",
                rgba32f.0,
                rgba8.0,
                d24s8.0,
                DXGI_FORMAT_R32G32B32A32_FLOAT.0,
                DXGI_FORMAT_R8G8B8A8_UNORM.0,
                DXGI_FORMAT_D24_UNORM_S8_UINT.0
            )
            .into());
        }
        const _: () = assert!(DXGI_FORMAT_R32_UINT.0 as u32 == INDEX_FORMAT_R32_UINT);
        let render_target_texture = resources.create_texture(&render_target_desc)?;
        let render_target_view = create_view(&mut resources, render_target_texture)?;
        let depth_texture = resources.create_texture(&depth_desc)?;
        let depth_view = create_view(&mut resources, depth_texture)?;

        let streams = [InputStream {
            input_slot: 0,
            per_instance: false,
            elements: &[
                InputElement {
                    index_when_name_null: 0,
                    format: FORMAT_RGBA32F,
                    aligned_byte_offset: 0,
                    name: None,
                    index_when_name: 0,
                },
                InputElement {
                    index_when_name_null: 1,
                    format: FORMAT_RGBA8,
                    aligned_byte_offset: 16,
                    name: None,
                    index_when_name: 0,
                },
            ],
        }];
        for element in input_elements(&streams)? {
            println!(
                "D4 input element: {}{} format {} slot {} offset {} class {}",
                unsafe {
                    std::ffi::CStr::from_ptr(element.SemanticName.0 as *const std::os::raw::c_char)
                }
                .to_string_lossy(),
                element.SemanticIndex,
                element.Format.0,
                element.InputSlot,
                element.AlignedByteOffset,
                element.InputSlotClass.0
            );
        }
        let blend = BlendDescriptor {
            targets: [BlendTarget {
                write_mask: 0x0f,
                src_blend: 1,
                ..BlendTarget::default()
            }; 8],
            ..BlendDescriptor::default()
        };
        let rasterizer = RasterizerDescriptor::default();
        // Comparison table index 1 is `D3D11_COMPARISON_LESS` (index 2 is
        // `EQUAL`).
        let depth_stencil = DepthStencilDescriptor {
            depth_enable: 1,
            depth_write: 1,
            depth_func: 1,
            ..DepthStencilDescriptor::default()
        };
        let pipeline = resources.create_render_pipeline(&PipelineDescriptor {
            blend,
            rasterizer,
            depth_stencil,
            vertex_shader,
            shaders: [vertex_shader, 0, 0, 0, pixel_shader],
            streams: &streams,
            topology: 3,
            control_points: 0,
            stream_output_entry_count: 0,
        })?;
        let created = resources
            .render_pipeline(pipeline)
            .cloned()
            .ok_or("the created pipeline is missing")?;

        // The `0x0f` render-state object and the `0x0e` pipeline-state object
        // have no read creator; their contents are the created pipeline's,
        // and the apply masks are an explicit input (their producer is open).
        let render_state = RenderState {
            input_layout: created.input_layout.unwrap_or(0),
            vertex_shader,
            pixel_shader,
            domain_shader: 0,
            hull_shader: 0,
            geometry_shader: 0,
            depth_stencil_state: created.depth_stencil_state,
            blend_kind: 0,
            blend_state: created.blend_state,
            rasterizer_state: created.rasterizer_state,
            topology: created.topology,
            masks: {
                let mut masks = [0; 11];
                masks[RenderState::MASK_VS_CB] = 1;
                masks
            },
        };
        let render_state_handle = resources.allocate_handle();
        resources
            .resources_mut()
            .insert_render_state(render_state_handle, render_state);
        let bind_rows = [BindRow {
            opcode: 0x10,
            stage: 0,
            base: 0,
            word_0c: 0,
            word_10: 0,
        }];
        resources.resources_mut().insert_pipeline(
            pipeline,
            PipelineState {
                table_index: 0,
                bind_rows: bind_rows.to_vec(),
                samplers: Vec::new(),
                requeue_masks: [0; 11],
                compute_masks: [0; 3],
            },
        );

        // -- the frame ---------------------------------------------------------
        let depth_actions = depth_actions()?;
        let mut stream = CommandStream::new();
        let mut side = CommandStream::new();
        let mut sides = SideArrays::new();
        let mut recorder = Recorder::new(&mut stream, &mut side, &mut sides);
        recorder.set_pipeline_state(
            pipeline,
            resources
                .resources()
                .pipeline(pipeline)
                .ok_or("the pipeline state is not registered")?,
        );
        recorder.set_render_state(render_state_handle);
        let row = target_row(&resources, render_target_view, 2, CLEAR_COLOUR);
        let block = depth_block(&resources, depth_view, depth_actions, 1.0, 0);
        recorder.om_set_render_targets(&[row], Some(&block))?;
        recorder.bind_row(
            &bind_rows[0],
            0,
            1,
            &[BindDescriptor {
                view: constants,
                first: 0,
                num: 4,
                resource: constants,
                usage: SYNC_CONSTANT,
            }],
        )?;
        recorder.ia_set_index_buffer(index_buffer, 0, INDEX_FORMAT_R32_UINT, false);
        recorder.ia_set_vertex_buffers(0, 1, &[vertex_buffer], &[0], &[32], &[0])?;
        recorder.set_viewports(&Viewport {
            x: 0.0,
            y: 0.0,
            width: SIZE as f32,
            height: SIZE as f32,
            min_depth: 0.0,
            max_depth: 1.0,
        });
        recorder.set_scissor_rects(&ScissorRect {
            left: 0,
            top: 0,
            right: SIZE,
            bottom: SIZE,
        });
        recorder.draw_indexed(3, 1, 0, 0, 0);
        recorder.draw_indexed(3, 1, 3, 0, 0);
        recorder.set_scissor_rects(&ScissorRect {
            left: SIZE / 2,
            top: SIZE / 2,
            right: SIZE,
            bottom: SIZE,
        });
        recorder.draw_indexed(3, 1, 6, 0, 0);
        recorder.apply_render_targets();
        recorder.end();
        println!("D4 stream: {} bytes of records", stream.used(0));

        // `tracked_constant_buffers` is `([device+0x390] >> 0x1d) & 1`, a
        // device capability whose producer is open. The check runs the plain
        // `xxSetConstantBuffers` path because the Wine D3D11 this was
        // verified on draws nothing through the ranged `xxSetConstantBuffers1`
        // one (see `raw_api_check`); `OW_TRACKED_CB` selects that path.
        let tracked = std::env::var("OW_TRACKED_CB").is_ok();
        let report = frame::run_frame(
            &surface,
            &mut resources,
            Some(FrameStream {
                stream: &stream,
                sides: &sides,
            }),
            0,
            tracked,
        )?;
        let summary = report.replay.ok_or("the frame did not replay")?;
        println!(
            "D4 replay: {} records, {} executed, {} open, {} missing; {} open pm calls",
            summary.records,
            summary.implemented,
            summary.open,
            summary.missing,
            report.open_calls.len()
        );
        println!("D4 open pm calls: {:#?}", report.open_calls);

        // -- the harness reads the render target back ---------------------------
        let native = match resources.resources().resource(render_target_texture) {
            Some(Resource::Texture(texture)) => texture.native.clone(),
            _ => return Err("the render target is not a texture".into()),
        };
        let render_target = native.cast::<ID3D11Texture2D>()?;
        let pixels = read_back(device, context, &render_target)?;
        if let Some(path) = screenshot {
            write_bmp(path, SIZE, SIZE, &pixels)?;
            println!("D4 screenshot: {}", path.display());
        }
        if diag {
            raw_api_check(
                device,
                context,
                RawObjects {
                    resources: &mut resources,
                    render_target: &render_target,
                    render_target_view,
                    depth_view,
                    input_layout: created.input_layout.unwrap_or(0),
                    vertex_shader,
                    pixel_shader,
                    depth_stencil_state: created.depth_stencil_state,
                    blend_state: created.blend_state,
                    rasterizer_state: created.rasterizer_state,
                    vertex_buffer,
                    index_buffer,
                    constants,
                },
            )?;
        }
        let (checks, failed) = check_pixels(&pixels);
        for (name, ok) in &checks {
            println!("  [{}] {name}", if *ok { " ok " } else { "FAIL" });
        }
        if failed != 0 {
            return Err(format!("{failed} of {} pixel checks failed", checks.len()).into());
        }
        println!("D4: all {} pixel checks passed", checks.len());
        Ok(())
    }

    /// The created objects a raw-context-API reproduction of the frame needs.
    struct RawObjects<'a, 'd> {
        resources: &'a mut DeviceResources<'d>,
        render_target: &'a ID3D11Texture2D,
        render_target_view: Handle,
        depth_view: Handle,
        input_layout: Handle,
        vertex_shader: Handle,
        pixel_shader: Handle,
        depth_stencil_state: Handle,
        blend_state: Handle,
        rasterizer_state: Handle,
        vertex_buffer: Handle,
        index_buffer: Handle,
        constants: Handle,
    }

    /// Drive the created objects through the raw context API: one draw in
    /// the replay's order, then the constant buffer bound by each method
    /// with a clear between. On the D3D11 implementation this check was
    /// written on (Wine 10), the plain bind draws the moved triangle and the
    /// ranged one draws nothing, which is why the check itself runs the
    /// plain path.
    fn raw_api_check(
        device: &ID3D11Device,
        context: &ID3D11DeviceContext,
        objects: RawObjects<'_, '_>,
    ) -> Result<(), Box<dyn std::error::Error>> {
        use windows::Win32::Graphics::Direct3D::D3D11_PRIMITIVE_TOPOLOGY_TRIANGLELIST;
        use windows::Win32::Graphics::Direct3D11::{ID3D11Buffer, D3D11_VIEWPORT};
        let tables = objects.resources.resources();
        let rtv = tables
            .render_target(objects.render_target_view)
            .cloned()
            .ok_or("the render-target view is not registered")?;
        let dsv = tables
            .depth_stencil(objects.depth_view)
            .cloned()
            .ok_or("the depth view is not registered")?;
        let layout = tables
            .input_layout(objects.input_layout)
            .cloned()
            .ok_or("the input layout is not registered")?;
        let vs = tables
            .vertex_shader(objects.vertex_shader)
            .cloned()
            .ok_or("the vertex shader is not registered")?;
        let ps = tables
            .pixel_shader(objects.pixel_shader)
            .cloned()
            .ok_or("the pixel shader is not registered")?;
        let dss = tables
            .depth_stencil_state(objects.depth_stencil_state)
            .cloned()
            .ok_or("the depth-stencil state is not registered")?;
        let blend = tables
            .blend_state(objects.blend_state)
            .cloned()
            .ok_or("the blend state is not registered")?;
        let rasterizer = tables
            .rasterizer_state(objects.rasterizer_state)
            .cloned()
            .ok_or("the rasterizer state is not registered")?;
        let vertex_buffer = objects
            .resources
            .sync_buffer_for_usage(objects.vertex_buffer, 2, false, Some(context))?
            .ok_or("the vertex buffer has no native row")?;
        let index_buffer = objects
            .resources
            .sync_buffer_for_usage(objects.index_buffer, 1, false, Some(context))?
            .ok_or("the index buffer has no native row")?;
        let constants = objects
            .resources
            .sync_buffer_for_usage(objects.constants, 4, false, Some(context))?
            .ok_or("the constant buffer has no native row")?;
        let context1: windows::Win32::Graphics::Direct3D11::ID3D11DeviceContext1 =
            context.cast()?;
        let viewport = D3D11_VIEWPORT {
            TopLeftX: 0.0,
            TopLeftY: 0.0,
            Width: SIZE as f32,
            Height: SIZE as f32,
            MinDepth: 0.0,
            MaxDepth: 1.0,
        };
        let buffers: [Option<ID3D11Buffer>; 1] = [Some(vertex_buffer)];
        unsafe {
            context.IASetInputLayout(&layout);
            context.IASetPrimitiveTopology(D3D11_PRIMITIVE_TOPOLOGY_TRIANGLELIST);
            context.IASetVertexBuffers(
                0,
                1,
                Some(buffers.as_ptr()),
                Some([32u32].as_ptr()),
                Some([0u32].as_ptr()),
            );
            context.IASetIndexBuffer(&index_buffer, DXGI_FORMAT_R32_UINT, 0);
            context.VSSetShader(&vs, None);
            context.PSSetShader(&ps, None);
            context.OMSetDepthStencilState(&dss, 0);
            context.OMSetBlendState(&blend, None, 0xffff_ffff);
            context.RSSetState(&rasterizer);
            context.RSSetViewports(Some(&[viewport]));
            context.RSSetScissorRects(Some(&[windows::Win32::Foundation::RECT {
                left: 0,
                top: 0,
                right: SIZE as i32,
                bottom: SIZE as i32,
            }]));
        }
        let second_triangle = |label: &str| -> Result<[u8; 4], Box<dyn std::error::Error>> {
            unsafe {
                context.OMSetRenderTargets(Some(&[Some(rtv.clone())]), Some(&dsv));
                context.ClearDepthStencilView(&dsv, 3, 1.0, 0);
                context.ClearRenderTargetView(&rtv, &CLEAR_COLOUR);
                context.DrawIndexed(3, 3, 0);
                context.OMSetRenderTargets(None, None);
            }
            let pixels = read_back(device, context, objects.render_target)?;
            let moved = pixel(&pixels, 192, 128);
            println!("D4 diag {label}: the moved triangle's pixel is {moved:?}");
            Ok(moved)
        };
        let plain = second_triangle("VSSetConstantBuffers")?;
        unsafe {
            context1.VSSetConstantBuffers1(
                0,
                1,
                Some([Some(constants)].as_ptr()),
                Some([0u32].as_ptr()),
                Some([4u32].as_ptr()),
            );
        }
        let ranged = second_triangle("VSSetConstantBuffers1")?;
        if plain != [0, 255, 0, 255] {
            return Err("the plain bind did not draw the moved triangle".into());
        }
        if ranged != plain {
            println!("D4 diag: this D3D11 implementation does not deliver the ranged constant-buffer bind");
        }
        Ok(())
    }

    /// The `0x0c` depth-stencil block's action bytes: `2, 2` (clear depth
    /// and stencil) unless `OW_DEPTH_ACTION=d,s` overrides them.
    fn depth_actions() -> Result<[u8; 2], Box<dyn std::error::Error>> {
        match std::env::var("OW_DEPTH_ACTION") {
            Ok(value) => {
                let (depth, stencil) = value
                    .split_once(',')
                    .ok_or("OW_DEPTH_ACTION must be `depth,stencil`")?;
                Ok([depth.trim().parse()?, stencil.trim().parse()?])
            }
            Err(_) => Ok([2, 2]),
        }
    }

    fn screenshot_path() -> Result<Option<std::path::PathBuf>, Box<dyn std::error::Error>> {
        let mut args = std::env::args().skip(1);
        while let Some(arg) = args.next() {
            if arg == "--screenshot" {
                return Ok(Some(std::path::PathBuf::from(
                    args.next().ok_or("--screenshot needs a path")?,
                )));
            }
            if !arg.starts_with('-') {
                return Ok(Some(std::path::PathBuf::from(arg)));
            }
        }
        Ok(None)
    }

    struct Bytecode {
        vertex: Vec<u8>,
        pixel: Vec<u8>,
    }

    /// Compile the synthetic HLSL with `D3DCompile`; this is a harness step,
    /// not a client shader.
    fn compile_shaders() -> Result<Bytecode, Box<dyn std::error::Error>> {
        fn compile(entry: PCSTR, target: PCSTR) -> Result<Vec<u8>, Box<dyn std::error::Error>> {
            let mut code: Option<ID3DBlob> = None;
            let mut error: Option<ID3DBlob> = None;
            let result = unsafe {
                D3DCompile(
                    HLSL.as_ptr().cast::<std::ffi::c_void>(),
                    HLSL.len(),
                    PCSTR::null(),
                    None,
                    None,
                    entry,
                    target,
                    0,
                    0,
                    &mut code,
                    Some(&mut error),
                )
            };
            if let Some(error) = &error {
                let message = unsafe {
                    std::slice::from_raw_parts(
                        error.GetBufferPointer().cast::<u8>(),
                        error.GetBufferSize(),
                    )
                };
                eprintln!("D3DCompile: {}", String::from_utf8_lossy(message));
            }
            result?;
            let code = code.ok_or("D3DCompile returned no blob")?;
            let bytes = unsafe {
                std::slice::from_raw_parts(
                    code.GetBufferPointer().cast::<u8>(),
                    code.GetBufferSize(),
                )
            }
            .to_vec();
            Ok(bytes)
        }
        Ok(Bytecode {
            vertex: compile(s!("VSMain"), s!("vs_5_0"))?,
            pixel: compile(s!("PSMain"), s!("ps_5_0"))?,
        })
    }

    /// The code object `CreateShader` reads: version 3, the bytecode length
    /// at `+0x30` and its offset relative to `+0x34`.
    fn code_object(bytecode: &[u8]) -> Vec<u8> {
        let mut object = vec![0u8; 0x38];
        object[0..4].copy_from_slice(&SHADER_CODE_VERSION.to_le_bytes());
        object[0x30..0x34].copy_from_slice(&(bytecode.len() as u32).to_le_bytes());
        object[0x34..0x38].copy_from_slice(&4i32.to_le_bytes());
        object.extend_from_slice(bytecode);
        object
    }

    /// A DYNAMIC buffer with its CPU shadow, as `CreateBuffer` makes it for
    /// an upload.
    fn create_dynamic_buffer(
        resources: &mut DeviceResources<'_>,
        bind: u32,
        size: u32,
    ) -> Result<Handle, ow_render::device::Error> {
        resources.create_buffer(&BufferDescriptor {
            memory: 0,
            bind,
            flags2: 0,
            size,
            stride: 0,
        })
    }

    /// A view of the texture's own type and format.
    fn create_view(
        resources: &mut DeviceResources<'_>,
        texture: Handle,
    ) -> Result<Handle, ow_render::device::Error> {
        resources.create_render_target_view(&TextureViewDescriptor {
            texture,
            kind: TextureViewDescriptor::KIND_FROM_TEXTURE,
            format: TextureViewDescriptor::FORMAT_FROM_TEXTURE,
            base_mip: 0,
            mip_count: 0,
            first_slice: 0,
            array_size: 0,
            flags: 0,
            plane: 0,
        })
    }

    fn put_u64(bytes: &mut [u8], at: usize, value: u64) {
        bytes[at..at + 8].copy_from_slice(&value.to_le_bytes());
    }

    fn put_u32(bytes: &mut [u8], at: usize, value: u32) {
        bytes[at..at + 4].copy_from_slice(&value.to_le_bytes());
    }

    /// One `0x0c` render-target row as `FUN_1426649a0` copies it: `+0x00`
    /// the view with the record's key, `+0x10` the action, `+0x20` the
    /// clear colour.
    fn target_row(
        resources: &DeviceResources<'_>,
        view: Handle,
        action: u8,
        colour: [f32; 4],
    ) -> [u8; 0x30] {
        let mut row = [0u8; 0x30];
        put_u64(&mut row, 0, view);
        put_u32(
            &mut row,
            8,
            resources.view(view).map(|record| record.key).unwrap_or(0),
        );
        row[0x10] = action;
        for (index, value) in colour.iter().enumerate() {
            put_u32(&mut row, 0x20 + index * 4, value.to_bits());
        }
        row
    }

    /// The `0x0c` depth-stencil block: `+0x10` the depth action, `+0x20` the
    /// depth value, `+0x28` the stencil action, `+0x38` the stencil value.
    fn depth_block(
        resources: &DeviceResources<'_>,
        view: Handle,
        actions: [u8; 2],
        depth: f32,
        stencil: u8,
    ) -> [u8; 0x40] {
        let mut block = [0u8; 0x40];
        put_u64(&mut block, 0, view);
        put_u32(
            &mut block,
            8,
            resources.view(view).map(|record| record.key).unwrap_or(0),
        );
        block[0x10] = actions[0];
        put_u32(&mut block, 0x20, depth.to_bits());
        block[0x28] = actions[1];
        block[0x38] = stencil;
        block
    }

    /// Copy a texture into a staging texture and map it: the measuring
    /// instrument of this check, not a client call.
    fn read_back(
        device: &ID3D11Device,
        context: &ID3D11DeviceContext,
        texture: &ID3D11Texture2D,
    ) -> Result<Vec<u8>, Box<dyn std::error::Error>> {
        let mut desc = D3D11_TEXTURE2D_DESC::default();
        unsafe { texture.GetDesc(&mut desc) };
        desc.Usage = D3D11_USAGE_STAGING;
        desc.BindFlags = 0;
        desc.CPUAccessFlags = D3D11_CPU_ACCESS_READ.0 as u32;
        desc.MiscFlags = 0;
        let mut staging: Option<ID3D11Texture2D> = None;
        unsafe { device.CreateTexture2D(&desc, None, Some(&mut staging))? };
        let staging = staging.ok_or("CreateTexture2D returned no staging texture")?;
        let mut mapped = D3D11_MAPPED_SUBRESOURCE::default();
        unsafe {
            context.CopyResource(&staging, texture);
            context.Map(&staging, 0, D3D11_MAP_READ, 0, Some(&mut mapped))?;
        }
        let row = mapped.pData.cast::<u8>();
        let mut pixels = Vec::with_capacity((desc.Width * desc.Height * 4) as usize);
        for y in 0..desc.Height as usize {
            let at = unsafe { row.add(y * mapped.RowPitch as usize) };
            pixels.extend_from_slice(unsafe {
                std::slice::from_raw_parts(at, desc.Width as usize * 4)
            });
        }
        unsafe { context.Unmap(&staging, 0) };
        Ok(pixels)
    }

    /// A raw-API RGBA8 texture of `size` squared, cleared with the check
    /// colour through the plain API and read back: the control that tells
    /// the D3D11 implementation's behaviour from the renderer's.
    fn probe(
        device: &ID3D11Device,
        context: &ID3D11DeviceContext,
        label: &str,
        size: u32,
    ) -> Result<(), Box<dyn std::error::Error>> {
        let desc = D3D11_TEXTURE2D_DESC {
            Width: size,
            Height: size,
            MipLevels: 1,
            ArraySize: 1,
            Format: DXGI_FORMAT_R8G8B8A8_UNORM,
            SampleDesc: DXGI_SAMPLE_DESC {
                Count: 1,
                Quality: 0,
            },
            Usage: D3D11_USAGE_DEFAULT,
            BindFlags: 0x28,
            CPUAccessFlags: 0,
            MiscFlags: 0,
        };
        let mut texture: Option<ID3D11Texture2D> = None;
        unsafe { device.CreateTexture2D(&desc, None, Some(&mut texture))? };
        let texture = texture.ok_or("probe CreateTexture2D returned no texture")?;
        let mut view: Option<ID3D11RenderTargetView> = None;
        unsafe { device.CreateRenderTargetView(&texture, None, Some(&mut view))? };
        let view = view.ok_or("probe CreateRenderTargetView returned no view")?;
        unsafe { context.ClearRenderTargetView(&view, &CLEAR_COLOUR) };
        let pixels = read_back(device, context, &texture)?;
        println!("D4 diag probe {label}: {:?}", &pixels[..4]);
        Ok(())
    }

    /// A 24-bit bottom-up BMP of the read-back pixels.
    fn write_bmp(
        path: &std::path::Path,
        width: u32,
        height: u32,
        pixels: &[u8],
    ) -> Result<(), Box<dyn std::error::Error>> {
        let row_bytes = (width * 3 + 3) & !3;
        let image_bytes = row_bytes * height;
        let mut file = Vec::with_capacity(0x36 + image_bytes as usize);
        file.extend_from_slice(b"BM");
        file.extend_from_slice(&(0x36 + image_bytes).to_le_bytes());
        file.extend_from_slice(&0u32.to_le_bytes());
        file.extend_from_slice(&0x36u32.to_le_bytes());
        file.extend_from_slice(&40u32.to_le_bytes());
        file.extend_from_slice(&(width as i32).to_le_bytes());
        file.extend_from_slice(&(height as i32).to_le_bytes());
        file.extend_from_slice(&1u16.to_le_bytes());
        file.extend_from_slice(&24u16.to_le_bytes());
        file.extend_from_slice(&0u32.to_le_bytes());
        file.extend_from_slice(&image_bytes.to_le_bytes());
        file.extend_from_slice(&2835u32.to_le_bytes());
        file.extend_from_slice(&2835u32.to_le_bytes());
        file.extend_from_slice(&0u32.to_le_bytes());
        file.extend_from_slice(&0u32.to_le_bytes());
        let mut row = vec![0u8; row_bytes as usize];
        for y in (0..height).rev() {
            for x in 0..width {
                let at = ((y * width + x) * 4) as usize;
                let bgr = [pixels[at + 2], pixels[at + 1], pixels[at]];
                row[x as usize * 3..x as usize * 3 + 3].copy_from_slice(&bgr);
            }
            file.extend_from_slice(&row);
        }
        std::fs::write(path, file)?;
        Ok(())
    }

    /// The pixel at (x, y) as RGBA bytes.
    fn pixel(pixels: &[u8], x: usize, y: usize) -> [u8; 4] {
        let at = (y * SIZE as usize + x) * 4;
        pixels[at..at + 4].try_into().expect("a pixel")
    }

    fn check_pixels(pixels: &[u8]) -> (Vec<(&'static str, bool)>, usize) {
        let near = |a: [u8; 4], b: [u8; 3]| a[..3].iter().zip(b).all(|(x, y)| x.abs_diff(y) <= 2);
        let red = |p: [u8; 4]| near(p, RED);
        let green = |p: [u8; 4]| near(p, GREEN);
        let blue = |p: [u8; 4]| near(p, BLUE);
        // The clear colour rounded as the UNORM target stores it.
        let clear_bytes: [u8; 3] = CLEAR_COLOUR[..3]
            .iter()
            .map(|c| (c * 255.0).round() as u8)
            .collect::<Vec<u8>>()
            .try_into()
            .expect("three bytes");
        let clear = |p: [u8; 4]| near(p, clear_bytes);
        let checks = [
            (
                "the 0x0c action-2 clear filled the render target",
                clear(pixel(pixels, 10, 10)),
            ),
            (
                "first draw reaches the render target",
                red(pixel(pixels, 38, 38)),
            ),
            (
                "the constant buffer bound by 0x10 moved the second triangle",
                green(pixel(pixels, 192, 128)),
            ),
            (
                "the moved triangle left its unshifted place",
                clear(pixel(pixels, 64, 128)),
            ),
            (
                "the third draw lands inside the scissor rect",
                blue(pixel(pixels, 217, 217)),
            ),
            (
                "the scissor rect clips the third draw outside it",
                clear(pixel(pixels, 64, 230)),
            ),
            (
                "the nearer triangle keeps the overlap against the farther late draw",
                green(pixel(pixels, 179, 198)),
            ),
        ];
        let failed = checks.iter().filter(|(_, ok)| !ok).count();
        (checks.to_vec(), failed)
    }
}

#[cfg(windows)]
fn main() -> Result<(), Box<dyn std::error::Error>> {
    frame::main()
}

#[cfg(not(windows))]
fn main() {
    eprintln!("ow-render is a Windows D3D11 backend; this example needs Windows");
}
