; 0x140cb5570..0x140cb56f7 linear .pdata disassembly
0000000140cb5570  4053                 push     rbx
0000000140cb5572  4881ecd0000000       sub      rsp, 0xd0
0000000140cb5579  488b842400010000     mov      rax, qword ptr [rsp + 0x100]
0000000140cb5581  488bd9               mov      rbx, rcx
0000000140cb5584  488d4c2430           lea      rcx, [rsp + 0x30]
0000000140cb5589  4889442420           mov      qword ptr [rsp + 0x20], rax
0000000140cb558e  e81d2e0000           call     0x140cb83b0
0000000140cb5593  84c0                 test     al, al
0000000140cb5595  0f8453010000         je       0x140cb56ee
0000000140cb559b  0f28542430           movaps   xmm2, xmmword ptr [rsp + 0x30]
0000000140cb55a0  0f286c2450           movaps   xmm5, xmmword ptr [rsp + 0x50]
0000000140cb55a5  0f281d44b24502       movaps   xmm3, xmmword ptr [rip + 0x245b244]
0000000140cb55ac  0f29b424c0000000     movaps   xmmword ptr [rsp + 0xc0], xmm6
0000000140cb55b4  0f29bc24b0000000     movaps   xmmword ptr [rsp + 0xb0], xmm7
0000000140cb55bc  0f287c2440           movaps   xmm7, xmmword ptr [rsp + 0x40]
0000000140cb55c1  440f298424a0000000   movaps   xmmword ptr [rsp + 0xa0], xmm8
0000000140cb55ca  440f28c2             movaps   xmm8, xmm2
0000000140cb55ce  440f298c2490000000   movaps   xmmword ptr [rsp + 0x90], xmm9
0000000140cb55d7  440f28cf             movaps   xmm9, xmm7
0000000140cb55db  440f29942480000000   movaps   xmmword ptr [rsp + 0x80], xmm10
0000000140cb55e4  440f28d5             movaps   xmm10, xmm5
0000000140cb55e8  440f295c2470         movaps   xmmword ptr [rsp + 0x70], xmm11
0000000140cb55ee  440f28da             movaps   xmm11, xmm2
0000000140cb55f2  440fc6dac9           shufps   xmm11, xmm2, 0xc9
0000000140cb55f7  440fc6c2d2           shufps   xmm8, xmm2, 0xd2
0000000140cb55fc  440fc6d5c9           shufps   xmm10, xmm5, 0xc9
0000000140cb5601  440fc6cfc9           shufps   xmm9, xmm7, 0xc9
0000000140cb5606  410f28c2             movaps   xmm0, xmm10
0000000140cb560a  450f59d0             mulps    xmm10, xmm8
0000000140cb560e  0fc6ffd2             shufps   xmm7, xmm7, 0xd2
0000000140cb5612  0f59c7               mulps    xmm0, xmm7
0000000140cb5615  0fc6edd2             shufps   xmm5, xmm5, 0xd2
0000000140cb5619  0f28e5               movaps   xmm4, xmm5
0000000140cb561c  450f59c1             mulps    xmm8, xmm9
0000000140cb5620  410f59eb             mulps    xmm5, xmm11
0000000140cb5624  440f59df             mulps    xmm11, xmm7
0000000140cb5628  0f28bc24b0000000     movaps   xmm7, xmmword ptr [rsp + 0xb0]
0000000140cb5630  410f59e1             mulps    xmm4, xmm9
0000000140cb5634  440f5cd5             subps    xmm10, xmm5
0000000140cb5638  440f288c2490000000   movaps   xmm9, xmmword ptr [rsp + 0x90]
0000000140cb5641  450f5cd8             subps    xmm11, xmm8
0000000140cb5645  440f288424a0000000   movaps   xmm8, xmmword ptr [rsp + 0xa0]
0000000140cb564e  0f5ce0               subps    xmm4, xmm0
0000000140cb5651  0f28cc               movaps   xmm1, xmm4
0000000140cb5654  0f59ca               mulps    xmm1, xmm2
0000000140cb5657  0f28d1               movaps   xmm2, xmm1
0000000140cb565a  0f28c1               movaps   xmm0, xmm1
0000000140cb565d  0fc6c100             shufps   xmm0, xmm1, 0
0000000140cb5661  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000140cb5665  0f58d0               addps    xmm2, xmm0
0000000140cb5668  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000140cb566c  0f58d1               addps    xmm2, xmm1
0000000140cb566f  0f53ca               rcpps    xmm1, xmm2
0000000140cb5672  0f28c1               movaps   xmm0, xmm1
0000000140cb5675  0f59c2               mulps    xmm0, xmm2
0000000140cb5678  0f1013               movups   xmm2, xmmword ptr [rbx]
0000000140cb567b  0f5cd8               subps    xmm3, xmm0
0000000140cb567e  0f28c2               movaps   xmm0, xmm2
0000000140cb5681  0fc6c255             shufps   xmm0, xmm2, 0x55
0000000140cb5685  0f59d9               mulps    xmm3, xmm1
0000000140cb5688  440f59d3             mulps    xmm10, xmm3
0000000140cb568c  0f28f3               movaps   xmm6, xmm3
0000000140cb568f  440f59db             mulps    xmm11, xmm3
0000000140cb5693  0f59f4               mulps    xmm6, xmm4
0000000140cb5696  0f28de               movaps   xmm3, xmm6
0000000140cb5699  0f28ce               movaps   xmm1, xmm6
0000000140cb569c  410fc6da55           shufps   xmm3, xmm10, 0x55
0000000140cb56a1  410fc6db58           shufps   xmm3, xmm11, 0x58
0000000140cb56a6  0f59d8               mulps    xmm3, xmm0
0000000140cb56a9  0f28c2               movaps   xmm0, xmm2
0000000140cb56ac  410fc6f2aa           shufps   xmm6, xmm10, 0xaa
0000000140cb56b1  410fc6ca00           shufps   xmm1, xmm10, 0
0000000140cb56b6  440f28942480000000   movaps   xmm10, xmmword ptr [rsp + 0x80]
0000000140cb56bf  410fc6f3a8           shufps   xmm6, xmm11, 0xa8
0000000140cb56c4  0fc6c200             shufps   xmm0, xmm2, 0
0000000140cb56c8  410fc6cb08           shufps   xmm1, xmm11, 8
0000000140cb56cd  440f285c2470         movaps   xmm11, xmmword ptr [rsp + 0x70]
0000000140cb56d3  0f59c8               mulps    xmm1, xmm0
0000000140cb56d6  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000140cb56da  0f59f2               mulps    xmm6, xmm2
0000000140cb56dd  0f58d9               addps    xmm3, xmm1
0000000140cb56e0  0f58de               addps    xmm3, xmm6
0000000140cb56e3  0f28b424c0000000     movaps   xmm6, xmmword ptr [rsp + 0xc0]
0000000140cb56eb  0f111b               movups   xmmword ptr [rbx], xmm3
0000000140cb56ee  4881c4d0000000       add      rsp, 0xd0
0000000140cb56f5  5b                   pop      rbx
0000000140cb56f6  c3                   ret      
