; 0x14203fed0..0x1420400f3 linear .pdata disassembly
000000014203fed0  48895c2418           mov      qword ptr [rsp + 0x18], rbx
000000014203fed5  48896c2420           mov      qword ptr [rsp + 0x20], rbp
000000014203feda  56                   push     rsi
000000014203fedb  4883ec20             sub      rsp, 0x20
000000014203fedf  488bd9               mov      rbx, rcx
000000014203fee2  488bf2               mov      rsi, rdx
000000014203fee5  b101                 mov      cl, 1
000000014203fee7  e884cf50fe           call     0x14054ce70
000000014203feec  48b93c5c868c8656be4b movabs   rcx, 0x4bbe56868c865c3c
000000014203fef6  33ed                 xor      ebp, ebp
000000014203fef8  48895820             mov      qword ptr [rax + 0x20], rbx
000000014203fefc  488b83a8060000       mov      rax, qword ptr [rbx + 0x6a8]
000000014203ff03  482bc1               sub      rax, rcx
000000014203ff06  48b98e000c5cd2fc064d movabs   rcx, 0x4d06fcd25c0c008e
000000014203ff10  4833c1               xor      rax, rcx
000000014203ff13  48b96a3e573863a13a6c movabs   rcx, 0x6c3aa16338573e6a
000000014203ff1d  4803c8               add      rcx, rax
000000014203ff20  0f84b2010000         je       0x1420400d8
000000014203ff26  488b09               mov      rcx, qword ptr [rcx]
000000014203ff29  48897c2438           mov      qword ptr [rsp + 0x38], rdi
000000014203ff2e  4885c9               test     rcx, rcx
000000014203ff31  740c                 je       0x14203ff3f
000000014203ff33  488d93c0040000       lea      rdx, [rbx + 0x4c0]
000000014203ff3a  e851db0e00           call     0x14212da90
000000014203ff3f  8bbbc0040000         mov      edi, dword ptr [rbx + 0x4c0]
000000014203ff45  90                   nop      
000000014203ff46  3bbbc4050000         cmp      edi, dword ptr [rbx + 0x5c4]
000000014203ff4c  7e40                 jle      0x14203ff8e
000000014203ff4e  488b8bb8050000       mov      rcx, qword ptr [rbx + 0x5b8]
000000014203ff55  4885c9               test     rcx, rcx
000000014203ff58  740c                 je       0x14203ff66
000000014203ff5a  e83100b7ff           call     0x141baff90
000000014203ff5f  4889abb8050000       mov      qword ptr [rbx + 0x5b8], rbp
000000014203ff66  8d87ff000000         lea      eax, [rdi + 0xff]
000000014203ff6c  ba10000000           mov      edx, 0x10
000000014203ff71  2500ffffff           and      eax, 0xffffff00
000000014203ff76  8983c4050000         mov      dword ptr [rbx + 0x5c4], eax
000000014203ff7c  8d0c40               lea      ecx, [rax + rax*2]
000000014203ff7f  c1e104               shl      ecx, 4
000000014203ff82  e85901b7ff           call     0x141bb00e0
000000014203ff87  488983b8050000       mov      qword ptr [rbx + 0x5b8], rax
000000014203ff8e  488b8380050000       mov      rax, qword ptr [rbx + 0x580]
000000014203ff95  89abc0050000         mov      dword ptr [rbx + 0x5c0], ebp
000000014203ff9b  488b5640             mov      rdx, qword ptr [rsi + 0x40]
000000014203ff9f  488b4a30             mov      rcx, qword ptr [rdx + 0x30]
000000014203ffa3  48894230             mov      qword ptr [rdx + 0x30], rax
000000014203ffa7  48898b80050000       mov      qword ptr [rbx + 0x580], rcx
000000014203ffae  488b4640             mov      rax, qword ptr [rsi + 0x40]
000000014203ffb2  8b4838               mov      ecx, dword ptr [rax + 0x38]
000000014203ffb5  898b90050000         mov      dword ptr [rbx + 0x590], ecx
000000014203ffbb  488b4640             mov      rax, qword ptr [rsi + 0x40]
000000014203ffbf  896838               mov      dword ptr [rax + 0x38], ebp
000000014203ffc2  488b4640             mov      rax, qword ptr [rsi + 0x40]
000000014203ffc6  ff403c               inc      dword ptr [rax + 0x3c]
000000014203ffc9  4038ab15070000       cmp      byte ptr [rbx + 0x715], bpl
000000014203ffd0  7407                 je       0x14203ffd9
000000014203ffd2  f0ff8318070000       lock inc dword ptr [rbx + 0x718]
000000014203ffd9  8b8390050000         mov      eax, dword ptr [rbx + 0x590]
000000014203ffdf  8bfd                 mov      edi, ebp
000000014203ffe1  85c0                 test     eax, eax
000000014203ffe3  0f84da000000         je       0x1420400c3
000000014203ffe9  0f1f8000000000       nop      dword ptr [rax]
000000014203fff0  83ff10               cmp      edi, 0x10
000000014203fff3  0f8dca000000         jge      0x1420400c3
000000014203fff9  83f810               cmp      eax, 0x10
000000014203fffc  0f8ca7000000         jl       0x1420400a9
0000000142040002  4038ab15070000       cmp      byte ptr [rbx + 0x715], bpl
0000000142040009  0f849a000000         je       0x1420400a9
000000014204000f  4c8b8b80050000       mov      r9, qword ptr [rbx + 0x580]
0000000142040016  4c8d93c8050000       lea      r10, [rbx + 0x5c8]
000000014204001d  89442430             mov      dword ptr [rsp + 0x30], eax
0000000142040021  448bc5               mov      r8d, ebp
0000000142040024  8b8308060000         mov      eax, dword ptr [rbx + 0x608]
000000014204002a  85c0                 test     eax, eax
000000014204002c  7e3c                 jle      0x14204006a
000000014204002e  498bd2               mov      rdx, r10
0000000142040031  488b02               mov      rax, qword ptr [rdx]
0000000142040034  488d5208             lea      rdx, [rdx + 8]
0000000142040038  41ffc0               inc      r8d
000000014204003b  488b4808             mov      rcx, qword ptr [rax + 8]
000000014204003f  488d442430           lea      rax, [rsp + 0x30]
0000000142040044  4c894910             mov      qword ptr [rcx + 0x10], r9
0000000142040048  48894120             mov      qword ptr [rcx + 0x20], rax
000000014204004c  8b83ec060000         mov      eax, dword ptr [rbx + 0x6ec]
0000000142040052  894148               mov      dword ptr [rcx + 0x48], eax
0000000142040055  89794c               mov      dword ptr [rcx + 0x4c], edi
0000000142040058  c7415402000000       mov      dword ptr [rcx + 0x54], 2
000000014204005f  8b8308060000         mov      eax, dword ptr [rbx + 0x608]
0000000142040065  443bc0               cmp      r8d, eax
0000000142040068  7cc7                 jl       0x142040031
000000014204006a  488b4e38             mov      rcx, qword ptr [rsi + 0x38]
000000014204006e  448bc0               mov      r8d, eax
0000000142040071  498bd2               mov      rdx, r10
0000000142040074  e8978bc2ff           call     0x141c68c10
0000000142040079  488b8380050000       mov      rax, qword ptr [rbx + 0x580]
0000000142040080  488b8b98050000       mov      rcx, qword ptr [rbx + 0x598]
0000000142040087  48898398050000       mov      qword ptr [rbx + 0x598], rax
000000014204008e  8b83a8050000         mov      eax, dword ptr [rbx + 0x5a8]
0000000142040094  898390050000         mov      dword ptr [rbx + 0x590], eax
000000014204009a  89aba8050000         mov      dword ptr [rbx + 0x5a8], ebp
00000001420400a0  48898b80050000       mov      qword ptr [rbx + 0x580], rcx
00000001420400a7  eb0a                 jmp      0x1420400b3
00000001420400a9  8bd7                 mov      edx, edi
00000001420400ab  488bcb               mov      rcx, rbx
00000001420400ae  e8cdbfffff           call     0x14203c080
00000001420400b3  8b8390050000         mov      eax, dword ptr [rbx + 0x590]
00000001420400b9  ffc7                 inc      edi
00000001420400bb  85c0                 test     eax, eax
00000001420400bd  0f852dffffff         jne      0x14203fff0
00000001420400c3  488b7c2438           mov      rdi, qword ptr [rsp + 0x38]
00000001420400c8  4038ab15070000       cmp      byte ptr [rbx + 0x715], bpl
00000001420400cf  7407                 je       0x1420400d8
00000001420400d1  f0ff8b18070000       lock dec dword ptr [rbx + 0x718]
00000001420400d8  b101                 mov      cl, 1
00000001420400da  e891cd50fe           call     0x14054ce70
00000001420400df  488b5c2440           mov      rbx, qword ptr [rsp + 0x40]
00000001420400e4  48896820             mov      qword ptr [rax + 0x20], rbp
00000001420400e8  488b6c2448           mov      rbp, qword ptr [rsp + 0x48]
00000001420400ed  4883c420             add      rsp, 0x20
00000001420400f1  5e                   pop      rsi
00000001420400f2  c3                   ret      
