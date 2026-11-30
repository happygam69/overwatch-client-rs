# read pack: FUN_142cfd1e0 (0x142cfd1e0)

Evidence pack for one reading session. Addresses and conclusions go
into `docs/formats/<system>.md`; this file stays in `dev/`.

## identity

- address   `0x142cfd1e0`  (51 bytes, 1 piece(s), opaque=0)
- extent    `0x142cfd1e0..0x142cfd213`
- unit      none
- client C  not cached - `python dev/gh_decompile.py 0x142cfd1e0` before reading

## callers (8)

- `0x142cc3050` DmWorldInvDt0Writer [domino]  (`call` at `0x142cc313a`)
- `0x142cc3050` DmWorldInvDt0Writer [domino]  (`call` at `0x142cc3180`)
- `0x142cc3050` DmWorldInvDt0Writer [domino]  (`call` at `0x142cc31cb`)
- `0x142cc3220` FUN_142cc3220  (`call` at `0x142cc332b`)
- `0x142cc3220` FUN_142cc3220  (`call` at `0x142cc336c`)
- `0x142cc3220` FUN_142cc3220  (`call` at `0x142cc35d1`)
- `0x142ce8870` FUN_142ce8870  (`call` at `0x142ce9c66`)
- `0x142ce8870` FUN_142ce8870  (`call` at `0x142cea70e`)

## callees (2 function(s), 2 site(s))

- `0x141c4efa0` x1 FUN_141c4efa0
- `0x1426949e0` x1 FUN_1426949e0

## field map (register dataflow: `mov`/`lea`/`add`, reset at calls and branches)

### arg0  (1 distinct member(s))
  arg0+0x000  read  8B  @0x142cfd1e6

## globals (1)

- `0x142f87f28` x1 (1 read)  **raw**
    u32 ['0xa0b5ed8d', '0x3eb0c6f7', '0x4065f930', '0x1']  f32 [-0.0, 0.3453, 3.5933, 0.0]  ascii ".......>0.e@...."

## immediates (14 insn, 2 calls)

top: 0x20 x2
bounds/tags in 2..0x200: 0x20

## argument setup at each call site (the real types come from here)

### caller `0x142cc3050` DmWorldInvDt0Writer [domino] -> call at `0x142cc313a`
```
    0x142cc30ff  andps xmm0, xmm1
    0x142cc3102  andnps xmm1, xmmword ptr [rip + 0x2c18f7]
    0x142cc3109  orps xmm0, xmm1
    0x142cc310c  movaps xmmword ptr [rsp + 0x30], xmm0
    0x142cc3111  movss xmm0, dword ptr [rbx + 0x198]
    0x142cc3119  shufps xmm0, xmm0, 0
    0x142cc311d  mulps xmm0, xmm6
    0x142cc3120  movaps xmmword ptr [rsp + 0x40], xmm0
    0x142cc3125  call 0x142cfd1c0
    0x142cc312a  mov rcx, rbx
    0x142cc312d  call 0x142cbe9a0
    0x142cc3132  lea rcx, [rsp + 0x90]
```

### caller `0x142cc3050` DmWorldInvDt0Writer [domino] -> call at `0x142cc3180`
```
    0x142cc314d  je 0x142cc3191
    0x142cc314f  movaps xmm0, xmm1
    0x142cc3152  cmpltps xmm0, xmm6
    0x142cc3156  movmskps eax, xmm0
    0x142cc3159  cmp eax, 0xf
    0x142cc315c  jne 0x142cc3191
    0x142cc315e  lea rcx, [rsp + 0x90]
    0x142cc3166  call 0x142cfd1c0
    0x142cc316b  lea rdx, [rsp + 0x20]
    0x142cc3170  mov rcx, rbx
    0x142cc3173  call 0x142cc18c0
    0x142cc3178  lea rcx, [rsp + 0x90]
```

### caller `0x142cc3050` DmWorldInvDt0Writer [domino] -> call at `0x142cc31cb`
```
    0x142cc3198  je 0x142cc31dc
    0x142cc319a  movaps xmm0, xmm1
    0x142cc319d  cmpltps xmm0, xmm6
    0x142cc31a1  movmskps eax, xmm0
    0x142cc31a4  cmp eax, 0xf
    0x142cc31a7  jne 0x142cc31dc
    0x142cc31a9  lea rcx, [rsp + 0x90]
    0x142cc31b1  call 0x142cfd1c0
    0x142cc31b6  lea rdx, [rsp + 0x20]
    0x142cc31bb  mov rcx, rbx
    0x142cc31be  call 0x142cc2ae0
    0x142cc31c3  lea rcx, [rsp + 0x90]
```

### caller `0x142cc3220` FUN_142cc3220 -> call at `0x142cc332b`
```
    0x142cc32ee  andnps xmm1, xmmword ptr [rip + 0x2c170b]
    0x142cc32f5  orps xmm0, xmm1
    0x142cc32f8  movaps xmmword ptr [rsp + 0x60], xmm0
    0x142cc32fd  movss xmm0, dword ptr [r14 + 0x198]
    0x142cc3306  shufps xmm0, xmm0, 0
    0x142cc330a  mulps xmm0, xmm6
    0x142cc330d  minps xmm0, xmmword ptr [rip + 0x9297ac]
    0x142cc3314  movaps xmmword ptr [rsp + 0x70], xmm0
    0x142cc3319  call 0x142cfd1c0
    0x142cc331e  mov rcx, r14
    0x142cc3321  call 0x142cc0b50
    0x142cc3326  lea rcx, [rsp + 0x38]
```

### caller `0x142cc3220` FUN_142cc3220 -> call at `0x142cc336c`
```
    0x142cc333f  je 0x142cc337b
    0x142cc3341  movaps xmm0, xmm1
    0x142cc3344  cmpltps xmm0, xmm6
    0x142cc3348  movmskps eax, xmm0
    0x142cc334b  cmp eax, 0xf
    0x142cc334e  jne 0x142cc337b
    0x142cc3350  lea rcx, [rsp + 0x28]
    0x142cc3355  call 0x142cfd1c0
    0x142cc335a  lea rdx, [rsp + 0x50]
    0x142cc335f  mov rcx, r14
    0x142cc3362  call 0x142cc1c80
    0x142cc3367  lea rcx, [rsp + 0x28]
```

### caller `0x142cc3220` FUN_142cc3220 -> call at `0x142cc35d1`
```
    0x142cc35a4  je 0x142cc35e2
    0x142cc35a6  movaps xmm0, xmm1
    0x142cc35a9  cmpltps xmm0, xmm6
    0x142cc35ad  movmskps eax, xmm0
    0x142cc35b0  cmp eax, 0xf
    0x142cc35b3  jne 0x142cc35e2
    0x142cc35b5  lea rcx, [rsp + 0x30]
    0x142cc35ba  call 0x142cfd1c0
    0x142cc35bf  lea rdx, [rsp + 0x50]
    0x142cc35c4  mov rcx, r14
    0x142cc35c7  call 0x142cc2ae0
    0x142cc35cc  lea rcx, [rsp + 0x30]
```

## evidence skeleton (fill into `docs/formats/<system>.md`)

- function `0x142cfd1e0` (FUN_142cfd1e0) does ...
- arguments: arg0 = ... (from the field map and the caller setup)
- state it writes: ... (the `write` rows above)
- constants: ... (the immediates/tables above; a `zero-fill` global is not one)
- open: ... (what the body needs that cannot be read here)
- unit: `fn/<Name>`; evidence class per `docs/provenance.md`

