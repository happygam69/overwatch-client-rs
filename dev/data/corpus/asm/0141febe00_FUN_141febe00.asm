; 0x141febe00..0x141febe8d linear .pdata disassembly
0000000141febe00  48895c2410           mov      qword ptr [rsp + 0x10], rbx
0000000141febe05  57                   push     rdi
0000000141febe06  4883ec20             sub      rsp, 0x20
0000000141febe0a  33ff                 xor      edi, edi
0000000141febe0c  488bd9               mov      rbx, rcx
0000000141febe0f  48897910             mov      qword ptr [rcx + 0x10], rdi
0000000141febe13  ba18000000           mov      edx, 0x18
0000000141febe18  48897918             mov      qword ptr [rcx + 0x18], rdi
0000000141febe1c  897920               mov      dword ptr [rcx + 0x20], edi
0000000141febe1f  40887924             mov      byte ptr [rcx + 0x24], dil
0000000141febe23  4883c128             add      rcx, 0x28
0000000141febe27  e80476c3ff           call     0x141c23430
0000000141febe2c  ba00040000           mov      edx, 0x400
0000000141febe31  33c0                 xor      eax, eax
0000000141febe33  f00fb1155dd91c02     lock cmpxchg dword ptr [rip + 0x21cd95d], edx
0000000141febe3b  740c                 je       0x141febe49
0000000141febe3d  488d0d54d91c02       lea      rcx, [rip + 0x21cd954]
0000000141febe44  e88705c7ff           call     0x141c5c3d0
0000000141febe49  488b0530d91c02       mov      rax, qword ptr [rip + 0x21cd930]
0000000141febe50  4885c0               test     rax, rax
0000000141febe53  740c                 je       0x141febe61
0000000141febe55  488918               mov      qword ptr [rax], rbx
0000000141febe58  488b0521d91c02       mov      rax, qword ptr [rip + 0x21cd921]
0000000141febe5f  eb07                 jmp      0x141febe68
0000000141febe61  48891d20d91c02       mov      qword ptr [rip + 0x21cd920], rbx
0000000141febe68  48894308             mov      qword ptr [rbx + 8], rax
0000000141febe6c  48893b               mov      qword ptr [rbx], rdi
0000000141febe6f  ff051bd91c02         inc      dword ptr [rip + 0x21cd91b]
0000000141febe75  48891d04d91c02       mov      qword ptr [rip + 0x21cd904], rbx
0000000141febe7c  873d16d91c02         xchg     dword ptr [rip + 0x21cd916], edi
0000000141febe82  488b5c2438           mov      rbx, qword ptr [rsp + 0x38]
0000000141febe87  4883c420             add      rsp, 0x20
0000000141febe8b  5f                   pop      rdi
0000000141febe8c  c3                   ret      
