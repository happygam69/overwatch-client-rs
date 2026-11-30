; 0x142040ee0..0x142040f01 linear .pdata disassembly
0000000142040ee0  4053                 push     rbx
0000000142040ee2  4883ec30             sub      rsp, 0x30
0000000142040ee6  498bd8               mov      rbx, r8
0000000142040ee9  4c8d442420           lea      r8, [rsp + 0x20]
0000000142040eee  e8dd417cfe           call     0x1408050d0
0000000142040ef3  0f28442420           movaps   xmm0, xmmword ptr [rsp + 0x20]
0000000142040ef8  0f1103               movups   xmmword ptr [rbx], xmm0
0000000142040efb  4883c430             add      rsp, 0x30
0000000142040eff  5b                   pop      rbx
0000000142040f00  c3                   ret      
