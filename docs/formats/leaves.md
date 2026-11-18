# Verified leaves: node records, trees, arenas and values

The small `ow_sim` leaves that the camera and the Domino graph both call. They
were documented inside [`camera.md`](camera.md); this page keeps them, because
they are not camera behaviour. Every one is a differential unit: the client's
bytes against `ow_sim`, and the code carries the read expression.

Evidence class: **verified** unless a row says otherwise. The unit's JSON
(`dev/verify_harness/units/fn-*.json`) carries the case count, coverage and
declared gaps; `python dev/verify_harness/cli.py list` prints the ledger.

| leaf | address | port / unit | what it does |
|---|---|---|---|
| chain scale | `0x141ffe590` | `fn/CameraChainScale`, `ow_sim::chain::chain_scale` | a camera node's scale at `+0x270`, composed down the parent link at `+0x298` |
| Domino bit leaves | `0x141b621a0`, `0x141c5eb70` | `ow_sim::bits` | the mask/layer-count pair the same subsystem calls |
| quaternion product | `0x140b90350` | `fn/QuatMul` | no callees, 39 callers; `(out, q, p)` in `rcx`/`rdx`/`r8` |
| node walks | `0x140eb05b0`, `0x1405c2ea0`, `0x14203e290`, `0x141c69090` | `fn/ScaleAccumulate`, `fn/ScaleProduct`, `fn/NodeGate`, `fn/LayerMaskFold` | four small recursive leaves sharing the `+0x298` parent link and the `+0x230` flags |
| tree walks | `0x141c2ff20`, `0x141c2ff80`, `0x141c23430` | `fn/TreeReset`, `fn/TreeStamp`, `fn/ZeroFill` | hierarchy stamps and the two-step zero fill (`ow_sim::hierarchy`, `ow_sim::mem`) |
| record arena | `0x141946ac0`, `0x141946b40`, `0x141946bc0`, `0x141946c40` | `fn/ArenaAppendKind1`, `ow_sim::arena` | one body, four constants: append one record to a fixed arena |
| variant-node accessors | `0x14193e940`, `0x14193ef80` | `fn/NodeAsF32`, `fn/NodeAsI32`, `ow_sim::value` | read the kind at `+0x0c` and answer a value |
| bounded copy | `0x141bb83c0` | `ow_sim::mem::bounded_copy` | a `strncpy`-shaped leaf with the client's own terminator rule |
| sibling-chain walks | `0x142005ec0`, `0x141ffa420` | `fn/SetDepth`, `fn/IsDescendant` | `+0x2a8` is the first child, `+0x2a0` the child's next sibling |
| component scale, kind-selected quad | `0x1420b3520`, `0x141ceade0` | `fn/ComponentScale`, `fn/KindVec4` | two leaves on the same node-record link the chain walk uses |
| record initialiser | `0x1408021a0` | `fn/ResetRecord`, `ow_sim::camera::reset_record` | initialises the `0x140`-byte record the leaves above read |
| byte fill, all-ones bit arrays | `0x141c233c0`, `0x141b46f70` | `fn/ByteFill`, `fn/FillBitArrays` | the record's write side |

The derivations, instruction by instruction, are in the history of
`docs/formats/camera.md` (`git log -p -- docs/formats/camera.md`).
