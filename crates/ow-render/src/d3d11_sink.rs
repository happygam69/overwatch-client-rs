//! The D3D11 sink: the replay's `ID3D11DeviceContext` calls on a real
//! device, through the [`crate::state`] model.
//!
//! The replay object (`CmdQueueImpl` row + 0x20, R3 "Objects") is
//! `this+0x08` the context, `this+0x10` the context1, `this+0x18` the
//! `ID3DUserDefinedAnnotation` interface of the context, `this+0x30` the
//! `pm_dx11::Device` and `this+0x38` the profiler. This sink holds those
//! four read interfaces (the profiler is not in the image) plus the pm
//! resource tables ([`crate::device::DeviceResources`], [`crate::pm`]) the
//! records' handles resolve through.
//!
//! Every handle a record carries is a [`Handle`] the recorder wrote; a view
//! handle resolves in [`crate::pm::Resources`], a buffer handle through
//! `SyncBufferForUsage` (`FUN_1426781b0`, which creates the row the first
//! time a usage asks for it), a shader through the shader table. An
//! unregistered handle is an error, never a guessed pointer.
//!
//! **What the sink does not do.** The pm-internal calls the handlers make on
//! objects that are not in the image (`0x0f` step 9, the `0x22`/`0x23`
//! dirty-cache note, the `0x27`/`0x28` cache method, the `0x04` staging
//! create) are recorded in [`D3d11Sink::open_calls`] and skipped; every
//! `ID3D11DeviceContext` call around them is issued in the client's order.

use std::collections::HashMap;

use windows::core::ComInterface;
use windows::Win32::Graphics::Direct3D11::{
    ID3D11Buffer, ID3D11DepthStencilView, ID3D11Device, ID3D11DeviceContext, ID3D11DeviceContext1,
    ID3D11RenderTargetView, ID3D11Resource, ID3D11ShaderResourceView, ID3D11UnorderedAccessView,
    ID3D11View, ID3DUserDefinedAnnotation, D3D11_BOX, D3D11_BUFFER_DESC, D3D11_MAPPED_SUBRESOURCE,
    D3D11_MAP_READ,
};
use windows::Win32::Graphics::Dxgi::Common::DXGI_FORMAT;

use crate::device::{
    resolve_texture_view, texture_layers, texture_shader_resource_view_desc, DeviceResources,
    TextureViewDescriptor, ENGINE_FORMAT_TABLE, FORMAT_FLAG_TABLE,
};
use crate::pm::{Handle, SideArrays, TextureWord};
use crate::record::{DSV_BLOCK_BYTES, RTV_ROW_BYTES};
use crate::replay::{
    BindKind, ClearDepthStencilView, ClearRenderTargetView, ClearUnorderedAccessView,
    ConstantUpload, CopyBox, DispatchIndirect, Draw, DrawIndexed, DynamicAllocPair, Error,
    IndexBuffer, ObjectRecord, Opcode, OpenCall, QueryMarkerRow, QueryRow, QuerySlot,
    RenderTargetSet, ResolveSubresource, ResourcePair, SamplerBind, ScissorRect, StageBind,
    TextureRegionCopy, UpdateSubresource, VertexBuffers, Viewport,
};
use crate::state::{
    resolve_pending_targets, CacheSink, DepthStencilEntry, RenderTargetEntry, ReplayState,
    ResolveInfo, Stage, TargetSink, UavKind, ViewTable,
};

/// Set a decoded resolve's source subresource from the view record
/// (`[view+0x34]`, `0x14266e5cb`); a view the table does not know keeps
/// the decoded `0`.
fn fill_source_subresource(
    calls: &D3d11Calls<'_, '_>,
    view: Handle,
    resolve: &mut Option<ResolveInfo>,
) {
    if let Some(resolve) = resolve {
        if let Some(record) = calls.resources.view(view) {
            resolve.source_subresource = record.subresource;
        }
    }
}

/// The `+0x30`/`+0x34` fields of a pm record a resolve addresses.
struct ResolveRecord {
    format: u8,
    subresource: u32,
}

/// The sync masks the handlers pass (`FUN_1426781b0`'s third argument).
pub const SYNC_ANY: u32 = 0x3fff;
/// `SyncBufferForUsage(..., 8, ...)` for an indirect-args buffer (`0x31`).
pub const SYNC_INDIRECT: u32 = 8;
/// `SyncBufferForUsage(..., 4, ...)` for a constant buffer (`FUN_142676130`).
pub const SYNC_CONSTANT: u32 = 4;
/// `SyncBufferForUsage(..., 2, ...)` for a vertex buffer (`0x23`).
pub const SYNC_VERTEX: u32 = 2;
/// `SyncBufferForUsage(..., 1, ...)` for an index buffer (`0x22`).
pub const SYNC_INDEX: u32 = 1;
/// `SyncBufferForUsage(..., 0x3fff, 1)` for an unordered-access resource.
pub const SYNC_UNORDERED: u32 = 0x3fff;

/// The pm objects one replay binds.
struct PendingTargets {
    targets: Vec<RenderTargetEntry>,
    depth: Option<DepthStencilEntry>,
}

/// The sink.
pub struct D3d11Calls<'a, 'd> {
    pub context: &'a ID3D11DeviceContext,
    pub context1: &'a ID3D11DeviceContext1,
    pub device: &'a ID3D11Device,
    pub annotation: Option<ID3DUserDefinedAnnotation>,
    pub resources: &'a mut DeviceResources<'d>,
    pub sides: &'a SideArrays,
    /// The native buffers `SyncBufferForUsage` and `UploadConstants` returned,
    /// by the handle this sink handed out for them.
    native: HashMap<Handle, ID3D11Buffer>,
    next_native: Handle,
    /// The pm-internal calls the handlers could not make.
    pub open_calls: Vec<OpenCall>,
    /// The 0x28-byte rows appended by `0x38` (`this+0x88`).
    pub result_rows: Vec<QueryRow>,
    /// The 0x20-byte rows appended by `0x3b` (`this+0xa0`).
    pub marker_rows: Vec<QueryMarkerRow>,
    /// The names `0x33`/`0x35` began or marked, in order.
    pub events: Vec<String>,
}

fn windows_error(call: &'static str, error: windows::core::Error) -> Error {
    Error::Sink(format!("{call} failed: 0x{:08x}", error.code().0))
}

fn missing(what: &'static str) -> Error {
    Error::Sink(format!("{what} was null after a successful call"))
}

fn unresolved(opcode: Opcode, handle: Handle) -> Error {
    Error::UnresolvedHandle { opcode, handle }
}

impl<'a, 'd> D3d11Calls<'a, 'd> {
    /// Build the call surface for one replay.
    pub fn new(
        context: &'a ID3D11DeviceContext,
        context1: &'a ID3D11DeviceContext1,
        device: &'a ID3D11Device,
        resources: &'a mut DeviceResources<'d>,
        sides: &'a SideArrays,
    ) -> Self {
        let annotation = context.cast::<ID3DUserDefinedAnnotation>().ok();
        Self {
            context,
            context1,
            device,
            annotation,
            resources,
            sides,
            native: HashMap::new(),
            next_native: 0x1_0000_0000_0000,
            open_calls: Vec::new(),
            result_rows: Vec::new(),
            marker_rows: Vec::new(),
            events: Vec::new(),
        }
    }

