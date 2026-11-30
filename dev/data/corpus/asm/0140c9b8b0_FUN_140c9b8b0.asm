; 0x140c9b8b0..0x140c9b9dd linear .pdata disassembly
0000000140c9b8b0  4053                 push     rbx
0000000140c9b8b2  55                   push     rbp
0000000140c9b8b3  4156                 push     r14
0000000140c9b8b5  4883ec30             sub      rsp, 0x30
0000000140c9b8b9  48897c2460           mov      qword ptr [rsp + 0x60], rdi
0000000140c9b8be  498bf9               mov      rdi, r9
0000000140c9b8c1  488bda               mov      rbx, rdx
0000000140c9b8c4  4c8bf1               mov      r14, rcx
0000000140c9b8c7  4d85c9               test     r9, r9
0000000140c9b8ca  7407                 je       0x140c9b8d3
0000000140c9b8cc  410fb66914           movzx    ebp, byte ptr [r9 + 0x14]
0000000140c9b8d1  eb03                 jmp      0x140c9b8d6
0000000140c9b8d3  4032ed               xor      bpl, bpl
0000000140c9b8d6  448b4a18             mov      r9d, dword ptr [rdx + 0x18]
0000000140c9b8da  8b421c               mov      eax, dword ptr [rdx + 0x1c]
0000000140c9b8dd  4889742458           mov      qword ptr [rsp + 0x58], rsi
0000000140c9b8e2  488d7208             lea      rsi, [rdx + 8]
0000000140c9b8e6  413bc1               cmp      eax, r9d
0000000140c9b8e9  7347                 jae      0x140c9b932
0000000140c9b8eb  488b16               mov      rdx, qword ptr [rsi]
0000000140c9b8ee  448d4001             lea      r8d, [rax + 1]
0000000140c9b8f2  8bc8                 mov      ecx, eax
0000000140c9b8f4  4489431c             mov      dword ptr [rbx + 0x1c], r8d
0000000140c9b8f8  41c1e806             shr      r8d, 6
0000000140c9b8fc  48d3ea               shr      rdx, cl
0000000140c9b8ff  c1e806               shr      eax, 6
0000000140c9b902  413bc0               cmp      eax, r8d
0000000140c9b905  7416                 je       0x140c9b91d
0000000140c9b907  418d413f             lea      eax, [r9 + 0x3f]
0000000140c9b90b  c1e806               shr      eax, 6
0000000140c9b90e  443bc0               cmp      r8d, eax
0000000140c9b911  730a                 jae      0x140c9b91d
0000000140c9b913  488b03               mov      rax, qword ptr [rbx]
0000000140c9b916  4a8b0cc0             mov      rcx, qword ptr [rax + r8*8]
0000000140c9b91a  48890e               mov      qword ptr [rsi], rcx
0000000140c9b91d  f6c201               test     dl, 1
0000000140c9b920  7410                 je       0x140c9b932
0000000140c9b922  ba08000000           mov      edx, 8
0000000140c9b927  488bcb               mov      rcx, rbx
0000000140c9b92a  e8c17998ff           call     0x1406232f0
0000000140c9b92f  488be8               mov      rbp, rax
0000000140c9b932  488d0507145f02       lea      rax, [rip + 0x25f1407]
0000000140c9b939  c644242001           mov      byte ptr [rsp + 0x20], 1
0000000140c9b93e  4885ff               test     rdi, rdi
0000000140c9b941  488bd7               mov      rdx, rdi
0000000140c9b944  41b101               mov      r9b, 1
0000000140c9b947  4d8bc6               mov      r8, r14
0000000140c9b94a  480f44d0             cmove    rdx, rax
0000000140c9b94e  488bcb               mov      rcx, rbx
0000000140c9b951  e82a240100           call     0x140cadd80
0000000140c9b956  4885ff               test     rdi, rdi
0000000140c9b959  7407                 je       0x140c9b962
0000000140c9b95b  440fb74f10           movzx    r9d, word ptr [rdi + 0x10]
0000000140c9b960  eb03                 jmp      0x140c9b965
0000000140c9b962  4533c9               xor      r9d, r9d
0000000140c9b965  448b5318             mov      r10d, dword ptr [rbx + 0x18]
0000000140c9b969  8b431c               mov      eax, dword ptr [rbx + 0x1c]
0000000140c9b96c  488b7c2460           mov      rdi, qword ptr [rsp + 0x60]
0000000140c9b971  413bc2               cmp      eax, r10d
0000000140c9b974  7346                 jae      0x140c9b9bc
0000000140c9b976  488b16               mov      rdx, qword ptr [rsi]
0000000140c9b979  448d4001             lea      r8d, [rax + 1]
0000000140c9b97d  8bc8                 mov      ecx, eax
0000000140c9b97f  4489431c             mov      dword ptr [rbx + 0x1c], r8d
0000000140c9b983  41c1e806             shr      r8d, 6
0000000140c9b987  48d3ea               shr      rdx, cl
0000000140c9b98a  c1e806               shr      eax, 6
0000000140c9b98d  413bc0               cmp      eax, r8d
0000000140c9b990  7416                 je       0x140c9b9a8
0000000140c9b992  418d423f             lea      eax, [r10 + 0x3f]
0000000140c9b996  c1e806               shr      eax, 6
0000000140c9b999  443bc0               cmp      r8d, eax
0000000140c9b99c  730a                 jae      0x140c9b9a8
0000000140c9b99e  488b03               mov      rax, qword ptr [rbx]
0000000140c9b9a1  4a8b0cc0             mov      rcx, qword ptr [rax + r8*8]
0000000140c9b9a5  48890e               mov      qword ptr [rsi], rcx
0000000140c9b9a8  f6c201               test     dl, 1
0000000140c9b9ab  740f                 je       0x140c9b9bc
0000000140c9b9ad  ba10000000           mov      edx, 0x10
0000000140c9b9b2  488bcb               mov      rcx, rbx
0000000140c9b9b5  e8367998ff           call     0x1406232f0
0000000140c9b9ba  eb04                 jmp      0x140c9b9c0
0000000140c9b9bc  410fb7c1             movzx    eax, r9w
0000000140c9b9c0  488b742458           mov      rsi, qword ptr [rsp + 0x58]
0000000140c9b9c5  0fb7c0               movzx    eax, ax
0000000140c9b9c8  41894610             mov      dword ptr [r14 + 0x10], eax
0000000140c9b9cc  400fb6c5             movzx    eax, bpl
0000000140c9b9d0  41894614             mov      dword ptr [r14 + 0x14], eax
0000000140c9b9d4  4883c430             add      rsp, 0x30
0000000140c9b9d8  415e                 pop      r14
0000000140c9b9da  5d                   pop      rbp
0000000140c9b9db  5b                   pop      rbx
0000000140c9b9dc  c3                   ret      
