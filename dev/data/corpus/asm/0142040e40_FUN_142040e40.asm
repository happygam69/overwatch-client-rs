; 0x142040e40..0x142040e63 linear .pdata disassembly
0000000142040e40  4053                 push     rbx
0000000142040e42  4883ec30             sub      rsp, 0x30
0000000142040e46  498bd8               mov      rbx, r8
0000000142040e49  4c8d442420           lea      r8, [rsp + 0x20]
0000000142040e4e  e87d427cfe           call     0x1408050d0
0000000142040e53  f30f10442420         movss    xmm0, dword ptr [rsp + 0x20]
0000000142040e59  f30f1103             movss    dword ptr [rbx], xmm0
0000000142040e5d  4883c430             add      rsp, 0x30
0000000142040e61  5b                   pop      rbx
0000000142040e62  c3                   ret      
