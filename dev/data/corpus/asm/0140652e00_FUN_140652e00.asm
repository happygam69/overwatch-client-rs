; 0x140652e00..0x140652e61 linear .pdata disassembly
0000000140652e00  4053                 push     rbx
0000000140652e02  4883ec20             sub      rsp, 0x20
0000000140652e06  488b19               mov      rbx, qword ptr [rcx]
0000000140652e09  4885db               test     rbx, rbx
0000000140652e0c  744d                 je       0x140652e5b
0000000140652e0e  488d8be0000000       lea      rcx, [rbx + 0xe0]
0000000140652e15  e816856101           call     0x141c6b330
0000000140652e1a  488b13               mov      rdx, qword ptr [rbx]
0000000140652e1d  4885d2               test     rdx, rdx
0000000140652e20  7420                 je       0x140652e42
0000000140652e22  837b0c00             cmp      dword ptr [rbx + 0xc], 0
0000000140652e26  7c1a                 jl       0x140652e42
0000000140652e28  488d0de9ee3a03       lea      rcx, [rip + 0x33aeee9]
0000000140652e2f  e85c53f2ff           call     0x140578190
0000000140652e34  81630c00000080       and      dword ptr [rbx + 0xc], 0x80000000
0000000140652e3b  48c70300000000       mov      qword ptr [rbx], 0
0000000140652e42  ba20010000           mov      edx, 0x120
0000000140652e47  c7430800000000       mov      dword ptr [rbx + 8], 0
0000000140652e4e  488bcb               mov      rcx, rbx
0000000140652e51  4883c420             add      rsp, 0x20
0000000140652e55  5b                   pop      rbx
0000000140652e56  e935d15501           jmp      0x141baff90
0000000140652e5b  4883c420             add      rsp, 0x20
0000000140652e5f  5b                   pop      rbx
0000000140652e60  c3                   ret      
