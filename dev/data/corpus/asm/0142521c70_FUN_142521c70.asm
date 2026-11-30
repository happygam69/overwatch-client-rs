; 0x142521c70..0x142521c95 linear .pdata disassembly
0000000142521c70  4053                 push     rbx
0000000142521c72  4883ec20             sub      rsp, 0x20
0000000142521c76  488bd9               mov      rbx, rcx
0000000142521c79  488b09               mov      rcx, qword ptr [rcx]
0000000142521c7c  4883f9ff             cmp      rcx, -1
0000000142521c80  740d                 je       0x142521c8f
0000000142521c82  ff1568b9a000         call     qword ptr [rip + 0xa0b968]
0000000142521c88  48c703ffffffff       mov      qword ptr [rbx], 0xffffffffffffffff
0000000142521c8f  4883c420             add      rsp, 0x20
0000000142521c93  5b                   pop      rbx
0000000142521c94  c3                   ret      
