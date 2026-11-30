; 0x140651a50..0x140651aa1 linear .pdata disassembly
0000000140651a50  4053                 push     rbx
0000000140651a52  4883ec30             sub      rsp, 0x30
0000000140651a56  83796000             cmp      dword ptr [rcx + 0x60], 0
0000000140651a5a  488bd9               mov      rbx, rcx
0000000140651a5d  7425                 je       0x140651a84
0000000140651a5f  4883c150             add      rcx, 0x50
0000000140651a63  83791410             cmp      dword ptr [rcx + 0x14], 0x10
0000000140651a67  7603                 jbe      0x140651a6c
0000000140651a69  488b09               mov      rcx, qword ptr [rcx]
0000000140651a6c  4533c9               xor      r9d, r9d
0000000140651a6f  c744242000000000     mov      dword ptr [rsp + 0x20], 0
0000000140651a77  4533c0               xor      r8d, r8d
0000000140651a7a  ba02000000           mov      edx, 2
0000000140651a7f  e8cc6d6c01           call     0x141d18850
0000000140651a84  c683ea02000000       mov      byte ptr [rbx + 0x2ea], 0
0000000140651a8b  e820c75601           call     0x141bbe1b0
0000000140651a90  488b4840             mov      rcx, qword ptr [rax + 0x40]
0000000140651a94  48898bf0020000       mov      qword ptr [rbx + 0x2f0], rcx
0000000140651a9b  4883c430             add      rsp, 0x30
0000000140651a9f  5b                   pop      rbx
0000000140651aa0  c3                   ret      
