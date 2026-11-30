; 0x142ccf460..0x142ccf4e2 linear .pdata disassembly
0000000142ccf460  4883ec18             sub      rsp, 0x18
0000000142ccf464  0f104910             movups   xmm1, xmmword ptr [rcx + 0x10]
0000000142ccf468  488bc2               mov      rax, rdx
0000000142ccf46b  0f293c24             movaps   xmmword ptr [rsp], xmm7
0000000142ccf46f  0f28c1               movaps   xmm0, xmm1
0000000142ccf472  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142ccf476  0f28f9               movaps   xmm7, xmm1
0000000142ccf479  410f594010           mulps    xmm0, xmmword ptr [r8 + 0x10]
0000000142ccf47e  0fc6f900             shufps   xmm7, xmm1, 0
0000000142ccf482  410f5938             mulps    xmm7, xmmword ptr [r8]
0000000142ccf486  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142ccf48a  410f594820           mulps    xmm1, xmmword ptr [r8 + 0x20]
0000000142ccf48f  410f587830           addps    xmm7, xmmword ptr [r8 + 0x30]
0000000142ccf494  0f58f8               addps    xmm7, xmm0
0000000142ccf497  0f58f9               addps    xmm7, xmm1
0000000142ccf49a  0f104920             movups   xmm1, xmmword ptr [rcx + 0x20]
0000000142ccf49e  0f28d1               movaps   xmm2, xmm1
0000000142ccf4a1  0f28c1               movaps   xmm0, xmm1
0000000142ccf4a4  0fc6d100             shufps   xmm2, xmm1, 0
0000000142ccf4a8  410f5910             mulps    xmm2, xmmword ptr [r8]
0000000142ccf4ac  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142ccf4b0  410f594010           mulps    xmm0, xmmword ptr [r8 + 0x10]
0000000142ccf4b5  410f585030           addps    xmm2, xmmword ptr [r8 + 0x30]
0000000142ccf4ba  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142ccf4be  410f594820           mulps    xmm1, xmmword ptr [r8 + 0x20]
0000000142ccf4c3  0f58d0               addps    xmm2, xmm0
0000000142ccf4c6  0f28c7               movaps   xmm0, xmm7
0000000142ccf4c9  0f58d1               addps    xmm2, xmm1
0000000142ccf4cc  0f5ffa               maxps    xmm7, xmm2
0000000142ccf4cf  0f5dc2               minps    xmm0, xmm2
0000000142ccf4d2  0f117a10             movups   xmmword ptr [rdx + 0x10], xmm7
0000000142ccf4d6  0f283c24             movaps   xmm7, xmmword ptr [rsp]
0000000142ccf4da  0f1102               movups   xmmword ptr [rdx], xmm0
0000000142ccf4dd  4883c418             add      rsp, 0x18
0000000142ccf4e1  c3                   ret      
