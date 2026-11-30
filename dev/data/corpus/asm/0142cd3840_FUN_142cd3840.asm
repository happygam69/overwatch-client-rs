; 0x142cd3840..0x142cd38cb linear .pdata disassembly
0000000142cd3840  4883ec18             sub      rsp, 0x18
0000000142cd3844  4c634934             movsxd   r9, dword ptr [rcx + 0x34]
0000000142cd3848  660f6f1d50df2a00     movdqa   xmm3, xmmword ptr [rip + 0x2adf50]
0000000142cd3850  0f571db9969100       xorps    xmm3, xmmword ptr [rip + 0x9196b9]
0000000142cd3857  0f282da2112b00       movaps   xmm5, xmmword ptr [rip + 0x2b11a2]
0000000142cd385e  4d85c9               test     r9, r9
0000000142cd3861  7e5d                 jle      0x142cd38c0
0000000142cd3863  488b4918             mov      rcx, qword ptr [rcx + 0x18]
0000000142cd3867  0f293424             movaps   xmmword ptr [rsp], xmm6
0000000142cd386b  410f1030             movups   xmm6, xmmword ptr [r8]
0000000142cd386f  90                   nop      
0000000142cd3870  0f1021               movups   xmm4, xmmword ptr [rcx]
0000000142cd3873  0f28d4               movaps   xmm2, xmm4
0000000142cd3876  0f59d6               mulps    xmm2, xmm6
0000000142cd3879  0f28ca               movaps   xmm1, xmm2
0000000142cd387c  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cd3880  f30f58d1             addss    xmm2, xmm1
0000000142cd3884  0f28c1               movaps   xmm0, xmm1
0000000142cd3887  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cd388b  0f28cc               movaps   xmm1, xmm4
0000000142cd388e  0fc6ccff             shufps   xmm1, xmm4, 0xff
0000000142cd3892  f30f58d0             addss    xmm2, xmm0
0000000142cd3896  0f28c3               movaps   xmm0, xmm3
0000000142cd3899  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cd389d  0f5cd1               subps    xmm2, xmm1
0000000142cd38a0  0fc2c201             cmpltps  xmm0, xmm2
0000000142cd38a4  0f50c0               movmskps eax, xmm0
0000000142cd38a7  83f80f               cmp      eax, 0xf
0000000142cd38aa  7506                 jne      0x142cd38b2
0000000142cd38ac  0f28da               movaps   xmm3, xmm2
0000000142cd38af  0f28ec               movaps   xmm5, xmm4
0000000142cd38b2  4883c110             add      rcx, 0x10
0000000142cd38b6  4983e901             sub      r9, 1
0000000142cd38ba  75b4                 jne      0x142cd3870
0000000142cd38bc  0f283424             movaps   xmm6, xmmword ptr [rsp]
0000000142cd38c0  488bc2               mov      rax, rdx
0000000142cd38c3  0f112a               movups   xmmword ptr [rdx], xmm5
0000000142cd38c6  4883c418             add      rsp, 0x18
0000000142cd38ca  c3                   ret      
