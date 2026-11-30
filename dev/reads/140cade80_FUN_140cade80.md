# read pack: FUN_140cade80 (0x140cade80)

Evidence pack for one reading session. Addresses and conclusions go
into `docs/formats/<system>.md`; this file stays in `dev/`.

## identity

- address   `0x140cade80`  (452 bytes, 1 piece(s), opaque=0)
- extent    `0x140cade80..0x140cae044`
- unit      none
- docs      `docs/formats/mover-bitstream.md:96` `0x140cade80` reads six fields of one record through the float reader;
- docs      `docs/open-questions.md:18` sibling reader `0x140cade80` (six field reads of one record, then a bounds
- client C  not cached - `python dev/gh_decompile.py 0x140cade80` before reading

## callers (2)

- `0x140ca28c0` FUN_140ca28c0  (`call` at `0x140ca2bc2`)
- `0x140ca28c0` FUN_140ca28c0  (`call` at `0x140ca2c29`)

## callees (1 function(s), 6 site(s))

- `0x140cadba0` x6 ReadQuantizedFloat [mover]

## field map (register dataflow: `mov`/`lea`/`add`, reset at calls and branches)

### arg0  (6 distinct member(s))
  arg0+0x000  read  8B  @0x140cadece
  arg0+0x008  read  8B  @0x140cadea6
  arg0+0x008  write 8B  @0x140caded5
  arg0+0x018  read  4B  @0x140cade9c
  arg0+0x01c  read  4B  @0x140cade9f
  arg0+0x01c  write 4B  @0x140cadeb0

### arg1  (3 distinct member(s))
  arg1+0x000  read  4B  @0x140cadedf @0x140cadf74 @0x140cadfe4
  arg1+0x004  read  4B  @0x140cadee3 @0x140cadf9c
  arg1+0x008  read  4B  @0x140cadee9 @0x140cadfc4

### arg2  (3 distinct member(s))
  arg2+0x000  write 4B  @0x140cadee1
  arg2+0x004  write 4B  @0x140cadee6
  arg2+0x008  write 4B  @0x140cadeec

### arg0+0x0->  (1 distinct member(s))
  arg0+0x0->+0x000  read+idx 8B  @0x140caded1

### arg0+0x18->  (1 distinct member(s))
  arg0+0x18->+0x03f  addr  4B  @0x140cadec3

### arg0+0x1c->  (1 distinct member(s))
  arg0+0x1c->+0x001  addr  4B  @0x140cadeaa

### r15  (1 distinct member(s))
  r15+0x03f  addr  4B  @0x140cadf51

### rax  (2 distinct member(s))
  rax+0x000  read+idx 8B  @0x140cadf60
  rax+0x001  addr  4B  @0x140cadf38

### rbx  (6 distinct member(s))
  rbx+0x000  write 4B  @0x140cadfb7
  rbx+0x000  write 8B  @0x140cadfdf
  rbx+0x004  addr  8B  @0x140cadfa1 @0x140cae000
  rbx+0x004  write 8B  @0x140cadf8d
  rbx+0x008  addr  8B  @0x140cadfc9 @0x140cae019
  rbx+0x008  write 4B  @0x140cadfb9

### rdi  (6 distinct member(s))
  rdi+0x000  read  8B  @0x140cadf5d
  rdi+0x008  read  8B  @0x140cadf34
  rdi+0x008  write 8B  @0x140cadf64
  rdi+0x018  read  4B  @0x140cadf24
  rdi+0x01c  read  4B  @0x140cadf28
  rdi+0x01c  write 4B  @0x140cadf3e

### rsi  (2 distinct member(s))
  rsi+0x004  read  4B  @0x140cadffb
  rsi+0x008  read  4B  @0x140cae014

### stack  (9 distinct member(s))
  stack+0x018  write 8B  @0x140cade80
  stack+0x020  write 1B  @0x140cadf7e @0x140cadfa8 @0x140cadfd0 +3
  stack+0x030  read  8B  @0x140cadeef
  stack+0x040  read  1B  @0x140cade8c
  stack+0x050  read  8B  @0x140cae02d
  stack+0x050  write 8B  @0x140cadefc
  stack+0x058  read  8B  @0x140cae032
  stack+0x058  write 8B  @0x140cadf07
  stack+0x060  read  8B  @0x140cae037

## globals (0)

none (the body is self-contained)

## immediates (136 insn, 6 calls)

top: 0x1 x8, 0x6 x6, 0x30 x3, 0x0 x1, 0x3 x1, 0x5 x1, 0x9 x1, 0x10 x1, 0x20 x1, 0x40 x1, 0x70 x1
bounds/tags in 2..0x200: 0x3 0x5 0x6 0x9 0x10 0x20 0x30 0x40 0x70

## argument setup at each call site (the real types come from here)

### caller `0x140ca28c0` FUN_140ca28c0 -> call at `0x140ca2bc2`
```
    0x140ca2b97  jne 0x140ca2ba2
    0x140ca2b99  test bpl, bpl
    0x140ca2b9c  jne 0x140ca2ba2
    0x140ca2b9e  or r9d, 4
    0x140ca2ba2  movups xmm0, xmmword ptr [rdi + 0x70]
    0x140ca2ba6  lea r8, [rsp + 0x40]
    0x140ca2bab  test r15, r15
    0x140ca2bae  movaps xmmword ptr [rsp + 0x40], xmm0
    0x140ca2bb3  mov rdx, r13
    0x140ca2bb6  mov byte ptr [rsp + 0x20], 0
    0x140ca2bbb  cmovne rdx, r15
    0x140ca2bbf  mov rcx, rbx
```

### caller `0x140ca28c0` FUN_140ca28c0 -> call at `0x140ca2c29`
```
    0x140ca2bf4  mov rdx, r13
    0x140ca2bf7  movzx r9d, bpl
    0x140ca2bfb  mov byte ptr [rsp + 0x20], 1
    0x140ca2c00  mov rcx, rbx
    0x140ca2c03  call 0x140cadd80
    0x140ca2c08  test r12d, r12d
    0x140ca2c0b  je 0x140ca2c2e
    0x140ca2c0d  lea r8, [rdi + 0x430]
    0x140ca2c14  mov byte ptr [rsp + 0x20], 1
    0x140ca2c19  lea rdx, [rsi + 0x430]
    0x140ca2c20  mov r9d, 0x21
    0x140ca2c26  mov rcx, rbx
```

## evidence skeleton (fill into `docs/formats/<system>.md`)

- function `0x140cade80` (FUN_140cade80) does ...
- arguments: arg0 = ... (from the field map and the caller setup)
- state it writes: ... (the `write` rows above)
- constants: ... (the immediates/tables above; a `zero-fill` global is not one)
- open: ... (what the body needs that cannot be read here)
- unit: `fn/<Name>`; evidence class per `docs/provenance.md`

