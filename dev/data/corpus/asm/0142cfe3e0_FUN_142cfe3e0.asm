; 0x142cfe3e0..0x142cfe421 linear .pdata disassembly
0000000142cfe3e0  4053                 push     rbx
0000000142cfe3e2  4883ec20             sub      rsp, 0x20
0000000142cfe3e6  488bd9               mov      rbx, rcx
0000000142cfe3e9  488b09               mov      rcx, qword ptr [rcx]
0000000142cfe3ec  4885c9               test     rcx, rcx
0000000142cfe3ef  7405                 je       0x142cfe3f6
0000000142cfe3f1  e80afbfaff           call     0x142cadf00
0000000142cfe3f6  488b8b780c0000       mov      rcx, qword ptr [rbx + 0xc78]
0000000142cfe3fd  4885c9               test     rcx, rcx
0000000142cfe400  7419                 je       0x142cfe41b
0000000142cfe402  488b09               mov      rcx, qword ptr [rcx]
0000000142cfe405  e8f6fafaff           call     0x142cadf00
0000000142cfe40a  488b8b780c0000       mov      rcx, qword ptr [rbx + 0xc78]
0000000142cfe411  4883c420             add      rsp, 0x20
0000000142cfe415  5b                   pop      rbx
0000000142cfe416  e9e5fafaff           jmp      0x142cadf00
0000000142cfe41b  4883c420             add      rsp, 0x20
0000000142cfe41f  5b                   pop      rbx
0000000142cfe420  c3                   ret      
