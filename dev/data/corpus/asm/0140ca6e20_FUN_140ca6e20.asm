; 0x140ca6e20..0x140ca6e6c linear .pdata disassembly
0000000140ca6e20  4053                 push     rbx
0000000140ca6e22  4883ec20             sub      rsp, 0x20
0000000140ca6e26  488b91681a0000       mov      rdx, qword ptr [rcx + 0x1a68]
0000000140ca6e2d  488bd9               mov      rbx, rcx
0000000140ca6e30  488bc2               mov      rax, rdx
0000000140ca6e33  48c1e830             shr      rax, 0x30
0000000140ca6e37  3dffff0000           cmp      eax, 0xffff
0000000140ca6e3c  750e                 jne      0x140ca6e4c
0000000140ca6e3e  83faff               cmp      edx, -1
0000000140ca6e41  7509                 jne      0x140ca6e4c
0000000140ca6e43  48c1ea20             shr      rdx, 0x20
0000000140ca6e47  6685d2               test     dx, dx
0000000140ca6e4a  741a                 je       0x140ca6e66
0000000140ca6e4c  488b89681a0000       mov      rcx, qword ptr [rcx + 0x1a68]
0000000140ca6e53  e8f8d20102           call     0x142cc4150
0000000140ca6e58  488b0531904602       mov      rax, qword ptr [rip + 0x2469031]
0000000140ca6e5f  488983681a0000       mov      qword ptr [rbx + 0x1a68], rax
0000000140ca6e66  4883c420             add      rsp, 0x20
0000000140ca6e6a  5b                   pop      rbx
0000000140ca6e6b  c3                   ret      
