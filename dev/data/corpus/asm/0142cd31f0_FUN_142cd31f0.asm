; 0x142cd31f0..0x142cd3592 linear .pdata disassembly
0000000142cd31f0  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142cd31f5  48896c2410           mov      qword ptr [rsp + 0x10], rbp
0000000142cd31fa  4889742418           mov      qword ptr [rsp + 0x18], rsi
0000000142cd31ff  48897c2420           mov      qword ptr [rsp + 0x20], rdi
0000000142cd3204  4156                 push     r14
0000000142cd3206  4883ec60             sub      rsp, 0x60
0000000142cd320a  410f105010           movups   xmm2, xmmword ptr [r8 + 0x10]
0000000142cd320f  498bf0               mov      rsi, r8
0000000142cd3212  f20f106220           movsd    xmm4, qword ptr [rdx + 0x20]
0000000142cd3217  488bfa               mov      rdi, rdx
0000000142cd321a  f30f104228           movss    xmm0, dword ptr [rdx + 0x28]
0000000142cd321f  488bd9               mov      rbx, rcx
0000000142cd3222  0f16e0               movlhps  xmm4, xmm0
0000000142cd3225  0f29742450           movaps   xmmword ptr [rsp + 0x50], xmm6
0000000142cd322a  0f297c2440           movaps   xmmword ptr [rsp + 0x40], xmm7
0000000142cd322f  0f28fb               movaps   xmm7, xmm3
0000000142cd3232  0f28f7               movaps   xmm6, xmm7
0000000142cd3235  0f28da               movaps   xmm3, xmm2
0000000142cd3238  0fc6dac9             shufps   xmm3, xmm2, 0xc9
0000000142cd323c  0fc6f600             shufps   xmm6, xmm6, 0
0000000142cd3240  0f28c3               movaps   xmm0, xmm3
0000000142cd3243  0f59e6               mulps    xmm4, xmm6
0000000142cd3246  0f59c4               mulps    xmm0, xmm4
0000000142cd3249  0f28cc               movaps   xmm1, xmm4
0000000142cd324c  0fc6ccc9             shufps   xmm1, xmm4, 0xc9
0000000142cd3250  0f59ca               mulps    xmm1, xmm2
0000000142cd3253  0f5cc8               subps    xmm1, xmm0
0000000142cd3256  0f28c2               movaps   xmm0, xmm2
0000000142cd3259  0fc6c2ff             shufps   xmm0, xmm2, 0xff
0000000142cd325d  0f59c4               mulps    xmm0, xmm4
0000000142cd3260  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cd3264  0f58c1               addps    xmm0, xmm1
0000000142cd3267  0f28c8               movaps   xmm1, xmm0
0000000142cd326a  0fc6c8c9             shufps   xmm1, xmm0, 0xc9
0000000142cd326e  0f59ca               mulps    xmm1, xmm2
0000000142cd3271  0f59c3               mulps    xmm0, xmm3
0000000142cd3274  0f5cc8               subps    xmm1, xmm0
0000000142cd3277  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cd327b  0f58c9               addps    xmm1, xmm1
0000000142cd327e  0f58cc               addps    xmm1, xmm4
0000000142cd3281  410f5808             addps    xmm1, xmmword ptr [r8]
0000000142cd3285  0f1109               movups   xmmword ptr [rcx], xmm1
0000000142cd3288  0f28cf               movaps   xmm1, xmm7
0000000142cd328b  448b722c             mov      r14d, dword ptr [rdx + 0x2c]
0000000142cd328f  44897130             mov      dword ptr [rcx + 0x30], r14d
0000000142cd3293  8b4230               mov      eax, dword ptr [rdx + 0x30]
0000000142cd3296  f30f59cf             mulss    xmm1, xmm7
0000000142cd329a  894134               mov      dword ptr [rcx + 0x34], eax
0000000142cd329d  8b4234               mov      eax, dword ptr [rdx + 0x34]
0000000142cd32a0  894138               mov      dword ptr [rcx + 0x38], eax
0000000142cd32a3  0f28c1               movaps   xmm0, xmm1
0000000142cd32a6  f30f59c7             mulss    xmm0, xmm7
0000000142cd32aa  f30f594238           mulss    xmm0, dword ptr [rdx + 0x38]
0000000142cd32af  f30f11413c           movss    dword ptr [rcx + 0x3c], xmm0
0000000142cd32b4  f30f594a3c           mulss    xmm1, dword ptr [rdx + 0x3c]
0000000142cd32b9  f30f59056f9c9100     mulss    xmm0, dword ptr [rip + 0x919c6f]
0000000142cd32c1  f30f114940           movss    dword ptr [rcx + 0x40], xmm1
0000000142cd32c6  f30f100da27a3800     movss    xmm1, dword ptr [rip + 0x387aa2]
0000000142cd32ce  e82db79fff           call     0x1426cea00
0000000142cd32d3  488bac2490000000     mov      rbp, qword ptr [rsp + 0x90]
0000000142cd32db  41c1e604             shl      r14d, 4
0000000142cd32df  f30f114344           movss    dword ptr [rbx + 0x44], xmm0
0000000142cd32e4  4885ed               test     rbp, rbp
0000000142cd32e7  744c                 je       0x142cd3335
0000000142cd32e9  4533c0               xor      r8d, r8d
0000000142cd32ec  418bd6               mov      edx, r14d
0000000142cd32ef  488bcd               mov      rcx, rbp
0000000142cd32f2  e849ab0100           call     0x142cede40
0000000142cd32f7  8b5334               mov      edx, dword ptr [rbx + 0x34]
0000000142cd32fa  4533c0               xor      r8d, r8d
0000000142cd32fd  c1e204               shl      edx, 4
0000000142cd3300  488bcd               mov      rcx, rbp
0000000142cd3303  48894310             mov      qword ptr [rbx + 0x10], rax
0000000142cd3307  e834ab0100           call     0x142cede40
0000000142cd330c  8b5334               mov      edx, dword ptr [rbx + 0x34]
0000000142cd330f  4533c0               xor      r8d, r8d
0000000142cd3312  488bcd               mov      rcx, rbp
0000000142cd3315  48894318             mov      qword ptr [rbx + 0x18], rax
0000000142cd3319  e822ab0100           call     0x142cede40
0000000142cd331e  8b5338               mov      edx, dword ptr [rbx + 0x38]
0000000142cd3321  4533c0               xor      r8d, r8d
0000000142cd3324  c1e202               shl      edx, 2
0000000142cd3327  488bcd               mov      rcx, rbp
0000000142cd332a  48894320             mov      qword ptr [rbx + 0x20], rax
0000000142cd332e  e80dab0100           call     0x142cede40
0000000142cd3333  eb79                 jmp      0x142cd33ae
0000000142cd3335  488d2dc4762a00       lea      rbp, [rip + 0x2a76c4]
0000000142cd333c  4533c9               xor      r9d, r9d
0000000142cd333f  4c8bc5               mov      r8, rbp
0000000142cd3342  48896c2420           mov      qword ptr [rsp + 0x20], rbp
0000000142cd3347  ba10000000           mov      edx, 0x10
0000000142cd334c  418bce               mov      ecx, r14d
0000000142cd334f  e88cabfdff           call     0x142cadee0
0000000142cd3354  8b4b34               mov      ecx, dword ptr [rbx + 0x34]
0000000142cd3357  4533c9               xor      r9d, r9d
0000000142cd335a  c1e104               shl      ecx, 4
0000000142cd335d  4c8bc5               mov      r8, rbp
0000000142cd3360  ba10000000           mov      edx, 0x10
0000000142cd3365  48894310             mov      qword ptr [rbx + 0x10], rax
0000000142cd3369  48896c2420           mov      qword ptr [rsp + 0x20], rbp
0000000142cd336e  e86dabfdff           call     0x142cadee0
0000000142cd3373  8b4b34               mov      ecx, dword ptr [rbx + 0x34]
0000000142cd3376  4533c9               xor      r9d, r9d
0000000142cd3379  4c8bc5               mov      r8, rbp
0000000142cd337c  48894318             mov      qword ptr [rbx + 0x18], rax
0000000142cd3380  ba10000000           mov      edx, 0x10
0000000142cd3385  48896c2420           mov      qword ptr [rsp + 0x20], rbp
0000000142cd338a  e851abfdff           call     0x142cadee0
0000000142cd338f  8b4b38               mov      ecx, dword ptr [rbx + 0x38]
0000000142cd3392  4533c9               xor      r9d, r9d
0000000142cd3395  c1e102               shl      ecx, 2
0000000142cd3398  4c8bc5               mov      r8, rbp
0000000142cd339b  ba10000000           mov      edx, 0x10
0000000142cd33a0  48894320             mov      qword ptr [rbx + 0x20], rax
0000000142cd33a4  48896c2420           mov      qword ptr [rsp + 0x20], rbp
0000000142cd33a9  e832abfdff           call     0x142cadee0
0000000142cd33ae  33d2                 xor      edx, edx
0000000142cd33b0  48894328             mov      qword ptr [rbx + 0x28], rax
0000000142cd33b4  448bc2               mov      r8d, edx
0000000142cd33b7  395330               cmp      dword ptr [rbx + 0x30], edx
0000000142cd33ba  0f8e8d000000         jle      0x142cd344d
0000000142cd33c0  448bca               mov      r9d, edx
0000000142cd33c3  0f1f4000             nop      dword ptr [rax]
0000000142cd33c7  660f1f840000000000   nop      word ptr [rax + rax]
0000000142cd33d0  0f105610             movups   xmm2, xmmword ptr [rsi + 0x10]
0000000142cd33d4  4963c0               movsxd   rax, r8d
0000000142cd33d7  0f28da               movaps   xmm3, xmm2
0000000142cd33da  0fc6dac9             shufps   xmm3, xmm2, 0xc9
0000000142cd33de  41ffc0               inc      r8d
0000000142cd33e1  488d0c40             lea      rcx, [rax + rax*2]
0000000142cd33e5  488b07               mov      rax, qword ptr [rdi]
0000000142cd33e8  f20f102488           movsd    xmm4, qword ptr [rax + rcx*4]
0000000142cd33ed  f30f10448808         movss    xmm0, dword ptr [rax + rcx*4 + 8]
0000000142cd33f3  488b4310             mov      rax, qword ptr [rbx + 0x10]
0000000142cd33f7  0f16e0               movlhps  xmm4, xmm0
0000000142cd33fa  0f28c3               movaps   xmm0, xmm3
0000000142cd33fd  0f59e6               mulps    xmm4, xmm6
0000000142cd3400  0f59c4               mulps    xmm0, xmm4
0000000142cd3403  0f28cc               movaps   xmm1, xmm4
0000000142cd3406  0fc6ccc9             shufps   xmm1, xmm4, 0xc9
0000000142cd340a  0f59ca               mulps    xmm1, xmm2
0000000142cd340d  0f5cc8               subps    xmm1, xmm0
0000000142cd3410  0f28c2               movaps   xmm0, xmm2
0000000142cd3413  0fc6c2ff             shufps   xmm0, xmm2, 0xff
0000000142cd3417  0f59c4               mulps    xmm0, xmm4
0000000142cd341a  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cd341e  0f58c1               addps    xmm0, xmm1
0000000142cd3421  0f28c8               movaps   xmm1, xmm0
0000000142cd3424  0fc6c8c9             shufps   xmm1, xmm0, 0xc9
0000000142cd3428  0f59ca               mulps    xmm1, xmm2
0000000142cd342b  0f59c3               mulps    xmm0, xmm3
0000000142cd342e  0f5cc8               subps    xmm1, xmm0
0000000142cd3431  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cd3435  0f58c9               addps    xmm1, xmm1
0000000142cd3438  0f58cc               addps    xmm1, xmm4
0000000142cd343b  0f580e               addps    xmm1, xmmword ptr [rsi]
0000000142cd343e  410f110c01           movups   xmmword ptr [r9 + rax], xmm1
0000000142cd3443  4983c110             add      r9, 0x10
0000000142cd3447  443b4330             cmp      r8d, dword ptr [rbx + 0x30]
0000000142cd344b  7c83                 jl       0x142cd33d0
0000000142cd344d  448bd2               mov      r10d, edx
0000000142cd3450  395334               cmp      dword ptr [rbx + 0x34], edx
0000000142cd3453  0f8eef000000         jle      0x142cd3548
0000000142cd3459  4c8bc2               mov      r8, rdx
0000000142cd345c  4c8bca               mov      r9, rdx
0000000142cd345f  90                   nop      
0000000142cd3460  0f105e10             movups   xmm3, xmmword ptr [rsi + 0x10]
0000000142cd3464  41ffc2               inc      r10d
0000000142cd3467  488b4708             mov      rax, qword ptr [rdi + 8]
0000000142cd346b  0f28e3               movaps   xmm4, xmm3
0000000142cd346e  0fc6e3c9             shufps   xmm4, xmm3, 0xc9
0000000142cd3472  420f103408           movups   xmm6, xmmword ptr [rax + r9]
0000000142cd3477  488b4318             mov      rax, qword ptr [rbx + 0x18]
0000000142cd347b  0f28c6               movaps   xmm0, xmm6
0000000142cd347e  0f28ce               movaps   xmm1, xmm6
0000000142cd3481  0fc6c655             shufps   xmm0, xmm6, 0x55
0000000142cd3485  0f28d6               movaps   xmm2, xmm6
0000000142cd3488  0fc6ceaa             shufps   xmm1, xmm6, 0xaa
0000000142cd348c  0fc6d6ff             shufps   xmm2, xmm6, 0xff
0000000142cd3490  0fc6f6e1             shufps   xmm6, xmm6, 0xe1
0000000142cd3494  f30f10f0             movss    xmm6, xmm0
0000000142cd3498  f30f59d7             mulss    xmm2, xmm7
0000000142cd349c  0fc6f6c6             shufps   xmm6, xmm6, 0xc6
0000000142cd34a0  f30f10f1             movss    xmm6, xmm1
0000000142cd34a4  0fc6f627             shufps   xmm6, xmm6, 0x27
0000000142cd34a8  f30f10f2             movss    xmm6, xmm2
0000000142cd34ac  0fc6f639             shufps   xmm6, xmm6, 0x39
0000000142cd34b0  0f28ce               movaps   xmm1, xmm6
0000000142cd34b3  0f28c6               movaps   xmm0, xmm6
0000000142cd34b6  0f59c4               mulps    xmm0, xmm4
0000000142cd34b9  0fc6cec9             shufps   xmm1, xmm6, 0xc9
0000000142cd34bd  0f59cb               mulps    xmm1, xmm3
0000000142cd34c0  0f5cc8               subps    xmm1, xmm0
0000000142cd34c3  0f28c3               movaps   xmm0, xmm3
0000000142cd34c6  0fc6c3ff             shufps   xmm0, xmm3, 0xff
0000000142cd34ca  0f59c6               mulps    xmm0, xmm6
0000000142cd34cd  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cd34d1  0f58c1               addps    xmm0, xmm1
0000000142cd34d4  0f28e8               movaps   xmm5, xmm0
0000000142cd34d7  0fc6e8c9             shufps   xmm5, xmm0, 0xc9
0000000142cd34db  0f59eb               mulps    xmm5, xmm3
0000000142cd34de  0f59c4               mulps    xmm0, xmm4
0000000142cd34e1  0f5ce8               subps    xmm5, xmm0
0000000142cd34e4  0fc6edc9             shufps   xmm5, xmm5, 0xc9
0000000142cd34e8  0f58ed               addps    xmm5, xmm5
0000000142cd34eb  0f58ee               addps    xmm5, xmm6
0000000142cd34ee  0fc6f6ff             shufps   xmm6, xmm6, 0xff
0000000142cd34f2  0f28d5               movaps   xmm2, xmm5
0000000142cd34f5  0fc6ed27             shufps   xmm5, xmm5, 0x27
0000000142cd34f9  0f5916               mulps    xmm2, xmmword ptr [rsi]
0000000142cd34fc  0f28ca               movaps   xmm1, xmm2
0000000142cd34ff  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cd3503  f30f58d1             addss    xmm2, xmm1
0000000142cd3507  0f28c1               movaps   xmm0, xmm1
0000000142cd350a  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cd350e  f30f58d0             addss    xmm2, xmm0
0000000142cd3512  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cd3516  0f58d6               addps    xmm2, xmm6
0000000142cd3519  f30f10ea             movss    xmm5, xmm2
0000000142cd351d  0fc6ed27             shufps   xmm5, xmm5, 0x27
0000000142cd3521  410f112c01           movups   xmmword ptr [r9 + rax], xmm5
0000000142cd3526  4983c110             add      r9, 0x10
0000000142cd352a  488b4718             mov      rax, qword ptr [rdi + 0x18]
0000000142cd352e  488b4b20             mov      rcx, qword ptr [rbx + 0x20]
0000000142cd3532  410fb60400           movzx    eax, byte ptr [r8 + rax]
0000000142cd3537  41880408             mov      byte ptr [r8 + rcx], al
0000000142cd353b  49ffc0               inc      r8
0000000142cd353e  443b5334             cmp      r10d, dword ptr [rbx + 0x34]
0000000142cd3542  0f8c18ffffff         jl       0x142cd3460
0000000142cd3548  395338               cmp      dword ptr [rbx + 0x38], edx
0000000142cd354b  7e20                 jle      0x142cd356d
0000000142cd354d  4c8bc2               mov      r8, rdx
0000000142cd3550  488b4710             mov      rax, qword ptr [rdi + 0x10]
0000000142cd3554  4d8d4004             lea      r8, [r8 + 4]
0000000142cd3558  488b4b28             mov      rcx, qword ptr [rbx + 0x28]
0000000142cd355c  ffc2                 inc      edx
0000000142cd355e  418b4400fc           mov      eax, dword ptr [r8 + rax - 4]
0000000142cd3563  41894408fc           mov      dword ptr [r8 + rcx - 4], eax
0000000142cd3568  3b5338               cmp      edx, dword ptr [rbx + 0x38]
0000000142cd356b  7ce3                 jl       0x142cd3550
0000000142cd356d  0f28742450           movaps   xmm6, xmmword ptr [rsp + 0x50]
0000000142cd3572  4c8d5c2460           lea      r11, [rsp + 0x60]
0000000142cd3577  498b5b10             mov      rbx, qword ptr [r11 + 0x10]
0000000142cd357b  498b6b18             mov      rbp, qword ptr [r11 + 0x18]
0000000142cd357f  498b7320             mov      rsi, qword ptr [r11 + 0x20]
0000000142cd3583  498b7b28             mov      rdi, qword ptr [r11 + 0x28]
0000000142cd3587  0f287c2440           movaps   xmm7, xmmword ptr [rsp + 0x40]
0000000142cd358c  498be3               mov      rsp, r11
0000000142cd358f  415e                 pop      r14
0000000142cd3591  c3                   ret      
