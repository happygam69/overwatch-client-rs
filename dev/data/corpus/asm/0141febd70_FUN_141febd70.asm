; 0x141febd70..0x141febdf2 linear .pdata disassembly
0000000141febd70  48895c2410           mov      qword ptr [rsp + 0x10], rbx
0000000141febd75  57                   push     rdi
0000000141febd76  4883ec20             sub      rsp, 0x20
0000000141febd7a  33ff                 xor      edi, edi
0000000141febd7c  0f57c0               xorps    xmm0, xmm0
0000000141febd7f  0f114110             movups   xmmword ptr [rcx + 0x10], xmm0
0000000141febd83  897920               mov      dword ptr [rcx + 0x20], edi
0000000141febd86  33c0                 xor      eax, eax
0000000141febd88  48897928             mov      qword ptr [rcx + 0x28], rdi
0000000141febd8c  488bd9               mov      rbx, rcx
0000000141febd8f  48897930             mov      qword ptr [rcx + 0x30], rdi
0000000141febd93  ba00040000           mov      edx, 0x400
0000000141febd98  f00fb115fcd91c02     lock cmpxchg dword ptr [rip + 0x21cd9fc], edx
0000000141febda0  740c                 je       0x141febdae
0000000141febda2  488d0df3d91c02       lea      rcx, [rip + 0x21cd9f3]
0000000141febda9  e82206c7ff           call     0x141c5c3d0
0000000141febdae  488b05ebd91c02       mov      rax, qword ptr [rip + 0x21cd9eb]
0000000141febdb5  4885c0               test     rax, rax
0000000141febdb8  740c                 je       0x141febdc6
0000000141febdba  488918               mov      qword ptr [rax], rbx
0000000141febdbd  488b05dcd91c02       mov      rax, qword ptr [rip + 0x21cd9dc]
0000000141febdc4  eb07                 jmp      0x141febdcd
0000000141febdc6  48891ddbd91c02       mov      qword ptr [rip + 0x21cd9db], rbx
0000000141febdcd  48894308             mov      qword ptr [rbx + 8], rax
0000000141febdd1  48893b               mov      qword ptr [rbx], rdi
0000000141febdd4  ff05d6d91c02         inc      dword ptr [rip + 0x21cd9d6]
0000000141febdda  48891dbfd91c02       mov      qword ptr [rip + 0x21cd9bf], rbx
0000000141febde1  873db5d91c02         xchg     dword ptr [rip + 0x21cd9b5], edi
0000000141febde7  488b5c2438           mov      rbx, qword ptr [rsp + 0x38]
0000000141febdec  4883c420             add      rsp, 0x20
0000000141febdf0  5f                   pop      rdi
0000000141febdf1  c3                   ret      
