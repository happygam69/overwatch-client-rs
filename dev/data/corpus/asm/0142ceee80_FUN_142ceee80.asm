; 0x142ceee80..0x142ceeed1 linear .pdata disassembly
0000000142ceee80  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142ceee85  57                   push     rdi
0000000142ceee86  4883ec20             sub      rsp, 0x20
0000000142ceee8a  488bda               mov      rbx, rdx
0000000142ceee8d  488bf9               mov      rdi, rcx
0000000142ceee90  488b12               mov      rdx, qword ptr [rdx]
0000000142ceee93  488b09               mov      rcx, qword ptr [rcx]
0000000142ceee96  e8e5dbffff           call     0x142ceca80
0000000142ceee9b  83f801               cmp      eax, 1
0000000142ceee9e  750b                 jne      0x142ceeeab
0000000142ceeea0  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000142ceeea5  4883c420             add      rsp, 0x20
0000000142ceeea9  5f                   pop      rdi
0000000142ceeeaa  c3                   ret      
0000000142ceeeab  83f8ff               cmp      eax, -1
0000000142ceeeae  750d                 jne      0x142ceeebd
0000000142ceeeb0  32c0                 xor      al, al
0000000142ceeeb2  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000142ceeeb7  4883c420             add      rsp, 0x20
0000000142ceeebb  5f                   pop      rdi
0000000142ceeebc  c3                   ret      
0000000142ceeebd  488b03               mov      rax, qword ptr [rbx]
0000000142ceeec0  483907               cmp      qword ptr [rdi], rax
0000000142ceeec3  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000142ceeec8  0f92c0               setb     al
0000000142ceeecb  4883c420             add      rsp, 0x20
0000000142ceeecf  5f                   pop      rdi
0000000142ceeed0  c3                   ret      
