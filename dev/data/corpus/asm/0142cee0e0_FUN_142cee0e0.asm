; 0x142cee0e0..0x142cee1ff linear .pdata disassembly
0000000142cee0e0  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142cee0e5  48896c2410           mov      qword ptr [rsp + 0x10], rbp
0000000142cee0ea  4889742418           mov      qword ptr [rsp + 0x18], rsi
0000000142cee0ef  48897c2420           mov      qword ptr [rsp + 0x20], rdi
0000000142cee0f4  4154                 push     r12
0000000142cee0f6  4156                 push     r14
0000000142cee0f8  4157                 push     r15
0000000142cee0fa  4883ec30             sub      rsp, 0x30
0000000142cee0fe  488bf9               mov      rdi, rcx
0000000142cee101  4c8d25f8c82800       lea      r12, [rip + 0x28c8f8]
0000000142cee108  8b4924               mov      ecx, dword ptr [rcx + 0x24]
0000000142cee10b  488d7720             lea      rsi, [rdi + 0x20]
0000000142cee10f  448bfa               mov      r15d, edx
0000000142cee112  390e                 cmp      dword ptr [rsi], ecx
0000000142cee114  754a                 jne      0x142cee160
0000000142cee116  8bc1                 mov      eax, ecx
0000000142cee118  4c89642420           mov      qword ptr [rsp + 0x20], r12
0000000142cee11d  d1f8                 sar      eax, 1
0000000142cee11f  4533c9               xor      r9d, r9d
0000000142cee122  03c8                 add      ecx, eax
0000000142cee124  4d8bc4               mov      r8, r12
0000000142cee127  894f24               mov      dword ptr [rdi + 0x24], ecx
0000000142cee12a  ba10000000           mov      edx, 0x10
0000000142cee12f  c1e104               shl      ecx, 4
0000000142cee132  e8a9fdfbff           call     0x142cadee0
0000000142cee137  4c6306               movsxd   r8, dword ptr [rsi]
0000000142cee13a  488bc8               mov      rcx, rax
0000000142cee13d  488b5718             mov      rdx, qword ptr [rdi + 0x18]
0000000142cee141  488bd8               mov      rbx, rax
0000000142cee144  49c1e004             shl      r8, 4
0000000142cee148  e863012100           call     0x142efe2b0
0000000142cee14d  488b4f18             mov      rcx, qword ptr [rdi + 0x18]
0000000142cee151  e8aafdfbff           call     0x142cadf00
0000000142cee156  488d5720             lea      rdx, [rdi + 0x20]
0000000142cee15a  48895f18             mov      qword ptr [rdi + 0x18], rbx
0000000142cee15e  eb03                 jmp      0x142cee163
0000000142cee160  488bd6               mov      rdx, rsi
0000000142cee163  48631e               movsxd   rbx, dword ptr [rsi]
0000000142cee166  418d6f0f             lea      ebp, [r15 + 0xf]
0000000142cee16a  83e5f0               and      ebp, 0xfffffff0
0000000142cee16d  48c1e304             shl      rbx, 4
0000000142cee171  48035f18             add      rbx, qword ptr [rdi + 0x18]
0000000142cee175  896b08               mov      dword ptr [rbx + 8], ebp
0000000142cee178  48634f08             movsxd   rcx, dword ptr [rdi + 8]
0000000142cee17c  8d0429               lea      eax, [rcx + rbp]
0000000142cee17f  3b4714               cmp      eax, dword ptr [rdi + 0x14]
0000000142cee182  7e34                 jle      0x142cee1b8
0000000142cee184  803de6355b0100       cmp      byte ptr [rip + 0x15b35e6], 0
0000000142cee18b  750a                 jne      0x142cee197
0000000142cee18d  c605dd355b0101       mov      byte ptr [rip + 0x15b35dd], 1
0000000142cee194  488bf2               mov      rsi, rdx
0000000142cee197  4533c9               xor      r9d, r9d
0000000142cee19a  4c89642420           mov      qword ptr [rsp + 0x20], r12
0000000142cee19f  4d8bc4               mov      r8, r12
0000000142cee1a2  ba10000000           mov      edx, 0x10
0000000142cee1a7  418bcf               mov      ecx, r15d
0000000142cee1aa  e831fdfbff           call     0x142cadee0
0000000142cee1af  488903               mov      qword ptr [rbx], rax
0000000142cee1b2  c6430c01             mov      byte ptr [rbx + 0xc], 1
0000000142cee1b6  eb13                 jmp      0x142cee1cb
0000000142cee1b8  488bc1               mov      rax, rcx
0000000142cee1bb  488bf2               mov      rsi, rdx
0000000142cee1be  480307               add      rax, qword ptr [rdi]
0000000142cee1c1  488903               mov      qword ptr [rbx], rax
0000000142cee1c4  c6430c00             mov      byte ptr [rbx + 0xc], 0
0000000142cee1c8  016f08               add      dword ptr [rdi + 8], ebp
0000000142cee1cb  016f0c               add      dword ptr [rdi + 0xc], ebp
0000000142cee1ce  8b570c               mov      edx, dword ptr [rdi + 0xc]
0000000142cee1d1  395710               cmp      dword ptr [rdi + 0x10], edx
0000000142cee1d4  488b6c2458           mov      rbp, qword ptr [rsp + 0x58]
0000000142cee1d9  0f4f5710             cmovg    edx, dword ptr [rdi + 0x10]
0000000142cee1dd  ff06                 inc      dword ptr [rsi]
0000000142cee1df  488b742460           mov      rsi, qword ptr [rsp + 0x60]
0000000142cee1e4  895710               mov      dword ptr [rdi + 0x10], edx
0000000142cee1e7  488b03               mov      rax, qword ptr [rbx]
0000000142cee1ea  488b5c2450           mov      rbx, qword ptr [rsp + 0x50]
0000000142cee1ef  488b7c2468           mov      rdi, qword ptr [rsp + 0x68]
0000000142cee1f4  4883c430             add      rsp, 0x30
0000000142cee1f8  415f                 pop      r15
0000000142cee1fa  415e                 pop      r14
0000000142cee1fc  415c                 pop      r12
0000000142cee1fe  c3                   ret      
