# The renderer

**D3D11 is the production path; D3D12 is the beta path** (operator decision,
2026-10-31: the client's shipped renderer runs on `pm_dx11` and the game labels
its D3D12 backend beta). The proof model is **the client's D3D11 code plus
synthetic record-stream tests**. A capture of the client is **impossible**: the
anti-cheat makes attaching or launching it under RenderDoc/PIX an account-ban
risk, so there is no client call trace and no client image oracle. RenderDoc may
be used on **our own** implementation only. The D3D12 detail is in
[`../archive/renderer-d3d12-plan-2026-11.md`](../archive/renderer-d3d12-plan-2026-11.md).

This is the map of the client's own renderer, read from the complete
`Overwatch.exe` image (base `0x140000000`). It is **not** an implementation and
makes no gameplay claim. The retired `ow-client` viewer used our own `wgpu`
renderer; its shading was viewer-only, never client behaviour. The native
`ow-render` crate implements **D1-D4, the pm creators, the record writers and
the D3D11 sink for 57 of the 64 replay opcodes** (the other 7 are logged as open,
never faked), the pass catalogue and the draw-list sorts.

Not repeated here: texture format, descriptor and upload order
([`materials.md`](materials.md), [`not-1-to-1.md`](../not-1-to-1.md)); shader
group / code / instance containers ([`shaders.md`](shaders.md)); asset container
([`not-1-to-1.md`](../not-1-to-1.md)); camera projection and basis
(`fn/BuildPerspectiveMatrix`, `fn/InitProjectionDescriptor`,
`fn/OrthonormalizeCameraBasis`). Evidence classes are those of
[`provenance.md`](../provenance.md).

## Current state

- **D3D11 device, swap chain, D2 resources, D3 frame order and the D4 replay:
  read, implemented and tested.** A device was created on an RTX 4060 at
  `D3D_FEATURE_LEVEL_11_1`; a RenderDoc self-capture shows the 1280x720
  `R8G8B8A8_UNORM` back buffer and `ClearRenderTargetView` + `Present` as the
  only API calls.
- **The replay executes on a real D3D11 context.** `crates/ow-render::replay`
  walks a record stream and drives `D3d11Sink` (`crates/ow-render::d3d11_sink`),
  which resolves every handle through the pm tables and issues the context
  calls in the client's order; `crates/ow-render::record` writes every record
  the client's writers emit (61 of 64 opcodes have a writer; `0x1d` has none
  and `0x20`/`0x21` have no producer in the image). The runnable
  `d3d11_frame` example builds a **synthetic** frame through the pm creators
  and the writers, replays it, reads the render target back and asserts seven
  pixels (clear, draw, constant buffer, scissor, depth); see
  [Verification](#verification). It is not a client image.
- **No renderer stage is verified against the client** — no client capture is
  possible, so no pixel stage is provable.
- **Upper engine layer and pass list: read.** Above `pm_dx11`/`pm_dxgi` sits
  the engine render layer: `teRenderMgr`, `teCanvas`, `teSceneRenderer`,
  `teDrawContext_Prism` and `teVidDevice_DX11` (which owns the engine's own
  swap-chain and present path). The render-pass factory `FUN_141e6ba70`
  registers the named pass catalogue (`SkyModels`, `Outline`, `Depth Prepass`,
  `Standard Opaque`, `Transparent Decals`, `Deferred Material Effects`, …
  through `Toon Outlines`) from XOR-8 name pages `0x143A6C2E8..0x143A6C640`
  into the `0xf × 0x10` pass-type grid; the render-graph master `FUN_141e5e6e0`
  orchestrates the frame across phases `1..0x14` (shadow, depth, opaque,
  translucent, post, text, UI). This supersedes the earlier "no named pass
  table" negative (flood pass 167,
  `ranges/0x141e41550-0x141e6ec20.md`).
- **Draw list, visibility, sorting and constant-buffer banks: read.** The draw
  list is `0xd0`-byte rows built by `FUN_141e60a00`, sorted by the general
  introsort `FUN_141e62270` and the dedicated depth sort `FUN_141e63960`;
  visibility is the material-broadcast pair `FUN_141e6e970`/`FUN_141f6e770`;
  tiled light culling is `FUN_141e68240`; the instance-cull-data tier
  (`Building Small/Medium/Large/Backdrop Inst Cull Data`, `FUN_141f44650`) is
  read. Nine named constant-buffer banks sit on triple-ring allocators (flood
  pass 164). This supersedes "visibility/sorting open". Still open: per-pass
  ordering/conditions, material GUID → technique slot mapping, model format
  byte → engine enum join, per-draw constant-buffer contents and per-pass depth
  policy.
- **Still open in detail:** pipeline/shader selection (create read; material →
  shader group → code GUID → tier open), vertex/index layout (the pipeline
  element and the engine format table are read and the model's element record
  is written by `0x14210c450`, but the two use **different** format enums and
  the join is open), and the per-draw constant-buffer contents.

## The production path: D3D11

### Backend selection

`FUN_1426377f0` (`0x1426377f0`) maps a request byte to a backend factory: value
**2** builds the object from `FUN_142660e90` (`0x142660e90`), vtable
`0x143496d68`, Init slot `pm_dx11::Instance::Init` (`0x142673c80`); every other
value builds `FUN_14263b140`'s object (`0x14263b140`), vtable `0x1434904a8`,
Init slot `pm_dx12::Instance::Init` (`0x14267b8b0`).
`pm_api::PlatformInstance::CreateDevice` (`0x1426374b0`) walks the enumerated
GPUs and calls the selected backend for the first GPU that accepts the device.
**Not read:** the engine setting that writes the kind byte.

`pm_dx11` instance vtable `0x143496d68`: `0x142663db0` (0), Init `0x142673c80`
(1), `0x142665100` (2), public `CreateDevice` `0x142666ca0` (3), `0x142637650`
(4), recreate `0x142675ac0` (5), `0x1426361d0` (6). D3D12 vtable `0x1434904a8`
has Init `0x14267b8b0` at 1 and `0x142645380` at 3.

### Layer stack

```text
engine render layer    0x141d00000 .. 0x141fxxxxx   teRenderMgr / teCanvas /
  teSceneRenderer / teDrawContext_Prism / teVidDevice_DX11
                                                     frame master, 29-pass catalogue, draw list
  pm_api               0x14263xxxx .. 0x14264xxxx   platform instance, backend choice
  pm_dx11              0x14265xxxx .. 0x14269xxxx   production device, pipeline, replay
  pm_dxgi              0x14262xxxx .. 0x14264xxxx   factory, adapters, swap chain, present
  pm_dx12              0x14263xxxx .. 0x14268xxxx   beta device, PSO, command lists
    d3d11.dll / d3d12.dll / dxgi.dll                loaded by name at runtime
```

### Imports are not the entry points

The PE import table has **14 entries** and none is a D3D or DXGI function. The
graphics entry points are resolved by name from strings:

| string | address | resolved function |
|---|---|---|
| `d3d11.dll` | `0x1434942b8`, `0x143497b98` | module table |
| `D3D11CreateDevice` | `0x1434942d0` | D3D11 device creation |
| `D3D11CreateDevice Failed` | `0x143497bf0` | create error |
| `d3d12.dll` | `0x1434987e8`, `0x1434987f8` | module table |
| `D3D12CreateDevice` | `0x143498828` | D3D12 device creation |
| `D3D12SerializeRootSignature` | `0x143498840` | root signature |
| `D3D12SerializeVersionedRootSignature` | `0x143498860` | root signature |
| `D3D12EnableExperimentalFeatures` | `0x143498888` | experimental features |
| `D3D12GetDebugInterface` | `0x1434988a8` | debug layer |
| `CreateDXGIFactory1` | `0x14348c1d0` | factory |
| `CreateDXGIFactory2` | `0x14348c208` | factory |
| `DXGIGetDebugInterface1` | `0x14348c...` | DXGI debug |
| `DXGIDeclareAdapterRemovalSupport` | resolved in `0x14262eaa0` | adapter removal |

**Negative:** `d3dcompiler` occurs nowhere in the image and has no import.
Shaders are not compiled at run time.

### D3D11 device creation

| step | function | evidence |
|---|---|---|
| platform dispatch | `pm_api::PlatformInstance::CreateDevice` `0x1426374b0`; single-GPU path `0x1426372e0` | read: `Unsupported API Backend`, `CreateDevice Failed`, `No Compatible Gpus Found` |
| backend instance create | `FUN_1426377f0` → `FUN_142660e90` | read: kind 2 builds vtable `0x143496d68` |
| `pm_dx11::Instance::Init` | `0x142673c80` | read: log `0x143497ba8`; loads `d3d11.dll`, resolves `D3D11CreateDevice` into instance `+0xd8` |
| public `CreateDevice` | `0x142666ca0` (slot 3) | read: requires descriptor size field `+0x68 == 0x140`, allocates a `0x4e8` device, calls `pm_dx11::Device::Init` |
| `pm_dx11::Device::Init` | `0x142673810` | read: log `0x143497c58`; calls the device create, sets maximum frame latency, debug name, optional deferred context |
| device request build | `FUN_142666980` | read: log `0x143497c10`; owns the feature-level lists and the flag word |
| vendor wrapper | `FUN_14267d270` | read: calls the resolved `D3D11CreateDevice` with the read arguments |
| hardware probes | `FUN_14265ea70`; `FUN_14267e5f0` | read: both create **temporary** devices, not the renderer's |

