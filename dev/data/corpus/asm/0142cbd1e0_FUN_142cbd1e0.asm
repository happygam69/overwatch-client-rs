; 0x142cbd1e0..0x142cbd1fb linear .pdata disassembly
0000000142cbd1e0  4883ec38             sub      rsp, 0x38
0000000142cbd1e4  0f1001               movups   xmm0, xmmword ptr [rcx]
0000000142cbd1e7  488d4c2420           lea      rcx, [rsp + 0x20]
0000000142cbd1ec  0f29442420           movaps   xmmword ptr [rsp + 0x20], xmm0
0000000142cbd1f1  e8ba8b0300           call     0x142cf5db0
0000000142cbd1f6  4883c438             add      rsp, 0x38
0000000142cbd1fa  c3                   ret      
