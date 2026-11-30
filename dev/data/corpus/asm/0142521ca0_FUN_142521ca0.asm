; 0x142521ca0..0x142521ce1 linear .pdata disassembly
0000000142521ca0  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142521ca5  57                   push     rdi
0000000142521ca6  4883ec20             sub      rsp, 0x20
0000000142521caa  488bd9               mov      rbx, rcx
0000000142521cad  488bfa               mov      rdi, rdx
0000000142521cb0  488b09               mov      rcx, qword ptr [rcx]
0000000142521cb3  4883f9ff             cmp      rcx, -1
0000000142521cb7  740d                 je       0x142521cc6
0000000142521cb9  ff1531b9a000         call     qword ptr [rip + 0xa0b931]
0000000142521cbf  48c703ffffffff       mov      qword ptr [rbx], 0xffffffffffffffff
0000000142521cc6  488b07               mov      rax, qword ptr [rdi]
0000000142521cc9  48c707ffffffff       mov      qword ptr [rdi], 0xffffffffffffffff
0000000142521cd0  488903               mov      qword ptr [rbx], rax
0000000142521cd3  488bc3               mov      rax, rbx
0000000142521cd6  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000142521cdb  4883c420             add      rsp, 0x20
0000000142521cdf  5f                   pop      rdi
0000000142521ce0  c3                   ret      
