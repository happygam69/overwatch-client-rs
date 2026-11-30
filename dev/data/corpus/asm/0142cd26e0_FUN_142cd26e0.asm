; 0x142cd26e0..0x142cd286a linear .pdata disassembly
0000000142cd26e0  4883ec18             sub      rsp, 0x18
0000000142cd26e4  8b5134               mov      edx, dword ptr [rcx + 0x34]
0000000142cd26e7  4533c0               xor      r8d, r8d
0000000142cd26ea  f30f1025e61d2b00     movss    xmm4, dword ptr [rip + 0x2b1de6]
0000000142cd26f2  0f293424             movaps   xmmword ptr [rsp], xmm6
0000000142cd26f6  83fa04               cmp      edx, 4
0000000142cd26f9  0f8c0b010000         jl       0x142cd280a
0000000142cd26ff  4c8b4918             mov      r9, qword ptr [rcx + 0x18]
0000000142cd2703  8d42fc               lea      eax, [rdx - 4]
0000000142cd2706  0f1031               movups   xmm6, xmmword ptr [rcx]
0000000142cd2709  c1e802               shr      eax, 2
0000000142cd270c  ffc0                 inc      eax
0000000142cd270e  8bc8                 mov      ecx, eax
0000000142cd2710  4d8d5120             lea      r10, [r9 + 0x20]
0000000142cd2714  448d048500000000     lea      r8d, [rax*4]
0000000142cd271c  488d048500000000     lea      rax, [rax*4]
0000000142cd2724  0f1f4000             nop      dword ptr [rax]
0000000142cd2728  0f1f840000000000     nop      dword ptr [rax + rax]
0000000142cd2730  410f105ae0           movups   xmm3, xmmword ptr [r10 - 0x20]
0000000142cd2735  410f102a             movups   xmm5, xmmword ptr [r10]
0000000142cd2739  0f28d3               movaps   xmm2, xmm3
0000000142cd273c  0f59d6               mulps    xmm2, xmm6
0000000142cd273f  0fc6dbff             shufps   xmm3, xmm3, 0xff
0000000142cd2743  0f28ca               movaps   xmm1, xmm2
0000000142cd2746  0f28c2               movaps   xmm0, xmm2
0000000142cd2749  0fc6ca55             shufps   xmm1, xmm2, 0x55
0000000142cd274d  0fc6c200             shufps   xmm0, xmm2, 0
0000000142cd2751  0f58c8               addps    xmm1, xmm0
0000000142cd2754  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000142cd2758  0f58ca               addps    xmm1, xmm2
0000000142cd275b  f30f5cd9             subss    xmm3, xmm1
0000000142cd275f  f30f5ddc             minss    xmm3, xmm4
0000000142cd2763  410f1062f0           movups   xmm4, xmmword ptr [r10 - 0x10]
0000000142cd2768  0f28d4               movaps   xmm2, xmm4
0000000142cd276b  0fc6e4ff             shufps   xmm4, xmm4, 0xff
0000000142cd276f  0f59d6               mulps    xmm2, xmm6
0000000142cd2772  0f28ca               movaps   xmm1, xmm2
0000000142cd2775  0f28c2               movaps   xmm0, xmm2
0000000142cd2778  0fc6ca55             shufps   xmm1, xmm2, 0x55
0000000142cd277c  0fc6c200             shufps   xmm0, xmm2, 0
0000000142cd2780  0f58c8               addps    xmm1, xmm0
0000000142cd2783  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000142cd2787  0f58ca               addps    xmm1, xmm2
0000000142cd278a  0f28d5               movaps   xmm2, xmm5
0000000142cd278d  0f59d6               mulps    xmm2, xmm6
0000000142cd2790  0fc6edff             shufps   xmm5, xmm5, 0xff
0000000142cd2794  f30f5ce1             subss    xmm4, xmm1
0000000142cd2798  0f28ca               movaps   xmm1, xmm2
0000000142cd279b  0f28c2               movaps   xmm0, xmm2
0000000142cd279e  0fc6ca55             shufps   xmm1, xmm2, 0x55
0000000142cd27a2  0fc6c200             shufps   xmm0, xmm2, 0
0000000142cd27a6  0f58c8               addps    xmm1, xmm0
0000000142cd27a9  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000142cd27ad  f30f5de3             minss    xmm4, xmm3
0000000142cd27b1  0f58ca               addps    xmm1, xmm2
0000000142cd27b4  f30f5ce9             subss    xmm5, xmm1
0000000142cd27b8  f30f5dec             minss    xmm5, xmm4
0000000142cd27bc  410f106210           movups   xmm4, xmmword ptr [r10 + 0x10]
0000000142cd27c1  0f28d4               movaps   xmm2, xmm4
0000000142cd27c4  4983c240             add      r10, 0x40
0000000142cd27c8  0f59d6               mulps    xmm2, xmm6
0000000142cd27cb  0fc6e4ff             shufps   xmm4, xmm4, 0xff
0000000142cd27cf  0f28ca               movaps   xmm1, xmm2
0000000142cd27d2  0f28c2               movaps   xmm0, xmm2
0000000142cd27d5  0fc6ca55             shufps   xmm1, xmm2, 0x55
0000000142cd27d9  0fc6c200             shufps   xmm0, xmm2, 0
0000000142cd27dd  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000142cd27e1  0f58c8               addps    xmm1, xmm0
0000000142cd27e4  0f58ca               addps    xmm1, xmm2
0000000142cd27e7  f30f5ce1             subss    xmm4, xmm1
0000000142cd27eb  f30f5de5             minss    xmm4, xmm5
0000000142cd27ef  4883e901             sub      rcx, 1
0000000142cd27f3  0f8537ffffff         jne      0x142cd2730
0000000142cd27f9  443bc2               cmp      r8d, edx
0000000142cd27fc  7c1a                 jl       0x142cd2818
0000000142cd27fe  0f28c4               movaps   xmm0, xmm4
0000000142cd2801  0f283424             movaps   xmm6, xmmword ptr [rsp]
0000000142cd2805  4883c418             add      rsp, 0x18
0000000142cd2809  c3                   ret      
0000000142cd280a  85d2                 test     edx, edx
0000000142cd280c  7e50                 jle      0x142cd285e
0000000142cd280e  0f1031               movups   xmm6, xmmword ptr [rcx]
0000000142cd2811  498bc0               mov      rax, r8
0000000142cd2814  4c8b4918             mov      r9, qword ptr [rcx + 0x18]
0000000142cd2818  48c1e004             shl      rax, 4
0000000142cd281c  4903c1               add      rax, r9
0000000142cd281f  412bd0               sub      edx, r8d
0000000142cd2822  8bca                 mov      ecx, edx
0000000142cd2824  0f1018               movups   xmm3, xmmword ptr [rax]
0000000142cd2827  4883c010             add      rax, 0x10
0000000142cd282b  0f28d3               movaps   xmm2, xmm3
0000000142cd282e  0fc6dbff             shufps   xmm3, xmm3, 0xff
0000000142cd2832  0f59d6               mulps    xmm2, xmm6
0000000142cd2835  0f28ca               movaps   xmm1, xmm2
0000000142cd2838  0f28c2               movaps   xmm0, xmm2
0000000142cd283b  0fc6ca55             shufps   xmm1, xmm2, 0x55
0000000142cd283f  0fc6c200             shufps   xmm0, xmm2, 0
0000000142cd2843  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000142cd2847  0f58c8               addps    xmm1, xmm0
0000000142cd284a  0f58ca               addps    xmm1, xmm2
0000000142cd284d  f30f5cd9             subss    xmm3, xmm1
0000000142cd2851  f30f5ddc             minss    xmm3, xmm4
0000000142cd2855  0f28e3               movaps   xmm4, xmm3
0000000142cd2858  4883e901             sub      rcx, 1
0000000142cd285c  75c6                 jne      0x142cd2824
0000000142cd285e  0f283424             movaps   xmm6, xmmword ptr [rsp]
0000000142cd2862  0f28c4               movaps   xmm0, xmm4
0000000142cd2865  4883c418             add      rsp, 0x18
0000000142cd2869  c3                   ret      
