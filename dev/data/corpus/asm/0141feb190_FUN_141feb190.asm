; 0x141feb190..0x141feb346 linear .pdata disassembly
0000000141feb190  48895c2410           mov      qword ptr [rsp + 0x10], rbx
0000000141feb195  4889742418           mov      qword ptr [rsp + 0x18], rsi
0000000141feb19a  57                   push     rdi
0000000141feb19b  4156                 push     r14
0000000141feb19d  4157                 push     r15
0000000141feb19f  4883ec30             sub      rsp, 0x30
0000000141feb1a3  4963f0               movsxd   rsi, r8d
0000000141feb1a6  4c8bf2               mov      r14, rdx
0000000141feb1a9  8bce                 mov      ecx, esi
0000000141feb1ab  ba10000000           mov      edx, 0x10
0000000141feb1b0  4d8bf9               mov      r15, r9
0000000141feb1b3  e8284fbcff           call     0x141bb00e0
0000000141feb1b8  488bf8               mov      rdi, rax
0000000141feb1bb  4885c0               test     rax, rax
0000000141feb1be  7567                 jne      0x141feb227
0000000141feb1c0  3805153ca901         cmp      byte ptr [rip + 0x1a93c15], al
0000000141feb1c6  7447                 je       0x141feb20f
0000000141feb1c8  33db                 xor      ebx, ebx
0000000141feb1ca  f705043ca901ffffff00 test     dword ptr [rip + 0x1a93c04], 0xffffff
0000000141feb1d4  7632                 jbe      0x141feb208
0000000141feb1d6  488d15234e01fe       lea      rdx, [rip - 0x1feb1dd]
0000000141feb1dd  0f1f00               nop      dword ptr [rax]
0000000141feb1e0  8bc3                 mov      eax, ebx
0000000141feb1e2  ffc3                 inc      ebx
0000000141feb1e4  488d88dceda703       lea      rcx, [rax + 0x3a7eddc]
0000000141feb1eb  83e007               and      eax, 7
0000000141feb1ee  0fb68410d0eda703     movzx    eax, byte ptr [rax + rdx + 0x3a7edd0]
0000000141feb1f6  300411               xor      byte ptr [rcx + rdx], al
0000000141feb1f9  8b05d93ba901         mov      eax, dword ptr [rip + 0x1a93bd9]
0000000141feb1ff  25ffffff00           and      eax, 0xffffff
0000000141feb204  3bd8                 cmp      ebx, eax
0000000141feb206  72d8                 jb       0x141feb1e0
0000000141feb208  c605cc3ba90100       mov      byte ptr [rip + 0x1a93bcc], 0
0000000141feb20f  4d8bc7               mov      r8, r15
0000000141feb212  488d0dc33ba901       lea      rcx, [rip + 0x1a93bc3]
0000000141feb219  8bd6                 mov      edx, esi
0000000141feb21b  e8507cffff           call     0x141fe2e70
0000000141feb220  33c0                 xor      eax, eax
0000000141feb222  e90b010000           jmp      0x141feb332
0000000141feb227  498b06               mov      rax, qword ptr [r14]
0000000141feb22a  4c8d4c2420           lea      r9, [rsp + 0x20]
0000000141feb22f  33db                 xor      ebx, ebx
0000000141feb231  48896c2450           mov      qword ptr [rsp + 0x50], rbp
0000000141feb236  4c8bc6               mov      r8, rsi
0000000141feb239  48895c2420           mov      qword ptr [rsp + 0x20], rbx
0000000141feb23e  488bd7               mov      rdx, rdi
0000000141feb241  498bce               mov      rcx, r14
0000000141feb244  ff5048               call     qword ptr [rax + 0x48]
0000000141feb247  448bf0               mov      r14d, eax
0000000141feb24a  85c0                 test     eax, eax
0000000141feb24c  7965                 jns      0x141feb2b3
0000000141feb24e  488bcf               mov      rcx, rdi
0000000141feb251  e83a4dbcff           call     0x141baff90
0000000141feb256  381dd73ba901         cmp      byte ptr [rip + 0x1a93bd7], bl
0000000141feb25c  7442                 je       0x141feb2a0
0000000141feb25e  f705c83ba901ffffff00 test     dword ptr [rip + 0x1a93bc8], 0xffffff
0000000141feb268  762f                 jbe      0x141feb299
0000000141feb26a  488d158f4d01fe       lea      rdx, [rip - 0x1feb271]
0000000141feb271  8bc3                 mov      eax, ebx
0000000141feb273  ffc3                 inc      ebx
0000000141feb275  488d8834eea703       lea      rcx, [rax + 0x3a7ee34]
0000000141feb27c  83e007               and      eax, 7
0000000141feb27f  0fb6841028eea703     movzx    eax, byte ptr [rax + rdx + 0x3a7ee28]
0000000141feb287  300411               xor      byte ptr [rcx + rdx], al
0000000141feb28a  8b05a03ba901         mov      eax, dword ptr [rip + 0x1a93ba0]
0000000141feb290  25ffffff00           and      eax, 0xffffff
0000000141feb295  3bd8                 cmp      ebx, eax
0000000141feb297  72d8                 jb       0x141feb271
0000000141feb299  c605933ba90100       mov      byte ptr [rip + 0x1a93b93], 0
0000000141feb2a0  418bd6               mov      edx, r14d
0000000141feb2a3  488d0d8a3ba901       lea      rcx, [rip + 0x1a93b8a]
0000000141feb2aa  e8c17bffff           call     0x141fe2e70
0000000141feb2af  33c0                 xor      eax, eax
0000000141feb2b1  eb7a                 jmp      0x141feb32d
0000000141feb2b3  4839742420           cmp      qword ptr [rsp + 0x20], rsi
0000000141feb2b8  7d70                 jge      0x141feb32a
0000000141feb2ba  488bcf               mov      rcx, rdi
0000000141feb2bd  e8ce4cbcff           call     0x141baff90
0000000141feb2c2  381db33ba901         cmp      byte ptr [rip + 0x1a93bb3], bl
0000000141feb2c8  7445                 je       0x141feb30f
0000000141feb2ca  f705a43ba901ffffff00 test     dword ptr [rip + 0x1a93ba4], 0xffffff
0000000141feb2d4  7632                 jbe      0x141feb308
0000000141feb2d6  488d15234d01fe       lea      rdx, [rip - 0x1feb2dd]
0000000141feb2dd  0f1f00               nop      dword ptr [rax]
0000000141feb2e0  8bc3                 mov      eax, ebx
0000000141feb2e2  ffc3                 inc      ebx
0000000141feb2e4  488d887ceea703       lea      rcx, [rax + 0x3a7ee7c]
0000000141feb2eb  83e007               and      eax, 7
0000000141feb2ee  0fb6841070eea703     movzx    eax, byte ptr [rax + rdx + 0x3a7ee70]
0000000141feb2f6  300411               xor      byte ptr [rcx + rdx], al
0000000141feb2f9  8b05793ba901         mov      eax, dword ptr [rip + 0x1a93b79]
0000000141feb2ff  25ffffff00           and      eax, 0xffffff
0000000141feb304  3bd8                 cmp      ebx, eax
0000000141feb306  72d8                 jb       0x141feb2e0
0000000141feb308  c6056c3ba90100       mov      byte ptr [rip + 0x1a93b6c], 0
0000000141feb30f  448b4c2420           mov      r9d, dword ptr [rsp + 0x20]
0000000141feb314  488d0d613ba901       lea      rcx, [rip + 0x1a93b61]
0000000141feb31b  448bc6               mov      r8d, esi
0000000141feb31e  498bd7               mov      rdx, r15
0000000141feb321  e84a7bffff           call     0x141fe2e70
0000000141feb326  33c0                 xor      eax, eax
0000000141feb328  eb03                 jmp      0x141feb32d
0000000141feb32a  488bc7               mov      rax, rdi
0000000141feb32d  488b6c2450           mov      rbp, qword ptr [rsp + 0x50]
0000000141feb332  488b5c2458           mov      rbx, qword ptr [rsp + 0x58]
0000000141feb337  488b742460           mov      rsi, qword ptr [rsp + 0x60]
0000000141feb33c  4883c430             add      rsp, 0x30
0000000141feb340  415f                 pop      r15
0000000141feb342  415e                 pop      r14
0000000141feb344  5f                   pop      rdi
0000000141feb345  c3                   ret      
