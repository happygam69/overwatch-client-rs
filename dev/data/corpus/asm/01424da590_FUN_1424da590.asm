; 0x1424da590..0x1424da721 linear .pdata disassembly
00000001424da590  4055                 push     rbp
00000001424da592  56                   push     rsi
00000001424da593  4881ecd8010000       sub      rsp, 0x1d8
00000001424da59a  488b059fb95e01       mov      rax, qword ptr [rip + 0x15eb99f]
00000001424da5a1  4833c4               xor      rax, rsp
00000001424da5a4  48898424c0010000     mov      qword ptr [rsp + 0x1c0], rax
00000001424da5ac  80793800             cmp      byte ptr [rcx + 0x38], 0
00000001424da5b0  8bea                 mov      ebp, edx
00000001424da5b2  488bf1               mov      rsi, rcx
00000001424da5b5  0f8433010000         je       0x1424da6ee
00000001424da5bb  3991a0000000         cmp      dword ptr [rcx + 0xa0], edx
00000001424da5c1  0f843e010000         je       0x1424da705
00000001424da5c7  4c8b8698000000       mov      r8, qword ptr [rsi + 0x98]
00000001424da5ce  488d5640             lea      rdx, [rsi + 0x40]
00000001424da5d2  c781a0000000ffffffff mov      dword ptr [rcx + 0xa0], 0xffffffff
00000001424da5dc  8b496c               mov      ecx, dword ptr [rcx + 0x6c]
00000001424da5df  448bc9               mov      r9d, ecx
00000001424da5e2  48899c2400020000     mov      qword ptr [rsp + 0x200], rbx
00000001424da5ea  33db                 xor      ebx, ebx
00000001424da5ec  48895c2430           mov      qword ptr [rsp + 0x30], rbx
00000001424da5f1  440fafcd             imul     r9d, ebp
00000001424da5f5  48895c2428           mov      qword ptr [rsp + 0x28], rbx
00000001424da5fa  894c2420             mov      dword ptr [rsp + 0x20], ecx
00000001424da5fe  488b0e               mov      rcx, qword ptr [rsi]
00000001424da601  e86a820400           call     0x142522870
00000001424da606  4885c0               test     rax, rax
00000001424da609  750f                 jne      0x1424da61a
00000001424da60b  488b9c2400020000     mov      rbx, qword ptr [rsp + 0x200]
00000001424da613  b001                 mov      al, 1
00000001424da615  e9ed000000           jmp      0x1424da707
00000001424da61a  488b0e               mov      rcx, qword ptr [rsi]
00000001424da61d  4c8d442440           lea      r8, [rsp + 0x40]
00000001424da622  488bd0               mov      rdx, rax
00000001424da625  4c89b424d0010000     mov      qword ptr [rsp + 0x1d0], r14
00000001424da62d  895c2440             mov      dword ptr [rsp + 0x40], ebx
00000001424da631  e84a7d0400           call     0x142522380
00000001424da636  84c0                 test     al, al
00000001424da638  0f8586000000         jne      0x1424da6c4
00000001424da63e  448b766c             mov      r14d, dword ptr [rsi + 0x6c]
00000001424da642  4439742440           cmp      dword ptr [rsp + 0x40], r14d
00000001424da647  757b                 jne      0x1424da6c4
00000001424da649  0fb6465f             movzx    eax, byte ptr [rsi + 0x5f]
00000001424da64d  488d4c2460           lea      rcx, [rsp + 0x60]
00000001424da652  488b9e98000000       mov      rbx, qword ptr [rsi + 0x98]
00000001424da659  0fafc5               imul     eax, ebp
00000001424da65c  4889bc2408020000     mov      qword ptr [rsp + 0x208], rdi
00000001424da664  4863f8               movsxd   rdi, eax
00000001424da667  8b467c               mov      eax, dword ptr [rsi + 0x7c]
00000001424da66a  4803f8               add      rdi, rax
00000001424da66d  4803be88000000       add      rdi, qword ptr [rsi + 0x88]
00000001424da674  e887aa1c00           call     0x1426a5100
00000001424da679  458bc6               mov      r8d, r14d
00000001424da67c  488d4c2460           lea      rcx, [rsp + 0x60]
00000001424da681  488bd3               mov      rdx, rbx
00000001424da684  e8b7a81c00           call     0x1426a4f40
00000001424da689  488d542448           lea      rdx, [rsp + 0x48]
00000001424da68e  488d4c2460           lea      rcx, [rsp + 0x60]
00000001424da693  e878a91c00           call     0x1426a5010
00000001424da698  440fb6465f           movzx    r8d, byte ptr [rsi + 0x5f]
00000001424da69d  488d542448           lea      rdx, [rsp + 0x48]
00000001424da6a2  488bcf               mov      rcx, rdi
00000001424da6a5  e84646a200           call     0x142efecf0
00000001424da6aa  488bbc2408020000     mov      rdi, qword ptr [rsp + 0x208]
00000001424da6b2  85c0                 test     eax, eax
00000001424da6b4  7404                 je       0x1424da6ba
00000001424da6b6  b008                 mov      al, 8
00000001424da6b8  eb22                 jmp      0x1424da6dc
00000001424da6ba  89aea0000000         mov      dword ptr [rsi + 0xa0], ebp
00000001424da6c0  32c0                 xor      al, al
00000001424da6c2  eb18                 jmp      0x1424da6dc
00000001424da6c4  440fb6c0             movzx    r8d, al
00000001424da6c8  488d8c24c0000000     lea      rcx, [rsp + 0xc0]
00000001424da6d0  ba00010000           mov      edx, 0x100
00000001424da6d5  e8768c0400           call     0x142523350
00000001424da6da  b001                 mov      al, 1
00000001424da6dc  4c8bb424d0010000     mov      r14, qword ptr [rsp + 0x1d0]
00000001424da6e4  488b9c2400020000     mov      rbx, qword ptr [rsp + 0x200]
00000001424da6ec  eb19                 jmp      0x1424da707
00000001424da6ee  8bcd                 mov      ecx, ebp
00000001424da6f0  89aea0000000         mov      dword ptr [rsi + 0xa0], ebp
00000001424da6f6  0faf4e6c             imul     ecx, dword ptr [rsi + 0x6c]
00000001424da6fa  48034e50             add      rcx, qword ptr [rsi + 0x50]
00000001424da6fe  48898e98000000       mov      qword ptr [rsi + 0x98], rcx
00000001424da705  32c0                 xor      al, al
00000001424da707  488b8c24c0010000     mov      rcx, qword ptr [rsp + 0x1c0]
00000001424da70f  4833cc               xor      rcx, rsp
00000001424da712  e829961e00           call     0x1426c3d40
00000001424da717  4881c4d8010000       add      rsp, 0x1d8
00000001424da71e  5e                   pop      rsi
00000001424da71f  5d                   pop      rbp
00000001424da720  c3                   ret      
