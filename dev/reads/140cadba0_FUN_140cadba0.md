# read pack: FUN_140cadba0 (0x140cadba0)

Evidence pack for one reading session. Addresses and conclusions go
into `docs/formats/<system>.md`; this file stays in `dev/`.

## identity

- address   `0x140cadba0`  (469 bytes, 4 piece(s), opaque=0)
- extent    `0x140cadba0..0x140cadd75`
- unit      none
- docs      `docs/open-questions.md:9` | `0x140cadba0` | 469 | **read**, not ported: the quantized-float field reader every other member calls |
- client C  not cached - `python dev/gh_decompile.py 0x140cadba0` before reading

## callers (10)

- `0x140000000` FUN_140000000  (`jmp` at `0x140cad35d`)
- `0x140cadd80` FUN_140cadd80  (`call` at `0x140cade25`)
- `0x140cadd80` FUN_140cadd80  (`call` at `0x140cade3f`)
- `0x140cadd80` FUN_140cadd80  (`jmp` at `0x140cade6e`)
- `0x140cade80` FUN_140cade80  (`call` at `0x140cadf86`)
- `0x140cade80` FUN_140cade80  (`call` at `0x140cadfb0`)
- `0x140cade80` FUN_140cade80  (`call` at `0x140cadfd8`)
- `0x140cade80` FUN_140cade80  (`call` at `0x140cadff6`)
- `0x140cade80` FUN_140cade80  (`call` at `0x140cae00f`)
- `0x140cade80` FUN_140cade80  (`call` at `0x140cae028`)

## callees (1 function(s), 2 site(s))

- `0x1406232f0` x2 FUN_1406232f0

## field map (register dataflow: `mov`/`lea`/`add`, reset at calls and branches)

### arg0  (4 distinct member(s))
  arg0+0x018  read  4B  @0x140cadbe1
  arg0+0x01c  addr  8B  @0x140cadbd6
  arg0+0x01c  read  4B  @0x140cadbe4
  arg0+0x01c  write 4B  @0x140cadbf5

### &rip  (2 distinct member(s))
  &rip+0x2bc4f98  read  4B  @0x140cadcf3
  &rip+0x2bc503f  read  4B  @0x140cadc54

### arg0+0x18->  (1 distinct member(s))
  arg0+0x18->+0x03f  addr  4B  @0x140cadc07

### arg0+0x1c->  (1 distinct member(s))
  arg0+0x1c->+0x001  addr  4B  @0x140cadbef

### r10  (5 distinct member(s))
  r10+0x000  read  8B  @0x140cadc12 @0x140cadc81 @0x140cadd20
  r10+0x008  read  8B  @0x140cadbeb @0x140cadc5a @0x140cadcf9
  r10+0x008  write 8B  @0x140cadc1d @0x140cadc88 @0x140cadd27
  r10+0x018  read  4B  @0x140cadc3c
  r10+0x01c  addr  8B  @0x140cadc15

### r11  (2 distinct member(s))
  r11+0x000  read  4B  @0x140cadc51 @0x140cadcf0
  r11+0x000  write 4B  @0x140cadc64 @0x140cadd03

### rax  (3 distinct member(s))
  rax+0x000  read+idx 8B  @0x140cadc19 @0x140cadc84 @0x140cadd23
  rax+0x000  write+idx 4B  @0x140cadce8
  rax+0x001  addr  4B  @0x140cadc5e @0x140cadcfd

### rbp  (1 distinct member(s))
  rbp+0x000  write 4B  @0x140cadc26 @0x140cadcbd

### rdi  (1 distinct member(s))
  rdi+0x03f  addr  4B  @0x140cadc76 @0x140cadd15

### rsi  (1 distinct member(s))
  rsi-0x001  addr  4B  @0x140cadd4b

### stack  (11 distinct member(s))
  stack-0x020  write 16B  @0x140cadbae
  stack-0x010  write 16B  @0x140cadba6
  stack+0x020  read  16B  @0x140cadcd6
  stack+0x030  read  16B  @0x140cadcd1
  stack+0x050  read  8B  @0x140cadccc
  stack+0x050  write 8B  @0x140cadbda
  stack+0x058  read  8B  @0x140cadcc7
  stack+0x058  write 8B  @0x140cadc32
  stack+0x060  read  8B  @0x140cadcc2
  stack+0x060  write 8B  @0x140cadc37
  stack+0x070  read  1B  @0x140cadbd1

## globals (4)

- `0x143110768` x1 (1 read)  **raw**
    u32 ['0x3a800000', '0x3b800000', '0x44800000', '0x45800000']  f32 [0.001, 0.0039, 1024.0, 4096.0]  ascii "...:...;...D...E"
- `0x14311076c` x1 (1 read)  **raw**
    u32 ['0x3b800000', '0x44800000', '0x45800000', '0x46800000']  f32 [0.0039, 1024.0, 4096.0, 16384.0]  ascii "...;...D...E...F"
- `0x143872c80` x1 (1 addr)  **raw**
    u32 ['0x8', '0xa', '0x18', '0x0']  ascii "................"