`pm_dx11::Instance::Init` copies the neutral request `+0x18..+0xf8` into
instance `+0x30..+0xcc`: request `+0x1c` → instance `+0x34` (non-zero selects
`D3D11_CREATE_DEVICE_DEBUG`), `+0x2c` → `+0x44` (zero selects
`PREVENT_ALTERING_LAYER_SETTINGS_FROM_REGISTRY`), `+0xf8` → `+0xcc` (non-zero
replaces the feature-level list with that one value), `+0x18..` → `+0x30..`
(adapter/LUID). The creation descriptor's byte `+0x40` non-zero selects
`SINGLETHREADED`. The flag word:

```text
flags = (debug_input != 0 ? 0x2 : 0)
      | (single_threaded_input != 0 ? 0x1 : 0)
      | (allow_layer_altering_input == 0 ? 0x80 : 0)
```

**Debug layer: negative.** No `D3D11GetDebugInterface` string or import exists;
the D3D11 backend only sets the `DEBUG` create bit, unlike D3D12
(`D3D12GetDebugInterface`, `0x1434988a8`).

**Feature levels.** The first call asks exactly `D3D_FEATURE_LEVEL_11_1`
(`0xb100`); a failure retries once with `11_0` (`0xb000`), `10_1` (`0xa100`),
`10_0` (`0xa000`), `9_3` (`0x9300`), `9_2` (`0x9200`), `9_1` (`0x9100`) — the
retry deliberately drops `11_1`. A non-zero instance `+0xcc` override asks for
that one value and does **not** retry.

`D3D11CreateDevice` arguments (`0x14267d270`): adapter = the platform GPU's DXGI
adapter (`platform GPU +0xf0`); `DriverType` = `D3D_DRIVER_TYPE_UNKNOWN` (0);
`Software` null; `Flags` as above; `pFeatureLevels` `{11_1}` then the six-level
list; `FeatureLevels` 1 then 6; `SDKVersion` 7; `ppDevice`, `pFeatureLevel` and
`ppImmediateContext` = the provider's slots.

**Negative:** the client does not use `D3D11CreateDeviceAndSwapChain`. The only
reference to that string (`0x1435e2530`) is in the AMD AGS wrapper
`agsDriverExtensionsDX11_CreateDevice` (`0x142c0a146`).

**The two probes.** `FUN_14265ea70` (`0x14265ea70`) (reached from `FUN_14265ec80`) and
`FUN_14267e5f0` (`0x14267e5f0`) (hardware-info path) each create a **temporary** device with the
adapter, `D3D_DRIVER_TYPE_UNKNOWN`, no software module, **flags 0**, no
feature-level array, SDK 7, then release it. `FUN_14265ea70` (`0x14265ea70`) queries
`ID3D11Device::CheckFeatureSupport` feature `0xe` into a 0x20-byte block;
`FUN_14267e5f0` (`0x14267e5f0`) calls `FUN_14267cd70` (`0x14267cd70`), which walks the device's counter list for
the Intel device-information counter. Neither is the renderer's device.

**Vendor wrapper selection** (`FUN_142661a90` (`0x142661a90`)): device-create `+0x60` points at
one of four extension objects — AMD (`0x1002`, provider `+0x70`), NVIDIA
(`0x10de`, `+0xb0`), Intel (`0x8086`, `+0x90`) or generic (`+0x68`).
AMD/Intel/generic vtables are `0x143496c78`; NVIDIA is `0x143496cf0`. All four
route their create slot (`+8`) to `0x14267d270`.

**Adapter selection.** `pm_dxgi::Instance::InitGpus` (`0x14262f0e9`) enumerates
with `IDXGIFactory1::EnumAdapters1` from 0 until `DXGI_ERROR_NOT_FOUND`,
records each description, flags the Microsoft Basic Render Driver and sorts
(`FUN_14262ba20` (`0x14262ba20`)). The sort's preference order is **open**.
`PlatformInstance::CreateDevice` walks `platform+0x3a0` (count `+0x3a8`) in
order, or only the request's GPU at `+8`. D1 takes the first adapter; a
multi-GPU preference is open.

**Debug name, latency, deferred context.** `Device::Init` sets the debug name
`0x143497c48` and calls the frame-latency setter with descriptor `+0x20`
(failure string `SetMaximumFrameLatency Failed`); the value's producer is
**open**. When flag `+0x450` is non-zero it creates a deferred context
(`CreateDeferredContext`) and a 1 MB ring thread (`FUN_14269d680` with
`0x100000`); which production setting selects the mode is open.

### D3D11 swap chain

`pm_dxgi::Instance::InitSwapChain` (`0x14262f9d0`, log `0x14348c3c0`) is
backend-neutral (no D3D11/D3D12 branch) and chooses one of two factory paths:
**new** (instance `+0x78` non-zero) `CreateSwapChainForHwnd` (factory vtable
`+0x78`) with `DXGI_SWAP_CHAIN_DESC1`, failure `CreateSwapChainForHwnd Failed`
(`0x14348c3a0`); **old** (zero) `CreateSwapChain` (vtable `+0x50`) with
`DXGI_SWAP_CHAIN_DESC`, failure `CreateSwapChain Failed` (`0x14348c408`). Both
take the device from `param_5` and the window handle from request `+0x00`. This
machine's factory supports `IDXGIFactory2`, so the new path is what D1 uses; the
old path is not implemented.

`DXGI_SWAP_CHAIN_DESC1` fields (new path):

| field | source | default view value |
|---|---|---|
| `Width` / `Height` | request `+0x20` / `+0x24` | window client size |
| `Format` | request `+0x2c` through `0x14348bf10`, special cases `0x20 -> 28`, `0x25 -> 87` | index `0x1f` → **28** (`R8G8B8A8_UNORM`) |
| `Stereo` | 0 | `FALSE` |
| `SampleDesc` | count 1, quality 0 | `1 / 0` |
| `BufferUsage` | `((+0x40 & 1) + 2) << 4`, plus `0x400` when `+0x40` bit 1 | **`0x30`** = RENDER_TARGET_OUTPUT (`0x20`) + SHADER_INPUT (`0x10`) |
| `BufferCount` | request `+0x30` | **3** |
| `Scaling` | 0, or `0x14348c150` indexed by request `+0x44` on the flip path | **0** (`DXGI_SCALING_STRETCH`) |
| `SwapEffect` | 0, or 4 on the flip path (`instance+0xb0 != 0` and the factory-QI flag) | **0** |
| `AlphaMode` | 0 | `DXGI_ALPHA_MODE_UNSPECIFIED` |
| `Flags` | `(+0x28 & 1 ? 0x2 : 0)`, plus `0x40` on the tearing path, plus `0x800` when `instance+0xb0` and the flip path | **0** |

`0x2` is `ALLOW_MODE_SWITCH`; `0x40` is `FRAME_LATENCY_WAITABLE_OBJECT`. The
`0x800` member is **unnamed** by the read code: the value is pinned, the enum
name open. The swap-effect values `0`/`4` are not named by the client's code.
The old `DXGI_SWAP_CHAIN_DESC` path stores `0` or `2` in its swap-effect field
from request `+0x28` bit 0 (the mode-switch flag in the new path); the paths are
not equivalent and only the new one is implemented.

The default request is built by the engine view create `FUN_141ef6960`
(`0x14269c...`): `view+0x40 = width`, `+0x44 = height`, `+0x50 = 3`,
`+0x4c = 0x1f` unless `renderer+0x48b8a` is set (the alternative producer
`FUN_142636500` (`0x142636500`) is open), `+0x60 |= 1` (usage bit 0), `+0x64 = 2`, and `+0x54` is
a boolean from a runtime config global (default **not** read). The request is at
`view+0x20`, passed through `FUN_14264acd0` (`0x14264acd0`) → `FUN_14265d5f0` (`0x14265d5f0`) →
`InitSwapChain`.

**Sync interval.** `FUN_14265e620` (`0x14265e620`) copies the view's 15-qword request and calls
`UpdateSwapChain` (`0x1426320f0`), which writes request `+0x34` into present
`+0x60`; on the view, request `+0x34` is `view+0x54`, the config boolean.
`Present` (`0x142630790`) reads present `+0x60` as the sync interval. The chain
is read: **view+0x54 → request+0x34 → present+0x60 → `Present` arg 0**. The
value is 0 or 1; the shipped default is open. D1 exposes it and the runnable path
passes 1 so the present is paced (a run choice, not a client claim).

