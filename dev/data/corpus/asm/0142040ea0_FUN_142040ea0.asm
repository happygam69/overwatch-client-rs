; 0x142040ea0..0x142040ed9 linear .pdata disassembly
0000000142040ea0  4053                 push     rbx
0000000142040ea2  4883ec30             sub      rsp, 0x30
0000000142040ea6  498bd8               mov      rbx, r8
0000000142040ea9  4c8d442420           lea      r8, [rsp + 0x20]
0000000142040eae  e81d427cfe           call     0x1408050d0
0000000142040eb3  f30f10442420         movss    xmm0, dword ptr [rsp + 0x20]
0000000142040eb9  f30f104c2424         movss    xmm1, dword ptr [rsp + 0x24]
0000000142040ebf  f30f1103             movss    dword ptr [rbx], xmm0
0000000142040ec3  f30f10442428         movss    xmm0, dword ptr [rsp + 0x28]
0000000142040ec9  f30f114308           movss    dword ptr [rbx + 8], xmm0
0000000142040ece  f30f114b04           movss    dword ptr [rbx + 4], xmm1
0000000142040ed3  4883c430             add      rsp, 0x30
0000000142040ed7  5b                   pop      rbx
0000000142040ed8  c3                   ret      
