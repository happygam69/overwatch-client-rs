; 0x140cac560..0x140cac691 linear .pdata disassembly
0000000140cac560  48895c2410           mov      qword ptr [rsp + 0x10], rbx
0000000140cac565  48896c2418           mov      qword ptr [rsp + 0x18], rbp
0000000140cac56a  4889742420           mov      qword ptr [rsp + 0x20], rsi
0000000140cac56f  4156                 push     r14
0000000140cac571  4883ec20             sub      rsp, 0x20
0000000140cac575  486381a8000000       movsxd   rax, dword ptr [rcx + 0xa8]
0000000140cac57c  4533db               xor      r11d, r11d
0000000140cac57f  418bf1               mov      esi, r9d
0000000140cac582  498be8               mov      rbp, r8
0000000140cac585  4c8bf2               mov      r14, rdx
0000000140cac588  4c8bc9               mov      r9, rcx
0000000140cac58b  85c0                 test     eax, eax
0000000140cac58d  7e28                 jle      0x140cac5b7
0000000140cac58f  4c8b91a0000000       mov      r10, qword ptr [rcx + 0xa0]
0000000140cac596  4c8bc0               mov      r8, rax
0000000140cac599  418bc3               mov      eax, r11d
0000000140cac59c  0f1f4000             nop      dword ptr [rax]
0000000140cac5a0  493b2a               cmp      rbp, qword ptr [r10]
0000000140cac5a3  7506                 jne      0x140cac5ab
0000000140cac5a5  413b7208             cmp      esi, dword ptr [r10 + 8]
0000000140cac5a9  747a                 je       0x140cac625
0000000140cac5ab  48ffc0               inc      rax
0000000140cac5ae  4983c218             add      r10, 0x18
0000000140cac5b2  493bc0               cmp      rax, r8
0000000140cac5b5  7ce9                 jl       0x140cac5a0
0000000140cac5b7  488b9990000000       mov      rbx, qword ptr [rcx + 0x90]
0000000140cac5be  488b9198000000       mov      rdx, qword ptr [rcx + 0x98]
0000000140cac5c5  4883fa01             cmp      rdx, 1
0000000140cac5c9  4c8d4308             lea      r8, [rbx + 8]
0000000140cac5cd  498bc0               mov      rax, r8
0000000140cac5d0  480f45c3             cmovne   rax, rbx
0000000140cac5d4  486308               movsxd   rcx, dword ptr [rax]
0000000140cac5d7  85c9                 test     ecx, ecx
0000000140cac5d9  7e28                 jle      0x140cac603
0000000140cac5db  4883fa01             cmp      rdx, 1
0000000140cac5df  490f45d8             cmovne   rbx, r8
0000000140cac5e3  488b1b               mov      rbx, qword ptr [rbx]
0000000140cac5e6  483b2b               cmp      rbp, qword ptr [rbx]
0000000140cac5e9  750c                 jne      0x140cac5f7
0000000140cac5eb  8b4308               mov      eax, dword ptr [rbx + 8]
0000000140cac5ee  3bf0                 cmp      esi, eax
0000000140cac5f0  7205                 jb       0x140cac5f7
0000000140cac5f2  3b730c               cmp      esi, dword ptr [rbx + 0xc]
0000000140cac5f5  7253                 jb       0x140cac64a
0000000140cac5f7  49ffc3               inc      r11
0000000140cac5fa  4883c318             add      rbx, 0x18
0000000140cac5fe  4c3bd9               cmp      r11, rcx
0000000140cac601  7ce3                 jl       0x140cac5e6
0000000140cac603  8b05dfba4d03         mov      eax, dword ptr [rip + 0x34dbadf]
0000000140cac609  418906               mov      dword ptr [r14], eax
0000000140cac60c  488b5c2438           mov      rbx, qword ptr [rsp + 0x38]
0000000140cac611  498bc6               mov      rax, r14
0000000140cac614  488b6c2440           mov      rbp, qword ptr [rsp + 0x40]
0000000140cac619  488b742448           mov      rsi, qword ptr [rsp + 0x48]
0000000140cac61e  4883c420             add      rsp, 0x20
0000000140cac622  415e                 pop      r14
0000000140cac624  c3                   ret      
0000000140cac625  418b5210             mov      edx, dword ptr [r10 + 0x10]
0000000140cac629  85d2                 test     edx, edx
0000000140cac62b  74d6                 je       0x140cac603
0000000140cac62d  418b4a0c             mov      ecx, dword ptr [r10 + 0xc]
0000000140cac631  8d4101               lea      eax, [rcx + 1]
0000000140cac634  81c9000000a0         or       ecx, 0xa0000000
0000000140cac63a  4189420c             mov      dword ptr [r10 + 0xc], eax
0000000140cac63e  8d42ff               lea      eax, [rdx - 1]
0000000140cac641  41894210             mov      dword ptr [r10 + 0x10], eax
0000000140cac645  41890e               mov      dword ptr [r14], ecx
0000000140cac648  ebc2                 jmp      0x140cac60c
0000000140cac64a  48897c2430           mov      qword ptr [rsp + 0x30], rdi
0000000140cac64f  498d89a0000000       lea      rcx, [r9 + 0xa0]
0000000140cac656  8bfe                 mov      edi, esi
0000000140cac658  2bf8                 sub      edi, eax
0000000140cac65a  0fb64314             movzx    eax, byte ptr [rbx + 0x14]
0000000140cac65e  0faff8               imul     edi, eax
0000000140cac661  037b10               add      edi, dword ptr [rbx + 0x10]
0000000140cac664  e857a7aeff           call     0x140796dc0
0000000140cac669  8d4f01               lea      ecx, [rdi + 1]
0000000140cac66c  89480c               mov      dword ptr [rax + 0xc], ecx
0000000140cac66f  488928               mov      qword ptr [rax], rbp
0000000140cac672  897008               mov      dword ptr [rax + 8], esi
0000000140cac675  0fb64b14             movzx    ecx, byte ptr [rbx + 0x14]
0000000140cac679  ffc9                 dec      ecx
0000000140cac67b  81cf000000a0         or       edi, 0xa0000000
0000000140cac681  894810               mov      dword ptr [rax + 0x10], ecx
0000000140cac684  41893e               mov      dword ptr [r14], edi
0000000140cac687  488b7c2430           mov      rdi, qword ptr [rsp + 0x30]
0000000140cac68c  e97bffffff           jmp      0x140cac60c
