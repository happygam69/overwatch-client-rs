; 0x142040460..0x14204053a linear .pdata disassembly
0000000142040460  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142040465  48896c2410           mov      qword ptr [rsp + 0x10], rbp
000000014204046a  4889742418           mov      qword ptr [rsp + 0x18], rsi
000000014204046f  48897c2420           mov      qword ptr [rsp + 0x20], rdi
0000000142040474  4156                 push     r14
0000000142040476  4883ec20             sub      rsp, 0x20
000000014204047a  488bd9               mov      rbx, rcx
000000014204047d  48be3c5c868c8656be4b movabs   rsi, 0x4bbe56868c865c3c
0000000142040487  488b89a8060000       mov      rcx, qword ptr [rcx + 0x6a8]
000000014204048e  48bd8e000c5cd2fc064d movabs   rbp, 0x4d06fcd25c0c008e
0000000142040498  482bce               sub      rcx, rsi
000000014204049b  49be6a3e573863a13a6c movabs   r14, 0x6c3aa16338573e6a
00000001420404a5  4833cd               xor      rcx, rbp
00000001420404a8  488bfa               mov      rdi, rdx
00000001420404ab  4903ce               add      rcx, r14
00000001420404ae  746f                 je       0x14204051f
00000001420404b0  48833900             cmp      qword ptr [rcx], 0
00000001420404b4  7469                 je       0x14204051f
00000001420404b6  b101                 mov      cl, 1
00000001420404b8  e8b3c950fe           call     0x14054ce70
00000001420404bd  48895820             mov      qword ptr [rax + 0x20], rbx
00000001420404c1  488b8b58070000       mov      rcx, qword ptr [rbx + 0x758]
00000001420404c8  4883c124             add      rcx, 0x24
00000001420404cc  e85f3eaeff           call     0x141b24330
00000001420404d1  488b8ba8060000       mov      rcx, qword ptr [rbx + 0x6a8]
00000001420404d8  41b001               mov      r8b, 1
00000001420404db  4c8b4f28             mov      r9, qword ptr [rdi + 0x28]
00000001420404df  482bce               sub      rcx, rsi
00000001420404e2  4833cd               xor      rcx, rbp
00000001420404e5  488bd3               mov      rdx, rbx
00000001420404e8  4a8b0c31             mov      rcx, qword ptr [rcx + r14]
00000001420404ec  e8bfe00e00           call     0x14212e5b0
00000001420404f1  488b8b58070000       mov      rcx, qword ptr [rbx + 0x758]
00000001420404f8  33c0                 xor      eax, eax
00000001420404fa  874124               xchg     dword ptr [rcx + 0x24], eax
00000001420404fd  807f4800             cmp      byte ptr [rdi + 0x48], 0
0000000142040501  750d                 jne      0x142040510
0000000142040503  4533c0               xor      r8d, r8d
0000000142040506  b201                 mov      dl, 1
0000000142040508  488bcb               mov      rcx, rbx
000000014204050b  e8f0fbffff           call     0x142040100
0000000142040510  b101                 mov      cl, 1
0000000142040512  e859c950fe           call     0x14054ce70
0000000142040517  48c7402000000000     mov      qword ptr [rax + 0x20], 0
000000014204051f  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000142040524  488b6c2438           mov      rbp, qword ptr [rsp + 0x38]
0000000142040529  488b742440           mov      rsi, qword ptr [rsp + 0x40]
000000014204052e  488b7c2448           mov      rdi, qword ptr [rsp + 0x48]
0000000142040533  4883c420             add      rsp, 0x20
0000000142040537  415e                 pop      r14
0000000142040539  c3                   ret      
