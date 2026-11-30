; 0x142032f30..0x1420330b6 linear .pdata disassembly
0000000142032f30  48895c2410           mov      qword ptr [rsp + 0x10], rbx
0000000142032f35  48896c2418           mov      qword ptr [rsp + 0x18], rbp
0000000142032f3a  56                   push     rsi
0000000142032f3b  57                   push     rdi
0000000142032f3c  4156                 push     r14
0000000142032f3e  4883ec20             sub      rsp, 0x20
0000000142032f42  488bea               mov      rbp, rdx
0000000142032f45  488bf1               mov      rsi, rcx
0000000142032f48  33d2                 xor      edx, edx
0000000142032f4a  b920000000           mov      ecx, 0x20
0000000142032f4f  498bf9               mov      rdi, r9
0000000142032f52  498bd8               mov      rbx, r8
0000000142032f55  e8d6cfb7ff           call     0x141baff30
0000000142032f5a  4c8bf0               mov      r14, rax
0000000142032f5d  b9ffff0000           mov      ecx, 0xffff
0000000142032f62  48896810             mov      qword ptr [rax + 0x10], rbp
0000000142032f66  488918               mov      qword ptr [rax], rbx
0000000142032f69  48897808             mov      qword ptr [rax + 8], rdi
0000000142032f6d  0fb785ec020000       movzx    eax, word ptr [rbp + 0x2ec]
0000000142032f74  663bc1               cmp      ax, cx
0000000142032f77  0f8502010000         jne      0x14203307f
0000000142032f7d  33ff                 xor      edi, edi
0000000142032f7f  49897e18             mov      qword ptr [r14 + 0x18], rdi
0000000142032f83  0fb78698040000       movzx    eax, word ptr [rsi + 0x498]
0000000142032f8a  668985ec020000       mov      word ptr [rbp + 0x2ec], ax
0000000142032f91  8b8e9c040000         mov      ecx, dword ptr [rsi + 0x49c]
0000000142032f97  8bae98040000         mov      ebp, dword ptr [rsi + 0x498]
0000000142032f9d  03c9                 add      ecx, ecx
0000000142032f9f  d1f9                 sar      ecx, 1
0000000142032fa1  ffc5                 inc      ebp
0000000142032fa3  3be9                 cmp      ebp, ecx
0000000142032fa5  0f8eba000000         jle      0x142033065
0000000142032fab  85c9                 test     ecx, ecx
0000000142032fad  740d                 je       0x142032fbc
0000000142032faf  8bc1                 mov      eax, ecx
0000000142032fb1  d1f8                 sar      eax, 1
0000000142032fb3  03c8                 add      ecx, eax
0000000142032fb5  3bcd                 cmp      ecx, ebp
0000000142032fb7  0f4ccd               cmovl    ecx, ebp
0000000142032fba  8be9                 mov      ebp, ecx
0000000142032fbc  8d14ed00000000       lea      edx, [rbp*8]
0000000142032fc3  41b801000000         mov      r8d, 1
0000000142032fc9  488d0d48ed9c01       lea      rcx, [rip + 0x19ced48]
0000000142032fd0  e8bb04bfff           call     0x141c23490
0000000142032fd5  4885c0               test     rax, rax
0000000142032fd8  8bdf                 mov      ebx, edi
0000000142032fda  488bc8               mov      rcx, rax
0000000142032fdd  0f45dd               cmovne   ebx, ebp
0000000142032fe0  7520                 jne      0x142033002
0000000142032fe2  8b869c040000         mov      eax, dword ptr [rsi + 0x49c]
0000000142032fe8  488b8e90040000       mov      rcx, qword ptr [rsi + 0x490]
0000000142032fef  8d1c00               lea      ebx, [rax + rax]
0000000142032ff2  c1e81f               shr      eax, 0x1f
0000000142032ff5  d1fb                 sar      ebx, 1
0000000142032ff7  8bf8                 mov      edi, eax
0000000142032ff9  4885c9               test     rcx, rcx
0000000142032ffc  0f84a1000000         je       0x1420330a3
0000000142033002  8bae98040000         mov      ebp, dword ptr [rsi + 0x498]
0000000142033008  3bdd                 cmp      ebx, ebp
000000014203300a  488b9690040000       mov      rdx, qword ptr [rsi + 0x490]
0000000142033011  0f4ceb               cmovl    ebp, ebx
0000000142033014  4c897c2440           mov      qword ptr [rsp + 0x40], r15
0000000142033019  4c63c5               movsxd   r8, ebp
000000014203301c  49c1e003             shl      r8, 3
0000000142033020  e88bb2ec00           call     0x142efe2b0
0000000142033025  83be9c04000000       cmp      dword ptr [rsi + 0x49c], 0
000000014203302c  4c8bf8               mov      r15, rax
000000014203302f  7c13                 jl       0x142033044
0000000142033031  488b9690040000       mov      rdx, qword ptr [rsi + 0x490]
0000000142033038  488d0dd9ec9c01       lea      rcx, [rip + 0x19cecd9]
000000014203303f  e84c5154fe           call     0x140578190
0000000142033044  c1e71f               shl      edi, 0x1f
0000000142033047  0fbaf31f             btr      ebx, 0x1f
000000014203304b  0bfb                 or       edi, ebx
000000014203304d  4c89be90040000       mov      qword ptr [rsi + 0x490], r15
0000000142033054  4c8b7c2440           mov      r15, qword ptr [rsp + 0x40]
0000000142033059  89be9c040000         mov      dword ptr [rsi + 0x49c], edi
000000014203305f  89ae98040000         mov      dword ptr [rsi + 0x498], ebp
0000000142033065  48638e98040000       movsxd   rcx, dword ptr [rsi + 0x498]
000000014203306c  488b8690040000       mov      rax, qword ptr [rsi + 0x490]
0000000142033073  4c8934c8             mov      qword ptr [rax + rcx*8], r14
0000000142033077  ff8698040000         inc      dword ptr [rsi + 0x498]
000000014203307d  eb24                 jmp      0x1420330a3
000000014203307f  488bc8               mov      rcx, rax
0000000142033082  488b8690040000       mov      rax, qword ptr [rsi + 0x490]
0000000142033089  488b0cc8             mov      rcx, qword ptr [rax + rcx*8]
000000014203308d  49894e18             mov      qword ptr [r14 + 0x18], rcx
0000000142033091  0fb78dec020000       movzx    ecx, word ptr [rbp + 0x2ec]
0000000142033098  488b8690040000       mov      rax, qword ptr [rsi + 0x490]
000000014203309f  4c8934c8             mov      qword ptr [rax + rcx*8], r14
00000001420330a3  488b5c2448           mov      rbx, qword ptr [rsp + 0x48]
00000001420330a8  488b6c2450           mov      rbp, qword ptr [rsp + 0x50]
00000001420330ad  4883c420             add      rsp, 0x20
00000001420330b1  415e                 pop      r14
00000001420330b3  5f                   pop      rdi
00000001420330b4  5e                   pop      rsi
00000001420330b5  c3                   ret      
