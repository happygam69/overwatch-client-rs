; 0x140caeb40..0x140caeb74 linear .pdata disassembly
0000000140caeb40  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140caeb45  57                   push     rdi
0000000140caeb46  4883ec20             sub      rsp, 0x20
0000000140caeb4a  8bda                 mov      ebx, edx
0000000140caeb4c  488bf9               mov      rdi, rcx
0000000140caeb4f  e8dcfdffff           call     0x140cae930
0000000140caeb54  f6c301               test     bl, 1
0000000140caeb57  740d                 je       0x140caeb66
0000000140caeb59  ba20050000           mov      edx, 0x520
0000000140caeb5e  488bcf               mov      rcx, rdi
0000000140caeb61  e82a14f000           call     0x141baff90
0000000140caeb66  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000140caeb6b  488bc7               mov      rax, rdi
0000000140caeb6e  4883c420             add      rsp, 0x20
0000000140caeb72  5f                   pop      rdi
0000000140caeb73  c3                   ret      