**Present flags.** `0`, or `0x200` (`DXGI_PRESENT_ALLOW_TEARING`) when
`instance+0xb0 != 0`, `present+0x60 == 0`, `present+0x48 == 0` and
`present+0x49 != 0`. The default view does not set the tearing path.

**Resize.** `UpdateSwapChain` (`0x1426320f0`) compares the requested
width/height/format with the current description, calls `FindClosestMatchingMode`,
`SetFullscreenState`, `ResizeTarget` and `ResizeBuffers(count = request+0x30,
width, height, format, flags)`. The fullscreen/target-mode part is not D1
behaviour and is **open**.

### D3D11 swap-chain resources (D2)

`pm_dx11::Device::CreateSwapChainResources` (`0x14266a060`, log `0x143498490`):

1. `IDXGISwapChain::GetBuffer(0, IID_ID3D11Texture2D)` (swap-chain vtable
   `+0x48`, IID `0x14331e8f0`); failure `GetBuffer Failed` (`0x143497cf0`).
2. Resolve engine format byte (`request+0x2c`) to the **view** format: six
   explicit special cases first, then the 64-dword table at `0x1434965d0`. No
   range check; a byte `>= 64` reads past the table and no shipped view produces
   one.
3. `ID3D11Device::CreateRenderTargetView` (device vtable `+0x48`) with an
   explicit descriptor: `Format` = resolved, `ViewDimension =
   D3D11_RTV_DIMENSION_TEXTURE2D` (4), `MipSlice = 0`; failure
   `CreateRenderTargetView Failed` (`0x143497f40`).
4. Publish the RTV (`FUN_142673600`), `ID3D11Texture2D::GetDesc` (texture vtable
   `+0x50`), record width/height and the packed format/usage bytes.
5. If usage bit 0 (`request+0x40 & 1`): SRV with the resolved format,
   `D3D11_SRV_DIMENSION_TEXTURE2D` (4), `MostDetailedMip = 0`, `MipLevels = 1`;
   failure `CreateShaderResourceView Failed` (`0x143497f88`).
6. If usage bit 1: UAV with the resolved format,
   `D3D11_UAV_DIMENSION_TEXTURE2D` (4), `MipSlice = 0`; failure
   `CreateUnorderedAccessView Failed`.

The SRV is created **before** the UAV; the default view sets usage bit 0 only,
so it gets an RTV and an SRV and no UAV. Every descriptor field is explicit;
nothing is inferred from the texture.

**The format tables.** The view table `0x1434965d0` and the swap-chain buffer
table `0x14348bf10` are **byte-identical** (both read, all 64 dwords, and the
values live in `ow-render`'s `view_format` under a value test). The buffer path
adds `0x20 -> 28` and `0x25 -> 87`, so engine byte `0x20` is an **UNORM buffer
(28) with an sRGB view (29)**. Special cases: `0x83 -> 0x38`, `0x84 -> 0x29`,
`0x85`/`0x86 -> 0x2e`, `0x87 -> 0x15`, `0x88 -> 0x3d`. Index `0x1f` (the default
view) resolves to **28** (`R8G8B8A8_UNORM`).

**Resize order.** `UpdateSwapChain` compares request and `GetDesc`, optionally
calls `FindClosestMatchingMode`, `SetFullscreenState` and `ResizeTarget`, then
runs two callbacks passed by `FUN_142679780`: release (`LAB_14265ff70` →
`FUN_14266bd90`: texture, RTV, SRV, UAV, each only when present);
`ResizeBuffers(count, width, height, format, flags = 0)`; recreate
(`FUN_14265ff80` → `CreateSwapChainResources`). `ow-render` forms the same
`ResizeBuffers` call and relies on the `SwapResources` field order (texture, RTV,
SRV, UAV) as the release order.

### D3D11 frame loop and command replay

The frame begin/end slots are backend-neutral:

| slot | entry | function |
|---|---|---|
| 129 | `0x1433585d0` → `0x141ef0600` | frame begin |
| 130 | `0x1433585d8` → `0x141ef9c80` | GPU wait / frame pacing |
| 131 | `0x1433585e0` → `0x141ef0800` | frame end and present |

`FUN_141ef0600` waits on the GPU state, reconfigures the swap chain when the
view changed, releases deferred targets and handles the three frame slots.
`FUN_141f0caa0` is the per-view submit: it appends command lists, transitions
the batch resources, sets the submitted list and waits on a fence.

| operation | address | evidence |
|---|---|---|
| `pm_dx11::CmdQueueImpl::Init` | `0x142673710` | log `0x1434985a8`; creates a device query (`ID3D11Device` vtable `+0xc0`) |
| `pm_dx11::CmdQueueImpl::Submit` | `0x142677dc0` (wrapper `0x142677da0`) | log `0x1434985f8` at `0x142677e79`; immediate path replays under device lock `+0x30`, deferred path calls `FinishCommandList` |
| replay / `ExecuteReplayList` | `FUN_14266c690` | log `0x1434983a0`; Ghidra's stored body is degenerate, the dispatch is read from the entry |
| missing opcode | `0x1434983d0` | log `D3D11: missing op code: %u` |

### D3D11 frame order (D3)

The frame tail is `AdvanceFrameAndFlushBatches` (`FUN_141efa380`, `0x141efa380`, frame-slot table
entry `0x1433585e8`) — directly after frame end it advances the frame index and
flushes batches A and B; frame begin also flushes older A slots. The outer order of
slots 129–132 is not proven by a read call site.


`crates/ow-render::frame` holds this as `Step::ORDER`; a unit test pins it and
the runnable logs one `renderer: D3: <step>` line per step.

| # | step | client function(s) | what is read |
|---|---|---|---|
| 1 | `FrameBegin` | `0x141ef0600` (slot 129) | pending-frame submit, `FUN_14265e620` swap-chain update, three frame-slot releases (`FUN_142654e90` + `FUN_141f0edd0` → `FUN_142655020`/`FUN_14265a710`), descriptor recycle (`FUN_141f9fa00`) |
| 2 | `GpuWait` | `0x141ef9c80` (slot 130) | marker/pacing tick, deferred-slot release, engine device slots `+0x3d8`/`+0x40` |
| 3 | `ScenePrepare` | `0x141ef8140` | per-frame buffer update (`FUN_141ef2260`, `FUN_141f0f230`), record `0x30` for the three frame lists, batch-resource transitions (`FUN_142639020`), per-view prep (`FUN_141f10540`, `FUN_142638bb0`, `FUN_141f02d20`) |
| 4 | `UploadFlush` | `0x142650340` → `0x142650430` | queue **Finish**: flush, signal fence, `SetEventOnCompletion`, `WaitForSingleObject(INFINITE)` |
| 5 | `CommandReplay` | `0x142677dc0` → `0x14266c690` | queue dispatch to the backend submit; immediate path replays under device lock `+0x30`, deferred path `FinishCommandList` |
| 6 | `FenceWait` | `0x14265adf0` | pm fence object: completed-value probe, `SetEventOnCompletion`, `WaitForSingleObject(timeout / 1e6)` |
| 7 | `PerViewSubmit` | `0x141f0caa0` | record `0x30` emission, queue flush (`FUN_142650800`), fence wait, slot release, frame-list reset |
| 8 | `FrameEnd` | `0x141ef0800` (slot 131) | final composite (`FUN_141df2280`) and blit (`0x141f97240`) records, record `0x4a`/`0x1be`, batch records `0x387`, per-view submit, markers 5/6, `FUN_14265e8f0` present |
| 9 | `Present` | `0x14265e8f0` → `0x142630790` | queue flush, then `IDXGISwapChain::Present(sync interval, flags)` |

**Slot 132.** The shared frame table's fourth entry is `0x1433585e8` →
`FUN_141efa380`: it advances the frame index (`renderer+0x48260 = counter % 3`)
and flushes batches A and B. The outer call order of slots 129–132 is not read,
so `Step::ORDER` omits it.

**The submit path.** The neutral queue's flush is `FUN_142652600` → `FUN_14265a100`
→ `FUN_1426500d0` → `FUN_14263a710`, which dispatches through the queue vtable
**`+0x50`**. That slot is `pm_dx11::CmdQueueImpl::Submit` (`0x142677da0` →
`0x142677dc0`) in the three D3D11 queue vtables `0x143497a20`, `0x143497a98`,
`0x143497b10` (created by `FUN_142667250`, called from `Device::Init`).

**Upload finish.** `FUN_142650340` (a lock wrapper around `FUN_142650430`)
flushes, signals the queue's fence to the next value, sets the event and waits
infinite — the upload completes before the frame's command list is built.

**Frame end.** `FUN_141ef0800` runs the composite/blit per view, emits record
`0x4a`, the conditional `0x1be`, the two `0x387` batch records and the per-view
submit (`FUN_141f0c950` / `FUN_141f04f40`), then presents through
`FUN_14265e8f0`: queue flush (`FUN_142652600`) and
`pm_dxgi::Instance::Present` (`0x142630790`), which selects the swap-chain
interface from present `+0x30`. The default view takes neither the tearing nor
the waitable-object path, so the flag word is `0`.

**What D3 does not read.** The **outer caller** ordering slots 129/130. The pm
fence's D3D11 wait/`GetData` body (`CmdQueueImpl::Init` only creates an
`ID3D11Query` of type dword `0` and calls `Begin`). And there is **no read
command stream**: the engine-ring to pm-record translation is open, so the
`CommandReplay` step replays whatever stream the caller hands it. The
`d3d11_frame` example hands it a stream the recorder built from a synthetic
scene; every other step of `Step::ORDER` is logged as open and only `Present` has
an executed body of its own.

