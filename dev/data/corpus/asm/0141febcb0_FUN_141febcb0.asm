; 0x141febcb0..0x141febd70 linear .pdata disassembly
0000000141febcb0  4053                 push     rbx
0000000141febcb2  4883ec20             sub      rsp, 0x20
0000000141febcb6  ba00040000           mov      edx, 0x400
0000000141febcbb  33c0                 xor      eax, eax
0000000141febcbd  f00fb115d3da1c02     lock cmpxchg dword ptr [rip + 0x21cdad3], edx
0000000141febcc5  740c                 je       0x141febcd3
0000000141febcc7  488d0dcada1c02       lea      rcx, [rip + 0x21cdaca]
0000000141febcce  e8fd06c7ff           call     0x141c5c3d0
0000000141febcd3  488b1da6da1c02       mov      rbx, qword ptr [rip + 0x21cdaa6]
0000000141febcda  48897c2438           mov      qword ptr [rsp + 0x38], rdi
0000000141febcdf  33ff                 xor      edi, edi
0000000141febce1  4885db               test     rbx, rbx
0000000141febce4  750a                 jne      0x141febcf0
0000000141febce6  8bc7                 mov      eax, edi
0000000141febce8  8705aada1c02         xchg     dword ptr [rip + 0x21cdaaa], eax
0000000141febcee  eb2f                 jmp      0x141febd1f
0000000141febcf0  488b4308             mov      rax, qword ptr [rbx + 8]
0000000141febcf4  48890585da1c02       mov      qword ptr [rip + 0x21cda85], rax
0000000141febcfb  4885c0               test     rax, rax
0000000141febcfe  7405                 je       0x141febd05
0000000141febd00  488938               mov      qword ptr [rax], rdi
0000000141febd03  eb07                 jmp      0x141febd0c
0000000141febd05  48893d7cda1c02       mov      qword ptr [rip + 0x21cda7c], rdi
0000000141febd0c  ff0d7eda1c02         dec      dword ptr [rip + 0x21cda7e]
0000000141febd12  8bc7                 mov      eax, edi
0000000141febd14  87057eda1c02         xchg     dword ptr [rip + 0x21cda7e], eax
0000000141febd1a  4885db               test     rbx, rbx
0000000141febd1d  751b                 jne      0x141febd3a
0000000141febd1f  33d2                 xor      edx, edx
0000000141febd21  b940000000           mov      ecx, 0x40
0000000141febd26  e80542bcff           call     0x141baff30
0000000141febd2b  488bd8               mov      rbx, rax
0000000141febd2e  4885c0               test     rax, rax
0000000141febd31  7432                 je       0x141febd65
0000000141febd33  488938               mov      qword ptr [rax], rdi
0000000141febd36  48897808             mov      qword ptr [rax + 8], rdi
0000000141febd3a  488d4b28             lea      rcx, [rbx + 0x28]
0000000141febd3e  48897b10             mov      qword ptr [rbx + 0x10], rdi
0000000141febd42  ba18000000           mov      edx, 0x18
0000000141febd47  48897b18             mov      qword ptr [rbx + 0x18], rdi
0000000141febd4b  897b20               mov      dword ptr [rbx + 0x20], edi
0000000141febd4e  c6432400             mov      byte ptr [rbx + 0x24], 0
0000000141febd52  e8d976c3ff           call     0x141c23430
0000000141febd57  488bc3               mov      rax, rbx
0000000141febd5a  488b7c2438           mov      rdi, qword ptr [rsp + 0x38]
0000000141febd5f  4883c420             add      rsp, 0x20
0000000141febd63  5b                   pop      rbx
0000000141febd64  c3                   ret      
0000000141febd65  488b7c2438           mov      rdi, qword ptr [rsp + 0x38]
0000000141febd6a  4883c420             add      rsp, 0x20
0000000141febd6e  5b                   pop      rbx
0000000141febd6f  c3                   ret      
