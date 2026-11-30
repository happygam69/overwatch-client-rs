; 0x142040e70..0x142040e9e linear .pdata disassembly
0000000142040e70  4053                 push     rbx
0000000142040e72  4883ec30             sub      rsp, 0x30
0000000142040e76  498bd8               mov      rbx, r8
0000000142040e79  4c8d442420           lea      r8, [rsp + 0x20]
0000000142040e7e  e84d427cfe           call     0x1408050d0
0000000142040e83  f30f10442420         movss    xmm0, dword ptr [rsp + 0x20]
0000000142040e89  f30f104c2424         movss    xmm1, dword ptr [rsp + 0x24]
0000000142040e8f  f30f1103             movss    dword ptr [rbx], xmm0
0000000142040e93  f30f114b04           movss    dword ptr [rbx + 4], xmm1
0000000142040e98  4883c430             add      rsp, 0x30
0000000142040e9c  5b                   pop      rbx
0000000142040e9d  c3                   ret      
