; 0x141af0340..0x141af036a linear .pdata disassembly
0000000141af0340  4053                 push     rbx
0000000141af0342  4883ec20             sub      rsp, 0x20
0000000141af0346  488bc2               mov      rax, rdx
0000000141af0349  4c8d4910             lea      r9, [rcx + 0x10]
0000000141af034d  488b5120             mov      rdx, qword ptr [rcx + 0x20]
0000000141af0351  488bd9               mov      rbx, rcx
0000000141af0354  4c8bc1               mov      r8, rcx
0000000141af0357  488bc8               mov      rcx, rax
0000000141af035a  e8b1c1ffff           call     0x141aec510
0000000141af035f  3401                 xor      al, 1
0000000141af0361  884328               mov      byte ptr [rbx + 0x28], al
0000000141af0364  4883c420             add      rsp, 0x20
0000000141af0368  5b                   pop      rbx
0000000141af0369  c3                   ret      