### D3D11 command replay: dispatch and handlers (D4/D5)

**Record layout (corrected).** The stream is a chain of 0x2000-byte segments,
each with a **0x10-byte header**: `+0x00` u64 next-segment pointer (followed
when `cursor + size >= used`), `+0x08` u32 `used`, `+0x0c` u32 padding. A
record is an **8-byte prefix** then the payload, little-endian: `+0x00` u32
opcode, `+0x04` u32 record byte size **including the prefix**, `+0x08` payload.
The dispatcher reads the opcode at `cursor + 0x10` (`0x14266c7b7`), the size at
`cursor + 0x14` (`0x14266c748`) and advances the cursor by the size before the
dispatch. The earlier "0x18-byte header" reading folded the segment header and
the record prefix together. Variable-length payloads (bind arrays, render-target
rows, names) are not inline: the writer copies them into the side allocator
(`FUN_142675e70`) and the record carries the allocation's handle; the sink reads
them back from `pm::SideArrays`. `crates/ow-render::stream` is the segment chain
and `::record` the writers.

**Dispatch.** The replay entry is `FUN_14266c690`, reached from
`CmdQueueImpl::Submit` on the immediate path. The offset is the command-list
object's `+0x20`, the data pointer `+0x18`, the segment capacity `+0x8`. The
offset advances by the record size **before** dispatch. An opcode above `0x3f`
calls `0x142670fe2` and logs `D3D11: missing op code: %u` (`0x1434983d0`)
without aborting. `0..0x3f` jump through the 64-entry table at **`0x142671154`**.
`0x00` is the end/flush record (fourteen stage-cache unbind helpers, then
return); `0x1d` points at the loop head `0x14266c736` and is a no-op.

**Two corrected readings (superseded).** `0x04` is **not**
`ClearDepthStencilView` — it calls `context+0x70` (`Map`) and `+0x78` (`Unmap`)
after helpers `0x14265b2c0`/`0x141f122f0`/`0x142669b10`, resource handle at
`+0x18`. The colour clear is `vtable+0x190`, **not** `+0x188` (`+0x188` is
`CopyStructureCount`); `OMSetRenderTargets` is `vtable+0x108`. `0x08` calls
`ClearDepthStencilView` (`+0x1a8`) directly and `0x0c` also calls it per
render-target entry.

**The 64-opcode table.** `impl` = the executor calls the named sink method with
the payload arguments; `open` = the handler was read only up to the stated gap
and the executor logs it rather than faking the call. A 16-byte payload block is
four `f32`, four `u32` or the mixed clear block `{flags u32, depth f32, stencil
u32, pad}` (`0x08`); an 8-byte value is a client pointer/handle, opaque to the
executor and resolved by the D3D11 sink through `ResourceTable`.

| op | target | read handler / payload | state |
|---|---|---|---|
| `0x00` | `0x14267102d` | end/flush: fourteen stage-cache unbind helpers, return | **impl** |
| `0x01` | `0x14266c805` | buffer copy: source `+0x08` (synced with `Sync(S, 0x3fff, 0)`), destination `+0x10`; a CPU destination takes the readback path, a GPU one `CopyResource` | **impl** |
| `0x02` | `0x14266ca72` | texture region copy from the descriptor block; a block-compressed source needs the staging texture create | **impl**; block formats log `StagingTextureCreate` (open) |
| `0x03` | `0x14266cc1a` | `UpdateSubresource` from the CPU buffer descriptor | **impl** |
| `0x04` | `0x14266ce03` | texture readback through `Map`/`Unmap` after `FUN_142669b10` (the staging texture create, not in the image) | open |
| `0x05`, `0x06` | `0x14266d0f4`, `0x14266d16b` | `CopyResource` on two pm records (`+0x08`/`+0x10`) | **impl** |
| `0x07` | `0x14266d1ab` | `ClearRenderTargetView`: view `+0x08`, colour `+0x10..+0x1f` | **impl** |
| `0x08` | `0x14266d1ed` | `ClearDepthStencilView`: view `+0x08`, flags `+0x10`, depth `+0x14`, stencil `+0x18` | **impl** |
| `0x09`, `0x0a` | `0x14266d22d`, `0x14266d298` | `ClearUnorderedAccessViewFloat` / `Uint` after the buffer sync | **impl** |
| `0x0b` | `0x14266d303` | `ResolveSubresource`: source `+0x08`, destination `+0x10`, both pm records (`+0x08` native, `+0x30` format byte through table `0x1434965d0`, `+0x34` subresource) | **impl** |
| `0x0c` | `0x14266d36b` | render-target set: count `+0x08`, 0x30-byte rows `+0x10`, 0x40-byte depth block `+0x18` (both side arrays, decoded by the sink: view `+0x00`, key `+0x08`, range `+0x0c`, action `+0x10`, resolve action `+0x11`, resolve destination `+0x18`, colour or depth `+0x20`, stencil action `+0x28`, release action `+0x29` and stencil `+0x38` on the block); per-entry clear/release, alias unbind, then `OMSetRenderTargets(count, array, dsv)` at `0x14266e54d` | **impl** |
| `0x0d` | `0x14266e55c` | pending-target resolve/release, then `OMSetRenderTargets(0, NULL, NULL)` at `0x14266e6ba` | **impl** |
| `0x0e` | `0x14266e6d3` | graphics reset: queue clears, UAV flush, the five SRV re-queue masks from `[+0x08]+0x28`; the writer follows it with one `0x1c` record per sampler entry | **impl**; the pipeline-state object's creator is open |
| `0x0f` | `0x14266e7a7` | state apply `[+0x08]`: `IASetInputLayout` `+0x88`, `IASetPrimitiveTopology` `+0xc0`, `VSSetShader` `+0x58`, `PSSetShader` `+0x48`, `DSSetShader` `+0x200`, `HSSetShader` `+0x1e0`, `GSSetShader` `+0xb8`, `OMSetDepthStencilState` `+0x120`, the pm blend call, `OMSetBlendState` `+0x118`, `RSSetState` `+0x158`, the apply-mask block | **impl**; step 9's pm blend call (`[device+0xa0]` vtable `+0x48`) is open and logged |
| `0x10`–`0x15` | `0x14266e9da`, `0x14266ea13`, `0x14266ea4c`, `0x14266ea85`, `0x14266eabe`, `0x14266eaf7` | constant buffers VS/HS/DS/GS/PS/CS: stage `+0x0c`, start `+0x10`, count `+0x14`, 0x20-byte descriptors `+0x18` (`view`, `first`, `num`, resource, usage); enqueued and flushed per draw (`SetConstantBuffers1` with the ranges when the device capability bit is set) | **impl** |
| `0x16`–`0x1b` | `0x14266eb30`, `0x14266ec66`, `0x14266eda6`, `0x14266eee6`, `0x14266f026`, `0x14266f166` | shader resources VS/HS/DS/GS/PS/CS: same shape, enqueued and flushed per draw | **impl** |
| `0x1c` | `0x14266f2a6` | samplers: stage `+0x08`, start `+0x0c`, count `+0x10`, 0x20-byte elements `+0x18` | **impl** |
| `0x1d` | `0x14266c736` | loop head | **impl**: no-op |
| `0x1e`, `0x1f` | `0x14266f323`, `0x14266f466` | unordered access views OM/CS: same shape, enqueued and flushed per draw | **impl** |
| `0x20` | `0x14266f5a6` | constant upload: stage `+0x08`, start `+0x0c`, key `+0x10`, size `+0x18` through `UploadConstants` | **impl** |
| `0x21` | `0x14266f659` | resource lookup + object vtable slot 0 | open: object type |
| `0x22`, `0x23` | `0x14266f71a`, `0x14266f7dd` | index buffer (buffer `+0x08`, offset `+0x10`, format `+0x14`, tag `+0x18`) and vertex buffers (slot `+0x08`, count `+0x0c`, buffers `+0x10`, offsets `+0x18`, strides `+0x20`, words `+0x28`), each after `Sync` | **impl**; the dirty-cache note each one leaves is logged open |
| `0x24` | `0x14266f919` | stage-cache apply | open: deferred cache |
| `0x25` | `0x1426701c9` | `Draw` (`+0x68`) when instance `1`/start `0`, else `DrawInstanced` (`+0xa8`): vertex `+0x08`, instance `+0x0c`, start vertex `+0x10`, start instance `+0x14` | **impl** |
| `0x26` | `0x142670267` | `DrawIndexed` (`+0x60`) when instance `1`/start `0`, else `DrawIndexedInstanced` (`+0xa0`): index `+0x08`, instance `+0x0c`, start index `+0x10`, base vertex `+0x14`, start instance `+0x18` | **impl** |
| `0x27`, `0x28` | `0x142670320`, `0x142670409` | two syncs + pm cache `+0x50` / `+0x58`; descriptor `+0x10` | open: cache method |
| `0x29` | `0x1426704b7` | `RSSetViewports`: x `+0x08`, y `+0x0c`, width `+0x10`, height `+0x14`, min `+0x18`, max `+0x1c` | **impl** |
| `0x2a` | `0x142670538` | `RSSetScissorRects`: left `+0x08`, top `+0x0c`, right `+0x10`, bottom `+0x14` | **impl** |
| `0x2b`, `0x2c` | `0x1426705a8`, `0x1426705dc` | stencil reference `+0x08` / blend factor `+0x08..+0x17` into the shadow state | **impl** |
| `0x2d` | `0x142670639` | pm object at queue `+0x38`, `+0x48` call (`0x142670667`); same shape as `0x0f`'s blend call | open: cache method |
| `0x2e` | `0x14267067b` | compute reset: CS UAV flush, CB/SRV queue clears, the three compute masks | **impl** |
| `0x2f` | `0x1426706e5` | `CSSetShader` (`+0x228` at `0x1426706fb`): shader at state `+0x08`, instances NULL, count 0 | **impl** |
| `0x30` | `0x14267072a` | `Dispatch`: x `+0x08`, y `+0x0c`, z `+0x10` | **impl** |
| `0x31` | `0x142670789` | `DispatchIndirect` (`+0x150`): buffer `+0x08` (synced with mask 8), offset `+0x10` | **impl** |
| `0x32` | `0x142670803` | create SRV + `GenerateMips` (`+0x1b0`) | **impl** |
| `0x33`–`0x35` | `0x1426709ae`, `0x142670a25`, `0x142670a53` | `BeginEvent` / `EndEvent` / `SetMarker` on `ID3DUserDefinedAnnotation`, name `+0x08` | **impl** |
| `0x36`–`0x3b` | `0x142670a9d`, `0x142670af9`, `0x142670b49`, `0x142670c3a`, `0x142670c9c`, `0x142670d02` | `Begin` / `End` on the query set's slots, result-row append, disjoint `Begin`/`End`, marker row | **impl** |
| `0x3c`–`0x3f` | `0x142670da3`, `0x142670e14`, `0x142670ed8`, `0x142670f3b` | profiler methods `+0x30` / `+0x38` on `[device+0xa0]` | open: the pm object is not in the image |

