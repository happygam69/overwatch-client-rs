; 0x1424e9180..0x1424e9204 linear .pdata disassembly
00000001424e9180  4053                 push     rbx
00000001424e9182  4883ec20             sub      rsp, 0x20
00000001424e9186  8b414c               mov      eax, dword ptr [rcx + 0x4c]
00000001424e9189  488bd9               mov      rbx, rcx
00000001424e918c  83f801               cmp      eax, 1
00000001424e918f  746d                 je       0x1424e91fe
00000001424e9191  85c0                 test     eax, eax
00000001424e9193  752d                 jne      0x1424e91c2
00000001424e9195  488b89a8000000       mov      rcx, qword ptr [rcx + 0xa8]
00000001424e919c  4885c9               test     rcx, rcx
00000001424e919f  7405                 je       0x1424e91a6
00000001424e91a1  e83a12ffff           call     0x1424da3e0
00000001424e91a6  ba01000000           mov      edx, 1
00000001424e91ab  488bcb               mov      rcx, rbx
00000001424e91ae  e8cdb3fdff           call     0x1424c4580
00000001424e91b3  b202                 mov      dl, 2
00000001424e91b5  488bcb               mov      rcx, rbx
00000001424e91b8  4883c420             add      rsp, 0x20
00000001424e91bc  5b                   pop      rbx
00000001424e91bd  e9ce6ffaff           jmp      0x142490190
00000001424e91c2  4883b9c800000000     cmp      qword ptr [rcx + 0xc8], 0
00000001424e91ca  7413                 je       0x1424e91df
00000001424e91cc  488b4910             mov      rcx, qword ptr [rcx + 0x10]
00000001424e91d0  488b93c8000000       mov      rdx, qword ptr [rbx + 0xc8]
00000001424e91d7  488b09               mov      rcx, qword ptr [rcx]
00000001424e91da  e871900300           call     0x142522250
00000001424e91df  4883bbe800000000     cmp      qword ptr [rbx + 0xe8], 0
00000001424e91e7  7415                 je       0x1424e91fe
00000001424e91e9  488b93e8000000       mov      rdx, qword ptr [rbx + 0xe8]
00000001424e91f0  488b4b10             mov      rcx, qword ptr [rbx + 0x10]
00000001424e91f4  4883c420             add      rsp, 0x20
00000001424e91f8  5b                   pop      rbx
00000001424e91f9  e95261fbff           jmp      0x14249f350
00000001424e91fe  4883c420             add      rsp, 0x20
00000001424e9202  5b                   pop      rbx
00000001424e9203  c3                   ret      
