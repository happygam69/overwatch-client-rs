# The D3D12 beta path (archived 2026-11-21)

The D3D12 backend was the beta path; the operator's 2026-10-31 decision made
D3D11 the 1:1 renderer target, so this plan and its device/pipeline notes were
retired from `formats/renderer.md`. The container formats it describes are in
`formats/shaders.md` and `formats/model.md`. Frozen at 2026-11-21.

---

## The beta path: D3D12

This section is the previous read, kept because the client can still select
the D3D12 backend, but it is **not** the 1:1 target. The shared `pm_dxgi` swap
chain, frame loop and command-record substrate above apply unchanged.

### D3D12 device creation

| step | function | evidence |
|---|---|---|
| D3D12 instance create | `pm_dx12::Instance::CreateDevice` `0x14267b5b0` | read: logs `pm_dx12::Instance::CreateDevice` (`0x1434989c0`) and `D3D12CreateDevice Failed` |
| D3D12 device create | the d3d12 module object's create entry, called from `0x14267b5b0` | read: `0x14267b5b0` calls the module vtable at slot `+0x78` slot 1, passing the adapter (`param_1+0x38`), flags `0xb000` (or the instance's override at `+0x118`) and the requested parameters |
| device init | `pm_dx12::Device::Init` `0x142654160` | read: logs `pm_dx12::Device::Init` (`0x143492c70`) |
| resources | `pm_dx12::Device::CreateResources` `0x142648fb0` | read: logs `pm_dx12::Device::CreateResources` (`0x143492cd0`) |

The D3D12 instance vtable is `0x1434904a8`: Init slot 1 =
`pm_dx12::Instance::Init` `0x14267b8b0`, slot 3 = `0x142645380`. The D3D12
device `Init` (`0x142654160`) calls `0x14267b5b0`, `0x142648fb0`,
`0x142645b80`, `0x142654a60`, `0x14265b5e0`, plus the lock init `0x142694c30`.
The device-list rebuild is `FUN_142637e20` (log `0x14348f2d0`).

The descriptor heaps are named by the client's own strings → `RTV Heap`
(`0x143492bf0`), `DSV Heap` (`0x143492c00`), `CPU Sampler Heap`
(`0x143492c10`), `CPU General Heap` (`0x143492c28`), `GPU Sampler`/`GPU
General` (`0x143492d08`/`0x143492d28`); the heap path that names them is
`FUN_14263c610` (string xrefs `0x14263c9be`/`0x14263cae7`), reached from the
device init side. `CreateResources` (`0x142648fb0`) creates the command
signatures `DrawIndirect` (`0x143492d58`), `DrawIndexedIndirect`
(`0x143492d90`) and `DispatchIndirect` (`0x143492da8`).

The neutral buffer/RTV/DSV creation is the pm RHI:

- `pm_dx12::Device::CreateBuffer` `0x1426434d0` reads a neutral buffer
  descriptor (`param_3`): byte `+0` is the resource kind, `+4` flags, `+0xc`
  size, `+0x10` usage. It maps the kind through `0x14348f958`, builds a
  `D3D12_RESOURCE_DESC`-style record and calls `CreateCommittedResource`
  (`CreateCommittedResource Failed` is its error string). It is the resource
  allocation layer, not an input-assembler layout.
- `pm_dx12::Device::CreateRenderTargetView` is identified by its log string
  `0x143493118`; its body is in the unanalysed gap between `FUN_142648780` and
  `FUN_142648fb0` (Ghidra has no function entry there; the log xrefs are
  `0x142648c5f`, `0x142648e74`, `0x142648eda`).
- `pm_dx12::Device::CreateSwapChainResources` (log `0x143493340`, log site
  `0x14264b45c`, in the unanalysed gap before `FUN_14264b4e0`) and
  `pm_dx12::Device::CreateSwapChainTexture` (`0x14265c540`, log
  `0x143494260`) are the swap-chain resource side.

### D3D12 pipeline and shader selection

| operation | address | notes |
|---|---|---|
| `pm_dx12::Device::CreateShader` | `0x14264a940` | log `0x143493288`; accepts a shader descriptor whose version dword must be `3`, otherwise logs `Invalid Shader Version: %u` (`0x143493268`); reads the descriptor's code list at `+8` and builds the D3D12 shader object |
| `CreateGraphicsPipelineState` | `0x14265bed0` | log `0x143494160`; called by the device's pipeline create `0x142648700` |
| pipeline library | `0x14265c720` | logs `StoreGraphicsPipelineInLibrary` (`0x143494110`), `CreatePipelineLibrary` (`0x143493fa8`) |
| root signature | log site `0x14264a1e6` | log `pm_dx12::Device::CreateRootSignature` (`0x143493198`); Ghidra has no function entry there |
| sampler | log site `0x14264a8d7` | log `pm_dx12::Device::CreateSampler` (`0x143493248`); Ghidra has no function entry there |

