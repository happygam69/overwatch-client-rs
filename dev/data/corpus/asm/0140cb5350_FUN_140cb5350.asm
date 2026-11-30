; 0x140cb5350..0x140cb550b linear .pdata disassembly
0000000140cb5350  4053                 push     rbx
0000000140cb5352  4881ecd0000000       sub      rsp, 0xd0
0000000140cb5359  488b842400010000     mov      rax, qword ptr [rsp + 0x100]
0000000140cb5361  488bd9               mov      rbx, rcx
0000000140cb5364  488d4c2430           lea      rcx, [rsp + 0x30]
0000000140cb5369  4889442420           mov      qword ptr [rsp + 0x20], rax
0000000140cb536e  e83d300000           call     0x140cb83b0
0000000140cb5373  84c0                 test     al, al
0000000140cb5375  0f8487010000         je       0x140cb5502
0000000140cb537b  0f28542430           movaps   xmm2, xmmword ptr [rsp + 0x30]
0000000140cb5380  0f286c2450           movaps   xmm5, xmmword ptr [rsp + 0x50]
0000000140cb5385  0f281d64b44502       movaps   xmm3, xmmword ptr [rip + 0x245b464]
0000000140cb538c  0f29b424c0000000     movaps   xmmword ptr [rsp + 0xc0], xmm6
0000000140cb5394  0f28742440           movaps   xmm6, xmmword ptr [rsp + 0x40]
0000000140cb5399  0f29bc24b0000000     movaps   xmmword ptr [rsp + 0xb0], xmm7
0000000140cb53a1  0f28fa               movaps   xmm7, xmm2
0000000140cb53a4  0fc6fad2             shufps   xmm7, xmm2, 0xd2
0000000140cb53a8  440f298424a0000000   movaps   xmmword ptr [rsp + 0xa0], xmm8
0000000140cb53b1  440f28c6             movaps   xmm8, xmm6
0000000140cb53b5  440f298c2490000000   movaps   xmmword ptr [rsp + 0x90], xmm9
0000000140cb53be  440f28cd             movaps   xmm9, xmm5
0000000140cb53c2  440fc6cdc9           shufps   xmm9, xmm5, 0xc9
0000000140cb53c7  0fc6edd2             shufps   xmm5, xmm5, 0xd2
0000000140cb53cb  410f28c1             movaps   xmm0, xmm9
0000000140cb53cf  0f28e5               movaps   xmm4, xmm5
0000000140cb53d2  440f29942480000000   movaps   xmmword ptr [rsp + 0x80], xmm10
0000000140cb53db  440f295c2470         movaps   xmmword ptr [rsp + 0x70], xmm11
0000000140cb53e1  440f28da             movaps   xmm11, xmm2
0000000140cb53e5  440fc6dac9           shufps   xmm11, xmm2, 0xc9
0000000140cb53ea  410f59eb             mulps    xmm5, xmm11
0000000140cb53ee  440fc6c6c9           shufps   xmm8, xmm6, 0xc9
0000000140cb53f3  410f59e0             mulps    xmm4, xmm8
0000000140cb53f7  0fc6f6d2             shufps   xmm6, xmm6, 0xd2
0000000140cb53fb  0f59c6               mulps    xmm0, xmm6
0000000140cb53fe  440f59cf             mulps    xmm9, xmm7
0000000140cb5402  440f59de             mulps    xmm11, xmm6
0000000140cb5406  0f5ce0               subps    xmm4, xmm0
0000000140cb5409  410f59f8             mulps    xmm7, xmm8
0000000140cb540d  440f5ccd             subps    xmm9, xmm5
0000000140cb5411  0f28cc               movaps   xmm1, xmm4
0000000140cb5414  440f5cdf             subps    xmm11, xmm7
0000000140cb5418  0f59ca               mulps    xmm1, xmm2
0000000140cb541b  0f28d1               movaps   xmm2, xmm1
0000000140cb541e  0f28c1               movaps   xmm0, xmm1
0000000140cb5421  0fc6c100             shufps   xmm0, xmm1, 0
0000000140cb5425  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000140cb5429  0f58d0               addps    xmm2, xmm0
0000000140cb542c  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000140cb5430  0f58d1               addps    xmm2, xmm1
0000000140cb5433  0f53ca               rcpps    xmm1, xmm2
0000000140cb5436  0f28c1               movaps   xmm0, xmm1
0000000140cb5439  0f59c2               mulps    xmm0, xmm2
0000000140cb543c  0f5cd8               subps    xmm3, xmm0
0000000140cb543f  0f59d9               mulps    xmm3, xmm1
0000000140cb5442  0f284c2460           movaps   xmm1, xmmword ptr [rsp + 0x60]
0000000140cb5447  0f28c1               movaps   xmm0, xmm1
0000000140cb544a  0fc6c100             shufps   xmm0, xmm1, 0
0000000140cb544e  440f59cb             mulps    xmm9, xmm3
0000000140cb5452  440f28d3             movaps   xmm10, xmm3
0000000140cb5456  440f59d4             mulps    xmm10, xmm4
0000000140cb545a  0f28e1               movaps   xmm4, xmm1
0000000140cb545d  0fc6e155             shufps   xmm4, xmm1, 0x55
0000000140cb5461  440f59db             mulps    xmm11, xmm3
0000000140cb5465  0f101b               movups   xmm3, xmmword ptr [rbx]
0000000140cb5468  410f28ea             movaps   xmm5, xmm10
0000000140cb546c  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000140cb5470  410f28d2             movaps   xmm2, xmm10
0000000140cb5474  410fc6e900           shufps   xmm5, xmm9, 0
0000000140cb5479  410fc6eb08           shufps   xmm5, xmm11, 8
0000000140cb547e  0f59c5               mulps    xmm0, xmm5
0000000140cb5481  410fc6d155           shufps   xmm2, xmm9, 0x55
0000000140cb5486  410fc6d358           shufps   xmm2, xmm11, 0x58
0000000140cb548b  0f59e2               mulps    xmm4, xmm2
0000000140cb548e  450fc6d1aa           shufps   xmm10, xmm9, 0xaa
0000000140cb5493  450fc6d3a8           shufps   xmm10, xmm11, 0xa8
0000000140cb5498  410f59ca             mulps    xmm1, xmm10
0000000140cb549c  0f58e0               addps    xmm4, xmm0
0000000140cb549f  0f28c3               movaps   xmm0, xmm3
0000000140cb54a2  0fc6c300             shufps   xmm0, xmm3, 0
0000000140cb54a6  0f59c5               mulps    xmm0, xmm5
0000000140cb54a9  0f58e1               addps    xmm4, xmm1
0000000140cb54ac  0f28cb               movaps   xmm1, xmm3
0000000140cb54af  0fc6cb55             shufps   xmm1, xmm3, 0x55
0000000140cb54b3  0f59ca               mulps    xmm1, xmm2
0000000140cb54b6  0fc6dbaa             shufps   xmm3, xmm3, 0xaa
0000000140cb54ba  0f57258f785d02       xorps    xmm4, xmmword ptr [rip + 0x25d788f]
0000000140cb54c1  410f59da             mulps    xmm3, xmm10
0000000140cb54c5  0f58c8               addps    xmm1, xmm0
0000000140cb54c8  0f58cb               addps    xmm1, xmm3
0000000140cb54cb  0f58e1               addps    xmm4, xmm1
0000000140cb54ce  440f285c2470         movaps   xmm11, xmmword ptr [rsp + 0x70]
0000000140cb54d4  440f28942480000000   movaps   xmm10, xmmword ptr [rsp + 0x80]
0000000140cb54dd  440f288c2490000000   movaps   xmm9, xmmword ptr [rsp + 0x90]
0000000140cb54e6  440f288424a0000000   movaps   xmm8, xmmword ptr [rsp + 0xa0]
0000000140cb54ef  0f28bc24b0000000     movaps   xmm7, xmmword ptr [rsp + 0xb0]
0000000140cb54f7  0f28b424c0000000     movaps   xmm6, xmmword ptr [rsp + 0xc0]
0000000140cb54ff  0f1123               movups   xmmword ptr [rbx], xmm4
0000000140cb5502  4881c4d0000000       add      rsp, 0xd0
0000000140cb5509  5b                   pop      rbx
0000000140cb550a  c3                   ret      
