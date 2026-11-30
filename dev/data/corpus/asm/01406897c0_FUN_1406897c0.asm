; 0x1406897c0..0x1406897f4 linear .pdata disassembly
00000001406897c0  48895c2408           mov      qword ptr [rsp + 8], rbx
00000001406897c5  57                   push     rdi
00000001406897c6  4883ec20             sub      rsp, 0x20
00000001406897ca  8bda                 mov      ebx, edx
00000001406897cc  488bf9               mov      rdi, rcx
00000001406897cf  e89ce76500           call     0x140ce7f70
00000001406897d4  f6c301               test     bl, 1
00000001406897d7  740d                 je       0x1406897e6
00000001406897d9  ba20040000           mov      edx, 0x420
00000001406897de  488bcf               mov      rcx, rdi
00000001406897e1  e8aa675201           call     0x141baff90
00000001406897e6  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
00000001406897eb  488bc7               mov      rax, rdi
00000001406897ee  4883c420             add      rsp, 0x20
00000001406897f2  5f                   pop      rdi
00000001406897f3  c3                   ret      
