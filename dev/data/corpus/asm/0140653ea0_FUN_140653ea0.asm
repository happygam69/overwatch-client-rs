; 0x140653ea0..0x140653ec7 linear .pdata disassembly
0000000140653ea0  4883ec38             sub      rsp, 0x38
0000000140653ea4  f30f10422c           movss    xmm0, dword ptr [rdx + 0x2c]
0000000140653ea9  4883c1d8             add      rcx, -0x28
0000000140653ead  448b4220             mov      r8d, dword ptr [rdx + 0x20]
0000000140653eb1  4533c9               xor      r9d, r9d
0000000140653eb4  418bd0               mov      edx, r8d
0000000140653eb7  f30f11442420         movss    dword ptr [rsp + 0x20], xmm0
0000000140653ebd  e88e280000           call     0x140656750
0000000140653ec2  4883c438             add      rsp, 0x38
0000000140653ec6  c3                   ret      
