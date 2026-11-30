; 0x142ce0060..0x142ce019c linear .pdata disassembly
0000000142ce0060  4883ec18             sub      rsp, 0x18
0000000142ce0064  f30f10a9b8020000     movss    xmm5, dword ptr [rcx + 0x2b8]
0000000142ce006c  0f57c0               xorps    xmm0, xmm0
0000000142ce006f  0f2ee8               ucomiss  xmm5, xmm0
0000000142ce0072  4c8bd9               mov      r11, rcx
0000000142ce0075  0f841c010000         je       0x142ce0197
0000000142ce007b  0f293424             movaps   xmmword ptr [rsp], xmm6
0000000142ce007f  0f1032               movups   xmm6, xmmword ptr [rdx]
0000000142ce0082  0f28ce               movaps   xmm1, xmm6
0000000142ce0085  0f540d04323a00       andps    xmm1, xmmword ptr [rip + 0x3a3204]
0000000142ce008c  0fc20dfc313a0000     cmpeqps  xmm1, xmmword ptr [rip + 0x3a31fc]
0000000142ce0094  0f50c1               movmskps eax, xmm1
0000000142ce0097  a807                 test     al, 7
0000000142ce0099  0f85f4000000         jne      0x142ce0193
0000000142ce009f  f30f116c2420         movss    dword ptr [rsp + 0x20], xmm5
0000000142ce00a5  8b442420             mov      eax, dword ptr [rsp + 0x20]
0000000142ce00a9  250000807f           and      eax, 0x7f800000
0000000142ce00ae  3d0000807f           cmp      eax, 0x7f800000
0000000142ce00b3  0f84da000000         je       0x142ce0193
0000000142ce00b9  0f1091f0010000       movups   xmm2, xmmword ptr [rcx + 0x1f0]
0000000142ce00c0  438d0440             lea      eax, [r8 + r8*2]
0000000142ce00c4  488b5170             mov      rdx, qword ptr [rcx + 0x70]
0000000142ce00c8  0f28da               movaps   xmm3, xmm2
0000000142ce00cb  4d8b4310             mov      r8, qword ptr [r11 + 0x10]
0000000142ce00cf  0f28e2               movaps   xmm4, xmm2
0000000142ce00d2  0fc6e2ff             shufps   xmm4, xmm2, 0xff
0000000142ce00d6  0f28c6               movaps   xmm0, xmm6
0000000142ce00d9  0fc6c6c9             shufps   xmm0, xmm6, 0xc9
0000000142ce00dd  0f59c2               mulps    xmm0, xmm2
0000000142ce00e0  4863c8               movsxd   rcx, eax
0000000142ce00e3  0f59e6               mulps    xmm4, xmm6
0000000142ce00e6  0fc6dac9             shufps   xmm3, xmm2, 0xc9
0000000142ce00ea  480fbf044a           movsx    rax, word ptr [rdx + rcx*2]
0000000142ce00ef  0f28cb               movaps   xmm1, xmm3
0000000142ce00f2  4c0fbf4c4a02         movsx    r9, word ptr [rdx + rcx*2 + 2]
0000000142ce00f8  4c0fbf544a04         movsx    r10, word ptr [rdx + rcx*2 + 4]
0000000142ce00fe  488bd0               mov      rdx, rax
0000000142ce0101  498b8b28010000       mov      rcx, qword ptr [r11 + 0x128]
0000000142ce0108  4803d2               add      rdx, rdx
0000000142ce010b  0f59ce               mulps    xmm1, xmm6
0000000142ce010e  0f5cc8               subps    xmm1, xmm0
0000000142ce0111  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ce0115  0f58e1               addps    xmm4, xmm1
0000000142ce0118  f3430f100c88         movss    xmm1, dword ptr [r8 + r9*4]
0000000142ce011e  4d03c9               add      r9, r9
0000000142ce0121  0fc6c900             shufps   xmm1, xmm1, 0
0000000142ce0125  0f28c4               movaps   xmm0, xmm4
0000000142ce0128  0fc6c4c9             shufps   xmm0, xmm4, 0xc9
0000000142ce012c  0f59c2               mulps    xmm0, xmm2
0000000142ce012f  f3430f101490         movss    xmm2, dword ptr [r8 + r10*4]
0000000142ce0135  4d03d2               add      r10, r10
0000000142ce0138  0f59e3               mulps    xmm4, xmm3
0000000142ce013b  0fc6d200             shufps   xmm2, xmm2, 0
0000000142ce013f  0f5ce0               subps    xmm4, xmm0
0000000142ce0142  0f28c5               movaps   xmm0, xmm5
0000000142ce0145  0fc6c000             shufps   xmm0, xmm0, 0
0000000142ce0149  0fc6e4c9             shufps   xmm4, xmm4, 0xc9
0000000142ce014d  0f58e4               addps    xmm4, xmm4
0000000142ce0150  0f58e6               addps    xmm4, xmm6
0000000142ce0153  0f59e0               mulps    xmm4, xmm0
0000000142ce0156  f3410f100480         movss    xmm0, dword ptr [r8 + rax*4]
0000000142ce015c  0fc6c000             shufps   xmm0, xmm0, 0
0000000142ce0160  0f59c4               mulps    xmm0, xmm4
0000000142ce0163  0f59cc               mulps    xmm1, xmm4
0000000142ce0166  0f59d4               mulps    xmm2, xmm4
0000000142ce0169  0f5804d1             addps    xmm0, xmmword ptr [rcx + rdx*8]
0000000142ce016d  0f1104d1             movups   xmmword ptr [rcx + rdx*8], xmm0
0000000142ce0171  498b8328010000       mov      rax, qword ptr [r11 + 0x128]
0000000142ce0178  420f580cc8           addps    xmm1, xmmword ptr [rax + r9*8]
0000000142ce017d  420f110cc8           movups   xmmword ptr [rax + r9*8], xmm1
0000000142ce0182  498b8328010000       mov      rax, qword ptr [r11 + 0x128]
0000000142ce0189  420f5814d0           addps    xmm2, xmmword ptr [rax + r10*8]
0000000142ce018e  420f1114d0           movups   xmmword ptr [rax + r10*8], xmm2
0000000142ce0193  0f283424             movaps   xmm6, xmmword ptr [rsp]
0000000142ce0197  4883c418             add      rsp, 0x18
0000000142ce019b  c3                   ret      