    fn tables(&self) -> &crate::pm::Resources {
        self.resources.resources()
    }

    fn remember(&mut self, buffer: ID3D11Buffer) -> Handle {
        let handle = self.next_native;
        self.next_native += 0x10;
        self.native.insert(handle, buffer);
        handle
    }

    fn native(&self, handle: Handle) -> Result<Option<ID3D11Buffer>, Error> {
        Ok(match handle {
            0 => None,
            other => Some(
                self.native
                    .get(&other)
                    .cloned()
                    .ok_or(Error::UnresolvedHandle {
                        opcode: Opcode::Draw,
                        handle,
                    })?,
            ),
        })
    }

    fn sync(
        &mut self,
        opcode: Opcode,
        resource: Handle,
        usage: u32,
        write: bool,
    ) -> Result<Handle, Error> {
        if resource == 0 {
            return Ok(0);
        }
        let buffer = self
            .resources
            .sync_buffer_for_usage(resource, usage, write, Some(self.context))
            .map_err(|e| Error::Sink(format!("SyncBufferForUsage: {e}")))?
            .ok_or(unresolved(opcode, resource))?;
        Ok(self.remember(buffer))
    }

    fn render_target(&self, opcode: Opcode, view: Handle) -> Result<ID3D11RenderTargetView, Error> {
        self.tables()
            .render_target(view)
            .cloned()
            .ok_or(unresolved(opcode, view))
    }

    fn depth_stencil(&self, opcode: Opcode, view: Handle) -> Result<ID3D11DepthStencilView, Error> {
        self.tables()
            .depth_stencil(view)
            .cloned()
            .ok_or(unresolved(opcode, view))
    }

    fn unordered_access(
        &self,
        opcode: Opcode,
        view: Handle,
    ) -> Result<ID3D11UnorderedAccessView, Error> {
        self.tables()
            .unordered_access(view)
            .cloned()
            .ok_or(unresolved(opcode, view))
    }

    fn tables_mut(&mut self) -> &mut crate::pm::Resources {
        self.resources.resources_mut()
    }

    /// The aligned byte size of a pm buffer record (`buffer+0x20`).
    fn buffer_size(&self, handle: Handle) -> Option<u32> {
        self.resources.buffer(handle).map(|state| state.size)
    }

    /// A pm record the resolve handlers address (`0x14266d326..0x14266d353`):
    /// `+0x08` the native resource, `+0x30` the format byte, `+0x34` the
    /// subresource. A texture descriptor carries all three; a view carries
    /// them in its record and owns the resource through the view.
    fn resolve_resource(
        &self,
        opcode: Opcode,
        handle: Handle,
    ) -> Result<(ID3D11Resource, ResolveRecord), Error> {
        if let Some(crate::pm::Resource::Texture(texture)) = self.tables().resource(handle) {
            return Ok((
                texture.native.clone(),
                ResolveRecord {
                    format: texture.format,
                    subresource: texture.subresource,
                },
            ));
        }
        let tables = self.tables();
        let view = match (tables.render_target(handle), tables.depth_stencil(handle)) {
            (Some(render_target), _) => render_target.cast::<ID3D11View>(),
            (None, Some(depth)) => depth.cast::<ID3D11View>(),
            (None, None) => Err(windows::core::Error::from(
                windows::Win32::Foundation::E_POINTER,
            )),
        };
        let view = view.map_err(|e| Error::Sink(format!("QueryInterface: {e}")))?;
        let resource =
            unsafe { view.GetResource() }.map_err(|e| Error::Sink(format!("GetResource: {e}")))?;
        let record = self
            .resources
            .view(handle)
            .ok_or_else(|| unresolved(opcode, handle))?;
        Ok((
            resource,
            ResolveRecord {
                format: record.format,
                subresource: record.subresource,
            },
        ))
    }

    fn texture(
        &self,
        opcode: Opcode,
        handle: Handle,
    ) -> Result<(ID3D11Resource, TextureWord), Error> {
        match self.tables().resource(handle) {
            Some(crate::pm::Resource::Texture(texture)) => {
                Ok((texture.native.clone(), texture.word))
            }
            _ => Err(unresolved(opcode, handle)),
        }
    }

    fn name(&self, handle: Handle) -> Result<String, Error> {
        let bytes = self
            .sides
            .get(handle)
            .ok_or(Error::SideArrayOutOfRange { handle, needed: 1 })?;
        let end = bytes.iter().position(|&b| b == 0).unwrap_or(bytes.len());
        Ok(String::from_utf8_lossy(&bytes[..end]).into_owned())
    }

    fn constant_buffer_stage(
        &mut self,
        stage: u8,
        start: u32,
        buffer: Handle,
    ) -> Result<(), Error> {
        let stage = stage_from_byte(stage).ok_or(Error::UnknownStage {
            opcode: Opcode::ConstantUpload,
            stage,
        })?;
        self.set_constant_buffers(stage, start, &[buffer]);
        Ok(())
    }

    fn query_set(&self, opcode: Opcode, set: Handle) -> Result<&crate::pm::QuerySet, Error> {
        self.tables().query_set(set).ok_or(unresolved(opcode, set))
    }
}

/// The stage byte of the bind records and the sampler table.
fn stage_from_byte(byte: u8) -> Option<Stage> {
    match byte {
        0 => Some(Stage::Vs),
        1 => Some(Stage::Hs),
        2 => Some(Stage::Ds),
        3 => Some(Stage::Gs),
        6 => Some(Stage::Ps),
        7 => Some(Stage::Cs),
        _ => None,
    }
}

/// `TestViewAlias`'s `GetResource` side over the handle tables: a snapshot
/// of view → resource, taken before the model borrows the call surface.
pub struct SinkViewTable {
    views: HashMap<Handle, Handle>,
}

impl SinkViewTable {
    pub fn snapshot(calls: &D3d11Calls<'_, '_>) -> Self {
        Self {
            views: calls.resources.view_resources().collect(),
        }
    }
}

impl ViewTable for SinkViewTable {
    fn get_resource(&self, view: Handle) -> Handle {
        self.views.get(&view).copied().unwrap_or(0)
    }
}

impl CacheSink for D3d11Calls<'_, '_> {
    fn set_render_targets(&mut self, views: &[Handle], depth: Option<Handle>) {
        let targets: Vec<Option<ID3D11RenderTargetView>> = views
            .iter()
            .map(|view| self.tables().render_target(*view).cloned())
            .collect();
        let depth = depth.and_then(|view| self.tables().depth_stencil(view).cloned());
        unsafe {
            self.context
                .OMSetRenderTargets(Some(&targets), depth.as_ref());
        }
    }

