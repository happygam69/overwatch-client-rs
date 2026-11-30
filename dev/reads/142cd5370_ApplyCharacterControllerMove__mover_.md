# read pack: ApplyCharacterControllerMove [mover] (0x142cd5370)

Evidence pack for one reading session. Addresses and conclusions go
into `docs/formats/<system>.md`; this file stays in `dev/`.

## identity

- address   `0x142cd5370`  (206 bytes, 1 piece(s), opaque=0)
- extent    `0x142cd5370..0x142cd543e`
- unit      `fn/ApplyCharacterControllerMove-steps` - **verified (coverage 100.0%)**
- docs      `docs/formats/character-controller.md:1622` - `fn/ApplyCharacterControllerMove` (`0x142cd5370`): the character apply.
- docs      `docs/formats/character-controller.md:1628` - `fn/ApplyCharacterControllerMove-steps` (`0x142cd5370`): the same function
- docs      `docs/formats/character-controller.md:1950` `0x142cb5310`, else `0x142cd5370`), and both end in a setter that writes the
- docs      `docs/formats/character-controller.md:3681` (`0x142cd5370`) -> `MoveCharacterController` (`0x142cd4bc0`) publishes
- docs      `docs/history/status-handoff-2026-11-17.md:244` `fn/ApplyCharacterControllerMove` (`0x142cd5370`, 19 cases, 100% branch
- docs      `docs/history/status-in-depth-2026-11-12.md:67` (`0x142cd4bc0`), `fn/ApplyCharacterControllerMove` (`0x142cd5370`) and
- docs      ... and 3 more
- client C  not cached - `python dev/gh_decompile.py 0x142cd5370` before reading

## callers (1)

- `0x142cf5810` FUN_142cf5810  (`call` at `0x142cf583d`)

## callees (1 function(s), 1 site(s))

- `0x142cd4bc0` x1 MoveCharacterController [mover]

## field map (register dataflow: `mov`/`lea`/`add`, reset at calls and branches)

### arg0  (1 distinct member(s))
  arg0+0x000  addr+idx 8B  @0x142cd53ce

### arg1  (1 distinct member(s))
  arg1+0x000  read  16B  @0x142cd53f0

### rax  (3 distinct member(s))
  rax+0x000  read+idx 8B  @0x142cd539f
  rax+0x020  read+idx 4B  @0x142cd53dd
  rax+0x034  read+idx 2B  @0x142cd53e8

### rcx  (1 distinct member(s))
  rcx+0x000  read  16B  @0x142cd542c

### rdx  (3 distinct member(s))
  rdx+0x15c  read  4B  @0x142cd540d
  rdx+0x2a0  read  8B  @0x142cd53d2 @0x142cd5418
  rdx+0x2ac  read  4B  @0x142cd53c3

### stack  (3 distinct member(s))
  stack-0x028  addr  8B  @0x142cd5427
  stack-0x028  write 16B  @0x142cd5422
  stack-0x018  write 16B  @0x142cd542f

## globals (2)

- `0x143083290` x2 (2 read)  **raw**
    u32 ['0x7f800000', '0x7f800000', '0x7f800000', '0x7f800000']  f32 [inf, inf, inf, inf]  ascii "................"
- `0x1442a0bc0` x1 (1 read)  **zero-fill**  **ZERO-FILL: a read here is not a value - find the writer**

## immediates (50 insn, 1 calls)

top: 0x48 x2, 0x4 x1, 0x7 x1, 0x20 x1, 0x30 x1, 0x3fff x1, 0x4cd964772bb2a04e x1, 0x77600ba5adcc265c x1, 0xffffffffffffffff x1
bounds/tags in 2..0x200: 0x4 0x7 0x20 0x30 0x48

## argument setup at each call site (the real types come from here)

### caller `0x142cf5810` FUN_142cf5810 -> call at `0x142cf583d`
```
    0x142cf5814  test rcx, rcx
    0x142cf5817  je 0x142cf5842
    0x142cf5819  cmp dword ptr [rcx], 1
    0x142cf581c  movups xmm0, xmmword ptr [rdx]
    0x142cf581f  lea rdx, [rsp + 0x20]
    0x142cf5824  movaps xmmword ptr [rsp + 0x20], xmm0
    0x142cf5829  jne 0x142cf5839
    0x142cf582b  mov rcx, qword ptr [rcx + 0x10]
    0x142cf582f  call 0x142cb5310
    0x142cf5834  add rsp, 0x38
    0x142cf5838  ret 
    0x142cf5839  mov rcx, qword ptr [rcx + 8]
```

## evidence skeleton (fill into `docs/formats/<system>.md`)

- function `0x142cd5370` (ApplyCharacterControllerMove [mover]) does ...
- arguments: arg0 = ... (from the field map and the caller setup)
- state it writes: ... (the `write` rows above)
- constants: ... (the immediates/tables above; a `zero-fill` global is not one)
- open: ... (what the body needs that cannot be read here)
- unit: `fn/ApplyCharacterControllerMove-steps`; evidence class per `docs/provenance.md`

