; 0x140689260..0x1406894bb linear .pdata disassembly
0000000140689260  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140689265  48896c2410           mov      qword ptr [rsp + 0x10], rbp
000000014068926a  4889742418           mov      qword ptr [rsp + 0x18], rsi
000000014068926f  48897c2420           mov      qword ptr [rsp + 0x20], rdi
0000000140689274  4156                 push     r14
0000000140689276  4883ec20             sub      rsp, 0x20
000000014068927a  488d4110             lea      rax, [rcx + 0x10]
000000014068927e  4533f6               xor      r14d, r14d
0000000140689281  488901               mov      qword ptr [rcx], rax
0000000140689284  41b903000080         mov      r9d, 0x80000003
000000014068928a  44897108             mov      dword ptr [rcx + 8], r14d
000000014068928e  488bd9               mov      rbx, rcx
0000000140689291  4489490c             mov      dword ptr [rcx + 0xc], r9d
0000000140689295  488bfa               mov      rdi, rdx
0000000140689298  8b4a0c               mov      ecx, dword ptr [rdx + 0xc]
000000014068929b  8b6a08               mov      ebp, dword ptr [rdx + 8]
000000014068929e  85c9                 test     ecx, ecx
00000001406892a0  0f89a4000000         jns      0x14068934a
00000001406892a6  418bc1               mov      eax, r9d
00000001406892a9  0fbaf01f             btr      eax, 0x1f
00000001406892ad  3be8                 cmp      ebp, eax
00000001406892af  7e2f                 jle      0x1406892e0
00000001406892b1  8bd5                 mov      edx, ebp
00000001406892b3  488d0d5e8a3703       lea      rcx, [rip + 0x3378a5e]
00000001406892ba  c1e205               shl      edx, 5
00000001406892bd  41b801000000         mov      r8d, 1
00000001406892c3  e8c8a15901           call     0x141c23490
00000001406892c8  4885c0               test     rax, rax
00000001406892cb  458bd6               mov      r10d, r14d
00000001406892ce  488bf0               mov      rsi, rax
00000001406892d1  440f45d5             cmovne   r10d, ebp
00000001406892d5  7405                 je       0x1406892dc
00000001406892d7  458bce               mov      r9d, r14d
00000001406892da  eb15                 jmp      0x1406892f1
00000001406892dc  448b4b0c             mov      r9d, dword ptr [rbx + 0xc]
00000001406892e0  488b33               mov      rsi, qword ptr [rbx]
00000001406892e3  478d1409             lea      r10d, [r9 + r9]
00000001406892e7  41d1fa               sar      r10d, 1
00000001406892ea  4181e100000080       and      r9d, 0x80000000
00000001406892f1  4c635f08             movsxd   r11, dword ptr [rdi + 8]
00000001406892f5  488bd6               mov      rdx, rsi
00000001406892f8  4c8b07               mov      r8, qword ptr [rdi]
00000001406892fb  49c1e305             shl      r11, 5
00000001406892ff  4c03de               add      r11, rsi
0000000140689302  493bf3               cmp      rsi, r11
0000000140689305  7428                 je       0x14068932f
0000000140689307  660f1f840000000000   nop      word ptr [rax + rax]
0000000140689310  498bc8               mov      rcx, r8
0000000140689313  498bc0               mov      rax, r8
0000000140689316  4983c020             add      r8, 0x20
000000014068931a  0f1001               movups   xmm0, xmmword ptr [rcx]
000000014068931d  0f1102               movups   xmmword ptr [rdx], xmm0
0000000140689320  8b4110               mov      eax, dword ptr [rcx + 0x10]
0000000140689323  894210               mov      dword ptr [rdx + 0x10], eax
0000000140689326  4883c220             add      rdx, 0x20
000000014068932a  493bd3               cmp      rdx, r11
000000014068932d  75e1                 jne      0x140689310
000000014068932f  488933               mov      qword ptr [rbx], rsi
0000000140689332  410fbaf21f           btr      r10d, 0x1f
0000000140689337  8b4708               mov      eax, dword ptr [rdi + 8]
000000014068933a  450bd1               or       r10d, r9d
000000014068933d  4489530c             mov      dword ptr [rbx + 0xc], r10d
0000000140689341  894308               mov      dword ptr [rbx + 8], eax
0000000140689344  44897708             mov      dword ptr [rdi + 8], r14d
0000000140689348  eb3e                 jmp      0x140689388
000000014068934a  85ed                 test     ebp, ebp
000000014068934c  7f0f                 jg       0x14068935d
000000014068934e  8d0409               lea      eax, [rcx + rcx]
0000000140689351  410fbaf11f           btr      r9d, 0x1f
0000000140689356  d1f8                 sar      eax, 1
0000000140689358  413bc1               cmp      eax, r9d
000000014068935b  7e2b                 jle      0x140689388
000000014068935d  0fbaf11f             btr      ecx, 0x1f
0000000140689361  8bc1                 mov      eax, ecx
0000000140689363  0d00000080           or       eax, 0x80000000
0000000140689368  89430c               mov      dword ptr [rbx + 0xc], eax
000000014068936b  8b4208               mov      eax, dword ptr [rdx + 8]
000000014068936e  894308               mov      dword ptr [rbx + 8], eax
0000000140689371  488b02               mov      rax, qword ptr [rdx]
0000000140689374  488903               mov      qword ptr [rbx], rax
0000000140689377  894b0c               mov      dword ptr [rbx + 0xc], ecx
000000014068937a  81620c00000080       and      dword ptr [rdx + 0xc], 0x80000000
0000000140689381  44897208             mov      dword ptr [rdx + 8], r14d
0000000140689385  4c8932               mov      qword ptr [rdx], r14
0000000140689388  8b4770               mov      eax, dword ptr [rdi + 0x70]
000000014068938b  894370               mov      dword ptr [rbx + 0x70], eax
000000014068938e  488d8388000000       lea      rax, [rbx + 0x88]
0000000140689395  8b9384000000         mov      edx, dword ptr [rbx + 0x84]
000000014068939b  48894378             mov      qword ptr [rbx + 0x78], rax
000000014068939f  81e203000080         and      edx, 0x80000003
00000001406893a5  83ca03               or       edx, 3
00000001406893a8  4489b380000000       mov      dword ptr [rbx + 0x80], r14d
00000001406893af  8bc2                 mov      eax, edx
00000001406893b1  0fbae81f             bts      eax, 0x1f
00000001406893b5  898384000000         mov      dword ptr [rbx + 0x84], eax
00000001406893bb  448b8f84000000       mov      r9d, dword ptr [rdi + 0x84]
00000001406893c2  8bb780000000         mov      esi, dword ptr [rdi + 0x80]
00000001406893c8  4585c9               test     r9d, r9d
00000001406893cb  797b                 jns      0x140689448
00000001406893cd  0fbaf21f             btr      edx, 0x1f
00000001406893d1  3bf2                 cmp      esi, edx
00000001406893d3  7e29                 jle      0x1406893fe
00000001406893d5  8d14b500000000       lea      edx, [rsi*4]
00000001406893dc  41b801000000         mov      r8d, 1
00000001406893e2  488d0d2f893703       lea      rcx, [rip + 0x337892f]
00000001406893e9  e8a2a05901           call     0x141c23490
00000001406893ee  4885c0               test     rax, rax
00000001406893f1  418bee               mov      ebp, r14d
00000001406893f4  0f45ee               cmovne   ebp, esi
00000001406893f7  7405                 je       0x1406893fe
00000001406893f9  418bf6               mov      esi, r14d
00000001406893fc  eb12                 jmp      0x140689410
00000001406893fe  8bb384000000         mov      esi, dword ptr [rbx + 0x84]
0000000140689404  488b4378             mov      rax, qword ptr [rbx + 0x78]
0000000140689408  8d2c36               lea      ebp, [rsi + rsi]
000000014068940b  d1fd                 sar      ebp, 1
000000014068940d  c1ee1f               shr      esi, 0x1f
0000000140689410  4c638780000000       movsxd   r8, dword ptr [rdi + 0x80]
0000000140689417  488bc8               mov      rcx, rax
000000014068941a  488b5778             mov      rdx, qword ptr [rdi + 0x78]
000000014068941e  49c1e002             shl      r8, 2
0000000140689422  e8894e8702           call     0x142efe2b0
0000000140689427  c1e61f               shl      esi, 0x1f
000000014068942a  0fbaf51f             btr      ebp, 0x1f
000000014068942e  0bf5                 or       esi, ebp
0000000140689430  48894378             mov      qword ptr [rbx + 0x78], rax
0000000140689434  8b8780000000         mov      eax, dword ptr [rdi + 0x80]
000000014068943a  89b384000000         mov      dword ptr [rbx + 0x84], esi
0000000140689440  898380000000         mov      dword ptr [rbx + 0x80], eax
0000000140689446  eb4e                 jmp      0x140689496
0000000140689448  85f6                 test     esi, esi
000000014068944a  7f0e                 jg       0x14068945a
000000014068944c  438d0409             lea      eax, [r9 + r9]
0000000140689450  0fbaf21f             btr      edx, 0x1f
0000000140689454  d1f8                 sar      eax, 1
0000000140689456  3bc2                 cmp      eax, edx
0000000140689458  7e43                 jle      0x14068949d
000000014068945a  410fbaf11f           btr      r9d, 0x1f
000000014068945f  418bc1               mov      eax, r9d
0000000140689462  0d00000080           or       eax, 0x80000000
0000000140689467  898384000000         mov      dword ptr [rbx + 0x84], eax
000000014068946d  8b8780000000         mov      eax, dword ptr [rdi + 0x80]
0000000140689473  898380000000         mov      dword ptr [rbx + 0x80], eax
0000000140689479  488b4778             mov      rax, qword ptr [rdi + 0x78]
000000014068947d  48894378             mov      qword ptr [rbx + 0x78], rax
0000000140689481  44898b84000000       mov      dword ptr [rbx + 0x84], r9d
0000000140689488  81a78400000000000080 and      dword ptr [rdi + 0x84], 0x80000000
0000000140689492  4c897778             mov      qword ptr [rdi + 0x78], r14
0000000140689496  4489b780000000       mov      dword ptr [rdi + 0x80], r14d
000000014068949d  488b6c2438           mov      rbp, qword ptr [rsp + 0x38]
00000001406894a2  488bc3               mov      rax, rbx
00000001406894a5  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
00000001406894aa  488b742440           mov      rsi, qword ptr [rsp + 0x40]
00000001406894af  488b7c2448           mov      rdi, qword ptr [rsp + 0x48]
00000001406894b4  4883c420             add      rsp, 0x20
00000001406894b8  415e                 pop      r14
00000001406894ba  c3                   ret      
