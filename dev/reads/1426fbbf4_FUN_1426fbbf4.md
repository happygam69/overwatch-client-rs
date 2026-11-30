# read pack: FUN_1426fbbf4 (0x1426fbbf4)

Evidence pack for one reading session. Addresses and conclusions go
into `docs/formats/<system>.md`; this file stays in `dev/`.

## identity

- address   `0x1426fbbf4`  (150 bytes, 1 piece(s), opaque=0)
- extent    `0x1426fbbf4..0x1426fbc8a`
- unit      none
- client C  not cached - `python dev/gh_decompile.py 0x1426fbbf4` before reading

## callers (18)

- `0x1426e64bc` FUN_1426e64bc  (`call` at `0x1426e6622`)
- `0x1426e64bc` FUN_1426e64bc  (`call` at `0x1426e6669`)
- `0x1426e64bc` FUN_1426e64bc  (`call` at `0x1426e66e9`)
- `0x1426e64bc` FUN_1426e64bc  (`call` at `0x1426e67ca`)
- `0x1426ea1dc` FUN_1426ea1dc  (`call` at `0x1426ea4d1`)
- `0x1426ea8cc` FUN_1426ea8cc  (`call` at `0x1426ea9b1`)
- `0x1426ecb6c` FUN_1426ecb6c  (`call` at `0x1426ecc54`)
- `0x1426f040c` FUN_1426f040c  (`call` at `0x1426f0460`)
- `0x1426f040c` FUN_1426f040c  (`call` at `0x1426f04a1`)
- `0x1426f4698` FUN_1426f4698  (`call` at `0x1426f47de`)
- `0x1426f7ba0` FUN_1426f7ba0  (`call` at `0x1426f7e37`)
- `0x1426fa2a8` FUN_1426fa2a8  (`call` at `0x1426fa3a8`)
- `0x1426fa2a8` FUN_1426fa2a8  (`call` at `0x1426fa3f3`)
- `0x1426fac50` FUN_1426fac50  (`call` at `0x1426face0`)
- `0x1426fac50` FUN_1426fac50  (`call` at `0x1426fad37`)
- `0x1426fd8a4` FUN_1426fd8a4  (`call` at `0x1426fd91f`)
- `0x1426fd8a4` FUN_1426fd8a4  (`call` at `0x1426fd958`)
- `0x142703ad4` FUN_142703ad4  (`call` at `0x142703bf3`)

## callees (1 function(s), 1 site(s))

- `0x142f2d570` x1 FUN_142f2d570

## field map (register dataflow: `mov`/`lea`/`add`, reset at calls and branches)

### arg0  (2 distinct member(s))
  arg0-0xfde8  addr  4B  @0x1426fbbf6
  arg0-0xc42c  addr  4B  @0x1426fbc10

### stack  (4 distinct member(s))
  stack+0x040  read  8B  @0x1426fbc68
  stack+0x040  write 8B  @0x1426fbc7d
  stack+0x048  read  8B  @0x1426fbc60
  stack+0x048  write 8B  @0x1426fbc75

## globals (1)

- `0x142f2d570` x1 (1 read)  **raw**
    u32 ['0x3842b90', '0x0', '0x3842b7e', '0x0']  ascii ".+......~+......"

## immediates (39 insn, 0 calls)

top: 0x1 x1, 0x7 x1, 0x9 x1, 0x2a x1, 0x2a7 x1, 0xc435 x1, 0xd698 x1, 0xdea9 x1, 0xdeb3 x1, 0xfde8 x1, 0xfde9 x1
bounds/tags in 2..0x200: 0x7 0x9 0x2a

## argument setup at each call site (the real types come from here)

### caller `0x1426e64bc` FUN_1426e64bc -> call at `0x1426e6622`
```
    0x1426e65f7  mov rsi, rax
    0x1426e65fa  sub rsi, r8
    0x1426e65fd  sar rsi, 1
    0x1426e6600  inc rsi
    0x1426e6603  lea rax, [rbp - 0x29]
    0x1426e6607  mov qword ptr [rsp + 0x38], rax
    0x1426e660c  mov qword ptr [rsp + 0x30], r15
    0x1426e6611  mov dword ptr [rsp + 0x28], esi
    0x1426e6615  mov qword ptr [rsp + 0x20], r14
    0x1426e661a  mov r9d, esi
    0x1426e661d  xor edx, edx
    0x1426e661f  mov ecx, r10d
```

