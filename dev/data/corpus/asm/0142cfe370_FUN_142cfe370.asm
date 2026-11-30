; 0x142cfe370..0x142cfe393 linear .pdata disassembly
0000000142cfe370  4053                 push     rbx
0000000142cfe372  4883ec20             sub      rsp, 0x20
0000000142cfe376  33c0                 xor      eax, eax
0000000142cfe378  488bd9               mov      rbx, rcx
0000000142cfe37b  488901               mov      qword ptr [rcx], rax
0000000142cfe37e  488981780c0000       mov      qword ptr [rcx + 0xc78], rax
0000000142cfe385  e8261a0000           call     0x142cffdb0
0000000142cfe38a  488bc3               mov      rax, rbx
0000000142cfe38d  4883c420             add      rsp, 0x20
0000000142cfe391  5b                   pop      rbx
0000000142cfe392  c3                   ret      
