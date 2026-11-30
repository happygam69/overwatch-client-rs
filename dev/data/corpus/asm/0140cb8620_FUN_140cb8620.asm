; 0x140cb8620..0x140cb86c0 linear .pdata disassembly
0000000140cb8620  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140cb8625  57                   push     rdi
0000000140cb8626  4883ec30             sub      rsp, 0x30
0000000140cb862a  8b8120150000         mov      eax, dword ptr [rcx + 0x1520]
0000000140cb8630  488bf9               mov      rdi, rcx
0000000140cb8633  3b05affa4c03         cmp      eax, dword ptr [rip + 0x34cfaaf]
0000000140cb8639  747a                 je       0x140cb86b5
0000000140cb863b  25ffffff1f           and      eax, 0x1fffffff
0000000140cb8640  3dffffff1f           cmp      eax, 0x1fffffff
0000000140cb8645  746e                 je       0x140cb86b5
0000000140cb8647  4881c1d0100000       add      rcx, 0x10d0
0000000140cb864e  e8ad69feff           call     0x140c9f000
0000000140cb8653  4885c0               test     rax, rax
0000000140cb8656  755d                 jne      0x140cb86b5
0000000140cb8658  0f108f40110000       movups   xmm1, xmmword ptr [rdi + 0x1140]
0000000140cb865f  488d8fd0100000       lea      rcx, [rdi + 0x10d0]
0000000140cb8666  0f28d1               movaps   xmm2, xmm1
0000000140cb8669  0f28c1               movaps   xmm0, xmm1
0000000140cb866c  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000140cb8670  0f5997a01a0000       mulps    xmm2, xmmword ptr [rdi + 0x1aa0]
0000000140cb8677  0fc6c100             shufps   xmm0, xmm1, 0
0000000140cb867b  0f5987901a0000       mulps    xmm0, xmmword ptr [rdi + 0x1a90]
0000000140cb8682  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000140cb8686  0f598fb01a0000       mulps    xmm1, xmmword ptr [rdi + 0x1ab0]
0000000140cb868d  0f58d0               addps    xmm2, xmm0
0000000140cb8690  0f58d1               addps    xmm2, xmm1
0000000140cb8693  0f5897c01a0000       addps    xmm2, xmmword ptr [rdi + 0x1ac0]
0000000140cb869a  0f29542420           movaps   xmmword ptr [rsp + 0x20], xmm2
0000000140cb869f  e87c1ffeff           call     0x140c9a620
0000000140cb86a4  488d542420           lea      rdx, [rsp + 0x20]
0000000140cb86a9  488d8fd0100000       lea      rcx, [rdi + 0x10d0]
0000000140cb86b0  e86b9efeff           call     0x140ca2520
0000000140cb86b5  488b5c2440           mov      rbx, qword ptr [rsp + 0x40]
0000000140cb86ba  4883c430             add      rsp, 0x30
0000000140cb86be  5f                   pop      rdi
0000000140cb86bf  c3                   ret      
