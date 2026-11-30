; 0x141b50740..0x141b507ca linear .pdata disassembly
0000000141b50740  4053                 push     rbx
0000000141b50742  4883ec20             sub      rsp, 0x20
0000000141b50746  0fb74102             movzx    eax, word ptr [rcx + 2]
0000000141b5074a  488bda               mov      rbx, rdx
0000000141b5074d  6683f801             cmp      ax, 1
0000000141b50751  751c                 jne      0x141b5076f
0000000141b50753  f3410f1000           movss    xmm0, dword ptr [r8]
0000000141b50758  0f28cb               movaps   xmm1, xmm3
0000000141b5075b  e890060000           call     0x141b50df0
0000000141b50760  0fc6c000             shufps   xmm0, xmm0, 0
0000000141b50764  b001                 mov      al, 1
0000000141b50766  0f1103               movups   xmmword ptr [rbx], xmm0
0000000141b50769  4883c420             add      rsp, 0x20
0000000141b5076d  5b                   pop      rbx
0000000141b5076e  c3                   ret      
0000000141b5076f  6683f802             cmp      ax, 2
0000000141b50773  7522                 jne      0x141b50797
0000000141b50775  f3410f104804         movss    xmm1, dword ptr [r8 + 4]
0000000141b5077b  0f28d3               movaps   xmm2, xmm3
0000000141b5077e  f3410f1000           movss    xmm0, dword ptr [r8]
0000000141b50783  e888090000           call     0x141b51110
0000000141b50788  0fc6c000             shufps   xmm0, xmm0, 0
0000000141b5078c  b001                 mov      al, 1
0000000141b5078e  0f1103               movups   xmmword ptr [rbx], xmm0
0000000141b50791  4883c420             add      rsp, 0x20
0000000141b50795  5b                   pop      rbx
0000000141b50796  c3                   ret      
0000000141b50797  6683f803             cmp      ax, 3
0000000141b5079b  7525                 jne      0x141b507c2
0000000141b5079d  f3410f105008         movss    xmm2, dword ptr [r8 + 8]
0000000141b507a3  f3410f104804         movss    xmm1, dword ptr [r8 + 4]
0000000141b507a9  f3410f1000           movss    xmm0, dword ptr [r8]
0000000141b507ae  e81d0f0000           call     0x141b516d0
0000000141b507b3  0fc6c000             shufps   xmm0, xmm0, 0
0000000141b507b7  b001                 mov      al, 1
0000000141b507b9  0f1103               movups   xmmword ptr [rbx], xmm0
0000000141b507bc  4883c420             add      rsp, 0x20
0000000141b507c0  5b                   pop      rbx
0000000141b507c1  c3                   ret      
0000000141b507c2  32c0                 xor      al, al
0000000141b507c4  4883c420             add      rsp, 0x20
0000000141b507c8  5b                   pop      rbx
0000000141b507c9  c3                   ret      
