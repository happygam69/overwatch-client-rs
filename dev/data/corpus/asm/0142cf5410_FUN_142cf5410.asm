; 0x142cf5410..0x142cf543e linear .pdata disassembly
0000000142cf5410  4883ec38             sub      rsp, 0x38
0000000142cf5414  0f1002               movups   xmm0, xmmword ptr [rdx]
0000000142cf5417  4885c9               test     rcx, rcx
0000000142cf541a  741d                 je       0x142cf5439
0000000142cf541c  448b815c050000       mov      r8d, dword ptr [rcx + 0x55c]
0000000142cf5423  488b9150050000       mov      rdx, qword ptr [rcx + 0x550]
0000000142cf542a  488d4c2420           lea      rcx, [rsp + 0x20]
0000000142cf542f  0f29442420           movaps   xmmword ptr [rsp + 0x20], xmm0
0000000142cf5434  e877090000           call     0x142cf5db0
0000000142cf5439  4883c438             add      rsp, 0x38
0000000142cf543d  c3                   ret      
