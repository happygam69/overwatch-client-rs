//! The client's per-frame order on the D3D11 path (stage D3) and the frame
//! driver that runs a recorded command stream through it.
//!
//! The order is read from the engine frame functions and the `pm_dx11` /
//! `pm_dxgi` leaves they reach (R4 §9, `docs/formats/renderer.md`). Each step
//! names the read call site. A step whose body is not read is
//! [`Body::Open`]: the driver logs it and does **not** fake the operation.
//!
//! 1. **FrameBegin** — frame-begin slot 129 (`0x1433585d0`) →
//!    `FUN_141ef0600`: finish the pending frame (per-view submit and
//!    swap-chain update), release the deferred frame-slot targets, recycle a
//!    descriptor block.
//! 2. **GpuWait** — wait/pacing slot 130 (`0x1433585d8`) →
//!    `FUN_141ef9c80`: GPU-pacing/marker step and deferred-target release.
//! 3. **ScenePrepare** — `FUN_141ef8140`: per-frame buffer update, resource
//!    transitions, record `0x30` for the frame command lists.
//! 4. **UploadFlush** — `FUN_142650340` → `FUN_142650430`
//!    (`CmdQueue::FinishInternal`): flush, signal the fence, then a blocking
//!    `WaitForSingleObject(INFINITE)`.
//! 5. **CommandReplay** — the flush dispatches through the queue vtable
//!    `+0x50` to `pm_dx11::CmdQueueImpl::Submit` (`0x142677da0` →
//!    `0x142677dc0`), whose immediate path calls `FUN_14266c690` under the
//!    device lock. **Executed**: the stream is replayed into the
//!    [`D3d11Sink`](crate::d3d11_sink::D3d11Sink).
//! 6. **FenceWait** — the pm fence object's completed-value/set-event wait
//!    (`FUN_14265adf0` in the per-view submit path).
//! 7. **PerViewSubmit** — `FUN_141f0caa0`: emit the `0x30` records, flush
//!    (`FUN_142650800`), wait on the frame's fence, release the slot.
//! 8. **FrameEnd** — frame-end slot 131 (`0x1433585e0`) →
//!    `FUN_141ef0800`: final composite/blit records, the two `0x387` batch
//!    records, per-view submit, then present.
//! 9. **Present** — `FUN_14265e8f0` → `pm_dxgi::Instance::Present`
//!    (`0x142630790`) → `IDXGISwapChain::Present(sync interval, flags)`.
//!
//! **What is not read.** The caller that invokes the shared frame slots is
//! not identified, so the adjacency of steps 1 and 2 comes from their vtable
//! slots (129 then 130), not from a read call site. The engine ring →
//! pm_dx11 record translation is open (`renderer.md`), so the stream the
//! driver replays is the one a [`crate::record::Recorder`] wrote from the
//! draw list, not a captured client stream. The D3D11 fence/query wait body
//! is not read.

use windows::core::ComInterface;

use crate::d3d11::{Error, WindowSurface};
use crate::device::DeviceResources;
use crate::pm::SideArrays;
use crate::stream::CommandStream;

/// Which stage of the client's renderer this module implements.
pub const STAGE: &str = "D3";

/// One step of the read frame order.
#[derive(Clone, Copy, Debug, PartialEq, Eq, PartialOrd, Ord)]
pub enum Step {
    FrameBegin,
    GpuWait,
    ScenePrepare,
    UploadFlush,
    CommandReplay,
    FenceWait,
    PerViewSubmit,
    FrameEnd,
    Present,
}

