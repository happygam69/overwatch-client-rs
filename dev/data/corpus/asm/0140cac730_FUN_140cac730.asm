; 0x140cac730..0x140cac759 linear .pdata disassembly
0000000140cac730  4053                 push     rbx
0000000140cac732  4883ec20             sub      rsp, 0x20
0000000140cac736  488d0543e42d02       lea      rax, [rip + 0x22de443]
0000000140cac73d  488bd9               mov      rbx, rcx
0000000140cac740  488901               mov      qword ptr [rcx], rax
0000000140cac743  4883c118             add      rcx, 0x18
0000000140cac747  e8e42e4901           call     0x14213f630
0000000140cac74c  488bcb               mov      rcx, rbx
0000000140cac74f  4883c420             add      rsp, 0x20
0000000140cac753  5b                   pop      rbx
0000000140cac754  e9d7b389ff           jmp      0x140547b30
