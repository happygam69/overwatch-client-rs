; 0x140653fb0..0x140654062 linear .pdata disassembly
0000000140653fb0  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140653fb5  48896c2410           mov      qword ptr [rsp + 0x10], rbp
0000000140653fba  4889742418           mov      qword ptr [rsp + 0x18], rsi
0000000140653fbf  57                   push     rdi
0000000140653fc0  4883ec20             sub      rsp, 0x20
0000000140653fc4  488b7908             mov      rdi, qword ptr [rcx + 8]
0000000140653fc8  488daaf00d0000       lea      rbp, [rdx + 0xdf0]
0000000140653fcf  8b594c               mov      ebx, dword ptr [rcx + 0x4c]
0000000140653fd2  48b81e6d2e7b32952b62 movabs   rax, 0x622b95327b2e6d1e
0000000140653fdc  488b0dc5565203       mov      rcx, qword ptr [rip + 0x35256c5]
0000000140653fe3  4803f8               add      rdi, rax
0000000140653fe6  48b88144e4d078acc0d6 movabs   rax, 0xd6c0ac78d0e44481
0000000140653ff0  4833f8               xor      rdi, rax
0000000140653ff3  33c0                 xor      eax, eax
0000000140653ff5  4885d2               test     rdx, rdx
0000000140653ff8  480f44e8             cmove    rbp, rax
0000000140653ffc  e8df8cefff           call     0x14054cce0
0000000140654001  f30f1015df019302     movss    xmm2, dword ptr [rip + 0x29301df]
0000000140654009  0f57c9               xorps    xmm1, xmm1
000000014065400c  f3480f2a0df3dd2103   cvtsi2ss xmm1, qword ptr [rip + 0x321ddf3]
0000000140654015  b810000000           mov      eax, 0x10
000000014065401a  488bcf               mov      rcx, rdi
000000014065401d  f30f5ed1             divss    xmm2, xmm1
0000000140654021  f30f59d0             mulss    xmm2, xmm0
0000000140654025  f3480f2cf2           cvttss2si rsi, xmm2
000000014065402a  3bf0                 cmp      esi, eax
000000014065402c  0f47f0               cmova    esi, eax
000000014065402f  03f3                 add      esi, ebx
0000000140654031  e8ba6befff           call     0x14054abf0
0000000140654036  4885ed               test     rbp, rbp
0000000140654039  7408                 je       0x140654043
000000014065403b  397060               cmp      dword ptr [rax + 0x60], esi
000000014065403e  7403                 je       0x140654043
0000000140654040  897524               mov      dword ptr [rbp + 0x24], esi
0000000140654043  8bd6                 mov      edx, esi
0000000140654045  488d4850             lea      rcx, [rax + 0x50]
0000000140654049  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
000000014065404e  488b6c2438           mov      rbp, qword ptr [rsp + 0x38]
0000000140654053  488b742440           mov      rsi, qword ptr [rsp + 0x40]
0000000140654058  4883c420             add      rsp, 0x20
000000014065405c  5f                   pop      rdi
000000014065405d  e9ae205900           jmp      0x140be6110
