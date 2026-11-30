; 0x142ccd380..0x142ccd410 linear .pdata disassembly
0000000142ccd380  4883ec18             sub      rsp, 0x18
0000000142ccd384  0f1009               movups   xmm1, xmmword ptr [rcx]
0000000142ccd387  488bc2               mov      rax, rdx
0000000142ccd38a  0f293c24             movaps   xmmword ptr [rsp], xmm7
0000000142ccd38e  0f28c1               movaps   xmm0, xmm1
0000000142ccd391  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142ccd395  0f28f9               movaps   xmm7, xmm1
0000000142ccd398  410f594010           mulps    xmm0, xmmword ptr [r8 + 0x10]
0000000142ccd39d  0fc6f900             shufps   xmm7, xmm1, 0
0000000142ccd3a1  410f5938             mulps    xmm7, xmmword ptr [r8]
0000000142ccd3a5  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142ccd3a9  410f594820           mulps    xmm1, xmmword ptr [r8 + 0x20]
0000000142ccd3ae  410f587830           addps    xmm7, xmmword ptr [r8 + 0x30]
0000000142ccd3b3  0f58f8               addps    xmm7, xmm0
0000000142ccd3b6  0f58f9               addps    xmm7, xmm1
0000000142ccd3b9  0f104910             movups   xmm1, xmmword ptr [rcx + 0x10]
0000000142ccd3bd  0f28e1               movaps   xmm4, xmm1
0000000142ccd3c0  0f28c1               movaps   xmm0, xmm1
0000000142ccd3c3  0fc6e100             shufps   xmm4, xmm1, 0
0000000142ccd3c7  410f5920             mulps    xmm4, xmmword ptr [r8]
0000000142ccd3cb  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142ccd3cf  410f594010           mulps    xmm0, xmmword ptr [r8 + 0x10]
0000000142ccd3d4  410f586030           addps    xmm4, xmmword ptr [r8 + 0x30]
0000000142ccd3d9  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142ccd3dd  410f594820           mulps    xmm1, xmmword ptr [r8 + 0x20]
0000000142ccd3e2  0f58e0               addps    xmm4, xmm0
0000000142ccd3e5  0f28c7               movaps   xmm0, xmm7
0000000142ccd3e8  0f58e1               addps    xmm4, xmm1
0000000142ccd3eb  f30f104920           movss    xmm1, dword ptr [rcx + 0x20]
0000000142ccd3f0  0fc6c900             shufps   xmm1, xmm1, 0
0000000142ccd3f4  0f5ffc               maxps    xmm7, xmm4
0000000142ccd3f7  0f5dc4               minps    xmm0, xmm4
0000000142ccd3fa  0f58f9               addps    xmm7, xmm1
0000000142ccd3fd  0f5cc1               subps    xmm0, xmm1
0000000142ccd400  0f117a10             movups   xmmword ptr [rdx + 0x10], xmm7
0000000142ccd404  0f283c24             movaps   xmm7, xmmword ptr [rsp]
0000000142ccd408  0f1102               movups   xmmword ptr [rdx], xmm0
0000000142ccd40b  4883c418             add      rsp, 0x18
0000000142ccd40f  c3                   ret      
