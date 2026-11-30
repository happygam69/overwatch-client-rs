; 0x142cd3660..0x142cd36cf linear .pdata disassembly
0000000142cd3660  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142cd3665  4889742410           mov      qword ptr [rsp + 0x10], rsi
0000000142cd366a  48897c2418           mov      qword ptr [rsp + 0x18], rdi
0000000142cd366f  4156                 push     r14
0000000142cd3671  4883ec20             sub      rsp, 0x20
0000000142cd3675  80794800             cmp      byte ptr [rcx + 0x48], 0
0000000142cd3679  488d5910             lea      rbx, [rcx + 0x10]
0000000142cd367d  488d7918             lea      rdi, [rcx + 0x18]
0000000142cd3681  488d7120             lea      rsi, [rcx + 0x20]
0000000142cd3685  4c8d7128             lea      r14, [rcx + 0x28]
0000000142cd3689  7520                 jne      0x142cd36ab
0000000142cd368b  488b0b               mov      rcx, qword ptr [rbx]
0000000142cd368e  e86da8fdff           call     0x142cadf00
0000000142cd3693  488b0f               mov      rcx, qword ptr [rdi]
0000000142cd3696  e865a8fdff           call     0x142cadf00
0000000142cd369b  488b0e               mov      rcx, qword ptr [rsi]
0000000142cd369e  e85da8fdff           call     0x142cadf00
0000000142cd36a3  498b0e               mov      rcx, qword ptr [r14]
0000000142cd36a6  e855a8fdff           call     0x142cadf00
0000000142cd36ab  33c0                 xor      eax, eax
0000000142cd36ad  488903               mov      qword ptr [rbx], rax
0000000142cd36b0  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000142cd36b5  488907               mov      qword ptr [rdi], rax
0000000142cd36b8  488b7c2440           mov      rdi, qword ptr [rsp + 0x40]
0000000142cd36bd  488906               mov      qword ptr [rsi], rax
0000000142cd36c0  488b742438           mov      rsi, qword ptr [rsp + 0x38]
0000000142cd36c5  498906               mov      qword ptr [r14], rax
0000000142cd36c8  4883c420             add      rsp, 0x20
0000000142cd36cc  415e                 pop      r14
0000000142cd36ce  c3                   ret      
