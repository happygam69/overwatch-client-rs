; 0x14068b340..0x14068b61c linear .pdata disassembly
000000014068b340  4053                 push     rbx
000000014068b342  55                   push     rbp
000000014068b343  56                   push     rsi
000000014068b344  57                   push     rdi
000000014068b345  4154                 push     r12
000000014068b347  4155                 push     r13
000000014068b349  4156                 push     r14
000000014068b34b  4157                 push     r15
000000014068b34d  4883ec38             sub      rsp, 0x38
000000014068b351  8b82e0040000         mov      eax, dword ptr [rdx + 0x4e0]
000000014068b357  488bfa               mov      rdi, rdx
000000014068b35a  4533e4               xor      r12d, r12d
000000014068b35d  898260090000         mov      dword ptr [rdx + 0x960], eax
000000014068b363  4c8be9               mov      r13, rcx
000000014068b366  4489a268090000       mov      dword ptr [rdx + 0x968], r12d
000000014068b36d  898264090000         mov      dword ptr [rdx + 0x964], eax
000000014068b373  498be8               mov      rbp, r8
000000014068b376  4489a2e0040000       mov      dword ptr [rdx + 0x4e0], r12d
000000014068b37d  488d8ff0040000       lea      rcx, [rdi + 0x4f0]
000000014068b384  4883c270             add      rdx, 0x70
000000014068b388  e8e37afcff           call     0x140652e70
000000014068b38d  488b5d08             mov      rbx, qword ptr [rbp + 8]
000000014068b391  4c8d8c2480000000     lea      r9, [rsp + 0x80]
000000014068b399  8bb760090000         mov      esi, dword ptr [rdi + 0x960]
000000014068b39f  4c8d842488000000     lea      r8, [rsp + 0x88]
000000014068b3a7  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
000000014068b3b1  488d542420           lea      rdx, [rsp + 0x20]
000000014068b3b6  4803d8               add      rbx, rax
000000014068b3b9  488d8c2498000000     lea      rcx, [rsp + 0x98]
000000014068b3c1  48c1cb22             ror      rbx, 0x22
000000014068b3c5  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
000000014068b3cf  4833d8               xor      rbx, rax
000000014068b3d2  48c1cb2b             ror      rbx, 0x2b
000000014068b3d6  e8c5645d00           call     0x140c618a0
000000014068b3db  448b842480000000     mov      r8d, dword ptr [rsp + 0x80]
000000014068b3e3  8b8c2488000000       mov      ecx, dword ptr [rsp + 0x88]
000000014068b3ea  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
000000014068b3f2  4c8bf2               mov      r14, rdx
000000014068b3f5  4823542420           and      rdx, qword ptr [rsp + 0x20]
000000014068b3fa  4c23b42498000000     and      r14, qword ptr [rsp + 0x98]
000000014068b402  488bc2               mov      rax, rdx
000000014068b405  48d1e8               shr      rax, 1
000000014068b408  49d3ee               shr      r14, cl
000000014068b40b  48b95555555555555555 movabs   rcx, 0x5555555555555555
000000014068b415  4823c1               and      rax, rcx
000000014068b418  48b93333333333333333 movabs   rcx, 0x3333333333333333
000000014068b422  482bd0               sub      rdx, rax
000000014068b425  488bc2               mov      rax, rdx
000000014068b428  4823d1               and      rdx, rcx
000000014068b42b  48c1e802             shr      rax, 2
000000014068b42f  4823c1               and      rax, rcx
000000014068b432  4803c2               add      rax, rdx
000000014068b435  488bc8               mov      rcx, rax
000000014068b438  48c1e904             shr      rcx, 4
000000014068b43c  4803c8               add      rcx, rax
000000014068b43f  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
000000014068b449  4823c8               and      rcx, rax
000000014068b44c  48b80101010101010101 movabs   rax, 0x101010101010101
000000014068b456  480fafc8             imul     rcx, rax
000000014068b45a  410fb6841830010000   movzx    eax, byte ptr [r8 + rbx + 0x130]
000000014068b463  48c1e938             shr      rcx, 0x38
000000014068b467  4803c8               add      rcx, rax
000000014068b46a  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
000000014068b471  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
000000014068b475  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
000000014068b47f  48c1ca38             ror      rdx, 0x38
000000014068b483  488d8c2490000000     lea      rcx, [rsp + 0x90]
000000014068b48b  4803d0               add      rdx, rax
000000014068b48e  488b0503e14e03       mov      rax, qword ptr [rip + 0x34ee103]
000000014068b495  48339098010000       xor      rdx, qword ptr [rax + 0x198]
000000014068b49c  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
000000014068b4a6  4833d0               xor      rdx, rax
000000014068b4a9  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
000000014068b4b3  482bd0               sub      rdx, rax
000000014068b4b6  0fb60536cc1b03       movzx    eax, byte ptr [rip + 0x31bcc36]
000000014068b4bd  4833d0               xor      rdx, rax
000000014068b4c0  4889942490000000     mov      qword ptr [rsp + 0x90], rdx
000000014068b4c8  e8737febff           call     0x140543440
000000014068b4cd  0f1f00               nop      dword ptr [rax]
000000014068b4d0  a8f1                 test     al, 0xf1
000000014068b4d2  7320                 jae      0x14068b4f4
000000014068b4d4  0f89b1350000         jns      0x14068ea8b
000000014068b4da  0f31                 rdtsc    
000000014068b4dc  6ac0                 push     -0x40
000000014068b4de  e8547d0100           call     0x1406a3237
000000014068b4e3  80c3e3               add      bl, 0xe3
000000014068b4e6  58                   pop      rax
000000014068b4e7  5a                   pop      rdx
000000014068b4e8  f6da                 neg      dl
000000014068b4ea  80eae3               sub      dl, 0xe3
000000014068b4ed  0f8e293c0100         jle      0x14069f11c
000000014068b4f3  e8eb150000           call     0x14068cae3
000000014068b4f8  6a3b                 push     0x3b
000000014068b4fa  778f                 ja       0x14068b48b
000000014068b4fc  c7c2a77ba17e         mov      edx, 0x7ea17ba7
000000014068b502  83c2bc               add      edx, -0x44
000000014068b505  f6abc7b1993c         imul     byte ptr [rbx + 0x3c99b1c7]
000000014068b50b  488b842490000000     mov      rax, qword ptr [rsp + 0x90]
000000014068b513  41f7de               neg      r14d
000000014068b516  488bc8               mov      rcx, rax
000000014068b519  48c1e815             shr      rax, 0x15
000000014068b51d  48c1e12b             shl      rcx, 0x2b
000000014068b521  480bc8               or       rcx, rax
000000014068b524  4963c6               movsxd   rax, r14d
000000014068b527  4823c8               and      rcx, rax
000000014068b52a  7423                 je       0x14068b54f
000000014068b52c  448b8190160000       mov      r8d, dword ptr [rcx + 0x1690]
000000014068b533  4183f8ff             cmp      r8d, -1
000000014068b537  7416                 je       0x14068b54f
000000014068b539  8bc6                 mov      eax, esi
000000014068b53b  2b0513921c03         sub      eax, dword ptr [rip + 0x31c9213]
000000014068b541  443bc0               cmp      r8d, eax
000000014068b544  440f4cc0             cmovl    r8d, eax
000000014068b548  443bc6               cmp      r8d, esi
000000014068b54b  410f42f0             cmovb    esi, r8d
000000014068b54f  8bd6                 mov      edx, esi
000000014068b551  488bcd               mov      rcx, rbp
000000014068b554  e867b56100           call     0x140ca6ac0
000000014068b559  498b4508             mov      rax, qword ptr [r13 + 8]
000000014068b55d  48b963d7b55546179574 movabs   rcx, 0x7495174655b5d763
000000014068b567  483bc1               cmp      rax, rcx
000000014068b56a  7466                 je       0x14068b5d2
000000014068b56c  48bb1e6d2e7b32952b62 movabs   rbx, 0x622b95327b2e6d1e
000000014068b576  488d1523695703       lea      rdx, [rip + 0x3576923]
000000014068b57d  4803d8               add      rbx, rax
000000014068b580  48b88144e4d078acc0d6 movabs   rax, 0xd6c0ac78d0e44481
000000014068b58a  4833d8               xor      rbx, rax
000000014068b58d  488bcb               mov      rcx, rbx
000000014068b590  488b03               mov      rax, qword ptr [rbx]
000000014068b593  ff5008               call     qword ptr [rax + 8]
000000014068b596  84c0                 test     al, al
000000014068b598  7438                 je       0x14068b5d2
000000014068b59a  488b03               mov      rax, qword ptr [rbx]
000000014068b59d  488bcb               mov      rcx, rbx
000000014068b5a0  ff9098000000         call     qword ptr [rax + 0x98]
000000014068b5a6  4885c0               test     rax, rax
000000014068b5a9  7427                 je       0x14068b5d2
000000014068b5ab  488b03               mov      rax, qword ptr [rbx]
000000014068b5ae  488bcb               mov      rcx, rbx
000000014068b5b1  ff9098000000         call     qword ptr [rax + 0x98]
000000014068b5b7  488b08               mov      rcx, qword ptr [rax]
000000014068b5ba  4c8b4158             mov      r8, qword ptr [rcx + 0x58]
000000014068b5be  488bc8               mov      rcx, rax
000000014068b5c1  41ffd0               call     r8
000000014068b5c4  8b9760090000         mov      edx, dword ptr [rdi + 0x960]
000000014068b5ca  488bc8               mov      rcx, rax
000000014068b5cd  e8bea95d00           call     0x140c65f90
000000014068b5d2  8b85dc100000         mov      eax, dword ptr [rbp + 0x10dc]
000000014068b5d8  3987fc040000         cmp      dword ptr [rdi + 0x4fc], eax
000000014068b5de  7422                 je       0x14068b602
000000014068b5e0  488d97f0040000       lea      rdx, [rdi + 0x4f0]
000000014068b5e7  488bcd               mov      rcx, rbp
000000014068b5ea  e8d1f66200           call     0x140cbacc0
000000014068b5ef  32c0                 xor      al, al
000000014068b5f1  c687e10d000001       mov      byte ptr [rdi + 0xde1], 1
000000014068b5f8  44896750             mov      dword ptr [rdi + 0x50], r12d
000000014068b5fc  44896760             mov      dword ptr [rdi + 0x60], r12d
000000014068b600  eb09                 jmp      0x14068b60b
000000014068b602  c7476002000000       mov      dword ptr [rdi + 0x60], 2
000000014068b609  b001                 mov      al, 1
000000014068b60b  4883c438             add      rsp, 0x38
000000014068b60f  415f                 pop      r15
000000014068b611  415e                 pop      r14
000000014068b613  415d                 pop      r13
000000014068b615  415c                 pop      r12
000000014068b617  5f                   pop      rdi
000000014068b618  5e                   pop      rsi
000000014068b619  5d                   pop      rbp
000000014068b61a  5b                   pop      rbx
000000014068b61b  c3                   ret      
