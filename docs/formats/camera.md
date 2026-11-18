# Camera

The camera is three separable things: a **config-var surface**, a
**first-person camera path**, and a **world/third-person path**. The surfaces
and the projection are read; the per-frame look/interpolation consumer is not.

## Current state

- **Config surface: read.** Every name record and registration stub is
  located; the resolvable static defaults are read.
- **Projection: read.** World near/far, the FP pair, the horizontal→vertical
  FOV conversion and the matrix builders.
- **First-person path: read.** The FP camera constructor, the pose update and
  the animation evaluation.
- **Open:** the per-frame look consumer, the type-`0x35` component consumer,
  the 3P consumer and the shake math.

## Config surface

The registry is a one-shot stub per variable: decode the name record in place,
register the static object, set a guard byte. The camera blocks:

| group | registration |
|---|---|
| camera / 3P animation | per-variable registration stubs; the former group label was not a function entry (**open**) |
| first-person overrides | `RegisterFirstPersonSettings` (`0x1406796c0`) |
| FP clip planes | `RegisterFirstPersonClipPlanes` (`0x14096c290`) |
| world near/far | `RegisterDefaultNearZ` (`0x1404c2980`), `RegisterDefaultFarZ` (`0x1404c2890`) |
| world FOV | `RegisterHorizontalFov` (`0x1404bd630`) |
| input | `RegisterInputSettings` (`0x14060ada0`) |

The camera/3P group's registration body is **open**: the old
`RegisterCameraConfigVariables` row at `0x140599740` was an offcut inside
`FUN_140599730`, not a function entry, so it was removed. The defaults below
are still read from the config table; the per-variable stubs that write them are
not yet anchored.

Read defaults:

| variable | default |
|---|---|
| `camera.lookInterpolationSpeedInverse` | `0.1` |
| `camera.offsetInterpolationSpeedInverse` | `0.1` |
| `camera.moveSpeed` | `0.1` |
| `camera.lookSpeed` | `1.0` |
| `camera.rollSpeed` | `1.0` |
| `camera.positionInterpolationSpeedInverse` | `0.0` |
| `camera.fovInterpolationSpeedInverse` | `0.0` |
| `DefaultNearZ` / `DefaultFarZ` | `0.1` / `16384.0` |
| `camera.FirstPersonNearZ` / `FarZ` | `0.01` / `1638.4` |
| `HorizontalFOV` | `103.0` |
| `camera.FirstPersonAnimationWeight` | `1.0` |
| `camera.FirstPersonAnimationRollWeight` | `1.0` |
| `camera.ShowFirstPersonAnimationOffset` | `0` |

The FP pair is exactly one tenth of the world pair. The `firstPerson.Offset*`
and `WeaponviewOffset*` defaults are `0`. A default not listed here is not
re-read in the current image and is treated as open.

## Projection

`GetDefaultNearZ` (`0x141b4cbc0`) and `GetDefaultFarZ` (`0x141b4cba0`) fall
back to `0.1`/`16384.0` when the settings var is disabled.

`HorizontalFOV` is a settings variable, not a `camera.*` one. `GetHorizontalFov`
(`0x141b30fc0`) reads `103.0`; the FP conversion applies:

1. `103 * 0.00872665` (half of deg2rad) → `0.8988` rad;
2. `tan` → `1.257`;
3. × `9/16` → `0.7071`;
4. `atan` → `0.6155` rad; ×2 → **`1.231` rad = `70.53°`**.

So the FP vertical FOV is the same as the world's 103° horizontal at 16:9.
The component's `70.0°` is the rounded fallback; the per-hero `50` scalar is
not the FOV.

Projection builders:

| function | address | role |
|---|---|---|
| `BuildPerspectiveMatrix` | `0x142075a70` | row-major, left-handed, depth 0..1 |
| `SetPerspectiveProjection` | `0x142075630` | projection from the view rect and half-FOVs |
| `BuildViewMatricesFromCameraDescriptor` | `0x14206afe0` | descriptor → camera-to-world and world-to-view |
| `OrthonormalizeCameraBasis` | `0x142069c60` | basis normalisation (verified by the harness) |
| `ValidateAndNormalizeCameraDescriptor` | `0x142069a20` | orthogonality check and FOV clamp `[0.05, 3.0]` |
| `SetVerticalFovFull` | `0x14206b4a0` | full vertical FOV → half angle, rebuild |
| `RebuildProjection` | `0x14206a4a0` | rebuild the projection |

The view's x row and the projection's negative x scale cancel; the image is
right-positive.

### The camera descriptor (16 floats)

`BuildViewMatricesFromCameraDescriptor` (`0x14206afe0`) reads and
`ValidateAndNormalizeCameraDescriptor` (`0x142069a20`) normalises one struct.
Every field is now pinned:

| offset | field | rule |
|---|---|---|
| `+0x00` | position | x,y,z,w; w forced to 0 if not finite |
| `+0x10` | basis A | one axis row; normalised, orthonormalised against basis B |
| `+0x20` | basis B | the other axis row; same |
| `+0x30` | offset | **a forward push along basis A**: the build uses `position - offset * basisA`, so 0 leaves the position untouched |
| `+0x34` | half-FOV 1 | clamped to `[0.025, 1.5]` rad, stored at camera `+0x220` |
| `+0x38` | half-FOV 2 | clamped to `[0.025, 1.5]` rad, stored at camera `+0x224` |

