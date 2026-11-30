# read pack: ApplyStateModifiers [mover] (0x140cbcbe0)

Evidence pack for one reading session. Addresses and conclusions go
into `docs/formats/<system>.md`; this file stays in `dev/`.

## identity

- address   `0x140cbcbe0`  (11620 bytes, 7 piece(s), opaque=1)
- extent    `0x140cbcbe0..0x140cbf944`
- unit      `fn/ApplyStateModifiers` - **verified (coverage 76.47058823529412%)**
- docs      `docs/formats/character-controller.md:154` `min(0.5, ...)` `ApplyStateModifiers` (`0x140cbcbe0`) carries on its guarded
- docs      `docs/formats/character-controller.md:1147` `ApplyStateModifiers` (`0x140cbcbe0`) already uses; `FUN_140cb3990` is the
- docs      `docs/formats/character-controller.md:1706` - `fn/ApplyStateModifiers` (`0x140cbcbe0`): the 37-kind modifier evaluator.
- docs      `docs/formats/character-controller.md:3632` - `ApplyStateModifiers` (`0x140cbcbe0`) evaluates the mover body's 0x38-byte
- docs      `docs/formats/character-controller.md:3661` 2. `ApplyStateModifiers` (`0x140cbcbe0`): a **37-way** state-modifier switch
- docs      `docs/history/status-handoff-2026-11-17.md:235` declared), `fn/ApplyStateModifiers` (`0x140cbcbe0`, 336 cases, 12/12
- docs      ... and 4 more
- dispatch  4 memory-indirect site(s), 2 distinct slot(s) - the callee list below is only the direct half
- client C  `dev/decompiles/ApplyStateModifiers_0x140cbcbe0.c` (cached)

## callers (12)

- `0x140ca9730` ConstructMoverBody [mover]  (`call` at `0x140ca9b3f`)
- `0x140cb3220` FUN_140cb3220  (`call` at `0x140cb3246`)
- `0x140cb3380` ApplyStateModifiersThenSubmit  (`call` at `0x140cb33bc`)
- `0x140cbacc0` MoverStateMachine [mover]  (`call` at `0x140cbae1f`)
- `0x140cbb260` MoverUpdateFrame [mover]  (`call` at `0x140cbb533`)
- `0x140cbb020` FUN_140cbb020  (`call` at `0x140cbb1dd`)
- `0x14068e530` FUN_14068e530  (`call` at `0x14068f1e6`)
- `0x140c9e740` MoverStateBlockMatrix [mover]  (`jcc` at `0x140c9e9eb`)
- `0x140c9e740` MoverStateBlockMatrix [mover]  (`call` at `0x140c9ee51`)
- `0x140cb7700` FUN_140cb7700  (`jcc` at `0x140cb79b3`)
- `0x140cb5760` MoverUpdateCommand [mover]  (`call` at `0x140cb5ad4`)
- `0x140ca7f30` MoverAdvance [mover]  (`call` at `0x140ca822d`)

## callees (5 function(s), 8 site(s))

- `0x140ca4980` x3 FUN_140ca4980
- `0x140c28eb0` x2 FUN_140c28eb0
- `0x140ca9180` x1 FUN_140ca9180
- `0x141c5d780` x1 FUN_141c5d780
- `0x142cbd190` x1 FUN_142cbd190

## field map (register dataflow: `mov`/`lea`/`add`, reset at calls and branches)

### arg0  (2 distinct member(s))
  arg0+0x10d8  read  4B  @0x140cbcc1e
  arg0+0x10e4  read  4B  @0x140cbcbf6

### arg1  (4 distinct member(s))
  arg1+0x028  read  4B  @0x140cbd012
  arg1+0x02c  read  4B  @0x140cbd027 @0x140cbd147 @0x140cbd218 +34
  arg1+0x030  read  4B  @0x140cbd02b @0x140cbd14b @0x140cbd21c +34
  arg1+0x034  read  4B  @0x140cbd113 @0x140cbd1f8 @0x140cbd2d3 +34

### &rbx  (1 distinct member(s))
  &rbx+0x0e4  read  4B  @0x140cbccf9 @0x140cbce1e

### &rip  (1 distinct member(s))
  &rip+0x24fe  read+idx 4B  @0x140cbd01b

### rax  (9 distinct member(s))
  rax+0x000  read  4B  @0x140cbf3c5
  rax+0x000  read  8B  @0x140cbf45b @0x140cbf4a8
  rax+0x000  write 4B  @0x140cbcd6c @0x140cbd072
  rax+0x000  write+idx 2B  @0x140cbd076
  rax+0x01c  read  4B  @0x140cbcd7c
  rax+0x020  read  4B  @0x140cbcd82
  rax+0x028  addr  8B  @0x140cbcfe3
  rax+0x068  write 8B  @0x140cbccb8 @0x140cbcccf @0x140cbf3db
  rax+0x070  write 8B  @0x140cbcce5

### rbx  (97 distinct member(s))
  rbx+0x000  read  8B  @0x140cbccb0 @0x140cbccbd @0x140cbccdf +1
  rbx+0x008  read  8B  @0x140cbf27f @0x140cbf432 @0x140cbf47f
  rbx+0x0e4  addr  8B  @0x140cbcc7e @0x140cbcca5 @0x140cbccd8
  rbx+0x0e4  read  4B  @0x140cbcc78 @0x140cbf3bb
  rbx+0x268  addr  8B  @0x140cbcda1
  rbx+0x3c8  addr  8B  @0x140cbcd91 @0x140cbcfd3
  rbx+0x440  read  4B  @0x140cbf300
  rbx+0x444  read  4B  @0x140cbf2cd
  rbx+0x44c  read  4B  @0x140cbf2f8
  rbx+0x450  read  4B  @0x140cbf2d5
  rbx+0x528  addr  8B  @0x140cbcdbf
  rbx+0x578  read  4B  @0x140cbf320
  rbx+0x578  write 4B  @0x140cbf336
  rbx+0x57c  read  4B  @0x140cbf346
  rbx+0x57c  write 4B  @0x140cbf34e
  rbx+0x580  read  4B  @0x140cbf35e
  rbx+0x580  write 4B  @0x140cbf366
  rbx+0x584  read  4B  @0x140cbf373
  rbx+0x584  write 4B  @0x140cbf37b
  rbx+0x588  read  4B  @0x140cbf388
  rbx+0x588  write 4B  @0x140cbf390
  rbx+0x58c  read  4B  @0x140cbf3a0
  rbx+0x58c  write 4B  @0x140cbf3a8
  rbx+0x5a0  write 4B  @0x140cbf310
  rbx+0x5a4  write 4B  @0x140cbf2dd
  rbx+0x5ac  write 4B  @0x140cbf308
  rbx+0x5b0  write 4B  @0x140cbf2ed
  rbx+0x5cc  read  4B  @0x140cbefca
  rbx+0x5cc  write 4B  @0x140cbf11f
  rbx+0x5d0  read  16B  @0x140cbef9d
  rbx+0x5d0  write 16B  @0x140cbf013
  rbx+0x5e0  read  4B  @0x140cbf025
  rbx+0x5e0  write 4B  @0x140cbf047
  rbx+0x5e4  read  4B  @0x140cbefb0
  rbx+0x5e4  write 4B  @0x140cbefe4
  rbx+0x5e8  read  4B  @0x140cbefa4
  rbx+0x5e8  write 4B  @0x140cbef79 @0x140cbf035
  rbx+0x5ec  read  4B  @0x140cbef6b @0x140cbefb8
  rbx+0x5ec  write 4B  @0x140cbf058
  rbx+0x5f0  read  4B  @0x140cbefc1
  ... and 57 more

### rcx  (2 distinct member(s))
  rcx+0x018  read  8B  @0x140cbf463 @0x140cbf4b0
  rcx+0x028  read  8B  @0x140cbf444 @0x140cbf491

### rdx  (2 distinct member(s))
  rdx+0x01c  read  4B  @0x140cbcfba @0x140cbd08a
  rdx+0x020  read  4B  @0x140cbcfc0 @0x140cbd090

### rsi  (37 distinct member(s))
  rsi+0xcbf5cc  read+idx 4B  @0x140cbd035
  rsi+0xcbf5e4  read+idx 4B  @0x140cbd159
  rsi+0xcbf5fc  read+idx 4B  @0x140cbd22a
  rsi+0xcbf614  read+idx 4B  @0x140cbd305
  rsi+0xcbf62c  read+idx 4B  @0x140cbd3e0
  rsi+0xcbf644  read+idx 4B  @0x140cbd4bb
  rsi+0xcbf65c  read+idx 4B  @0x140cbd596
  rsi+0xcbf674  read+idx 4B  @0x140cbd65a
  rsi+0xcbf68c  read+idx 4B  @0x140cbd735
  rsi+0xcbf6a4  read+idx 4B  @0x140cbd810
  rsi+0xcbf6bc  read+idx 4B  @0x140cbd8d2
  rsi+0xcbf6d4  read+idx 4B  @0x140cbd9b2
  rsi+0xcbf6ec  read+idx 4B  @0x140cbda92
  rsi+0xcbf704  read+idx 4B  @0x140cbdb72
  rsi+0xcbf71c  read+idx 4B  @0x140cbdc52
  rsi+0xcbf734  read+idx 4B  @0x140cbdd32
  rsi+0xcbf74c  read+idx 4B  @0x140cbde12
  rsi+0xcbf764  read+idx 4B  @0x140cbdef2
  rsi+0xcbf77c  read+idx 4B  @0x140cbdfd2
  rsi+0xcbf794  read+idx 4B  @0x140cbe0b2
  rsi+0xcbf7ac  read+idx 4B  @0x140cbe192
  rsi+0xcbf7c4  read+idx 4B  @0x140cbe26e
  rsi+0xcbf7dc  read+idx 4B  @0x140cbe353
  rsi+0xcbf7f4  read+idx 4B  @0x140cbe412
  rsi+0xcbf80c  read+idx 4B  @0x140cbe4e6
  rsi+0xcbf824  read+idx 4B  @0x140cbe5aa
  rsi+0xcbf83c  read+idx 4B  @0x140cbe649
  rsi+0xcbf854  read+idx 4B  @0x140cbe6e8
  rsi+0xcbf86c  read+idx 4B  @0x140cbe787
  rsi+0xcbf884  read+idx 4B  @0x140cbe826
  rsi+0xcbf89c  read+idx 4B  @0x140cbe8ba
  rsi+0xcbf8b4  read+idx 4B  @0x140cbe9a9
  rsi+0xcbf8cc  read+idx 4B  @0x140cbea48
  rsi+0xcbf8e4  read+idx 4B  @0x140cbeae7
  rsi+0xcbf8fc  read+idx 4B  @0x140cbeb86
  rsi+0xcbf914  read+idx 4B  @0x140cbec52
  rsi+0xcbf92c  read+idx 4B  @0x140cbed1b

### stack  (149 distinct member(s))
  stack-0x090  write 16B  @0x140cbcc0c
  stack-0x020  write 16B  @0x140cbcbfc
  stack+0x020  read  4B  @0x140cbe30f @0x140cbeed9
  stack+0x020  read  16B  @0x140cbd05a
  stack+0x020  write 16B  @0x140cbcf17 @0x140cbe27e @0x140cbe296 +5
  stack+0x030  read  16B  @0x140cbd055 @0x140cbd138 @0x140cbd276 +74
  stack+0x030  write 16B  @0x140cbcf0d @0x140cbd5a6 @0x140cbd5b4 +5
  stack+0x040  read  16B  @0x140cbd0d0 @0x140cbd0f2 @0x140cbd13d +90
  stack+0x040  write 16B  @0x140cbcf12 @0x140cbd820 @0x140cbd82e +4
  stack+0x050  read  16B  @0x140cbd12e @0x140cbd610 @0x140cbd88a +4
  stack+0x050  write 16B  @0x140cbcf5e @0x140cbeb96 @0x140cbeba4 +4
  stack+0x060  read  16B  @0x140cbd133 @0x140cbd639 @0x140cbd8ae +4
  stack+0x060  write 16B  @0x140cbcf63 @0x140cbec62 @0x140cbec70 +4
  stack+0x070  read  4B  @0x140cbe39d @0x140cbe3be @0x140cbe3dd +2
  stack+0x070  read  16B  @0x140cbe35f @0x140cbe372
  stack+0x070  write 4B  @0x140cbcefe @0x140cbe38a
  stack+0x070  write 16B  @0x140cbe368 @0x140cbe37b @0x140cbe3ac +3
  stack+0x080  read  4B  @0x140cbdbcb @0x140cbdbf2 @0x140cbdc17 +1
  stack+0x080  read  16B  @0x140cbdb7e @0x140cbdb97 @0x140cbf13d
  stack+0x080  write 4B  @0x140cbdbb5
  stack+0x080  write 16B  @0x140cbce45 @0x140cbdb8a @0x140cbdba3 +4
  stack+0x090  read  4B  @0x140cbdcab @0x140cbdcd2 @0x140cbdcf7 +1
  stack+0x090  read  16B  @0x140cbdc5e @0x140cbdc77 @0x140cbf0b6
  stack+0x090  write 4B  @0x140cbdc95
  stack+0x090  write 16B  @0x140cbce5d @0x140cbdc6a @0x140cbdc83 +4
  stack+0x0a0  read  4B  @0x140cbd0c3 @0x140cbd0e5 @0x140cbd10a +1
  stack+0x0a0  read  16B  @0x140cbd041 @0x140cbd0a7
  stack+0x0a0  write 4B  @0x140cbce92 @0x140cbd0b5
  stack+0x0a0  write 16B  @0x140cbd04d @0x140cbd0d5 @0x140cbd0f7 +1
  stack+0x0b0  read  4B  @0x140cbd1a8 @0x140cbd1ca @0x140cbd1ef +1
  stack+0x0b0  read  16B  @0x140cbd165 @0x140cbd17e
  stack+0x0b0  write 4B  @0x140cbce9b @0x140cbd197
  stack+0x0b0  write 16B  @0x140cbd171 @0x140cbd18a @0x140cbd1ba +2
  stack+0x0c0  read  4B  @0x140cbd27e @0x140cbd2a5 @0x140cbd2ca +1
  stack+0x0c0  read  16B  @0x140cbd236 @0x140cbd24f
  stack+0x0c0  write 4B  @0x140cbcea4 @0x140cbd268
  stack+0x0c0  write 16B  @0x140cbd242 @0x140cbd25b @0x140cbd290 +2
  stack+0x0d0  read  4B  @0x140cbd359 @0x140cbd380 @0x140cbd3a5 +1
  stack+0x0d0  read  16B  @0x140cbd311 @0x140cbd32a
  stack+0x0d0  write 4B  @0x140cbcead @0x140cbd343
  ... and 109 more

## globals (16)

- `0x142f7aae4` x3 (3 read)  **raw**
    u32 ['0x3f800000', '0x0', '0x0', '0x7fffffff']  f32 [1.0, 0.0, 0.0, nan]  ascii "...?............"
- `0x142f80ff8` x3 (3 read)  **raw**
    u32 ['0x3f000000', '0x40000000', '0x40400000', '0x40a00000']  f32 [0.5, 2.0, 3.0, 5.0]  ascii "...?...@..@@...@"
- `0x142f841e8` x2 (2 read)  **raw**
    u32 ['0x49742400', '0x0', '0x40597120', '0x1']  f32 [1000000.0, 0.0, 3.3975, 0.0]  ascii ".$tI.... qY@...."
- `0x1430a2418` x2 (2 read)  **raw**
    u32 ['0x0', '0x40100000', '0x40600000', '0x41500000']  f32 [0.0, 2.25, 3.5, 13.0]  ascii ".......@..`@..PA"
- `0x143110830` x2 (2 read)  **raw**
    u32 ['0x489c4000', '0xb7480000', '0xc61c4000', '0x0']  f32 [320000.0, -0.0, -10000.0, 0.0]  ascii ".@.H..H..@......"
- `0x143871e08` x2 (2 read)  **raw**
    u32 ['0x3e80', '0x0', '0x7fcccd7c', '0xff3da7e5']  f32 [0.0, 0.0, nan, -2.5209584945052365e+38]  ascii ".>......|.....=."
- `0x140000000` x1 (1 addr)  **image base (not data)**
- `0x142f7aad4` x1 (1 read)  **raw**
    u32 ['0x37480000', '0x38fa0000', '0x3a83126f', '0x3f7ff972']  f32 [0.0, 0.0001, 0.001, 0.9999]  ascii "..H7...8o..:r..?"
- `0x142f80ffc` x1 (1 read)  **raw**
    u32 ['0x40000000', '0x40400000', '0x40a00000', '0x42b40000']  f32 [2.0, 3.0, 5.0, 90.0]  ascii "...@..@@...@...B"
- `0x142f8100c` x1 (1 read)  **raw**
    u32 ['0x42c80000', '0x40564c70', '0x1', '0x4053a420']  f32 [100.0, 3.3484, 0.0, 3.3069]  ascii "...BpLV@.... .S@"
- `0x142f844b8` x1 (1 read)  **raw**
    u32 ['0x3c8efa35', '0x3f733333', '0x3f7ff830', '0x3f866666']  f32 [0.0175, 0.95, 0.9999, 1.05]  ascii "5..<33s?0..?ff.?"
- `0x142f85114` x1 (1 read)  **raw**
    u32 ['0x3c23d70a', '0x3fc6d3f2', '0x0', '0x0']  f32 [0.01, 1.5533, 0.0, 0.0]  ascii "..#<...?........"
- `0x14306468c` x1 (1 read)  **raw**
    u32 ['0x461c4000', '0x3dcccccd', '0x3dcccccd', '0x3dcccccd']  f32 [10000.0, 0.1, 0.1, 0.1]  ascii ".@.F...=...=...="
- `0x143110838` x1 (1 read)  **raw**
    u32 ['0xc61c4000', '0x0', '0x3ba3d70a', '0x3ba3d70a']  f32 [-10000.0, 0.0, 0.005, 0.005]  ascii ".@.........;...;"
- `0x1439b1230` x1 (1 read)  **raw**
    u32 ['0x0', '0x0', '0x0', '0x0']  ascii "................"
- `0x1439b1270` x1 (1 read)  **raw**
    u32 ['0x0', '0x0', '0x0', '0x0']  ascii "................"

## switch tables (1)

- `0x140cbf510`  269 entries, 260 distinct  -> `0x140cbd027..0x140cbed7e`

## immediates (2079 insn, 14 calls)

top: 0x5 x37, 0x1 x6, 0x22 x3, 0x2b x3, 0x38 x3, 0x0 x2, 0x320 x2, 0x80000c x2, 0xffffffffffffffff x2, 0x11 x1, 0x12 x1, 0x1c x1
bounds/tags in 2..0x200: 0x5 0x11 0x12 0x1c 0x22 0x2b 0x2e 0x38 0x5d 0x188

## argument setup at each call site (the real types come from here)

### caller `0x140ca9730` ConstructMoverBody [mover] -> call at `0x140ca9b3f`
```
    0x140ca9b0f  add byte ptr [rax], al
    0x140ca9b11  movzx edx, ax
    0x140ca9b14  call 0x142cbd1a0
    0x140ca9b19  or byte ptr [rsi + 0x1b10], 1
    0x140ca9b20  mov rcx, rsi
    0x140ca9b23  call 0x140cc03d0
    0x140ca9b28  jmp 0x140ca9b34
    0x140ca9b2a  movabs r15, 0x1e2421a4798a328
    0x140ca9b34  mov rcx, rsi
    0x140ca9b37  mov word ptr [rsi + 0x1a64], r13w
```

### caller `0x140cb3220` FUN_140cb3220 -> call at `0x140cb3246`
```
    0x140cb321d  int3 
    0x140cb321e  int3 
    0x140cb321f  int3 
    0x140cb3220  mov qword ptr [rsp + 0x10], rbx
    0x140cb3225  mov qword ptr [rsp + 0x18], rsi
    0x140cb322a  push rdi
    0x140cb322b  sub rsp, 0x60
    0x140cb322f  cmp qword ptr [rcx + 0x1ad8], 0
    0x140cb3237  mov esi, r9d
    0x140cb323a  mov ebx, r8d
    0x140cb323d  mov rdi, rcx
    0x140cb3240  je 0x140cb336d
```

### caller `0x140cb3380` ApplyStateModifiersThenSubmit -> call at `0x140cb33bc`
```
    0x140cb338c  push r12
    0x140cb338e  push r14
    0x140cb3390  mov rbp, rsp
    0x140cb3393  sub rsp, 0x80
    0x140cb339a  cmp qword ptr [rcx + 0x1ad8], 0
    0x140cb33a2  mov ebx, r9d
    0x140cb33a5  mov r14d, r8d
    0x140cb33a8  mov r12, rdx
    0x140cb33ab  mov rdi, rcx
    0x140cb33ae  je 0x140cb3973
    0x140cb33b4  mov qword ptr [rax + 8], rsi
    0x140cb33b8  mov qword ptr [rax + 0x10], r15
```

### caller `0x140cbacc0` MoverStateMachine [mover] -> call at `0x140cbae1f`
```
    0x140cbadef  leave 
    0x140cbadf0  stosb byte ptr [rdi], al
    0x140cbadf1  mulps xmm1, xmmword ptr [rbx + 0x1ab0]
    0x140cbadf8  addps xmm2, xmm0
    0x140cbadfb  addps xmm2, xmm1
    0x140cbadfe  addps xmm2, xmmword ptr [rbx + 0x1ac0]
    0x140cbae05  movaps xmmword ptr [rsp + 0x20], xmm2
    0x140cbae0a  call 0x140c9a620
    0x140cbae0f  lea rdx, [rsp + 0x20]
    0x140cbae14  mov rcx, rdi
    0x140cbae17  call 0x140ca2520
    0x140cbae1c  mov rcx, rbx
```

### caller `0x140cbb260` MoverUpdateFrame [mover] -> call at `0x140cbb533`
```
    0x140cbb503  rol byte ptr [rax], 0
    0x140cbb506  add byte ptr [rax - 0x73], cl
    0x140cbb509  push rsp
    0x140cbb50a  and al, 0x30
    0x140cbb50c  mov dword ptr [rsi + 0xe4], r14d
    0x140cbb513  mov rcx, r12
    0x140cbb516  mov qword ptr [rsi + 0xe8], rbx
    0x140cbb51d  movups xmmword ptr [rsi + 0x250], xmm0
    0x140cbb524  mov dword ptr [rsi + 0x10d8], r14d
    0x140cbb52b  call 0x140c9e260
    0x140cbb530  mov rcx, rsi
```

### caller `0x140cbb020` FUN_140cbb020 -> call at `0x140cbb1dd`
```
    0x140cbb1c0  and dh, 0xff
    0x140cbb1c3  jae 0x140cbb1de
    0x140cbb1c5  nop 
    0x140cbb1c6  nop 
    0x140cbb1c7  nop 
    0x140cbb1c9  mov dh, 0x91
    0x140cbb1cc  sub bh, 0x5a
    0x140cbb1cf  mov bh, 0xce
    0x140cbb1d2  sub bh, 0xb9
    0x140cbb1d5  push rcx
    0x140cbb1d6  call 0x140cbc161
    0x140cbb1db  jl 0x140cbb176
```

## evidence skeleton (fill into `docs/formats/<system>.md`)

- function `0x140cbcbe0` (ApplyStateModifiers [mover]) does ...
- arguments: arg0 = ... (from the field map and the caller setup)
- state it writes: ... (the `write` rows above)
- constants: ... (the immediates/tables above; a `zero-fill` global is not one)
- open: ... (what the body needs that cannot be read here)
- unit: `fn/ApplyStateModifiers`; evidence class per `docs/provenance.md`

