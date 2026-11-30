# read pack: FUN_141ceade0 (0x141ceade0)

Evidence pack for one reading session. Addresses and conclusions go
into `docs/formats/<system>.md`; this file stays in `dev/`.

## identity

- address   `0x141ceade0`  (59 bytes, 1 piece(s), opaque=0)
- extent    `0x141ceade0..0x141ceae1b`
- unit      none
- client C  not cached - `python dev/gh_decompile.py 0x141ceade0` before reading

## callers (18)

- `0x141ce8350` FUN_141ce8350  (`call` at `0x141ce85f4`)
- `0x141ce9530` FUN_141ce9530  (`call` at `0x141ce9848`)
- `0x141cea0b0` FUN_141cea0b0  (`call` at `0x141cea36e`)
- `0x141ceae20` FUN_141ceae20  (`call` at `0x141ceb134`)
- `0x141ceb280` FUN_141ceb280  (`call` at `0x141ceb55c`)
- `0x141ceb680` FUN_141ceb680  (`call` at `0x141ceb957`)
- `0x141ceb680` FUN_141ceb680  (`call` at `0x141cebbcf`)
- `0x141ceb680` FUN_141ceb680  (`call` at `0x141cebe68`)
- `0x141cec760` FUN_141cec760  (`call` at `0x141ceca26`)
- `0x141cec760` FUN_141cec760  (`call` at `0x141cecc9b`)
- `0x141cece10` FUN_141cece10  (`call` at `0x141ced10f`)
- `0x141ced590` FUN_141ced590  (`call` at `0x141cedc12`)
- `0x141cedd90` FUN_141cedd90  (`call` at `0x141cee044`)
- `0x141d86550` FUN_141d86550  (`call` at `0x141d88097`)
- `0x141d86550` FUN_141d86550  (`call` at `0x141d8839e`)
- `0x141d88ab0` FUN_141d88ab0  (`call` at `0x141d8a60c`)
- `0x141d88ab0` FUN_141d88ab0  (`call` at `0x141d8a921`)
- `0x141d88ab0` FUN_141d88ab0  (`call` at `0x141d8acdb`)

## callees (1 function(s), 1 site(s))

- `0x1420b3520` x1 FUN_1420b3520

## field map (register dataflow: `mov`/`lea`/`add`, reset at calls and branches)

### arg0  (1 distinct member(s))
  arg0+0x140  read  16B  @0x141ceadf5

### arg1  (1 distinct member(s))
  arg1+0x000  write 16B  @0x141ceadfe

### rbx  (1 distinct member(s))
  rbx+0x000  write 16B  @0x141ceae10

## globals (0)

none (the body is self-contained)

## immediates (20 insn, 1 calls)

top: 0x20 x3, 0x0 x1, 0x1 x1, 0x9 x1, 0x4a x1
bounds/tags in 2..0x200: 0x9 0x20 0x4a

## argument setup at each call site (the real types come from here)

### caller `0x141ce8350` FUN_141ce8350 -> call at `0x141ce85f4`
```
    0x141ce85c9  mov rcx, r10
    0x141ce85cc  call 0x141ce7cc0
    0x141ce85d1  jmp 0x141ce85f9
    0x141ce85d3  movss xmm1, dword ptr [r11 + 0x28]
    0x141ce85d9  xorps xmm0, xmm0
    0x141ce85dc  comiss xmm1, xmm0
    0x141ce85df  jbe 0x141ce8601
    0x141ce85e1  movaps xmm0, xmm1
    0x141ce85e4  jmp 0x141ce83fd
    0x141ce85e9  mov r8d, eax
    0x141ce85ec  lea rdx, [rsp + 0x30]
    0x141ce85f1  mov rcx, r10
```