`ValidateAndNormalizeCameraDescriptor` skips the normalise pass when both rows
are already unit length to within `0.008` and orthogonal to within `0.004`;
otherwise it runs one Newton step of `rsqrt` per row and then
`OrthonormalizeCameraBasis`. It clamps the full FOV (`+0x38`) to
`[0.05, 3.0]` rad and finally drops the position to zero if it is not finite
or `FUN_141c61c20` rejects it. The half-angle floor of `0.025` rad is the same
bound as the `0.05` full-FOV clamp - the two agree because the build halves.

## First-person camera

| function | address | role |
|---|---|---|
| `ConstructFirstPersonCamera` | `0x140997640` | FP camera: vtable, animation/view-model refs, default FOV |
| `ApplyFirstPersonCamera` | `0x14096c5b0` | applies the pose to the world camera |
| `UpdateFirstPersonCameraPose` | `0x140997b90` | builds the pose from the FP animation basis/position and FOV |
| `BuildFirstPersonCameraVariant` | `0x140997c90` | constructs the variant |
| `EvaluateFirstPersonCameraAnimation` | `0x14096cb30` | evaluates the FP camera animation |
| `IsFirstPersonCameraActive` | `0x140997940` | active test |
| `DispatchFpCameraSlotTime` | `0x14096eab0` | `round(t*1000)` → six-slot event dispatch |

`UpdateFirstPersonCameraPose` takes position `anim+0x1350`, forward `+0x1310`,
up `+0x1320` and the 70.53° FOV. The pose is the animated FP entity's pose,
not a fixed eye offset. The view-model component's offset/scalars are applied
by a separate system that is still open.

### What the FP camera actually is (read 2026-11-21)

The pose is **the first-person animation node's own world basis and position,
with no offset**. `UpdateFirstPersonCameraPose` (`0x140997b90`) is 56 bytes and
fully readable; it is the whole story:

```text
entity = resolve(owner + 0x260)                 ; the FP animation node
if entity == 0: return
owner[0x44] = clamp(owner[0x280], 0.05, 3.0)    ; the full FOV, radians
owner[0x284] = setting_a(0)
owner[0x48]  = setting_b(resolve(owner + 0x260), setting_c(0))
if owner[0x260] == 0 or predicate(entity) == 0:
    basisA = entity[0x1310..0x1320)             ; four floats, verbatim
    basisB = entity[0x1320..0x1330)             ; four floats, verbatim
else:
    derive_basis(entity, &basisA, &basisB)      ; 0x1407871b0, obfuscated - open
position = entity[0x1350..0x1360)               ; four floats, verbatim
owner[0x40] = 0                                  ; the descriptor offset
ValidateAndNormalizeCameraDescriptor(owner + 0x10)
```

So the three things `docs/deviations.md` called unread are read, and two of
them were the wrong shape:

- There is **no eye-height constant**. The camera's height is the node's own
  `+0x1350` Y, i.e. whatever the FP animation put there (`FIT-CAM-05`).
- There is **no per-bone pitch distribution in the camera**. The camera copies
  the node's basis verbatim and the descriptor offset is 0, so any pitch split
  is inside the FP clip (`FIT-CAM-06`).
- The FP camera is a **separate camera** from the world one, not the world
  camera with a fitted nudge (`FIT-ANI-02`).

`ApplyFirstPersonCamera` (`0x14096c5b0`) applies it per frame. Its body is
mostly VM-obfuscated, but the tail is clean and complete, and it agrees:

1. Early out: if `owner[0x2ab4] >= frame_counter(_DAT_1441407d8)` the pose was
   already applied this frame; return 1. A false `param_3` returns 0.
2. `EvaluateFirstPersonCameraAnimation` (`0x14096cb30`) runs first.
3. **View matrix**: the entry selected for the frame's camera index is resolved
   through `0x14054cd50`, and its own 4x4 at `+0x10..+0x4c` is copied into a
   camera transform and pushed through the camera's vtable slot `+0x8`. The FP
   camera therefore *is* that node - the viewer's equivalent node is
   [`Scene::view_model_matrix`].
4. **FOV**: `f = deg2rad(base)`, then
   `f = f + (2 * node[0xd8] - f) * anim[0x68]`, then `SetVerticalFovFull(f)`.
   The base is the world vertical FOV, so at weight 0 the FP FOV is the world
   FOV. `node[0xd8]` is a half-angle in radians. The identity of the weight at
   `anim+0x68` as `camera.FirstPersonAnimationWeight` is a **candidate** - it is
   the only weight read on this path, but the config var is not traced to it.
5. **Near/far**: `SetCameraPlaneValue(entry, 1, camera.FirstPersonNearZ)` and
   `(entry, 2, camera.FirstPersonFarZ)`; each rebuilds the projection only when
   the value changed. Those are the read `0.01`/`1638.4` m.
6. On a changed pose the owner notifies `(*owner)(0x31)` through the vtable -
   the same `0x31` notification `EvaluateFirstPersonCameraAnimation` sends.

`IsFirstPersonCameraActive` (`0x140997940`) is two tests: the owner must have a
non-null `+0x260`, and `FUN_14054abf0()` must report `+0x100 == 0.0`.

