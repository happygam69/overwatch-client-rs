; 0x142040b40..0x142040bc2 linear .pdata disassembly
0000000142040b40  48895c2418           mov      qword ptr [rsp + 0x18], rbx
0000000142040b45  55                   push     rbp
0000000142040b46  56                   push     rsi
0000000142040b47  57                   push     rdi
0000000142040b48  4883ec20             sub      rsp, 0x20
0000000142040b4c  488bf9               mov      rdi, rcx
0000000142040b4f  ba00040000           mov      edx, 0x400
0000000142040b54  33c0                 xor      eax, eax
0000000142040b56  f00fb1910c060000     lock cmpxchg dword ptr [rcx + 0x60c], edx
0000000142040b5e  740c                 je       0x142040b6c
0000000142040b60  4881c10c060000       add      rcx, 0x60c
0000000142040b67  e864b8c1ff           call     0x141c5c3d0
0000000142040b6c  33ed                 xor      ebp, ebp
0000000142040b6e  8bf5                 mov      esi, ebp
0000000142040b70  39af18060000         cmp      dword ptr [rdi + 0x618], ebp
0000000142040b76  7e37                 jle      0x142040baf
0000000142040b78  4c89742448           mov      qword ptr [rsp + 0x48], r14
0000000142040b7d  448bf5               mov      r14d, ebp
0000000142040b80  488b8710060000       mov      rax, qword ptr [rdi + 0x610]
0000000142040b87  41b001               mov      r8b, 1
0000000142040b8a  f30f108fec060000     movss    xmm1, dword ptr [rdi + 0x6ec]
0000000142040b92  498b0c06             mov      rcx, qword ptr [r14 + rax]
0000000142040b96  488b01               mov      rax, qword ptr [rcx]
0000000142040b99  ff5020               call     qword ptr [rax + 0x20]
0000000142040b9c  ffc6                 inc      esi
0000000142040b9e  4d8d7608             lea      r14, [r14 + 8]
0000000142040ba2  3bb718060000         cmp      esi, dword ptr [rdi + 0x618]
0000000142040ba8  7cd6                 jl       0x142040b80
0000000142040baa  4c8b742448           mov      r14, qword ptr [rsp + 0x48]
0000000142040baf  87af0c060000         xchg     dword ptr [rdi + 0x60c], ebp
0000000142040bb5  488b5c2450           mov      rbx, qword ptr [rsp + 0x50]
0000000142040bba  4883c420             add      rsp, 0x20
0000000142040bbe  5f                   pop      rdi
0000000142040bbf  5e                   pop      rsi
0000000142040bc0  5d                   pop      rbp
0000000142040bc1  c3                   ret      
