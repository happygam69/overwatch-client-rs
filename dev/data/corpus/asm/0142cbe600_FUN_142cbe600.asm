; 0x142cbe600..0x142cbe735 linear .pdata disassembly
0000000142cbe600  4053                 push     rbx
0000000142cbe602  56                   push     rsi
0000000142cbe603  57                   push     rdi
0000000142cbe604  4883ec30             sub      rsp, 0x30
0000000142cbe608  837914ff             cmp      dword ptr [rcx + 0x14], -1
0000000142cbe60c  488bf9               mov      rdi, rcx
0000000142cbe60f  0f85e7000000         jne      0x142cbe6fc
0000000142cbe615  448b410c             mov      r8d, dword ptr [rcx + 0xc]
0000000142cbe619  418bc0               mov      eax, r8d
0000000142cbe61c  99                   cdq      
0000000142cbe61d  48896c2458           mov      qword ptr [rsp + 0x58], rbp
0000000142cbe622  2bc2                 sub      eax, edx
0000000142cbe624  4c89742460           mov      qword ptr [rsp + 0x60], r14
0000000142cbe629  d1f8                 sar      eax, 1
0000000142cbe62b  ba10000000           mov      edx, 0x10
0000000142cbe630  468d3400             lea      r14d, [rax + r8]
0000000142cbe634  b802000000           mov      eax, 2
0000000142cbe639  443bf0               cmp      r14d, eax
0000000142cbe63c  4c8d05bdc32b00       lea      r8, [rip + 0x2bc3bd]
0000000142cbe643  4c89442420           mov      qword ptr [rsp + 0x20], r8
0000000142cbe648  440f4cf0             cmovl    r14d, eax
0000000142cbe64c  4533c9               xor      r9d, r9d
0000000142cbe64f  438d0cb6             lea      ecx, [r14 + r14*4]
0000000142cbe653  c1e104               shl      ecx, 4
0000000142cbe656  e885f8feff           call     0x142cadee0
0000000142cbe65b  4963de               movsxd   rbx, r14d
0000000142cbe65e  33d2                 xor      edx, edx
0000000142cbe660  488bc8               mov      rcx, rax
0000000142cbe663  488be8               mov      rbp, rax
0000000142cbe666  4c8d049b             lea      r8, [rbx + rbx*4]
0000000142cbe66a  49c1e004             shl      r8, 4
0000000142cbe66e  e8dd022400           call     0x142efe950
0000000142cbe673  48634f0c             movsxd   rcx, dword ptr [rdi + 0xc]
0000000142cbe677  488b17               mov      rdx, qword ptr [rdi]
0000000142cbe67a  4c8d0489             lea      r8, [rcx + rcx*4]
0000000142cbe67e  488bcd               mov      rcx, rbp
0000000142cbe681  49c1e004             shl      r8, 4
0000000142cbe685  e826fc2300           call     0x142efe2b0
0000000142cbe68a  48634f0c             movsxd   rcx, dword ptr [rdi + 0xc]
0000000142cbe68e  4c8d43ff             lea      r8, [rbx - 1]
0000000142cbe692  894f14               mov      dword ptr [rdi + 0x14], ecx
0000000142cbe695  4c8bc9               mov      r9, rcx
0000000142cbe698  488d5f14             lea      rbx, [rdi + 0x14]
0000000142cbe69c  493bc8               cmp      rcx, r8
0000000142cbe69f  7d31                 jge      0x142cbe6d2
0000000142cbe6a1  4b8d0489             lea      rax, [r9 + r9*4]
0000000142cbe6a5  ffc1                 inc      ecx
0000000142cbe6a7  48c1e004             shl      rax, 4
0000000142cbe6ab  498bd0               mov      rdx, r8
0000000142cbe6ae  4883c020             add      rax, 0x20
0000000142cbe6b2  4803c5               add      rax, rbp
0000000142cbe6b5  492bd1               sub      rdx, r9
0000000142cbe6b8  0f1f840000000000     nop      dword ptr [rax + rax]
0000000142cbe6c0  8908                 mov      dword ptr [rax], ecx
0000000142cbe6c2  488d4050             lea      rax, [rax + 0x50]
0000000142cbe6c6  ffc1                 inc      ecx
0000000142cbe6c8  4883ea01             sub      rdx, 1
0000000142cbe6cc  75f2                 jne      0x142cbe6c0
0000000142cbe6ce  488d5f14             lea      rbx, [rdi + 0x14]
0000000142cbe6d2  4b8d0480             lea      rax, [r8 + r8*4]
0000000142cbe6d6  4803c0               add      rax, rax
0000000142cbe6d9  c744c520ffffffff     mov      dword ptr [rbp + rax*8 + 0x20], 0xffffffff
0000000142cbe6e1  488b0f               mov      rcx, qword ptr [rdi]
0000000142cbe6e4  e817f8feff           call     0x142cadf00
0000000142cbe6e9  48892f               mov      qword ptr [rdi], rbp
0000000142cbe6ec  488b6c2458           mov      rbp, qword ptr [rsp + 0x58]
0000000142cbe6f1  4489770c             mov      dword ptr [rdi + 0xc], r14d
0000000142cbe6f5  4c8b742460           mov      r14, qword ptr [rsp + 0x60]
0000000142cbe6fa  eb04                 jmp      0x142cbe700
0000000142cbe6fc  488d5914             lea      rbx, [rcx + 0x14]
0000000142cbe700  4c634f14             movsxd   r9, dword ptr [rdi + 0x14]
0000000142cbe704  418bc1               mov      eax, r9d
0000000142cbe707  418d5101             lea      edx, [r9 + 1]
0000000142cbe70b  4f8d0489             lea      r8, [r9 + r9*4]
0000000142cbe70f  49c1e004             shl      r8, 4
0000000142cbe713  4c0307               add      r8, qword ptr [rdi]
0000000142cbe716  418b4820             mov      ecx, dword ptr [r8 + 0x20]
0000000142cbe71a  890b                 mov      dword ptr [rbx], ecx
0000000142cbe71c  45894820             mov      dword ptr [r8 + 0x20], r9d
0000000142cbe720  ff4708               inc      dword ptr [rdi + 8]
0000000142cbe723  395710               cmp      dword ptr [rdi + 0x10], edx
0000000142cbe726  0f4f5710             cmovg    edx, dword ptr [rdi + 0x10]
0000000142cbe72a  895710               mov      dword ptr [rdi + 0x10], edx
0000000142cbe72d  4883c430             add      rsp, 0x30
0000000142cbe731  5f                   pop      rdi
0000000142cbe732  5e                   pop      rsi
0000000142cbe733  5b                   pop      rbx
0000000142cbe734  c3                   ret      