Still open on this path, and not guessed: `derive_basis` (`0x1407871b0`, the
branch that rebuilds the basis instead of copying it) and its predicate
`0x1407886d0`, both opaque in the linear listing; and the writer of the node's
`+0x1310`/`+0x1320`/`+0x1350`, which the FP clip owns.

## Input

| function | address | role |
|---|---|---|
| `InputPollMouseAndGamepad` | `0x140609100` | raw look counts, timestamp, mouse scale |
| `ComputeMouseLookDelta` | `0x14079a450` | scale counts; `yaw = -s*dx`, `pitch = ±s*dy` |
| `ComputeAimAssistedLookDelta` | `0x14079b900` | same plus the view-target aim delta |
| `EvaluateForceInputMode` | `0x14060a570` | `ForceInputMode` override |
| `ApplyInputSettingsToState` | `0x14079ff00` | applies the input settings |

The look-delta producer scales by `[input+0x2238] * K`. `K` is in `.rdata` at
RVA `0x2fac4b0`, `0x3C3CBADB` = **`0.011519` rad/count**. The remaining input
scale and the per-frame handoff to the camera are open.

The camera component stores pitch limits of **-89/+89 deg** at `+0x94`/`+0x98`
(`ConstructCameraComponent`, `0x1420a3340`). The integrator that consumes them
is not located, so the clamp is not applied as client behaviour.

## Camera modes and third person

| function | address | role |
|---|---|---|
| `UpdateCameraSystem` | `0x14203c4e0` | the camera system update |
| `SetCameraMode` / `SelectCameraMode` | `0x1420a50d0` / `0x1420a5410` | mode selection |
| `SetCameraView` | `0x1420a52a0` | view selection |
| `BuildThirdPersonCameraPose` | `0x14206e400` | 3P pose |
| `TraceThirdPersonCamera` | `0x14206e1a0` | 3P collision trace |
| `SolveThirdPersonCameraCollision` | `0x1420b0f40` | 3P collision response |
| `BuildLocalHitEffectEntry` | `0x1409e1b50` | local hit-effect surface |
| `UpdateLocalHitEffectEnable` | `0x1409e20c0` | hit-effect enable |

The 3P consumer, the shake math and the first/third/spectator mode logic are
open. `CameraShake` in the string table is an animation/effect name, not a
component class.

## Open

1. **Per-frame look/interpolation.** Which function reads the five inverse
   speeds and four rates and applies them to the camera?
2. **Type-`0x35` first-person component.** `FpViewmodelConsumer`
   (`0x140d2f060`) and `FpViewmodelBind` (`0x140d2faa0`) store the view-model
   refs but do not read `m_position` or the four scalars.
3. **Node pose writer.** The FP camera reads the node's `+0x1310`/`+0x1320`
   basis and `+0x1350` position verbatim; whatever writes them is the FP clip,
   and it is unread. The spring on `+0x1350` toward `+0x1370` has a read
   coefficient set; its target writer is open.
4. **3P and shake.** Read the consumers before implementing them.

The viewer no longer carries a fitted FP camera offset: `--fp-cam-drop`,
`--fp-cam-back` and `--fp-fov` never existed as flags, and the dead fields
behind them are gone. What the viewer still does instead of the client is the
one thing `FIT-ANI-02` now says - the FP pass reuses the world camera because
the FP clip is unread.

## The chain scale (`0x141ffe590`) — read and verified

A camera node carries a scale at `+0x270`, a link to its parent at `+0x298`, and
flags at `+0x230`. The body is four instructions of logic:

```text
float chain_scale(node):
    if node[0x298] == 0:                   return node[0x270]
    if node[0x230] & 0x400000000 != 0:     return node[0x270]
    return chain_scale(node[0x298]) * node[0x270]
```

The **order** is the whole function: the link is tested before the flags, so a
node with no link never reads its flags; and the stop bit ends the walk *at*
that node while still including its own scale, so the ancestors above the flag
are never visited. The multiply is `child * own`, recursively.

It takes **one** argument (`rcx` = the node), which is why the unit's second
argument is a guest base in `rdx`: the body never reads `rdx`, and the probe uses
it to translate the client's absolute parent pointers into offsets. That is the
same translation the emulator performs, one step earlier.

Unit: `fn/CameraChainScale` (`ow_sim::chain::chain_scale`) — 184 differential
cases, 100% branch coverage, mutants killed. Six chains in the snapshot: one
node, a product of three, the stop bit on the middle and on the root, a zero
scale, and a chain of eight.

Open: what the scale multiplies and what the `0x400000000` bit means to the
camera are not read.

## The Domino bit leaves: `0x141b621a0` and `0x141c5eb70`

Two leaves the same subsystem calls, both tagged `camera,domino` and both with
no callees at all: one scans a bit array, one folds three masks into counts.

- **`0x141b621a0` — the bit-array scan** (201 bytes, verified as
  `fn/BitScan` -> `ow_sim::bits::find_first_bit`).
  - **Shape:** `(object, want_set)`. The object is 16 bytes: a `u64` pointer to
    the `u32` word array at `+0x00`, the number of valid bits at `+0x08` and an
    enabled flag at `+0x0c`. The flag is read as `dl`, so any non-zero low byte
    scans.
  - **The expression:** a disabled object answers `-1`; otherwise `count` bits
    are scanned word by word as `mask ^ word` with `mask = 0` for the first set
    bit and `~0` for the first clear one, so the same scan serves both; the
    loop covers `((count + 0x1f) >> 5) - 1` words and the last word is masked to
    `~0 >> (0x1f - ((count - 1) & 0x1f))`.
  - **Two quirks.** A `count` of zero makes that word count `-1`, so the loop is
    skipped and the whole of `array[0]` is still read (it answers a bit index
    when the word has one, and `-1` when it does not). And `bsf` answers `0..31`
    only, so both `cmp ..., -1` tests in the body are dead - the unit declares
    the two unreachable edges rather than pretending to cover them.
  - 240 iterations, 264 cases, 100% branch coverage with those two edges
    declared dead, 12/12 mutants.