The asset side is read in [`shaders.md`](../formats/shaders.md): a material names a group
(`0x085`) and a source (`0x088`), and a group holds N code GUIDs (`0x087`) and N
source GUIDs (`0x040`) in parallel arrays. **Open:** which array index (tier),
which code GUID and which root signature a material picks; the function that
consumes the group is not read. **Negative:** there is no `d3dcompiler` import
or string, and no runtime HLSL compile path. The image carries the string
`Microsoft (R) HLSL Shader Compiler 9.29.952.3111` at `0x143341e08`,
`0x1433420c8` and `0x143355652`; that is an HLSL/DXBC-era marker, but the code
asset's own bytecode header was not read in this pass. Shader bytecode
semantics remain out of scope.

### D3D12 vertex and index layout

- `pm_dx12::Device::CreateBuffer` (`0x1426434d0`) produces a committed
  resource from a neutral descriptor. It does not contain a vertex-element
  list.
- The client's input layout belongs to the pipeline state, and the
  shader-instance asset (`0x086`) is documented as the container that carries
  it
  ([`shaders.md`](../formats/shaders.md)). The IA element list is therefore **open**.
- The model's file-side vertex elements are read by `ow-tank`
  (`crates/ow-tank/src/model.rs`): semantic byte, index, format byte, offset,
  stream and stride. That is our parser's reading of the file. The client's
  semantic table is not read; our
  `Vertex` layout (`ow-scene`: position, normal, one UV, four joints, four
  weights) is viewer-only.
- `MRNM`'s descriptors and the runtime block it builds are read and verified
  (`formats/model.md`, `fn/MrnmFixup`/`fn/MrnmRuntimeSize`/`fn/MrnmHandler`),
  but the client's consumer of the element array -- the function that turns
  semantic/index/format bytes into an input layout -- is still **open**.

### D3D12 staged plan (beta, not the target)

The previous R0-R11 plan is retained for the beta backend. R0 is shared
substrate; R1-R11 are the D3D12 path and are not the 1:1 target now. The
"capture" and "image" oracles named in the R rows are **unavailable** under
the same anti-cheat blocker as D3D11; they are retained as the beta map, not
as a proof plan. R11 is not provable.

| id | stage | first client function to read | what it produces | proof | oracle |
|---|---|---|---|---|---|
| R0 | command-record append | `FUN_141fa7b70` `0x141fa7b70`; `FUN_141f9fe30` `0x141f9fe30` | record id bytes and cursor advance | synthetic state: one-segment encoder, fixed capacity; bytes and offset compared | **available now**, fixed-capacity domain only; growth/commit edges need an allocator stub |
| R1 | view/swap-chain request defaults | `FUN_141ef6960` `0x141ef6960` | width/height source, format index `0x1f`, buffer count 3, present-object fields, target descriptor | value test against the read constants; descriptor needs a capture | value test now; captured state for the descriptor |
| R2 | swap-chain descriptor | `pm_dxgi::Instance::InitSwapChain` `0x14262f9d0` | `DXGI_SWAP_CHAIN_DESC1` fields, flags `0x40`/`0x800`, swap effect `0`/`4`, buffer count | captured state (hook `CreateSwapChainForHwnd`) | API capture; Unicorn cannot (COM) |
| R3 | device and queues | `pm_dx12::Instance::CreateDevice` `0x14267b5b0`; `pm_dx12::Device::Init` `0x142654160` | adapter, flags `0xb000`, requested parameters, queue/heap counts | captured state (`D3D12CreateDevice` args, heap descs) | API capture |
| R4 | frame loop order | `FUN_141ef0600` `0x141ef0600`; `FUN_141ef0800` `0x141ef0800` | fence wait, update, submit, present order; marker ids 1..8 | trace comparison (API call order) | API capture |
| R5 | command-list submission | `FUN_141f0caa0` `0x141f0caa0` | per-view list array, resource transitions, submit/wait | captured state (`ExecuteCommandLists` order, fences) | API capture |
| R6 | pass list and render targets | `FUN_141ef8140` `0x141ef8140` plus the per-pass recorder (**open**) | pass order, RT sets, clears, viewport | captured RT-bind trace; image | API capture + image |
| R7 | world draw list | writer of `renderer+0x1a0`/`+0xc1d0` and the engine-ring consumer (**open**); `0x387` is read as batch A/B, not a draw list | visibility, batches, sort keys, draw args, instancing | synthetic if the list is pure; captured argument buffers | API capture |
| R8 | per-object constants | the constant writer inside prepare/the pass recorder (**open**) | constant-buffer layout and values | captured CB contents compared bit-exact | API capture |
| R9 | pipeline and shader tier | `pm_dx12::Device::CreateGraphicsPipelineState` `0x14265bed0` plus the engine cache caller (**open**) | code GUID, tier index, root signature, PSO key | asset join (install) + captured PSO descriptor | install + API capture |
| R10 | vertex/index layout | the model render-mesh loader (**open**; `MRNM`'s descriptors and runtime block are verified in `formats/model.md`, and its element record is read from `FUN_14210c450` — the file-format-to-engine-format join is not) | IA elements, strides, index format, submeshes | install parse + captured IA state | install + API capture |
| R11 | full-frame image | the whole chain | pixels | **not provable** (anti-cheat) | no image oracle |

**Dependency:** R0 -> R1/R2 -> R3 -> R4/R5 -> R6 -> R7/R8 -> R9/R10 -> R11 (D3D12
beta only). The capture/image oracles in the R rows are unavailable (anti-cheat).

