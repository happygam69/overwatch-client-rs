; 0x142040f30..0x142040f51 linear .pdata disassembly
0000000142040f30  4053                 push     rbx
0000000142040f32  4883ec30             sub      rsp, 0x30
0000000142040f36  498bd8               mov      rbx, r8
0000000142040f39  4c8d442420           lea      r8, [rsp + 0x20]
0000000142040f3e  e88d417cfe           call     0x1408050d0
0000000142040f43  488b4c2420           mov      rcx, qword ptr [rsp + 0x20]
0000000142040f48  48890b               mov      qword ptr [rbx], rcx
0000000142040f4b  4883c430             add      rsp, 0x30
0000000142040f4f  5b                   pop      rbx
0000000142040f50  c3                   ret      