- **`0x141c5eb70` — three masks as cumulative layer counts** (265 bytes,
  verified as `fn/MaskLayerCounts` -> `ow_sim::bits::mask_layer_counts`).
  - **Shape:** `(record)`, no return value. It reads `u64` masks at `+0x110`,
    `+0x118` and `+0x120`, clears the byte at `+0x130` and writes `+0x131`,
    `+0x132`, `+0x133`.
  - **The expression:** each mask is folded by the SWAR popcount the body
    inlines three times (`x - ((x>>1) & 0x5555…)`, `(x & 0x3333…) +
    ((x>>2) & 0x3333…)`, `(x + (x>>4)) & 0x0f0f…`, `(x * 0x0101…) >> 56`), and
    the counts are **cumulative**, added in 8-bit registers: `+0x131 = c0`,
    `+0x132 = c1 + c0` (`add r8b, dl`), `+0x133 = c2 + [+0x132]`
    (`add cl, r8b`). Three popcounts cannot exceed 192, so the 8-bit wrap is
    unreachable; the widths are kept anyway.
  - The port keeps the SWAR fold instead of `u64::count_ones` (same answer on
    every input) because the fold is where the constants are; the unit's
    mutation stage edits `popcount_swar` and kills 10/10 there.
  - 200 iterations, 264 cases over a 0x140-byte record filled with `0xaa` (so an
    over-wide or mis-placed write shows in the sentinel too), 10/10 mutants.
  - **Open:** what the three masks and counts mean to the record's owner. The
    two callers build adjacent structures (`0x141c5da20` and the 677-byte
    `0x141c5ec80`, which the linear listing cannot read - `opaque`); the counts
    are the whole claim.

## The quaternion product (`0x140b90350`) — read and verified

A leaf with no callees and 39 callers: `(out, q, p)` in `rcx`/`rdx`/`r8`, four
floats each, `w` in lane 3. It writes `q ⊗ p` through `out` and returns `out`
in `rax` (`mov rax, rcx` at `0x140b90358`, never overwritten).

- **The expression, from the body** (`0x140b90350..0x140b90408`):

  ```text
  cross = d2(p)*c9(q) - c9(p)*d2(q)      ; shufps 0xc9 = [1,2,0,3], 0xd2 = [2,0,1,3]
  pair  = q3*p + p3*q                     ; mulps on the q3 broadcast, addps the p3 one
  v     = cross + pair                    ; addps
  dot   = (p0*q0 + p1*q1) + p2*q2         ; shufps 0/0x55/0xaa broadcasts, in that order
  w     = p3*q3 - dot                     ; subps
  out   = [v0, v1, v2, w]                 ; andnps keeps v[0..2], andps keeps w, orps joins
  ```

- **The operand order is `q ⊗ p`, not `p ⊗ q`**: the subtraction is
  `d2(p)*c9(q) - c9(p)*d2(q)`, which is `q × p` - the negation of the usual
  `p × q`. A transcription with the terms the other way round produces
  `p ⊗ q`, which differs in the sign of one vector lane; the unit test
  `the_order_of_the_two_sides_matters` pins exactly that lane.
- **One image value, used twice**: the mask at `0x143a1a9f0` is
  `[0x0, 0x0, 0x0, 0xffffffff]` - `andnps` with it keeps lanes 0..2, `andps`
  with it keeps lane 3. The unit declares the 16 bytes as an allowed oracle
  read; the candidate hardcodes the selection, because the mask is a constant
  and not a table.
- **Lane 3 of the vector part is computed and discarded**: `p3*q3 - p3*q3` is
  zero for finite inputs, and the `andnps` mask would drop it anyway. The port
  computes all four lanes and then keeps `[v0, v1, v2, w]`, as the mask does.
- **Verified:** `fn/QuatMul` (`ow_sim::body::quat_mul`), 240 iterations
  (304 cases), every channel, 9/9 mutants, no branches. The corpus is the
  generated one with `finiteOperands: true` and **no fixture**: the function is
  float arithmetic with no NaN handling of its own, and a NaN operand pair is
  not comparable between the emulator and the host. That is the first unit to
  use the option instead of a hand-written fixture.

## The node walks: `0x140eb05b0`, `0x1405c2ea0`, `0x14203e290`, `0x141c69090`

Four small recursive leaves that share the **parent link at `+0x298`** with the
camera chain scale above, and nothing else. They live in
`ow_sim::hierarchy` (`crates/ow-sim/src/hierarchy.rs`), one function per
address, each with its own unit.

### The vec4 scale product: `0x140eb05b0` and `0x1405c2ea0`

The same record as the chain scale (`+0xe0` is a vec4 where `+0x270` is the
scalar, and the stop mask is `0x180000000`, **not** the chain scale's
`0x400000000`). Both walk identically to `chain_scale` - link before flags - and
differ only in where they accumulate:

