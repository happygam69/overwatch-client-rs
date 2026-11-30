; 0x142ccd550..0x142ccd695 linear .pdata disassembly
0000000142ccd550  4c8bdc               mov      r11, rsp
0000000142ccd553  4883ec78             sub      rsp, 0x78
0000000142ccd557  f30f105120           movss    xmm2, dword ptr [rcx + 0x20]
0000000142ccd55c  488bc2               mov      rax, rdx
0000000142ccd55f  0f297c2460           movaps   xmmword ptr [rsp + 0x60], xmm7
0000000142ccd564  450f2943d8           movaps   xmmword ptr [r11 - 0x28], xmm8
0000000142ccd569  450f294bc8           movaps   xmmword ptr [r11 - 0x38], xmm9
0000000142ccd56e  450f2953b8           movaps   xmmword ptr [r11 - 0x48], xmm10
0000000142ccd573  450f295ba8           movaps   xmmword ptr [r11 - 0x58], xmm11
0000000142ccd578  440f105910           movups   xmm11, xmmword ptr [rcx + 0x10]
0000000142ccd57d  450f296398           movaps   xmmword ptr [r11 - 0x68], xmm12
0000000142ccd582  410f28fb             movaps   xmm7, xmm11
0000000142ccd586  440f292c24           movaps   xmmword ptr [rsp], xmm13
0000000142ccd58b  410f28eb             movaps   xmm5, xmm11
0000000142ccd58f  440f1029             movups   xmm13, xmmword ptr [rcx]
0000000142ccd593  410fc6fbaa           shufps   xmm7, xmm11, 0xaa
0000000142ccd598  450f28d5             movaps   xmm10, xmm13
0000000142ccd59c  450fc6d5aa           shufps   xmm10, xmm13, 0xaa
0000000142ccd5a1  450f28c5             movaps   xmm8, xmm13
0000000142ccd5a5  450fc6c555           shufps   xmm8, xmm13, 0x55
0000000142ccd5aa  410f28ca             movaps   xmm1, xmm10
0000000142ccd5ae  410f594820           mulps    xmm1, xmmword ptr [r8 + 0x20]
0000000142ccd5b3  410f28c0             movaps   xmm0, xmm8
0000000142ccd5b7  410f594010           mulps    xmm0, xmmword ptr [r8 + 0x10]
0000000142ccd5bc  450f594110           mulps    xmm8, xmmword ptr [r9 + 0x10]
0000000142ccd5c1  450f595120           mulps    xmm10, xmmword ptr [r9 + 0x20]
0000000142ccd5c6  410fc6eb55           shufps   xmm5, xmm11, 0x55
0000000142ccd5cb  450fc6ed00           shufps   xmm13, xmm13, 0
0000000142ccd5d0  450f28e5             movaps   xmm12, xmm13
0000000142ccd5d4  450fc6db00           shufps   xmm11, xmm11, 0
0000000142ccd5d9  450f5920             mulps    xmm12, xmmword ptr [r8]
0000000142ccd5dd  450f28cb             movaps   xmm9, xmm11
0000000142ccd5e1  450f5929             mulps    xmm13, xmmword ptr [r9]
0000000142ccd5e5  450f5908             mulps    xmm9, xmmword ptr [r8]
0000000142ccd5e9  450f586030           addps    xmm12, xmmword ptr [r8 + 0x30]
0000000142ccd5ee  450f5919             mulps    xmm11, xmmword ptr [r9]
0000000142ccd5f2  450f586930           addps    xmm13, xmmword ptr [r9 + 0x30]
0000000142ccd5f7  450f584830           addps    xmm9, xmmword ptr [r8 + 0x30]
0000000142ccd5fc  440f58e0             addps    xmm12, xmm0
0000000142ccd600  0fc6d200             shufps   xmm2, xmm2, 0
0000000142ccd604  450f585930           addps    xmm11, xmmword ptr [r9 + 0x30]
0000000142ccd609  0f28c5               movaps   xmm0, xmm5
0000000142ccd60c  410f596910           mulps    xmm5, xmmword ptr [r9 + 0x10]
0000000142ccd611  410f594010           mulps    xmm0, xmmword ptr [r8 + 0x10]
0000000142ccd616  450f58e8             addps    xmm13, xmm8
0000000142ccd61a  450f2843d8           movaps   xmm8, xmmword ptr [r11 - 0x28]
0000000142ccd61f  440f58e1             addps    xmm12, xmm1
0000000142ccd623  0f28cf               movaps   xmm1, xmm7
0000000142ccd626  440f58dd             addps    xmm11, xmm5
0000000142ccd62a  410f594820           mulps    xmm1, xmmword ptr [r8 + 0x20]
0000000142ccd62f  410f597920           mulps    xmm7, xmmword ptr [r9 + 0x20]
0000000142ccd634  440f58c8             addps    xmm9, xmm0
0000000142ccd638  450f58ea             addps    xmm13, xmm10
0000000142ccd63c  450f2853b8           movaps   xmm10, xmmword ptr [r11 - 0x48]
0000000142ccd641  440f58c9             addps    xmm9, xmm1
0000000142ccd645  410f28cc             movaps   xmm1, xmm12
0000000142ccd649  440f58df             addps    xmm11, xmm7
0000000142ccd64d  0f287c2460           movaps   xmm7, xmmword ptr [rsp + 0x60]
0000000142ccd652  410f28c5             movaps   xmm0, xmm13
0000000142ccd656  450f5fe1             maxps    xmm12, xmm9
0000000142ccd65a  450f5feb             maxps    xmm13, xmm11
0000000142ccd65e  410f5dc9             minps    xmm1, xmm9
0000000142ccd662  450f284bc8           movaps   xmm9, xmmword ptr [r11 - 0x38]
0000000142ccd667  450f5fe5             maxps    xmm12, xmm13
0000000142ccd66b  440f282c24           movaps   xmm13, xmmword ptr [rsp]
0000000142ccd670  410f5dc3             minps    xmm0, xmm11
0000000142ccd674  450f285ba8           movaps   xmm11, xmmword ptr [r11 - 0x58]
0000000142ccd679  440f58e2             addps    xmm12, xmm2
0000000142ccd67d  0f5dc8               minps    xmm1, xmm0
0000000142ccd680  440f116210           movups   xmmword ptr [rdx + 0x10], xmm12
0000000142ccd685  450f286398           movaps   xmm12, xmmword ptr [r11 - 0x68]
0000000142ccd68a  0f5cca               subps    xmm1, xmm2
0000000142ccd68d  0f110a               movups   xmmword ptr [rdx], xmm1
0000000142ccd690  4883c478             add      rsp, 0x78
0000000142ccd694  c3                   ret      
