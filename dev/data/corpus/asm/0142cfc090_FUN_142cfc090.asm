; 0x142cfc090..0x142cfc488 linear .pdata disassembly
0000000142cfc090  4055                 push     rbp
0000000142cfc092  53                   push     rbx
0000000142cfc093  57                   push     rdi
0000000142cfc094  4154                 push     r12
0000000142cfc096  4156                 push     r14
0000000142cfc098  4157                 push     r15
0000000142cfc09a  488dac24c8feffff     lea      rbp, [rsp - 0x138]
0000000142cfc0a2  4881ec38020000       sub      rsp, 0x238
0000000142cfc0a9  488b05909edc00       mov      rax, qword ptr [rip + 0xdc9e90]
0000000142cfc0b0  4833c4               xor      rax, rsp
0000000142cfc0b3  488985e0000000       mov      qword ptr [rbp + 0xe0], rax
0000000142cfc0ba  488b8598010000       mov      rax, qword ptr [rbp + 0x198]
0000000142cfc0c1  498bd9               mov      rbx, r9
0000000142cfc0c4  4c8ba590010000       mov      r12, qword ptr [rbp + 0x190]
0000000142cfc0cb  4d8bf0               mov      r14, r8
0000000142cfc0ce  4889442428           mov      qword ptr [rsp + 0x28], rax
0000000142cfc0d3  488bfa               mov      rdi, rdx
0000000142cfc0d6  488b85a0010000       mov      rax, qword ptr [rbp + 0x1a0]
0000000142cfc0dd  4533c9               xor      r9d, r9d
0000000142cfc0e0  4c8bc3               mov      r8, rbx
0000000142cfc0e3  4889442430           mov      qword ptr [rsp + 0x30], rax
0000000142cfc0e8  498bd6               mov      rdx, r14
0000000142cfc0eb  4c8bf9               mov      r15, rcx
0000000142cfc0ee  e8ad0a0000           call     0x142cfcba0
0000000142cfc0f3  41837f3000           cmp      dword ptr [r15 + 0x30], 0
0000000142cfc0f8  7507                 jne      0x142cfc101
0000000142cfc0fa  32c0                 xor      al, al
0000000142cfc0fc  e967030000           jmp      0x142cfc468
0000000142cfc101  48634314             movsxd   rax, dword ptr [rbx + 0x14]
0000000142cfc105  4d8b86b8020000       mov      r8, qword ptr [r14 + 0x2b8]
0000000142cfc10c  0f2805ed882800       movaps   xmm0, xmmword ptr [rip + 0x2888ed]
0000000142cfc113  4889b42430020000     mov      qword ptr [rsp + 0x230], rsi
0000000142cfc11b  498b7738             mov      rsi, qword ptr [r15 + 0x38]
0000000142cfc11f  488d1440             lea      rdx, [rax + rax*2]
0000000142cfc123  48634320             movsxd   rax, dword ptr [rbx + 0x20]
0000000142cfc127  48c1e206             shl      rdx, 6
0000000142cfc12b  4c89ac2428020000     mov      qword ptr [rsp + 0x228], r13
0000000142cfc133  0f29b42410020000     movaps   xmmword ptr [rsp + 0x210], xmm6
0000000142cfc13b  488d1c40             lea      rbx, [rax + rax*2]
0000000142cfc13f  0f29bc2400020000     movaps   xmmword ptr [rsp + 0x200], xmm7
0000000142cfc147  428b440224           mov      eax, dword ptr [rdx + r8 + 0x24]
0000000142cfc14c  460fb66c0220         movzx    r13d, byte ptr [rdx + r8 + 0x20]
0000000142cfc152  488d542440           lea      rdx, [rsp + 0x40]
0000000142cfc157  89442420             mov      dword ptr [rsp + 0x20], eax
0000000142cfc15b  33c0                 xor      eax, eax
0000000142cfc15d  48c1e306             shl      rbx, 6
0000000142cfc161  4903d8               add      rbx, r8
0000000142cfc164  440f298424f0010000   movaps   xmmword ptr [rsp + 0x1f0], xmm8
0000000142cfc16d  488bcb               mov      rcx, rbx
0000000142cfc170  48894530             mov      qword ptr [rbp + 0x30], rax
0000000142cfc174  4d8bc6               mov      r8, r14
0000000142cfc177  894538               mov      dword ptr [rbp + 0x38], eax
0000000142cfc17a  0f294540             movaps   xmmword ptr [rbp + 0x40], xmm0
0000000142cfc17e  48894550             mov      qword ptr [rbp + 0x50], rax
0000000142cfc182  894558               mov      dword ptr [rbp + 0x58], eax
0000000142cfc185  0f294560             movaps   xmmword ptr [rbp + 0x60], xmm0
0000000142cfc189  8885d0000000         mov      byte ptr [rbp + 0xd0], al
0000000142cfc18f  e8bcc7fbff           call     0x142cb8950
0000000142cfc194  410f101c24           movups   xmm3, xmmword ptr [r12]
0000000142cfc199  488d5510             lea      rdx, [rbp + 0x10]
0000000142cfc19d  660f6f25ab4b4100     movdqa   xmm4, xmmword ptr [rip + 0x414bab]
0000000142cfc1a5  488d4c2440           lea      rcx, [rsp + 0x40]
0000000142cfc1aa  410f57642410         xorps    xmm4, xmmword ptr [r12 + 0x10]
0000000142cfc1b0  4c8bc3               mov      r8, rbx
0000000142cfc1b3  0f1000               movups   xmm0, xmmword ptr [rax]
0000000142cfc1b6  0f28d4               movaps   xmm2, xmm4
0000000142cfc1b9  0f294550             movaps   xmmword ptr [rbp + 0x50], xmm0
0000000142cfc1bd  0f104810             movups   xmm1, xmmword ptr [rax + 0x10]
0000000142cfc1c1  488b442428           mov      rax, qword ptr [rsp + 0x28]
0000000142cfc1c6  410f100424           movups   xmm0, xmmword ptr [r12]
0000000142cfc1cb  0f294d60             movaps   xmmword ptr [rbp + 0x60], xmm1
0000000142cfc1cf  410f104c2410         movups   xmm1, xmmword ptr [r12 + 0x10]
0000000142cfc1d5  0f298d80000000       movaps   xmmword ptr [rbp + 0x80], xmm1
0000000142cfc1dc  0f104810             movups   xmm1, xmmword ptr [rax + 0x10]
0000000142cfc1e0  0f298da0000000       movaps   xmmword ptr [rbp + 0xa0], xmm1
0000000142cfc1e7  0f28cb               movaps   xmm1, xmm3
0000000142cfc1ea  0fc6cbc9             shufps   xmm1, xmm3, 0xc9
0000000142cfc1ee  0f59cc               mulps    xmm1, xmm4
0000000142cfc1f1  c685d100000001       mov      byte ptr [rbp + 0xd1], 1
0000000142cfc1f8  0f294570             movaps   xmmword ptr [rbp + 0x70], xmm0
0000000142cfc1fc  0f1000               movups   xmm0, xmmword ptr [rax]
0000000142cfc1ff  488b442430           mov      rax, qword ptr [rsp + 0x30]
0000000142cfc204  0f298590000000       movaps   xmmword ptr [rbp + 0x90], xmm0
0000000142cfc20b  0f28050eeb3600       movaps   xmm0, xmmword ptr [rip + 0x36eb0e]
0000000142cfc212  0f2985c0000000       movaps   xmmword ptr [rbp + 0xc0], xmm0
0000000142cfc219  0f1030               movups   xmm6, xmmword ptr [rax]
0000000142cfc21c  0fc6d4c9             shufps   xmm2, xmm4, 0xc9
0000000142cfc220  0f28c2               movaps   xmm0, xmm2
0000000142cfc223  0f29b5b0000000       movaps   xmmword ptr [rbp + 0xb0], xmm6
0000000142cfc22a  0f59c3               mulps    xmm0, xmm3
0000000142cfc22d  0f296520             movaps   xmmword ptr [rbp + 0x20], xmm4
0000000142cfc231  0f5cc8               subps    xmm1, xmm0
0000000142cfc234  0f28c4               movaps   xmm0, xmm4
0000000142cfc237  0fc6c4ff             shufps   xmm0, xmm4, 0xff
0000000142cfc23b  0f59c3               mulps    xmm0, xmm3
0000000142cfc23e  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cfc242  0f58c1               addps    xmm0, xmm1
0000000142cfc245  0f28c8               movaps   xmm1, xmm0
0000000142cfc248  0fc6c8c9             shufps   xmm1, xmm0, 0xc9
0000000142cfc24c  0f59cc               mulps    xmm1, xmm4
0000000142cfc24f  0f59c2               mulps    xmm0, xmm2
0000000142cfc252  0f5cc8               subps    xmm1, xmm0
0000000142cfc255  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cfc259  0f58c9               addps    xmm1, xmm1
0000000142cfc25c  0f58cb               addps    xmm1, xmm3
0000000142cfc25f  0f570d3a552800       xorps    xmm1, xmmword ptr [rip + 0x28553a]
0000000142cfc266  0f294d10             movaps   xmmword ptr [rbp + 0x10], xmm1
0000000142cfc26a  e8119afdff           call     0x142cd5c80
0000000142cfc26f  0f1038               movups   xmm7, xmmword ptr [rax]
0000000142cfc272  0f285520             movaps   xmm2, xmmword ptr [rbp + 0x20]
0000000142cfc276  0f28ce               movaps   xmm1, xmm6
0000000142cfc279  440f104010           movups   xmm8, xmmword ptr [rax + 0x10]
0000000142cfc27e  0f28da               movaps   xmm3, xmm2
0000000142cfc281  4d637f30             movsxd   r15, dword ptr [r15 + 0x30]
0000000142cfc285  4532e4               xor      r12b, r12b
0000000142cfc288  0fc6cec9             shufps   xmm1, xmm6, 0xc9
0000000142cfc28c  0f59ca               mulps    xmm1, xmm2
0000000142cfc28f  0fc6dac9             shufps   xmm3, xmm2, 0xc9
0000000142cfc293  0f28c3               movaps   xmm0, xmm3
0000000142cfc296  0f59c6               mulps    xmm0, xmm6
0000000142cfc299  0f5cc8               subps    xmm1, xmm0
0000000142cfc29c  0f28c2               movaps   xmm0, xmm2
0000000142cfc29f  0fc6c2ff             shufps   xmm0, xmm2, 0xff
0000000142cfc2a3  0f59c6               mulps    xmm0, xmm6
0000000142cfc2a6  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cfc2aa  0f58c1               addps    xmm0, xmm1
0000000142cfc2ad  0f59d8               mulps    xmm3, xmm0
0000000142cfc2b0  0f28c8               movaps   xmm1, xmm0
0000000142cfc2b3  0fc6c8c9             shufps   xmm1, xmm0, 0xc9
0000000142cfc2b7  0f28c7               movaps   xmm0, xmm7
0000000142cfc2ba  0f59ca               mulps    xmm1, xmm2
0000000142cfc2bd  0f5ccb               subps    xmm1, xmm3
0000000142cfc2c0  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cfc2c4  0f58c9               addps    xmm1, xmm1
0000000142cfc2c7  0f58ce               addps    xmm1, xmm6
0000000142cfc2ca  0f28b42410020000     movaps   xmm6, xmmword ptr [rsp + 0x210]
0000000142cfc2d2  0f58c1               addps    xmm0, xmm1
0000000142cfc2d5  0f5df8               minps    xmm7, xmm0
0000000142cfc2d8  410f28c0             movaps   xmm0, xmm8
0000000142cfc2dc  0f58c1               addps    xmm0, xmm1
0000000142cfc2df  440f5fc0             maxps    xmm8, xmm0
0000000142cfc2e3  4d85ff               test     r15, r15
0000000142cfc2e6  0f8e57010000         jle      0x142cfc443
0000000142cfc2ec  4863442420           movsxd   rax, dword ptr [rsp + 0x20]
0000000142cfc2f1  b9ffff0000           mov      ecx, 0xffff
0000000142cfc2f6  488d1c80             lea      rbx, [rax + rax*4]
0000000142cfc2fa  48c1e304             shl      rbx, 4
0000000142cfc2fe  6690                 nop      
0000000142cfc300  0f2805f9862800       movaps   xmm0, xmmword ptr [rip + 0x2886f9]
0000000142cfc307  488d5580             lea      rdx, [rbp - 0x80]
0000000142cfc30b  448b06               mov      r8d, dword ptr [rsi]
0000000142cfc30e  33c0                 xor      eax, eax
0000000142cfc310  0f294580             movaps   xmmword ptr [rbp - 0x80], xmm0
0000000142cfc314  0f294590             movaps   xmmword ptr [rbp - 0x70], xmm0
0000000142cfc318  0f2945a0             movaps   xmmword ptr [rbp - 0x60], xmm0
0000000142cfc31c  c745fcffffffff       mov      dword ptr [rbp - 4], 0xffffffff
0000000142cfc323  48c745e0ffffffff     mov      qword ptr [rbp - 0x20], 0xffffffffffffffff
0000000142cfc32b  48c745e8ffffffff     mov      qword ptr [rbp - 0x18], 0xffffffffffffffff
0000000142cfc333  0f2945b0             movaps   xmmword ptr [rbp - 0x50], xmm0
0000000142cfc337  0f2945c0             movaps   xmmword ptr [rbp - 0x40], xmm0
0000000142cfc33b  0f2945d0             movaps   xmmword ptr [rbp - 0x30], xmm0
0000000142cfc33f  48c745f0ffffffff     mov      qword ptr [rbp - 0x10], 0xffffffffffffffff
0000000142cfc347  66c745f80000         mov      word ptr [rbp - 8], 0
0000000142cfc34d  c645fa00             mov      byte ptr [rbp - 6], 0
0000000142cfc351  894500               mov      dword ptr [rbp], eax
0000000142cfc354  66894d04             mov      word ptr [rbp + 4], cx
0000000142cfc358  4180fd03             cmp      r13b, 3
0000000142cfc35c  7511                 jne      0x142cfc36f
0000000142cfc35e  498b8e18030000       mov      rcx, qword ptr [r14 + 0x318]
0000000142cfc365  4803cb               add      rcx, rbx
0000000142cfc368  e8f323fbff           call     0x142cae760
0000000142cfc36d  eb0f                 jmp      0x142cfc37e
0000000142cfc36f  498b8e30030000       mov      rcx, qword ptr [r14 + 0x330]
0000000142cfc376  4803cb               add      rcx, rbx
0000000142cfc379  e8c231fdff           call     0x142ccf540
0000000142cfc37e  0f286580             movaps   xmm4, xmmword ptr [rbp - 0x80]
0000000142cfc382  410f28d8             movaps   xmm3, xmm8
0000000142cfc386  0f28c4               movaps   xmm0, xmm4
0000000142cfc389  0f5f6590             maxps    xmm4, xmmword ptr [rbp - 0x70]
0000000142cfc38d  0f5d4590             minps    xmm0, xmmword ptr [rbp - 0x70]
0000000142cfc391  0f5f65a0             maxps    xmm4, xmmword ptr [rbp - 0x60]
0000000142cfc395  0f5d45a0             minps    xmm0, xmmword ptr [rbp - 0x60]
0000000142cfc399  0f5ce7               subps    xmm4, xmm7
0000000142cfc39c  0f5cd8               subps    xmm3, xmm0
0000000142cfc39f  0f56dc               orps     xmm3, xmm4
0000000142cfc3a2  0f50c3               movmskps eax, xmm3
0000000142cfc3a5  a807                 test     al, 7
0000000142cfc3a7  0f8583000000         jne      0x142cfc430
0000000142cfc3ad  488d5580             lea      rdx, [rbp - 0x80]
0000000142cfc3b1  488d4d30             lea      rcx, [rbp + 0x30]
0000000142cfc3b5  e8e697fcff           call     0x142cc5ba0
0000000142cfc3ba  0f28053f862800       movaps   xmm0, xmmword ptr [rip + 0x28863f]
0000000142cfc3c1  488d5530             lea      rdx, [rbp + 0x30]
0000000142cfc3c5  0f29442440           movaps   xmmword ptr [rsp + 0x40], xmm0
0000000142cfc3ca  488d4c2440           lea      rcx, [rsp + 0x40]
0000000142cfc3cf  0f29442450           movaps   xmmword ptr [rsp + 0x50], xmm0
0000000142cfc3d4  33c0                 xor      eax, eax
0000000142cfc3d6  0f280543e93600       movaps   xmm0, xmmword ptr [rip + 0x36e943]
0000000142cfc3dd  0f29442460           movaps   xmmword ptr [rsp + 0x60], xmm0
0000000142cfc3e2  4889442470           mov      qword ptr [rsp + 0x70], rax
0000000142cfc3e7  e874d0fcff           call     0x142cc9460
0000000142cfc3ec  84c0                 test     al, al
0000000142cfc3ee  7440                 je       0x142cfc430
0000000142cfc3f0  0f28542460           movaps   xmm2, xmmword ptr [rsp + 0x60]
0000000142cfc3f5  0f28c2               movaps   xmm0, xmm2
0000000142cfc3f8  0fc285c000000001     cmpltps  xmm0, xmmword ptr [rbp + 0xc0]
0000000142cfc400  0f50c0               movmskps eax, xmm0
0000000142cfc403  83f80f               cmp      eax, 0xf
0000000142cfc406  7528                 jne      0x142cfc430
0000000142cfc408  0f28442440           movaps   xmm0, xmmword ptr [rsp + 0x40]
0000000142cfc40d  41b401               mov      r12b, 1
0000000142cfc410  0f284c2450           movaps   xmm1, xmmword ptr [rsp + 0x50]
0000000142cfc415  0f1107               movups   xmmword ptr [rdi], xmm0
0000000142cfc418  0f28442470           movaps   xmm0, xmmword ptr [rsp + 0x70]
0000000142cfc41d  0f114f10             movups   xmmword ptr [rdi + 0x10], xmm1
0000000142cfc421  0f115720             movups   xmmword ptr [rdi + 0x20], xmm2
0000000142cfc425  0f114730             movups   xmmword ptr [rdi + 0x30], xmm0
0000000142cfc429  0f2995c0000000       movaps   xmmword ptr [rbp + 0xc0], xmm2
0000000142cfc430  4883c620             add      rsi, 0x20
0000000142cfc434  b9ffff0000           mov      ecx, 0xffff
0000000142cfc439  4983ef01             sub      r15, 1
0000000142cfc43d  0f85bdfeffff         jne      0x142cfc300
0000000142cfc443  440f288424f0010000   movaps   xmm8, xmmword ptr [rsp + 0x1f0]
0000000142cfc44c  410fb6c4             movzx    eax, r12b
0000000142cfc450  0f28bc2400020000     movaps   xmm7, xmmword ptr [rsp + 0x200]
0000000142cfc458  4c8bac2428020000     mov      r13, qword ptr [rsp + 0x228]
0000000142cfc460  488bb42430020000     mov      rsi, qword ptr [rsp + 0x230]
0000000142cfc468  488b8de0000000       mov      rcx, qword ptr [rbp + 0xe0]
0000000142cfc46f  4833cc               xor      rcx, rsp
0000000142cfc472  e8c9789cff           call     0x1426c3d40
0000000142cfc477  4881c438020000       add      rsp, 0x238
0000000142cfc47e  415f                 pop      r15
0000000142cfc480  415e                 pop      r14
0000000142cfc482  415c                 pop      r12
0000000142cfc484  5f                   pop      rdi
0000000142cfc485  5b                   pop      rbx
0000000142cfc486  5d                   pop      rbp
0000000142cfc487  c3                   ret      