```text
0x140eb05b0:   void scale_accumulate(node, out):
                   if node[0x298] == 0 || node[0x230] & 0x180000000:
                       out = node[0xe0]
                   else:  scale_accumulate(node[0x298], out); out = node[0xe0] * out

0x1405c2ea0:   float4 scale_product(node, *out):
                   if node[0x298] == 0 || node[0x230] & 0x180000000:
                       out = node[0xe0]
                   else:  out = scale_product(node[0x298], &tmp) * node[0xe0]
```

- The first recurses **into the caller's destination** (`rdi`), so every level
  overwrites the same 16 bytes; the second builds into `[rsp+0x20]` and only the
  outermost step stores. The destination's incoming bytes never reach either
  result.
- The operand order differs: `movups xmm0, [rbx+0xe0]; mulps xmm0, [rdi]` against
  `movaps xmm0, [rsp+0x20]; mulps xmm0, [rdi+0xe0]`. Multiplication is exact and
  commutative, so the two agree bit for bit, NaN operands included; the order is
  kept in each port because mulps answers with its *destination* operand when
  both are NaN.
- The first leaf has **no return value**: its epilogue writes only `rbx` and
  `rdi`, so `rax` is whatever the recursion left there. The second returns its
  destination pointer (`mov rax, rbx`), which is an arena address on one side of
  the harness and a host address on the other, so both units declare their
  return channel void and compare the destination pointee.
- Units: `fn/ScaleAccumulate`, `fn/ScaleProduct`, sharing
  `dev/verify_harness/scale_chain_fixture.py` - ten chains (one node, a product
  of three, the stop bit on the middle and on the root, a zero lane, `-0.0`, an
  infinity, a NaN, and a chain of eight).

### The gate predicate: `0x14203e290`

A different record family on the same link. Three tests, in order, then the
arithmetic:

```text
bool node_gate(node, arg):
    if node[0x2e4] >= arg:                      return false   # unsigned
    if node[0x2f0] == 0:                        return false
    if node[0x298] != 0 and !node_gate(node[0x298], arg):  return false
    if node[0x248] & 4 and node[0x248] & 0x800:  return true
    return (u32(node[0x2f1]) + arg) % (node[0x2f0] + 1) != 0
```

- **The limit compare is unsigned** (`jae`): a node whose `+0x2e4` has the top
  bit set declines for every small argument. A signed reading would descend.
- **`+0x2f0` is a divisor's `-1`**: it is tested for zero before the link, and
  the division adds one back, so `div ecx` can never trap.
- **The numerator is a 32-bit wrapping add** of the byte at `+0x2f1` and the
  argument (`movzx eax, byte` then `add eax, edi` then `xor edx, edx`).
- **The return is `al` only**: `setne al` leaves `eax`'s upper bytes holding the
  division's quotient, and the decline paths only `xor al, al`. The unit declares
  `returns: "u8"`, which is the harness's mask for exactly this contract.
- Unit: `fn/NodeGate` (`ow_sim::hierarchy::node_gate`), fixture
  `dev/verify_harness/node_gate_fixture.py`, sixteen cases pinning every test in
  the order the body makes them.

### The layer mask fold: `0x141c69090`

```text
u64 layer_mask_fold(node):
    if node[0x20] != 0:  return node[0x20]          # the memo
    mask = 1 << (node[0x12f] & 63)
    node[0x20] = mask
    for i in 0 .. node[0x12e]:
        mask |= layer_mask_fold(node[0xa8 + i*8])
        node[0x20] = mask
    return mask
```

- **The memo is the first test**: a node that already carries a mask is returned
  as-is and its children are never visited, so the fold's answer for a subtree
  is whatever was cached there.
- **`shl rax, cl` masks the count to six bits**, so a layer byte of 64 sets
  bit 0 rather than shifting out.
- **The running mask is stored after every child**, not once at the end: the
  intermediate values are part of what the call leaves behind, which is why the
  port takes the block by `&mut` and the unit compares the mutated tree.
- The client's `rcx` is threaded through the recursion (`mov rsi, rcx` then
  `mov rcx, rsi`) and never dereferenced; the tree arrives in `rdx`.
- Unit: `fn/LayerMaskFold` (`ow_sim::hierarchy::layer_mask_fold`), fixture
  `dev/verify_harness/layer_mask_fixture.py`, ten trees including both memos,
  layer 63, layer 64 and a repeated layer.

**Open:** what the vec4 scale, the gate's limit and divisor, and a layer index
mean to their owners is not read. Each unit pins the walk and the arithmetic it
contains, not the meaning of the fields.

## The tree walks: `0x141c2ff20`, `0x141c2ff80`, and the zero fill `0x141c23430`

Three leaves from the same neighbourhood, in `ow_sim::hierarchy` and
`ow_sim::mem`.

### The node record both tree walks use

A tree node carries a **child count** (`u32` at `+0x208`), a **child pointer
array** at `+0x8 + i*8`, a live value (`u32` at `+0x270`), a saved value (`u32`
at `+0x26c`) and flags (`u32` at `+0x278`). The count is read once, before the
loop, and every loop is a `sub rdi,1; jne`, so a walk visits exactly `+0x208`
children.

### `0x141c2ff20` — `tree_reset`

