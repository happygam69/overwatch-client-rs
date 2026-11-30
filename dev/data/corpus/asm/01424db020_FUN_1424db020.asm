; 0x1424db020..0x1424db1c4 linear .pdata disassembly
00000001424db020  48895c2410           mov      qword ptr [rsp + 0x10], rbx
00000001424db025  48896c2418           mov      qword ptr [rsp + 0x18], rbp
00000001424db02a  56                   push     rsi
00000001424db02b  57                   push     rdi
00000001424db02c  4156                 push     r14
00000001424db02e  4881ec80000000       sub      rsp, 0x80
00000001424db035  488b0504af5e01       mov      rax, qword ptr [rip + 0x15eaf04]
00000001424db03c  4833c4               xor      rax, rsp
00000001424db03f  4889442470           mov      qword ptr [rsp + 0x70], rax
00000001424db044  498bf9               mov      rdi, r9
00000001424db047  498bd8               mov      rbx, r8
00000001424db04a  488bf2               mov      rsi, rdx
00000001424db04d  4c8bf1               mov      r14, rcx
00000001424db050  e88bf3ffff           call     0x1424da3e0
00000001424db055  0fb68424c0000000     movzx    eax, byte ptr [rsp + 0xc0]
00000001424db05d  498d5608             lea      rdx, [r14 + 8]
00000001424db061  498936               mov      qword ptr [r14], rsi
00000001424db064  41b102               mov      r9b, 2
00000001424db067  0f1003               movups   xmm0, xmmword ptr [rbx]
00000001424db06a  41884638             mov      byte ptr [r14 + 0x38], al
00000001424db06e  498d5e40             lea      rbx, [r14 + 0x40]
00000001424db072  488b8424c8000000     mov      rax, qword ptr [rsp + 0xc8]
00000001424db07a  4c8bc7               mov      r8, rdi
00000001424db07d  49894620             mov      qword ptr [r14 + 0x20], rax
00000001424db081  488bce               mov      rcx, rsi
00000001424db084  488b8424d0000000     mov      rax, qword ptr [rsp + 0xd0]
00000001424db08c  49894628             mov      qword ptr [r14 + 0x28], rax
00000001424db090  488b8424d8000000     mov      rax, qword ptr [rsp + 0xd8]
00000001424db098  49894630             mov      qword ptr [r14 + 0x30], rax
00000001424db09c  410f114608           movups   xmmword ptr [r14 + 8], xmm0
00000001424db0a1  49897e18             mov      qword ptr [r14 + 0x18], rdi
00000001424db0a5  48895c2420           mov      qword ptr [rsp + 0x20], rbx
00000001424db0aa  e891e9ffff           call     0x1424d9a40
00000001424db0af  84c0                 test     al, al
00000001424db0b1  0f85e8000000         jne      0x1424db19f
00000001424db0b7  488bcb               mov      rcx, rbx
00000001424db0ba  e8d1750400           call     0x142522690
00000001424db0bf  488bd0               mov      rdx, rax
00000001424db0c2  b9ebffffff           mov      ecx, 0xffffffeb
00000001424db0c7  4883c0ec             add      rax, -0x14
00000001424db0cb  483bc1               cmp      rax, rcx
00000001424db0ce  7622                 jbe      0x1424db0f2
00000001424db0d0  4d8d4608             lea      r8, [r14 + 8]
00000001424db0d4  ba21000000           mov      edx, 0x21
00000001424db0d9  488d4c2448           lea      rcx, [rsp + 0x48]
00000001424db0de  e8cd3ffbff           call     0x14248f0b0
00000001424db0e3  488bcb               mov      rcx, rbx
00000001424db0e6  e8856b0400           call     0x142521c70
00000001424db0eb  b007                 mov      al, 7
00000001424db0ed  e9ad000000           jmp      0x1424db19f
00000001424db0f2  33ff                 xor      edi, edi
00000001424db0f4  41895648             mov      dword ptr [r14 + 0x48], edx
00000001424db0f8  488d0d01f9a900       lea      rcx, [rip + 0xa9f901]
00000001424db0ff  488b05c24c5d01       mov      rax, qword ptr [rip + 0x15d4cc2]
00000001424db106  41b910000000         mov      r9d, 0x10
00000001424db10c  897c2430             mov      dword ptr [rsp + 0x30], edi
00000001424db110  48894c2428           mov      qword ptr [rsp + 0x28], rcx
00000001424db115  488b0db44c5d01       mov      rcx, qword ptr [rip + 0x15d4cb4]
00000001424db11c  40887c2420           mov      byte ptr [rsp + 0x20], dil
00000001424db121  41387e38             cmp      byte ptr [r14 + 0x38], dil
00000001424db125  7435                 je       0x1424db15c
00000001424db127  33d2                 xor      edx, edx
00000001424db129  41b814000000         mov      r8d, 0x14
00000001424db12f  ffd0                 call     rax
00000001424db131  498b4e20             mov      rcx, qword ptr [r14 + 0x20]
00000001424db135  49894650             mov      qword ptr [r14 + 0x50], rax
00000001424db139  488b11               mov      rdx, qword ptr [rcx]
00000001424db13c  c744244414000000     mov      dword ptr [rsp + 0x44], 0x14
00000001424db144  4c8b5208             mov      r10, qword ptr [rdx + 8]
00000001424db148  418b5648             mov      edx, dword ptr [r14 + 0x48]
00000001424db14c  83ea14               sub      edx, 0x14
00000001424db14f  89542440             mov      dword ptr [rsp + 0x40], edx
00000001424db153  488d1556faffff       lea      rdx, [rip - 0x5aa]
00000001424db15a  eb29                 jmp      0x1424db185
00000001424db15c  448bc2               mov      r8d, edx
00000001424db15f  33d2                 xor      edx, edx
00000001424db161  ffd0                 call     rax
00000001424db163  498b4e20             mov      rcx, qword ptr [r14 + 0x20]
00000001424db167  49894650             mov      qword ptr [r14 + 0x50], rax
00000001424db16b  488b11               mov      rdx, qword ptr [rcx]
00000001424db16e  897c2440             mov      dword ptr [rsp + 0x40], edi
00000001424db172  4c8b5208             mov      r10, qword ptr [rdx + 8]
00000001424db176  418b5648             mov      edx, dword ptr [r14 + 0x48]
00000001424db17a  89542444             mov      dword ptr [rsp + 0x44], edx
00000001424db17e  488d159bfbffff       lea      rdx, [rip - 0x465]
00000001424db185  4c89742428           mov      qword ptr [rsp + 0x28], r14
00000001424db18a  4c8d442440           lea      r8, [rsp + 0x40]
00000001424db18f  4889542420           mov      qword ptr [rsp + 0x20], rdx
00000001424db194  4c8bc8               mov      r9, rax
00000001424db197  488bd3               mov      rdx, rbx
00000001424db19a  41ffd2               call     r10
00000001424db19d  32c0                 xor      al, al
00000001424db19f  488b4c2470           mov      rcx, qword ptr [rsp + 0x70]
00000001424db1a4  4833cc               xor      rcx, rsp
00000001424db1a7  e8948b1e00           call     0x1426c3d40
00000001424db1ac  4c8d9c2480000000     lea      r11, [rsp + 0x80]
00000001424db1b4  498b5b28             mov      rbx, qword ptr [r11 + 0x28]
00000001424db1b8  498b6b30             mov      rbp, qword ptr [r11 + 0x30]
00000001424db1bc  498be3               mov      rsp, r11
00000001424db1bf  415e                 pop      r14
00000001424db1c1  5f                   pop      rdi
00000001424db1c2  5e                   pop      rsi
00000001424db1c3  c3                   ret      
