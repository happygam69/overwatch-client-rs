; 0x140ca7330..0x140ca73f5 linear .pdata disassembly
0000000140ca7330  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140ca7335  48896c2418           mov      qword ptr [rsp + 0x18], rbp
0000000140ca733a  4889742420           mov      qword ptr [rsp + 0x20], rsi
0000000140ca733f  57                   push     rdi
0000000140ca7340  4883ec30             sub      rsp, 0x30
0000000140ca7344  8b4208               mov      eax, dword ptr [rdx + 8]
0000000140ca7347  33db                 xor      ebx, ebx
0000000140ca7349  0f29742420           movaps   xmmword ptr [rsp + 0x20], xmm6
0000000140ca734e  498bf0               mov      rsi, r8
0000000140ca7351  f30f10358b372d02     movss    xmm6, dword ptr [rip + 0x22d378b]
0000000140ca7359  488bfa               mov      rdi, rdx
0000000140ca735c  488be9               mov      rbp, rcx
0000000140ca735f  85c0                 test     eax, eax
0000000140ca7361  7e2f                 jle      0x140ca7392
0000000140ca7363  0f1f4000             nop      dword ptr [rax]
0000000140ca7367  660f1f840000000000   nop      word ptr [rax + rax]
0000000140ca7370  488b07               mov      rax, qword ptr [rdi]
0000000140ca7373  4c8bc6               mov      r8, rsi
0000000140ca7376  4863cb               movsxd   rcx, ebx
0000000140ca7379  488d14c8             lea      rdx, [rax + rcx*8]
0000000140ca737d  488bcd               mov      rcx, rbp
0000000140ca7380  e87b2d0000           call     0x140caa100
0000000140ca7385  8b4708               mov      eax, dword ptr [rdi + 8]
0000000140ca7388  ffc3                 inc      ebx
0000000140ca738a  f30f59f0             mulss    xmm6, xmm0
0000000140ca738e  3bd8                 cmp      ebx, eax
0000000140ca7390  7cde                 jl       0x140ca7370
0000000140ca7392  33d2                 xor      edx, edx
0000000140ca7394  85c0                 test     eax, eax
0000000140ca7396  7e23                 jle      0x140ca73bb
0000000140ca7398  4c63c0               movsxd   r8, eax
0000000140ca739b  33c9                 xor      ecx, ecx
0000000140ca739d  488b07               mov      rax, qword ptr [rdi]
0000000140ca73a0  48833800             cmp      qword ptr [rax], 0
0000000140ca73a4  7410                 je       0x140ca73b6
0000000140ca73a6  ffc2                 inc      edx
0000000140ca73a8  48ffc1               inc      rcx
0000000140ca73ab  4883c008             add      rax, 8
0000000140ca73af  493bc8               cmp      rcx, r8
0000000140ca73b2  7cec                 jl       0x140ca73a0
0000000140ca73b4  eb05                 jmp      0x140ca73bb
0000000140ca73b6  83faff               cmp      edx, -1
0000000140ca73b9  751d                 jne      0x140ca73d8
0000000140ca73bb  4c8bc6               mov      r8, rsi
0000000140ca73be  48c744244800000000   mov      qword ptr [rsp + 0x48], 0
0000000140ca73c7  488d542448           lea      rdx, [rsp + 0x48]
0000000140ca73cc  488bcd               mov      rcx, rbp
0000000140ca73cf  e82c2d0000           call     0x140caa100
0000000140ca73d4  f30f59f0             mulss    xmm6, xmm0
0000000140ca73d8  488b5c2440           mov      rbx, qword ptr [rsp + 0x40]
0000000140ca73dd  0f28c6               movaps   xmm0, xmm6
0000000140ca73e0  0f28742420           movaps   xmm6, xmmword ptr [rsp + 0x20]
0000000140ca73e5  488b6c2450           mov      rbp, qword ptr [rsp + 0x50]
0000000140ca73ea  488b742458           mov      rsi, qword ptr [rsp + 0x58]
0000000140ca73ef  4883c430             add      rsp, 0x30
0000000140ca73f3  5f                   pop      rdi
0000000140ca73f4  c3                   ret      
