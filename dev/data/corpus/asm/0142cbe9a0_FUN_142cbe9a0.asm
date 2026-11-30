; 0x142cbe9a0..0x142cbeb51 linear .pdata disassembly
0000000142cbe9a0  4053                 push     rbx
0000000142cbe9a2  55                   push     rbp
0000000142cbe9a3  57                   push     rdi
0000000142cbe9a4  4883ec20             sub      rsp, 0x20
0000000142cbe9a8  4863a958030000       movsxd   rbp, dword ptr [rcx + 0x358]
0000000142cbe9af  33ff                 xor      edi, edi
0000000142cbe9b1  488bd9               mov      rbx, rcx
0000000142cbe9b4  4885ed               test     rbp, rbp
0000000142cbe9b7  0f8e8c010000         jle      0x142cbeb49
0000000142cbe9bd  0f28153c602c00       movaps   xmm2, xmmword ptr [rip + 0x2c603c]
0000000142cbe9c4  4889742440           mov      qword ptr [rsp + 0x40], rsi
0000000142cbe9c9  8bf7                 mov      esi, edi
0000000142cbe9cb  4c897c2450           mov      qword ptr [rsp + 0x50], r15
0000000142cbe9d0  4c8d3d69205e01       lea      r15, [rip + 0x15e2069]
0000000142cbe9d7  4c89742448           mov      qword ptr [rsp + 0x48], r14
0000000142cbe9dc  0f1f4000             nop      dword ptr [rax]
0000000142cbe9e0  4c8b9348030000       mov      r10, qword ptr [rbx + 0x348]
0000000142cbe9e7  4c03d6               add      r10, rsi
0000000142cbe9ea  41397a0c             cmp      dword ptr [r10 + 0xc], edi
0000000142cbe9ee  0f8536010000         jne      0x142cbeb2a
0000000142cbe9f4  49634214             movsxd   rax, dword ptr [r10 + 0x14]
0000000142cbe9f8  488b93b8020000       mov      rdx, qword ptr [rbx + 0x2b8]
0000000142cbe9ff  4c8d1c40             lea      r11, [rax + rax*2]
0000000142cbea03  49634220             movsxd   rax, dword ptr [r10 + 0x20]
0000000142cbea07  49c1e306             shl      r11, 6
0000000142cbea0b  4c03da               add      r11, rdx
0000000142cbea0e  4c8d3440             lea      r14, [rax + rax*2]
0000000142cbea12  49c1e606             shl      r14, 6
0000000142cbea16  418b83a4000000       mov      eax, dword ptr [r11 + 0xa4]
0000000142cbea1d  4c03f2               add      r14, rdx
0000000142cbea20  8bc8                 mov      ecx, eax
0000000142cbea22  83e003               and      eax, 3
0000000142cbea25  c1f902               sar      ecx, 2
0000000142cbea28  458b8ea4000000       mov      r9d, dword ptr [r14 + 0xa4]
0000000142cbea2f  458bc1               mov      r8d, r9d
0000000142cbea32  41c1f802             sar      r8d, 2
0000000142cbea36  488d0480             lea      rax, [rax + rax*4]
0000000142cbea3a  4183e103             and      r9d, 3
0000000142cbea3e  85c9                 test     ecx, ecx
0000000142cbea40  781a                 js       0x142cbea5c
0000000142cbea42  398cc3e8010000       cmp      dword ptr [rbx + rax*8 + 0x1e8], ecx
0000000142cbea49  7e11                 jle      0x142cbea5c
0000000142cbea4b  4863d1               movsxd   rdx, ecx
0000000142cbea4e  48c1e206             shl      rdx, 6
0000000142cbea52  480394c3e0010000     add      rdx, qword ptr [rbx + rax*8 + 0x1e0]
0000000142cbea5a  eb11                 jmp      0x142cbea6d
0000000142cbea5c  0f2915dd1f5e01       movaps   xmmword ptr [rip + 0x15e1fdd], xmm2
0000000142cbea63  498bd7               mov      rdx, r15
0000000142cbea66  0f2915e31f5e01       movaps   xmmword ptr [rip + 0x15e1fe3], xmm2
0000000142cbea6d  4b8d0c89             lea      rcx, [r9 + r9*4]
0000000142cbea71  488d04cb             lea      rax, [rbx + rcx*8]
0000000142cbea75  4585c0               test     r8d, r8d
0000000142cbea78  781d                 js       0x142cbea97
0000000142cbea7a  443980e8010000       cmp      dword ptr [rax + 0x1e8], r8d
0000000142cbea81  7e14                 jle      0x142cbea97
0000000142cbea83  4d63c0               movsxd   r8, r8d
0000000142cbea86  49c1e006             shl      r8, 6
0000000142cbea8a  4c0380e0010000       add      r8, qword ptr [rax + 0x1e0]
0000000142cbea91  410f1018             movups   xmm3, xmmword ptr [r8]
0000000142cbea95  eb14                 jmp      0x142cbeaab
0000000142cbea97  0f2915a21f5e01       movaps   xmmword ptr [rip + 0x15e1fa2], xmm2
0000000142cbea9e  4d8bc7               mov      r8, r15
0000000142cbeaa1  0f2915a81f5e01       movaps   xmmword ptr [rip + 0x15e1fa8], xmm2
0000000142cbeaa8  0f28da               movaps   xmm3, xmm2
0000000142cbeaab  410f104810           movups   xmm1, xmmword ptr [r8 + 0x10]
0000000142cbeab0  0f104210             movups   xmm0, xmmword ptr [rdx + 0x10]
0000000142cbeab4  0f5c0a               subps    xmm1, xmmword ptr [rdx]
0000000142cbeab7  0f5cc3               subps    xmm0, xmm3
0000000142cbeaba  0f56c8               orps     xmm1, xmm0
0000000142cbeabd  0f50c1               movmskps eax, xmm1
0000000142cbeac0  a807                 test     al, 7
0000000142cbeac2  743a                 je       0x142cbeafe
0000000142cbeac4  83ffff               cmp      edi, -1
0000000142cbeac7  7461                 je       0x142cbeb2a
0000000142cbeac9  4863c7               movsxd   rax, edi
0000000142cbeacc  488bd3               mov      rdx, rbx
0000000142cbeacf  486bc858             imul     rcx, rax, 0x58
0000000142cbead3  48038b48030000       add      rcx, qword ptr [rbx + 0x348]
0000000142cbeada  e8c1680000           call     0x142cc53a0
0000000142cbeadf  8b835c030000         mov      eax, dword ptr [rbx + 0x35c]
0000000142cbeae5  488b8b48030000       mov      rcx, qword ptr [rbx + 0x348]
0000000142cbeaec  8944310c             mov      dword ptr [rcx + rsi + 0xc], eax
0000000142cbeaf0  ff8b50030000         dec      dword ptr [rbx + 0x350]
0000000142cbeaf6  89bb5c030000         mov      dword ptr [rbx + 0x35c], edi
0000000142cbeafc  eb25                 jmp      0x142cbeb23
0000000142cbeafe  4180bbb000000002     cmp      byte ptr [r11 + 0xb0], 2
0000000142cbeb06  7422                 je       0x142cbeb2a
0000000142cbeb08  4180beb000000002     cmp      byte ptr [r14 + 0xb0], 2
0000000142cbeb10  7418                 je       0x142cbeb2a
0000000142cbeb12  4533c9               xor      r9d, r9d
0000000142cbeb15  4533c0               xor      r8d, r8d
0000000142cbeb18  488bd3               mov      rdx, rbx
0000000142cbeb1b  498bca               mov      rcx, r10
0000000142cbeb1e  e88d6b0000           call     0x142cc56b0
0000000142cbeb23  0f2815d65e2c00       movaps   xmm2, xmmword ptr [rip + 0x2c5ed6]
0000000142cbeb2a  ffc7                 inc      edi
0000000142cbeb2c  4883c658             add      rsi, 0x58
0000000142cbeb30  4883ed01             sub      rbp, 1
0000000142cbeb34  0f85a6feffff         jne      0x142cbe9e0
0000000142cbeb3a  4c8b7c2450           mov      r15, qword ptr [rsp + 0x50]
0000000142cbeb3f  4c8b742448           mov      r14, qword ptr [rsp + 0x48]
0000000142cbeb44  488b742440           mov      rsi, qword ptr [rsp + 0x40]
0000000142cbeb49  4883c420             add      rsp, 0x20
0000000142cbeb4d  5f                   pop      rdi
0000000142cbeb4e  5d                   pop      rbp
0000000142cbeb4f  5b                   pop      rbx
0000000142cbeb50  c3                   ret      
