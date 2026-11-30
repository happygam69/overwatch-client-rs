; 0x142cd38d0..0x142cd3993 linear .pdata disassembly
0000000142cd38d0  4883ec18             sub      rsp, 0x18
0000000142cd38d4  0f1029               movups   xmm5, xmmword ptr [rcx]
0000000142cd38d7  4c8bc9               mov      r9, rcx
0000000142cd38da  0f293424             movaps   xmmword ptr [rsp], xmm6
0000000142cd38de  33c9                 xor      ecx, ecx
0000000142cd38e0  410f1030             movups   xmm6, xmmword ptr [r8]
0000000142cd38e4  0f28de               movaps   xmm3, xmm6
0000000142cd38e7  410f106110           movups   xmm4, xmmword ptr [r9 + 0x10]
0000000142cd38ec  0f59dd               mulps    xmm3, xmm5
0000000142cd38ef  0f28d4               movaps   xmm2, xmm4
0000000142cd38f2  0f59d6               mulps    xmm2, xmm6
0000000142cd38f5  0f28cb               movaps   xmm1, xmm3
0000000142cd38f8  0fc6cb99             shufps   xmm1, xmm3, 0x99
0000000142cd38fc  f30f58d9             addss    xmm3, xmm1
0000000142cd3900  0f28c1               movaps   xmm0, xmm1
0000000142cd3903  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cd3907  0f28ca               movaps   xmm1, xmm2
0000000142cd390a  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cd390e  f30f58d1             addss    xmm2, xmm1
0000000142cd3912  f30f58d8             addss    xmm3, xmm0
0000000142cd3916  0f28c1               movaps   xmm0, xmm1
0000000142cd3919  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cd391d  f30f58d0             addss    xmm2, xmm0
0000000142cd3921  0fc6db00             shufps   xmm3, xmm3, 0
0000000142cd3925  0f28c3               movaps   xmm0, xmm3
0000000142cd3928  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cd392c  0fc2c201             cmpltps  xmm0, xmm2
0000000142cd3930  0f50c0               movmskps eax, xmm0
0000000142cd3933  83f80f               cmp      eax, 0xf
0000000142cd3936  750b                 jne      0x142cd3943
0000000142cd3938  0f28ec               movaps   xmm5, xmm4
0000000142cd393b  0f28da               movaps   xmm3, xmm2
0000000142cd393e  b901000000           mov      ecx, 1
0000000142cd3943  410f106120           movups   xmm4, xmmword ptr [r9 + 0x20]
0000000142cd3948  0f28d4               movaps   xmm2, xmm4
0000000142cd394b  0f59d6               mulps    xmm2, xmm6
0000000142cd394e  0f28ca               movaps   xmm1, xmm2
0000000142cd3951  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cd3955  f30f58d1             addss    xmm2, xmm1
0000000142cd3959  0f28c1               movaps   xmm0, xmm1
0000000142cd395c  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cd3960  f30f58d0             addss    xmm2, xmm0
0000000142cd3964  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cd3968  0fc2da01             cmpltps  xmm3, xmm2
0000000142cd396c  0f50c3               movmskps eax, xmm3
0000000142cd396f  83f80f               cmp      eax, 0xf
0000000142cd3972  7511                 jne      0x142cd3985
0000000142cd3974  0f1122               movups   xmmword ptr [rdx], xmm4
0000000142cd3977  b802000000           mov      eax, 2
0000000142cd397c  0f283424             movaps   xmm6, xmmword ptr [rsp]
0000000142cd3980  4883c418             add      rsp, 0x18
0000000142cd3984  c3                   ret      
0000000142cd3985  0f283424             movaps   xmm6, xmmword ptr [rsp]
0000000142cd3989  8bc1                 mov      eax, ecx
0000000142cd398b  0f112a               movups   xmmword ptr [rdx], xmm5
0000000142cd398e  4883c418             add      rsp, 0x18
0000000142cd3992  c3                   ret      
