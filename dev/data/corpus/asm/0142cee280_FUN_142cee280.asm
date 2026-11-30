; 0x142cee280..0x142cee2a9 linear .pdata disassembly
0000000142cee280  4053                 push     rbx
0000000142cee282  4883ec20             sub      rsp, 0x20
0000000142cee286  488bd9               mov      rbx, rcx
0000000142cee289  488b4918             mov      rcx, qword ptr [rcx + 0x18]
0000000142cee28d  e86efcfbff           call     0x142cadf00
0000000142cee292  488b0b               mov      rcx, qword ptr [rbx]
0000000142cee295  e866fcfbff           call     0x142cadf00
0000000142cee29a  33c0                 xor      eax, eax
0000000142cee29c  48894318             mov      qword ptr [rbx + 0x18], rax
0000000142cee2a0  488903               mov      qword ptr [rbx], rax
0000000142cee2a3  4883c420             add      rsp, 0x20
0000000142cee2a7  5b                   pop      rbx
0000000142cee2a8  c3                   ret      
