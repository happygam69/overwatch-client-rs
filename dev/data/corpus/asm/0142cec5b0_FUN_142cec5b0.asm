; 0x142cec5b0..0x142cec6c4 linear .pdata disassembly
0000000142cec5b0  48895c2418           mov      qword ptr [rsp + 0x18], rbx
0000000142cec5b5  48896c2420           mov      qword ptr [rsp + 0x20], rbp
0000000142cec5ba  56                   push     rsi
0000000142cec5bb  57                   push     rdi
0000000142cec5bc  4154                 push     r12
0000000142cec5be  4155                 push     r13
0000000142cec5c0  4157                 push     r15
0000000142cec5c2  4883ec20             sub      rsp, 0x20
0000000142cec5c6  4c8b642470           mov      r12, qword ptr [rsp + 0x70]
0000000142cec5cb  498d40ff             lea      rax, [r8 - 1]
0000000142cec5cf  488be8               mov      rbp, rax
0000000142cec5d2  4c89742458           mov      qword ptr [rsp + 0x58], r14
0000000142cec5d7  48d1fd               sar      rbp, 1
0000000142cec5da  488bf1               mov      rsi, rcx
0000000142cec5dd  4889442450           mov      qword ptr [rsp + 0x50], rax
0000000142cec5e2  4d8be9               mov      r13, r9
0000000142cec5e5  4d8bf0               mov      r14, r8
0000000142cec5e8  488bda               mov      rbx, rdx
0000000142cec5eb  4c8bfa               mov      r15, rdx
0000000142cec5ee  488bca               mov      rcx, rdx
0000000142cec5f1  483bd5               cmp      rdx, rbp
0000000142cec5f4  7d4a                 jge      0x142cec640
0000000142cec5f6  66660f1f840000000000 nop      word ptr [rax + rax]
0000000142cec600  488d3c09             lea      rdi, [rcx + rcx]
0000000142cec604  488d4f02             lea      rcx, [rdi + 2]
0000000142cec608  48c1e104             shl      rcx, 4
0000000142cec60c  4803ce               add      rcx, rsi
0000000142cec60f  488d51f0             lea      rdx, [rcx - 0x10]
0000000142cec613  41ffd4               call     r12
0000000142cec616  f6d8                 neg      al
0000000142cec618  481bc9               sbb      rcx, rcx
0000000142cec61b  4803db               add      rbx, rbx
0000000142cec61e  4883c102             add      rcx, 2
0000000142cec622  4803cf               add      rcx, rdi
0000000142cec625  488bc1               mov      rax, rcx
0000000142cec628  4803c0               add      rax, rax
0000000142cec62b  0f1004c6             movups   xmm0, xmmword ptr [rsi + rax*8]
0000000142cec62f  0f1104de             movups   xmmword ptr [rsi + rbx*8], xmm0
0000000142cec633  488bd9               mov      rbx, rcx
0000000142cec636  483bcd               cmp      rcx, rbp
0000000142cec639  7cc5                 jl       0x142cec600
0000000142cec63b  488b442450           mov      rax, qword ptr [rsp + 0x50]
0000000142cec640  483bcd               cmp      rcx, rbp
0000000142cec643  7519                 jne      0x142cec65e
0000000142cec645  41f6c601             test     r14b, 1
0000000142cec649  7513                 jne      0x142cec65e
0000000142cec64b  4d03f6               add      r14, r14
0000000142cec64e  4803db               add      rbx, rbx
0000000142cec651  420f1044f6f0         movups   xmm0, xmmword ptr [rsi + r14*8 - 0x10]
0000000142cec657  0f1104de             movups   xmmword ptr [rsi + rbx*8], xmm0
0000000142cec65b  488bd8               mov      rbx, rax
0000000142cec65e  4c8b742458           mov      r14, qword ptr [rsp + 0x58]
0000000142cec663  4c3bfb               cmp      r15, rbx
0000000142cec666  7d39                 jge      0x142cec6a1
0000000142cec668  0f1f840000000000     nop      dword ptr [rax + rax]
0000000142cec670  488d7bff             lea      rdi, [rbx - 1]
0000000142cec674  498bd5               mov      rdx, r13
0000000142cec677  48d1ff               sar      rdi, 1
0000000142cec67a  488bef               mov      rbp, rdi
0000000142cec67d  48c1e504             shl      rbp, 4
0000000142cec681  4803ee               add      rbp, rsi
0000000142cec684  488bcd               mov      rcx, rbp
0000000142cec687  41ffd4               call     r12
0000000142cec68a  84c0                 test     al, al
0000000142cec68c  7413                 je       0x142cec6a1
0000000142cec68e  0f104500             movups   xmm0, xmmword ptr [rbp]
0000000142cec692  4803db               add      rbx, rbx
0000000142cec695  0f1104de             movups   xmmword ptr [rsi + rbx*8], xmm0
0000000142cec699  488bdf               mov      rbx, rdi
0000000142cec69c  4c3bff               cmp      r15, rdi
0000000142cec69f  7ccf                 jl       0x142cec670
0000000142cec6a1  410f104500           movups   xmm0, xmmword ptr [r13]
0000000142cec6a6  488b6c2468           mov      rbp, qword ptr [rsp + 0x68]
0000000142cec6ab  4803db               add      rbx, rbx
0000000142cec6ae  0f1104de             movups   xmmword ptr [rsi + rbx*8], xmm0
0000000142cec6b2  488b5c2460           mov      rbx, qword ptr [rsp + 0x60]
0000000142cec6b7  4883c420             add      rsp, 0x20
0000000142cec6bb  415f                 pop      r15
0000000142cec6bd  415d                 pop      r13
0000000142cec6bf  415c                 pop      r12
0000000142cec6c1  5f                   pop      rdi
0000000142cec6c2  5e                   pop      rsi
0000000142cec6c3  c3                   ret      
