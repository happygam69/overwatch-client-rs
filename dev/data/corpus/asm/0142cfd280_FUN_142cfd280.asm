; 0x142cfd280..0x142cfdc6a linear .pdata disassembly
0000000142cfd280  4c8bdc               mov      r11, rsp
0000000142cfd283  55                   push     rbp
0000000142cfd284  53                   push     rbx
0000000142cfd285  56                   push     rsi
0000000142cfd286  4154                 push     r12
0000000142cfd288  498d6b98             lea      rbp, [r11 - 0x68]
0000000142cfd28c  4881ec48010000       sub      rsp, 0x148
0000000142cfd293  488b05a68cdc00       mov      rax, qword ptr [rip + 0xdc8ca6]
0000000142cfd29a  4833c4               xor      rax, rsp
0000000142cfd29d  488945a0             mov      qword ptr [rbp - 0x60], rax
0000000142cfd2a1  49897bd8             mov      qword ptr [r11 - 0x28], rdi
0000000142cfd2a5  4533e4               xor      r12d, r12d
0000000142cfd2a8  488bbda8000000       mov      rdi, qword ptr [rbp + 0xa8]
0000000142cfd2af  4c8bd1               mov      r10, rcx
0000000142cfd2b2  488b8d98000000       mov      rcx, qword ptr [rbp + 0x98]
0000000142cfd2b9  488bf2               mov      rsi, rdx
0000000142cfd2bc  4d8973d0             mov      qword ptr [r11 - 0x30], r14
0000000142cfd2c0  498bd8               mov      rbx, r8
0000000142cfd2c3  4c8bb590000000       mov      r14, qword ptr [rbp + 0x90]
0000000142cfd2ca  4d897bc8             mov      qword ptr [r11 - 0x38], r15
0000000142cfd2ce  4d8bf9               mov      r15, r9
0000000142cfd2d1  0fb64120             movzx    eax, byte ptr [rcx + 0x20]
0000000142cfd2d5  4c8b8da0000000       mov      r9, qword ptr [rbp + 0xa0]
0000000142cfd2dc  410fb65120           movzx    edx, byte ptr [r9 + 0x20]
0000000142cfd2e1  664589a0f6000000     mov      word ptr [r8 + 0xf6], r12w
0000000142cfd2e9  0f280510772800       movaps   xmm0, xmmword ptr [rip + 0x287710]
0000000142cfd2f0  410f1180c0000000     movups   xmmword ptr [r8 + 0xc0], xmm0
0000000142cfd2f8  84c0                 test     al, al
0000000142cfd2fa  0f850d010000         jne      0x142cfd40d
0000000142cfd300  84d2                 test     dl, dl
0000000142cfd302  0f8564080000         jne      0x142cfdb6c
0000000142cfd308  0f105710             movups   xmm2, xmmword ptr [rdi + 0x10]
0000000142cfd30c  4c8d442470           lea      r8, [rsp + 0x70]
0000000142cfd311  498b92d0020000       mov      rdx, qword ptr [r10 + 0x2d0]
0000000142cfd318  0f28da               movaps   xmm3, xmm2
0000000142cfd31b  48634124             movsxd   rax, dword ptr [rcx + 0x24]
0000000142cfd31f  49634924             movsxd   rcx, dword ptr [r9 + 0x24]
0000000142cfd323  0fc6dac9             shufps   xmm3, xmm2, 0xc9
0000000142cfd327  48c1e005             shl      rax, 5
0000000142cfd32b  0f28c3               movaps   xmm0, xmm3
0000000142cfd32e  48c1e105             shl      rcx, 5
0000000142cfd332  0f102410             movups   xmm4, xmmword ptr [rax + rdx]
0000000142cfd336  f30f106c1010         movss    xmm5, dword ptr [rax + rdx + 0x10]
0000000142cfd33c  0f28cc               movaps   xmm1, xmm4
0000000142cfd33f  488b85b0000000       mov      rax, qword ptr [rbp + 0xb0]
0000000142cfd346  0fc6ccc9             shufps   xmm1, xmm4, 0xc9
0000000142cfd34a  0f59ca               mulps    xmm1, xmm2
0000000142cfd34d  c7442454ffffffff     mov      dword ptr [rsp + 0x54], 0xffffffff
0000000142cfd355  0f59c4               mulps    xmm0, xmm4
0000000142cfd358  f30f116c2450         movss    dword ptr [rsp + 0x50], xmm5
0000000142cfd35e  0f5cc8               subps    xmm1, xmm0
0000000142cfd361  0f28c2               movaps   xmm0, xmm2
0000000142cfd364  0fc6c2ff             shufps   xmm0, xmm2, 0xff
0000000142cfd368  0f59c4               mulps    xmm0, xmm4
0000000142cfd36b  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cfd36f  0f58c1               addps    xmm0, xmm1
0000000142cfd372  0f28c8               movaps   xmm1, xmm0
0000000142cfd375  0fc6c8c9             shufps   xmm1, xmm0, 0xc9
0000000142cfd379  0f59ca               mulps    xmm1, xmm2
0000000142cfd37c  0f105010             movups   xmm2, xmmword ptr [rax + 0x10]
0000000142cfd380  0f59c3               mulps    xmm0, xmm3
0000000142cfd383  0f28da               movaps   xmm3, xmm2
0000000142cfd386  0fc6dac9             shufps   xmm3, xmm2, 0xc9
0000000142cfd38a  0f5cc8               subps    xmm1, xmm0
0000000142cfd38d  0f28c3               movaps   xmm0, xmm3
0000000142cfd390  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cfd394  0f58c9               addps    xmm1, xmm1
0000000142cfd397  0f58cc               addps    xmm1, xmm4
0000000142cfd39a  0f580f               addps    xmm1, xmmword ptr [rdi]
0000000142cfd39d  0f294c2440           movaps   xmmword ptr [rsp + 0x40], xmm1
0000000142cfd3a2  0f102411             movups   xmm4, xmmword ptr [rcx + rdx]
0000000142cfd3a6  f30f106c1110         movss    xmm5, dword ptr [rcx + rdx + 0x10]
0000000142cfd3ac  0f28cc               movaps   xmm1, xmm4
0000000142cfd3af  0fc6ccc9             shufps   xmm1, xmm4, 0xc9
0000000142cfd3b3  488d542440           lea      rdx, [rsp + 0x40]
0000000142cfd3b8  0f59ca               mulps    xmm1, xmm2
0000000142cfd3bb  488bcb               mov      rcx, rbx
0000000142cfd3be  c74584ffffffff       mov      dword ptr [rbp - 0x7c], 0xffffffff
0000000142cfd3c5  0f59c4               mulps    xmm0, xmm4
0000000142cfd3c8  f30f116d80           movss    dword ptr [rbp - 0x80], xmm5
0000000142cfd3cd  0f5cc8               subps    xmm1, xmm0
0000000142cfd3d0  0f28c2               movaps   xmm0, xmm2
0000000142cfd3d3  0fc6c2ff             shufps   xmm0, xmm2, 0xff
0000000142cfd3d7  0f59c4               mulps    xmm0, xmm4
0000000142cfd3da  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cfd3de  0f58c1               addps    xmm0, xmm1
0000000142cfd3e1  0f28c8               movaps   xmm1, xmm0
0000000142cfd3e4  0fc6c8c9             shufps   xmm1, xmm0, 0xc9
0000000142cfd3e8  0f59ca               mulps    xmm1, xmm2
0000000142cfd3eb  0f59c3               mulps    xmm0, xmm3
0000000142cfd3ee  0f5cc8               subps    xmm1, xmm0
0000000142cfd3f1  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cfd3f5  0f58c9               addps    xmm1, xmm1
0000000142cfd3f8  0f58cc               addps    xmm1, xmm4
0000000142cfd3fb  0f5808               addps    xmm1, xmmword ptr [rax]
0000000142cfd3fe  0f294c2470           movaps   xmmword ptr [rsp + 0x70], xmm1
0000000142cfd403  e828460200           call     0x142d21a30
0000000142cfd408  e95f070000           jmp      0x142cfdb6c
0000000142cfd40d  0f29b42420010000     movaps   xmmword ptr [rsp + 0x120], xmm6
0000000142cfd415  0f29bc2410010000     movaps   xmmword ptr [rsp + 0x110], xmm7
0000000142cfd41d  440f29842400010000   movaps   xmmword ptr [rsp + 0x100], xmm8
0000000142cfd426  440f298c24f0000000   movaps   xmmword ptr [rsp + 0xf0], xmm9
0000000142cfd42f  3c01                 cmp      al, 1
0000000142cfd431  0f8551020000         jne      0x142cfd688
0000000142cfd437  0f106f10             movups   xmm5, xmmword ptr [rdi + 0x10]
0000000142cfd43b  4d8b82e8020000       mov      r8, qword ptr [r10 + 0x2e8]
0000000142cfd442  0f28fd               movaps   xmm7, xmm5
0000000142cfd445  48634124             movsxd   rax, dword ptr [rcx + 0x24]
0000000142cfd449  0f28e5               movaps   xmm4, xmm5
0000000142cfd44c  0fc6fdc9             shufps   xmm7, xmm5, 0xc9
0000000142cfd450  0fc6e5ff             shufps   xmm4, xmm5, 0xff
0000000142cfd454  0f28c7               movaps   xmm0, xmm7
0000000142cfd457  488d0c40             lea      rcx, [rax + rax*2]
0000000142cfd45b  4803c9               add      rcx, rcx
0000000142cfd45e  450f1044c810         movups   xmm8, xmmword ptr [r8 + rcx*8 + 0x10]
0000000142cfd464  410f101cc8           movups   xmm3, xmmword ptr [r8 + rcx*8]
0000000142cfd469  410f28c8             movaps   xmm1, xmm8
0000000142cfd46d  f3450f104cc820       movss    xmm9, dword ptr [r8 + rcx*8 + 0x20]
0000000142cfd474  0f28d3               movaps   xmm2, xmm3
0000000142cfd477  410fc6c8c9           shufps   xmm1, xmm8, 0xc9
0000000142cfd47c  0f59cd               mulps    xmm1, xmm5
0000000142cfd47f  c74594ffffffff       mov      dword ptr [rbp - 0x6c], 0xffffffff
0000000142cfd486  410f59c0             mulps    xmm0, xmm8
0000000142cfd48a  0fc6d3c9             shufps   xmm2, xmm3, 0xc9
0000000142cfd48e  0f59d5               mulps    xmm2, xmm5
0000000142cfd491  f3440f114d90         movss    dword ptr [rbp - 0x70], xmm9
0000000142cfd497  0f5cc8               subps    xmm1, xmm0
0000000142cfd49a  0f28c4               movaps   xmm0, xmm4
0000000142cfd49d  0f59e3               mulps    xmm4, xmm3
0000000142cfd4a0  410f59c0             mulps    xmm0, xmm8
0000000142cfd4a4  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cfd4a8  0f58c8               addps    xmm1, xmm0
0000000142cfd4ab  0f28c7               movaps   xmm0, xmm7
0000000142cfd4ae  0f59c3               mulps    xmm0, xmm3
0000000142cfd4b1  0f28f1               movaps   xmm6, xmm1
0000000142cfd4b4  0fc6f1c9             shufps   xmm6, xmm1, 0xc9
0000000142cfd4b8  0f5cd0               subps    xmm2, xmm0
0000000142cfd4bb  0f59cf               mulps    xmm1, xmm7
0000000142cfd4be  0f59f5               mulps    xmm6, xmm5
0000000142cfd4c1  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000142cfd4c5  0f58d4               addps    xmm2, xmm4
0000000142cfd4c8  0f5cf1               subps    xmm6, xmm1
0000000142cfd4cb  0f28ca               movaps   xmm1, xmm2
0000000142cfd4ce  0fc6cac9             shufps   xmm1, xmm2, 0xc9
0000000142cfd4d2  0f59cd               mulps    xmm1, xmm5
0000000142cfd4d5  0fc6f6c9             shufps   xmm6, xmm6, 0xc9
0000000142cfd4d9  0f59d7               mulps    xmm2, xmm7
0000000142cfd4dc  0f58f6               addps    xmm6, xmm6
0000000142cfd4df  0f5cca               subps    xmm1, xmm2
0000000142cfd4e2  410f58f0             addps    xmm6, xmm8
0000000142cfd4e6  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cfd4ea  0f58c9               addps    xmm1, xmm1
0000000142cfd4ed  0f5837               addps    xmm6, xmmword ptr [rdi]
0000000142cfd4f0  0f58cb               addps    xmm1, xmm3
0000000142cfd4f3  0f297580             movaps   xmmword ptr [rbp - 0x80], xmm6
0000000142cfd4f7  0f580f               addps    xmm1, xmmword ptr [rdi]
0000000142cfd4fa  0f294c2470           movaps   xmmword ptr [rsp + 0x70], xmm1
0000000142cfd4ff  84d2                 test     dl, dl
0000000142cfd501  0f8596000000         jne      0x142cfd59d
0000000142cfd507  498b82d0020000       mov      rax, qword ptr [r10 + 0x2d0]
0000000142cfd50e  4c8d442440           lea      r8, [rsp + 0x40]
0000000142cfd513  49634924             movsxd   rcx, dword ptr [r9 + 0x24]
0000000142cfd517  488d542470           lea      rdx, [rsp + 0x70]
0000000142cfd51c  48c1e105             shl      rcx, 5
0000000142cfd520  0f102401             movups   xmm4, xmmword ptr [rcx + rax]
0000000142cfd524  f30f106c0110         movss    xmm5, dword ptr [rcx + rax + 0x10]
0000000142cfd52a  0f28cc               movaps   xmm1, xmm4
0000000142cfd52d  488b85b0000000       mov      rax, qword ptr [rbp + 0xb0]
0000000142cfd534  488bcb               mov      rcx, rbx
0000000142cfd537  0fc6ccc9             shufps   xmm1, xmm4, 0xc9
0000000142cfd53b  f30f116c2450         movss    dword ptr [rsp + 0x50], xmm5
0000000142cfd541  c7442454ffffffff     mov      dword ptr [rsp + 0x54], 0xffffffff
0000000142cfd549  0f105010             movups   xmm2, xmmword ptr [rax + 0x10]
0000000142cfd54d  0f59ca               mulps    xmm1, xmm2
0000000142cfd550  0f28da               movaps   xmm3, xmm2
0000000142cfd553  0fc6dac9             shufps   xmm3, xmm2, 0xc9
0000000142cfd557  0f28c3               movaps   xmm0, xmm3
0000000142cfd55a  0f59c4               mulps    xmm0, xmm4
0000000142cfd55d  0f5cc8               subps    xmm1, xmm0
0000000142cfd560  0f28c2               movaps   xmm0, xmm2
0000000142cfd563  0fc6c2ff             shufps   xmm0, xmm2, 0xff
0000000142cfd567  0f59c4               mulps    xmm0, xmm4
0000000142cfd56a  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cfd56e  0f58c1               addps    xmm0, xmm1
0000000142cfd571  0f28c8               movaps   xmm1, xmm0
0000000142cfd574  0fc6c8c9             shufps   xmm1, xmm0, 0xc9
0000000142cfd578  0f59ca               mulps    xmm1, xmm2
0000000142cfd57b  0f59c3               mulps    xmm0, xmm3
0000000142cfd57e  0f5cc8               subps    xmm1, xmm0
0000000142cfd581  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cfd585  0f58c9               addps    xmm1, xmm1
0000000142cfd588  0f58cc               addps    xmm1, xmm4
0000000142cfd58b  0f5808               addps    xmm1, xmmword ptr [rax]
0000000142cfd58e  0f294c2440           movaps   xmmword ptr [rsp + 0x40], xmm1
0000000142cfd593  e8e8450200           call     0x142d21b80
0000000142cfd598  e9ad050000           jmp      0x142cfdb4a
0000000142cfd59d  80fa01               cmp      dl, 1
0000000142cfd5a0  0f85a4050000         jne      0x142cfdb4a
0000000142cfd5a6  49634124             movsxd   rax, dword ptr [r9 + 0x24]
0000000142cfd5aa  488d542470           lea      rdx, [rsp + 0x70]
0000000142cfd5af  488d0c40             lea      rcx, [rax + rax*2]
0000000142cfd5b3  488b85b0000000       mov      rax, qword ptr [rbp + 0xb0]
0000000142cfd5ba  4803c9               add      rcx, rcx
0000000142cfd5bd  0f106810             movups   xmm5, xmmword ptr [rax + 0x10]
0000000142cfd5c1  450f1044c810         movups   xmm8, xmmword ptr [r8 + rcx*8 + 0x10]
0000000142cfd5c7  0f28fd               movaps   xmm7, xmm5
0000000142cfd5ca  410f101cc8           movups   xmm3, xmmword ptr [r8 + rcx*8]
0000000142cfd5cf  410f28c8             movaps   xmm1, xmm8
0000000142cfd5d3  f3450f104cc820       movss    xmm9, dword ptr [r8 + rcx*8 + 0x20]
0000000142cfd5da  0f28e5               movaps   xmm4, xmm5
0000000142cfd5dd  410fc6c8c9           shufps   xmm1, xmm8, 0xc9
0000000142cfd5e2  4c8d442440           lea      r8, [rsp + 0x40]
0000000142cfd5e7  0f59cd               mulps    xmm1, xmm5
0000000142cfd5ea  0f28d3               movaps   xmm2, xmm3
0000000142cfd5ed  488bcb               mov      rcx, rbx
0000000142cfd5f0  c7442464ffffffff     mov      dword ptr [rsp + 0x64], 0xffffffff
0000000142cfd5f8  0fc6d3c9             shufps   xmm2, xmm3, 0xc9
0000000142cfd5fc  0fc6fdc9             shufps   xmm7, xmm5, 0xc9
0000000142cfd600  0f59d5               mulps    xmm2, xmm5
0000000142cfd603  0f28c7               movaps   xmm0, xmm7
0000000142cfd606  410f59c0             mulps    xmm0, xmm8
0000000142cfd60a  0fc6e5ff             shufps   xmm4, xmm5, 0xff
0000000142cfd60e  f3440f114c2460       movss    dword ptr [rsp + 0x60], xmm9
0000000142cfd615  0f5cc8               subps    xmm1, xmm0
0000000142cfd618  0f28c4               movaps   xmm0, xmm4
0000000142cfd61b  410f59c0             mulps    xmm0, xmm8
0000000142cfd61f  0f59e3               mulps    xmm4, xmm3
0000000142cfd622  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cfd626  0f58c8               addps    xmm1, xmm0
0000000142cfd629  0f28c7               movaps   xmm0, xmm7
0000000142cfd62c  0f59c3               mulps    xmm0, xmm3
0000000142cfd62f  0f28f1               movaps   xmm6, xmm1
0000000142cfd632  0fc6f1c9             shufps   xmm6, xmm1, 0xc9
0000000142cfd636  0f5cd0               subps    xmm2, xmm0
0000000142cfd639  0f59cf               mulps    xmm1, xmm7
0000000142cfd63c  0f59f5               mulps    xmm6, xmm5
0000000142cfd63f  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000142cfd643  0f58d4               addps    xmm2, xmm4
0000000142cfd646  0f5cf1               subps    xmm6, xmm1
0000000142cfd649  0f28ca               movaps   xmm1, xmm2
0000000142cfd64c  0fc6cac9             shufps   xmm1, xmm2, 0xc9
0000000142cfd650  0f59cd               mulps    xmm1, xmm5
0000000142cfd653  0fc6f6c9             shufps   xmm6, xmm6, 0xc9
0000000142cfd657  0f58f6               addps    xmm6, xmm6
0000000142cfd65a  0f59d7               mulps    xmm2, xmm7
0000000142cfd65d  0f5cca               subps    xmm1, xmm2
0000000142cfd660  410f58f0             addps    xmm6, xmm8
0000000142cfd664  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cfd668  0f5830               addps    xmm6, xmmword ptr [rax]
0000000142cfd66b  0f58c9               addps    xmm1, xmm1
0000000142cfd66e  0f29742450           movaps   xmmword ptr [rsp + 0x50], xmm6
0000000142cfd673  0f58cb               addps    xmm1, xmm3
0000000142cfd676  0f5808               addps    xmm1, xmmword ptr [rax]
0000000142cfd679  0f294c2440           movaps   xmmword ptr [rsp + 0x40], xmm1
0000000142cfd67e  e84d470200           call     0x142d21dd0
0000000142cfd683  e9c2040000           jmp      0x142cfdb4a
0000000142cfd688  3c02                 cmp      al, 2
0000000142cfd68a  0f85ba040000         jne      0x142cfdb4a
0000000142cfd690  48634124             movsxd   rax, dword ptr [rcx + 0x24]
0000000142cfd694  4d8b9a00030000       mov      r11, qword ptr [r10 + 0x300]
0000000142cfd69b  4c8d0480             lea      r8, [rax + rax*4]
0000000142cfd69f  49c1e004             shl      r8, 4
0000000142cfd6a3  4d03c3               add      r8, r11
0000000142cfd6a6  84d2                 test     dl, dl
0000000142cfd6a8  0f85e0000000         jne      0x142cfd78e
0000000142cfd6ae  498b82d0020000       mov      rax, qword ptr [r10 + 0x2d0]
0000000142cfd6b5  498bd7               mov      rdx, r15
0000000142cfd6b8  49634924             movsxd   rcx, dword ptr [r9 + 0x24]
0000000142cfd6bc  4c8d4c2440           lea      r9, [rsp + 0x40]
0000000142cfd6c1  48c1e105             shl      rcx, 5
0000000142cfd6c5  0f102401             movups   xmm4, xmmword ptr [rcx + rax]
0000000142cfd6c9  f30f10740110         movss    xmm6, dword ptr [rcx + rax + 0x10]
0000000142cfd6cf  0f28cc               movaps   xmm1, xmm4
0000000142cfd6d2  488b85b0000000       mov      rax, qword ptr [rbp + 0xb0]
0000000142cfd6d9  488bcb               mov      rcx, rbx
0000000142cfd6dc  0fc6ccc9             shufps   xmm1, xmm4, 0xc9
0000000142cfd6e0  f30f11742450         movss    dword ptr [rsp + 0x50], xmm6
0000000142cfd6e6  c7442454ffffffff     mov      dword ptr [rsp + 0x54], 0xffffffff
0000000142cfd6ee  0f105010             movups   xmm2, xmmword ptr [rax + 0x10]
0000000142cfd6f2  0f59ca               mulps    xmm1, xmm2
0000000142cfd6f5  0f28da               movaps   xmm3, xmm2
0000000142cfd6f8  0fc6dac9             shufps   xmm3, xmm2, 0xc9
0000000142cfd6fc  0f28c3               movaps   xmm0, xmm3
0000000142cfd6ff  0f59c4               mulps    xmm0, xmm4
0000000142cfd702  0f5cc8               subps    xmm1, xmm0
0000000142cfd705  0f28c2               movaps   xmm0, xmm2
0000000142cfd708  0fc6c2ff             shufps   xmm0, xmm2, 0xff
0000000142cfd70c  0f59c4               mulps    xmm0, xmm4
0000000142cfd70f  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cfd713  0f58c1               addps    xmm0, xmm1
0000000142cfd716  0f28e8               movaps   xmm5, xmm0
0000000142cfd719  0fc6e8c9             shufps   xmm5, xmm0, 0xc9
0000000142cfd71d  0f59c3               mulps    xmm0, xmm3
0000000142cfd720  0f59ea               mulps    xmm5, xmm2
0000000142cfd723  0f105710             movups   xmm2, xmmword ptr [rdi + 0x10]
0000000142cfd727  0f28da               movaps   xmm3, xmm2
0000000142cfd72a  0fc6daff             shufps   xmm3, xmm2, 0xff
0000000142cfd72e  0f5ce8               subps    xmm5, xmm0
0000000142cfd731  0fc6edc9             shufps   xmm5, xmm5, 0xc9
0000000142cfd735  0f58ed               addps    xmm5, xmm5
0000000142cfd738  0f58ec               addps    xmm5, xmm4
0000000142cfd73b  0f28e2               movaps   xmm4, xmm2
0000000142cfd73e  0fc6e2c9             shufps   xmm4, xmm2, 0xc9
0000000142cfd742  0f5828               addps    xmm5, xmmword ptr [rax]
0000000142cfd745  0f5c2f               subps    xmm5, xmmword ptr [rdi]
0000000142cfd748  0f59dd               mulps    xmm3, xmm5
0000000142cfd74b  0f28c5               movaps   xmm0, xmm5
0000000142cfd74e  0fc6c5c9             shufps   xmm0, xmm5, 0xc9
0000000142cfd752  0f28cd               movaps   xmm1, xmm5
0000000142cfd755  0f59c2               mulps    xmm0, xmm2
0000000142cfd758  0f59cc               mulps    xmm1, xmm4
0000000142cfd75b  0f5cc8               subps    xmm1, xmm0
0000000142cfd75e  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cfd762  0f58d9               addps    xmm3, xmm1
0000000142cfd765  0f28c3               movaps   xmm0, xmm3
0000000142cfd768  0fc6c3c9             shufps   xmm0, xmm3, 0xc9
0000000142cfd76c  0f59dc               mulps    xmm3, xmm4
0000000142cfd76f  0f59c2               mulps    xmm0, xmm2
0000000142cfd772  0f5cd8               subps    xmm3, xmm0
0000000142cfd775  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142cfd779  0f58db               addps    xmm3, xmm3
0000000142cfd77c  0f58dd               addps    xmm3, xmm5
0000000142cfd77f  0f295c2440           movaps   xmmword ptr [rsp + 0x40], xmm3
0000000142cfd784  e8f74e0200           call     0x142d22680
0000000142cfd789  e9e3020000           jmp      0x142cfda71
0000000142cfd78e  80fa01               cmp      dl, 1
0000000142cfd791  0f85df010000         jne      0x142cfd976
0000000142cfd797  0f107f10             movups   xmm7, xmmword ptr [rdi + 0x10]
0000000142cfd79b  498b8ae8020000       mov      rcx, qword ptr [r10 + 0x2e8]
0000000142cfd7a2  0f28e7               movaps   xmm4, xmm7
0000000142cfd7a5  49634124             movsxd   rax, dword ptr [r9 + 0x24]
0000000142cfd7a9  440f299424e0000000   movaps   xmmword ptr [rsp + 0xe0], xmm10
0000000142cfd7b2  440f299c24d0000000   movaps   xmmword ptr [rsp + 0xd0], xmm11
0000000142cfd7bb  440f28df             movaps   xmm11, xmm7
0000000142cfd7bf  440f29a424c0000000   movaps   xmmword ptr [rsp + 0xc0], xmm12
0000000142cfd7c8  488d1440             lea      rdx, [rax + rax*2]
0000000142cfd7cc  440fc6dfc9           shufps   xmm11, xmm7, 0xc9
0000000142cfd7d1  488b85b0000000       mov      rax, qword ptr [rbp + 0xb0]
0000000142cfd7d8  4803d2               add      rdx, rdx
0000000142cfd7db  0fc6e7ff             shufps   xmm4, xmm7, 0xff
0000000142cfd7df  440f29ac24b0000000   movaps   xmmword ptr [rsp + 0xb0], xmm13
0000000142cfd7e8  440f104010           movups   xmm8, xmmword ptr [rax + 0x10]
0000000142cfd7ed  0f1054d110           movups   xmm2, xmmword ptr [rcx + rdx*8 + 0x10]
0000000142cfd7f2  450f28c8             movaps   xmm9, xmm8
0000000142cfd7f6  f3440f106cd120       movss    xmm13, dword ptr [rcx + rdx*8 + 0x20]
0000000142cfd7fd  0f28ca               movaps   xmm1, xmm2
0000000142cfd800  0fc6cac9             shufps   xmm1, xmm2, 0xc9
0000000142cfd804  410f28d8             movaps   xmm3, xmm8
0000000142cfd808  410f59c8             mulps    xmm1, xmm8
0000000142cfd80c  410fc6d8ff           shufps   xmm3, xmm8, 0xff
0000000142cfd811  450fc6c8c9           shufps   xmm9, xmm8, 0xc9
0000000142cfd816  410f28c1             movaps   xmm0, xmm9
0000000142cfd81a  0f59c2               mulps    xmm0, xmm2
0000000142cfd81d  0f5cc8               subps    xmm1, xmm0
0000000142cfd820  0f28c3               movaps   xmm0, xmm3
0000000142cfd823  0f59c2               mulps    xmm0, xmm2
0000000142cfd826  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cfd82a  0f58c8               addps    xmm1, xmm0
0000000142cfd82d  440f28e1             movaps   xmm12, xmm1
0000000142cfd831  440fc6e1c9           shufps   xmm12, xmm1, 0xc9
0000000142cfd836  410f59c9             mulps    xmm1, xmm9
0000000142cfd83a  450f59e0             mulps    xmm12, xmm8
0000000142cfd83e  440f5ce1             subps    xmm12, xmm1
0000000142cfd842  450fc6e4c9           shufps   xmm12, xmm12, 0xc9
0000000142cfd847  450f58e4             addps    xmm12, xmm12
0000000142cfd84b  440f58e2             addps    xmm12, xmm2
0000000142cfd84f  0f1014d1             movups   xmm2, xmmword ptr [rcx + rdx*8]
0000000142cfd853  0f59da               mulps    xmm3, xmm2
0000000142cfd856  0f28ca               movaps   xmm1, xmm2
0000000142cfd859  0fc6cac9             shufps   xmm1, xmm2, 0xc9
0000000142cfd85d  410f59c8             mulps    xmm1, xmm8
0000000142cfd861  440f5820             addps    xmm12, xmmword ptr [rax]
0000000142cfd865  440f5c27             subps    xmm12, xmmword ptr [rdi]
0000000142cfd869  410f28c4             movaps   xmm0, xmm12
0000000142cfd86d  450f28d4             movaps   xmm10, xmm12
0000000142cfd871  410fc6c4c9           shufps   xmm0, xmm12, 0xc9
0000000142cfd876  0f59c7               mulps    xmm0, xmm7
0000000142cfd879  450f59d3             mulps    xmm10, xmm11
0000000142cfd87d  440f5cd0             subps    xmm10, xmm0
0000000142cfd881  410f28c4             movaps   xmm0, xmm12
0000000142cfd885  0f59c4               mulps    xmm0, xmm4
0000000142cfd888  450fc6d2c9           shufps   xmm10, xmm10, 0xc9
0000000142cfd88d  440f58d0             addps    xmm10, xmm0
0000000142cfd891  410f28c2             movaps   xmm0, xmm10
0000000142cfd895  410fc6c2c9           shufps   xmm0, xmm10, 0xc9
0000000142cfd89a  0f59c7               mulps    xmm0, xmm7
0000000142cfd89d  450f59d3             mulps    xmm10, xmm11
0000000142cfd8a1  440f5cd0             subps    xmm10, xmm0
0000000142cfd8a5  410f28c1             movaps   xmm0, xmm9
0000000142cfd8a9  0f59c2               mulps    xmm0, xmm2
0000000142cfd8ac  450fc6d2c9           shufps   xmm10, xmm10, 0xc9
0000000142cfd8b1  0f5cc8               subps    xmm1, xmm0
0000000142cfd8b4  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cfd8b8  0f58cb               addps    xmm1, xmm3
0000000142cfd8bb  0f28d9               movaps   xmm3, xmm1
0000000142cfd8be  0fc6d9c9             shufps   xmm3, xmm1, 0xc9
0000000142cfd8c2  410f59d8             mulps    xmm3, xmm8
0000000142cfd8c6  410f59c9             mulps    xmm1, xmm9
0000000142cfd8ca  0f5cd9               subps    xmm3, xmm1
0000000142cfd8cd  410f28cb             movaps   xmm1, xmm11
0000000142cfd8d1  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142cfd8d5  0f58db               addps    xmm3, xmm3
0000000142cfd8d8  0f58da               addps    xmm3, xmm2
0000000142cfd8db  0f5818               addps    xmm3, xmmword ptr [rax]
0000000142cfd8de  0f5c1f               subps    xmm3, xmmword ptr [rdi]
0000000142cfd8e1  0f28c3               movaps   xmm0, xmm3
0000000142cfd8e4  0fc6c3c9             shufps   xmm0, xmm3, 0xc9
0000000142cfd8e8  0f59c7               mulps    xmm0, xmm7
0000000142cfd8eb  0f59cb               mulps    xmm1, xmm3
0000000142cfd8ee  450f58d2             addps    xmm10, xmm10
0000000142cfd8f2  4c8d4c2440           lea      r9, [rsp + 0x40]
0000000142cfd8f7  498bd7               mov      rdx, r15
0000000142cfd8fa  0f59e3               mulps    xmm4, xmm3
0000000142cfd8fd  488bcb               mov      rcx, rbx
0000000142cfd900  c7442464ffffffff     mov      dword ptr [rsp + 0x64], 0xffffffff
0000000142cfd908  f3440f116c2460       movss    dword ptr [rsp + 0x60], xmm13
0000000142cfd90f  0f5cc8               subps    xmm1, xmm0
0000000142cfd912  450f58d4             addps    xmm10, xmm12
0000000142cfd916  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cfd91a  0f58cc               addps    xmm1, xmm4
0000000142cfd91d  440f29542450         movaps   xmmword ptr [rsp + 0x50], xmm10
0000000142cfd923  440f59d9             mulps    xmm11, xmm1
0000000142cfd927  0f28c1               movaps   xmm0, xmm1
0000000142cfd92a  0fc6c1c9             shufps   xmm0, xmm1, 0xc9
0000000142cfd92e  0f59c7               mulps    xmm0, xmm7
0000000142cfd931  440f5cd8             subps    xmm11, xmm0
0000000142cfd935  450fc6dbc9           shufps   xmm11, xmm11, 0xc9
0000000142cfd93a  450f58db             addps    xmm11, xmm11
0000000142cfd93e  440f58db             addps    xmm11, xmm3
0000000142cfd942  440f295c2440         movaps   xmmword ptr [rsp + 0x40], xmm11
0000000142cfd948  e8035d0200           call     0x142d23650
0000000142cfd94d  440f28ac24b0000000   movaps   xmm13, xmmword ptr [rsp + 0xb0]
0000000142cfd956  440f28a424c0000000   movaps   xmm12, xmmword ptr [rsp + 0xc0]
0000000142cfd95f  440f289c24d0000000   movaps   xmm11, xmmword ptr [rsp + 0xd0]
0000000142cfd968  440f289424e0000000   movaps   xmm10, xmmword ptr [rsp + 0xe0]
0000000142cfd971  e9fb000000           jmp      0x142cfda71
0000000142cfd976  80fa02               cmp      dl, 2
0000000142cfd979  0f85f2000000         jne      0x142cfda71
0000000142cfd97f  49634124             movsxd   rax, dword ptr [r9 + 0x24]
0000000142cfd983  4c8d0c80             lea      r9, [rax + rax*4]
0000000142cfd987  49c1e104             shl      r9, 4
0000000142cfd98b  4d03cb               add      r9, r11
0000000142cfd98e  4438a5b8000000       cmp      byte ptr [rbp + 0xb8], r12b
0000000142cfd995  7404                 je       0x142cfd99b
0000000142cfd997  45886606             mov      byte ptr [r14 + 6], r12b
0000000142cfd99b  488b85b0000000       mov      rax, qword ptr [rbp + 0xb0]
0000000142cfd9a2  498bd6               mov      rdx, r14
0000000142cfd9a5  660f6f2da3334100     movdqa   xmm5, xmmword ptr [rip + 0x4133a3]
0000000142cfd9ad  488bcb               mov      rcx, rbx
0000000142cfd9b0  0f576f10             xorps    xmm5, xmmword ptr [rdi + 0x10]
0000000142cfd9b4  0f28d5               movaps   xmm2, xmm5
0000000142cfd9b7  0f106010             movups   xmm4, xmmword ptr [rax + 0x10]
0000000142cfd9bb  0f1018               movups   xmm3, xmmword ptr [rax]
0000000142cfd9be  488d442440           lea      rax, [rsp + 0x40]
0000000142cfd9c3  0f5c1f               subps    xmm3, xmmword ptr [rdi]
0000000142cfd9c6  0fc6d5c9             shufps   xmm2, xmm5, 0xc9
0000000142cfd9ca  0f28c2               movaps   xmm0, xmm2
0000000142cfd9cd  4889442420           mov      qword ptr [rsp + 0x20], rax
0000000142cfd9d2  0f59c3               mulps    xmm0, xmm3
0000000142cfd9d5  0f28cb               movaps   xmm1, xmm3
0000000142cfd9d8  0fc6cbc9             shufps   xmm1, xmm3, 0xc9
0000000142cfd9dc  0f59cd               mulps    xmm1, xmm5
0000000142cfd9df  0f5cc8               subps    xmm1, xmm0
0000000142cfd9e2  0f28c5               movaps   xmm0, xmm5
0000000142cfd9e5  0fc6c5ff             shufps   xmm0, xmm5, 0xff
0000000142cfd9e9  0f59c3               mulps    xmm0, xmm3
0000000142cfd9ec  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cfd9f0  0f58c1               addps    xmm0, xmm1
0000000142cfd9f3  0f28c8               movaps   xmm1, xmm0
0000000142cfd9f6  0fc6c8c9             shufps   xmm1, xmm0, 0xc9
0000000142cfd9fa  0f59cd               mulps    xmm1, xmm5
0000000142cfd9fd  0f59c2               mulps    xmm0, xmm2
0000000142cfda00  0f28d5               movaps   xmm2, xmm5
0000000142cfda03  0fc6d54e             shufps   xmm2, xmm5, 0x4e
0000000142cfda07  0f571552334100       xorps    xmm2, xmmword ptr [rip + 0x413352]
0000000142cfda0e  0f5cc8               subps    xmm1, xmm0
0000000142cfda11  0f28c4               movaps   xmm0, xmm4
0000000142cfda14  0fc6c400             shufps   xmm0, xmm4, 0
0000000142cfda18  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cfda1c  0f58c9               addps    xmm1, xmm1
0000000142cfda1f  0f58cb               addps    xmm1, xmm3
0000000142cfda22  0f28dd               movaps   xmm3, xmm5
0000000142cfda25  0fc6dd1b             shufps   xmm3, xmm5, 0x1b
0000000142cfda29  0f571d40334100       xorps    xmm3, xmmword ptr [rip + 0x413340]
0000000142cfda30  0f59d8               mulps    xmm3, xmm0
0000000142cfda33  0f28c4               movaps   xmm0, xmm4
0000000142cfda36  0f294c2440           movaps   xmmword ptr [rsp + 0x40], xmm1
0000000142cfda3b  0f28cc               movaps   xmm1, xmm4
0000000142cfda3e  0fc6ccff             shufps   xmm1, xmm4, 0xff
0000000142cfda42  0f59cd               mulps    xmm1, xmm5
0000000142cfda45  0fc6c455             shufps   xmm0, xmm4, 0x55
0000000142cfda49  0fc6edb1             shufps   xmm5, xmm5, 0xb1
0000000142cfda4d  0f572d8c862800       xorps    xmm5, xmmword ptr [rip + 0x28868c]
0000000142cfda54  0f58d9               addps    xmm3, xmm1
0000000142cfda57  0f59d0               mulps    xmm2, xmm0
0000000142cfda5a  0fc6e4aa             shufps   xmm4, xmm4, 0xaa
0000000142cfda5e  0f59ec               mulps    xmm5, xmm4
0000000142cfda61  0f58da               addps    xmm3, xmm2
0000000142cfda64  0f58dd               addps    xmm3, xmm5
0000000142cfda67  0f295c2450           movaps   xmmword ptr [rsp + 0x50], xmm3
0000000142cfda6c  e8bf7a0200           call     0x142d25530
0000000142cfda71  418bd4               mov      edx, r12d
0000000142cfda74  66443ba3f6000000     cmp      r12w, word ptr [rbx + 0xf6]
0000000142cfda7c  7d75                 jge      0x142cfdaf3
0000000142cfda7e  488bcb               mov      rcx, rbx
0000000142cfda81  0f1f4000             nop      dword ptr [rax]
0000000142cfda85  6666660f1f840000000000 nop      word ptr [rax + rax]
0000000142cfda90  0f105710             movups   xmm2, xmmword ptr [rdi + 0x10]
0000000142cfda94  ffc2                 inc      edx
0000000142cfda96  0f1021               movups   xmm4, xmmword ptr [rcx]
0000000142cfda99  0f28da               movaps   xmm3, xmm2
0000000142cfda9c  0fc6dac9             shufps   xmm3, xmm2, 0xc9
0000000142cfdaa0  0f28cc               movaps   xmm1, xmm4
0000000142cfdaa3  0fc6ccc9             shufps   xmm1, xmm4, 0xc9
0000000142cfdaa7  0f28c3               movaps   xmm0, xmm3
0000000142cfdaaa  0f59ca               mulps    xmm1, xmm2
0000000142cfdaad  0f59c4               mulps    xmm0, xmm4
0000000142cfdab0  0f5cc8               subps    xmm1, xmm0
0000000142cfdab3  0f28c2               movaps   xmm0, xmm2
0000000142cfdab6  0fc6c2ff             shufps   xmm0, xmm2, 0xff
0000000142cfdaba  0f59c4               mulps    xmm0, xmm4
0000000142cfdabd  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cfdac1  0f58c1               addps    xmm0, xmm1
0000000142cfdac4  0f28c8               movaps   xmm1, xmm0
0000000142cfdac7  0fc6c8c9             shufps   xmm1, xmm0, 0xc9
0000000142cfdacb  0f59ca               mulps    xmm1, xmm2
0000000142cfdace  0f59c3               mulps    xmm0, xmm3
0000000142cfdad1  0f5cc8               subps    xmm1, xmm0
0000000142cfdad4  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cfdad8  0f58c9               addps    xmm1, xmm1
0000000142cfdadb  0f58cc               addps    xmm1, xmm4
0000000142cfdade  0f580f               addps    xmm1, xmmword ptr [rdi]
0000000142cfdae1  0f1109               movups   xmmword ptr [rcx], xmm1
0000000142cfdae4  4883c130             add      rcx, 0x30
0000000142cfdae8  0fbf83f6000000       movsx    eax, word ptr [rbx + 0xf6]
0000000142cfdaef  3bd0                 cmp      edx, eax
0000000142cfdaf1  7c9d                 jl       0x142cfda90
0000000142cfdaf3  0f105710             movups   xmm2, xmmword ptr [rdi + 0x10]
0000000142cfdaf7  0f10a3c0000000       movups   xmm4, xmmword ptr [rbx + 0xc0]
0000000142cfdafe  0f28da               movaps   xmm3, xmm2
0000000142cfdb01  0fc6dac9             shufps   xmm3, xmm2, 0xc9
0000000142cfdb05  0f28cc               movaps   xmm1, xmm4
0000000142cfdb08  0fc6ccc9             shufps   xmm1, xmm4, 0xc9
0000000142cfdb0c  0f28c3               movaps   xmm0, xmm3
0000000142cfdb0f  0f59ca               mulps    xmm1, xmm2
0000000142cfdb12  0f59c4               mulps    xmm0, xmm4
0000000142cfdb15  0f5cc8               subps    xmm1, xmm0
0000000142cfdb18  0f28c2               movaps   xmm0, xmm2
0000000142cfdb1b  0fc6c2ff             shufps   xmm0, xmm2, 0xff
0000000142cfdb1f  0f59c4               mulps    xmm0, xmm4
0000000142cfdb22  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cfdb26  0f58c1               addps    xmm0, xmm1
0000000142cfdb29  0f28c8               movaps   xmm1, xmm0
0000000142cfdb2c  0fc6c8c9             shufps   xmm1, xmm0, 0xc9
0000000142cfdb30  0f59ca               mulps    xmm1, xmm2
0000000142cfdb33  0f59c3               mulps    xmm0, xmm3
0000000142cfdb36  0f5cc8               subps    xmm1, xmm0
0000000142cfdb39  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cfdb3d  0f58c9               addps    xmm1, xmm1
0000000142cfdb40  0f58cc               addps    xmm1, xmm4
0000000142cfdb43  0f118bc0000000       movups   xmmword ptr [rbx + 0xc0], xmm1
0000000142cfdb4a  440f28842400010000   movaps   xmm8, xmmword ptr [rsp + 0x100]
0000000142cfdb53  0f28bc2410010000     movaps   xmm7, xmmword ptr [rsp + 0x110]
0000000142cfdb5b  0f28b42420010000     movaps   xmm6, xmmword ptr [rsp + 0x120]
0000000142cfdb63  440f288c24f0000000   movaps   xmm9, xmmword ptr [rsp + 0xf0]
0000000142cfdb6c  4c8bbc2430010000     mov      r15, qword ptr [rsp + 0x130]
0000000142cfdb74  4c8bb42438010000     mov      r14, qword ptr [rsp + 0x138]
0000000142cfdb7c  488bbc2440010000     mov      rdi, qword ptr [rsp + 0x140]
0000000142cfdb84  4489642430           mov      dword ptr [rsp + 0x30], r12d
0000000142cfdb89  664439a3f6000000     cmp      word ptr [rbx + 0xf6], r12w
0000000142cfdb91  0f8eb8000000         jle      0x142cfdc4f
0000000142cfdb97  0f1086d0000000       movups   xmm0, xmmword ptr [rsi + 0xd0]
0000000142cfdb9e  4c8d431c             lea      r8, [rbx + 0x1c]
0000000142cfdba2  0f1183d0000000       movups   xmmword ptr [rbx + 0xd0], xmm0
0000000142cfdba9  458bdc               mov      r11d, r12d
0000000142cfdbac  0f108ee0000000       movups   xmm1, xmmword ptr [rsi + 0xe0]
0000000142cfdbb3  0f118be0000000       movups   xmmword ptr [rbx + 0xe0], xmm1
0000000142cfdbba  0f57c9               xorps    xmm1, xmm1
0000000142cfdbbd  8b86f0000000         mov      eax, dword ptr [rsi + 0xf0]
0000000142cfdbc3  8983f0000000         mov      dword ptr [rbx + 0xf0], eax
0000000142cfdbc9  0f1f8000000000       nop      dword ptr [rax]
0000000142cfdbd0  440fbf8ef6000000     movsx    r9d, word ptr [rsi + 0xf6]
0000000142cfdbd8  418bd4               mov      edx, r12d
0000000142cfdbdb  4d8b50f4             mov      r10, qword ptr [r8 - 0xc]
0000000142cfdbdf  498bcc               mov      rcx, r12
0000000142cfdbe2  4585c9               test     r9d, r9d
0000000142cfdbe5  7e24                 jle      0x142cfdc0b
0000000142cfdbe7  488bc6               mov      rax, rsi
0000000142cfdbea  660f1f440000         nop      word ptr [rax + rax]
0000000142cfdbf0  807c0c3001           cmp      byte ptr [rsp + rcx + 0x30], 1
0000000142cfdbf5  7406                 je       0x142cfdbfd
0000000142cfdbf7  4c395010             cmp      qword ptr [rax + 0x10], r10
0000000142cfdbfb  7442                 je       0x142cfdc3f
0000000142cfdbfd  ffc2                 inc      edx
0000000142cfdbff  48ffc1               inc      rcx
0000000142cfdc02  4883c030             add      rax, 0x30
0000000142cfdc06  413bd1               cmp      edx, r9d
0000000142cfdc09  7ce5                 jl       0x142cfdbf0
0000000142cfdc0b  41b901000000         mov      r9d, 1
0000000142cfdc11  0f28c1               movaps   xmm0, xmm1
0000000142cfdc14  498bc0               mov      rax, r8
0000000142cfdc17  498bc8               mov      rcx, r8
0000000142cfdc1a  ba06000000           mov      edx, 6
0000000142cfdc1f  41ffc3               inc      r11d
0000000142cfdc22  4983c030             add      r8, 0x30
0000000142cfdc26  f30f1100             movss    dword ptr [rax], xmm0
0000000142cfdc2a  6644890c0a           mov      word ptr [rdx + rcx], r9w
0000000142cfdc2f  0fbf83f6000000       movsx    eax, word ptr [rbx + 0xf6]
0000000142cfdc36  443bd8               cmp      r11d, eax
0000000142cfdc39  7c95                 jl       0x142cfdbd0
0000000142cfdc3b  b001                 mov      al, 1
0000000142cfdc3d  eb12                 jmp      0x142cfdc51
0000000142cfdc3f  f30f10401c           movss    xmm0, dword ptr [rax + 0x1c]
0000000142cfdc44  450fb7cc             movzx    r9d, r12w
0000000142cfdc48  c6440c3001           mov      byte ptr [rsp + rcx + 0x30], 1
0000000142cfdc4d  ebc5                 jmp      0x142cfdc14
0000000142cfdc4f  32c0                 xor      al, al
0000000142cfdc51  488b4da0             mov      rcx, qword ptr [rbp - 0x60]
0000000142cfdc55  4833cc               xor      rcx, rsp
0000000142cfdc58  e8e3609cff           call     0x1426c3d40
0000000142cfdc5d  4881c448010000       add      rsp, 0x148
0000000142cfdc64  415c                 pop      r12
0000000142cfdc66  5e                   pop      rsi
0000000142cfdc67  5b                   pop      rbx
0000000142cfdc68  5d                   pop      rbp
0000000142cfdc69  c3                   ret      