    fn om_set_render_targets_and_uavs(&mut self, first: u32, views: &[Handle]) {
        let uavs: Vec<Option<ID3D11UnorderedAccessView>> = views
            .iter()
            .map(|view| self.tables().unordered_access(*view).cloned())
            .collect();
        // The typed wrapper derives NumViews from the RTV slice; the
        // client's idiom is NumViews = 0xffffffff with null arrays, so the
        // vtable slot (`+0x110`) is called directly.
        unsafe {
            (windows::core::Interface::vtable(self.context)
                .OMSetRenderTargetsAndUnorderedAccessViews)(
                windows::core::Interface::as_raw(self.context),
                0xffff_ffff,
                std::ptr::null(),
                std::ptr::null_mut(),
                first,
                uavs.len() as u32,
                uavs.as_ptr() as *const *mut std::ffi::c_void,
                std::ptr::null(),
            );
        }
    }

    fn om_set_depth_stencil_state(&mut self, state: Handle, stencil_ref: u32) {
        let state = self.tables().depth_stencil_state(state).cloned();
        unsafe {
            self.context
                .OMSetDepthStencilState(state.as_ref(), stencil_ref);
        }
    }

    fn om_set_blend_state(&mut self, state: Handle, factor: [f32; 4], sample_mask: u32) {
        let state = self.tables().blend_state(state).cloned();
        unsafe {
            self.context
                .OMSetBlendState(state.as_ref(), Some(&factor), sample_mask);
        }
    }

    fn rs_set_state(&mut self, state: Handle) {
        let state = self.tables().rasterizer_state(state).cloned();
        unsafe {
            self.context.RSSetState(state.as_ref());
        }
    }

    fn ia_set_input_layout(&mut self, layout: Handle) {
        let layout = self.tables().input_layout(layout).cloned();
        unsafe {
            self.context.IASetInputLayout(layout.as_ref());
        }
    }

    fn ia_set_primitive_topology(&mut self, topology: u32) {
        unsafe {
            self.context.IASetPrimitiveTopology(
                windows::Win32::Graphics::Direct3D::D3D_PRIMITIVE_TOPOLOGY(topology as i32),
            );
        }
    }

    fn vs_set_shader(&mut self, shader: Handle) {
        let shader = self.tables().vertex_shader(shader).cloned();
        unsafe {
            self.context.VSSetShader(shader.as_ref(), None);
        }
    }

    fn hs_set_shader(&mut self, shader: Handle) {
        let shader = match self.resources.shader(shader).map(|state| &state.native) {
            Some(crate::device::Shader::Hull(hull)) => Some(hull.clone()),
            _ => None,
        };
        unsafe {
            self.context.HSSetShader(shader.as_ref(), None);
        }
    }

    fn ds_set_shader(&mut self, shader: Handle) {
        let shader = match self.resources.shader(shader).map(|state| &state.native) {
            Some(crate::device::Shader::Domain(domain)) => Some(domain.clone()),
            _ => None,
        };
        unsafe {
            self.context.DSSetShader(shader.as_ref(), None);
        }
    }

    fn gs_set_shader(&mut self, shader: Handle) {
        let shader = match self.resources.shader(shader).map(|state| &state.native) {
            Some(crate::device::Shader::Geometry(geometry)) => Some(geometry.clone()),
            _ => None,
        };
        unsafe {
            self.context.GSSetShader(shader.as_ref(), None);
        }
    }

    fn ps_set_shader(&mut self, shader: Handle) {
        let shader = self.tables().pixel_shader(shader).cloned();
        unsafe {
            self.context.PSSetShader(shader.as_ref(), None);
        }
    }

    fn cs_set_shader(&mut self, shader: Handle) {
        let shader = match self.resources.shader(shader).map(|state| &state.native) {
            Some(crate::device::Shader::Compute(compute)) => Some(compute.clone()),
            _ => None,
        };
        unsafe {
            self.context.CSSetShader(shader.as_ref(), None);
        }
    }

    fn set_constant_buffers(&mut self, stage: Stage, start: u32, buffers: &[Handle]) {
        let resolved: Vec<Option<ID3D11Buffer>> = buffers
            .iter()
            .map(|buffer| self.native.get(buffer).cloned())
            .collect();
        unsafe {
            match stage {
                Stage::Vs => self.context.VSSetConstantBuffers(start, Some(&resolved)),
                Stage::Hs => self.context.HSSetConstantBuffers(start, Some(&resolved)),
                Stage::Ds => self.context.DSSetConstantBuffers(start, Some(&resolved)),
                Stage::Gs => self.context.GSSetConstantBuffers(start, Some(&resolved)),
                Stage::Ps => self.context.PSSetConstantBuffers(start, Some(&resolved)),
                Stage::Cs => self.context.CSSetConstantBuffers(start, Some(&resolved)),
            }
        }
    }

    fn set_constant_buffers1(
        &mut self,
        stage: Stage,
        start: u32,
        buffers: &[Handle],
        firsts: &[u32],
        nums: &[u32],
    ) {
        let resolved: Vec<Option<ID3D11Buffer>> = buffers
            .iter()
            .map(|buffer| self.native.get(buffer).cloned())
            .collect();
        unsafe {
            match stage {
                Stage::Vs => self.context1.VSSetConstantBuffers1(
                    start,
                    resolved.len() as u32,
                    Some(resolved.as_ptr()),
                    Some(firsts.as_ptr()),
                    Some(nums.as_ptr()),
                ),
                Stage::Hs => self.context1.HSSetConstantBuffers1(
                    start,
                    resolved.len() as u32,
                    Some(resolved.as_ptr()),
                    Some(firsts.as_ptr()),
                    Some(nums.as_ptr()),
                ),
                Stage::Ds => self.context1.DSSetConstantBuffers1(
                    start,
                    resolved.len() as u32,
                    Some(resolved.as_ptr()),
                    Some(firsts.as_ptr()),
                    Some(nums.as_ptr()),
                ),
                Stage::Gs => self.context1.GSSetConstantBuffers1(
                    start,
                    resolved.len() as u32,
                    Some(resolved.as_ptr()),
                    Some(firsts.as_ptr()),
                    Some(nums.as_ptr()),
                ),
                Stage::Ps => self.context1.PSSetConstantBuffers1(
                    start,
                    resolved.len() as u32,
                    Some(resolved.as_ptr()),
                    Some(firsts.as_ptr()),
                    Some(nums.as_ptr()),
                ),
                Stage::Cs => self.context1.CSSetConstantBuffers1(
                    start,
                    resolved.len() as u32,
                    Some(resolved.as_ptr()),
                    Some(firsts.as_ptr()),
                    Some(nums.as_ptr()),
                ),
            }
        }
    }

    fn set_shader_resources(&mut self, stage: Stage, start: u32, views: &[Handle]) {
        let resolved: Vec<Option<ID3D11ShaderResourceView>> = views
            .iter()
            .map(|view| self.tables().shader_resource(*view).cloned())
            .collect();
        unsafe {
            match stage {
                Stage::Vs => self.context.VSSetShaderResources(start, Some(&resolved)),
                Stage::Hs => self.context.HSSetShaderResources(start, Some(&resolved)),
                Stage::Ds => self.context.DSSetShaderResources(start, Some(&resolved)),
                Stage::Gs => self.context.GSSetShaderResources(start, Some(&resolved)),
                Stage::Ps => self.context.PSSetShaderResources(start, Some(&resolved)),
                Stage::Cs => self.context.CSSetShaderResources(start, Some(&resolved)),
            }
        }
    }