The seven `open` rows are logged by the executor (`Sink::open`) and never
executed. Four pm-internal calls inside implemented handlers are logged as
`OpenCall` entries and skipped: the `0x0f` blend call, the `0x22`/`0x23`
dirty-cache note, the cache method `0x27`/`0x28` reach (`0x2d` shares its shape)
and the `0x02` staging texture create. The constant-buffer stage order is pinned
by the stage byte the replay initializer `0x142661c40` writes into each cache
(`0` VS, `1` HS, `2` DS, `3` GS, `6` PS, `7` CS) and by the zero-path setter
table `0x143496bf0`. Constant-buffer, shader-resource and UAV records
**enqueue** into the stage caches (`crates/ow-render::state`: `CbCache`,
`SrvCache`, `UavCache`) and the per-draw flush applies them; the handlers
themselves issue no setter.

**`0x0c` detail.** `0x14266d36b..0x14266e55c`. Per `0x30`-byte RTV entry: pm view
`+0x00`, native RTV `[view+0x10]`, action byte `+0x10`, colour `+0x20`; action
`2` clears through `+0x190` at `0x14266d417`, action `0` releases through pm
`+0x3b0` at `0x14266d400`. The DSV block builds
`flags = (depth_action == 2 ? 1 : 0) | (stencil_action == 2 ? 2 : 0)` and calls
`ClearDepthStencilView` at `0x14266d4e8` when non-zero, then copies native RTV
pointers and calls `OMSetRenderTargets` at `0x14266e54d`.

**`0x0c` alias-unbind sub-path.** Between clears and bind, six unbind groups run:
a CS UAV bulk unbind at `0x14266d658` (`+0x220`), a CS SRV bulk unbind at
`0x14266d790` (`+0x218` via `0x1426637d4`), and per-RTV VS/PS/HS/DS/GS SRV
single-slot unbinds at `0x14266d8db` (`+0xc8`), `0x14266da2b` (`+0x40`),
`0x14266db7b` (`+0x1d8`), `0x14266dccb` (`+0x1f8`), `0x14266de1b` (`+0xf8`), then
the same five stages against the DSV at `0x14266df8a`, `0x14266e0db`,
`0x14266e23a`, `0x14266e38b`, `0x14266e4ea`. Every per-slot call passes
`NumViews=1` and a pointer to a zero qword, so it binds nothing and removes an
SRV aliasing the current RTV/DSV. The alias test `FUN_14265fb90` compares key
`+0x08`, the mip/array fields in `+0x0c` (bits 0..3, 4..7, 8..18, 19..29) and the
view vtable `+0x38`. The sub-path consumes the per-stage SRV caches at `0x29a0`,
`0x49d0`, `0x6a00`, `0x8a30`, `0xaa60`, the CS SRV cache `0xca90` and the CS UAV
cache `0xeef0`, populated by `0x16..0x1b` and the UAV path; it cannot be rebuilt
from the `0x0c` record plus a resource table. That is the remaining `0x0c` gap.

**`0x0d` resolve and release.** Loop `ESI < count`, entry
`RBP+0x158+ESI*0x30`, skipping an entry whose view or native view is null. The
entry action at `+0x11` selects resolve (`2`/`3`), release-only (`0`) or no-op
(`1`). The resolve at `0x14266e5d2` passes the destination `[entry+0x18]` (native
`+0x08`, subresource `+0x34`, format index `+0x30`) and the source
`[entry+0x00]`, format from table `0x1434965d0`, through context `+0x1c8`.
Release follows at `0x14266e5f5` for actions `0`/`2` via `[[R14+0x10]]+0x3b0`.
The DSV resolve is at `0x14266e673` (`+0x18` destination, `+0x00` source) and its
release at `0x14266e6a5`; the final unbind is `0x14266e6ba`. The `+0x1c8`
callee's 4-vs-5-argument signature is not settled from the image (no
`d3d11.dll` there); the D3D11 five-argument form is the standard reading. RTV
entry `+0x08` and record `0x30` are not read by `0x0c`/`0x0d`; `+0x30` is read
only by `0x27`/`0x28`.

The model is `crates/ow-render::state`: `ViewDesc`, `test_view_alias`,
`SrvCache`/`UavCache`, the six SRV flushes, `unbind_alias`, `op_0c_alias_unbind`,
`apply_render_targets`, with synthetic tests for the alias predicate, the range
bitfield, flush idempotence, the queue, the mask bit, the DSV-only case and the
exact clear/release/bind order. The rows and the block are decoded from the
side arrays (`RenderTargetEntry::from_row`, `DepthStencilEntry::from_block`), as
the client decodes its copies; there is no out-of-band table.

**Per-draw state flush, not the bind: `FUN_142674980`.** Opcodes
`0x25`/`0x26` call `[cmdlist+0x20 vtable +0x18]` at `0x1426701e9` /
`0x14267027e` before the draw and `0x27`/`0x28` at `0x1426703bb` / `0x1426704a4`;
the slot is `0x142674980` in the secondary vtable `0x143497b78` (installed at
`[cmdlist+0x20]` by `FUN_142667250` at `0x142667394`/`0x14266739b`). It unbinds
stale UAVs (`FUN_142679440`), flushes five stage CB/SRV caches (`FUN_14265fc90`),
binds UAV runs (`FUN_142672970`) and flushes five more stages. It never calls
`OMSetRenderTargets` (`+0x108`); `FUN_142672970`/`FUN_142679440` use
`OMSetRenderTargetsAndUnorderedAccessViews` (`+0x110`) with `NumViews=0xffffffff`
and null RTV/DSV (the "leave the render targets unchanged" idiom). `0x2d` stays
ruled out: at `0x142670639` it loads the pm object from the replay queue at
`+0x38` and calls vtable `+0x48` at `0x142670667`, carrying no view or group
state.

### D3D11 shader and pipeline binding

| operation | address | evidence |
|---|---|---|
| `pm_dx11::Device::CreateShader` | `0x1426697a0` | log `0x143498000`; descriptor version dword must be `3` (`Invalid Shader Version: %u`); a type byte selects the device call |
| `pm_dx11::Device::CreateRenderPipeline` | `0x142667be0` | log `0x143497e28`; builds the input layout, blend, rasterizer and depth-stencil states |
| `pm_dx11::Device::CreateBuffer` | `0x142665750` | log `0x143497cd0`; builds `D3D11_BUFFER_DESC`, creates each sub-buffer |
| `pm_dx11::CmdQueueImpl::UploadConstants` | `0x1426798c0` | log `0x1434984c0`; dynamic constant-buffer path |
| `pm_dx11::Device::CreateRenderTargetView` | `0x1426687b0` | log `0x143497ed8` |

