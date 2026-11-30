; 0x142cca320..0x142cca40c linear .pdata disassembly
0000000142cca320  4883ec28             sub      rsp, 0x28
0000000142cca324  0f105110             movups   xmm2, xmmword ptr [rcx + 0x10]
0000000142cca328  0f101a               movups   xmm3, xmmword ptr [rdx]
0000000142cca32b  0f29742410           movaps   xmmword ptr [rsp + 0x10], xmm6
0000000142cca330  0f28eb               movaps   xmm5, xmm3
0000000142cca333  0f1031               movups   xmm6, xmmword ptr [rcx]
0000000142cca336  0f5cee               subps    xmm5, xmm6
0000000142cca339  0f293c24             movaps   xmmword ptr [rsp], xmm7
0000000142cca33d  0f28fa               movaps   xmm7, xmm2
0000000142cca340  0f5cfe               subps    xmm7, xmm6
0000000142cca343  0f59ef               mulps    xmm5, xmm7
0000000142cca346  0f28e7               movaps   xmm4, xmm7
0000000142cca349  0f59e7               mulps    xmm4, xmm7
0000000142cca34c  0f28cc               movaps   xmm1, xmm4
0000000142cca34f  0fc6cc99             shufps   xmm1, xmm4, 0x99
0000000142cca353  f30f58e1             addss    xmm4, xmm1
0000000142cca357  0f28c1               movaps   xmm0, xmm1
0000000142cca35a  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cca35e  0f28cd               movaps   xmm1, xmm5
0000000142cca361  0fc6cd99             shufps   xmm1, xmm5, 0x99
0000000142cca365  f30f58e9             addss    xmm5, xmm1
0000000142cca369  f30f58e0             addss    xmm4, xmm0
0000000142cca36d  0f28c1               movaps   xmm0, xmm1
0000000142cca370  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cca374  f30f58e8             addss    xmm5, xmm0
0000000142cca378  0fc6e400             shufps   xmm4, xmm4, 0
0000000142cca37c  0fc6ed00             shufps   xmm5, xmm5, 0
0000000142cca380  0f28c5               movaps   xmm0, xmm5
0000000142cca383  0fc20575a62b0002     cmpleps  xmm0, xmmword ptr [rip + 0x2ba675]
0000000142cca38b  0f50c0               movmskps eax, xmm0
0000000142cca38e  83f80f               cmp      eax, 0xf
0000000142cca391  7426                 je       0x142cca3b9
0000000142cca393  0f2f257e644400       comiss   xmm4, dword ptr [rip + 0x44647e]
0000000142cca39a  761d                 jbe      0x142cca3b9
0000000142cca39c  0f28c4               movaps   xmm0, xmm4
0000000142cca39f  0fc2c502             cmpleps  xmm0, xmm5
0000000142cca3a3  0f50c0               movmskps eax, xmm0
0000000142cca3a6  83f80f               cmp      eax, 0xf
0000000142cca3a9  7411                 je       0x142cca3bc
0000000142cca3ab  0f28d5               movaps   xmm2, xmm5
0000000142cca3ae  0f5ed4               divps    xmm2, xmm4
0000000142cca3b1  0f59d7               mulps    xmm2, xmm7
0000000142cca3b4  0f58d6               addps    xmm2, xmm6
0000000142cca3b7  eb03                 jmp      0x142cca3bc
0000000142cca3b9  0f28d6               movaps   xmm2, xmm6
0000000142cca3bc  0f28742410           movaps   xmm6, xmmword ptr [rsp + 0x10]
0000000142cca3c1  0f5cda               subps    xmm3, xmm2
0000000142cca3c4  f30f105120           movss    xmm2, dword ptr [rcx + 0x20]
0000000142cca3c9  f30f585210           addss    xmm2, dword ptr [rdx + 0x10]
0000000142cca3ce  0f283c24             movaps   xmm7, xmmword ptr [rsp]
0000000142cca3d2  0f59db               mulps    xmm3, xmm3
0000000142cca3d5  f30f59d2             mulss    xmm2, xmm2
0000000142cca3d9  0f28cb               movaps   xmm1, xmm3
0000000142cca3dc  0fc6cb99             shufps   xmm1, xmm3, 0x99
0000000142cca3e0  f30f58d9             addss    xmm3, xmm1
0000000142cca3e4  0f28c1               movaps   xmm0, xmm1
0000000142cca3e7  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cca3eb  f30f58d8             addss    xmm3, xmm0
0000000142cca3ef  0f28c2               movaps   xmm0, xmm2
0000000142cca3f2  0fc6c000             shufps   xmm0, xmm0, 0
0000000142cca3f6  0fc6db00             shufps   xmm3, xmm3, 0
0000000142cca3fa  0fc2d801             cmpltps  xmm3, xmm0
0000000142cca3fe  0f50c3               movmskps eax, xmm3
0000000142cca401  83f80f               cmp      eax, 0xf
0000000142cca404  0f94c0               sete     al
0000000142cca407  4883c428             add      rsp, 0x28
0000000142cca40b  c3                   ret      