    fn cs_set_unordered_access_views(&mut self, start: u32, views: &[Handle]) {
        let resolved: Vec<Option<ID3D11UnorderedAccessView>> = views
            .iter()
            .map(|view| self.tables().unordered_access(*view).cloned())
            .collect();
        unsafe {
            self.context.CSSetUnorderedAccessViews(
                start,
                resolved.len() as u32,
                Some(resolved.as_ptr()),
                None,
            );
        }
    }

    fn set_samplers(&mut self, stage: Stage, start: u32, samplers: &[Handle]) {
        let resolved: Vec<Option<windows::Win32::Graphics::Direct3D11::ID3D11SamplerState>> =
            samplers
                .iter()
                .map(|sampler| self.tables().sampler(*sampler).cloned())
                .collect();
        unsafe {
            match stage {
                Stage::Vs => self.context.VSSetSamplers(start, Some(&resolved)),
                Stage::Hs => self.context.HSSetSamplers(start, Some(&resolved)),
                Stage::Ds => self.context.DSSetSamplers(start, Some(&resolved)),
                Stage::Gs => self.context.GSSetSamplers(start, Some(&resolved)),
                Stage::Ps => self.context.PSSetSamplers(start, Some(&resolved)),
                Stage::Cs => self.context.CSSetSamplers(start, Some(&resolved)),
            }
        }
    }

    fn sync_buffer_for_usage(&mut self, resource: Handle, usage: u32, write: bool) -> Handle {
        self.sync(Opcode::Draw, resource, usage, write)
            .unwrap_or_else(|error| {
                // The client's `FUN_1426781b0` returns null for a buffer it
                // cannot create and the handler skips the record
                // (`0x142670c30`); the failure is reported, not hidden.
                self.open_calls
                    .push(OpenCall::SyncFailed { resource, usage });
                println!(
                    "renderer: D4: SyncBufferForUsage(0x{resource:x}, {usage}) failed: {error}"
                );
                0
            })
    }

    fn upload_constants(&mut self, buffer: Handle, key: u32, offset: u32, size: u32) -> Handle {
        match self
            .resources
            .upload_constants(buffer, key as u64, offset, size)
            .ok()
            .flatten()
        {
            Some(native) => self.remember(native),
            None => 0,
        }
    }

    fn open_pm_blend(&mut self, kind: u8, arg_68: f32, arg_6c: f32) {
        self.open_calls.push(OpenCall::PmBlend {
            kind,
            arg_68,
            arg_6c,
        });
    }
}

impl TargetSink for D3d11Calls<'_, '_> {
    fn clear_render_target_view(&mut self, view: Handle, colour: [f32; 4]) {
        if let Some(view) = self.tables().render_target(view) {
            unsafe {
                self.context.ClearRenderTargetView(view, &colour);
            }
        }
    }

    fn release_render_target_view(&mut self, view: Handle) {
        let render_target = self.tables().render_target(view).cloned();
        let depth = self.tables().depth_stencil(view).cloned();
        let view = match (render_target, depth) {
            (Some(render_target), _) => render_target.cast::<ID3D11View>().ok(),
            (None, Some(depth)) => depth.cast::<ID3D11View>().ok(),
            (None, None) => None,
        };
        if let Some(view) = view.as_ref() {
            unsafe {
                self.context1.DiscardView(view);
            }
        }
    }

    fn clear_depth_stencil_view(&mut self, view: Handle, flags: u32, depth: f32, stencil: u8) {
        if let Some(view) = self.tables().depth_stencil(view) {
            unsafe {
                self.context
                    .ClearDepthStencilView(view, flags, depth, stencil);
            }
        }
    }

    fn resolve_subresource(
        &mut self,
        destination: Handle,
        source_view: Handle,
        source_subresource: u32,
    ) {
        // `[view+8]` is the view record's resource and `[view+0x34]` its
        // subresource (`0x14266e5a4`, `0x14266e5cb`).
        let source = self
            .tables()
            .render_target(source_view)
            .map(|view| unsafe { view.GetResource() }.ok())
            .or_else(|| {
                self.tables()
                    .depth_stencil(source_view)
                    .map(|view| unsafe { view.GetResource() }.ok())
            })
            .flatten();
        let Some(source) = source else {
            return;
        };
        let Ok((destination, record)) =
            self.resolve_resource(Opcode::RenderTargetApply, destination)
        else {
            return;
        };
        let Some(format) = ENGINE_FORMAT_TABLE.get(record.format as usize).copied() else {
            return;
        };
        unsafe {
            self.context.ResolveSubresource(
                &destination,
                record.subresource,
                &source,
                source_subresource,
                DXGI_FORMAT(format as i32),
            );
        }
    }
}

/// The sink: the replay state model driving the D3D11 call surface.
pub struct D3d11Sink<'a, 'd> {
    pub calls: D3d11Calls<'a, 'd>,
    pub state: ReplayState,
    pending: Option<PendingTargets>,
}

impl<'a, 'd> D3d11Sink<'a, 'd> {
    /// Build the sink for one replay. `tracked_constant_buffers` is
    /// `([device+0x390] >> 0x1d) & 1` (`FUN_142661c40`).
    pub fn new(
        context: &'a ID3D11DeviceContext,
        context1: &'a ID3D11DeviceContext1,
        device: &'a ID3D11Device,
        resources: &'a mut DeviceResources<'d>,
        sides: &'a SideArrays,
        tracked_constant_buffers: bool,
    ) -> Self {
        Self {
            calls: D3d11Calls::new(context, context1, device, resources, sides),
            state: ReplayState::new(tracked_constant_buffers),
            pending: None,
        }
    }

    /// The pm-internal calls the handlers reported as open.
    pub fn open_calls(&self) -> &[OpenCall] {
        &self.calls.open_calls
    }
}

impl crate::replay::Sink for D3d11Sink<'_, '_> {
    fn end(&mut self) -> Result<(), Error> {
        self.state.end_record(&mut self.calls);
        Ok(())
    }

    fn missing_opcode(&mut self, opcode: u32) -> Result<(), Error> {
        println!("renderer: D4: D3D11: missing op code: {opcode}");
        Ok(())
    }

    fn open(&mut self, opcode: Opcode, reason: &'static str) -> Result<(), Error> {
        println!(
            "renderer: D4: opcode 0x{:02x} ({}) open: {reason}",
            opcode.as_u32(),
            opcode.name()
        );
        Ok(())
    }

    fn open_call(&mut self, call: OpenCall) -> Result<(), Error> {
        self.calls.open_calls.push(call);
        Ok(())
    }