**Shader objects.** `CreateShader` needs descriptor version `3`; the code
object's byte length is `+0x30` and its bytecode pointer `+0x34`. Type byte at
descriptor `+1` → device call:

| type byte | device call | vtable |
|---|---|---|
| `0` | `CreateVertexShader` | `+0x60` |
| `1` | `CreateHullShader` | `+0x80` |
| `2` | `CreateDomainShader` | `+0x88` |
| `3` | `CreateGeometryShader` | `+0x68` |
| `6` | `CreatePixelShader` | `+0x78` |
| `7` | `CreateComputeShader` | `+0x90` |

Types `4`/`5` are the invalid-type error. The bytecode is a **DXBC blob** from
the install; there is no compiler and no runtime HLSL path. Which group/code GUID
and tier a material picks is **open** ([`shaders.md`](shaders.md)).

**Input layout.** `CreateRenderPipeline` builds a `D3D11_INPUT_ELEMENT_DESC`
array from the pipeline's stream list: each stream has a count at `+8` and an
element array at `+0x10`; each source element is `0x20` bytes with a
semantic-name pointer at `+0x10` (or the fixed `0x14349310c` when null), a format
byte at `+0x04` and an aligned offset at `+0x08`. The semantic index is `+0x00`
when the name pointer is null and `+0x18` otherwise; the input slot comes from
the stream descriptor; the format byte resolves through `0x1434965d0`. The
shader's input signature is at pipeline `+0x88` (pointer `+0x28`, size `+0x30`).
`ID3D11Device::CreateInputLayout` is `vtable+0x58` (failure
`CreateInputLayout Failed`); the element count is not capped by the read code.
**The list arrives prebuilt** — nothing here reads a model. The model's own
element record is a different, 8-byte form (count at `+0x1a`, array at `+0x1c` of
the runtime vertex-buffer record, `formats/model.md`), written by
`FUN_14210c450` as `{semantic, index, format, stream, stride << 22 | offset <<
12}`, and its format byte is a **different enum**: the file's `0x02` (three
floats) would resolve to table entry 2, which is `0` (`DXGI_FORMAT_UNKNOWN`). The
converter is **open**; no model-format table exists in the image. The pipeline
also creates `ID3D11BlendState` (`vtable+0xa0`), a rasterizer state (`+0xb0`) and
a depth-stencil state (`+0xa8`); the fixed 64-entry per-stream cap is read. The
rasterizer state is where cull mode lives; its field mapping is **open** (the
light cull `FUN_141e68240` and instance-cull-data tier are read).

**Constant buffers.** `CreateBuffer` aligns a constant buffer's size up to 16
(`+0xf & ~0xf`) when descriptor `+0x4` bit 2 is set; an aligned size above
`0x1000` takes the large-buffer path when a device capability bit is clear.
`UploadConstants` finds or creates a per-buffer dynamic buffer with usage **2**
(`D3D11_USAGE_DYNAMIC`), CPU access **4** (`D3D11_CPU_ACCESS_WRITE`) and bind
flag **`0x10000`** (`D3D11_BIND_CONSTANT_BUFFER`). The per-draw contents and the
update cadence are **open**.

**Draw submission.** `0x25`/`0x26` are the proven D3D11 draw calls. The draw
list is a `0xd0`-byte row array: builder `FUN_141e60a00`, general comparator
introsort `FUN_141e62270`, dedicated depth sort `FUN_141e63960` (float key at
row `+0x17`), visibility through the material broadcast `FUN_141e6e970` and
`FUN_141f6e770`, and instance-cull data from `FUN_141f44650` / the BVH packer
`FUN_141f46020`. Indirect and multi-draw on D3D11 are **vendor extensions**,
not core D3D11: AMD AGS `agsDriverExtensionsDX11_MultiDraw` (four entries) and
the Intel INTC `_INTC_D3D11_MultiDrawInstancedIndirect*` family (flood passes
259–260, `flood/docs/vendor-extension-tier.md`). No core D3D11 indirect
signature path is named; the `DrawIndirect`/`DispatchIndirect` signatures come
from the D3D12 `CreateResources` at `0x142648fb0`.

**Constant-buffer banks.** Besides the generic `CreateBuffer`/`UploadConstants`
path, nine evidence-named banks are created on triple-ring chunk-ring
allocators at device init (flood pass 164,
`flood/ranges/0x141de7370-0x141e00e20.md`): Matrix Buffer, DataFlow Buffer,
World Position Buffer, DDGI Assign Volume Buffer, Irradiance Buffer DDGI,
Irradiance Buffer, Fake Trans Buffer, Forward Lighting Buffer and Environment
State Buffer, with a per-bank stride table and `0x11`-element bank rows. The
per-draw contents and update cadence remain **open**.

### D3D11 staged plan

Each stage is one read, one implementation, one test. The proof is the read
expression plus synthetic tests; a client capture is impossible, so no stage is
capture-compared.

| id | stage | first client function | proof | state |
|---|---|---|---|---|
| **D1** | device + swap chain | `FUN_142666980`, `0x14267d270`, `pm_dxgi::Instance::InitSwapChain` `0x14262f9d0`, `FUN_141ef6960` | value tests pin every field; self-capture shows the 1280x720 back buffer and a `Present` | **implemented**; no client capture |
| **D2** | swap-chain resources | `CreateSwapChainResources` `0x14266a060` | value tests pin the table (64 entries), six special cases, descriptors, usage gates; self-capture shows the back-buffer texture | **implemented** |
| **D3** | frame begin/end order | `FUN_141ef0600`, `FUN_141ef9c80`, `FUN_141ef0800`, `FUN_141f0caa0` | unit test pins the order; the runnable logs one line per step | **implemented**; only `Present` has an executed body |
| D4 | replay dispatch | `FUN_14266c690`, table `0x142671154` | synthetic record streams (recording sink, ten round trips); the `d3d11_frame` example replays a recorder-built stream on a real context | **implemented**; 57 opcodes executed, 7 open by opcode |
| D5 | clears, render-target bind, viewport | opcodes `0x07`, `0x08`, `0x0c`, `0x0d`, `0x29`, `0x2a`, `0x30` | synthetic record streams, argument for argument; the `d3d11_frame` pixels | **implemented** |
| D6 | draw submission | opcodes `0x25`, `0x26`, draw-list builder `FUN_141e60a00`, sorts `FUN_141e62270`/`FUN_141e63960` | synthetic draw-argument tests | draw opcodes tested; list/sorts read; per-pass order and per-draw CB contents open |
| D7 | input layout | `CreateRenderPipeline` `0x142667be0` | install parse + synthetic element test | read; material/model join open |
| D8 | shader objects and pipeline state | `CreateShader` `0x1426697a0`, `CreateRenderPipeline` | install DXBC + synthetic pipeline test | shader create read; group/tier selection open |
| D9 | constant buffers | `CreateBuffer` `0x142665750`, `UploadConstants` `0x1426798c0`, nine named banks (pass 164) | synthetic allocation test; contents open | allocation and banks read; per-draw contents open |
| D10 | full-frame image | the whole chain | **not provable**: no client capture, no image oracle | blocked; no pixel stage claimed |

Dependency: D1 → D2 → D3 → D4 → D5 → D6/D7/D8/D9 → D10.