```text
void tree_reset(node):
    for i in 0 .. node[0x208]:
        child = node[0x8 + i*8]
        child[0x270] = child[0x26c]     # the CHILD's saved value
        child[0x278] &= ~1              # clear bit 0 only
        tree_reset(child)
```

- **The source is the child's own**, not the parent's: `mov rcx, [rbx]` loads the
  child and the very next instruction reads `[rcx+0x26c]`. It is a revert, not
  an inheritance. The first transcription read the parent and diverged at the
  first two-level case.
- **Only bit 0 is cleared** (`and dword [rax+0x278], 0xfffffffe`); the other
  flag bits survive, which the fixture's `0xA`/`0xB`/`0x7` cases pin.
- The call's own node is never written - only its descendants are.
- Unit: `fn/TreeReset`, fixture `dev/verify_harness/tree_node_fixture.py`.

### `0x141c2ff80` — `tree_stamp`

```text
void tree_stamp(node):
    for i in 0 .. node[0x208]:
        child = node[0x8 + i*8]
        if child[0x278] & 1: continue       # the subtree is skipped
        child[0x270] = ROOT[0x270]          # rsi, set once at entry
        tree_stamp(child)
```

- **The value pushed down is the root of the call's**, read from `rsi`, which is
  set once at entry and never advanced. Reading the parent's `+0x270` gives the
  same bytes only because the parent was overwritten one step earlier; the port
  threads the root value through the recursion the way the register does
  instead of leaning on that.
- **Bit 0 of the child's flags prunes the subtree**: the child keeps its value
  and none of its descendants are visited.
- Unit: `fn/TreeStamp`, the same fixture.

### `0x141c23430` — `zero_fill`

```text
void *zero_fill(void *dst, uint32 len):
    head = (len >> 2) << 2
    tail = len & 3
    if head != 0:  memset(dst, 0, head)
    if tail != 0:  memset(dst + head, 0, tail)
    return dst
```

- The two steps are the body's: `len & ~3` bytes and then the low two bits, with
  the second call's pointer at `dst + head`. The length is a **u32** - `shr eax,
  2` on the low half of `rdx`.
- The callee is the client's own `memset` at `0x142efe950`, which dispatches
  through a jump table at image base + `0x3619530` for lengths up to 15 and
  reads a 32-byte constant at `0x143ac5f90` on the wide path. Those reads are
  the callee's, so the unit declares them as allowed image reads; the port is
  `slice::fill` with the same two lengths, and the client's CRT is not
  reimplemented.
- The return is `dst`, so the compared channel is the destination - including
  the bytes past `len`, which the leaf must leave alone.
- Unit: `fn/ZeroFill` (`ow_sim::mem::zero_fill`), fixture
  `dev/verify_harness/zero_fill_fixture.py`, thirteen lengths straddling the
  `len & 3` boundary.

## The record arena: `0x141946ac0`, `0x141946b40`, `0x141946bc0`, `0x141946c40`

Four leaves, one body, four constants. Each appends one record to a fixed
arena and returns it; the four are `ow_sim::arena::append_kind_1/2/5/4`.

The header the arena carries:

| offset | size | field |
|---|---|---|
| `+0x00` | `u16` | entry count, at most `0x20` |
| `+0x02` | `u16` | allocation cursor |
| `+0x04 + i*4` | `u16` | entry `i`'s kind |
| `+0x06 + i*4` | `u16` | entry `i`'s offset |
| `+0x90` | - | the first record |

The entry table is 32 pairs of `u16` from `+0x04` to `+0x84`, and the records
start at `+0x90` - exactly where it ends.

```text
void *append(arena):
    count = (u16)arena[0x00]
    if count >= 0x20:                        return null
    aligned = ((u16)arena[0x02] + BIAS) & MASK      # 16-bit arithmetic
    if aligned + SIZE > 0x800:               return null
    (u16)arena[0x04 + count*4] = KIND
    (u16)arena[0x06 + count*4] = aligned
    (u16)arena[0x00] = count + 1
    (u16)arena[0x02] = aligned + SIZE
    zero_fill(arena + aligned + 0x90, SIZE)   # 0x141c23430
    return arena + aligned + 0x90
