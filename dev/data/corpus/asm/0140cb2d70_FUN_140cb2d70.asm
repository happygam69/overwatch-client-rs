; 0x140cb2d70..0x140cb2da8 linear .pdata disassembly
0000000140cb2d70  4883ec38             sub      rsp, 0x38
0000000140cb2d74  f781d01000000c008000 test     dword ptr [rcx + 0x10d0], 0x80000c
0000000140cb2d7e  7523                 jne      0x140cb2da3
0000000140cb2d80  f30f1081fc050000     movss    xmm0, dword ptr [rcx + 0x5fc]
0000000140cb2d88  f30f1099f8050000     movss    xmm3, dword ptr [rcx + 0x5f8]
0000000140cb2d90  f30f1091f4050000     movss    xmm2, dword ptr [rcx + 0x5f4]
0000000140cb2d98  f30f11442420         movss    dword ptr [rsp + 0x20], xmm0
0000000140cb2d9e  e84d0f0000           call     0x140cb3cf0
0000000140cb2da3  4883c438             add      rsp, 0x38
0000000140cb2da7  c3                   ret      
