; 0x142040f10..0x142040f2f linear .pdata disassembly
0000000142040f10  4053                 push     rbx
0000000142040f12  4883ec30             sub      rsp, 0x30
0000000142040f16  498bd8               mov      rbx, r8
0000000142040f19  4c8d442420           lea      r8, [rsp + 0x20]
0000000142040f1e  e8ad417cfe           call     0x1408050d0
0000000142040f23  8b4c2420             mov      ecx, dword ptr [rsp + 0x20]
0000000142040f27  890b                 mov      dword ptr [rbx], ecx
0000000142040f29  4883c430             add      rsp, 0x30
0000000142040f2d  5b                   pop      rbx
0000000142040f2e  c3                   ret      
