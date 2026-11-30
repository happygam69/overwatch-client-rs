# read pack: MoveCharacterController [mover] (0x142cd4bc0)

Evidence pack for one reading session. Addresses and conclusions go
into `docs/formats/<system>.md`; this file stays in `dev/`.

## identity

- address   `0x142cd4bc0`  (464 bytes, 3 piece(s), opaque=0)
- extent    `0x142cd4bc0..0x142cd4d90`
- unit      `fn/MoveCharacterController` - **verified (coverage 100.0%)**
- docs      `docs/formats/character-controller.md:1615` - `fn/MoveCharacterController` (`0x142cd4bc0`): the controller move, no-shape
- docs      `docs/formats/character-controller.md:1667` - `fn/MoveCharacterControllerShape` (`0x142cd4bc0`, shape path): 9 cases,
- docs      `docs/formats/character-controller.md:1952` (`0x142cd4bc0` writes `entry+0x10` / `entry+0x00`; `0x142cb22a0` writes
- docs      `docs/formats/character-controller.md:3681` (`0x142cd5370`) -> `MoveCharacterController` (`0x142cd4bc0`) publishes
- docs      `docs/ghidra-image-audit.md:363` `0x142cd4bc0` (320 vs 464 B, 4,272 chars identical). The merge changes the C
- docs      `docs/history/modlog-2026-11.md:2527` (4,583 chars / 120 lines) on both. `0x142cd4bc0` likewise (320 vs 464 B, 4,272
- docs      ... and 5 more
- client C  `dev/decompiles/MoveCharacterController_0x142cd4bc0.c` (cached)

## callers (2)

- `0x142cd4610` CharacterBodyUpdate [domino]  (`call` at `0x142cd4b6f`)
- `0x142cd5370` ApplyCharacterControllerMove [mover]  (`call` at `0x142cd5434`)

## callees (3 function(s), 3 site(s))

- `0x1426c3d40` x1 FUN_1426c3d40
- `0x142cb9030` x1 ShapeBoundsDispatch [mover]
- `0x142cf32d0` x1 FUN_142cf32d0

## field map (register dataflow: `mov`/`lea`/`add`, reset at calls and branches)

### arg0  (5 distinct member(s))
  arg0+0x000  read  16B  @0x142cd4c21
  arg0+0x000  write 16B  @0x142cd4c52
  arg0+0x010  read  16B  @0x142cd4bf1
  arg0+0x010  write 16B  @0x142cd4c59
  arg0+0x024  read  4B  @0x142cd4c4f

### arg1  (3 distinct member(s))
  arg1+0x190  write 1B  @0x142cd4d76
  arg1+0x1b0  addr  8B  @0x142cd4d47
  arg1+0x2b8  read  8B  @0x142cd4d10 @0x142cd4d56

### arg2  (2 distinct member(s))
  arg2+0x000  read  16B  @0x142cd4bed @0x142cd4c55 @0x142cd4cdc
  arg2+0x010  read  16B  @0x142cd4bd5 @0x142cd4c5d

### arg0+0x24->  (1 distinct member(s))
  arg0+0x24->+0x000  addr+idx 8B  @0x142cd4d21

### arg1+0x2b8->  (1 distinct member(s))
  arg1+0x2b8->+0x054  read+idx 4B  @0x142cd4d5d

### rbx  (2 distinct member(s))
  rbx+0x088  read  4B  @0x142cd4d3f
  rbx+0x0a4  read  4B  @0x142cd4d34

### stack  (11 distinct member(s))
  stack-0x050  addr  8B  @0x142cd4d17
  stack-0x050  write 16B  @0x142cd4cd7
  stack-0x040  write 16B  @0x142cd4ced
  stack-0x030  write 16B  @0x142cd4cf2
  stack-0x020  write 16B  @0x142cd4ce8
  stack-0x010  read  8B  @0x142cd4d7d
  stack-0x010  write 8B  @0x142cd4bd0
  stack+0x020  read  8B  @0x142cd4d6e
  stack+0x020  write 8B  @0x142cd4d00
  stack+0x028  read  8B  @0x142cd4d66
  stack+0x028  write 8B  @0x142cd4d08

## globals (0)

none (the body is self-contained)

## immediates (114 insn, 3 calls)

top: 0xffffffffffffffff x3, 0x7 x2, 0xf x2, 0x70 x2, 0x78 x2, 0x0 x1, 0x1 x1, 0x6 x1, 0x49 x1, 0x4c x1, 0x4e x1, 0x72 x1
bounds/tags in 2..0x200: 0x6 0x7 0xf 0x49 0x4c 0x4e 0x70 0x72 0x78 0x88 0xa0 0xb1 0xc1 0xc9 0xd0 0xda 0xe4 0xe6 0xed 0xff

## argument setup at each call site (the real types come from here)

### caller `0x142cd4610` CharacterBodyUpdate [domino] -> call at `0x142cd4b6f`
```
    0x142cd4b3f  sub dword ptr [rsp + 0x70], edi
    0x142cd4b43  andps xmm1, xmmword ptr [rip + 0x3ae746]
    0x142cd4b4a  cmpeqps xmm1, xmmword ptr [rip + 0x3ae73e]
    0x142cd4b52  movmskps ecx, xmm1
    0x142cd4b55  test cl, 7
    0x142cd4b58  je 0x142cd4b64
    0x142cd4b5a  movups xmm0, xmmword ptr [rdi + 0x10]
    0x142cd4b5e  movups xmmword ptr [r15], xmm0
    0x142cd4b62  jmp 0x142cd4b78
    0x142cd4b64  lea r8, [rsp + 0x70]
    0x142cd4b69  mov rdx, rsi
    0x142cd4b6c  mov rcx, rdi
```

### caller `0x142cd5370` ApplyCharacterControllerMove [mover] -> call at `0x142cd5434`
```
    0x142cd5409  test al, 7
    0x142cd540b  jne 0x142cd5439
    0x142cd540d  mov eax, dword ptr [rdx + 0x15c]
    0x142cd5413  nop 
    0x142cd5414  test eax, eax
    0x142cd5416  jne 0x142cd5439
    0x142cd5418  mov rcx, qword ptr [rdx + 0x2a0]
    0x142cd541f  add rcx, r8
    0x142cd5422  movaps xmmword ptr [rsp + 0x20], xmm2
    0x142cd5427  lea r8, [rsp + 0x20]
    0x142cd542c  movups xmm0, xmmword ptr [rcx]
    0x142cd542f  movaps xmmword ptr [rsp + 0x30], xmm0
```

## evidence skeleton (fill into `docs/formats/<system>.md`)

- function `0x142cd4bc0` (MoveCharacterController [mover]) does ...
- arguments: arg0 = ... (from the field map and the caller setup)
- state it writes: ... (the `write` rows above)
- constants: ... (the immediates/tables above; a `zero-fill` global is not one)
- open: ... (what the body needs that cannot be read here)
- unit: `fn/MoveCharacterController`; evidence class per `docs/provenance.md`

