; 0x140caeb80..0x140caebad linear .pdata disassembly
0000000140caeb80  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140caeb85  57                   push     rdi
0000000140caeb86  4883ec20             sub      rsp, 0x20
0000000140caeb8a  4881c1c0040000       add      rcx, 0x4c0
0000000140caeb91  418bd8               mov      ebx, r8d
0000000140caeb94  488bfa               mov      rdi, rdx
0000000140caeb97  e8844a8cff           call     0x140573620
0000000140caeb9c  895808               mov      dword ptr [rax + 8], ebx
0000000140caeb9f  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000140caeba4  488938               mov      qword ptr [rax], rdi
0000000140caeba7  4883c420             add      rsp, 0x20
0000000140caebab  5f                   pop      rdi
0000000140caebac  c3                   ret      