    fn buffer_copy(&mut self, record: crate::replay::BufferCopy) -> Result<(), Error> {
        let opcode = Opcode::BufferCopy;
        let source = self.calls.sync(opcode, record.source, SYNC_ANY, false)?;
        if source == 0 {
            return Ok(());
        }
        let destination = match self.calls.tables().resource(record.destination) {
            Some(resource) => resource,
            None => return Err(unresolved(opcode, record.destination)),
        };
        match destination {
            crate::pm::Resource::CpuBuffer(cpu) => {
                // The readback path (`0x14266c849..`): a staging buffer, a
                // boxed copy, `Map(READ)`, the memcpy into the CPU data,
                // `Unmap`.
                let size = record.size as u32;
                let desc = D3D11_BUFFER_DESC {
                    ByteWidth: size,
                    Usage: windows::Win32::Graphics::Direct3D11::D3D11_USAGE_STAGING,
                    BindFlags: 0,
                    CPUAccessFlags: 0x2_0000,
                    MiscFlags: 0,
                    StructureByteStride: 0,
                };
                let mut staging: Option<ID3D11Buffer> = None;
                unsafe {
                    self.calls
                        .device
                        .CreateBuffer(&desc, None, Some(&mut staging))
                        .map_err(|e| windows_error("ID3D11Device::CreateBuffer", e))?;
                    let staging = staging.ok_or(missing("staging buffer"))?;
                    let source = self.calls.native(source)?.ok_or(missing("source buffer"))?;
                    let offset = record.offset;
                    let box_ = D3D11_BOX {
                        left: offset,
                        top: 0,
                        front: 0,
                        right: offset.wrapping_add(size),
                        bottom: 1,
                        back: 1,
                    };
                    self.calls.context.CopySubresourceRegion(
                        &staging,
                        0,
                        0,
                        0,
                        0,
                        &source,
                        0,
                        Some(&box_),
                    );
                    let mut mapped = D3D11_MAPPED_SUBRESOURCE::default();
                    if self
                        .calls
                        .context
                        .Map(&staging, 0, D3D11_MAP_READ, 0, Some(&mut mapped))
                        .is_ok()
                    {
                        let size = size as usize;
                        let start = offset as usize;
                        if cpu.readable && start + size <= cpu.data.len() {
                            let data = std::slice::from_raw_parts(mapped.pData as *const u8, size);
                            // `memcpy([B+0x28] + off, mapped.pData, size)`.
                            // The CPU buffer is the engine's; the copy lands
                            // in its data through a temporary borrow.
                            if let Some(crate::pm::Resource::CpuBuffer(buffer)) = self
                                .calls
                                .resources
                                .resources_mut()
                                .resource_mut(record.destination)
                            {
                                buffer.data[start..start + size].copy_from_slice(data);
                            }
                        }
                        self.calls.context.Unmap(&staging, 0);
                    }
                }
            }
            _ => {
                let destination = self
                    .calls
                    .sync(opcode, record.destination, SYNC_ANY, true)?;
                if destination == 0 {
                    return Ok(());
                }
                let whole = record.x == 0
                    && self.calls.buffer_size(record.destination) == Some(record.size as u32);
                let box_ = D3D11_BOX {
                    left: record.offset,
                    top: 0,
                    front: 0,
                    right: record.offset.wrapping_add(record.size as u32),
                    bottom: 1,
                    back: 1,
                };
                unsafe {
                    self.calls.context.CopySubresourceRegion(
                        &self
                            .calls
                            .native(destination)?
                            .ok_or(missing("destination buffer"))?,
                        0,
                        record.x,
                        0,
                        0,
                        &self.calls.native(source)?.ok_or(missing("source buffer"))?,
                        0,
                        if whole { None } else { Some(&box_) },
                    );
                }
            }
        }
        Ok(())
    }

    fn texture_region_copy(&mut self, record: TextureRegionCopy) -> Result<(), Error> {
        let opcode = Opcode::TextureRegionCopy;
        let (source, source_word) = self.calls.texture(opcode, record.source)?;
        let (destination, destination_word) = self.calls.texture(opcode, record.destination)?;
        let flags = format_flags(source_word.format);
        if flags & 0x10 != 0 {
            // Block rounding (`FUN_14265b2c0` / `FUN_141f122f0`) is not
            // decoded; the copy is not issued with guessed extents.
            self.calls.open_calls.push(OpenCall::StagingTextureCreate);
            return Ok(());
        }
        let back = record.source_array.wrapping_add(record.z).wrapping_add(
            record
                .destination_array
                .wrapping_mul(destination_word.mips()),
        );
        let box_ = CopyBox {
            left: record.left,
            top: record.top,
            front: record.front,
            right: record.left.wrapping_add(record.width),
            bottom: record.top.wrapping_add(record.height),
            back,
        };
        let native = D3D11_BOX {
            left: box_.left,
            top: box_.top,
            front: box_.front,
            right: box_.right,
            bottom: box_.bottom,
            back: box_.back,
        };
        unsafe {
            self.calls.context.CopySubresourceRegion(
                &destination,
                calc_subresource(
                    record.destination_mip,
                    record.destination_array,
                    destination_word.mips(),
                ),
                record.x,
                record.y,
                record.z,
                &source,
                calc_subresource(record.source_mip, record.source_array, source_word.mips()),
                if flags & 0x20 != 0 {
                    None
                } else {
                    Some(&native)
                },
            );
        }
        Ok(())
    }

    fn update_subresource(&mut self, record: UpdateSubresource) -> Result<(), Error> {
        let opcode = Opcode::UpdateSubresource;
        let data = match self.calls.tables().resource(record.data) {
            Some(crate::pm::Resource::CpuBuffer(cpu)) => cpu.data.clone(),
            _ => return Err(unresolved(opcode, record.data)),
        };
        if data.is_empty() {
            return Ok(());
        }
        let (destination, word) = self.calls.texture(opcode, record.destination)?;
        let flags = format_flags(word.format);
        let front = if word.dim == 8 { record.array } else { 0 };
        let box_ = D3D11_BOX {
            left: record.left,
            top: record.top,
            front,
            right: record.left.wrapping_add(record.width),
            bottom: record.top.wrapping_add(record.height),
            back: front.wrapping_add(record.depth),
        };
        let depth_pitch = record.height.wrapping_mul(record.row_pitch);
        let start = record.offset as usize;
        let Some(slice) = data.get(start..) else {
            return Err(Error::SideArrayOutOfRange {
                handle: record.data,
                needed: start,
            });
        };
        unsafe {
            self.calls.context.UpdateSubresource(
                &destination,
                calc_subresource(record.mip, record.array, word.mips()),
                if flags & 0x20 != 0 { None } else { Some(&box_) },
                slice.as_ptr() as *const _,
                record.row_pitch,
                depth_pitch,
            );
        }
        Ok(())
    }

    fn texture_readback(&mut self, _record: UpdateSubresource) -> Result<(), Error> {
        // `FUN_142669b10` (the staging texture create) is not in the image.
        self.calls.open_calls.push(OpenCall::StagingTextureCreate);
        Ok(())
    }