/// Whether the step's D3D11 body is read (and therefore executed) or open
/// (logged only, with the reason).
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Body {
    /// The D3D11 leaf is read and this driver executes it.
    Executed,
    /// The call site is read, the D3D11 body is not. The driver never fakes
    /// the operation; the string says what is missing.
    Open(&'static str),
}

impl Step {
    /// The read order, top to bottom. The unit test pins it.
    pub const ORDER: [Step; 9] = [
        Step::FrameBegin,
        Step::GpuWait,
        Step::ScenePrepare,
        Step::UploadFlush,
        Step::CommandReplay,
        Step::FenceWait,
        Step::PerViewSubmit,
        Step::FrameEnd,
        Step::Present,
    ];

    /// The step name used in the runtime log.
    pub const fn label(self) -> &'static str {
        match self {
            Step::FrameBegin => "FrameBegin",
            Step::GpuWait => "GpuWait",
            Step::ScenePrepare => "ScenePrepare",
            Step::UploadFlush => "UploadFlush",
            Step::CommandReplay => "CommandReplay",
            Step::FenceWait => "FenceWait",
            Step::PerViewSubmit => "PerViewSubmit",
            Step::FrameEnd => "FrameEnd",
            Step::Present => "Present",
        }
    }

    /// The client entry this step names, with its current-image address.
    pub const fn client_entry(self) -> &'static str {
        match self {
            Step::FrameBegin => "0x141ef0600 (frame-begin slot 129, 0x1433585d0)",
            Step::GpuWait => "0x141ef9c80 (wait/pacing slot 130, 0x1433585d8)",
            Step::ScenePrepare => "0x141ef8140 (scene prepare / buffer update)",
            Step::UploadFlush => "0x142650340 -> 0x142650430 (queue finish, flush + wait)",
            Step::CommandReplay => "0x142677dc0 -> 0x14266c690 (pm_dx11 submit -> replay)",
            Step::FenceWait => "0x14265adf0 (pm fence wait)",
            Step::PerViewSubmit => "0x141f0caa0 (per-view submit)",
            Step::FrameEnd => "0x141ef0800 (frame-end slot 131, 0x1433585e0)",
            Step::Present => "0x14265e8f0 -> 0x142630790 (pm_dxgi present)",
        }
    }

    /// Whether the driver executes this step.
    pub const fn body(self) -> Body {
        match self {
            Step::CommandReplay => Body::Executed,
            Step::Present => Body::Executed,
            Step::FrameBegin => Body::Open(
                "the pending submit, deferred-target release and descriptor recycle are read; \
                 the D3D11 leaves are the read submit path and D2 resize",
            ),
            Step::GpuWait => {
                Body::Open("the wait is a pm fence object; its D3D11 implementation is not read")
            }
            Step::ScenePrepare => Body::Open(
                "the engine ring -> pm_dx11 record translation is open; the stream this driver \
                 replays is the recorder's, built from the draw list",
            ),
            Step::UploadFlush => Body::Open(
                "the flush body is read; on the immediate path there is no deferred command list \
                 to finish",
            ),
            Step::FenceWait => Body::Open("the pm fence object's D3D11 implementation is not read"),
            Step::PerViewSubmit => Body::Open(
                "record emission is open; the pm queue and the submit/present leaves are read",
            ),
            Step::FrameEnd => Body::Open(
                "the final-composite and blit pass bodies are engine-ring records whose \
                 translation is open; Present is the read leaf",
            ),
        }
    }
}

/// One executed step, for a test or a caller that wants the order back.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct FrameLogEntry {
    pub step: Step,
    pub body: Body,
}

/// The streams one frame replays: the main stream and its side arrays.
#[derive(Clone, Copy)]
pub struct FrameStream<'a> {
    pub stream: &'a CommandStream,
    pub sides: &'a SideArrays,
}

/// The D3 `CommandReplay` wiring point: run one command stream through the
/// replay executor and its sink.
pub fn run_replay<S: crate::replay::Sink>(
    stream: FrameStream<'_>,
    sink: &mut S,
) -> Result<crate::replay::Summary, crate::replay::Error> {
    crate::replay::execute(stream.stream, stream.sides, sink)
}

