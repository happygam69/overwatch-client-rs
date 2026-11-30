; 0x142cbd1b0..0x142cbd1d3 linear .pdata disassembly
0000000142cbd1b0  4883ec38             sub      rsp, 0x38
0000000142cbd1b4  4885c9               test     rcx, rcx
0000000142cbd1b7  7415                 je       0x142cbd1ce
0000000142cbd1b9  0f1002               movups   xmm0, xmmword ptr [rdx]
0000000142cbd1bc  488d542420           lea      rdx, [rsp + 0x20]
0000000142cbd1c1  488b09               mov      rcx, qword ptr [rcx]
0000000142cbd1c4  0f29442420           movaps   xmmword ptr [rsp + 0x20], xmm0
0000000142cbd1c9  e842860300           call     0x142cf5810
0000000142cbd1ce  4883c438             add      rsp, 0x38
0000000142cbd1d2  c3                   ret      
