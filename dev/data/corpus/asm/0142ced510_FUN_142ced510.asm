; 0x142ced510..0x142ced5a5 linear .pdata disassembly
0000000142ced510  4883ec18             sub      rsp, 0x18
0000000142ced514  4c8b4210             mov      r8, qword ptr [rdx + 0x10]
0000000142ced518  4c8bca               mov      r9, rdx
0000000142ced51b  488b02               mov      rax, qword ptr [rdx]
0000000142ced51e  0f57c0               xorps    xmm0, xmm0
0000000142ced521  f30f101dbbd52800     movss    xmm3, dword ptr [rip + 0x28d5bb]
0000000142ced529  4899                 cqo      
0000000142ced52b  49f7f8               idiv     r8
0000000142ced52e  f3490f2ac0           cvtsi2ss xmm0, r8
0000000142ced533  48c744240800000000   mov      qword ptr [rsp + 8], 0
0000000142ced53c  0f280c24             movaps   xmm1, xmmword ptr [rsp]
0000000142ced540  0f57e4               xorps    xmm4, xmm4
0000000142ced543  f3480f2ae2           cvtsi2ss xmm4, rdx
0000000142ced548  f30f5ed8             divss    xmm3, xmm0
0000000142ced54c  0f57c0               xorps    xmm0, xmm0
0000000142ced54f  0f57d2               xorps    xmm2, xmm2
0000000142ced552  f3480f2ac0           cvtsi2ss xmm0, rax
0000000142ced557  498b4108             mov      rax, qword ptr [r9 + 8]
0000000142ced55b  4899                 cqo      
0000000142ced55d  f30f59e3             mulss    xmm4, xmm3
0000000142ced561  49f7f8               idiv     r8
0000000142ced564  f30f58e0             addss    xmm4, xmm0
0000000142ced568  0f57c0               xorps    xmm0, xmm0
0000000142ced56b  f3480f2ad2           cvtsi2ss xmm2, rdx
0000000142ced570  f30f592514374200     mulss    xmm4, dword ptr [rip + 0x423714]
0000000142ced578  f30f59d3             mulss    xmm2, xmm3
0000000142ced57c  f30f10cc             movss    xmm1, xmm4
0000000142ced580  0fc6c9e1             shufps   xmm1, xmm1, 0xe1
0000000142ced584  f3480f2ac0           cvtsi2ss xmm0, rax
0000000142ced589  f30f58d0             addss    xmm2, xmm0
0000000142ced58d  f30f5915f7364200     mulss    xmm2, dword ptr [rip + 0x4236f7]
0000000142ced595  f30f10ca             movss    xmm1, xmm2
0000000142ced599  0fc6c9e1             shufps   xmm1, xmm1, 0xe1
0000000142ced59d  0f1109               movups   xmmword ptr [rcx], xmm1
0000000142ced5a0  4883c418             add      rsp, 0x18
0000000142ced5a4  c3                   ret      
