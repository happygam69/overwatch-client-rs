; 0x142cf35a0..0x142cf38ba linear .pdata disassembly
0000000142cf35a0  48895c2418           mov      qword ptr [rsp + 0x18], rbx
0000000142cf35a5  4889742420           mov      qword ptr [rsp + 0x20], rsi
0000000142cf35aa  55                   push     rbp
0000000142cf35ab  57                   push     rdi
0000000142cf35ac  4156                 push     r14
0000000142cf35ae  488d6c24b0           lea      rbp, [rsp - 0x50]
0000000142cf35b3  4881ec50010000       sub      rsp, 0x150
0000000142cf35ba  488b057f29dd00       mov      rax, qword ptr [rip + 0xdd297f]
0000000142cf35c1  4833c4               xor      rax, rsp
0000000142cf35c4  48894540             mov      qword ptr [rbp + 0x40], rax
0000000142cf35c8  8b02                 mov      eax, dword ptr [rdx]
0000000142cf35ca  488d7918             lea      rdi, [rcx + 0x18]
0000000142cf35ce  8901                 mov      dword ptr [rcx], eax
0000000142cf35d0  4533f6               xor      r14d, r14d
0000000142cf35d3  0fb78286000000       movzx    eax, word ptr [rdx + 0x86]
0000000142cf35da  488bf2               mov      rsi, rdx
0000000142cf35dd  66894104             mov      word ptr [rcx + 4], ax
0000000142cf35e1  488bd9               mov      rbx, rcx
0000000142cf35e4  488b054d9c8f00       mov      rax, qword ptr [rip + 0x8f9c4d]
0000000142cf35eb  48894108             mov      qword ptr [rcx + 8], rax
0000000142cf35ef  488b053a9c8f00       mov      rax, qword ptr [rip + 0x8f9c3a]
0000000142cf35f6  48894110             mov      qword ptr [rcx + 0x10], rax
0000000142cf35fa  488d4140             lea      rax, [rcx + 0x40]
0000000142cf35fe  48898000040000       mov      qword ptr [rax + 0x400], rax
0000000142cf3605  48c7800804000010000000 mov      qword ptr [rax + 0x408], 0x10
0000000142cf3610  488d8150040000       lea      rax, [rcx + 0x450]
0000000142cf3617  48898000010000       mov      qword ptr [rax + 0x100], rax
0000000142cf361e  48c7800801000010000000 mov      qword ptr [rax + 0x108], 0x10
0000000142cf3629  48897f10             mov      qword ptr [rdi + 0x10], rdi
0000000142cf362d  48c7471802000000     mov      qword ptr [rdi + 0x18], 2
0000000142cf3635  0f104210             movups   xmm0, xmmword ptr [rdx + 0x10]
0000000142cf3639  8b01                 mov      eax, dword ptr [rcx]
0000000142cf363b  0f118160050000       movups   xmmword ptr [rcx + 0x560], xmm0
0000000142cf3642  0f104a20             movups   xmm1, xmmword ptr [rdx + 0x20]
0000000142cf3646  0f118970050000       movups   xmmword ptr [rcx + 0x570], xmm1
0000000142cf364d  0f104230             movups   xmm0, xmmword ptr [rdx + 0x30]
0000000142cf3651  0f118180050000       movups   xmmword ptr [rcx + 0x580], xmm0
0000000142cf3658  85c0                 test     eax, eax
0000000142cf365a  0f85b5010000         jne      0x142cf3815
0000000142cf3660  488b8298000000       mov      rax, qword ptr [rdx + 0x98]
0000000142cf3667  0f104240             movups   xmm0, xmmword ptr [rdx + 0x40]
0000000142cf366b  0f104a50             movups   xmm1, xmmword ptr [rdx + 0x50]
0000000142cf366f  0fb74904             movzx    ecx, word ptr [rcx + 4]
0000000142cf3673  4889442450           mov      qword ptr [rsp + 0x50], rax
0000000142cf3678  0fb7828c000000       movzx    eax, word ptr [rdx + 0x8c]
0000000142cf367f  66894580             mov      word ptr [rbp - 0x80], ax
0000000142cf3683  0fb7828e000000       movzx    eax, word ptr [rdx + 0x8e]
0000000142cf368a  488d542450           lea      rdx, [rsp + 0x50]
0000000142cf368f  66894582             mov      word ptr [rbp - 0x7e], ax
0000000142cf3693  c6458401             mov      byte ptr [rbp - 0x7c], 1
0000000142cf3697  4c897588             mov      qword ptr [rbp - 0x78], r14
0000000142cf369b  0f29442460           movaps   xmmword ptr [rsp + 0x60], xmm0
0000000142cf36a0  0f294c2470           movaps   xmmword ptr [rsp + 0x70], xmm1
0000000142cf36a5  e8a608fdff           call     0x142cc3f50
0000000142cf36aa  660f6f05de1d6700     movdqa   xmm0, xmmword ptr [rip + 0x671dde]
0000000142cf36b2  660f6f0d16cc4100     movdqa   xmm1, xmmword ptr [rip + 0x41cc16]
0000000142cf36ba  48894308             mov      qword ptr [rbx + 8], rax
0000000142cf36be  b8ffffffff           mov      eax, 0xffffffff
0000000142cf36c3  0f105620             movups   xmm2, xmmword ptr [rsi + 0x20]
0000000142cf36c7  0f105e10             movups   xmm3, xmmword ptr [rsi + 0x10]
0000000142cf36cb  0f295520             movaps   xmmword ptr [rbp + 0x20], xmm2
0000000142cf36cf  0f5cd3               subps    xmm2, xmm3
0000000142cf36d2  0f2945c0             movaps   xmmword ptr [rbp - 0x40], xmm0
0000000142cf36d6  f30f104630           movss    xmm0, dword ptr [rsi + 0x30]
0000000142cf36db  f30f114530           movss    dword ptr [rbp + 0x30], xmm0
0000000142cf36e0  f30f108688000000     movss    xmm0, dword ptr [rsi + 0x88]
0000000142cf36e8  0f59d2               mulps    xmm2, xmm2
0000000142cf36eb  8945bc               mov      dword ptr [rbp - 0x44], eax
0000000142cf36ee  8b8680000000         mov      eax, dword ptr [rsi + 0x80]
0000000142cf36f4  0f294dd0             movaps   xmmword ptr [rbp - 0x30], xmm1
0000000142cf36f8  f30f1145ec           movss    dword ptr [rbp - 0x14], xmm0
0000000142cf36fd  0f28ca               movaps   xmm1, xmm2
0000000142cf3700  8945f8               mov      dword ptr [rbp - 8], eax
0000000142cf3703  0fb78684000000       movzx    eax, word ptr [rsi + 0x84]
0000000142cf370a  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cf370e  f30f58d1             addss    xmm2, xmm1
0000000142cf3712  668945fc             mov      word ptr [rbp - 4], ax
0000000142cf3716  0fb78690000000       movzx    eax, word ptr [rsi + 0x90]
0000000142cf371d  0f28c1               movaps   xmm0, xmm1
0000000142cf3720  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cf3724  4c8975a0             mov      qword ptr [rbp - 0x60], r14
0000000142cf3728  48c745a80000c842     mov      qword ptr [rbp - 0x58], 0x42c80000
0000000142cf3730  f30f58d0             addss    xmm2, xmm0
0000000142cf3734  66c745b00100         mov      word ptr [rbp - 0x50], 1
0000000142cf373a  48c745b4ffffffff     mov      qword ptr [rbp - 0x4c], 0xffffffffffffffff
0000000142cf3742  48c745e00000803f     mov      qword ptr [rbp - 0x20], 0x3f800000
0000000142cf374a  c745e8cdcccc3d       mov      dword ptr [rbp - 0x18], 0x3dcccccd
0000000142cf3751  c745f000002041       mov      dword ptr [rbp - 0x10], 0x41200000
0000000142cf3758  0f2f15b9d04100       comiss   xmm2, dword ptr [rip + 0x41d0b9]
0000000142cf375f  c745f43333333f       mov      dword ptr [rbp - 0xc], 0x3f333333
0000000142cf3766  66448975fe           mov      word ptr [rbp - 2], r14w
0000000142cf376b  c74502ffff0001       mov      dword ptr [rbp + 2], 0x100ffff
0000000142cf3772  66c745060001         mov      word ptr [rbp + 6], 0x100
0000000142cf3778  66894500             mov      word ptr [rbp], ax
0000000142cf377c  0f295d10             movaps   xmmword ptr [rbp + 0x10], xmm3
0000000142cf3780  771c                 ja       0x142cf379e
0000000142cf3782  0f2805879a8f00       movaps   xmm0, xmmword ptr [rip + 0x8f9a87]
0000000142cf3789  0f5905909a8f00       mulps    xmm0, xmmword ptr [rip + 0x8f9a90]
0000000142cf3790  0f590509918f00       mulps    xmm0, xmmword ptr [rip + 0x8f9109]
0000000142cf3797  0f58c3               addps    xmm0, xmm3
0000000142cf379a  0f294520             movaps   xmmword ptr [rbp + 0x20], xmm0
0000000142cf379e  488b4b08             mov      rcx, qword ptr [rbx + 8]
0000000142cf37a2  488d55a0             lea      rdx, [rbp - 0x60]
0000000142cf37a6  e84517feff           call     0x142cd4ef0
0000000142cf37ab  8b4f18               mov      ecx, dword ptr [rdi + 0x18]
0000000142cf37ae  488bd8               mov      rbx, rax
0000000142cf37b1  394f1c               cmp      dword ptr [rdi + 0x1c], ecx
0000000142cf37b4  754b                 jne      0x142cf3801
0000000142cf37b6  8d0409               lea      eax, [rcx + rcx]
0000000142cf37b9  4533c9               xor      r9d, r9d
0000000142cf37bc  4c8d053d722800       lea      r8, [rip + 0x28723d]
0000000142cf37c3  c1e104               shl      ecx, 4
0000000142cf37c6  ba10000000           mov      edx, 0x10
0000000142cf37cb  894718               mov      dword ptr [rdi + 0x18], eax
0000000142cf37ce  4c89442420           mov      qword ptr [rsp + 0x20], r8
0000000142cf37d3  e808a7fbff           call     0x142cadee0
0000000142cf37d8  4c63471c             movsxd   r8, dword ptr [rdi + 0x1c]
0000000142cf37dc  488bc8               mov      rcx, rax
0000000142cf37df  488b5710             mov      rdx, qword ptr [rdi + 0x10]
0000000142cf37e3  488bf0               mov      rsi, rax
0000000142cf37e6  49c1e003             shl      r8, 3
0000000142cf37ea  e8c1aa2000           call     0x142efe2b0
0000000142cf37ef  488b4f10             mov      rcx, qword ptr [rdi + 0x10]
0000000142cf37f3  483bcf               cmp      rcx, rdi
0000000142cf37f6  7405                 je       0x142cf37fd
0000000142cf37f8  e803a7fbff           call     0x142cadf00
0000000142cf37fd  48897710             mov      qword ptr [rdi + 0x10], rsi
0000000142cf3801  48634f1c             movsxd   rcx, dword ptr [rdi + 0x1c]
0000000142cf3805  488b4710             mov      rax, qword ptr [rdi + 0x10]
0000000142cf3809  48891cc8             mov      qword ptr [rax + rcx*8], rbx
0000000142cf380d  ff471c               inc      dword ptr [rdi + 0x1c]
0000000142cf3810  e981000000           jmp      0x142cf3896
0000000142cf3815  83f801               cmp      eax, 1
0000000142cf3818  757c                 jne      0x142cf3896
0000000142cf381a  0f104240             movups   xmm0, xmmword ptr [rdx + 0x40]
0000000142cf381e  b8ffffffff           mov      eax, 0xffffffff
0000000142cf3823  0f104a50             movups   xmm1, xmmword ptr [rdx + 0x50]
0000000142cf3827  488d542450           lea      rdx, [rsp + 0x50]
0000000142cf382c  0fb74904             movzx    ecx, word ptr [rcx + 4]
0000000142cf3830  894584               mov      dword ptr [rbp - 0x7c], eax
0000000142cf3833  0f29442450           movaps   xmmword ptr [rsp + 0x50], xmm0
0000000142cf3838  0f294c2460           movaps   xmmword ptr [rsp + 0x60], xmm1
0000000142cf383d  4c897598             mov      qword ptr [rbp - 0x68], r14
0000000142cf3841  4c89742474           mov      qword ptr [rsp + 0x74], r14
0000000142cf3846  48c744247c0000803f   mov      qword ptr [rsp + 0x7c], 0x3f800000
0000000142cf384f  c7458801010101       mov      dword ptr [rbp - 0x78], 0x1010101
0000000142cf3856  4c897590             mov      qword ptr [rbp - 0x70], r14
0000000142cf385a  66c7458d0101         mov      word ptr [rbp - 0x73], 0x101
0000000142cf3860  4488742470           mov      byte ptr [rsp + 0x70], r14b
0000000142cf3865  c6458c01             mov      byte ptr [rbp - 0x74], 1
0000000142cf3869  e82205fdff           call     0x142cc3d90
0000000142cf386e  48894310             mov      qword ptr [rbx + 0x10], rax
0000000142cf3872  4c8d442430           lea      r8, [rsp + 0x30]
0000000142cf3877  0f104670             movups   xmm0, xmmword ptr [rsi + 0x70]
0000000142cf387b  488d542440           lea      rdx, [rsp + 0x40]
0000000142cf3880  0f104e60             movups   xmm1, xmmword ptr [rsi + 0x60]
0000000142cf3884  488bc8               mov      rcx, rax
0000000142cf3887  0f29442430           movaps   xmmword ptr [rsp + 0x30], xmm0
0000000142cf388c  0f294c2440           movaps   xmmword ptr [rsp + 0x40], xmm1
0000000142cf3891  e84a18fcff           call     0x142cb50e0
0000000142cf3896  488b4d40             mov      rcx, qword ptr [rbp + 0x40]
0000000142cf389a  4833cc               xor      rcx, rsp
0000000142cf389d  e89e049dff           call     0x1426c3d40
0000000142cf38a2  4c8d9c2450010000     lea      r11, [rsp + 0x150]
0000000142cf38aa  498b5b30             mov      rbx, qword ptr [r11 + 0x30]
0000000142cf38ae  498b7338             mov      rsi, qword ptr [r11 + 0x38]
0000000142cf38b2  498be3               mov      rsp, r11
0000000142cf38b5  415e                 pop      r14
0000000142cf38b7  5f                   pop      rdi
0000000142cf38b8  5d                   pop      rbp
0000000142cf38b9  c3                   ret      
