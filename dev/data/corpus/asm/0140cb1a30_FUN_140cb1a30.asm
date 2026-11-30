; 0x140cb1a30..0x140cb1b2c linear .pdata disassembly
0000000140cb1a30  48895c2410           mov      qword ptr [rsp + 0x10], rbx
0000000140cb1a35  48896c2418           mov      qword ptr [rsp + 0x18], rbp
0000000140cb1a3a  56                   push     rsi
0000000140cb1a3b  57                   push     rdi
0000000140cb1a3c  4156                 push     r14
0000000140cb1a3e  4883ec20             sub      rsp, 0x20
0000000140cb1a42  8b6908               mov      ebp, dword ptr [rcx + 8]
0000000140cb1a45  488bd9               mov      rbx, rcx
0000000140cb1a48  8b490c               mov      ecx, dword ptr [rcx + 0xc]
0000000140cb1a4b  ffc5                 inc      ebp
0000000140cb1a4d  03c9                 add      ecx, ecx
0000000140cb1a4f  d1f9                 sar      ecx, 1
0000000140cb1a51  3be9                 cmp      ebp, ecx
0000000140cb1a53  0f8e95000000         jle      0x140cb1aee
0000000140cb1a59  85c9                 test     ecx, ecx
0000000140cb1a5b  740d                 je       0x140cb1a6a
0000000140cb1a5d  8bc1                 mov      eax, ecx
0000000140cb1a5f  d1f8                 sar      eax, 1
0000000140cb1a61  03c8                 add      ecx, eax
0000000140cb1a63  3bcd                 cmp      ecx, ebp
0000000140cb1a65  0f4ccd               cmovl    ecx, ebp
0000000140cb1a68  8be9                 mov      ebp, ecx
0000000140cb1a6a  8bd5                 mov      edx, ebp
0000000140cb1a6c  488d0da502d502       lea      rcx, [rip + 0x2d502a5]
0000000140cb1a73  c1e205               shl      edx, 5
0000000140cb1a76  41b801000000         mov      r8d, 1
0000000140cb1a7c  e80f1af700           call     0x141c23490
0000000140cb1a81  33ff                 xor      edi, edi
0000000140cb1a83  4885c0               test     rax, rax
0000000140cb1a86  8bf7                 mov      esi, edi
0000000140cb1a88  0f45f5               cmovne   esi, ebp
0000000140cb1a8b  7513                 jne      0x140cb1aa0
0000000140cb1a8d  8b7b0c               mov      edi, dword ptr [rbx + 0xc]
0000000140cb1a90  488b03               mov      rax, qword ptr [rbx]
0000000140cb1a93  8d343f               lea      esi, [rdi + rdi]
0000000140cb1a96  c1ef1f               shr      edi, 0x1f
0000000140cb1a99  d1fe                 sar      esi, 1
0000000140cb1a9b  4885c0               test     rax, rax
0000000140cb1a9e  7479                 je       0x140cb1b19
0000000140cb1aa0  8b6b08               mov      ebp, dword ptr [rbx + 8]
0000000140cb1aa3  488bc8               mov      rcx, rax
0000000140cb1aa6  488b13               mov      rdx, qword ptr [rbx]
0000000140cb1aa9  3bf5                 cmp      esi, ebp
0000000140cb1aab  4c897c2440           mov      qword ptr [rsp + 0x40], r15
0000000140cb1ab0  0f4cee               cmovl    ebp, esi
0000000140cb1ab3  4c63c5               movsxd   r8, ebp
0000000140cb1ab6  49c1e005             shl      r8, 5
0000000140cb1aba  e8f1c72402           call     0x142efe2b0
0000000140cb1abf  837b0c00             cmp      dword ptr [rbx + 0xc], 0
0000000140cb1ac3  4c8bf8               mov      r15, rax
0000000140cb1ac6  7c0f                 jl       0x140cb1ad7
0000000140cb1ac8  488b13               mov      rdx, qword ptr [rbx]
0000000140cb1acb  488d0d4602d502       lea      rcx, [rip + 0x2d50246]
0000000140cb1ad2  e8b9668cff           call     0x140578190
0000000140cb1ad7  c1e71f               shl      edi, 0x1f
0000000140cb1ada  0fbaf61f             btr      esi, 0x1f
0000000140cb1ade  0bfe                 or       edi, esi
0000000140cb1ae0  4c893b               mov      qword ptr [rbx], r15
0000000140cb1ae3  4c8b7c2440           mov      r15, qword ptr [rsp + 0x40]
0000000140cb1ae8  897b0c               mov      dword ptr [rbx + 0xc], edi
0000000140cb1aeb  896b08               mov      dword ptr [rbx + 8], ebp
0000000140cb1aee  48634308             movsxd   rax, dword ptr [rbx + 8]
0000000140cb1af2  488d5308             lea      rdx, [rbx + 8]
0000000140cb1af6  48c1e005             shl      rax, 5
0000000140cb1afa  0f57c0               xorps    xmm0, xmm0
0000000140cb1afd  480303               add      rax, qword ptr [rbx]
0000000140cb1b00  0f2900               movaps   xmmword ptr [rax], xmm0
0000000140cb1b03  0f294010             movaps   xmmword ptr [rax + 0x10], xmm0
0000000140cb1b07  48630a               movsxd   rcx, dword ptr [rdx]
0000000140cb1b0a  8d4101               lea      eax, [rcx + 1]
0000000140cb1b0d  8902                 mov      dword ptr [rdx], eax
0000000140cb1b0f  488bc1               mov      rax, rcx
0000000140cb1b12  48c1e005             shl      rax, 5
0000000140cb1b16  480303               add      rax, qword ptr [rbx]
0000000140cb1b19  488b5c2448           mov      rbx, qword ptr [rsp + 0x48]
0000000140cb1b1e  488b6c2450           mov      rbp, qword ptr [rsp + 0x50]
0000000140cb1b23  4883c420             add      rsp, 0x20
0000000140cb1b27  415e                 pop      r14
0000000140cb1b29  5f                   pop      rdi
0000000140cb1b2a  5e                   pop      rsi
0000000140cb1b2b  c3                   ret      