/// Run the pinned step order, logging one `renderer: D3:` line per step and
/// handing each step to `visit`.
pub fn run_steps<F>(mut visit: F) -> Result<Vec<FrameLogEntry>, Error>
where
    F: FnMut(Step, Body) -> Result<(), Error>,
{
    let mut log = Vec::with_capacity(Step::ORDER.len());
    for step in Step::ORDER {
        let body = step.body();
        match body {
            Body::Executed => println!("renderer: D3: {}", step.label()),
            Body::Open(reason) => {
                println!("renderer: D3: {} (open: {reason})", step.label());
            }
        }
        visit(step, body)?;
        log.push(FrameLogEntry { step, body });
    }
    Ok(log)
}

/// The outcome of one replayed frame.
#[derive(Clone, Debug, Default, PartialEq)]
pub struct FrameReport {
    /// The replay summary of the frame's stream, when one was supplied.
    pub replay: Option<crate::replay::Summary>,
    /// The pm-internal calls the handlers reported as open.
    pub open_calls: Vec<crate::replay::OpenCall>,
}

impl FrameReport {
    /// The step log, for a test.
    pub fn steps(&self) -> Vec<Step> {
        Step::ORDER.to_vec()
    }
}

/// Run one frame of the D3D11 path through the step list.
///
/// `stream` is the frame's command stream as a [`crate::record::Recorder`]
/// wrote it; without one the `CommandReplay` step is skipped and only
/// `Present` runs. `resources` is the device's resource table the stream's
/// handles resolve through. `tracked_constant_buffers` is
/// `([device+0x390] >> 0x1d) & 1` (`FUN_142661c40`).
pub fn run_frame(
    surface: &WindowSurface,
    resources: &mut DeviceResources<'_>,
    stream: Option<FrameStream<'_>>,
    frame: u32,
    tracked_constant_buffers: bool,
) -> Result<FrameReport, Error> {
    println!("renderer: D3: frame {frame}");
    let mut report = FrameReport::default();
    run_steps(|step, _body| {
        match step {
            Step::CommandReplay => {
                let Some(stream) = stream else {
                    return Ok(());
                };
                let context = surface.device().context();
                let context1: windows::Win32::Graphics::Direct3D11::ID3D11DeviceContext1 =
                    context.cast().map_err(|e| Error::windows("context1", e))?;
                let mut sink = crate::d3d11_sink::D3d11Sink::new(
                    context,
                    &context1,
                    surface.device().raw(),
                    resources,
                    stream.sides,
                    tracked_constant_buffers,
                );
                let summary = run_replay(stream, &mut sink).map_err(Error::Replay)?;
                println!(
                    "renderer: D4: replayed {} records: {} executed, {} open, {} missing",
                    summary.records, summary.implemented, summary.open, summary.missing
                );
                report.open_calls = sink.open_calls().to_vec();
                report.replay = Some(summary);
            }
            Step::Present => surface.present()?,
            _ => {}
        }
        Ok(())
    })?;
    Ok(report)
}

