; 0x1424fabd0..0x1424facbd linear .pdata disassembly
00000001424fabd0  4889742418           mov      qword ptr [rsp + 0x18], rsi
00000001424fabd5  57                   push     rdi
00000001424fabd6  4156                 push     r14
00000001424fabd8  4157                 push     r15
00000001424fabda  4883ec20             sub      rsp, 0x20
00000001424fabde  488b7930             mov      rdi, qword ptr [rcx + 0x30]
00000001424fabe2  498bf0               mov      rsi, r8
00000001424fabe5  458bf9               mov      r15d, r9d
00000001424fabe8  4c8bf2               mov      r14, rdx
00000001424fabeb  4885ff               test     rdi, rdi
00000001424fabee  7508                 jne      0x1424fabf8
00000001424fabf0  488b0a               mov      rcx, qword ptr [rdx]
00000001424fabf3  e99b000000           jmp      0x1424fac93
00000001424fabf8  488b02               mov      rax, qword ptr [rdx]
00000001424fabfb  488d4f10             lea      rcx, [rdi + 0x10]
00000001424fabff  48895c2440           mov      qword ptr [rsp + 0x40], rbx
00000001424fac04  48896c2448           mov      qword ptr [rsp + 0x48], rbp
00000001424fac09  488b6818             mov      rbp, qword ptr [rax + 0x18]
00000001424fac0d  e80ea01900           call     0x142694c20
00000001424fac12  4533d2               xor      r10d, r10d
00000001424fac15  458bc2               mov      r8d, r10d
00000001424fac18  44395708             cmp      dword ptr [rdi + 8], r10d
00000001424fac1c  765f                 jbe      0x1424fac7d
00000001424fac1e  6690                 nop      
00000001424fac20  418bc0               mov      eax, r8d
00000001424fac23  486bc870             imul     rcx, rax, 0x70
00000001424fac27  488b4728             mov      rax, qword ptr [rdi + 0x28]
00000001424fac2b  443854012c           cmp      byte ptr [rcx + rax + 0x2c], r10b
00000001424fac30  7442                 je       0x1424fac74
00000001424fac32  48396c0108           cmp      qword ptr [rcx + rax + 8], rbp
00000001424fac37  753b                 jne      0x1424fac74
00000001424fac39  4c8b4c0110           mov      r9, qword ptr [rcx + rax + 0x10]
00000001424fac3e  4a8d143e             lea      rdx, [rsi + r15]
00000001424fac42  4c3bca               cmp      r9, rdx
00000001424fac45  732d                 jae      0x1424fac74
00000001424fac47  8b570c               mov      edx, dword ptr [rdi + 0xc]
00000001424fac4a  4903d1               add      rdx, r9
00000001424fac4d  483bd6               cmp      rdx, rsi
00000001424fac50  7622                 jbe      0x1424fac74
00000001424fac52  443854012e           cmp      byte ptr [rcx + rax + 0x2e], r10b
00000001424fac57  7407                 je       0x1424fac60
00000001424fac59  c644012d01           mov      byte ptr [rcx + rax + 0x2d], 1
00000001424fac5e  eb14                 jmp      0x1424fac74
00000001424fac60  4c89540108           mov      qword ptr [rcx + rax + 8], r10
00000001424fac65  4c89540110           mov      qword ptr [rcx + rax + 0x10], r10
00000001424fac6a  4489540128           mov      dword ptr [rcx + rax + 0x28], r10d
00000001424fac6f  448854012c           mov      byte ptr [rcx + rax + 0x2c], r10b
00000001424fac74  41ffc0               inc      r8d
00000001424fac77  443b4708             cmp      r8d, dword ptr [rdi + 8]
00000001424fac7b  72a3                 jb       0x1424fac20
00000001424fac7d  488d4f10             lea      rcx, [rdi + 0x10]
00000001424fac81  e8ca9f1900           call     0x142694c50
00000001424fac86  498b0e               mov      rcx, qword ptr [r14]
00000001424fac89  488b6c2448           mov      rbp, qword ptr [rsp + 0x48]
00000001424fac8e  488b5c2440           mov      rbx, qword ptr [rsp + 0x40]
00000001424fac93  4885c9               test     rcx, rcx
00000001424fac96  7416                 je       0x1424facae
00000001424fac98  b8ffffffff           mov      eax, 0xffffffff
00000001424fac9d  f00fc14108           lock xadd dword ptr [rcx + 8], eax
00000001424faca2  83f801               cmp      eax, 1
00000001424faca5  7507                 jne      0x1424facae
00000001424faca7  90                   nop      
00000001424faca8  488b01               mov      rax, qword ptr [rcx]
00000001424facab  ff5008               call     qword ptr [rax + 8]
00000001424facae  488b742450           mov      rsi, qword ptr [rsp + 0x50]
00000001424facb3  4883c420             add      rsp, 0x20
00000001424facb7  415f                 pop      r15
00000001424facb9  415e                 pop      r14
00000001424facbb  5f                   pop      rdi
00000001424facbc  c3                   ret      