### caller `0x141ce9530` FUN_141ce9530 -> call at `0x141ce9848`
```
    0x141ce981a  lea rdx, [rbp - 0x30]
    0x141ce981e  mov rcx, rbx
    0x141ce9821  call 0x141ce7cc0
    0x141ce9826  jmp 0x141ce984d
    0x141ce9828  movss xmm0, dword ptr [r14 + 0x28]
    0x141ce982e  comiss xmm0, xmm7
    0x141ce9831  jbe 0x141ce9961
    0x141ce9837  shufps xmm0, xmm0, 0
    0x141ce983b  movaps xmmword ptr [rbp - 0x30], xmm0
    0x141ce983f  jmp 0x141ce985c
    0x141ce9841  lea rdx, [rbp - 0x30]
    0x141ce9845  mov rcx, rbx
```

### caller `0x141cea0b0` FUN_141cea0b0 -> call at `0x141cea36e`
```
    0x141cea341  mov qword ptr [rsp + 0x20], rdi
    0x141cea346  lea rdx, [rbp - 0x50]
    0x141cea34a  mov rcx, rbx
    0x141cea34d  call 0x141ce7cc0
    0x141cea352  jmp 0x141cea373
    0x141cea354  movss xmm0, dword ptr [r14 + 0x28]
    0x141cea35a  comiss xmm0, xmm7
    0x141cea35d  jbe 0x141cea37b
    0x141cea35f  jmp 0x141cea194
    0x141cea364  mov r8d, eax
    0x141cea367  lea rdx, [rbp - 0x50]
    0x141cea36b  mov rcx, rbx
```

### caller `0x141ceae20` FUN_141ceae20 -> call at `0x141ceb134`
```
    0x141ceb106  lea rdx, [rbp - 0x30]
    0x141ceb10a  mov rcx, rbx
    0x141ceb10d  call 0x141ce7cc0
    0x141ceb112  jmp 0x141ceb139
    0x141ceb114  movss xmm0, dword ptr [r14 + 0x28]
    0x141ceb11a  comiss xmm0, xmm7
    0x141ceb11d  jbe 0x141ceb1e1
    0x141ceb123  shufps xmm0, xmm0, 0
    0x141ceb127  movaps xmmword ptr [rbp - 0x30], xmm0
    0x141ceb12b  jmp 0x141ceb147
    0x141ceb12d  lea rdx, [rbp - 0x30]
    0x141ceb131  mov rcx, rbx
```

### caller `0x141ceb280` FUN_141ceb280 -> call at `0x141ceb55c`
```
    0x141ceb531  mov rcx, rbx
    0x141ceb534  call 0x141ce7cc0
    0x141ceb539  jmp 0x141ceb561
    0x141ceb53b  movss xmm1, dword ptr [r11 + 0x28]
    0x141ceb541  xorps xmm0, xmm0
    0x141ceb544  comiss xmm1, xmm0
    0x141ceb547  jbe 0x141ceb569
    0x141ceb549  movaps xmm0, xmm1
    0x141ceb54c  jmp 0x141ceb344
    0x141ceb551  mov r8d, eax
    0x141ceb554  lea rdx, [rsp + 0x30]
    0x141ceb559  mov rcx, rbx
```

### caller `0x141ceb680` FUN_141ceb680 -> call at `0x141ceb957`
```
    0x141ceb92b  mov rcx, rbx
    0x141ceb92e  call 0x141ce7cc0
    0x141ceb933  jmp 0x141ceb95c
    0x141ceb935  movss xmm0, dword ptr [rsi + 0x28]
    0x141ceb93a  comiss xmm0, xmm7
    0x141ceb93d  jbe 0x141cebe75
    0x141ceb943  shufps xmm0, xmm0, 0
    0x141ceb947  movaps xmmword ptr [rbp - 0x50], xmm0
    0x141ceb94b  jmp 0x141ceb964
    0x141ceb94d  mov r8d, eax
    0x141ceb950  lea rdx, [rbp - 0x50]
    0x141ceb954  mov rcx, rbx
```

## evidence skeleton (fill into `docs/formats/<system>.md`)

- function `0x141ceade0` (FUN_141ceade0) does ...
- arguments: arg0 = ... (from the field map and the caller setup)
- state it writes: ... (the `write` rows above)
- constants: ... (the immediates/tables above; a `zero-fill` global is not one)
- open: ... (what the body needs that cannot be read here)
- unit: `fn/<Name>`; evidence class per `docs/provenance.md`

