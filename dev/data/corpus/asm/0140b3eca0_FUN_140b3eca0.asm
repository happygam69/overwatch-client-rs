; 0x140b3eca0..0x140b3ed18 linear .pdata disassembly
0000000140b3eca0  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140b3eca5  57                   push     rdi
0000000140b3eca6  4883ec20             sub      rsp, 0x20
0000000140b3ecaa  8bfa                 mov      edi, edx
0000000140b3ecac  488bd9               mov      rbx, rcx
0000000140b3ecaf  488b91d8010000       mov      rdx, qword ptr [rcx + 0x1d8]
0000000140b3ecb6  4885d2               test     rdx, rdx
0000000140b3ecb9  742a                 je       0x140b3ece5
0000000140b3ecbb  83b9e401000000       cmp      dword ptr [rcx + 0x1e4], 0
0000000140b3ecc2  7c21                 jl       0x140b3ece5
0000000140b3ecc4  488d0d4d30ec02       lea      rcx, [rip + 0x2ec304d]
0000000140b3eccb  e8c094a3ff           call     0x140578190
0000000140b3ecd0  81a3e401000000000080 and      dword ptr [rbx + 0x1e4], 0x80000000
0000000140b3ecda  48c783d801000000000000 mov      qword ptr [rbx + 0x1d8], 0
0000000140b3ece5  488bcb               mov      rcx, rbx
0000000140b3ece8  c783e001000000000000 mov      dword ptr [rbx + 0x1e0], 0
0000000140b3ecf2  e809cb6001           call     0x14214b800
0000000140b3ecf7  40f6c701             test     dil, 1
0000000140b3ecfb  740d                 je       0x140b3ed0a
0000000140b3ecfd  ba08020000           mov      edx, 0x208
0000000140b3ed02  488bcb               mov      rcx, rbx
0000000140b3ed05  e886120701           call     0x141baff90
0000000140b3ed0a  488bc3               mov      rax, rbx
0000000140b3ed0d  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000140b3ed12  4883c420             add      rsp, 0x20
0000000140b3ed16  5f                   pop      rdi
0000000140b3ed17  c3                   ret      
