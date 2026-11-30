# read pack: TypeDescriptorVisitFields [reflection] (0x1421cdfd0)

Evidence pack for one reading session. Addresses and conclusions go
into `docs/formats/<system>.md`; this file stays in `dev/`.

## identity

- address   `0x1421cdfd0`  (179 bytes, 1 piece(s), opaque=0)
- extent    `0x1421cdfd0..0x1421ce083`
- unit      `fn/DescriptorVisitFields` - **inconclusive (coverage 80.0%)**
- docs      `docs/open-questions.md:1619` Measured on the descriptor walk `0x1421cdfd0`, whose visit is
- docs      `docs/tools.md:184` | `dev/verify_harness/descriptor_visit_fixture.py` | Inputs for `fn/DescriptorVisitFields` (`0x1421cdfd0`). |
- dispatch  1 memory-indirect site(s), 1 distinct slot(s) - the callee list below is only the direct half
- client C  not cached - `python dev/gh_decompile.py 0x1421cdfd0` before reading

## callers (14427)

- `0x140000000` FUN_140000000  (`jmp` at `0x140f7b32a`)
- `0x140f7b330` FUN_140f7b330  (`call` at `0x140f7b343`)
- `0x140f7b330` FUN_140f7b330  (`jmp` at `0x140f7b357`)
- `0x140f7d320` FUN_140f7d320  (`call` at `0x140f7d333`)
- `0x140f7d370` FUN_140f7d370  (`call` at `0x140f7d391`)
- `0x140f7d420` FUN_140f7d420  (`call` at `0x140f7d441`)
- `0x140f7d4d0` FUN_140f7d4d0  (`call` at `0x140f7d4f1`)
- `0x140f7d930` FUN_140f7d930  (`call` at `0x140f7d9a1`)
- `0x140f7d930` FUN_140f7d930  (`call` at `0x140f7d9c3`)
- `0x140f7ddf0` FUN_140f7ddf0  (`call` at `0x140f7de25`)
- `0x140f7ddf0` FUN_140f7ddf0  (`call` at `0x140f7de69`)
- `0x140f7ddf0` FUN_140f7ddf0  (`call` at `0x140f7de86`)
- `0x140f7e120` FUN_140f7e120  (`call` at `0x140f7e1b5`)
- `0x140f7e120` FUN_140f7e120  (`call` at `0x140f7e1d7`)
- `0x140f7e630` FUN_140f7e630  (`call` at `0x140f7e67f`)
- `0x140f7e630` FUN_140f7e630  (`call` at `0x140f7e6e6`)
- `0x140f7e630` FUN_140f7e630  (`call` at `0x140f7e705`)
- `0x140f7e630` FUN_140f7e630  (`call` at `0x140f7e715`)
- `0x140f7ebf0` FUN_140f7ebf0  (`call` at `0x140f7ec73`)
- `0x140f7ebf0` FUN_140f7ebf0  (`call` at `0x140f7ec95`)
- ... and 14407 more

## callees (1 function(s), 1 site(s))

- `0x1421ce180` x1 FUN_1421ce180

## field map (register dataflow: `mov`/`lea`/`add`, reset at calls and branches)

### arg0  (3 distinct member(s))
  arg0+0x020  read  8B  @0x1421cdfe0
  arg0+0x028  read  8B  @0x1421ce001
  arg0+0x098  read  4B  @0x1421cdff8

### arg1  (1 distinct member(s))
  arg1+0x020  read  8B  @0x1421ce057

### arg0+0x28->  (4 distinct member(s))
  arg0+0x28->+0x000  write 4B  @0x1421ce014
  arg0+0x28->+0x000  write+idx 4B  @0x1421ce018
  arg0+0x28->+0x008  read  4B  @0x1421ce020
  arg0+0x28->+0x010  read  8B  @0x1421ce023

### arg0+0x28->+0x10->  (1 distinct member(s))
  arg0+0x28->+0x10->+0x000  read  8B  @0x1421ce02a

### arg0+0x28->+0x10->+0x0->  (1 distinct member(s))
  arg0+0x28->+0x10->+0x0->+0x048  write 8B  @0x1421ce02d