    fn copy_resource(&mut self, record: ResourcePair) -> Result<(), Error> {
        let opcode = Opcode::CopyResource;
        let source = self.calls.sync(opcode, record.source, SYNC_ANY, false)?;
        let destination = self
            .calls
            .sync(opcode, record.destination, SYNC_ANY, true)?;
        if source == 0 || destination == 0 {
            return Ok(());
        }
        unsafe {
            self.calls.context.CopyResource(
                &self
                    .calls
                    .native(destination)?
                    .ok_or(missing("destination"))?,
                &self.calls.native(source)?.ok_or(missing("source"))?,
            );
        }
        Ok(())
    }

    fn copy_resource_objects(&mut self, record: ResourcePair) -> Result<(), Error> {
        let opcode = Opcode::CopyResourceObjects;
        let (source, _) = self.calls.texture(opcode, record.source)?;
        let (destination, _) = self.calls.texture(opcode, record.destination)?;
        unsafe {
            self.calls.context.CopyResource(&destination, &source);
        }
        Ok(())
    }

    fn clear_render_target_view(&mut self, record: ClearRenderTargetView) -> Result<(), Error> {
        let view = self
            .calls
            .render_target(Opcode::ClearRenderTargetView, record.view)?;
        unsafe {
            self.calls
                .context
                .ClearRenderTargetView(&view, &record.colour);
        }
        Ok(())
    }

    fn clear_depth_stencil_view(&mut self, record: ClearDepthStencilView) -> Result<(), Error> {
        let view = self
            .calls
            .depth_stencil(Opcode::ClearDepthStencilView, record.view)?;
        unsafe {
            self.calls.context.ClearDepthStencilView(
                &view,
                record.flags,
                record.depth,
                record.stencil,
            );
        }
        Ok(())
    }

    fn clear_unordered_access_view_float(
        &mut self,
        record: ClearUnorderedAccessView,
    ) -> Result<(), Error> {
        let opcode = Opcode::ClearUnorderedAccessViewFloat;
        self.calls
            .sync(opcode, record.resource, SYNC_UNORDERED, true)?;
        let view = self.calls.unordered_access(opcode, record.view)?;
        let values = [
            f32::from_bits(record.values[0]),
            f32::from_bits(record.values[1]),
            f32::from_bits(record.values[2]),
            f32::from_bits(record.values[3]),
        ];
        unsafe {
            self.calls
                .context
                .ClearUnorderedAccessViewFloat(&view, &values);
        }
        Ok(())
    }

    fn clear_unordered_access_view_uint(
        &mut self,
        record: ClearUnorderedAccessView,
    ) -> Result<(), Error> {
        let opcode = Opcode::ClearUnorderedAccessViewUint;
        self.calls
            .sync(opcode, record.resource, SYNC_UNORDERED, true)?;
        let view = self.calls.unordered_access(opcode, record.view)?;
        unsafe {
            self.calls
                .context
                .ClearUnorderedAccessViewUint(&view, &record.values);
        }
        Ok(())
    }

    fn resolve_subresource(&mut self, record: ResolveSubresource) -> Result<(), Error> {
        let opcode = Opcode::ResolveSubresource;
        // `pSrcResource = [src+8]`, `SrcSubresource = [src+0x34]`
        // (`0x14266d34b..0x14266d353`): the source is addressed like the
        // destination, through the pm record.
        let (source, source_record) = self.calls.resolve_resource(opcode, record.source)?;
        let (destination, destination_record) =
            self.calls.resolve_resource(opcode, record.destination)?;
        let format = ENGINE_FORMAT_TABLE
            .get(destination_record.format as usize)
            .copied()
            .ok_or(Error::Sink(format!(
                "engine format byte 0x{:02x} is outside the read table",
                destination_record.format
            )))?;
        unsafe {
            self.calls.context.ResolveSubresource(
                &destination,
                destination_record.subresource,
                &source,
                source_record.subresource,
                DXGI_FORMAT(format as i32),
            );
        }
        Ok(())
    }

    fn render_target_set(&mut self, record: RenderTargetSet) -> Result<(), Error> {
        // The rows and the block are read from the side arrays, as the
        // client reads its S2 copies (`0x14266d383`, `0x14266d443`).
        let count = record.count as usize;
        let rows =
            self.calls
                .sides
                .get(record.render_targets)
                .ok_or(Error::SideArrayOutOfRange {
                    handle: record.render_targets,
                    needed: 1,
                })?;
        if rows.len() < count * RTV_ROW_BYTES {
            return Err(Error::SideArrayOutOfRange {
                handle: record.render_targets,
                needed: count * RTV_ROW_BYTES,
            });
        }
        let mut targets: Vec<RenderTargetEntry> = Vec::with_capacity(count);
        for row in rows[..count * RTV_ROW_BYTES].chunks_exact(RTV_ROW_BYTES) {
            let row: &[u8; RTV_ROW_BYTES] = row.try_into().expect("a 0x30-byte row");
            let mut entry = RenderTargetEntry::from_row(row);
            let view = entry.desc.view;
            fill_source_subresource(&self.calls, view, &mut entry.resolve);
            targets.push(entry);
        }
        let depth =
            if record.depth_stencil == 0 {
                None
            } else {
                let block = self.calls.sides.get(record.depth_stencil).ok_or(
                    Error::SideArrayOutOfRange {
                        handle: record.depth_stencil,
                        needed: 1,
                    },
                )?;
                let block: &[u8; DSV_BLOCK_BYTES] = block
                    .get(..DSV_BLOCK_BYTES)
                    .and_then(|block| block.try_into().ok())
                    .ok_or(Error::SideArrayOutOfRange {
                        handle: record.depth_stencil,
                        needed: DSV_BLOCK_BYTES,
                    })?;
                let mut entry = DepthStencilEntry::from_block(block);
                let view = entry.desc.view;
                fill_source_subresource(&self.calls, view, &mut entry.resolve);
                Some(entry)
            };
        self.pending = Some(PendingTargets {
            targets: targets[..count].to_vec(),
            depth,
        });
        let table = SinkViewTable::snapshot(&self.calls);
        self.state
            .apply_targets(&targets[..count], depth, &table, &mut self.calls);
        Ok(())
    }

    fn render_target_apply(&mut self) -> Result<(), Error> {
        let Some(pending) = self.pending.take() else {
            return Err(Error::NoPendingTargets);
        };
        resolve_pending_targets(&pending.targets, pending.depth, &mut self.calls);
        Ok(())
    }

    fn graphics_reset(&mut self, record: ObjectRecord) -> Result<(), Error> {
        let opcode = Opcode::GraphicsReset;
        let pipeline = self
            .calls
            .tables()
            .pipeline(record.object)
            .ok_or(unresolved(opcode, record.object))?
            .clone();
        self.state.op_0e_graphics_reset(&pipeline, &mut self.calls);
        Ok(())
    }

    fn render_state_apply(&mut self, record: ObjectRecord) -> Result<(), Error> {
        let opcode = Opcode::RenderStateApply;
        let state = self
            .calls
            .tables()
            .render_state(record.object)
            .ok_or(unresolved(opcode, record.object))?
            .clone();
        self.state.op_0f_apply_state(&state, &mut self.calls);
        Ok(())
    }