/// Run `frames` frames starting at `first_frame`.
pub fn run_frames(
    surface: &WindowSurface,
    resources: &mut DeviceResources<'_>,
    stream: Option<FrameStream<'_>>,
    first_frame: u32,
    frames: u32,
    tracked_constant_buffers: bool,
) -> Result<FrameReport, Error> {
    let mut last = FrameReport::default();
    for frame in first_frame..first_frame.saturating_add(frames) {
        last = run_frame(surface, resources, stream, frame, tracked_constant_buffers)?;
    }
    Ok(last)
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn the_read_step_order_is_pinned() {
        assert_eq!(
            Step::ORDER.map(Step::label),
            [
                "FrameBegin",
                "GpuWait",
                "ScenePrepare",
                "UploadFlush",
                "CommandReplay",
                "FenceWait",
                "PerViewSubmit",
                "FrameEnd",
                "Present",
            ]
        );
        assert_eq!(STAGE, "D3");
    }

    #[test]
    fn every_step_names_a_read_client_entry() {
        for step in Step::ORDER {
            let entry = step.client_entry();
            assert!(
                entry.starts_with("0x14"),
                "{} must name a current-image address, got {entry}",
                step.label()
            );
        }
        assert!(Step::FrameBegin.client_entry().contains("0x141ef0600"));
        assert!(Step::GpuWait.client_entry().contains("0x141ef9c80"));
        assert!(Step::FrameEnd.client_entry().contains("0x141ef0800"));
        assert!(Step::PerViewSubmit.client_entry().contains("0x141f0caa0"));
        assert!(Step::Present.client_entry().contains("0x142630790"));
    }

    #[test]
    fn replay_and_present_are_executed_and_every_open_step_says_why() {
        assert_eq!(Step::Present.body(), Body::Executed);
        assert_eq!(Step::CommandReplay.body(), Body::Executed);
        let open = Step::ORDER
            .iter()
            .filter(|step| matches!(step.body(), Body::Open(_)))
            .count();
        assert_eq!(open, Step::ORDER.len() - 2);
        for step in Step::ORDER {
            if let Body::Open(reason) = step.body() {
                assert!(
                    !reason.is_empty(),
                    "{} must say what its D3D11 body is missing",
                    step.label()
                );
            }
        }
    }

    #[test]
    fn the_driver_visits_the_pinned_order_once() {
        let mut seen = Vec::new();
        let log = run_steps(|step, _body| {
            seen.push(step);
            Ok(())
        })
        .expect("the pure driver has no GPU call");
        assert_eq!(seen, Step::ORDER.to_vec());
        assert_eq!(log.len(), Step::ORDER.len());
        assert_eq!(log.last().unwrap().step, Step::Present);
    }

    /// A sink that records the opcode names it is asked to execute.
    struct Names(Vec<&'static str>);

    impl crate::replay::Sink for Names {
        fn end(&mut self) -> Result<(), crate::replay::Error> {
            self.0.push("End");
            Ok(())
        }
        fn missing_opcode(&mut self, _opcode: u32) -> Result<(), crate::replay::Error> {
            Ok(())
        }
        fn open(
            &mut self,
            opcode: crate::replay::Opcode,
            _reason: &'static str,
        ) -> Result<(), crate::replay::Error> {
            self.0.push(opcode.name());
            Ok(())
        }
        fn open_call(
            &mut self,
            _call: crate::replay::OpenCall,
        ) -> Result<(), crate::replay::Error> {
            Ok(())
        }
        fn buffer_copy(
            &mut self,
            _record: crate::replay::BufferCopy,
        ) -> Result<(), crate::replay::Error> {
            unimplemented!("not part of this stream")
        }
        fn texture_region_copy(
            &mut self,
            _record: crate::replay::TextureRegionCopy,
        ) -> Result<(), crate::replay::Error> {
            unimplemented!("not part of this stream")
        }
        fn update_subresource(
            &mut self,
            _record: crate::replay::UpdateSubresource,
        ) -> Result<(), crate::replay::Error> {
            unimplemented!("not part of this stream")
        }
        fn texture_readback(
            &mut self,
            _record: crate::replay::UpdateSubresource,
        ) -> Result<(), crate::replay::Error> {
            unimplemented!("not part of this stream")
        }
        fn copy_resource(
            &mut self,
            _record: crate::replay::ResourcePair,
        ) -> Result<(), crate::replay::Error> {
            unimplemented!("not part of this stream")
        }
        fn copy_resource_objects(
            &mut self,
            _record: crate::replay::ResourcePair,
        ) -> Result<(), crate::replay::Error> {
            unimplemented!("not part of this stream")
        }
        fn clear_render_target_view(
            &mut self,
            record: crate::replay::ClearRenderTargetView,
        ) -> Result<(), crate::replay::Error> {
            self.0.push(if record.colour[0] == 1.0 {
                "ClearRed"
            } else {
                "ClearOther"
            });
            Ok(())
        }
        fn clear_depth_stencil_view(
            &mut self,
            _record: crate::replay::ClearDepthStencilView,
        ) -> Result<(), crate::replay::Error> {
            self.0.push("ClearDepthStencilView");
            Ok(())
        }
        fn clear_unordered_access_view_float(
            &mut self,
            _record: crate::replay::ClearUnorderedAccessView,
        ) -> Result<(), crate::replay::Error> {
            unimplemented!("not part of this stream")
        }
        fn clear_unordered_access_view_uint(
            &mut self,
            _record: crate::replay::ClearUnorderedAccessView,
        ) -> Result<(), crate::replay::Error> {
            unimplemented!("not part of this stream")
        }
        fn resolve_subresource(
            &mut self,
            _record: crate::replay::ResolveSubresource,
        ) -> Result<(), crate::replay::Error> {
            unimplemented!("not part of this stream")
        }
        fn render_target_set(
            &mut self,
            _record: crate::replay::RenderTargetSet,
        ) -> Result<(), crate::replay::Error> {
            self.0.push("RenderTargetSet");
            Ok(())
        }
        fn render_target_apply(&mut self) -> Result<(), crate::replay::Error> {
            self.0.push("RenderTargetApply");
            Ok(())
        }
        fn graphics_reset(
            &mut self,
            _record: crate::replay::ObjectRecord,
        ) -> Result<(), crate::replay::Error> {
            self.0.push("GraphicsReset");
            Ok(())
        }
        fn render_state_apply(
            &mut self,
            _record: crate::replay::ObjectRecord,
        ) -> Result<(), crate::replay::Error> {
            self.0.push("RenderStateApply");
            Ok(())
        }
        fn constant_buffers(
            &mut self,
            _record: crate::replay::StageBind,
        ) -> Result<(), crate::replay::Error> {
            self.0.push("ConstantBuffers");
            Ok(())
        }
        fn shader_resources(
            &mut self,
            _record: crate::replay::StageBind,
        ) -> Result<(), crate::replay::Error> {
            self.0.push("ShaderResources");
            Ok(())
        }
        fn unordered_access_views(
            &mut self,
            _record: crate::replay::StageBind,
        ) -> Result<(), crate::replay::Error> {
            unimplemented!("not part of this stream")
        }
        fn samplers(
            &mut self,
            _record: crate::replay::SamplerBind,
        ) -> Result<(), crate::replay::Error> {
            self.0.push("Samplers");
            Ok(())
        }
        fn constant_upload(
            &mut self,
            _record: crate::replay::ConstantUpload,
        ) -> Result<(), crate::replay::Error> {
            self.0.push("ConstantUpload");
            Ok(())
        }
        fn index_buffer(
            &mut self,
            _record: crate::replay::IndexBuffer,
        ) -> Result<(), crate::replay::Error> {
            self.0.push("IndexBuffer");
            Ok(())
        }
        fn vertex_buffers(
            &mut self,
            _record: crate::replay::VertexBuffers,
        ) -> Result<(), crate::replay::Error> {
            self.0.push("VertexBuffers");
            Ok(())
        }
        fn draw(&mut self, _record: crate::replay::Draw) -> Result<(), crate::replay::Error> {
            self.0.push("Draw");
            Ok(())
        }
        fn draw_indexed(
            &mut self,
            _record: crate::replay::DrawIndexed,
        ) -> Result<(), crate::replay::Error> {
            self.0.push("DrawIndexed");
            Ok(())
        }
        fn dynamic_alloc_pair(
            &mut self,
            _opcode: crate::replay::Opcode,
            _record: crate::replay::DynamicAllocPair,
        ) -> Result<(), crate::replay::Error> {
            unimplemented!("not part of this stream")
        }
        fn set_viewport(
            &mut self,
            _viewport: crate::replay::Viewport,
        ) -> Result<(), crate::replay::Error> {
            self.0.push("SetViewports");
            Ok(())
        }
        fn set_scissor_rect(
            &mut self,
            _rect: crate::replay::ScissorRect,
        ) -> Result<(), crate::replay::Error> {
            self.0.push("SetScissorRects");
            Ok(())
        }
        fn set_stencil_ref(&mut self, _reference: u8) -> Result<(), crate::replay::Error> {
            self.0.push("StencilRef");
            Ok(())
        }
        fn set_blend_factor(&mut self, _factor: [f32; 4]) -> Result<(), crate::replay::Error> {
            self.0.push("BlendFactor");
            Ok(())
        }
        fn compute_reset(
            &mut self,
            _record: crate::replay::ObjectRecord,
        ) -> Result<(), crate::replay::Error> {
            unimplemented!("not part of this stream")
        }
        fn compute_shader(
            &mut self,
            _record: crate::replay::ObjectRecord,
        ) -> Result<(), crate::replay::Error> {
            unimplemented!("not part of this stream")
        }
        fn dispatch(&mut self, _counts: [u32; 3]) -> Result<(), crate::replay::Error> {
            self.0.push("Dispatch");
            Ok(())
        }
        fn dispatch_indirect(
            &mut self,
            _record: crate::replay::DispatchIndirect,
        ) -> Result<(), crate::replay::Error> {
            unimplemented!("not part of this stream")
        }
        fn generate_mips(
            &mut self,
            _record: crate::replay::ObjectRecord,
        ) -> Result<(), crate::replay::Error> {
            unimplemented!("not part of this stream")
        }
        fn begin_event(&mut self, _name: crate::pm::Handle) -> Result<(), crate::replay::Error> {
            self.0.push("BeginEvent");
            Ok(())
        }
        fn end_event(&mut self) -> Result<(), crate::replay::Error> {
            self.0.push("EndEvent");
            Ok(())
        }
        fn set_marker(&mut self, _name: crate::pm::Handle) -> Result<(), crate::replay::Error> {
            self.0.push("SetMarker");
            Ok(())
        }
        fn query_begin(
            &mut self,
            _record: crate::replay::QuerySlot,
        ) -> Result<(), crate::replay::Error> {
            unimplemented!("not part of this stream")
        }
        fn query_end(
            &mut self,
            _record: crate::replay::QuerySlot,
        ) -> Result<(), crate::replay::Error> {
            unimplemented!("not part of this stream")
        }
        fn query_row_append(
            &mut self,
            _record: crate::replay::QueryRow,
        ) -> Result<(), crate::replay::Error> {
            unimplemented!("not part of this stream")
        }
        fn query_begin_disjoint(
            &mut self,
            _record: crate::replay::DisjointQuery,
        ) -> Result<(), crate::replay::Error> {
            unimplemented!("not part of this stream")
        }
        fn query_end_disjoint(
            &mut self,
            _record: crate::replay::DisjointQuery,
        ) -> Result<(), crate::replay::Error> {
            unimplemented!("not part of this stream")
        }
        fn query_marker_row(
            &mut self,
            _record: crate::replay::QueryMarkerRow,
        ) -> Result<(), crate::replay::Error> {
            unimplemented!("not part of this stream")
        }
    }

    #[test]
    fn the_replay_wiring_point_is_the_executor() {
        let mut stream = CommandStream::new();
        stream.end();
        let sides = SideArrays::new();
        let mut sink = Names(Vec::new());
        let summary = run_replay(
            FrameStream {
                stream: &stream,
                sides: &sides,
            },
            &mut sink,
        )
        .expect("an empty frame is one end record");
        assert!(summary.ended);
        assert_eq!(sink.0, ["End"]);
    }

    #[test]
    fn a_failing_step_stops_the_frame() {
        let mut seen = Vec::new();
        let result = run_steps(|step, _body| {
            seen.push(step);
            if step == Step::CommandReplay {
                return Err(Error::MissingObject("test stop"));
            }
            Ok(())
        });
        assert!(result.is_err());
        assert_eq!(
            seen,
            vec![
                Step::FrameBegin,
                Step::GpuWait,
                Step::ScenePrepare,
                Step::UploadFlush,
                Step::CommandReplay,
            ]
        );
    }
}