**What D1-D5 prove and do not prove.** Every value, order, dispatch and handler
argument is read and pinned (including the client shortcut
`instance_count == 1 && start_instance == 0` → `Draw`). Nothing is compared
against a client call trace; the gaps are the `## Open` list below. The segment
chain is modelled (`crates/ow-render::stream`, 0x2000-byte segments with the
0x10-byte header) and a record that overruns its segment's `used` bytes is an
error. The D3D11 sink's COM calls are exercised by the `d3d11_frame` example on
a real device (under Wine in the sandbox; see [Verification](#verification)) for
the opcodes the synthetic frame uses.

## The shared engine layer

The frame loop and the command-record substrate are backend-neutral.

### The command record stream

The engine does not call the pm device once per draw; it records commands into a
segment ring. The `pm_dx11` replay is a **separate** stream in a different
object, not a translation of this ring.

**The engine ring.** A segment is 0x38 bytes: data `+0x10`, capacity `+0x18`,
completion object `+0x20`, write offset `+0x28`, read offset `+0x2c`, stamp
`+0x30`. The ring is at `cmdlist+0x58`, its current segment index at `+0x258`,
its segment array at `+0x28`. `FUN_141fa7b70` receives the ring itself;
`FUN_141f9fe30` receives a command-list object and reads its ring at `+0x58`.
`FUN_141c232f0` → `FUN_142efe2b0` is the byte writer (a size-dispatched memcpy).
A leaf writes its id and payload, advances `+0x28` under `LOCK XCHG`, and calls
`FUN_141fa9010` to grow/rotate when capacity is short. **Read.**

| leaf | id | size | payload |
|---|---|---|---|
| `FUN_141fa7b70` | `0x30` | 4 | none; clears `ring+0x2a8` |
| `FUN_141f9fe30` | `0x1be` | 4 | only when `cmdlist+0x5618 != 0`; clears it and `ring+0x40` |
| `FUN_141f02b10` | `0x387` | 0x28 | `+0x08` base qword, `+0x10` frame-slot qword, `+0x18` zero, `+0x1c` count, `+0x20` zero; `+0x04`/`+0x24` are uninitialised stack bytes |
| `FUN_141f03a80` | `0x60` | 0x18 | `+0x08` `view+0xa0`, `+0x10` 5-bit tag, `+0x11` `0x0d`, `+0x14` `0xffffffff`; `+0x04`/`+0x12` uninitialised |

A per-item leaf in the `0x141f99dd0` region writes a 0x18-byte id `0x352` record
carrying `renderer+0xc1d0` and one item field, then marks the item `-2` through
`0x141f11a30`.

**The two batch buffers** are inline in the renderer object with three frame
slots:

| | batch A | batch B |
|---|---|---|
| base | `renderer+0x1a0` | `renderer+0xc1d0` |
| frame slots | `+0x1a8 + idx*8` (3) | `+0xc1d8 + idx*8` (3) |
| counts | `+0x1c0 + idx*4` (3) | `+0xc1f0 + idx*4` (3) |
| item arrays | `+0x1d0 + (i + idx*0x800)*8` (3×2048) | `+0xc200 + (i + idx*0x2800)*8` (3×10240) |
| GPU stride | 0x10 | 0x08 |
| direction | CPU→GPU upload (`FUN_141f0edd0`) | GPU→CPU readback (`FUN_141f0e5f0`) |

Batch A copies two qwords per item and sets item state `+0x18` to `-3`; batch B
copies one qword per item when its `+0x10` state is `-2`, then sets `-3`. The
item bytes are opaque. `FUN_141efbcb0` is the only consumer of a B item and
returns `(*item == 0) + 1`; calling B "visibility or occlusion results" is
**inferred**, not read. The writer that stores an item into
`renderer+0x1d0`/`+0xc200` and increments the count was not found; the likely
consumer of the `0x352` records is **open**.

Record layout and both transfers are in `crates/ow-render::batch` (`Batch387`,
`ViewReference60`, `BatchItem352`, `Batch`, `upload_a`, `readback_b`) and pinned
by synthetic tests. The ring consumer and the item meanings are not implemented
because they are not read.

**No id → replay-opcode translation.** The ring has the id at `+0x00` and no
size field; the replay has the opcode at `+0x10` and the size at `+0x14`; the
ring is `cmdlist+0x58`, the replay data `cmdlist+0x18` with the offset at
`+0x20`. A whole-image scan found **no equality dispatch on `0x387`** and no
table indexed by the record id. The record consumer is **open**.

`FUN_141efa380` (frame-slot entry `0x1433585e8`) advances the frame index and
flushes batches A and B; frame begin also flushes older A slots. The outer order
of slots 129–132 is not proven by a read call site.

### Passes: what exists

**The named pass catalogue (supersedes the earlier plaintext negative).** A
whole-image plaintext scan for 20 pass/graph names found none; the names are
XOR-8 name pages. The factory `FUN_141e6ba70` (flood pass 167,
`ranges/0x141e41550-0x141e6ec20.md`) decodes the 29-pass catalogue
`0x143A6C2E8..0x143A6C640` — `SkyModels`, `Outline`, `OutlineHQ`,
`Screen Particles`, `WireFrame`, `Opaque Particle`, `Opaque Ribbons`,
`Fog Density Particles`, `Unsorted Translucency`,
`After DOF Unsorted Translucency`, `Opaque Hair`, `Opaque Fur`, `Translucency`,
`Opaque Decals`, `Transparent Decals`, `Depth Prepass`, `Standard Opaque`,
`Fake Trans Opaque`, `Opaque Forward` (twice), `Water`, `Water Decal`,
`Background Opaque`, `After DOF Translucency`, `After DOF Transparent Decals`,
`Deferred Material Effects`, `Lens Flares`, `Toon Outlines` — and
`FUN_141e6b970` inserts the rows into the `0xf × 0x10` pass-type grid; the two
`Unknown`-named deferred queues come from `FUN_141e676b0`. The render-graph
master `FUN_141e5e6e0` (46,791 B) runs the frame chain: item build
`FUN_141d4f120`, cull/setup, the stereo master `FUN_141d50db0`, then the
per-pass family dispatches `FUN_141e6b0e0` across phases `1..0x14` (shadow,
depth, opaque, translucent, …), post, text (`FUN_141e6b200`) and UI
(`FUN_141e065a0`), with FNV-1a-32 hex-string pass markers. **Open:** which
passes run when and under what conditions inside those phases.

The only `GBuffer.*` strings (`0x143356708`..`0x143356860`) are **DLSS
parameters** read by `FUN_141ee6ea0` (D3D11) and `FUN_141ee73c0` (D3D12), not
a pass declaration; whether the client's own lighting is deferred is not read.
The per-frame frame master `FUN_141e6ec20` closes with the LOD-distance bucket
sort `FUN_141f708f0`; the tiled light cull `FUN_141e68240` builds per-tile
light lists through compute dispatches `FUN_141d90d60`.

| stage | address | what is read |
|---|---|---|
| scene prepare / buffer update | `FUN_141ef8140` | iterates the renderer's object lists, allocates/updates GPU buffers through the descriptor heap at `renderer+0x48348`, transitions the two batch resources and their three frame slots, and calls `FUN_141ef2260`, `FUN_141f0f230`, `FUN_141f022a0` |
| per-frame upload batch A | `renderer+0x1a0` | frame end emits one 0x28-byte record id `0x387`; `FUN_141f0edd0` uploads `count * 0x10` bytes from the item pointers |
| per-frame readback batch B | `renderer+0xc1d0` | same record; `FUN_141f0e5f0` reads back `count * 0x08` bytes into pending items |
| final composite / tonemap | `FUN_141df2280` | records a full-screen pass and writes a 0x30-byte constant block (`0x141c232f0`); read values include `2.2 / value`, `0.45454544` in the HDR path, 1.0 and 125.0. Field names open |
| blit to the back buffer | `FUN_141f97240` | chooses a path by target format (`param_2[8] == 0x72` is special), emits `0x141f93180`/`0x141f938a0` or `0x141f93370`/`0x141f93a90`, then `0x141f96a20` |
| present | `0x142630790` | above |

**Open:** the per-pass ordering and conditions, each pass's render-target and
depth policy, and the final composite's source filling pass. `0x141df2280` is
still the only stage whose operation is clear enough to name without the pass
catalogue, and its shader is not read.

This still blocks `FIT-CAM-03` (`docs/deviations.md`): the client's per-pass
depth policy is carried by the `0x08` records (flags `+0x20`, depth `+0x24`,
stencil `+0x28`), readable in principle from a record stream — but a stream
comes from a live client and no capture is possible. The pass names are known;
the per-pass depth policy is not.

### World draw submission

- **Visibility/culling: read for the main path.** `FUN_141e6e970` broadcasts
  materials with `FUN_141f6e770` visibility; `FUN_141e68240` (48,179 B) is the
  tiled/clustered light culler (6-plane AABB masks over the `+0x1a20`
  `0xc0`-stride light bounds, sphere/box/spot tests, compute dispatches
  `FUN_141d90d60`); the instance-cull-data tier (`Building Small/Medium/Large/
  Backdrop Inst Cull Data` `FUN_141f44650`, gather `FUN_141f44980`, BVH/packer
  `FUN_141f46020`, `0xc0`-stride SoA rows; flood pass 173) supplies per-instance
  cull data. The D3D11 rasterizer state exists; its cull-mode field mapping and
  the exact frustum test used per pass remain **open**.
- **Sorting/instancing: read.** Draw list `0xd0`-byte rows (`FUN_141e60a00`),
  introsort `FUN_141e62270` (`0xd0`-byte row swaps, explicit stack) and depth
  sort `FUN_141e63960` (`+0x17` float key). Per-instance cull rows are the
  `0xc0`-stride SoA records above. **Per-draw constant-buffer contents** and the
  pass → pass-object mapping remain **open**.
- **Indirect/multi-draw: vendor extension only.** AMD AGS
  `agsDriverExtensionsDX11_MultiDraw` and Intel INTC
  `_INTC_D3D11_MultiDrawInstancedIndirect*`; no core D3D11 indirect path.
- **Upper engine wrapper.** `teVidDevice_DX11` (0x9920-byte wrapper, flood pass
  163, `ranges/0x141dbeef0-0x141de50d0.md`) owns engine window/swap-chain
  lifecycle (`InitializeWindow`, `ResizeWindow`, `DestroyWindow`, present,
  device-lost) above `pm_dx11`/`pm_dxgi`; `teDrawContext_Prism` is the engine's
  command-list tier (flood pass 175,
  `ranges/0x141f97cf0-0x141fc3be0.md`). The engine frame master is
  `FUN_141e5e6e0` with the render master `FUN_141e6ec20`; `FUN_141e15590` is the
  render-thread frame master.

## Proof: what the harness can and cannot do

The differential harness (`dev/verify_harness`) runs a client function under
Unicorn with **plain memory buffers and at most four register arguments**
(`emu_oracle.py`, `RCX/RDX/R8/R9`). It has no COM, no D3D11 device, no DXGI swap
chain, no GPU, no allocator vtable and no TLS beyond the fixture's. A function
that enters `pm_dx11`, `pm_dx12`, `pm_dxgi` or a driver call cannot be driven at
all; neither can one that grows a segment through `FUN_141fa9010`.

Two proof classes therefore apply: **read** (the client's expression, address and
conclusion) and **synthetic** (a pure unit test driving the read expression with
hand-built state; for D4/D5 a synthetic record stream into the executor with a
recording sink). There is **no captured-state class and no image class.** D10 and
every pixel stage are **not provable**; no screenshot is a substitute.

The `d3d11_frame` example adds a third, narrower check: the same **synthetic**
record stream replayed on a real D3D11 device, with the render target read back
and seven pixels asserted. It shows the sink's D3D11 calls do what the handlers
say (a clear fills, a draw lands, a constant buffer reaches the shader, a scissor
rect clips, the depth test rejects) and nothing about the client's frame.

## Open

- **Per-pass ordering and conditions** inside the `FUN_141e5e6e0` phases
  `1..0x14`: the 29-pass catalogue is named (`FUN_141e6ba70`), but which pass
  runs when, which render target/depth policy each pass uses, and how the pass
  objects map to the `FUN_141e6b0e0` family dispatches are open. The engine-ring
  consumer and the pass writer that emits `0x0c`/`0x0d` are still the next
  anchors; there is **no** record-id → replay-opcode translation to find.
- **Material GUID → technique slot mapping** (the 29 passes, the twelve
  `0xe10000000000001..0x0d` default techniques and the per-pass material
  broadcast `FUN_141e6e970` are read; the join to material assets is open).
- **Model format byte → engine enum join** (`0x1434965d0` engine table vs the
  model's format byte; the converter is not in the image).
- **Per-draw constant-buffer contents** and update cadence across the nine
  named banks (Matrix, DataFlow, World Position, DDGI Assign Volume, Irradiance
  DDGI, Irradiance, Fake Trans, Forward Lighting, Environment State; built on
  triple-ring allocators, flood pass 164).
- **Per-pass depth policy** (gates `FIT-CAM-03`).
- The **outer caller of the frame slots** (who invokes 129, 130, 131 and 132, and
  in what order). `Step::ORDER` uses the vtable order and the read chains inside
  each function; the begin/wait adjacency is not proven by a call site.
- The **D3D11 fence/query wait** body (the pm fence's wait/`GetData` side).
- The **per-draw state flush** `FUN_142674980` (secondary vtable `0x143497b78`
  slot `+0x18`): the UAV group list/bitmask, the five-stage CB/SRV cache mapping
  and the `0x27`/`0x28` state-id use. Called from `0x25..0x28`, not `0x0c`/`0x0d`.
- The **`0x0c` alias-unbind inputs**: the replay's per-stage caches (`0x29a0`,
  `0x49d0`, `0x6a00`, `0x8a30`, `0xaa60`, CS SRV `0xca90`, CS UAV `0xeef0`) are
  modelled in `ow-render::state` and filled by the `0x10..0x1f` records; the
  `0x0e` pipeline-state object that supplies the re-queue masks and the `0x0f`
  render-state object that supplies the apply masks have no read creator, so
  their contents are an input to the replay, not derived.
- A swap-chain RTV bind call site at frame start.
- The **engine-ring consumer**: the function that walks the `0x352`/`0x387`
  records into GPU work, and the writer that stores an item into
  `renderer+0x1d0`/`+0xc200` and increments `+0x1c0`/`+0xc1f0`.
- The **7 open replay opcodes** (`0x21`, `0x24`, `0x2d`, `0x3c..0x3f`; the cache
  method `0x27`/`0x28` reach is an `OpenCall`), each named with its read gap in
  `crates/ow-render::replay`, and the pm-internal calls logged as `OpenCall`
  (the `0x0f` blend call, the `0x22`/`0x23` dirty-cache note, the `0x02` staging
  texture create, a failed `Sync`). No read record stream exists, so D3's
  `CommandReplay` step replays caller-supplied streams only.
- The **producers of the two mask blocks**: the `0x0e` SRV re-queue masks
  (`X+0x28..+0x80`) and the `0x0f` constant-buffer apply masks (`S+0x60..+0xb8`,
  zeroed by `CreateRenderPipeline`). The replay reads both; nothing read in the
  image writes a non-zero mask.
- The `0x387` record is read as a batch submission (`base`, frame slot, count),
  not a draw, descriptor update or constant upload; the item meanings are open.
- The exact per-pass frustum/occlusion test (visibility, sorting and instancing are read: draw
  list `0xd0` rows, sorts `FUN_141e62270`/`FUN_141e63960`, visibility
  `FUN_141e6e970`/`FUN_141f6e770`, light cull `FUN_141e68240`, instance-cull
  data `FUN_141f44650`).
- The material → shader-group → code GUID/tier selection and the root
  signature/PSO key (both backends).
- The D3D11 input-layout element producer (the model/material join).
- The adapter preference sort (`FUN_14262ba20`) and the engine backend kind
  byte's producer.
- The two runtime-config device flags (debug, allow-layer-altering), the
  single-thread flag's producer and the `SetMaximumFrameLatency` value.
- The sync-interval boolean's producer and shipped default.
- The swap chain's second format path `FUN_142636500` (HDR?) and the exact
  swap-effect/fullscreen conditions. A format byte `>= 64` reads past the table;
  no shipped path produces one, so `ow-render`'s `view_format` returns `None`
  there instead of mapping adjacent memory.
- The `UpdateSwapChain` fullscreen/target-mode branch; the windowed path is
  implemented.
- The GPU marker phase names (ids 1..8 are read; names absent).
- The renderer's own shaders: bytecode out of scope; the code asset's DXBC/DXIL
  header was not read.

## Verification

```text
python dev/verify_harness/cli.py list
python dev/verify_harness/cli.py fn/RenderCommandAppend    # when R0 exists
cargo test -p ow-render --lib
cargo run -p ow-render --example d3d11_smoke
cargo run -p ow-render --example d3d11_frame -- --screenshot frame.bmp
cargo xtask verify
cargo test --release -p ow-scene --test practice_launch -- --nocapture
```

The smoke path prints the adapter, feature level, flag word, the swap-chain
descriptor, the D2 view descriptors and one `renderer: D3:` line per frame step;
it presents two frames, resizes and presents again. `cargo test -p ow-render`
also runs the D4/D5 synthetic record-stream tests, the batch layout/transfer
tests, the state-model tests, the creator tests and the ten record round trips;
the viewer's behaviour is the last three commands.

`d3d11_frame` is the D3D11 sink's visual check. It creates every object through
the pm creators (`crates/ow-render::device`: buffers with their CPU shadow,
shaders from `D3DCompile`d synthetic HLSL wrapped in the code-object header, a
render pipeline with its input layout and three states, an `R8G8B8A8_UNORM`
render target and a `D24_UNORM_S8_UINT` depth target), writes the frame with the
record writers (`0x0e`, `0x0f`, `0x0c` with a clear row and a depth block, the
`0x10` constant-buffer bind, `0x22`, `0x23`, `0x29`, `0x2a`, three `0x26`, `0x0d`,
end), replays it through `frame::run_frame`, copies the render target into a
staging texture and asserts seven pixels. The readback is a harness step, not a
client call. `OW_DIAG` also drives the same objects through the raw context API.

It was run under Wine 10 on Mesa's llvmpipe (Xvfb) with these results: 14
records replayed, 14 executed, 0 open, 0 missing; the two `DirtyCacheNote` open
calls of `0x22`/`0x23` logged; all seven pixels as expected. Two findings from
that run, both reproduced with the raw API on the same objects: Wine's
`xxSetConstantBuffers1` with a `(first 0, num n)` range draws nothing, so the
example runs the plain `xxSetConstantBuffers` path (`OW_TRACKED_CB` selects the
ranged one, which the client selects through `([device+0x390] >> 0x1d) & 1`, a
capability whose producer is open); and the engine format and comparison bytes
must be read from the tables, never assumed (`0x17` is `R32_UINT`, `0x1f` is
`R8G8B8A8_UNORM`, `0x85` is `D24_UNORM_S8_UINT`, comparison index 1 is
`D3D11_COMPARISON_LESS`).

## Addresses from the older derivation

`0x142666980` (a frame/batch helper inside the shared engine layer) and the
frame-flush entry above are kept here; the surrounding walkthrough is in
`git log -p -- docs/formats/renderer.md`.
