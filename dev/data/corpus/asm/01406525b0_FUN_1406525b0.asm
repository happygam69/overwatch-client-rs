; 0x1406525b0..0x1406525db linear .pdata disassembly
00000001406525b0  4053                 push     rbx
00000001406525b2  4883ec20             sub      rsp, 0x20
00000001406525b6  488d05bbb19202       lea      rax, [rip + 0x292b1bb]
00000001406525bd  488bd9               mov      rbx, rcx
00000001406525c0  488901               mov      qword ptr [rcx], rax
00000001406525c3  f6c201               test     dl, 1
00000001406525c6  740a                 je       0x1406525d2
00000001406525c8  ba38000000           mov      edx, 0x38
00000001406525cd  e8bed95501           call     0x141baff90
00000001406525d2  488bc3               mov      rax, rbx
00000001406525d5  4883c420             add      rsp, 0x20
00000001406525d9  5b                   pop      rbx
00000001406525da  c3                   ret      