```

| leaf | `BIAS` / `MASK` | `SIZE` | `KIND` |
|---|---|---|---|
| `0x141946ac0` | `0xf` / `0xfff0` | `0x30` | `1` |
| `0x141946b40` | `3` / `0xfffc` | `1` | `2` |
| `0x141946bc0` | `3` / `0xfffc` | `0x20` | `5` |
| `0x141946c40` | `3` / `0xfffc` | `1` | `4` |

- **The alignment is 16-bit**: `add ax, imm` then `and ax, mask`, and only then
  `movzx`. A cursor near `0xffff` wraps to a small aligned value and passes the
  window test - a reachable case, not a guard, and the fixture's `0xfffe` and
  `0xfff1` cases pin it.
- **The window test is 32-bit** on the zero-extended aligned value
  (`lea eax, [r8+SIZE]`) against `0x800`, and it is `>`: `0x7d0 + 0x30 == 0x800`
  fits. For kinds 2 and 4 the sum can never *equal* `0x800` (a 1-byte record on
  a 4-byte alignment), so the `>=` mutant is declared observationally
  equivalent there and pinned on kinds 1 and 5.
- **The zero fill is the client's own** `0x141c23430`, already verified at its
  own address (`fn/ZeroFill`); these units call the same shipped function with
  the record's own size, and the CRT's jump-table reads are declared as allowed
  image reads.
- **The return is a pointer.** The arena's base rides in `rdx`, which the body
  overwrites before reading it, so the unit declares it as the second argument
  and the probe answers `base + offset` (or `0`) - the return channel survives
  the two address frames instead of being dropped.
- Units: `fn/ArenaAppendKind1/2/5/4`, fixture
  `dev/verify_harness/arena_append_fixture.py`, fourteen header cases.

## The variant-node value accessors: `0x14193e940` and `0x14193ef80`

Two leaves read a kind at `+0x0c` and answer a value; `ow_sim::value`
(`crates/ow-sim/src/value.rs`).

```text
value(node, default):
    kind = node[0x0c]
    kind 1:   byte node[0]: 0 -> 0, else 1
    kind 2:   the i32 at node[0]
    kind 3:   the f32 at node[0]        (int leaf: round half away from zero)
    kind 12:  mid = node[0]
              if i32(mid[8]) > 0: value(mid[0] + 0x10, default)
              else:               default
    kind 255: zero
    else:     default                   (node[0] is never read)
```

- **The default rides in a register, not in the record**: `xmm1` for
  `0x14193e940` and `edx` for `0x14193ef80`. Neither body writes its own default
  register before the recursive call, so the caller's default travels all the
  way down - which is why both units declare the default as the *second*
  argument (the harness places an argument in the slot of its position, so a
  second-slot `f32` lands in `xmm1` and a second-slot `u64` in `rdx`).
- **Kind 12 is two dereferences and a `+0x10`**: `rcx = [rcx]`, test `i32[rcx+8]`,
  then `rcx = [[rcx]] + 0x10` and a real `call`.
- **The int leaf's kind 3 is not a cast**: `comiss` against zero, then `addss`
  `0.5` or `subss` `0.5` (both from the image constant `0x142f80ff8`), then
  `cvttss2si` - round half away from zero, and `0x80000000` for a NaN or an
  out-of-range value. Rust's `as i32` saturates, so the port writes the
  instruction's rule out instead of casting.
- Units: `fn/NodeAsF32`, `fn/NodeAsI32`; cases shared through
  `dev/verify_harness/kind_value_fixture.py` (17 cases: all five kinds, the
  unknown kind, NaN, ±inf, `-1e30`, zero and negative counts, a two-level
  chain).

## The bounded copy: `0x141bb83c0`

`ow_sim::mem::bounded_copy` - a `strncpy`-shaped leaf with the client's own
tail.

```text
void *bounded_copy(char *dst, const char *src, uint32 n):
    if src == 0 or src[0] == 0:   memset(dst, 0, n);        return dst
    i = 0
    while i < n:
        dst[i] = src[i]; i += 1
        if src[i] == 0:           memset(dst + i, 0, n - i); return dst
    return dst
```

- The source pointer is advanced as the **difference** of the two pointers
  (`rdx = rdx - rcx`) and read as `[rdx + rcx + 1]`, so one index serves both
  buffers; the port keeps the single index.
- The tail's first byte is the terminator itself: the fill starts at `dst + i`
  after the NUL was copied, with `n - i` bytes.
- The fill is the verified `0x141c23430` (`ow_sim::mem::zero_fill`).
- **A null source cannot be expressed** by the harness (`ptr` arguments always
  get an arena address), so the `test rdx,rdx` guard's taken edge is declared
  unreachable in the unit and the `src[0] == 0` case stands in for it - the same
  limitation `fn/BlteBlockReadStored` records.
- Unit: `fn/BoundedCopy`.

## The sibling-chain walks: `0x142005ec0` and `0x141ffa420`

A third record family: `+0x2a8` is the **first child**, `+0x2a0` the child's
**next sibling**, and `+0x2e8` a `u16` depth. Both walks go sideways through the
chain and down through the recursion.

```text
void set_depth(node, uint32 depth):        # 0x142005ec0
    (u16)node[0x2e8] = depth               # the node itself, before the walk
    for child = node[0x2a8]; child; child = child[0x2a0]:
        set_depth(child, depth + 1)

bool is_descendant(node, target):          # 0x141ffa420
    for child = node[0x2a8]; child; child = child[0x2a0]:
        if child == target:                return true
        if is_descendant(child, target):   return true
    return false
```

- `set_depth` stamps its **own** node first, so a call's root is included; every
  sibling of a level gets the same depth because the increment is computed once
  (`lea edi, [rdx+1]`).
- The depth is a `u32` in the register and a `u16` in memory: `0xffffffff`
  stores `0xffff` and recurses at `0`.
- `is_descendant` never compares the node itself, so a node is not its own
  descendant, and the equality test runs **before** the recursion, so a match on
  a child does not descend into its subtree.
- `is_descendant` takes the target as a pointer in `rdx`; the unit declares the
  tree's own guest base in `r8` (which the body never reads) so the probe can
  turn that absolute address into an offset into the pointee it walks.
- Units: `fn/SetDepth`, `fn/IsDescendant`, fixture
  `dev/verify_harness/sibling_tree_fixture.py` - seven trees (one node, a child,
  three siblings, a grandchild before and after a subtree, a three-level chain,
  mixed) and every node of each tree swept as a target.

## The component scale and the kind-selected quad (2026-11-14)

Two leaves that sit on the same node-record link the chain walk uses
(`+0x298`), read and **verified** this session:

```text
vec4 component_scale(component):                     # 0x1420b3520
    object = component[0x18]
    if (object[0x138] & 1) == 0:      return (1,0,0,0)
    node   = component[0xe0][0x298]
    if node == 0:                     return (1,0,0,0)
    if node[0x298] == 0 or node[0x230] & 0x180000000:
                                      return node[0xe0]
    return scale_accumulate(node[0x298]) * node[0xe0]   # mulps, accumulator first

