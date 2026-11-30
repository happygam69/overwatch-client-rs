; 0x142cd39a0..0x142cd3a4f linear .pdata disassembly
0000000142cd39a0  4883ec28             sub      rsp, 0x28
0000000142cd39a4  448b5130             mov      r10d, dword ptr [rcx + 0x30]
0000000142cd39a8  4c8bda               mov      r11, rdx
0000000142cd39ab  488b5110             mov      rdx, qword ptr [rcx + 0x10]
0000000142cd39af  4533c9               xor      r9d, r9d
0000000142cd39b2  0f282d47102b00       movaps   xmm5, xmmword ptr [rip + 0x2b1047]
0000000142cd39b9  b901000000           mov      ecx, 1
0000000142cd39be  0f29742410           movaps   xmmword ptr [rsp + 0x10], xmm6
0000000142cd39c3  0f1032               movups   xmm6, xmmword ptr [rdx]
0000000142cd39c6  0f28de               movaps   xmm3, xmm6
0000000142cd39c9  443bd1               cmp      r10d, ecx
0000000142cd39cc  7e70                 jle      0x142cd3a3e
0000000142cd39ce  0f293c24             movaps   xmmword ptr [rsp], xmm7
0000000142cd39d2  4883c210             add      rdx, 0x10
0000000142cd39d6  410f1038             movups   xmm7, xmmword ptr [r8]
0000000142cd39da  660f1f440000         nop      word ptr [rax + rax]
0000000142cd39e0  0f1022               movups   xmm4, xmmword ptr [rdx]
0000000142cd39e3  0f28d4               movaps   xmm2, xmm4
0000000142cd39e6  0f5cd6               subps    xmm2, xmm6
0000000142cd39e9  0f59d7               mulps    xmm2, xmm7
0000000142cd39ec  0f28ca               movaps   xmm1, xmm2
0000000142cd39ef  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cd39f3  f30f58d1             addss    xmm2, xmm1
0000000142cd39f7  0f28c1               movaps   xmm0, xmm1
0000000142cd39fa  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cd39fe  f30f58d0             addss    xmm2, xmm0
0000000142cd3a02  0f28c5               movaps   xmm0, xmm5
0000000142cd3a05  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cd3a09  0fc2c201             cmpltps  xmm0, xmm2
0000000142cd3a0d  0f50c0               movmskps eax, xmm0
0000000142cd3a10  83f80f               cmp      eax, 0xf
0000000142cd3a13  7509                 jne      0x142cd3a1e
0000000142cd3a15  0f28dc               movaps   xmm3, xmm4
0000000142cd3a18  0f28ea               movaps   xmm5, xmm2
0000000142cd3a1b  448bc9               mov      r9d, ecx
0000000142cd3a1e  ffc1                 inc      ecx
0000000142cd3a20  4883c210             add      rdx, 0x10
0000000142cd3a24  413bca               cmp      ecx, r10d
0000000142cd3a27  7cb7                 jl       0x142cd39e0
0000000142cd3a29  0f283c24             movaps   xmm7, xmmword ptr [rsp]
0000000142cd3a2d  418bc1               mov      eax, r9d
0000000142cd3a30  410f111b             movups   xmmword ptr [r11], xmm3
0000000142cd3a34  0f28742410           movaps   xmm6, xmmword ptr [rsp + 0x10]
0000000142cd3a39  4883c428             add      rsp, 0x28
0000000142cd3a3d  c3                   ret      
0000000142cd3a3e  410f1133             movups   xmmword ptr [r11], xmm6
0000000142cd3a42  418bc1               mov      eax, r9d
0000000142cd3a45  0f28742410           movaps   xmm6, xmmword ptr [rsp + 0x10]
0000000142cd3a4a  4883c428             add      rsp, 0x28
0000000142cd3a4e  c3                   ret      
