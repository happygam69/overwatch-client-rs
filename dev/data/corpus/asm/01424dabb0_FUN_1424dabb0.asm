; 0x1424dabb0..0x1424dad19 linear .pdata disassembly
00000001424dabb0  4056                 push     rsi
00000001424dabb2  4881ec90000000       sub      rsp, 0x90
00000001424dabb9  488b0580b35e01       mov      rax, qword ptr [rip + 0x15eb380]
00000001424dabc0  4833c4               xor      rax, rsp
00000001424dabc3  4889442478           mov      qword ptr [rsp + 0x78], rax
00000001424dabc8  803a00               cmp      byte ptr [rdx], 0
00000001424dabcb  488bf1               mov      rsi, rcx
00000001424dabce  740a                 je       0x1424dabda
00000001424dabd0  e86b020000           call     0x1424dae40
00000001424dabd5  e929010000           jmp      0x1424dad03
00000001424dabda  448b4148             mov      r8d, dword ptr [rcx + 0x48]
00000001424dabde  4c8d4958             lea      r9, [rcx + 0x58]
00000001424dabe2  488b4950             mov      rcx, qword ptr [rcx + 0x50]
00000001424dabe6  ba14000000           mov      edx, 0x14
00000001424dabeb  4889ac2488000000     mov      qword ptr [rsp + 0x88], rbp
00000001424dabf3  e8f8eeffff           call     0x1424d9af0
00000001424dabf8  488b5650             mov      rdx, qword ptr [rsi + 0x50]
00000001424dabfc  33ed                 xor      ebp, ebp
00000001424dabfe  88442440             mov      byte ptr [rsp + 0x40], al
00000001424dac02  4885d2               test     rdx, rdx
00000001424dac05  7429                 je       0x1424dac30
00000001424dac07  488b05ba515d01       mov      rax, qword ptr [rip + 0x15d51ba]
00000001424dac0e  4533c9               xor      r9d, r9d
00000001424dac11  488b0db8515d01       mov      rcx, qword ptr [rip + 0x15d51b8]
00000001424dac18  4533c0               xor      r8d, r8d
00000001424dac1b  896c2430             mov      dword ptr [rsp + 0x30], ebp
00000001424dac1f  48896c2428           mov      qword ptr [rsp + 0x28], rbp
00000001424dac24  40886c2420           mov      byte ptr [rsp + 0x20], bpl
00000001424dac29  ffd0                 call     rax
00000001424dac2b  0fb6442440           movzx    eax, byte ptr [rsp + 0x40]
00000001424dac30  48896e50             mov      qword ptr [rsi + 0x50], rbp
00000001424dac34  84c0                 test     al, al
00000001424dac36  7425                 je       0x1424dac5d
00000001424dac38  4c8d4608             lea      r8, [rsi + 8]
00000001424dac3c  ba21000000           mov      edx, 0x21
00000001424dac41  488d4c2450           lea      rcx, [rsp + 0x50]
00000001424dac46  e86544fbff           call     0x14248f0b0
00000001424dac4b  488d542440           lea      rdx, [rsp + 0x40]
00000001424dac50  488bce               mov      rcx, rsi
00000001424dac53  e8e8010000           call     0x1424dae40
00000001424dac58  e99e000000           jmp      0x1424dacfb
00000001424dac5d  8b566c               mov      edx, dword ptr [rsi + 0x6c]
00000001424dac60  488d0d99fda900       lea      rcx, [rip + 0xa9fd99]
00000001424dac67  488b055a515d01       mov      rax, qword ptr [rip + 0x15d515a]
00000001424dac6e  41b910000000         mov      r9d, 0x10
00000001424dac74  48899c24b0000000     mov      qword ptr [rsp + 0xb0], rbx
00000001424dac7c  0fb65e5f             movzx    ebx, byte ptr [rsi + 0x5f]
00000001424dac80  039e80000000         add      ebx, dword ptr [rsi + 0x80]
00000001424dac86  035e7c               add      ebx, dword ptr [rsi + 0x7c]
00000001424dac89  4889bc2480000000     mov      qword ptr [rsp + 0x80], rdi
00000001424dac91  8bfa                 mov      edi, edx
00000001424dac93  0faf7e78             imul     edi, dword ptr [rsi + 0x78]
00000001424dac97  896c2430             mov      dword ptr [rsp + 0x30], ebp
00000001424dac9b  48894c2428           mov      qword ptr [rsp + 0x28], rcx
00000001424daca0  448d0413             lea      r8d, [rbx + rdx]
00000001424daca4  488b0d25515d01       mov      rcx, qword ptr [rip + 0x15d5125]
00000001424dacab  33d2                 xor      edx, edx
00000001424dacad  40886c2420           mov      byte ptr [rsp + 0x20], bpl
00000001424dacb2  ffd0                 call     rax
00000001424dacb4  488b4e20             mov      rcx, qword ptr [rsi + 0x20]
00000001424dacb8  4c8d0531020000       lea      r8, [rip + 0x231]
00000001424dacbf  48894650             mov      qword ptr [rsi + 0x50], rax
00000001424dacc3  4c8bc8               mov      r9, rax
00000001424dacc6  4889742428           mov      qword ptr [rsp + 0x28], rsi
00000001424daccb  4c89442420           mov      qword ptr [rsp + 0x20], r8
00000001424dacd0  4c8d442444           lea      r8, [rsp + 0x44]
00000001424dacd5  488b11               mov      rdx, qword ptr [rcx]
00000001424dacd8  897c2444             mov      dword ptr [rsp + 0x44], edi
00000001424dacdc  895c2448             mov      dword ptr [rsp + 0x48], ebx
00000001424dace0  4c8b5208             mov      r10, qword ptr [rdx + 8]
00000001424dace4  488d5640             lea      rdx, [rsi + 0x40]
00000001424dace8  41ffd2               call     r10
00000001424daceb  488bbc2480000000     mov      rdi, qword ptr [rsp + 0x80]
00000001424dacf3  488b9c24b0000000     mov      rbx, qword ptr [rsp + 0xb0]
00000001424dacfb  488bac2488000000     mov      rbp, qword ptr [rsp + 0x88]
00000001424dad03  488b4c2478           mov      rcx, qword ptr [rsp + 0x78]
00000001424dad08  4833cc               xor      rcx, rsp
00000001424dad0b  e830901e00           call     0x1426c3d40
00000001424dad10  4881c490000000       add      rsp, 0x90
00000001424dad17  5e                   pop      rsi
00000001424dad18  c3                   ret      