- `0x143872c90` x1 (1 addr)  **raw**
    u32 ['0x7', '0xa', '0x18', '0x0']  ascii "................"

## immediates (135 insn, 2 calls)

top: 0x6 x9, 0x1 x5, 0x3 x2, 0x4 x2, 0x20 x2, 0x40 x2, 0x0 x1, 0xe x1
bounds/tags in 2..0x200: 0x3 0x4 0x6 0xe 0x20 0x40

## argument setup at each call site (the real types come from here)

### caller `0x140000000` FUN_140000000 -> call at `0x140cad35d`
```
    (no function covers the call site 0x140cad35d)
```

### caller `0x140cadd80` FUN_140cadd80 -> call at `0x140cade25`
```
    0x140caddf8  mov rsi, qword ptr [rsp + 0x48]
    0x140caddfd  mov rdi, qword ptr [rsp + 0x50]
    0x140cade02  add rsp, 0x30
    0x140cade06  pop r14
    0x140cade08  ret 
    0x140cade09  movss xmm1, dword ptr [r14]
    0x140cade0e  mov r8, rsi
    0x140cade11  mov qword ptr [rsp + 0x40], rbx
    0x140cade16  mov rcx, rdi
    0x140cade19  movzx ebx, r9b
    0x140cade1d  mov r9d, ebx
    0x140cade20  mov byte ptr [rsp + 0x20], 1
```

### caller `0x140cadd80` FUN_140cadd80 -> call at `0x140cade3f`
```
    0x140cade0e  mov r8, rsi
    0x140cade11  mov qword ptr [rsp + 0x40], rbx
    0x140cade16  mov rcx, rdi
    0x140cade19  movzx ebx, r9b
    0x140cade1d  mov r9d, ebx
    0x140cade20  mov byte ptr [rsp + 0x20], 1
    0x140cade25  call 0x140cadba0
    0x140cade2a  movss xmm1, dword ptr [r14 + 4]
    0x140cade30  lea r8, [rsi + 4]
    0x140cade34  mov r9d, ebx
    0x140cade37  mov byte ptr [rsp + 0x20], 1
    0x140cade3c  mov rcx, rdi
```

### caller `0x140cadd80` FUN_140cadd80 -> call at `0x140cade6e`
```
    0x140cade3c  mov rcx, rdi
    0x140cade3f  call 0x140cadba0
    0x140cade44  movss xmm1, dword ptr [r14 + 8]
    0x140cade4a  lea r8, [rsi + 8]
    0x140cade4e  mov r9d, ebx
    0x140cade51  mov byte ptr [rsp + 0x60], 1
    0x140cade56  mov rcx, rdi
    0x140cade59  mov rbx, qword ptr [rsp + 0x40]
    0x140cade5e  mov rsi, qword ptr [rsp + 0x48]
    0x140cade63  mov rdi, qword ptr [rsp + 0x50]
    0x140cade68  add rsp, 0x30
    0x140cade6c  pop r14
```

### caller `0x140cade80` FUN_140cade80 -> call at `0x140cadf86`
```
    0x140cadf5d  mov rax, qword ptr [rdi]
    0x140cadf60  mov rcx, qword ptr [rax + r10*8]
    0x140cadf64  mov qword ptr [rdi + 8], rcx
    0x140cadf68  test r8b, 1
    0x140cadf6c  je 0x140cadfe4
    0x140cadf6e  test r9b, 0x10
    0x140cadf72  je 0x140cadf96
    0x140cadf74  movss xmm1, dword ptr [rdx]
    0x140cadf78  mov r9d, r11d
    0x140cadf7b  mov r8, rbx
    0x140cadf7e  mov byte ptr [rsp + 0x20], 1
    0x140cadf83  mov rcx, rdi
```

### caller `0x140cade80` FUN_140cade80 -> call at `0x140cadfb0`
```
    0x140cadf83  mov rcx, rdi
    0x140cadf86  call 0x140cadba0
    0x140cadf8b  xor eax, eax
    0x140cadf8d  mov qword ptr [rbx + 4], rax
    0x140cadf91  jmp 0x140cae02d
    0x140cadf96  test r9b, 0x20
    0x140cadf9a  je 0x140cadfbe
    0x140cadf9c  movss xmm1, dword ptr [rdx + 4]
    0x140cadfa1  lea r8, [rbx + 4]
    0x140cadfa5  mov r9d, ebp
    0x140cadfa8  mov byte ptr [rsp + 0x20], 1
    0x140cadfad  mov rcx, rdi
```

## evidence skeleton (fill into `docs/formats/<system>.md`)

- function `0x140cadba0` (FUN_140cadba0) does ...
- arguments: arg0 = ... (from the field map and the caller setup)
- state it writes: ... (the `write` rows above)
- constants: ... (the immediates/tables above; a `zero-fill` global is not one)
- open: ... (what the body needs that cannot be read here)
- unit: `fn/<Name>`; evidence class per `docs/provenance.md`

