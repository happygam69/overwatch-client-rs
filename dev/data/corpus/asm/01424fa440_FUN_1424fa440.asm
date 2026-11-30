; 0x1424fa440..0x1424fa537 linear .pdata disassembly
00000001424fa440  48895c2410           mov      qword ptr [rsp + 0x10], rbx
00000001424fa445  48896c2418           mov      qword ptr [rsp + 0x18], rbp
00000001424fa44a  4889742420           mov      qword ptr [rsp + 0x20], rsi
00000001424fa44f  57                   push     rdi
00000001424fa450  4157                 push     r15
00000001424fa452  4c8b7c2438           mov      r15, qword ptr [rsp + 0x38]
00000001424fa457  4533d2               xor      r10d, r10d
00000001424fa45a  418bfa               mov      edi, r10d
00000001424fa45d  488bea               mov      rbp, rdx
00000001424fa460  488bd9               mov      rbx, rcx
00000001424fa463  458bda               mov      r11d, r10d
00000001424fa466  41883f               mov      byte ptr [r15], dil
00000001424fa469  8b7108               mov      esi, dword ptr [rcx + 8]
00000001424fa46c  85f6                 test     esi, esi
00000001424fa46e  0f84ad000000         je       0x1424fa521
00000001424fa474  488b542440           mov      rdx, qword ptr [rsp + 0x40]
00000001424fa479  4c89742418           mov      qword ptr [rsp + 0x18], r14
00000001424fa47e  4c8b7128             mov      r14, qword ptr [rcx + 0x28]
00000001424fa482  0f1f4000             nop      dword ptr [rax]
00000001424fa486  66660f1f840000000000 nop      word ptr [rax + rax]
00000001424fa490  418bc3               mov      eax, r11d
00000001424fa493  486bc070             imul     rax, rax, 0x70
00000001424fa497  4903c6               add      rax, r14
00000001424fa49a  80782d00             cmp      byte ptr [rax + 0x2d], 0
00000001424fa49e  7518                 jne      0x1424fa4b8
00000001424fa4a0  48396808             cmp      qword ptr [rax + 8], rbp
00000001424fa4a4  7512                 jne      0x1424fa4b8
00000001424fa4a6  4c394010             cmp      qword ptr [rax + 0x10], r8
00000001424fa4aa  750c                 jne      0x1424fa4b8
00000001424fa4ac  44394828             cmp      dword ptr [rax + 0x28], r9d
00000001424fa4b0  7333                 jae      0x1424fa4e5
00000001424fa4b2  80782e00             cmp      byte ptr [rax + 0x2e], 0
00000001424fa4b6  752d                 jne      0x1424fa4e5
00000001424fa4b8  80782e00             cmp      byte ptr [rax + 0x2e], 0
00000001424fa4bc  751d                 jne      0x1424fa4db
00000001424fa4be  483bc2               cmp      rax, rdx
00000001424fa4c1  7418                 je       0x1424fa4db
00000001424fa4c3  488b4b20             mov      rcx, qword ptr [rbx + 0x20]
00000001424fa4c7  482b4820             sub      rcx, qword ptr [rax + 0x20]
00000001424fa4cb  483bcf               cmp      rcx, rdi
00000001424fa4ce  7705                 ja       0x1424fa4d5
00000001424fa4d0  4d85d2               test     r10, r10
00000001424fa4d3  7506                 jne      0x1424fa4db
00000001424fa4d5  488bf9               mov      rdi, rcx
00000001424fa4d8  4c8bd0               mov      r10, rax
00000001424fa4db  41ffc3               inc      r11d
00000001424fa4de  443bde               cmp      r11d, esi
00000001424fa4e1  72ad                 jb       0x1424fa490
00000001424fa4e3  eb0d                 jmp      0x1424fa4f2
00000001424fa4e5  80782e00             cmp      byte ptr [rax + 0x2e], 0
00000001424fa4e9  4c8bd0               mov      r10, rax
00000001424fa4ec  0f94c1               sete     cl
00000001424fa4ef  41880f               mov      byte ptr [r15], cl
00000001424fa4f2  4c8b742418           mov      r14, qword ptr [rsp + 0x18]
00000001424fa4f7  498bc2               mov      rax, r10
00000001424fa4fa  4d85d2               test     r10, r10
00000001424fa4fd  7425                 je       0x1424fa524
00000001424fa4ff  488b4b20             mov      rcx, qword ptr [rbx + 0x20]
00000001424fa503  48ffc1               inc      rcx
00000001424fa506  48894b20             mov      qword ptr [rbx + 0x20], rcx
00000001424fa50a  49894a20             mov      qword ptr [r10 + 0x20], rcx
00000001424fa50e  488b5c2420           mov      rbx, qword ptr [rsp + 0x20]
00000001424fa513  488b6c2428           mov      rbp, qword ptr [rsp + 0x28]
00000001424fa518  488b742430           mov      rsi, qword ptr [rsp + 0x30]
00000001424fa51d  415f                 pop      r15
00000001424fa51f  5f                   pop      rdi
00000001424fa520  c3                   ret      
00000001424fa521  498bc2               mov      rax, r10
00000001424fa524  488b5c2420           mov      rbx, qword ptr [rsp + 0x20]
00000001424fa529  488b6c2428           mov      rbp, qword ptr [rsp + 0x28]
00000001424fa52e  488b742430           mov      rsi, qword ptr [rsp + 0x30]
00000001424fa533  415f                 pop      r15
00000001424fa535  5f                   pop      rdi
00000001424fa536  c3                   ret      