### caller `0x1426e64bc` FUN_1426e64bc -> call at `0x1426e6669`
```
    0x1426e6638  cmp byte ptr [r14 + rcx - 1], r15b
    0x1426e663d  cmovne rbx, rcx
    0x1426e6641  jmp 0x1426e67ec
    0x1426e6646  lea rax, [rbp - 0x29]
    0x1426e664a  mov qword ptr [rsp + 0x38], rax
    0x1426e664f  mov qword ptr [rsp + 0x30], r15
    0x1426e6654  mov dword ptr [rsp + 0x28], esi
    0x1426e6658  mov qword ptr [rsp + 0x20], r14
    0x1426e665d  or rbx, 0xffffffffffffffff
    0x1426e6661  mov r9d, ebx
    0x1426e6664  xor edx, edx
    0x1426e6666  mov ecx, r10d
```

### caller `0x1426e64bc` FUN_1426e64bc -> call at `0x1426e66e9`
```
    0x1426e66b9  cmp eax, r12d
    0x1426e66bc  cmovg eax, r12d
    0x1426e66c0  lea r8, [rbp - 0x29]
    0x1426e66c4  mov qword ptr [rsp + 0x38], r8
    0x1426e66c9  mov qword ptr [rsp + 0x30], r15
    0x1426e66ce  mov dword ptr [rsp + 0x28], eax
    0x1426e66d2  lea rax, [rbp + 0x17]
    0x1426e66d6  mov qword ptr [rsp + 0x20], rax
    0x1426e66db  mov r9d, 1
    0x1426e66e1  mov r8, rdx
    0x1426e66e4  xor edx, edx
    0x1426e66e6  mov ecx, dword ptr [rcx + 0xc]
```

### caller `0x1426e64bc` FUN_1426e64bc -> call at `0x1426e67ca`
```
    0x1426e679c  or rdi, 0xffffffffffffffff
    0x1426e67a0  jmp 0x1426e67ef
    0x1426e67a2  lea rax, [rbp - 0x29]
    0x1426e67a6  mov qword ptr [rsp + 0x38], rax
    0x1426e67ab  mov qword ptr [rsp + 0x30], r15
    0x1426e67b0  mov dword ptr [rsp + 0x28], r15d
    0x1426e67b5  mov qword ptr [rsp + 0x20], r15
    0x1426e67ba  or rbx, 0xffffffffffffffff
    0x1426e67be  mov r9d, ebx
    0x1426e67c1  mov r8, qword ptr [rbp - 0x21]
    0x1426e67c5  xor edx, edx
    0x1426e67c7  mov ecx, r10d
```

### caller `0x1426ea1dc` FUN_1426ea1dc -> call at `0x1426ea4d1`
```
    0x1426ea49d  je 0x1426ea692
    0x1426ea4a3  mov ecx, dword ptr [rbp - 0x59]
    0x1426ea4a6  lea rax, [rbp + 0x17]
    0x1426ea4aa  xor ebx, ebx
    0x1426ea4ac  lea r8, [rsp + 0x44]
    0x1426ea4b1  mov qword ptr [rsp + 0x38], rbx
    0x1426ea4b6  lea rsi, [rdi + 1]
    0x1426ea4ba  mov qword ptr [rsp + 0x30], rbx
    0x1426ea4bf  mov r9d, r15d
    0x1426ea4c2  mov dword ptr [rsp + 0x28], 5
    0x1426ea4ca  xor edx, edx
    0x1426ea4cc  mov qword ptr [rsp + 0x20], rax
```

### caller `0x1426ea8cc` FUN_1426ea8cc -> call at `0x1426ea9b1`
```
    0x1426ea976  and qword ptr [rsp + 0x38], 0
    0x1426ea97c  lea rcx, [rsp + 0x50]
    0x1426ea981  and qword ptr [rsp + 0x30], 0
    0x1426ea987  lea r8, [rsp + 0x50]
    0x1426ea98c  sub rax, rcx
    0x1426ea98f  mov dword ptr [rsp + 0x28], 0xd55
    0x1426ea997  lea rcx, [rsp + 0x700]
    0x1426ea99f  sar rax, 1
    0x1426ea9a2  mov qword ptr [rsp + 0x20], rcx
    0x1426ea9a7  mov r9d, eax
    0x1426ea9aa  mov ecx, 0xfde9
    0x1426ea9af  xor edx, edx
```

## evidence skeleton (fill into `docs/formats/<system>.md`)

- function `0x1426fbbf4` (FUN_1426fbbf4) does ...
- arguments: arg0 = ... (from the field map and the caller setup)
- state it writes: ... (the `write` rows above)
- constants: ... (the immediates/tables above; a `zero-fill` global is not one)
- open: ... (what the body needs that cannot be read here)
- unit: `fn/<Name>`; evidence class per `docs/provenance.md`

