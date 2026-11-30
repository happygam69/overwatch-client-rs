; 0x140cab5b0..0x140cab5eb linear .pdata disassembly
0000000140cab5b0  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140cab5b5  57                   push     rdi
0000000140cab5b6  4883ec20             sub      rsp, 0x20
0000000140cab5ba  8bda                 mov      ebx, edx
0000000140cab5bc  41b802000000         mov      r8d, 2
0000000140cab5c2  48c1ea1d             shr      rdx, 0x1d
0000000140cab5c6  488bf9               mov      rdi, rcx
0000000140cab5c9  83e203               and      edx, 3
0000000140cab5cc  e8efae97ff           call     0x1406264c0
0000000140cab5d1  81e3ffffff1f         and      ebx, 0x1fffffff
0000000140cab5d7  488bcf               mov      rcx, rdi
0000000140cab5da  8bd3                 mov      edx, ebx
0000000140cab5dc  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000140cab5e1  4883c420             add      rsp, 0x20
0000000140cab5e5  5f                   pop      rdi
0000000140cab5e6  e905f8fb00           jmp      0x141c6adf0
