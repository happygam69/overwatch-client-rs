; 0x142cfb4e0..0x142cfc088 linear .pdata disassembly
0000000142cfb4e0  488bc4               mov      rax, rsp
0000000142cfb4e3  55                   push     rbp
0000000142cfb4e4  53                   push     rbx
0000000142cfb4e5  56                   push     rsi
0000000142cfb4e6  57                   push     rdi
0000000142cfb4e7  4154                 push     r12
0000000142cfb4e9  4155                 push     r13
0000000142cfb4eb  4156                 push     r14
0000000142cfb4ed  4157                 push     r15
0000000142cfb4ef  488da8d8fcffff       lea      rbp, [rax - 0x328]
0000000142cfb4f6  4881ece8030000       sub      rsp, 0x3e8
0000000142cfb4fd  0f2970a8             movaps   xmmword ptr [rax - 0x58], xmm6
0000000142cfb501  0f297898             movaps   xmmword ptr [rax - 0x68], xmm7
0000000142cfb505  440f294088           movaps   xmmword ptr [rax - 0x78], xmm8
0000000142cfb50a  440f298878ffffff     movaps   xmmword ptr [rax - 0x88], xmm9
0000000142cfb512  440f299068ffffff     movaps   xmmword ptr [rax - 0x98], xmm10
0000000142cfb51a  440f299858ffffff     movaps   xmmword ptr [rax - 0xa8], xmm11
0000000142cfb522  440f29a048ffffff     movaps   xmmword ptr [rax - 0xb8], xmm12
0000000142cfb52a  440f29a838ffffff     movaps   xmmword ptr [rax - 0xc8], xmm13
0000000142cfb532  440f29b028ffffff     movaps   xmmword ptr [rax - 0xd8], xmm14
0000000142cfb53a  488b05ffa9dc00       mov      rax, qword ptr [rip + 0xdca9ff]
0000000142cfb541  4833c4               xor      rax, rsp
0000000142cfb544  48898530020000       mov      qword ptr [rbp + 0x230], rax
0000000142cfb54b  4d8b90b8020000       mov      r10, qword ptr [r8 + 0x2b8]
0000000142cfb552  4d8bd9               mov      r11, r9
0000000142cfb555  4c8b8d60030000       mov      r9, qword ptr [rbp + 0x360]
0000000142cfb55c  4c8bfa               mov      r15, rdx
0000000142cfb55f  488bb558030000       mov      rsi, qword ptr [rbp + 0x358]
0000000142cfb566  4d8be8               mov      r13, r8
0000000142cfb569  488b9d50030000       mov      rbx, qword ptr [rbp + 0x350]
0000000142cfb570  4d8bc3               mov      r8, r11
0000000142cfb573  49634314             movsxd   rax, dword ptr [r11 + 0x14]
0000000142cfb577  4c8bf1               mov      r14, rcx
0000000142cfb57a  488d1440             lea      rdx, [rax + rax*2]
0000000142cfb57e  49634320             movsxd   rax, dword ptr [r11 + 0x20]
0000000142cfb582  48c1e206             shl      rdx, 6
0000000142cfb586  488d3c40             lea      rdi, [rax + rax*2]
0000000142cfb58a  420fb6441220         movzx    eax, byte ptr [rdx + r10 + 0x20]
0000000142cfb590  88442420             mov      byte ptr [rsp + 0x20], al
0000000142cfb594  428b441224           mov      eax, dword ptr [rdx + r10 + 0x24]
0000000142cfb599  498bd5               mov      rdx, r13
0000000142cfb59c  48c1e706             shl      rdi, 6
0000000142cfb5a0  4903fa               add      rdi, r10
0000000142cfb5a3  89442424             mov      dword ptr [rsp + 0x24], eax
0000000142cfb5a7  e8f4150000           call     0x142cfcba0
0000000142cfb5ac  0f28054d942800       movaps   xmm0, xmmword ptr [rip + 0x28944d]
0000000142cfb5b3  488d9510020000       lea      rdx, [rbp + 0x210]
0000000142cfb5ba  498b4638             mov      rax, qword ptr [r14 + 0x38]
0000000142cfb5be  33c9                 xor      ecx, ecx
0000000142cfb5c0  48898d10010000       mov      qword ptr [rbp + 0x110], rcx
0000000142cfb5c7  4d8bc5               mov      r8, r13
0000000142cfb5ca  898d18010000         mov      dword ptr [rbp + 0x118], ecx
0000000142cfb5d0  48898d30010000       mov      qword ptr [rbp + 0x130], rcx
0000000142cfb5d7  898d38010000         mov      dword ptr [rbp + 0x138], ecx
0000000142cfb5dd  488bcf               mov      rcx, rdi
0000000142cfb5e0  4889442430           mov      qword ptr [rsp + 0x30], rax
0000000142cfb5e5  0f298520010000       movaps   xmmword ptr [rbp + 0x120], xmm0
0000000142cfb5ec  0f298540010000       movaps   xmmword ptr [rbp + 0x140], xmm0
0000000142cfb5f3  e858d3fbff           call     0x142cb8950
0000000142cfb5f8  440f106b40           movups   xmm13, xmmword ptr [rbx + 0x40]
0000000142cfb5fd  450f57db             xorps    xmm11, xmm11
0000000142cfb601  0f106320             movups   xmm4, xmmword ptr [rbx + 0x20]
0000000142cfb605  450f28cd             movaps   xmm9, xmm13
0000000142cfb609  0f104b10             movups   xmm1, xmmword ptr [rbx + 0x10]
0000000142cfb60d  0f28dc               movaps   xmm3, xmm4
0000000142cfb610  0f1000               movups   xmm0, xmmword ptr [rax]
0000000142cfb613  450f28c5             movaps   xmm8, xmm13
0000000142cfb617  0f298530010000       movaps   xmmword ptr [rbp + 0x130], xmm0
0000000142cfb61e  440f105010           movups   xmm10, xmmword ptr [rax + 0x10]
0000000142cfb623  0f1003               movups   xmm0, xmmword ptr [rbx]
0000000142cfb626  0f298d60010000       movaps   xmmword ptr [rbp + 0x160], xmm1
0000000142cfb62d  0f104b30             movups   xmm1, xmmword ptr [rbx + 0x30]
0000000142cfb631  0f298550010000       movaps   xmmword ptr [rbp + 0x150], xmm0
0000000142cfb638  0f104320             movups   xmm0, xmmword ptr [rbx + 0x20]
0000000142cfb63c  0f298d80010000       movaps   xmmword ptr [rbp + 0x180], xmm1
0000000142cfb643  0f104b50             movups   xmm1, xmmword ptr [rbx + 0x50]
0000000142cfb647  0f298570010000       movaps   xmmword ptr [rbp + 0x170], xmm0
0000000142cfb64e  0f104340             movups   xmm0, xmmword ptr [rbx + 0x40]
0000000142cfb652  0f298da0010000       movaps   xmmword ptr [rbp + 0x1a0], xmm1
0000000142cfb659  0f104e10             movups   xmm1, xmmword ptr [rsi + 0x10]
0000000142cfb65d  0f298590010000       movaps   xmmword ptr [rbp + 0x190], xmm0
0000000142cfb664  0f1006               movups   xmm0, xmmword ptr [rsi]
0000000142cfb667  0f298dc0010000       movaps   xmmword ptr [rbp + 0x1c0], xmm1
0000000142cfb66e  0f104e30             movups   xmm1, xmmword ptr [rsi + 0x30]
0000000142cfb672  0f2985b0010000       movaps   xmmword ptr [rbp + 0x1b0], xmm0
0000000142cfb679  0f104620             movups   xmm0, xmmword ptr [rsi + 0x20]
0000000142cfb67d  0f298de0010000       movaps   xmmword ptr [rbp + 0x1e0], xmm1
0000000142cfb684  0f104e50             movups   xmm1, xmmword ptr [rsi + 0x50]
0000000142cfb688  0f2985d0010000       movaps   xmmword ptr [rbp + 0x1d0], xmm0
0000000142cfb68f  0f104640             movups   xmm0, xmmword ptr [rsi + 0x40]
0000000142cfb693  0f298d00020000       movaps   xmmword ptr [rbp + 0x200], xmm1
0000000142cfb69a  410f28cd             movaps   xmm1, xmm13
0000000142cfb69e  440f299540010000     movaps   xmmword ptr [rbp + 0x140], xmm10
0000000142cfb6a6  f3440f5c15659a2800   subss    xmm10, dword ptr [rip + 0x289a65]
0000000142cfb6af  0f2985f0010000       movaps   xmmword ptr [rbp + 0x1f0], xmm0
0000000142cfb6b6  0f28c4               movaps   xmm0, xmm4
0000000142cfb6b9  450fc6cdc9           shufps   xmm9, xmm13, 0xc9
0000000142cfb6be  0fc6dcc9             shufps   xmm3, xmm4, 0xc9
0000000142cfb6c2  410f59c1             mulps    xmm0, xmm9
0000000142cfb6c6  f3450f5fd3           maxss    xmm10, xmm11
0000000142cfb6cb  0f59cb               mulps    xmm1, xmm3
0000000142cfb6ce  450fc6c5ff           shufps   xmm8, xmm13, 0xff
0000000142cfb6d3  0f5cc8               subps    xmm1, xmm0
0000000142cfb6d6  440f299510020000     movaps   xmmword ptr [rbp + 0x210], xmm10
0000000142cfb6de  0f106b10             movups   xmm5, xmmword ptr [rbx + 0x10]
0000000142cfb6e2  0f28c4               movaps   xmm0, xmm4
0000000142cfb6e5  440f105640           movups   xmm10, xmmword ptr [rsi + 0x40]
0000000142cfb6ea  0f28d5               movaps   xmm2, xmm5
0000000142cfb6ed  410f59c0             mulps    xmm0, xmm8
0000000142cfb6f1  410f28fa             movaps   xmm7, xmm10
0000000142cfb6f5  440f106330           movups   xmm12, xmmword ptr [rbx + 0x30]
0000000142cfb6fa  410f28f2             movaps   xmm6, xmm10
0000000142cfb6fe  440f107630           movups   xmm14, xmmword ptr [rsi + 0x30]
0000000142cfb703  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cfb707  0f58c8               addps    xmm1, xmm0
0000000142cfb70a  0fc6d5c9             shufps   xmm2, xmm5, 0xc9
0000000142cfb70e  410fc6fac9           shufps   xmm7, xmm10, 0xc9
0000000142cfb713  410fc6f2ff           shufps   xmm6, xmm10, 0xff
0000000142cfb718  0f296d80             movaps   xmmword ptr [rbp - 0x80], xmm5
0000000142cfb71c  440f295590           movaps   xmmword ptr [rbp - 0x70], xmm10
0000000142cfb721  0f28c1               movaps   xmm0, xmm1
0000000142cfb724  0fc6c1c9             shufps   xmm0, xmm1, 0xc9
0000000142cfb728  410f59c5             mulps    xmm0, xmm13
0000000142cfb72c  410f59c9             mulps    xmm1, xmm9
0000000142cfb730  0f5cc1               subps    xmm0, xmm1
0000000142cfb733  0f28cd               movaps   xmm1, xmm5
0000000142cfb736  0f59cb               mulps    xmm1, xmm3
0000000142cfb739  0fc6c0c9             shufps   xmm0, xmm0, 0xc9
0000000142cfb73d  0f58c0               addps    xmm0, xmm0
0000000142cfb740  0f58c4               addps    xmm0, xmm4
0000000142cfb743  440f5ce0             subps    xmm12, xmm0
0000000142cfb747  0f28c4               movaps   xmm0, xmm4
0000000142cfb74a  0f59c2               mulps    xmm0, xmm2
0000000142cfb74d  440f2965e0           movaps   xmmword ptr [rbp - 0x20], xmm12
0000000142cfb752  0f5cc8               subps    xmm1, xmm0
0000000142cfb755  0f28c5               movaps   xmm0, xmm5
0000000142cfb758  0fc6c5ff             shufps   xmm0, xmm5, 0xff
0000000142cfb75c  0f59c4               mulps    xmm0, xmm4
0000000142cfb75f  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cfb763  0f58c1               addps    xmm0, xmm1
0000000142cfb766  0f28c8               movaps   xmm1, xmm0
0000000142cfb769  0fc6c8c9             shufps   xmm1, xmm0, 0xc9
0000000142cfb76d  0f59c2               mulps    xmm0, xmm2
0000000142cfb770  0f59cd               mulps    xmm1, xmm5
0000000142cfb773  0f106e10             movups   xmm5, xmmword ptr [rsi + 0x10]
0000000142cfb777  0f28d5               movaps   xmm2, xmm5
0000000142cfb77a  0f296db0             movaps   xmmword ptr [rbp - 0x50], xmm5
0000000142cfb77e  0fc6d5c9             shufps   xmm2, xmm5, 0xc9
0000000142cfb782  0f5cc8               subps    xmm1, xmm0
0000000142cfb785  0f1003               movups   xmm0, xmmword ptr [rbx]
0000000142cfb788  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cfb78c  0f58c9               addps    xmm1, xmm1
0000000142cfb78f  0f58cc               addps    xmm1, xmm4
0000000142cfb792  0f106620             movups   xmm4, xmmword ptr [rsi + 0x20]
0000000142cfb796  0f28dc               movaps   xmm3, xmm4
0000000142cfb799  0fc6dcc9             shufps   xmm3, xmm4, 0xc9
0000000142cfb79d  0f5cc1               subps    xmm0, xmm1
0000000142cfb7a0  410f28ca             movaps   xmm1, xmm10
0000000142cfb7a4  0f59cb               mulps    xmm1, xmm3
0000000142cfb7a7  0f2945f0             movaps   xmmword ptr [rbp - 0x10], xmm0
0000000142cfb7ab  0f28c4               movaps   xmm0, xmm4
0000000142cfb7ae  0f59c7               mulps    xmm0, xmm7
0000000142cfb7b1  0f5cc8               subps    xmm1, xmm0
0000000142cfb7b4  0f28c4               movaps   xmm0, xmm4
0000000142cfb7b7  0f59c6               mulps    xmm0, xmm6
0000000142cfb7ba  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cfb7be  0f58c8               addps    xmm1, xmm0
0000000142cfb7c1  0f28c1               movaps   xmm0, xmm1
0000000142cfb7c4  0fc6c1c9             shufps   xmm0, xmm1, 0xc9
0000000142cfb7c8  410f59c2             mulps    xmm0, xmm10
0000000142cfb7cc  0f59cf               mulps    xmm1, xmm7
0000000142cfb7cf  0f5cc1               subps    xmm0, xmm1
0000000142cfb7d2  0f28cd               movaps   xmm1, xmm5
0000000142cfb7d5  0f59cb               mulps    xmm1, xmm3
0000000142cfb7d8  0fc6c0c9             shufps   xmm0, xmm0, 0xc9
0000000142cfb7dc  0f58c0               addps    xmm0, xmm0
0000000142cfb7df  0f58c4               addps    xmm0, xmm4
0000000142cfb7e2  440f5cf0             subps    xmm14, xmm0
0000000142cfb7e6  0f28c4               movaps   xmm0, xmm4
0000000142cfb7e9  0f59c2               mulps    xmm0, xmm2
0000000142cfb7ec  440f297500           movaps   xmmword ptr [rbp], xmm14
0000000142cfb7f1  0f5cc8               subps    xmm1, xmm0
0000000142cfb7f4  0f28c5               movaps   xmm0, xmm5
0000000142cfb7f7  0fc6c5ff             shufps   xmm0, xmm5, 0xff
0000000142cfb7fb  0f59c4               mulps    xmm0, xmm4
0000000142cfb7fe  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cfb802  488d55d0             lea      rdx, [rbp - 0x30]
0000000142cfb806  0f58c1               addps    xmm0, xmm1
0000000142cfb809  4d8bc5               mov      r8, r13
0000000142cfb80c  488bcf               mov      rcx, rdi
0000000142cfb80f  0f28c8               movaps   xmm1, xmm0
0000000142cfb812  0fc6c8c9             shufps   xmm1, xmm0, 0xc9
0000000142cfb816  0f59cd               mulps    xmm1, xmm5
0000000142cfb819  0f59c2               mulps    xmm0, xmm2
0000000142cfb81c  0f5cc8               subps    xmm1, xmm0
0000000142cfb81f  0f1006               movups   xmm0, xmmword ptr [rsi]
0000000142cfb822  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cfb826  0f58c9               addps    xmm1, xmm1
0000000142cfb829  0f58cc               addps    xmm1, xmm4
0000000142cfb82c  0f5cc1               subps    xmm0, xmm1
0000000142cfb82f  0f294510             movaps   xmmword ptr [rbp + 0x10], xmm0
0000000142cfb833  e858d2fbff           call     0x142cb8a90
0000000142cfb838  0f2855d0             movaps   xmm2, xmmword ptr [rbp - 0x30]
0000000142cfb83c  0f28c7               movaps   xmm0, xmm7
0000000142cfb83f  0f59c2               mulps    xmm0, xmm2
0000000142cfb842  0f28ca               movaps   xmm1, xmm2
0000000142cfb845  41c7474001000000     mov      dword ptr [r15 + 0x40], 1
0000000142cfb84d  0fc6cac9             shufps   xmm1, xmm2, 0xc9
0000000142cfb851  410f59ca             mulps    xmm1, xmm10
0000000142cfb855  0f59f2               mulps    xmm6, xmm2
0000000142cfb858  0f5cc8               subps    xmm1, xmm0
0000000142cfb85b  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cfb85f  0f58ce               addps    xmm1, xmm6
0000000142cfb862  0f28d9               movaps   xmm3, xmm1
0000000142cfb865  0fc6d9c9             shufps   xmm3, xmm1, 0xc9
0000000142cfb869  0f59cf               mulps    xmm1, xmm7
0000000142cfb86c  410f59da             mulps    xmm3, xmm10
0000000142cfb870  0f5cd9               subps    xmm3, xmm1
0000000142cfb873  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142cfb877  0f58db               addps    xmm3, xmm3
0000000142cfb87a  0f58da               addps    xmm3, xmm2
0000000142cfb87d  410f58de             addps    xmm3, xmm14
0000000142cfb881  410f5cdc             subps    xmm3, xmm12
0000000142cfb885  0f28c3               movaps   xmm0, xmm3
0000000142cfb888  0f28fb               movaps   xmm7, xmm3
0000000142cfb88b  410f59f9             mulps    xmm7, xmm9
0000000142cfb88f  0fc6c3c9             shufps   xmm0, xmm3, 0xc9
0000000142cfb893  410f59c5             mulps    xmm0, xmm13
0000000142cfb897  0f5cf8               subps    xmm7, xmm0
0000000142cfb89a  0f28c3               movaps   xmm0, xmm3
0000000142cfb89d  410f59c0             mulps    xmm0, xmm8
0000000142cfb8a1  0fc6ffc9             shufps   xmm7, xmm7, 0xc9
0000000142cfb8a5  0f58f8               addps    xmm7, xmm0
0000000142cfb8a8  0f28c7               movaps   xmm0, xmm7
0000000142cfb8ab  0fc6c7c9             shufps   xmm0, xmm7, 0xc9
0000000142cfb8af  410f59f9             mulps    xmm7, xmm9
0000000142cfb8b3  410f59c5             mulps    xmm0, xmm13
0000000142cfb8b7  0f5cf8               subps    xmm7, xmm0
0000000142cfb8ba  0f28053f1a8f00       movaps   xmm0, xmmword ptr [rip + 0x8f1a3f]
0000000142cfb8c1  410f114730           movups   xmmword ptr [r15 + 0x30], xmm0
0000000142cfb8c6  4d636630             movsxd   r12, dword ptr [r14 + 0x30]
0000000142cfb8ca  0fc6ffc9             shufps   xmm7, xmm7, 0xc9
0000000142cfb8ce  0f58ff               addps    xmm7, xmm7
0000000142cfb8d1  0f58fb               addps    xmm7, xmm3
0000000142cfb8d4  0f297c2450           movaps   xmmword ptr [rsp + 0x50], xmm7
0000000142cfb8d9  4d85e4               test     r12, r12
0000000142cfb8dc  0f8e4c070000         jle      0x142cfc02e
0000000142cfb8e2  4863442424           movsxd   rax, dword ptr [rsp + 0x24]
0000000142cfb8e7  4533c9               xor      r9d, r9d
0000000142cfb8ea  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000142cfb8ef  418bf9               mov      edi, r9d
0000000142cfb8f2  f3440f1035b5a84100   movss    xmm14, dword ptr [rip + 0x41a8b5]
0000000142cfb8fb  b9ffff0000           mov      ecx, 0xffff
0000000142cfb900  440f29bc2440030000   movaps   xmmword ptr [rsp + 0x340], xmm15
0000000142cfb909  f3440f103dd2f12700   movss    xmm15, dword ptr [rip + 0x27f1d2]
0000000142cfb912  4c8d3480             lea      r14, [rax + rax*4]
0000000142cfb916  49c1e604             shl      r14, 4
0000000142cfb91a  4883c31a             add      rbx, 0x1a
0000000142cfb91e  6690                 nop      
0000000142cfb920  f0ff058d655a01       lock inc dword ptr [rip + 0x15a658d]
0000000142cfb927  807c242003           cmp      byte ptr [rsp + 0x20], 3
0000000142cfb92c  488d5520             lea      rdx, [rbp + 0x20]
0000000142cfb930  0f2805c9902800       movaps   xmm0, xmmword ptr [rip + 0x2890c9]
0000000142cfb937  448b43e6             mov      r8d, dword ptr [rbx - 0x1a]
0000000142cfb93b  0f294520             movaps   xmmword ptr [rbp + 0x20], xmm0
0000000142cfb93f  0f294530             movaps   xmmword ptr [rbp + 0x30], xmm0
0000000142cfb943  0f294540             movaps   xmmword ptr [rbp + 0x40], xmm0
0000000142cfb947  0f294550             movaps   xmmword ptr [rbp + 0x50], xmm0
0000000142cfb94b  0f294560             movaps   xmmword ptr [rbp + 0x60], xmm0
0000000142cfb94f  0f294570             movaps   xmmword ptr [rbp + 0x70], xmm0
0000000142cfb953  c7859c000000ffffffff mov      dword ptr [rbp + 0x9c], 0xffffffff
0000000142cfb95d  48c78580000000ffffffff mov      qword ptr [rbp + 0x80], 0xffffffffffffffff
0000000142cfb968  48c78588000000ffffffff mov      qword ptr [rbp + 0x88], 0xffffffffffffffff
0000000142cfb973  48c78590000000ffffffff mov      qword ptr [rbp + 0x90], 0xffffffffffffffff
0000000142cfb97e  66c785980000000000   mov      word ptr [rbp + 0x98], 0
0000000142cfb987  c6859a00000000       mov      byte ptr [rbp + 0x9a], 0
0000000142cfb98e  c785a000000000000000 mov      dword ptr [rbp + 0xa0], 0
0000000142cfb998  66898da4000000       mov      word ptr [rbp + 0xa4], cx
0000000142cfb99f  7511                 jne      0x142cfb9b2
0000000142cfb9a1  498b8d18030000       mov      rcx, qword ptr [r13 + 0x318]
0000000142cfb9a8  4903ce               add      rcx, r14
0000000142cfb9ab  e8b02dfbff           call     0x142cae760
0000000142cfb9b0  eb0f                 jmp      0x142cfb9c1
0000000142cfb9b2  498b8d30030000       mov      rcx, qword ptr [r13 + 0x330]
0000000142cfb9b9  4903ce               add      rcx, r14
0000000142cfb9bc  e87f3bfdff           call     0x142ccf540
0000000142cfb9c1  0f286520             movaps   xmm4, xmmword ptr [rbp + 0x20]
0000000142cfb9c5  410f28f7             movaps   xmm6, xmm15
0000000142cfb9c9  0f284540             movaps   xmm0, xmmword ptr [rbp + 0x40]
0000000142cfb9cd  0f284d30             movaps   xmm1, xmmword ptr [rbp + 0x30]
0000000142cfb9d1  0f5cc4               subps    xmm0, xmm4
0000000142cfb9d4  0f5ccc               subps    xmm1, xmm4
0000000142cfb9d7  0f28d8               movaps   xmm3, xmm0
0000000142cfb9da  0fc6d8c9             shufps   xmm3, xmm0, 0xc9
0000000142cfb9de  0f59d9               mulps    xmm3, xmm1
0000000142cfb9e1  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cfb9e5  0f59c8               mulps    xmm1, xmm0
0000000142cfb9e8  0f5cd9               subps    xmm3, xmm1
0000000142cfb9eb  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142cfb9ef  0f28d3               movaps   xmm2, xmm3
0000000142cfb9f2  0f59d3               mulps    xmm2, xmm3
0000000142cfb9f5  0f28ca               movaps   xmm1, xmm2
0000000142cfb9f8  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cfb9fc  f30f58d1             addss    xmm2, xmm1
0000000142cfba00  0f28c1               movaps   xmm0, xmm1
0000000142cfba03  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cfba07  f30f58d0             addss    xmm2, xmm0
0000000142cfba0b  f30f51d2             sqrtss   xmm2, xmm2
0000000142cfba0f  f30f5ef2             divss    xmm6, xmm2
0000000142cfba13  0f28d7               movaps   xmm2, xmm7
0000000142cfba16  0f5cd4               subps    xmm2, xmm4
0000000142cfba19  0fc6f600             shufps   xmm6, xmm6, 0
0000000142cfba1d  0f59f3               mulps    xmm6, xmm3
0000000142cfba20  0f59d6               mulps    xmm2, xmm6
0000000142cfba23  0f28ca               movaps   xmm1, xmm2
0000000142cfba26  0f28c2               movaps   xmm0, xmm2
0000000142cfba29  0fc6ca55             shufps   xmm1, xmm2, 0x55
0000000142cfba2d  0fc6c200             shufps   xmm0, xmm2, 0
0000000142cfba31  0f58c8               addps    xmm1, xmm0
0000000142cfba34  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000142cfba38  0f58ca               addps    xmm1, xmm2
0000000142cfba3b  410f2fcb             comiss   xmm1, xmm11
0000000142cfba3f  770c                 ja       0x142cfba4d
0000000142cfba41  f0ff0578645a01       lock inc dword ptr [rip + 0x15a6478]
0000000142cfba48  e99b050000           jmp      0x142cfbfe8
0000000142cfba4d  f20f1043ea           movsd    xmm0, qword ptr [rbx - 0x16]
0000000142cfba52  488d5520             lea      rdx, [rbp + 0x20]
0000000142cfba56  f20f118500010000     movsd    qword ptr [rbp + 0x100], xmm0
0000000142cfba5e  488d8d10010000       lea      rcx, [rbp + 0x110]
0000000142cfba65  8b43f2               mov      eax, dword ptr [rbx - 0xe]
0000000142cfba68  898508010000         mov      dword ptr [rbp + 0x108], eax
0000000142cfba6e  e82da1fcff           call     0x142cc5ba0
0000000142cfba73  0fbf43fe             movsx    eax, word ptr [rbx - 2]
0000000142cfba77  4032f6               xor      sil, sil
0000000142cfba7a  c744243c00000000     mov      dword ptr [rsp + 0x3c], 0
0000000142cfba82  440f28642430         movaps   xmm12, xmmword ptr [rsp + 0x30]
0000000142cfba88  660f6ec0             movd     xmm0, eax
0000000142cfba8c  0fbf03               movsx    eax, word ptr [rbx]
0000000142cfba8f  0f5bc0               cvtdq2ps xmm0, xmm0
0000000142cfba92  660f6ec8             movd     xmm1, eax
0000000142cfba96  0fbf4302             movsx    eax, word ptr [rbx + 2]
0000000142cfba9a  0f5bc9               cvtdq2ps xmm1, xmm1
0000000142cfba9d  f3410f59c6           mulss    xmm0, xmm14
0000000142cfbaa2  f3410f59ce           mulss    xmm1, xmm14
0000000142cfbaa7  f3440f10e0           movss    xmm12, xmm0
0000000142cfbaac  660f6ed0             movd     xmm2, eax
0000000142cfbab0  0f5bd2               cvtdq2ps xmm2, xmm2
0000000142cfbab3  450fc6e4e1           shufps   xmm12, xmm12, 0xe1
0000000142cfbab8  f3410f59d6           mulss    xmm2, xmm14
0000000142cfbabd  f3440f10e1           movss    xmm12, xmm1
0000000142cfbac2  450fc6e4c6           shufps   xmm12, xmm12, 0xc6
0000000142cfbac7  f3440f10e2           movss    xmm12, xmm2
0000000142cfbacc  450fc6e4c9           shufps   xmm12, xmm12, 0xc9
0000000142cfbad1  410f28d4             movaps   xmm2, xmm12
0000000142cfbad5  440f29642430         movaps   xmmword ptr [rsp + 0x30], xmm12
0000000142cfbadb  410f59d4             mulps    xmm2, xmm12
0000000142cfbadf  0f28ca               movaps   xmm1, xmm2
0000000142cfbae2  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cfbae6  f30f58d1             addss    xmm2, xmm1
0000000142cfbaea  0f28c1               movaps   xmm0, xmm1
0000000142cfbaed  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cfbaf1  f30f58d0             addss    xmm2, xmm0
0000000142cfbaf5  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cfbaf9  0fc215ff8e280000     cmpeqps  xmm2, xmmword ptr [rip + 0x288eff]
0000000142cfbb01  0f50c2               movmskps eax, xmm2
0000000142cfbb04  83f80f               cmp      eax, 0xf
0000000142cfbb07  755a                 jne      0x142cfbb63
0000000142cfbb09  410f28d5             movaps   xmm2, xmm13
0000000142cfbb0d  0f28ce               movaps   xmm1, xmm6
0000000142cfbb10  0fc6cec9             shufps   xmm1, xmm6, 0xc9
0000000142cfbb14  40b601               mov      sil, 1
0000000142cfbb17  410fc6d5c9           shufps   xmm2, xmm13, 0xc9
0000000142cfbb1c  410f59cd             mulps    xmm1, xmm13
0000000142cfbb20  0f28c2               movaps   xmm0, xmm2
0000000142cfbb23  0f59c6               mulps    xmm0, xmm6
0000000142cfbb26  0f5cc8               subps    xmm1, xmm0
0000000142cfbb29  410f28c5             movaps   xmm0, xmm13
0000000142cfbb2d  410fc6c5ff           shufps   xmm0, xmm13, 0xff
0000000142cfbb32  0f59c6               mulps    xmm0, xmm6
0000000142cfbb35  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cfbb39  0f58c1               addps    xmm0, xmm1
0000000142cfbb3c  440f28e0             movaps   xmm12, xmm0
0000000142cfbb40  440fc6e0c9           shufps   xmm12, xmm0, 0xc9
0000000142cfbb45  450f59e5             mulps    xmm12, xmm13
0000000142cfbb49  0f59c2               mulps    xmm0, xmm2
0000000142cfbb4c  440f5ce0             subps    xmm12, xmm0
0000000142cfbb50  450fc6e4c9           shufps   xmm12, xmm12, 0xc9
0000000142cfbb55  450f58e4             addps    xmm12, xmm12
0000000142cfbb59  440f58e6             addps    xmm12, xmm6
0000000142cfbb5d  440f29642430         movaps   xmmword ptr [rsp + 0x30], xmm12
0000000142cfbb63  0f285580             movaps   xmm2, xmmword ptr [rbp - 0x80]
0000000142cfbb67  4c8d442440           lea      r8, [rsp + 0x40]
0000000142cfbb6c  450f28dc             movaps   xmm11, xmm12
0000000142cfbb70  488d542460           lea      rdx, [rsp + 0x60]
0000000142cfbb75  450fc6dcc9           shufps   xmm11, xmm12, 0xc9
0000000142cfbb7a  488d8d10010000       lea      rcx, [rbp + 0x110]
0000000142cfbb81  450f28cd             movaps   xmm9, xmm13
0000000142cfbb85  410f28c3             movaps   xmm0, xmm11
0000000142cfbb89  410f59c5             mulps    xmm0, xmm13
0000000142cfbb8d  410f28fd             movaps   xmm7, xmm13
0000000142cfbb91  450fc6cdc9           shufps   xmm9, xmm13, 0xc9
0000000142cfbb96  440f28d2             movaps   xmm10, xmm2
0000000142cfbb9a  410f28c9             movaps   xmm1, xmm9
0000000142cfbb9e  440fc6d2c9           shufps   xmm10, xmm2, 0xc9
0000000142cfbba3  410f59cc             mulps    xmm1, xmm12
0000000142cfbba7  410f28f2             movaps   xmm6, xmm10
0000000142cfbbab  410f59f4             mulps    xmm6, xmm12
0000000142cfbbaf  440f28c2             movaps   xmm8, xmm2
0000000142cfbbb3  410fc6fdff           shufps   xmm7, xmm13, 0xff
0000000142cfbbb8  0f5cc8               subps    xmm1, xmm0
0000000142cfbbbb  440fc6c2ff           shufps   xmm8, xmm2, 0xff
0000000142cfbbc0  0f28c7               movaps   xmm0, xmm7
0000000142cfbbc3  410f59c4             mulps    xmm0, xmm12
0000000142cfbbc7  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cfbbcb  0f58c8               addps    xmm1, xmm0
0000000142cfbbce  0f28c1               movaps   xmm0, xmm1
0000000142cfbbd1  0fc6c1c9             shufps   xmm0, xmm1, 0xc9
0000000142cfbbd5  410f59c5             mulps    xmm0, xmm13
0000000142cfbbd9  410f59c9             mulps    xmm1, xmm9
0000000142cfbbdd  0f5cc8               subps    xmm1, xmm0
0000000142cfbbe0  410f28c3             movaps   xmm0, xmm11
0000000142cfbbe4  0f59c2               mulps    xmm0, xmm2
0000000142cfbbe7  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cfbbeb  0f5cf0               subps    xmm6, xmm0
0000000142cfbbee  410f28c0             movaps   xmm0, xmm8
0000000142cfbbf2  410f59c4             mulps    xmm0, xmm12
0000000142cfbbf6  0f58c9               addps    xmm1, xmm1
0000000142cfbbf9  0fc6f6c9             shufps   xmm6, xmm6, 0xc9
0000000142cfbbfd  0f58f0               addps    xmm6, xmm0
0000000142cfbc00  410f58cc             addps    xmm1, xmm12
0000000142cfbc04  0f28c6               movaps   xmm0, xmm6
0000000142cfbc07  0fc6c6c9             shufps   xmm0, xmm6, 0xc9
0000000142cfbc0b  410f59f2             mulps    xmm6, xmm10
0000000142cfbc0f  0f59c2               mulps    xmm0, xmm2
0000000142cfbc12  0f294c2440           movaps   xmmword ptr [rsp + 0x40], xmm1
0000000142cfbc17  0f5cf0               subps    xmm6, xmm0
0000000142cfbc1a  0fc6f6c9             shufps   xmm6, xmm6, 0xc9
0000000142cfbc1e  e86d9efcff           call     0x142cc5a90
0000000142cfbc23  0f58f6               addps    xmm6, xmm6
0000000142cfbc26  4c8d442440           lea      r8, [rsp + 0x40]
0000000142cfbc2b  488d542470           lea      rdx, [rsp + 0x70]
0000000142cfbc30  488d8d10010000       lea      rcx, [rbp + 0x110]
0000000142cfbc37  410f58f4             addps    xmm6, xmm12
0000000142cfbc3b  0f29742440           movaps   xmmword ptr [rsp + 0x40], xmm6
0000000142cfbc40  e84b9efcff           call     0x142cc5a90
0000000142cfbc45  0f28542460           movaps   xmm2, xmmword ptr [rsp + 0x60]
0000000142cfbc4a  410f28c1             movaps   xmm0, xmm9
0000000142cfbc4e  0f59c2               mulps    xmm0, xmm2
0000000142cfbc51  0f28ca               movaps   xmm1, xmm2
0000000142cfbc54  0fc6cac9             shufps   xmm1, xmm2, 0xc9
0000000142cfbc58  410f59cd             mulps    xmm1, xmm13
0000000142cfbc5c  0f59fa               mulps    xmm7, xmm2
0000000142cfbc5f  0f5cc8               subps    xmm1, xmm0
0000000142cfbc62  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cfbc66  0f58cf               addps    xmm1, xmm7
0000000142cfbc69  0f28c1               movaps   xmm0, xmm1
0000000142cfbc6c  0fc6c1c9             shufps   xmm0, xmm1, 0xc9
0000000142cfbc70  410f59c5             mulps    xmm0, xmm13
0000000142cfbc74  410f59c9             mulps    xmm1, xmm9
0000000142cfbc78  0f5cc1               subps    xmm0, xmm1
0000000142cfbc7b  0fc6c0c9             shufps   xmm0, xmm0, 0xc9
0000000142cfbc7f  0f58c0               addps    xmm0, xmm0
0000000142cfbc82  0f58c2               addps    xmm0, xmm2
0000000142cfbc85  0f28542470           movaps   xmm2, xmmword ptr [rsp + 0x70]
0000000142cfbc8a  0f28ca               movaps   xmm1, xmm2
0000000142cfbc8d  0fc6cac9             shufps   xmm1, xmm2, 0xc9
0000000142cfbc91  0f594d80             mulps    xmm1, xmmword ptr [rbp - 0x80]
0000000142cfbc95  0f5845e0             addps    xmm0, xmmword ptr [rbp - 0x20]
0000000142cfbc99  0f29442460           movaps   xmmword ptr [rsp + 0x60], xmm0
0000000142cfbc9e  410f28c2             movaps   xmm0, xmm10
0000000142cfbca2  0f59c2               mulps    xmm0, xmm2
0000000142cfbca5  0f5cc8               subps    xmm1, xmm0
0000000142cfbca8  440f59c2             mulps    xmm8, xmm2
0000000142cfbcac  4c8d442440           lea      r8, [rsp + 0x40]
0000000142cfbcb1  488d55a0             lea      rdx, [rbp - 0x60]
0000000142cfbcb5  488d8d30010000       lea      rcx, [rbp + 0x130]
0000000142cfbcbc  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cfbcc0  410f58c8             addps    xmm1, xmm8
0000000142cfbcc4  0f28c1               movaps   xmm0, xmm1
0000000142cfbcc7  0fc6c1c9             shufps   xmm0, xmm1, 0xc9
0000000142cfbccb  0f594580             mulps    xmm0, xmmword ptr [rbp - 0x80]
0000000142cfbccf  410f59ca             mulps    xmm1, xmm10
0000000142cfbcd3  0f5cc1               subps    xmm0, xmm1
0000000142cfbcd6  0fc6c0c9             shufps   xmm0, xmm0, 0xc9
0000000142cfbcda  0f58c0               addps    xmm0, xmm0
0000000142cfbcdd  0f58c2               addps    xmm0, xmm2
0000000142cfbce0  0f285590             movaps   xmm2, xmmword ptr [rbp - 0x70]
0000000142cfbce4  440f28ca             movaps   xmm9, xmm2
0000000142cfbce8  0f28fa               movaps   xmm7, xmm2
0000000142cfbceb  440fc6cac9           shufps   xmm9, xmm2, 0xc9
0000000142cfbcf0  0fc6faff             shufps   xmm7, xmm2, 0xff
0000000142cfbcf4  410f28c9             movaps   xmm1, xmm9
0000000142cfbcf8  410f59cc             mulps    xmm1, xmm12
0000000142cfbcfc  0f5845f0             addps    xmm0, xmmword ptr [rbp - 0x10]
0000000142cfbd00  0f29442470           movaps   xmmword ptr [rsp + 0x70], xmm0
0000000142cfbd05  410f28c3             movaps   xmm0, xmm11
0000000142cfbd09  0f59c2               mulps    xmm0, xmm2
0000000142cfbd0c  0f5cc8               subps    xmm1, xmm0
0000000142cfbd0f  0f28c7               movaps   xmm0, xmm7
0000000142cfbd12  410f59c4             mulps    xmm0, xmm12
0000000142cfbd16  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cfbd1a  0f58c8               addps    xmm1, xmm0
0000000142cfbd1d  0f28c1               movaps   xmm0, xmm1
0000000142cfbd20  0fc6c1c9             shufps   xmm0, xmm1, 0xc9
0000000142cfbd24  0f59c2               mulps    xmm0, xmm2
0000000142cfbd27  0f2855b0             movaps   xmm2, xmmword ptr [rbp - 0x50]
0000000142cfbd2b  410f59c9             mulps    xmm1, xmm9
0000000142cfbd2f  440f28d2             movaps   xmm10, xmm2
0000000142cfbd33  440fc6d2c9           shufps   xmm10, xmm2, 0xc9
0000000142cfbd38  440f28c2             movaps   xmm8, xmm2
0000000142cfbd3c  410f28f2             movaps   xmm6, xmm10
0000000142cfbd40  440f59da             mulps    xmm11, xmm2
0000000142cfbd44  0f5cc8               subps    xmm1, xmm0
0000000142cfbd47  410f59f4             mulps    xmm6, xmm12
0000000142cfbd4b  440fc6c2ff           shufps   xmm8, xmm2, 0xff
0000000142cfbd50  410f28c0             movaps   xmm0, xmm8
0000000142cfbd54  410f59c4             mulps    xmm0, xmm12
0000000142cfbd58  410f5cf3             subps    xmm6, xmm11
0000000142cfbd5c  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cfbd60  0f58c9               addps    xmm1, xmm1
0000000142cfbd63  0fc6f6c9             shufps   xmm6, xmm6, 0xc9
0000000142cfbd67  0f58f0               addps    xmm6, xmm0
0000000142cfbd6a  410f58cc             addps    xmm1, xmm12
0000000142cfbd6e  0f28c6               movaps   xmm0, xmm6
0000000142cfbd71  0f570d285a2800       xorps    xmm1, xmmword ptr [rip + 0x285a28]
0000000142cfbd78  0fc6c6c9             shufps   xmm0, xmm6, 0xc9
0000000142cfbd7c  410f59f2             mulps    xmm6, xmm10
0000000142cfbd80  0f59c2               mulps    xmm0, xmm2
0000000142cfbd83  0f294c2440           movaps   xmmword ptr [rsp + 0x40], xmm1
0000000142cfbd88  0f5cf0               subps    xmm6, xmm0
0000000142cfbd8b  0fc6f6c9             shufps   xmm6, xmm6, 0xc9
0000000142cfbd8f  e8fc9cfcff           call     0x142cc5a90
0000000142cfbd94  0f58f6               addps    xmm6, xmm6
0000000142cfbd97  4c8d442440           lea      r8, [rsp + 0x40]
0000000142cfbd9c  488d55c0             lea      rdx, [rbp - 0x40]
0000000142cfbda0  488d8d30010000       lea      rcx, [rbp + 0x130]
0000000142cfbda7  410f58f4             addps    xmm6, xmm12
0000000142cfbdab  0f5735ee592800       xorps    xmm6, xmmword ptr [rip + 0x2859ee]
0000000142cfbdb2  0f29742440           movaps   xmmword ptr [rsp + 0x40], xmm6
0000000142cfbdb7  e8d49cfcff           call     0x142cc5a90
0000000142cfbdbc  0f2855a0             movaps   xmm2, xmmword ptr [rbp - 0x60]
0000000142cfbdc0  410f28c1             movaps   xmm0, xmm9
0000000142cfbdc4  0f28ca               movaps   xmm1, xmm2
0000000142cfbdc7  0f59c2               mulps    xmm0, xmm2
0000000142cfbdca  0fc6cac9             shufps   xmm1, xmm2, 0xc9
0000000142cfbdce  0f594d90             mulps    xmm1, xmmword ptr [rbp - 0x70]
0000000142cfbdd2  0f59fa               mulps    xmm7, xmm2
0000000142cfbdd5  0f5cc8               subps    xmm1, xmm0
0000000142cfbdd8  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cfbddc  0f58cf               addps    xmm1, xmm7
0000000142cfbddf  0f28d9               movaps   xmm3, xmm1
0000000142cfbde2  0fc6d9c9             shufps   xmm3, xmm1, 0xc9
0000000142cfbde6  0f595d90             mulps    xmm3, xmmword ptr [rbp - 0x70]
0000000142cfbdea  410f28c2             movaps   xmm0, xmm10
0000000142cfbdee  410f59c9             mulps    xmm1, xmm9
0000000142cfbdf2  0f5cd9               subps    xmm3, xmm1
0000000142cfbdf5  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142cfbdf9  0f58db               addps    xmm3, xmm3
0000000142cfbdfc  0f58da               addps    xmm3, xmm2
0000000142cfbdff  0f2855c0             movaps   xmm2, xmmword ptr [rbp - 0x40]
0000000142cfbe03  0f59c2               mulps    xmm0, xmm2
0000000142cfbe06  0f28ca               movaps   xmm1, xmm2
0000000142cfbe09  0fc6cac9             shufps   xmm1, xmm2, 0xc9
0000000142cfbe0d  0f594db0             mulps    xmm1, xmmword ptr [rbp - 0x50]
0000000142cfbe11  0f585d00             addps    xmm3, xmmword ptr [rbp]
0000000142cfbe15  440f59c2             mulps    xmm8, xmm2
0000000142cfbe19  0f5cc8               subps    xmm1, xmm0
0000000142cfbe1c  0f295da0             movaps   xmmword ptr [rbp - 0x60], xmm3
0000000142cfbe20  0f5c5c2460           subps    xmm3, xmmword ptr [rsp + 0x60]
0000000142cfbe25  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cfbe29  410f58c8             addps    xmm1, xmm8
0000000142cfbe2d  410f59dc             mulps    xmm3, xmm12
0000000142cfbe31  0f28e1               movaps   xmm4, xmm1
0000000142cfbe34  0fc6e1c9             shufps   xmm4, xmm1, 0xc9
0000000142cfbe38  0f5965b0             mulps    xmm4, xmmword ptr [rbp - 0x50]
0000000142cfbe3c  0f28c3               movaps   xmm0, xmm3
0000000142cfbe3f  410f59ca             mulps    xmm1, xmm10
0000000142cfbe43  440f289510020000     movaps   xmm10, xmmword ptr [rbp + 0x210]
0000000142cfbe4b  0fc6c300             shufps   xmm0, xmm3, 0
0000000142cfbe4f  0f5ce1               subps    xmm4, xmm1
0000000142cfbe52  0f28cb               movaps   xmm1, xmm3
0000000142cfbe55  0fc6cb55             shufps   xmm1, xmm3, 0x55
0000000142cfbe59  0f58c8               addps    xmm1, xmm0
0000000142cfbe5c  0fc6dbaa             shufps   xmm3, xmm3, 0xaa
0000000142cfbe60  0fc6e4c9             shufps   xmm4, xmm4, 0xc9
0000000142cfbe64  0f58e4               addps    xmm4, xmm4
0000000142cfbe67  0f58cb               addps    xmm1, xmm3
0000000142cfbe6a  0f58e2               addps    xmm4, xmm2
0000000142cfbe6d  410f2fca             comiss   xmm1, xmm10
0000000142cfbe71  0f586510             addps    xmm4, xmmword ptr [rbp + 0x10]
0000000142cfbe75  0f2965c0             movaps   xmmword ptr [rbp - 0x40], xmm4
0000000142cfbe79  0f5c642470           subps    xmm4, xmmword ptr [rsp + 0x70]
0000000142cfbe7e  410f59e4             mulps    xmm4, xmm12
0000000142cfbe82  763b                 jbe      0x142cfbebf
0000000142cfbe84  0f28cc               movaps   xmm1, xmm4
0000000142cfbe87  0f28c4               movaps   xmm0, xmm4
0000000142cfbe8a  0fc6cc55             shufps   xmm1, xmm4, 0x55
0000000142cfbe8e  0fc6c400             shufps   xmm0, xmm4, 0
0000000142cfbe92  0f58c8               addps    xmm1, xmm0
0000000142cfbe95  0fc6e4aa             shufps   xmm4, xmm4, 0xaa
0000000142cfbe99  0f58cc               addps    xmm1, xmm4
0000000142cfbe9c  410f2fca             comiss   xmm1, xmm10
0000000142cfbea0  761d                 jbe      0x142cfbebf
0000000142cfbea2  4084f6               test     sil, sil
0000000142cfbea5  488d0510605a01       lea      rax, [rip + 0x15a6010]
0000000142cfbeac  488d0d05605a01       lea      rcx, [rip + 0x15a6005]
0000000142cfbeb3  480f44c1             cmove    rax, rcx
0000000142cfbeb7  f0ff00               lock inc dword ptr [rax]
0000000142cfbeba  e920010000           jmp      0x142cfbfdf
0000000142cfbebf  f0ff05fe5f5a01       lock inc dword ptr [rip + 0x15a5ffe]
0000000142cfbec6  488d9500010000       lea      rdx, [rbp + 0x100]
0000000142cfbecd  488d8db0000000       lea      rcx, [rbp + 0xb0]
0000000142cfbed4  e8b7080200           call     0x142d1c790
0000000142cfbed9  0f28a5b0000000       movaps   xmm4, xmmword ptr [rbp + 0xb0]
0000000142cfbee0  448b85f0000000       mov      r8d, dword ptr [rbp + 0xf0]
0000000142cfbee7  660f6fcc             movdqa   xmm1, xmm4
0000000142cfbeeb  0f28add0000000       movaps   xmm5, xmmword ptr [rbp + 0xd0]
0000000142cfbef2  0f28b5c0000000       movaps   xmm6, xmmword ptr [rbp + 0xc0]
0000000142cfbef9  660f73d908           psrldq   xmm1, 8
0000000142cfbefe  f20f1163ea           movsd    qword ptr [rbx - 0x16], xmm4
0000000142cfbf03  660f7e4bf2           movd     dword ptr [rbx - 0xe], xmm1
0000000142cfbf08  4183f801             cmp      r8d, 1
0000000142cfbf0c  7573                 jne      0x142cfbf81
0000000142cfbf0e  0f28dd               movaps   xmm3, xmm5
0000000142cfbf11  0f5cde               subps    xmm3, xmm6
0000000142cfbf14  0f28d3               movaps   xmm2, xmm3
0000000142cfbf17  0f59d3               mulps    xmm2, xmm3
0000000142cfbf1a  0f28ca               movaps   xmm1, xmm2
0000000142cfbf1d  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cfbf21  f30f58d1             addss    xmm2, xmm1
0000000142cfbf25  0f28c1               movaps   xmm0, xmm1
0000000142cfbf28  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cfbf2c  f30f58d0             addss    xmm2, xmm0
0000000142cfbf30  0f2f15e1484100       comiss   xmm2, dword ptr [rip + 0x4148e1]
0000000142cfbf37  7648                 jbe      0x142cfbf81
0000000142cfbf39  f30f51d2             sqrtss   xmm2, xmm2
0000000142cfbf3d  410f28c7             movaps   xmm0, xmm15
0000000142cfbf41  f30f5ec2             divss    xmm0, xmm2
0000000142cfbf45  660f6f15d3138f00     movdqa   xmm2, xmmword ptr [rip + 0x8f13d3]
0000000142cfbf4d  0fc6c000             shufps   xmm0, xmm0, 0
0000000142cfbf51  0f59c3               mulps    xmm0, xmm3
0000000142cfbf54  0f5905254b8300       mulps    xmm0, xmmword ptr [rip + 0x834b25]
0000000142cfbf5b  0f5d051e4b8300       minps    xmm0, xmmword ptr [rip + 0x834b1e]
0000000142cfbf62  0f5fd0               maxps    xmm2, xmm0
0000000142cfbf65  0f28ca               movaps   xmm1, xmm2
0000000142cfbf68  0f28c2               movaps   xmm0, xmm2
0000000142cfbf6b  0fc6ca55             shufps   xmm1, xmm2, 0x55
0000000142cfbf6f  0fc6c2aa             shufps   xmm0, xmm2, 0xaa
0000000142cfbf73  f30f2cc0             cvttss2si eax, xmm0
0000000142cfbf77  f30f2cc9             cvttss2si ecx, xmm1
0000000142cfbf7b  f30f2cd2             cvttss2si edx, xmm2
0000000142cfbf7f  eb0f                 jmp      0x142cfbf90
0000000142cfbf81  4533c9               xor      r9d, r9d
0000000142cfbf84  410fb7d1             movzx    edx, r9w
0000000142cfbf88  410fb7c9             movzx    ecx, r9w
0000000142cfbf8c  410fb7c1             movzx    eax, r9w
0000000142cfbf90  668953fe             mov      word ptr [rbx - 2], dx
0000000142cfbf94  66890b               mov      word ptr [rbx], cx
0000000142cfbf97  66894302             mov      word ptr [rbx + 2], ax
0000000142cfbf9b  4585c0               test     r8d, r8d
0000000142cfbf9e  7539                 jne      0x142cfbfd9
0000000142cfbfa0  0f288de0000000       movaps   xmm1, xmmword ptr [rbp + 0xe0]
0000000142cfbfa7  0f28c1               movaps   xmm0, xmm1
0000000142cfbfaa  410fc2473001         cmpltps  xmm0, xmmword ptr [r15 + 0x30]
0000000142cfbfb0  0f50c0               movmskps eax, xmm0
0000000142cfbfb3  83f80f               cmp      eax, 0xf
0000000142cfbfb6  7527                 jne      0x142cfbfdf
0000000142cfbfb8  0f2885f0000000       movaps   xmm0, xmmword ptr [rbp + 0xf0]
0000000142cfbfbf  410f1127             movups   xmmword ptr [r15], xmm4
0000000142cfbfc3  410f117710           movups   xmmword ptr [r15 + 0x10], xmm6
0000000142cfbfc8  410f116f20           movups   xmmword ptr [r15 + 0x20], xmm5
0000000142cfbfcd  410f114f30           movups   xmmword ptr [r15 + 0x30], xmm1
0000000142cfbfd2  410f114740           movups   xmmword ptr [r15 + 0x40], xmm0
0000000142cfbfd7  eb06                 jmp      0x142cfbfdf
0000000142cfbfd9  4183f802             cmp      r8d, 2
0000000142cfbfdd  7420                 je       0x142cfbfff
0000000142cfbfdf  0f287c2450           movaps   xmm7, xmmword ptr [rsp + 0x50]
0000000142cfbfe4  450f57db             xorps    xmm11, xmm11
0000000142cfbfe8  48ffc7               inc      rdi
0000000142cfbfeb  4883c320             add      rbx, 0x20
0000000142cfbfef  b9ffff0000           mov      ecx, 0xffff
0000000142cfbff4  493bfc               cmp      rdi, r12
0000000142cfbff7  0f8c23f9ffff         jl       0x142cfb920
0000000142cfbffd  eb26                 jmp      0x142cfc025
0000000142cfbfff  0f2885e0000000       movaps   xmm0, xmmword ptr [rbp + 0xe0]
0000000142cfc006  0f288df0000000       movaps   xmm1, xmmword ptr [rbp + 0xf0]
0000000142cfc00d  410f1127             movups   xmmword ptr [r15], xmm4
0000000142cfc011  410f117710           movups   xmmword ptr [r15 + 0x10], xmm6
0000000142cfc016  410f116f20           movups   xmmword ptr [r15 + 0x20], xmm5
0000000142cfc01b  410f114730           movups   xmmword ptr [r15 + 0x30], xmm0
0000000142cfc020  410f114f40           movups   xmmword ptr [r15 + 0x40], xmm1
0000000142cfc025  440f28bc2440030000   movaps   xmm15, xmmword ptr [rsp + 0x340]
0000000142cfc02e  488b8d30020000       mov      rcx, qword ptr [rbp + 0x230]
0000000142cfc035  4833cc               xor      rcx, rsp
0000000142cfc038  e8037d9cff           call     0x1426c3d40
0000000142cfc03d  4c8d9c24e8030000     lea      r11, [rsp + 0x3e8]
0000000142cfc045  410f2873e8           movaps   xmm6, xmmword ptr [r11 - 0x18]
0000000142cfc04a  410f287bd8           movaps   xmm7, xmmword ptr [r11 - 0x28]
0000000142cfc04f  450f2843c8           movaps   xmm8, xmmword ptr [r11 - 0x38]
0000000142cfc054  450f284bb8           movaps   xmm9, xmmword ptr [r11 - 0x48]
0000000142cfc059  450f2853a8           movaps   xmm10, xmmword ptr [r11 - 0x58]
0000000142cfc05e  450f285b98           movaps   xmm11, xmmword ptr [r11 - 0x68]
0000000142cfc063  450f286388           movaps   xmm12, xmmword ptr [r11 - 0x78]
0000000142cfc068  450f28ab78ffffff     movaps   xmm13, xmmword ptr [r11 - 0x88]
0000000142cfc070  450f28b368ffffff     movaps   xmm14, xmmword ptr [r11 - 0x98]
0000000142cfc078  498be3               mov      rsp, r11
0000000142cfc07b  415f                 pop      r15
0000000142cfc07d  415e                 pop      r14
0000000142cfc07f  415d                 pop      r13
0000000142cfc081  415c                 pop      r12
0000000142cfc083  5f                   pop      rdi
0000000142cfc084  5e                   pop      rsi
0000000142cfc085  5b                   pop      rbx
0000000142cfc086  5d                   pop      rbp
0000000142cfc087  c3                   ret      
