; 0x1424db240..0x1424db2c8 linear .pdata disassembly
00000001424db240  48895c2408           mov      qword ptr [rsp + 8], rbx
00000001424db245  57                   push     rdi
00000001424db246  4883ec20             sub      rsp, 0x20
00000001424db24a  488d05e77df900       lea      rax, [rip + 0xf97de7]
00000001424db251  8bfa                 mov      edi, edx
00000001424db253  488b91f8000000       mov      rdx, qword ptr [rcx + 0xf8]
00000001424db25a  488bd9               mov      rbx, rcx
00000001424db25d  488901               mov      qword ptr [rcx], rax
00000001424db260  488d05197ef900       lea      rax, [rip + 0xf97e19]
00000001424db267  48894158             mov      qword ptr [rcx + 0x58], rax
00000001424db26b  4885d2               test     rdx, rdx
00000001424db26e  742d                 je       0x1424db29d
00000001424db270  488b02               mov      rax, qword ptr [rdx]
00000001424db273  4c8b4208             mov      r8, qword ptr [rdx + 8]
00000001424db277  498900               mov      qword ptr [r8], rax
00000001424db27a  488b0a               mov      rcx, qword ptr [rdx]
00000001424db27d  488b4208             mov      rax, qword ptr [rdx + 8]
00000001424db281  48894108             mov      qword ptr [rcx + 8], rax
00000001424db285  488d0d344b5d01       lea      rcx, [rip + 0x15d4b34]
00000001424db28c  48895208             mov      qword ptr [rdx + 8], rdx
00000001424db290  488912               mov      qword ptr [rdx], rdx
00000001424db293  488b05264b5d01       mov      rax, qword ptr [rip + 0x15d4b26]
00000001424db29a  ff5030               call     qword ptr [rax + 0x30]
00000001424db29d  488d05b453f900       lea      rax, [rip + 0xf953b4]
00000001424db2a4  488903               mov      qword ptr [rbx], rax
00000001424db2a7  40f6c701             test     dil, 1
00000001424db2ab  740d                 je       0x1424db2ba
00000001424db2ad  ba08010000           mov      edx, 0x108
00000001424db2b2  488bcb               mov      rcx, rbx
00000001424db2b5  e8d64c6dff           call     0x141baff90
00000001424db2ba  488bc3               mov      rax, rbx
00000001424db2bd  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
00000001424db2c2  4883c420             add      rsp, 0x20
00000001424db2c6  5f                   pop      rdi
00000001424db2c7  c3                   ret      