bool kind_vec4(block, out, kind):                    # 0x141ceade0
    if kind == 9:    out = broadcast(component_scale(block)[0]); return false
    if kind != 0x4a: return false                    # out untouched
    out = block[0x140..0x150];                       return true
```

Three details decide the answers:

1. **The fallback is not a broadcast.** The constant is the image's `1.0f` at
   `0x142f7aae4`, loaded with `movss`, which zeroes the register's upper bits -
   so the identity is `(1,0,0,0)`, not `(1,1,1,1)`. A fixture with a broadcast
   transcription fails on all four lanes.
2. **The multiply order is the accumulator first.** `movaps xmm0,[rsp+0x20]`
   then `mulps xmm0,[rbx+0xe0]` - the opposite order from `0x140eb05b0`'s own
   recursion (`own * accum`). Equal for finite lanes, observable for a NaN's
   payload, so the port keeps the client's order.
3. **The broadcast kind answers false.** `xor al,al` runs on the broadcast path
   as well as the fall-through, so `kind == 9` writes the quad *and* reports
   failure; only `kind == 0x4a` answers true.

Two pointer hops precede the chain: `component+0x18` is an object whose `+0x138`
bit 0 subscribes the component, and `component+0xe0` is a holder whose `+0x298`
is the chain node. Both are reloc-declared slots inside one pointee, so the
probe follows them as offsets on both sides.

Units: `fn/ComponentScale` (fixtures `dev/verify_harness/component_scale_fixture.py`)
and `fn/KindVec4` (`dev/verify_harness/kind_vec4_fixture.py`).

Open: what a `kind` of 9 or `0x4a` denotes, which component's scale this is, and
what the `+0x138` subscription bit means. The 20 callers of `0x1420b3520` are
the next read.

## The record initialiser (2026-11-14)

`0x1408021a0` (`fn/ResetRecord`, `ow_sim::camera::reset_record`) is the
constructor of the same 0x140-byte record the two leaves above read:

```text
zero_fill(record,         0x78)        # 0x00..0x78
(*(u32*)(record + 0x78)) = 0x1e
zero_fill(record + 0x80,  0x78)        # 0x80..0xf8
(*(u32*)(record + 0xf8)) = 0x1e
record[0x100, 0x110, 0x120, 0x130] = (1.0, 0, 0, 0)   # one movdqa constant
```

The write ranges leave two 4-byte **holes** - `[0x7c,0x80)` and `[0xfc,0x100)` -
and nothing past `0x140` is written. The unit leans on that: it needs no fixture,
because the harness generator's random bytes fill the record and every byte the
client does not write is compared unchanged, with a 0x160-byte pointee so a
transcription that wrote one quad too far would show.

Two CRT reads come with the two `zero_fill` calls: the client's `memset`
(`0x142efe950`) dispatches through a jump table at image base + `0x3619530` and
reads a 32-byte constant at `0x143ac5f90`. Any unit that calls `0x141c23430`
must declare those two ranges (`fn/ZeroFill` does, and so does this one) - they
are the callee's reads, not the port's.

## The byte fill and the all-ones bit arrays (2026-11-14)

Two more leaves of the same record family, both **verified**:

```text
void *byte_fill(dst, byte, len):                    # 0x141c233c0
    pattern = byte * 0x01010101                     # three shl/or pairs
    if len >> 2: rep stosd len & ~3 / 4 dwords, pattern
    if len & 3:  memset(dst + (len & ~3), byte, len & 3)
    return dst

void fill_bit_arrays(record):                       # 0x141b46f70
    for (ptr, bits) in (0x268,0x270), (0x2a0,0x2a8), (0x2d8,0x2e0):
        byte_fill(record[ptr], 0xff, (int32)(record[bits] + 7) >> 3)
```

Three details:

1. **The byte length is an arithmetic shift of a signed add.** `add r8d,7` wraps
   and `sar r8d,3` keeps the sign, so a bit count of `0xffffffff` becomes
   `6 >> 3 = 0` and that array is untouched - not a huge count.
2. **The fill does not clip.** A bit count above `8 * array bytes` writes into
   whatever follows the array; the client has no bound and the unit keeps every
   case inside `0x40` bytes per array for that reason.
3. **Two CRT reads come with every `memset` call**: the jump table at image base
   + `0x3619530` and the 32-byte constant at `0x143ac5f90`. Both are declared as
   `allowedImageReads` by `fn/ZeroFill`, `fn/ByteFill`, `fn/ResetRecord` and
   `fn/FillBitArrays`; the CRT body is executed by the oracle, never ported.

Units: `fn/ByteFill`, `fn/FillBitArrays` (fixtures
`dev/verify_harness/byte_fill_fixture.py`, `dev/verify_harness/fill_bit_arrays_fixture.py`).
