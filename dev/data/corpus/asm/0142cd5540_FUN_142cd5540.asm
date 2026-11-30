; 0x142cd5540..0x142cd56de linear .pdata disassembly
0000000142cd5540  4883ec68             sub      rsp, 0x68
0000000142cd5544  48634138             movsxd   rax, dword ptr [rcx + 0x38]
0000000142cd5548  0f29742450           movaps   xmmword ptr [rsp + 0x50], xmm6
0000000142cd554d  0f1031               movups   xmm6, xmmword ptr [rcx]
0000000142cd5550  0f297c2440           movaps   xmmword ptr [rsp + 0x40], xmm7
0000000142cd5555  0f107910             movups   xmm7, xmmword ptr [rcx + 0x10]
0000000142cd5559  440f294c2420         movaps   xmmword ptr [rsp + 0x20], xmm9
0000000142cd555f  440f104950           movups   xmm9, xmmword ptr [rcx + 0x50]
0000000142cd5564  85c0                 test     eax, eax
0000000142cd5566  0f8e4e010000         jle      0x142cd56ba
0000000142cd556c  0f106140             movups   xmm4, xmmword ptr [rcx + 0x40]
0000000142cd5570  4c8b5130             mov      r10, qword ptr [rcx + 0x30]
0000000142cd5574  0f28dc               movaps   xmm3, xmm4
0000000142cd5577  660f6f2d71f63c00     movdqa   xmm5, xmmword ptr [rip + 0x3cf671]
0000000142cd557f  0f58dc               addps    xmm3, xmm4
0000000142cd5582  440f29442430         movaps   xmmword ptr [rsp + 0x30], xmm8
0000000142cd5588  488bc8               mov      rcx, rax
0000000142cd558b  440f29542410         movaps   xmmword ptr [rsp + 0x10], xmm10
0000000142cd5591  440f291c24           movaps   xmmword ptr [rsp], xmm11
0000000142cd5596  0f28d3               movaps   xmm2, xmm3
0000000142cd5599  0f28cb               movaps   xmm1, xmm3
0000000142cd559c  0f59d4               mulps    xmm2, xmm4
0000000142cd559f  0fc6cbe6             shufps   xmm1, xmm3, 0xe6
0000000142cd55a3  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142cd55a7  0f28c2               movaps   xmm0, xmm2
0000000142cd55aa  0fc6c2c1             shufps   xmm0, xmm2, 0xc1
0000000142cd55ae  0f54058bf53c00       andps    xmm0, xmmword ptr [rip + 0x3cf58b]
0000000142cd55b5  0fc6d2da             shufps   xmm2, xmm2, 0xda
0000000142cd55b9  0f5ce8               subps    xmm5, xmm0
0000000142cd55bc  0f54157df53c00       andps    xmm2, xmmword ptr [rip + 0x3cf57d]
0000000142cd55c3  0f28c4               movaps   xmm0, xmm4
0000000142cd55c6  0fc6c4d0             shufps   xmm0, xmm4, 0xd0
0000000142cd55ca  0f59c8               mulps    xmm1, xmm0
0000000142cd55cd  0fc6e4ff             shufps   xmm4, xmm4, 0xff
0000000142cd55d1  0f5cea               subps    xmm5, xmm2
0000000142cd55d4  0f59e3               mulps    xmm4, xmm3
0000000142cd55d7  440f28d5             movaps   xmm10, xmm5
0000000142cd55db  440f28dd             movaps   xmm11, xmm5
0000000142cd55df  440f28c4             movaps   xmm8, xmm4
0000000142cd55e3  440f58c1             addps    xmm8, xmm1
0000000142cd55e7  0f5ccc               subps    xmm1, xmm4
0000000142cd55ea  410f28c0             movaps   xmm0, xmm8
0000000142cd55ee  0fc6c149             shufps   xmm0, xmm1, 0x49
0000000142cd55f2  0fc6c078             shufps   xmm0, xmm0, 0x78
0000000142cd55f6  440fc6c1a0           shufps   xmm8, xmm1, 0xa0
0000000142cd55fb  410f100a             movups   xmm1, xmmword ptr [r10]
0000000142cd55ff  440fc6d04c           shufps   xmm10, xmm0, 0x4c
0000000142cd5604  0f28e1               movaps   xmm4, xmm1
0000000142cd5607  0fc6e100             shufps   xmm4, xmm1, 0
0000000142cd560b  440fc6d8ed           shufps   xmm11, xmm0, 0xed
0000000142cd5610  0f28c1               movaps   xmm0, xmm1
0000000142cd5613  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cd5617  450fc6d278           shufps   xmm10, xmm10, 0x78
0000000142cd561c  410f59e2             mulps    xmm4, xmm10
0000000142cd5620  450fc6db72           shufps   xmm11, xmm11, 0x72
0000000142cd5625  410f59c3             mulps    xmm0, xmm11
0000000142cd5629  450fc6c088           shufps   xmm8, xmm8, 0x88
0000000142cd562e  440fc6c5e4           shufps   xmm8, xmm5, 0xe4
0000000142cd5633  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142cd5637  410f59c8             mulps    xmm1, xmm8
0000000142cd563b  0f58e0               addps    xmm4, xmm0
0000000142cd563e  0f58e1               addps    xmm4, xmm1
0000000142cd5641  0f28dc               movaps   xmm3, xmm4
0000000142cd5644  4883f801             cmp      rax, 1
0000000142cd5648  7e3e                 jle      0x142cd5688
0000000142cd564a  498d4210             lea      rax, [r10 + 0x10]
0000000142cd564e  48ffc9               dec      rcx
0000000142cd5651  0f1008               movups   xmm1, xmmword ptr [rax]
0000000142cd5654  4883c010             add      rax, 0x10
0000000142cd5658  0f28d1               movaps   xmm2, xmm1
0000000142cd565b  0f28c1               movaps   xmm0, xmm1
0000000142cd565e  0fc6d100             shufps   xmm2, xmm1, 0
0000000142cd5662  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cd5666  410f59d2             mulps    xmm2, xmm10
0000000142cd566a  410f59c3             mulps    xmm0, xmm11
0000000142cd566e  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142cd5672  410f59c8             mulps    xmm1, xmm8
0000000142cd5676  0f58d0               addps    xmm2, xmm0
0000000142cd5679  0f58d1               addps    xmm2, xmm1
0000000142cd567c  0f5de2               minps    xmm4, xmm2
0000000142cd567f  0f5fda               maxps    xmm3, xmm2
0000000142cd5682  4883e901             sub      rcx, 1
0000000142cd5686  75c9                 jne      0x142cd5651
0000000142cd5688  440f281c24           movaps   xmm11, xmmword ptr [rsp]
0000000142cd568d  0f28c3               movaps   xmm0, xmm3
0000000142cd5690  440f28542410         movaps   xmm10, xmmword ptr [rsp + 0x10]
0000000142cd5696  0f58c4               addps    xmm0, xmm4
0000000142cd5699  440f28442430         movaps   xmm8, xmmword ptr [rsp + 0x30]
0000000142cd569f  0f5cdc               subps    xmm3, xmm4
0000000142cd56a2  0f590517799100       mulps    xmm0, xmmword ptr [rip + 0x917917]
0000000142cd56a9  0f591d10799100       mulps    xmm3, xmmword ptr [rip + 0x917910]
0000000142cd56b0  0f58f0               addps    xmm6, xmm0
0000000142cd56b3  0f58f8               addps    xmm7, xmm0
0000000142cd56b6  440f58cb             addps    xmm9, xmm3
0000000142cd56ba  410f1130             movups   xmmword ptr [r8], xmm6
0000000142cd56be  488bc2               mov      rax, rdx
0000000142cd56c1  0f28742450           movaps   xmm6, xmmword ptr [rsp + 0x50]
0000000142cd56c6  410f1139             movups   xmmword ptr [r9], xmm7
0000000142cd56ca  0f287c2440           movaps   xmm7, xmmword ptr [rsp + 0x40]
0000000142cd56cf  440f110a             movups   xmmword ptr [rdx], xmm9
0000000142cd56d3  440f284c2420         movaps   xmm9, xmmword ptr [rsp + 0x20]
0000000142cd56d9  4883c468             add      rsp, 0x68
0000000142cd56dd  c3                   ret      
