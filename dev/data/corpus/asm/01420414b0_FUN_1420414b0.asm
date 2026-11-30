; 0x1420414b0..0x142041570 linear .pdata disassembly
00000001420414b0  4885c9               test     rcx, rcx
00000001420414b3  0f84b6000000         je       0x14204156f
00000001420414b9  55                   push     rbp
00000001420414ba  4156                 push     r14
00000001420414bc  4883ec28             sub      rsp, 0x28
00000001420414c0  4889742448           mov      qword ptr [rsp + 0x48], rsi
00000001420414c5  8bc2                 mov      eax, edx
00000001420414c7  4c897c2420           mov      qword ptr [rsp + 0x20], r15
00000001420414cc  83e00f               and      eax, 0xf
00000001420414cf  48895c2440           mov      qword ptr [rsp + 0x40], rbx
00000001420414d4  4533ff               xor      r15d, r15d
00000001420414d7  8bf0                 mov      esi, eax
00000001420414d9  450fb6f0             movzx    r14d, r8b
00000001420414dd  8bea                 mov      ebp, edx
00000001420414df  48897c2450           mov      qword ptr [rsp + 0x50], rdi
00000001420414e4  0fb6840e80020000     movzx    eax, byte ptr [rsi + rcx + 0x280]
00000001420414ec  3c08                 cmp      al, 8
00000001420414ee  7247                 jb       0x142041537
00000001420414f0  488db990020000       lea      rdi, [rcx + 0x290]
00000001420414f7  4c393f               cmp      qword ptr [rdi], r15
00000001420414fa  7531                 jne      0x14204152d
00000001420414fc  33d2                 xor      edx, edx
00000001420414fe  b998020000           mov      ecx, 0x298
0000000142041503  e828eab6ff           call     0x141baff30
0000000142041508  488907               mov      qword ptr [rdi], rax
000000014204150b  ba10000000           mov      edx, 0x10
0000000142041510  4c89b890020000       mov      qword ptr [rax + 0x290], r15
0000000142041517  488b1f               mov      rbx, qword ptr [rdi]
000000014204151a  488d8b80020000       lea      rcx, [rbx + 0x280]
0000000142041521  e80a1fbeff           call     0x141c23430
0000000142041526  4c89bb90020000       mov      qword ptr [rbx + 0x290], r15
000000014204152d  488b0f               mov      rcx, qword ptr [rdi]
0000000142041530  4885c9               test     rcx, rcx
0000000142041533  75af                 jne      0x1420414e4
0000000142041535  eb1d                 jmp      0x142041554
0000000142041537  488bd0               mov      rdx, rax
000000014204153a  488d04f0             lea      rax, [rax + rsi*8]
000000014204153e  892c81               mov      dword ptr [rcx + rax*4], ebp
0000000142041541  488d04f2             lea      rax, [rdx + rsi*8]
0000000142041545  4488b40800020000     mov      byte ptr [rax + rcx + 0x200], r14b
000000014204154d  fe840e80020000       inc      byte ptr [rsi + rcx + 0x280]
0000000142041554  488b7c2450           mov      rdi, qword ptr [rsp + 0x50]
0000000142041559  488b5c2440           mov      rbx, qword ptr [rsp + 0x40]
000000014204155e  488b742448           mov      rsi, qword ptr [rsp + 0x48]
0000000142041563  4c8b7c2420           mov      r15, qword ptr [rsp + 0x20]
0000000142041568  4883c428             add      rsp, 0x28
000000014204156c  415e                 pop      r14
000000014204156e  5d                   pop      rbp
000000014204156f  c3                   ret      
