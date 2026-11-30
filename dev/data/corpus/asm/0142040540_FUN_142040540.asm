; 0x142040540..0x1420406d9 linear .pdata disassembly
0000000142040540  4053                 push     rbx
0000000142040542  56                   push     rsi
0000000142040543  57                   push     rdi
0000000142040544  4883ec20             sub      rsp, 0x20
0000000142040548  8b81b8040000         mov      eax, dword ptr [rcx + 0x4b8]
000000014204054e  33ff                 xor      edi, edi
0000000142040550  488bf1               mov      rsi, rcx
0000000142040553  bbffffffff           mov      ebx, 0xffffffff
0000000142040558  83f801               cmp      eax, 1
000000014204055b  7e54                 jle      0x1420405b1
000000014204055d  488bca               mov      rcx, rdx
0000000142040560  e8eb930b00           call     0x1420f9950
0000000142040565  448bc7               mov      r8d, edi
0000000142040568  4c8b5018             mov      r10, qword ptr [rax + 0x18]
000000014204056c  486386b8040000       movsxd   rax, dword ptr [rsi + 0x4b8]
0000000142040573  85c0                 test     eax, eax
0000000142040575  0f8e56010000         jle      0x1420406d1
000000014204057b  488b96b0040000       mov      rdx, qword ptr [rsi + 0x4b0]
0000000142040582  4c8bd8               mov      r11, rax
0000000142040585  448bcf               mov      r9d, edi
0000000142040588  488b0a               mov      rcx, qword ptr [rdx]
000000014204058b  493bca               cmp      rcx, r10
000000014204058e  741c                 je       0x1420405ac
0000000142040590  4885c9               test     rcx, rcx
0000000142040593  418bc0               mov      eax, r8d
0000000142040596  0f45c3               cmovne   eax, ebx
0000000142040599  41ffc0               inc      r8d
000000014204059c  49ffc1               inc      r9
000000014204059f  4883c210             add      rdx, 0x10
00000001420405a3  8bd8                 mov      ebx, eax
00000001420405a5  4d3bcb               cmp      r9, r11
00000001420405a8  7cde                 jl       0x142040588
00000001420405aa  eb0d                 jmp      0x1420405b9
00000001420405ac  418bd8               mov      ebx, r8d
00000001420405af  eb08                 jmp      0x1420405b9
00000001420405b1  f7d8                 neg      eax
00000001420405b3  1bdb                 sbb      ebx, ebx
00000001420405b5  f7db                 neg      ebx
00000001420405b7  ffcb                 dec      ebx
00000001420405b9  83fbff               cmp      ebx, -1
00000001420405bc  0f840f010000         je       0x1420406d1
00000001420405c2  4c8b86a8060000       mov      r8, qword ptr [rsi + 0x6a8]
00000001420405c9  488b86b0040000       mov      rax, qword ptr [rsi + 0x4b0]
00000001420405d0  48896c2440           mov      qword ptr [rsp + 0x40], rbp
00000001420405d5  48bd3c5c868c8656be4b movabs   rbp, 0x4bbe56868c865c3c
00000001420405df  4c89742448           mov      qword ptr [rsp + 0x48], r14
00000001420405e4  4c2bc5               sub      r8, rbp
00000001420405e7  4863cb               movsxd   rcx, ebx
00000001420405ea  49be8e000c5cd2fc064d movabs   r14, 0x4d06fcd25c0c008e
00000001420405f4  4803c9               add      rcx, rcx
00000001420405f7  4c897c2450           mov      qword ptr [rsp + 0x50], r15
00000001420405fc  4d33c6               xor      r8, r14
00000001420405ff  49bf5a41573863a13a6c movabs   r15, 0x6c3aa1633857415a
0000000142040609  4f8d0c38             lea      r9, [r8 + r15]
000000014204060d  488b5cc808           mov      rbx, qword ptr [rax + rcx*8 + 8]
0000000142040612  498b09               mov      rcx, qword ptr [r9]
0000000142040615  4883f9ff             cmp      rcx, -1
0000000142040619  7418                 je       0x142040633
000000014204061b  488bd1               mov      rdx, rcx
000000014204061e  4883e2c0             and      rdx, 0xffffffffffffffc0
0000000142040622  740f                 je       0x142040633
0000000142040624  8bc1                 mov      eax, ecx
0000000142040626  334208               xor      eax, dword ptr [rdx + 8]
0000000142040629  a83f                 test     al, 0x3f
000000014204062b  7506                 jne      0x142040633
000000014204062d  488b4210             mov      rax, qword ptr [rdx + 0x10]
0000000142040631  eb03                 jmp      0x142040636
0000000142040633  488bc7               mov      rax, rdi
0000000142040636  483bc3               cmp      rax, rbx
0000000142040639  0f8483000000         je       0x1420406c2
000000014204063f  48b85241573863a13a6c movabs   rax, 0x6c3aa16338574152
0000000142040649  498b0400             mov      rax, qword ptr [r8 + rax]
000000014204064d  4883f8ff             cmp      rax, -1
0000000142040651  7414                 je       0x142040667
0000000142040653  488bd0               mov      rdx, rax
0000000142040656  4883e2c0             and      rdx, 0xffffffffffffffc0
000000014204065a  740b                 je       0x142040667
000000014204065c  334208               xor      eax, dword ptr [rdx + 8]
000000014204065f  a83f                 test     al, 0x3f
0000000142040661  7504                 jne      0x142040667
0000000142040663  488b7a10             mov      rdi, qword ptr [rdx + 0x10]
0000000142040667  483bfb               cmp      rdi, rbx
000000014204066a  7456                 je       0x1420406c2
000000014204066c  4883f9ff             cmp      rcx, -1
0000000142040670  7435                 je       0x1420406a7
0000000142040672  488bd1               mov      rdx, rcx
0000000142040675  4883e2c0             and      rdx, 0xffffffffffffffc0
0000000142040679  7417                 je       0x142040692
000000014204067b  334a08               xor      ecx, dword ptr [rdx + 8]
000000014204067e  f6c13f               test     cl, 0x3f
0000000142040681  750f                 jne      0x142040692
0000000142040683  4d8bc1               mov      r8, r9
0000000142040686  488d0da37a1702       lea      rcx, [rip + 0x2177aa3]
000000014204068d  e8be69f9ff           call     0x141fd7050
0000000142040692  488b86a8060000       mov      rax, qword ptr [rsi + 0x6a8]
0000000142040699  482bc5               sub      rax, rbp
000000014204069c  4933c6               xor      rax, r14
000000014204069f  4ac70438ffffffff     mov      qword ptr [rax + r15], 0xffffffffffffffff
00000001420406a7  488b8ea8060000       mov      rcx, qword ptr [rsi + 0x6a8]
00000001420406ae  4533c0               xor      r8d, r8d
00000001420406b1  482bcd               sub      rcx, rbp
00000001420406b4  488bd3               mov      rdx, rbx
00000001420406b7  4933ce               xor      rcx, r14
00000001420406ba  4903cf               add      rcx, r15
00000001420406bd  e88e32f9ff           call     0x141fd3950
00000001420406c2  4c8b742448           mov      r14, qword ptr [rsp + 0x48]
00000001420406c7  488b6c2440           mov      rbp, qword ptr [rsp + 0x40]
00000001420406cc  4c8b7c2450           mov      r15, qword ptr [rsp + 0x50]
00000001420406d1  4883c420             add      rsp, 0x20
00000001420406d5  5f                   pop      rdi
00000001420406d6  5e                   pop      rsi
00000001420406d7  5b                   pop      rbx
00000001420406d8  c3                   ret      
