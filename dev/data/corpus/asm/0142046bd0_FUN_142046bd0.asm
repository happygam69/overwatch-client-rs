; 0x142046bd0..0x142046d1e linear .pdata disassembly
0000000142046bd0  48895c2418           mov      qword ptr [rsp + 0x18], rbx
0000000142046bd5  56                   push     rsi
0000000142046bd6  57                   push     rdi
0000000142046bd7  4156                 push     r14
0000000142046bd9  4883ec20             sub      rsp, 0x20
0000000142046bdd  8b7908               mov      edi, dword ptr [rcx + 8]
0000000142046be0  488bd9               mov      rbx, rcx
0000000142046be3  8b490c               mov      ecx, dword ptr [rcx + 0xc]
0000000142046be6  ffc7                 inc      edi
0000000142046be8  03c9                 add      ecx, ecx
0000000142046bea  d1f9                 sar      ecx, 1
0000000142046bec  3bf9                 cmp      edi, ecx
0000000142046bee  0f8ea2000000         jle      0x142046c96
0000000142046bf4  85c9                 test     ecx, ecx
0000000142046bf6  740d                 je       0x142046c05
0000000142046bf8  8bc1                 mov      eax, ecx
0000000142046bfa  d1f8                 sar      eax, 1
0000000142046bfc  03c8                 add      ecx, eax
0000000142046bfe  3bcf                 cmp      ecx, edi
0000000142046c00  0f4ccf               cmovl    ecx, edi
0000000142046c03  8bf9                 mov      edi, ecx
0000000142046c05  8d14bf               lea      edx, [rdi + rdi*4]
0000000142046c08  41b801000000         mov      r8d, 1
0000000142046c0e  c1e204               shl      edx, 4
0000000142046c11  488d0d00b19b01       lea      rcx, [rip + 0x19bb100]
0000000142046c18  e873c8bdff           call     0x141c23490
0000000142046c1d  33f6                 xor      esi, esi
0000000142046c1f  4885c0               test     rax, rax
0000000142046c22  0f45f7               cmovne   esi, edi
0000000142046c25  7404                 je       0x142046c2b
0000000142046c27  33ff                 xor      edi, edi
0000000142046c29  eb17                 jmp      0x142046c42
0000000142046c2b  8b7b0c               mov      edi, dword ptr [rbx + 0xc]
0000000142046c2e  488b03               mov      rax, qword ptr [rbx]
0000000142046c31  8d343f               lea      esi, [rdi + rdi]
0000000142046c34  c1ef1f               shr      edi, 0x1f
0000000142046c37  d1fe                 sar      esi, 1
0000000142046c39  4885c0               test     rax, rax
0000000142046c3c  0f84ce000000         je       0x142046d10
0000000142046c42  488b13               mov      rdx, qword ptr [rbx]
0000000142046c45  488bc8               mov      rcx, rax
0000000142046c48  48896c2440           mov      qword ptr [rsp + 0x40], rbp
0000000142046c4d  8b6b08               mov      ebp, dword ptr [rbx + 8]
0000000142046c50  3bf5                 cmp      esi, ebp
0000000142046c52  4c897c2448           mov      qword ptr [rsp + 0x48], r15
0000000142046c57  0f4cee               cmovl    ebp, esi
0000000142046c5a  4c63c5               movsxd   r8, ebp
0000000142046c5d  e87efcffff           call     0x1420468e0
0000000142046c62  837b0c00             cmp      dword ptr [rbx + 0xc], 0
0000000142046c66  4c8bf8               mov      r15, rax
0000000142046c69  7c0f                 jl       0x142046c7a
0000000142046c6b  488b13               mov      rdx, qword ptr [rbx]
0000000142046c6e  488d0da3b09b01       lea      rcx, [rip + 0x19bb0a3]
0000000142046c75  e8161553fe           call     0x140578190
0000000142046c7a  c1e71f               shl      edi, 0x1f
0000000142046c7d  0fbaf61f             btr      esi, 0x1f
0000000142046c81  0bfe                 or       edi, esi
0000000142046c83  4c893b               mov      qword ptr [rbx], r15
0000000142046c86  4c8b7c2448           mov      r15, qword ptr [rsp + 0x48]
0000000142046c8b  896b08               mov      dword ptr [rbx + 8], ebp
0000000142046c8e  488b6c2440           mov      rbp, qword ptr [rsp + 0x40]
0000000142046c93  897b0c               mov      dword ptr [rbx + 0xc], edi
0000000142046c96  48634308             movsxd   rax, dword ptr [rbx + 8]
0000000142046c9a  488d5308             lea      rdx, [rbx + 8]
0000000142046c9e  488d0c80             lea      rcx, [rax + rax*4]
0000000142046ca2  488b03               mov      rax, qword ptr [rbx]
0000000142046ca5  4803c9               add      rcx, rcx
0000000142046ca8  48c704c800000000     mov      qword ptr [rax + rcx*8], 0
0000000142046cb0  48c744c80800000000   mov      qword ptr [rax + rcx*8 + 8], 0
0000000142046cb9  48c744c81000000000   mov      qword ptr [rax + rcx*8 + 0x10], 0
0000000142046cc2  0f2805773d9d01       movaps   xmm0, xmmword ptr [rip + 0x19d3d77]
0000000142046cc9  0f1144c820           movups   xmmword ptr [rax + rcx*8 + 0x20], xmm0
0000000142046cce  0f280d6b602401       movaps   xmm1, xmmword ptr [rip + 0x124606b]
0000000142046cd5  0f114cc830           movups   xmmword ptr [rax + rcx*8 + 0x30], xmm1
0000000142046cda  c744c8400000803f     mov      dword ptr [rax + rcx*8 + 0x40], 0x3f800000
0000000142046ce2  c744c844ffffffff     mov      dword ptr [rax + rcx*8 + 0x44], 0xffffffff
0000000142046cea  c644c84800           mov      byte ptr [rax + rcx*8 + 0x48], 0
0000000142046cef  48630a               movsxd   rcx, dword ptr [rdx]
0000000142046cf2  8d4101               lea      eax, [rcx + 1]
0000000142046cf5  8902                 mov      dword ptr [rdx], eax
0000000142046cf7  488d0489             lea      rax, [rcx + rcx*4]
0000000142046cfb  48c1e004             shl      rax, 4
0000000142046cff  480303               add      rax, qword ptr [rbx]
0000000142046d02  488b5c2450           mov      rbx, qword ptr [rsp + 0x50]
0000000142046d07  4883c420             add      rsp, 0x20
0000000142046d0b  415e                 pop      r14
0000000142046d0d  5f                   pop      rdi
0000000142046d0e  5e                   pop      rsi
0000000142046d0f  c3                   ret      
0000000142046d10  488b5c2450           mov      rbx, qword ptr [rsp + 0x50]
0000000142046d15  4883c420             add      rsp, 0x20
0000000142046d19  415e                 pop      r14
0000000142046d1b  5f                   pop      rdi
0000000142046d1c  5e                   pop      rsi
0000000142046d1d  c3                   ret      
