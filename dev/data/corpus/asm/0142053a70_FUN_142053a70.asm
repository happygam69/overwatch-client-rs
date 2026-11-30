; 0x142053a70..0x142053bd1 linear .pdata disassembly
0000000142053a70  48895c2418           mov      qword ptr [rsp + 0x18], rbx
0000000142053a75  56                   push     rsi
0000000142053a76  57                   push     rdi
0000000142053a77  4157                 push     r15
0000000142053a79  4883ec20             sub      rsp, 0x20
0000000142053a7d  8b7908               mov      edi, dword ptr [rcx + 8]
0000000142053a80  488bd9               mov      rbx, rcx
0000000142053a83  8b490c               mov      ecx, dword ptr [rcx + 0xc]
0000000142053a86  ffc7                 inc      edi
0000000142053a88  03c9                 add      ecx, ecx
0000000142053a8a  4533ff               xor      r15d, r15d
0000000142053a8d  d1f9                 sar      ecx, 1
0000000142053a8f  3bf9                 cmp      edi, ecx
0000000142053a91  0f8eab000000         jle      0x142053b42
0000000142053a97  85c9                 test     ecx, ecx
0000000142053a99  740d                 je       0x142053aa8
0000000142053a9b  8bc1                 mov      eax, ecx
0000000142053a9d  d1f8                 sar      eax, 1
0000000142053a9f  03c8                 add      ecx, eax
0000000142053aa1  3bcf                 cmp      ecx, edi
0000000142053aa3  0f4ccf               cmovl    ecx, edi
0000000142053aa6  8bf9                 mov      edi, ecx
0000000142053aa8  69d788000000         imul     edx, edi, 0x88
0000000142053aae  488d0d63e29a01       lea      rcx, [rip + 0x19ae263]
0000000142053ab5  41b801000000         mov      r8d, 1
0000000142053abb  e8d0f9bcff           call     0x141c23490
0000000142053ac0  4885c0               test     rax, rax
0000000142053ac3  418bf7               mov      esi, r15d
0000000142053ac6  488bc8               mov      rcx, rax
0000000142053ac9  0f45f7               cmovne   esi, edi
0000000142053acc  7405                 je       0x142053ad3
0000000142053ace  418bff               mov      edi, r15d
0000000142053ad1  eb17                 jmp      0x142053aea
0000000142053ad3  8b7b0c               mov      edi, dword ptr [rbx + 0xc]
0000000142053ad6  488b0b               mov      rcx, qword ptr [rbx]
0000000142053ad9  8d343f               lea      esi, [rdi + rdi]
0000000142053adc  c1ef1f               shr      edi, 0x1f
0000000142053adf  d1fe                 sar      esi, 1
0000000142053ae1  4885c9               test     rcx, rcx
0000000142053ae4  0f84d7000000         je       0x142053bc1
0000000142053aea  488b13               mov      rdx, qword ptr [rbx]
0000000142053aed  48896c2440           mov      qword ptr [rsp + 0x40], rbp
0000000142053af2  8b6b08               mov      ebp, dword ptr [rbx + 8]
0000000142053af5  3bf5                 cmp      esi, ebp
0000000142053af7  4c89742448           mov      qword ptr [rsp + 0x48], r14
0000000142053afc  0f4cee               cmovl    ebp, esi
0000000142053aff  4863c5               movsxd   rax, ebp
0000000142053b02  4c69c088000000       imul     r8, rax, 0x88
0000000142053b09  e8a2a7ea00           call     0x142efe2b0
0000000142053b0e  4c8bf0               mov      r14, rax
0000000142053b11  44397b0c             cmp      dword ptr [rbx + 0xc], r15d
0000000142053b15  7c0f                 jl       0x142053b26
0000000142053b17  488b13               mov      rdx, qword ptr [rbx]
0000000142053b1a  488d0df7e19a01       lea      rcx, [rip + 0x19ae1f7]
0000000142053b21  e86a4652fe           call     0x140578190
0000000142053b26  c1e71f               shl      edi, 0x1f
0000000142053b29  0fbaf61f             btr      esi, 0x1f
0000000142053b2d  0bfe                 or       edi, esi
0000000142053b2f  4c8933               mov      qword ptr [rbx], r14
0000000142053b32  4c8b742448           mov      r14, qword ptr [rsp + 0x48]
0000000142053b37  896b08               mov      dword ptr [rbx + 8], ebp
0000000142053b3a  488b6c2440           mov      rbp, qword ptr [rsp + 0x40]
0000000142053b3f  897b0c               mov      dword ptr [rbx + 0xc], edi
0000000142053b42  48634308             movsxd   rax, dword ptr [rbx + 8]
0000000142053b46  0f57c0               xorps    xmm0, xmm0
0000000142053b49  4869d088000000       imul     rdx, rax, 0x88
0000000142053b50  33c0                 xor      eax, eax
0000000142053b52  480313               add      rdx, qword ptr [rbx]
0000000142053b55  0f114210             movups   xmmword ptr [rdx + 0x10], xmm0
0000000142053b59  0f114220             movups   xmmword ptr [rdx + 0x20], xmm0
0000000142053b5d  0f114230             movups   xmmword ptr [rdx + 0x30], xmm0
0000000142053b61  0f114240             movups   xmmword ptr [rdx + 0x40], xmm0
0000000142053b65  0f114250             movups   xmmword ptr [rdx + 0x50], xmm0
0000000142053b69  0f114260             movups   xmmword ptr [rdx + 0x60], xmm0
0000000142053b6d  0f114270             movups   xmmword ptr [rdx + 0x70], xmm0
0000000142053b71  48898280000000       mov      qword ptr [rdx + 0x80], rax
0000000142053b78  4c893a               mov      qword ptr [rdx], r15
0000000142053b7b  4c897a08             mov      qword ptr [rdx + 8], r15
0000000142053b7f  8b0563451302         mov      eax, dword ptr [rip + 0x2134563]
0000000142053b85  894214               mov      dword ptr [rdx + 0x14], eax
0000000142053b88  b810000000           mov      eax, 0x10
0000000142053b8d  4883c21e             add      rdx, 0x1e
0000000142053b91  6644893a             mov      word ptr [rdx], r15w
0000000142053b95  488d5204             lea      rdx, [rdx + 4]
0000000142053b99  4883e801             sub      rax, 1
0000000142053b9d  75f2                 jne      0x142053b91
0000000142053b9f  48634b08             movsxd   rcx, dword ptr [rbx + 8]
0000000142053ba3  8d4101               lea      eax, [rcx + 1]
0000000142053ba6  894308               mov      dword ptr [rbx + 8], eax
0000000142053ba9  4869c188000000       imul     rax, rcx, 0x88
0000000142053bb0  480303               add      rax, qword ptr [rbx]
0000000142053bb3  488b5c2450           mov      rbx, qword ptr [rsp + 0x50]
0000000142053bb8  4883c420             add      rsp, 0x20
0000000142053bbc  415f                 pop      r15
0000000142053bbe  5f                   pop      rdi
0000000142053bbf  5e                   pop      rsi
0000000142053bc0  c3                   ret      
0000000142053bc1  488b5c2450           mov      rbx, qword ptr [rsp + 0x50]
0000000142053bc6  33c0                 xor      eax, eax
0000000142053bc8  4883c420             add      rsp, 0x20
0000000142053bcc  415f                 pop      r15
0000000142053bce  5f                   pop      rdi
0000000142053bcf  5e                   pop      rsi
0000000142053bd0  c3                   ret      
