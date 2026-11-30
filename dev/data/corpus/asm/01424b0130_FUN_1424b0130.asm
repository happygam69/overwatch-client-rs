; 0x1424b0130..0x1424b02da linear .pdata disassembly
00000001424b0130  4053                 push     rbx
00000001424b0132  55                   push     rbp
00000001424b0133  56                   push     rsi
00000001424b0134  57                   push     rdi
00000001424b0135  4154                 push     r12
00000001424b0137  4155                 push     r13
00000001424b0139  4156                 push     r14
00000001424b013b  4157                 push     r15
00000001424b013d  4881ec68080000       sub      rsp, 0x868
00000001424b0144  488b05f55d6101       mov      rax, qword ptr [rip + 0x1615df5]
00000001424b014b  4833c4               xor      rax, rsp
00000001424b014e  4889842450080000     mov      qword ptr [rsp + 0x850], rax
00000001424b0156  498bd9               mov      rbx, r9
00000001424b0159  458be0               mov      r12d, r8d
00000001424b015c  448b8c24d8080000     mov      r9d, dword ptr [rsp + 0x8d8]
00000001424b0164  488bea               mov      rbp, rdx
00000001424b0167  488bf1               mov      rsi, rcx
00000001424b016a  488d542450           lea      rdx, [rsp + 0x50]
00000001424b016f  4883c128             add      rcx, 0x28
00000001424b0173  41b800080000         mov      r8d, 0x800
00000001424b0179  e832b30000           call     0x1424bb4b0
00000001424b017e  4c8bc3               mov      r8, rbx
00000001424b0181  488d4c2420           lea      rcx, [rsp + 0x20]
00000001424b0186  ba27000000           mov      edx, 0x27
00000001424b018b  e840effdff           call     0x14248f0d0
00000001424b0190  0fb68c24d0080000     movzx    ecx, byte ptr [rsp + 0x8d0]
00000001424b0198  488d3d61a8ac00       lea      rdi, [rip + 0xaca861]
00000001424b019f  8bd1                 mov      edx, ecx
00000001424b01a1  83ea01               sub      edx, 1
00000001424b01a4  7408                 je       0x1424b01ae
00000001424b01a6  4c8bff               mov      r15, rdi
00000001424b01a9  83fa02               cmp      edx, 2
00000001424b01ac  7507                 jne      0x1424b01b5
00000001424b01ae  4c8d3d1317fc00       lea      r15, [rip + 0xfc1713]
00000001424b01b5  85c9                 test     ecx, ecx
00000001424b01b7  7426                 je       0x1424b01df
00000001424b01b9  83e901               sub      ecx, 1
00000001424b01bc  7421                 je       0x1424b01df
00000001424b01be  83e901               sub      ecx, 1
00000001424b01c1  7413                 je       0x1424b01d6
00000001424b01c3  83e901               sub      ecx, 1
00000001424b01c6  740e                 je       0x1424b01d6
00000001424b01c8  83f901               cmp      ecx, 1
00000001424b01cb  7519                 jne      0x1424b01e6
00000001424b01cd  488d3dec16fc00       lea      rdi, [rip + 0xfc16ec]
00000001424b01d4  eb10                 jmp      0x1424b01e6
00000001424b01d6  488d3ddb16fc00       lea      rdi, [rip + 0xfc16db]
00000001424b01dd  eb07                 jmp      0x1424b01e6
00000001424b01df  488d3dca16fc00       lea      rdi, [rip + 0xfc16ca]
00000001424b01e6  f686a801000001       test     byte ptr [rsi + 0x1a8], 1
00000001424b01ed  4c8db6b0010000       lea      r14, [rsi + 0x1b0]
00000001424b01f4  7503                 jne      0x1424b01f9
00000001424b01f6  4d8b36               mov      r14, qword ptr [r14]
00000001424b01f9  4c8d442450           lea      r8, [rsp + 0x50]
00000001424b01fe  498bd4               mov      rdx, r12
00000001424b0201  488bcd               mov      rcx, rbp
00000001424b0204  498bdc               mov      rbx, r12
00000001424b0207  e864ab1e00           call     0x14269ad70
00000001424b020c  483bc3               cmp      rax, rbx
00000001424b020f  4d8bc6               mov      r8, r14
00000001424b0212  4c8be0               mov      r12, rax
00000001424b0215  488d3428             lea      rsi, [rax + rbp]
00000001424b0219  480f43f5             cmovae   rsi, rbp
00000001424b021d  4533ed               xor      r13d, r13d
00000001424b0220  488beb               mov      rbp, rbx
00000001424b0223  488bce               mov      rcx, rsi
00000001424b0226  482be8               sub      rbp, rax
00000001424b0229  483bc3               cmp      rax, rbx
00000001424b022c  490f43ed             cmovae   rbp, r13
00000001424b0230  488bd5               mov      rdx, rbp
00000001424b0233  e838ab1e00           call     0x14269ad70
00000001424b0238  4c8bf0               mov      r14, rax
00000001424b023b  483bc5               cmp      rax, rbp
00000001424b023e  7303                 jae      0x1424b0243
00000001424b0240  4803f0               add      rsi, rax
00000001424b0243  488bdd               mov      rbx, rbp
00000001424b0246  4c8bc7               mov      r8, rdi
00000001424b0249  492bde               sub      rbx, r14
00000001424b024c  488bce               mov      rcx, rsi
00000001424b024f  4c3bf5               cmp      r14, rbp
00000001424b0252  490f43dd             cmovae   rbx, r13
00000001424b0256  488bd3               mov      rdx, rbx
00000001424b0259  e812ab1e00           call     0x14269ad70
00000001424b025e  483bc3               cmp      rax, rbx
00000001424b0261  4c8d442420           lea      r8, [rsp + 0x20]
00000001424b0266  488be8               mov      rbp, rax
00000001424b0269  488d3c06             lea      rdi, [rsi + rax]
00000001424b026d  480f43fe             cmovae   rdi, rsi
00000001424b0271  488bf3               mov      rsi, rbx
00000001424b0274  482bf0               sub      rsi, rax
00000001424b0277  488bcf               mov      rcx, rdi
00000001424b027a  483bc3               cmp      rax, rbx
00000001424b027d  490f43f5             cmovae   rsi, r13
00000001424b0281  488bd6               mov      rdx, rsi
00000001424b0284  e8e7aa1e00           call     0x14269ad70
00000001424b0289  488bd8               mov      rbx, rax
00000001424b028c  483bc6               cmp      rax, rsi
00000001424b028f  7303                 jae      0x1424b0294
00000001424b0291  4803f8               add      rdi, rax
00000001424b0294  488bd6               mov      rdx, rsi
00000001424b0297  4d8bc7               mov      r8, r15
00000001424b029a  482bd3               sub      rdx, rbx
00000001424b029d  488bcf               mov      rcx, rdi
00000001424b02a0  483bde               cmp      rbx, rsi
00000001424b02a3  490f43d5             cmovae   rdx, r13
00000001424b02a7  e8c4aa1e00           call     0x14269ad70
00000001424b02ac  03c3                 add      eax, ebx
00000001424b02ae  4103c4               add      eax, r12d
00000001424b02b1  4103c6               add      eax, r14d
00000001424b02b4  03c5                 add      eax, ebp
00000001424b02b6  488b8c2450080000     mov      rcx, qword ptr [rsp + 0x850]
00000001424b02be  4833cc               xor      rcx, rsp
00000001424b02c1  e87a3a2100           call     0x1426c3d40
00000001424b02c6  4881c468080000       add      rsp, 0x868
00000001424b02cd  415f                 pop      r15
00000001424b02cf  415e                 pop      r14
00000001424b02d1  415d                 pop      r13
00000001424b02d3  415c                 pop      r12
00000001424b02d5  5f                   pop      rdi
00000001424b02d6  5e                   pop      rsi
00000001424b02d7  5d                   pop      rbp
00000001424b02d8  5b                   pop      rbx
00000001424b02d9  c3                   ret      
