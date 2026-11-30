; 0x142cc5a90..0x142cc5b3f linear .pdata disassembly
0000000142cc5a90  4883ec28             sub      rsp, 0x28
0000000142cc5a94  448b5108             mov      r10d, dword ptr [rcx + 8]
0000000142cc5a98  4c8bda               mov      r11, rdx
0000000142cc5a9b  488b11               mov      rdx, qword ptr [rcx]
0000000142cc5a9e  4533c9               xor      r9d, r9d
0000000142cc5aa1  0f282d58ef2b00       movaps   xmm5, xmmword ptr [rip + 0x2bef58]
0000000142cc5aa8  b901000000           mov      ecx, 1
0000000142cc5aad  0f29742410           movaps   xmmword ptr [rsp + 0x10], xmm6
0000000142cc5ab2  0f1032               movups   xmm6, xmmword ptr [rdx]
0000000142cc5ab5  0f28de               movaps   xmm3, xmm6
0000000142cc5ab8  443bd1               cmp      r10d, ecx
0000000142cc5abb  7e71                 jle      0x142cc5b2e
0000000142cc5abd  0f293c24             movaps   xmmword ptr [rsp], xmm7
0000000142cc5ac1  4883c210             add      rdx, 0x10
0000000142cc5ac5  410f1038             movups   xmm7, xmmword ptr [r8]
0000000142cc5ac9  0f1f8000000000       nop      dword ptr [rax]
0000000142cc5ad0  0f1022               movups   xmm4, xmmword ptr [rdx]
0000000142cc5ad3  0f28d4               movaps   xmm2, xmm4
0000000142cc5ad6  0f5cd6               subps    xmm2, xmm6
0000000142cc5ad9  0f59d7               mulps    xmm2, xmm7
0000000142cc5adc  0f28ca               movaps   xmm1, xmm2
0000000142cc5adf  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cc5ae3  f30f58d1             addss    xmm2, xmm1
0000000142cc5ae7  0f28c1               movaps   xmm0, xmm1
0000000142cc5aea  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc5aee  f30f58d0             addss    xmm2, xmm0
0000000142cc5af2  0f28c5               movaps   xmm0, xmm5
0000000142cc5af5  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cc5af9  0fc2c201             cmpltps  xmm0, xmm2
0000000142cc5afd  0f50c0               movmskps eax, xmm0
0000000142cc5b00  83f80f               cmp      eax, 0xf
0000000142cc5b03  7509                 jne      0x142cc5b0e
0000000142cc5b05  0f28dc               movaps   xmm3, xmm4
0000000142cc5b08  0f28ea               movaps   xmm5, xmm2
0000000142cc5b0b  448bc9               mov      r9d, ecx
0000000142cc5b0e  ffc1                 inc      ecx
0000000142cc5b10  4883c210             add      rdx, 0x10
0000000142cc5b14  413bca               cmp      ecx, r10d
0000000142cc5b17  7cb7                 jl       0x142cc5ad0
0000000142cc5b19  0f283c24             movaps   xmm7, xmmword ptr [rsp]
0000000142cc5b1d  418bc1               mov      eax, r9d
0000000142cc5b20  410f111b             movups   xmmword ptr [r11], xmm3
0000000142cc5b24  0f28742410           movaps   xmm6, xmmword ptr [rsp + 0x10]
0000000142cc5b29  4883c428             add      rsp, 0x28
0000000142cc5b2d  c3                   ret      
0000000142cc5b2e  410f1133             movups   xmmword ptr [r11], xmm6
0000000142cc5b32  418bc1               mov      eax, r9d
0000000142cc5b35  0f28742410           movaps   xmm6, xmmword ptr [rsp + 0x10]
0000000142cc5b3a  4883c428             add      rsp, 0x28
0000000142cc5b3e  c3                   ret      
