; 0x140ca95b0..0x140ca9675 linear .pdata disassembly
0000000140ca95b0  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140ca95b5  48896c2418           mov      qword ptr [rsp + 0x18], rbp
0000000140ca95ba  4889742420           mov      qword ptr [rsp + 0x20], rsi
0000000140ca95bf  57                   push     rdi
0000000140ca95c0  4883ec30             sub      rsp, 0x30
0000000140ca95c4  8b4208               mov      eax, dword ptr [rdx + 8]
0000000140ca95c7  33db                 xor      ebx, ebx
0000000140ca95c9  0f29742420           movaps   xmmword ptr [rsp + 0x20], xmm6
0000000140ca95ce  498bf0               mov      rsi, r8
0000000140ca95d1  f30f10350b152d02     movss    xmm6, dword ptr [rip + 0x22d150b]
0000000140ca95d9  488bfa               mov      rdi, rdx
0000000140ca95dc  488be9               mov      rbp, rcx
0000000140ca95df  85c0                 test     eax, eax
0000000140ca95e1  7e2f                 jle      0x140ca9612
0000000140ca95e3  0f1f4000             nop      dword ptr [rax]
0000000140ca95e7  660f1f840000000000   nop      word ptr [rax + rax]
0000000140ca95f0  488b07               mov      rax, qword ptr [rdi]
0000000140ca95f3  4c8bc6               mov      r8, rsi
0000000140ca95f6  4863cb               movsxd   rcx, ebx
0000000140ca95f9  488d14c8             lea      rdx, [rax + rcx*8]
0000000140ca95fd  488bcd               mov      rcx, rbp
0000000140ca9600  e83b090000           call     0x140ca9f40
0000000140ca9605  8b4708               mov      eax, dword ptr [rdi + 8]
0000000140ca9608  ffc3                 inc      ebx
0000000140ca960a  f30f59f0             mulss    xmm6, xmm0
0000000140ca960e  3bd8                 cmp      ebx, eax
0000000140ca9610  7cde                 jl       0x140ca95f0
0000000140ca9612  33d2                 xor      edx, edx
0000000140ca9614  85c0                 test     eax, eax
0000000140ca9616  7e23                 jle      0x140ca963b
0000000140ca9618  4c63c0               movsxd   r8, eax
0000000140ca961b  33c9                 xor      ecx, ecx
0000000140ca961d  488b07               mov      rax, qword ptr [rdi]
0000000140ca9620  48833800             cmp      qword ptr [rax], 0
0000000140ca9624  7410                 je       0x140ca9636
0000000140ca9626  ffc2                 inc      edx
0000000140ca9628  48ffc1               inc      rcx
0000000140ca962b  4883c008             add      rax, 8
0000000140ca962f  493bc8               cmp      rcx, r8
0000000140ca9632  7cec                 jl       0x140ca9620
0000000140ca9634  eb05                 jmp      0x140ca963b
0000000140ca9636  83faff               cmp      edx, -1
0000000140ca9639  751d                 jne      0x140ca9658
0000000140ca963b  4c8bc6               mov      r8, rsi
0000000140ca963e  48c744244800000000   mov      qword ptr [rsp + 0x48], 0
0000000140ca9647  488d542448           lea      rdx, [rsp + 0x48]
0000000140ca964c  488bcd               mov      rcx, rbp
0000000140ca964f  e8ec080000           call     0x140ca9f40
0000000140ca9654  f30f59f0             mulss    xmm6, xmm0
0000000140ca9658  488b5c2440           mov      rbx, qword ptr [rsp + 0x40]
0000000140ca965d  0f28c6               movaps   xmm0, xmm6
0000000140ca9660  0f28742420           movaps   xmm6, xmmword ptr [rsp + 0x20]
0000000140ca9665  488b6c2450           mov      rbp, qword ptr [rsp + 0x50]
0000000140ca966a  488b742458           mov      rsi, qword ptr [rsp + 0x58]
0000000140ca966f  4883c430             add      rsp, 0x30
0000000140ca9673  5f                   pop      rdi
0000000140ca9674  c3                   ret      
