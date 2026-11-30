; 0x142cd70c0..0x142cd7200 linear .pdata disassembly
0000000142cd70c0  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142cd70c5  48896c2410           mov      qword ptr [rsp + 0x10], rbp
0000000142cd70ca  4889742418           mov      qword ptr [rsp + 0x18], rsi
0000000142cd70cf  57                   push     rdi
0000000142cd70d0  4883ec30             sub      rsp, 0x30
0000000142cd70d4  8d42ff               lea      eax, [rdx - 1]
0000000142cd70d7  488bd9               mov      rbx, rcx
0000000142cd70da  85c2                 test     edx, eax
0000000142cd70dc  7424                 je       0x142cd7102
0000000142cd70de  8bc2                 mov      eax, edx
0000000142cd70e0  d1f8                 sar      eax, 1
0000000142cd70e2  0bc2                 or       eax, edx
0000000142cd70e4  8bc8                 mov      ecx, eax
0000000142cd70e6  c1f902               sar      ecx, 2
0000000142cd70e9  0bc8                 or       ecx, eax
0000000142cd70eb  8bc1                 mov      eax, ecx
0000000142cd70ed  c1f804               sar      eax, 4
0000000142cd70f0  0bc1                 or       eax, ecx
0000000142cd70f2  8bc8                 mov      ecx, eax
0000000142cd70f4  c1f908               sar      ecx, 8
0000000142cd70f7  0bc8                 or       ecx, eax
0000000142cd70f9  8bd1                 mov      edx, ecx
0000000142cd70fb  c1fa10               sar      edx, 0x10
0000000142cd70fe  0bd1                 or       edx, ecx
0000000142cd7100  ffc2                 inc      edx
0000000142cd7102  488d3df7382a00       lea      rdi, [rip + 0x2a38f7]
0000000142cd7109  895320               mov      dword ptr [rbx + 0x20], edx
0000000142cd710c  8d0c9500000000       lea      ecx, [rdx*4]
0000000142cd7113  48897c2420           mov      qword ptr [rsp + 0x20], rdi
0000000142cd7118  4c8bc7               mov      r8, rdi
0000000142cd711b  4533c9               xor      r9d, r9d
0000000142cd711e  ba10000000           mov      edx, 0x10
0000000142cd7123  e8b86dfdff           call     0x142cadee0
0000000142cd7128  8b6b20               mov      ebp, dword ptr [rbx + 0x20]
0000000142cd712b  33f6                 xor      esi, esi
0000000142cd712d  48894318             mov      qword ptr [rbx + 0x18], rax
0000000142cd7131  8bd6                 mov      edx, esi
0000000142cd7133  85ed                 test     ebp, ebp
0000000142cd7135  7e24                 jle      0x142cd715b
0000000142cd7137  8bce                 mov      ecx, esi
0000000142cd7139  0f1f8000000000       nop      dword ptr [rax]
0000000142cd7140  488b4318             mov      rax, qword ptr [rbx + 0x18]
0000000142cd7144  488d4904             lea      rcx, [rcx + 4]
0000000142cd7148  ffc2                 inc      edx
0000000142cd714a  c74401fcffffffff     mov      dword ptr [rcx + rax - 4], 0xffffffff
0000000142cd7152  8b6b20               mov      ebp, dword ptr [rbx + 0x20]
0000000142cd7155  3bd5                 cmp      edx, ebp
0000000142cd7157  7ce7                 jl       0x142cd7140
0000000142cd7159  85ed                 test     ebp, ebp
0000000142cd715b  7513                 jne      0x142cd7170
0000000142cd715d  488933               mov      qword ptr [rbx], rsi
0000000142cd7160  48897308             mov      qword ptr [rbx + 8], rsi
0000000142cd7164  897310               mov      dword ptr [rbx + 0x10], esi
0000000142cd7167  c74314ffffffff       mov      dword ptr [rbx + 0x14], 0xffffffff
0000000142cd716e  eb7b                 jmp      0x142cd71eb
0000000142cd7170  8bcd                 mov      ecx, ebp
0000000142cd7172  48897c2420           mov      qword ptr [rsp + 0x20], rdi
0000000142cd7177  c1e104               shl      ecx, 4
0000000142cd717a  4533c9               xor      r9d, r9d
0000000142cd717d  4c8bc7               mov      r8, rdi
0000000142cd7180  ba10000000           mov      edx, 0x10
0000000142cd7185  e8566dfdff           call     0x142cadee0
0000000142cd718a  4c63c5               movsxd   r8, ebp
0000000142cd718d  33d2                 xor      edx, edx
0000000142cd718f  49c1e004             shl      r8, 4
0000000142cd7193  488bc8               mov      rcx, rax
0000000142cd7196  488bf8               mov      rdi, rax
0000000142cd7199  e8b2772200           call     0x142efe950
0000000142cd719e  8d45ff               lea      eax, [rbp - 1]
0000000142cd71a1  48893b               mov      qword ptr [rbx], rdi
0000000142cd71a4  896b0c               mov      dword ptr [rbx + 0xc], ebp
0000000142cd71a7  897308               mov      dword ptr [rbx + 8], esi
0000000142cd71aa  48897310             mov      qword ptr [rbx + 0x10], rsi
0000000142cd71ae  85c0                 test     eax, eax
0000000142cd71b0  7e28                 jle      0x142cd71da
0000000142cd71b2  488bd6               mov      rdx, rsi
0000000142cd71b5  6666660f1f840000000000 nop      word ptr [rax + rax]
0000000142cd71c0  488b03               mov      rax, qword ptr [rbx]
0000000142cd71c3  8d4e01               lea      ecx, [rsi + 1]
0000000142cd71c6  8bf1                 mov      esi, ecx
0000000142cd71c8  488d5210             lea      rdx, [rdx + 0x10]
0000000142cd71cc  894c02fc             mov      dword ptr [rdx + rax - 4], ecx
0000000142cd71d0  8b6b0c               mov      ebp, dword ptr [rbx + 0xc]
0000000142cd71d3  8d45ff               lea      eax, [rbp - 1]
0000000142cd71d6  3bc8                 cmp      ecx, eax
0000000142cd71d8  7ce6                 jl       0x142cd71c0
0000000142cd71da  488b03               mov      rax, qword ptr [rbx]
0000000142cd71dd  4863cd               movsxd   rcx, ebp
0000000142cd71e0  4803c9               add      rcx, rcx
0000000142cd71e3  c744c8fcffffffff     mov      dword ptr [rax + rcx*8 - 4], 0xffffffff
0000000142cd71eb  488b5c2440           mov      rbx, qword ptr [rsp + 0x40]
0000000142cd71f0  488b6c2448           mov      rbp, qword ptr [rsp + 0x48]
0000000142cd71f5  488b742450           mov      rsi, qword ptr [rsp + 0x50]
0000000142cd71fa  4883c430             add      rsp, 0x30
0000000142cd71fe  5f                   pop      rdi
0000000142cd71ff  c3                   ret      