### stack  (11 distinct member(s))
  stack-0x010  read  8B  @0x1421ce030
  stack-0x010  write 8B  @0x1421cdfee
  stack-0x008  read  4B  @0x1421ce035
  stack-0x008  write 4B  @0x1421ce005 @0x1421ce04b
  stack-0x004  write 1B  @0x1421cdff3
  stack+0x008  write 8B  @0x1421cdfd0
  stack+0x020  addr  8B  @0x1421ce060
  stack+0x020  write 8B  @0x1421ce065
  stack+0x028  write 4B  @0x1421ce06a
  stack+0x02c  read  1B  @0x1421ce051
  stack+0x040  read  8B  @0x1421ce078

### stack+-0x10->  (2 distinct member(s))
  stack+-0x10->+0x028  read  8B  @0x1421ce045
  stack+-0x10->+0x098  read  4B  @0x1421ce039

## globals (0)

none (the body is self-contained)

## immediates (49 insn, 3 calls)

top: 0x0 x2, 0x30 x2, 0x1 x1, 0x38 x1
bounds/tags in 2..0x200: 0x30 0x38

## argument setup at each call site (the real types come from here)

### caller `0x140000000` FUN_140000000 -> call at `0x140f7b32a`
```
    (no function covers the call site 0x140f7b32a)
```

### caller `0x140f7b330` FUN_140f7b330 -> call at `0x140f7b343`
```
    0x140f7b330  push rbx
    0x140f7b332  sub rsp, 0x20
    0x140f7b336  mov rbx, rcx
    0x140f7b339  mov rdx, rcx
    0x140f7b33c  lea rcx, [rip + 0x2cbe9fd]
```

### caller `0x140f7b330` FUN_140f7b330 -> call at `0x140f7b357`
```
    0x140f7b330  push rbx
    0x140f7b332  sub rsp, 0x20
    0x140f7b336  mov rbx, rcx
    0x140f7b339  mov rdx, rcx
    0x140f7b33c  lea rcx, [rip + 0x2cbe9fd]
    0x140f7b343  call 0x1421cdfd0
    0x140f7b348  mov rdx, rbx
    0x140f7b34b  lea rcx, [rip + 0x2cbe88e]
    0x140f7b352  add rsp, 0x20
    0x140f7b356  pop rbx
```

### caller `0x140f7d320` FUN_140f7d320 -> call at `0x140f7d333`
```
    0x140f7d320  push rbx
    0x140f7d322  sub rsp, 0x20
    0x140f7d326  mov rbx, rcx
    0x140f7d329  mov rdx, rcx
    0x140f7d32c  lea rcx, [rip + 0x2cbd17d]
```

### caller `0x140f7d370` FUN_140f7d370 -> call at `0x140f7d391`
```
    0x140f7d370  mov qword ptr [rsp + 8], rbx
    0x140f7d375  mov qword ptr [rsp + 0x10], rbp
    0x140f7d37a  mov qword ptr [rsp + 0x18], rsi
    0x140f7d37f  push rdi
    0x140f7d380  sub rsp, 0x20
    0x140f7d384  mov rsi, rcx
    0x140f7d387  mov rdx, rcx
    0x140f7d38a  lea rcx, [rip + 0x2cbce5f]
```

### caller `0x140f7d420` FUN_140f7d420 -> call at `0x140f7d441`
```
    0x140f7d420  mov qword ptr [rsp + 8], rbx
    0x140f7d425  mov qword ptr [rsp + 0x10], rbp
    0x140f7d42a  mov qword ptr [rsp + 0x18], rsi
    0x140f7d42f  push rdi
    0x140f7d430  sub rsp, 0x20
    0x140f7d434  mov rsi, rcx
    0x140f7d437  mov rdx, rcx
    0x140f7d43a  lea rcx, [rip + 0x2cbcf0f]
```

## evidence skeleton (fill into `docs/formats/<system>.md`)

- function `0x1421cdfd0` (TypeDescriptorVisitFields [reflection]) does ...
- arguments: arg0 = ... (from the field map and the caller setup)
- state it writes: ... (the `write` rows above)
- constants: ... (the immediates/tables above; a `zero-fill` global is not one)
- open: ... (what the body needs that cannot be read here)
- unit: `fn/DescriptorVisitFields`; evidence class per `docs/provenance.md`