    fn constant_buffers(&mut self, record: StageBind) -> Result<(), Error> {
        self.state.op_10_constant_buffers(
            record.stage,
            record.start,
            &record.descriptors,
            &mut self.calls,
        );
        Ok(())
    }

    fn shader_resources(&mut self, record: StageBind) -> Result<(), Error> {
        self.state.op_16_shader_resources(
            record.stage,
            record.start,
            &record.descriptors,
            &mut self.calls,
        );
        Ok(())
    }

    fn unordered_access_views(&mut self, record: StageBind) -> Result<(), Error> {
        let kind = match record.kind {
            BindKind::UnorderedAccessViews if record.stage == Stage::Cs => UavKind::Cs,
            BindKind::UnorderedAccessViews => UavKind::Om,
            _ => unreachable!("UAV records carry the UAV kind"),
        };
        self.state.op_1e_unordered_access_views(
            kind,
            record.start,
            &record.descriptors,
            &mut self.calls,
        );
        Ok(())
    }

    fn samplers(&mut self, record: SamplerBind) -> Result<(), Error> {
        self.state.op_1c_samplers(
            record.stage_index,
            record.start,
            &record.samplers,
            &mut self.calls,
        );
        Ok(())
    }

    fn constant_upload(&mut self, record: ConstantUpload) -> Result<(), Error> {
        if record.key == 0 {
            return Ok(());
        }
        let size16 = record.size.wrapping_add(15) & !15;
        let packed = ((record.start | ((record.stage as u32) << 4)) << 16) | (size16 >> 4);
        let buffer = self.calls.upload_constants(record.key, packed, 0, size16);
        if buffer == 0 {
            return Ok(());
        }
        self.calls
            .constant_buffer_stage(record.stage, record.start, buffer)
    }

    fn index_buffer(&mut self, record: IndexBuffer) -> Result<(), Error> {
        let opcode = Opcode::IndexBuffer;
        let buffer = self.calls.sync(opcode, record.buffer, SYNC_INDEX, false)?;
        if buffer == 0 {
            return Ok(());
        }
        let native = self.calls.native(buffer)?.ok_or(missing("index buffer"))?;
        unsafe {
            self.calls.context.IASetIndexBuffer(
                &native,
                DXGI_FORMAT(record.format as i32),
                record.offset,
            );
        }
        self.calls.open_calls.push(OpenCall::DirtyCacheNote {
            buffer: record.buffer,
        });
        Ok(())
    }

    fn vertex_buffers(&mut self, record: VertexBuffers) -> Result<(), Error> {
        let opcode = Opcode::VertexBuffers;
        let mut buffers: Vec<Option<ID3D11Buffer>> = Vec::with_capacity(record.buffers.len());
        for buffer in &record.buffers {
            let native = self.calls.sync(opcode, *buffer, SYNC_VERTEX, false)?;
            if native == 0 {
                return Ok(());
            }
            buffers.push(Some(
                self.calls.native(native)?.ok_or(missing("vertex buffer"))?,
            ));
        }
        unsafe {
            self.calls.context.IASetVertexBuffers(
                record.start,
                buffers.len() as u32,
                Some(buffers.as_ptr()),
                Some(record.strides.as_ptr()),
                Some(record.offsets.as_ptr()),
            );
        }
        for buffer in &record.buffers {
            self.calls
                .open_calls
                .push(OpenCall::DirtyCacheNote { buffer: *buffer });
        }
        Ok(())
    }

    fn draw(&mut self, record: Draw) -> Result<(), Error> {
        let table = SinkViewTable::snapshot(&self.calls);
        self.state.flush_before_draw(&table, &mut self.calls);
        unsafe {
            if record.instance_count == 1 && record.start_instance == 0 {
                self.calls
                    .context
                    .Draw(record.vertex_count, record.start_vertex);
            } else {
                self.calls.context.DrawInstanced(
                    record.vertex_count,
                    record.instance_count,
                    record.start_vertex,
                    record.start_instance,
                );
            }
        }
        Ok(())
    }

    fn draw_indexed(&mut self, record: DrawIndexed) -> Result<(), Error> {
        let table = SinkViewTable::snapshot(&self.calls);
        self.state.flush_before_draw(&table, &mut self.calls);
        unsafe {
            if record.instance_count == 1 && record.start_instance == 0 {
                self.calls.context.DrawIndexed(
                    record.index_count,
                    record.start_index,
                    record.base_vertex,
                );
            } else {
                self.calls.context.DrawIndexedInstanced(
                    record.index_count,
                    record.instance_count,
                    record.start_index,
                    record.base_vertex,
                    record.start_instance,
                );
            }
        }
        Ok(())
    }

    fn dynamic_alloc_pair(
        &mut self,
        opcode: Opcode,
        record: DynamicAllocPair,
    ) -> Result<(), Error> {
        let a = self.calls.sync(opcode, record.a, SYNC_INDIRECT, false)?;
        let b = self.calls.sync(opcode, record.b, SYNC_INDIRECT, false)?;
        if (record.a != 0 && a == 0) || (record.b != 0 && b == 0) {
            return Err(unresolved(opcode, if a == 0 { record.a } else { record.b }));
        }
        let table = SinkViewTable::snapshot(&self.calls);
        self.state.flush_before_draw(&table, &mut self.calls);
        self.calls.open_calls.push(OpenCall::PmCacheMethod {
            opcode,
            a: record.a,
            w0: record.w0,
            w1: record.w1,
            b: record.b,
            state_id: record.state_id,
        });
        Ok(())
    }

    fn set_viewport(&mut self, viewport: Viewport) -> Result<(), Error> {
        let native = windows::Win32::Graphics::Direct3D11::D3D11_VIEWPORT {
            TopLeftX: viewport.x,
            TopLeftY: viewport.y,
            Width: viewport.width,
            Height: viewport.height,
            MinDepth: viewport.min_depth,
            MaxDepth: viewport.max_depth,
        };
        unsafe {
            self.calls.context.RSSetViewports(Some(&[native]));
        }
        Ok(())
    }

    fn set_scissor_rect(&mut self, rect: ScissorRect) -> Result<(), Error> {
        let native = windows::Win32::Foundation::RECT {
            left: rect.left,
            top: rect.top,
            right: rect.right,
            bottom: rect.bottom,
        };
        unsafe {
            self.calls.context.RSSetScissorRects(Some(&[native]));
        }
        Ok(())
    }

    fn set_stencil_ref(&mut self, reference: u8) -> Result<(), Error> {
        self.state.op_2b_set_stencil_ref(reference, &mut self.calls);
        Ok(())
    }

    fn set_blend_factor(&mut self, factor: [f32; 4]) -> Result<(), Error> {
        self.state.op_2c_set_blend_factor(factor, &mut self.calls);
        Ok(())
    }

    fn compute_reset(&mut self, record: ObjectRecord) -> Result<(), Error> {
        let opcode = Opcode::ComputeReset;
        let pipeline = self
            .calls
            .tables()
            .pipeline(record.object)
            .ok_or(unresolved(opcode, record.object))?
            .clone();
        self.state.op_2e_compute_reset(&pipeline, &mut self.calls);
        Ok(())
    }

