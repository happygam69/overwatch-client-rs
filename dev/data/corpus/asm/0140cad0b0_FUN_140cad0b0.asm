; 0x140cad0b0..0x140cad1bf linear .pdata disassembly
0000000140cad0b0  48895c2410           mov      qword ptr [rsp + 0x10], rbx
0000000140cad0b5  55                   push     rbp
0000000140cad0b6  57                   push     rdi
0000000140cad0b7  4156                 push     r14
0000000140cad0b9  4883ec20             sub      rsp, 0x20
0000000140cad0bd  498be8               mov      rbp, r8
0000000140cad0c0  4c8bf2               mov      r14, rdx
0000000140cad0c3  4c8bd9               mov      r11, rcx
0000000140cad0c6  4584c9               test     r9b, r9b
0000000140cad0c9  7459                 je       0x140cad124
0000000140cad0cb  448b4918             mov      r9d, dword ptr [rcx + 0x18]
0000000140cad0cf  8b411c               mov      eax, dword ptr [rcx + 0x1c]
0000000140cad0d2  413bc1               cmp      eax, r9d
0000000140cad0d5  7339                 jae      0x140cad110
0000000140cad0d7  498b5308             mov      rdx, qword ptr [r11 + 8]
0000000140cad0db  448d4001             lea      r8d, [rax + 1]
0000000140cad0df  8bc8                 mov      ecx, eax
0000000140cad0e1  4589431c             mov      dword ptr [r11 + 0x1c], r8d
0000000140cad0e5  41c1e806             shr      r8d, 6
0000000140cad0e9  48d3ea               shr      rdx, cl
0000000140cad0ec  c1e806               shr      eax, 6
0000000140cad0ef  413bc0               cmp      eax, r8d
0000000140cad0f2  7417                 je       0x140cad10b
0000000140cad0f4  418d413f             lea      eax, [r9 + 0x3f]
0000000140cad0f8  c1e806               shr      eax, 6
0000000140cad0fb  443bc0               cmp      r8d, eax
0000000140cad0fe  730b                 jae      0x140cad10b
0000000140cad100  498b03               mov      rax, qword ptr [r11]
0000000140cad103  4a8b0cc0             mov      rcx, qword ptr [rax + r8*8]
0000000140cad107  49894b08             mov      qword ptr [r11 + 8], rcx
0000000140cad10b  f6c201               test     dl, 1
0000000140cad10e  7514                 jne      0x140cad124
0000000140cad110  8b4508               mov      eax, dword ptr [rbp + 8]
0000000140cad113  418906               mov      dword ptr [r14], eax
0000000140cad116  488b5c2448           mov      rbx, qword ptr [rsp + 0x48]
0000000140cad11b  4883c420             add      rsp, 0x20
0000000140cad11f  415e                 pop      r14
0000000140cad121  5f                   pop      rdi
0000000140cad122  5d                   pop      rbp
0000000140cad123  c3                   ret      
0000000140cad124  418b7b18             mov      edi, dword ptr [r11 + 0x18]
0000000140cad128  4c8d0da95bbc02       lea      r9, [rip + 0x2bc5ba9]
0000000140cad12f  4889742440           mov      qword ptr [rsp + 0x40], rsi
0000000140cad134  4533c0               xor      r8d, r8d
0000000140cad137  660f1f840000000000   nop      word ptr [rax + rax]
0000000140cad140  418b431c             mov      eax, dword ptr [r11 + 0x1c]
0000000140cad144  418b31               mov      esi, dword ptr [r9]
0000000140cad147  3bc7                 cmp      eax, edi
0000000140cad149  7338                 jae      0x140cad183
0000000140cad14b  498b5308             mov      rdx, qword ptr [r11 + 8]
0000000140cad14f  448d5001             lea      r10d, [rax + 1]
0000000140cad153  8bc8                 mov      ecx, eax
0000000140cad155  4589531c             mov      dword ptr [r11 + 0x1c], r10d
0000000140cad159  41c1ea06             shr      r10d, 6
0000000140cad15d  48d3ea               shr      rdx, cl
0000000140cad160  c1e806               shr      eax, 6
0000000140cad163  413bc2               cmp      eax, r10d
0000000140cad166  7416                 je       0x140cad17e
0000000140cad168  8d473f               lea      eax, [rdi + 0x3f]
0000000140cad16b  c1e806               shr      eax, 6
0000000140cad16e  443bd0               cmp      r10d, eax
0000000140cad171  730b                 jae      0x140cad17e
0000000140cad173  498b03               mov      rax, qword ptr [r11]
0000000140cad176  4a8b0cd0             mov      rcx, qword ptr [rax + r10*8]
0000000140cad17a  49894b08             mov      qword ptr [r11 + 8], rcx
0000000140cad17e  f6c201               test     dl, 1
0000000140cad181  7538                 jne      0x140cad1bb
0000000140cad183  41ffc0               inc      r8d
0000000140cad186  4983c104             add      r9, 4
0000000140cad18a  4183f802             cmp      r8d, 2
0000000140cad18e  72b0                 jb       0x140cad140
0000000140cad190  ba20000000           mov      edx, 0x20
0000000140cad195  498bcb               mov      rcx, r11
0000000140cad198  e8536197ff           call     0x1406232f0
0000000140cad19d  488bc8               mov      rcx, rax
0000000140cad1a0  8b4508               mov      eax, dword ptr [rbp + 8]
0000000140cad1a3  2bc1                 sub      eax, ecx
0000000140cad1a5  418906               mov      dword ptr [r14], eax
0000000140cad1a8  488b742440           mov      rsi, qword ptr [rsp + 0x40]
0000000140cad1ad  488b5c2448           mov      rbx, qword ptr [rsp + 0x48]
0000000140cad1b2  4883c420             add      rsp, 0x20
0000000140cad1b6  415e                 pop      r14
0000000140cad1b8  5f                   pop      rdi
0000000140cad1b9  5d                   pop      rbp
0000000140cad1ba  c3                   ret      
0000000140cad1bb  8bd6                 mov      edx, esi
0000000140cad1bd  ebd6                 jmp      0x140cad195
