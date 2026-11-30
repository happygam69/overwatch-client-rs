; 0x142cd4350..0x142cd44bb linear .pdata disassembly
0000000142cd4350  4053                 push     rbx
0000000142cd4352  55                   push     rbp
0000000142cd4353  56                   push     rsi
0000000142cd4354  57                   push     rdi
0000000142cd4355  4156                 push     r14
0000000142cd4357  4883ec70             sub      rsp, 0x70
0000000142cd435b  488b05de1bdf00       mov      rax, qword ptr [rip + 0xdf1bde]
0000000142cd4362  4833c4               xor      rax, rsp
0000000142cd4365  4889442460           mov      qword ptr [rsp + 0x60], rax
0000000142cd436a  488be9               mov      rbp, rcx
0000000142cd436d  4d8bf0               mov      r14, r8
0000000142cd4370  488d8ab8020000       lea      rcx, [rdx + 0x2b8]
0000000142cd4377  488bf2               mov      rsi, rdx
0000000142cd437a  e841bdfdff           call     0x142cb00c0
0000000142cd437f  4863d8               movsxd   rbx, eax
0000000142cd4382  83fbff               cmp      ebx, -1
0000000142cd4385  7507                 jne      0x142cd438e
0000000142cd4387  8bc3                 mov      eax, ebx
0000000142cd4389  e915010000           jmp      0x142cd44a3
0000000142cd438e  488bbeb8020000       mov      rdi, qword ptr [rsi + 0x2b8]
0000000142cd4395  488d0c5b             lea      rcx, [rbx + rbx*2]
0000000142cd4399  48c1e106             shl      rcx, 6
0000000142cd439d  4d8bc6               mov      r8, r14
0000000142cd43a0  4803f9               add      rdi, rcx
0000000142cd43a3  488bd6               mov      rdx, rsi
0000000142cd43a6  488bcf               mov      rcx, rdi
0000000142cd43a9  899fa0000000         mov      dword ptr [rdi + 0xa0], ebx
0000000142cd43af  e85c3bfeff           call     0x142cb7f10
0000000142cd43b4  c687b000000002       mov      byte ptr [rdi + 0xb0], 2
0000000142cd43bb  8b4520               mov      eax, dword ptr [rbp + 0x20]
0000000142cd43be  894750               mov      dword ptr [rdi + 0x50], eax
0000000142cd43c1  8b4524               mov      eax, dword ptr [rbp + 0x24]
0000000142cd43c4  894754               mov      dword ptr [rdi + 0x54], eax
0000000142cd43c7  807d3600             cmp      byte ptr [rbp + 0x36], 0
0000000142cd43cb  895d24               mov      dword ptr [rbp + 0x24], ebx
0000000142cd43ce  0f84be000000         je       0x142cd4492
0000000142cd43d4  0f105d00             movups   xmm3, xmmword ptr [rbp]
0000000142cd43d8  4c8d442420           lea      r8, [rsp + 0x20]
0000000142cd43dd  660f6f2d0b083d00     movdqa   xmm5, xmmword ptr [rip + 0x3d080b]
0000000142cd43e5  0f28e3               movaps   xmm4, xmm3
0000000142cd43e8  0f58e3               addps    xmm4, xmm3
0000000142cd43eb  41b903000000         mov      r9d, 3
0000000142cd43f1  488bd6               mov      rdx, rsi
0000000142cd43f4  488bcf               mov      rcx, rdi
0000000142cd43f7  0f28d4               movaps   xmm2, xmm4
0000000142cd43fa  0f28cc               movaps   xmm1, xmm4
0000000142cd43fd  0f59d3               mulps    xmm2, xmm3
0000000142cd4400  0fc6cce6             shufps   xmm1, xmm4, 0xe6
0000000142cd4404  0fc6e4c9             shufps   xmm4, xmm4, 0xc9
0000000142cd4408  0f28c2               movaps   xmm0, xmm2
0000000142cd440b  0fc6c2c1             shufps   xmm0, xmm2, 0xc1
0000000142cd440f  0f54052a073d00       andps    xmm0, xmmword ptr [rip + 0x3d072a]
0000000142cd4416  0f5ce8               subps    xmm5, xmm0
0000000142cd4419  0fc6d2da             shufps   xmm2, xmm2, 0xda
0000000142cd441d  0f54151c073d00       andps    xmm2, xmmword ptr [rip + 0x3d071c]
0000000142cd4424  0f28c3               movaps   xmm0, xmm3
0000000142cd4427  0fc6c3d0             shufps   xmm0, xmm3, 0xd0
0000000142cd442b  0f59c8               mulps    xmm1, xmm0
0000000142cd442e  0fc6dbff             shufps   xmm3, xmm3, 0xff
0000000142cd4432  0f5cea               subps    xmm5, xmm2
0000000142cd4435  0f59e3               mulps    xmm4, xmm3
0000000142cd4438  0f28d5               movaps   xmm2, xmm5
0000000142cd443b  0f28dc               movaps   xmm3, xmm4
0000000142cd443e  0f58d9               addps    xmm3, xmm1
0000000142cd4441  0f5ccc               subps    xmm1, xmm4
0000000142cd4444  0f28c3               movaps   xmm0, xmm3
0000000142cd4447  0fc6c149             shufps   xmm0, xmm1, 0x49
0000000142cd444b  0fc6d9a0             shufps   xmm3, xmm1, 0xa0
0000000142cd444f  0f28cd               movaps   xmm1, xmm5
0000000142cd4452  0fc6c078             shufps   xmm0, xmm0, 0x78
0000000142cd4456  0fc6d04c             shufps   xmm2, xmm0, 0x4c
0000000142cd445a  0fc6c8ed             shufps   xmm1, xmm0, 0xed
0000000142cd445e  0f104510             movups   xmm0, xmmword ptr [rbp + 0x10]
0000000142cd4462  0fc6db88             shufps   xmm3, xmm3, 0x88
0000000142cd4466  0fc6d278             shufps   xmm2, xmm2, 0x78
0000000142cd446a  0fc6c972             shufps   xmm1, xmm1, 0x72
0000000142cd446e  0fc6dde4             shufps   xmm3, xmm5, 0xe4
0000000142cd4472  0f29542420           movaps   xmmword ptr [rsp + 0x20], xmm2
0000000142cd4477  0f294c2430           movaps   xmmword ptr [rsp + 0x30], xmm1
0000000142cd447c  0f295c2440           movaps   xmmword ptr [rsp + 0x40], xmm3
0000000142cd4481  0f29442450           movaps   xmmword ptr [rsp + 0x50], xmm0
0000000142cd4486  e8f53efeff           call     0x142cb8380
0000000142cd448b  c6869001000001       mov      byte ptr [rsi + 0x190], 1
0000000142cd4492  488d8eb0010000       lea      rcx, [rsi + 0x1b0]
0000000142cd4499  488bd6               mov      rdx, rsi
0000000142cd449c  e8cfb4fdff           call     0x142caf970
0000000142cd44a1  8bc3                 mov      eax, ebx
0000000142cd44a3  488b4c2460           mov      rcx, qword ptr [rsp + 0x60]
0000000142cd44a8  4833cc               xor      rcx, rsp
0000000142cd44ab  e890f89eff           call     0x1426c3d40
0000000142cd44b0  4883c470             add      rsp, 0x70
0000000142cd44b4  415e                 pop      r14
0000000142cd44b6  5f                   pop      rdi
0000000142cd44b7  5e                   pop      rsi
0000000142cd44b8  5d                   pop      rbp
0000000142cd44b9  5b                   pop      rbx
0000000142cd44ba  c3                   ret      