    fn compute_shader(&mut self, record: ObjectRecord) -> Result<(), Error> {
        let opcode = Opcode::ComputeShader;
        let state = self
            .calls
            .tables()
            .compute_state(record.object)
            .ok_or(unresolved(opcode, record.object))?
            .clone();
        self.state.op_2f_compute_shader(&state, &mut self.calls);
        Ok(())
    }

    fn dispatch(&mut self, counts: [u32; 3]) -> Result<(), Error> {
        unsafe {
            self.calls.context.Dispatch(counts[0], counts[1], counts[2]);
        }
        Ok(())
    }

    fn dispatch_indirect(&mut self, record: DispatchIndirect) -> Result<(), Error> {
        let opcode = Opcode::DispatchIndirect;
        let buffer = self
            .calls
            .sync(opcode, record.buffer, SYNC_INDIRECT, false)?;
        if buffer == 0 {
            return Ok(());
        }
        let native = self
            .calls
            .native(buffer)?
            .ok_or(missing("indirect-args buffer"))?;
        unsafe {
            self.calls.context.DispatchIndirect(&native, record.offset);
        }
        Ok(())
    }

    fn generate_mips(&mut self, record: ObjectRecord) -> Result<(), Error> {
        let opcode = Opcode::GenerateMips;
        let (texture, word) = self.calls.texture(opcode, record.object)?;
        let array = if word.dim == 8 {
            1
        } else {
            texture_layers(&word)
        };
        let descriptor = TextureViewDescriptor {
            texture: record.object,
            kind: TextureViewDescriptor::KIND_FROM_TEXTURE,
            format: TextureViewDescriptor::FORMAT_FROM_TEXTURE,
            base_mip: 0,
            mip_count: word.mips(),
            first_slice: 0,
            array_size: array,
            flags: 0,
            plane: 0,
        };
        let resolved = resolve_texture_view(&descriptor, Some(&word))
            .map_err(|e| Error::Sink(format!("resolve texture view: {e}")))?;
        let native_desc = texture_shader_resource_view_desc(&resolved)
            .map_err(|e| Error::Sink(format!("SRV descriptor: {e}")))?;
        let mut view: Option<ID3D11ShaderResourceView> = None;
        unsafe {
            self.calls
                .device
                .CreateShaderResourceView(&texture, Some(&native_desc), Some(&mut view))
                .map_err(|e| windows_error("ID3D11Device::CreateShaderResourceView", e))?;
            let view = view.ok_or(missing("shader resource view"))?;
            self.calls.context.GenerateMips(&view);
        }
        Ok(())
    }

    fn begin_event(&mut self, name: Handle) -> Result<(), Error> {
        let text = self.calls.name(name)?;
        self.calls.events.push(text.clone());
        if let Some(annotation) = &self.calls.annotation {
            let wide: Vec<u16> = text.encode_utf16().chain(Some(0)).collect();
            unsafe {
                annotation.BeginEvent(windows::core::PCWSTR(wide.as_ptr()));
            }
        }
        Ok(())
    }

    fn end_event(&mut self) -> Result<(), Error> {
        if let Some(annotation) = &self.calls.annotation {
            unsafe {
                annotation.EndEvent();
            }
        }
        Ok(())
    }

    fn set_marker(&mut self, name: Handle) -> Result<(), Error> {
        let text = self.calls.name(name)?;
        self.calls.events.push(text.clone());
        if let Some(annotation) = &self.calls.annotation {
            let wide: Vec<u16> = text.encode_utf16().chain(Some(0)).collect();
            unsafe {
                annotation.SetMarker(windows::core::PCWSTR(wide.as_ptr()));
            }
        }
        Ok(())
    }

    fn query_begin(&mut self, record: QuerySlot) -> Result<(), Error> {
        let opcode = Opcode::QueryBegin;
        let set = self.calls.query_set(opcode, record.set)?;
        let query = set
            .query(record.slot as usize, record.sub as usize)
            .cloned()
            .ok_or(unresolved(opcode, record.set))?;
        unsafe {
            self.calls.context.Begin(&query);
        }
        let sub = record.sub as usize;
        let set = self
            .calls
            .tables_mut()
            .query_set_mut(record.set)
            .ok_or(unresolved(opcode, record.set))?;
        if set.last_begun.len() <= sub {
            set.last_begun.resize(sub + 1, None);
        }
        set.last_begun[sub] = Some(query);
        Ok(())
    }

    fn query_end(&mut self, record: QuerySlot) -> Result<(), Error> {
        let opcode = Opcode::QueryEnd;
        let query = self
            .calls
            .query_set(opcode, record.set)?
            .query(record.slot as usize, record.sub as usize)
            .cloned()
            .ok_or(unresolved(opcode, record.set))?;
        unsafe {
            self.calls.context.End(&query);
        }
        Ok(())
    }

    fn query_row_append(&mut self, record: QueryRow) -> Result<(), Error> {
        // `0x38`: the 0x28-byte row, then the prepend of `n` last-begun
        // queries `[Q+0x40][first_sub..]` into the row's sub-vector
        // (`FUN_142388210`). The row is kept as read; the queries are the
        // set's and are not copied here.
        self.calls.result_rows.push(record);
        Ok(())
    }

    fn query_begin_disjoint(&mut self, record: crate::replay::DisjointQuery) -> Result<(), Error> {
        let opcode = Opcode::QueryBeginDisjoint;
        let set = self.calls.query_set(opcode, record.set)?;
        let index = record.index as usize;
        let occlusion = set
            .query(1, index)
            .cloned()
            .ok_or(unresolved(opcode, record.set))?;
        let begin = set
            .query(0, index * 2)
            .cloned()
            .ok_or(unresolved(opcode, record.set))?;
        let end = set
            .query(0, index * 2 + 1)
            .cloned()
            .ok_or(unresolved(opcode, record.set))?;
        unsafe {
            self.calls.context.Begin(&occlusion);
            self.calls.context.End(&begin);
            self.calls.context.End(&end);
        }
        Ok(())
    }

    fn query_end_disjoint(&mut self, record: crate::replay::DisjointQuery) -> Result<(), Error> {
        let opcode = Opcode::QueryEndDisjoint;
        let set = self.calls.query_set(opcode, record.set)?;
        let index = record.index as usize;
        let end = set
            .query(0, index * 2 + 1)
            .cloned()
            .ok_or(unresolved(opcode, record.set))?;
        let occlusion = set
            .query(1, index)
            .cloned()
            .ok_or(unresolved(opcode, record.set))?;
        unsafe {
            self.calls.context.End(&end);
            self.calls.context.End(&occlusion);
        }
        Ok(())
    }

    fn query_marker_row(&mut self, record: QueryMarkerRow) -> Result<(), Error> {
        self.calls.marker_rows.push(record);
        Ok(())
    }
}

/// `D3D11CalcSubresource`.
fn calc_subresource(mip: u32, array: u32, mips: u32) -> u32 {
    mip + array * mips
}

fn format_flags(format: u8) -> u8 {
    FORMAT_FLAG_TABLE.get(format as usize).copied().unwrap_or(0)
}
