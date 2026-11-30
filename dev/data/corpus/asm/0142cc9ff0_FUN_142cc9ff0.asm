; 0x142cc9ff0..0x142cca31a linear .pdata disassembly
0000000142cc9ff0  4881ec98000000       sub      rsp, 0x98
0000000142cc9ff7  0f297c2470           movaps   xmmword ptr [rsp + 0x70], xmm7
0000000142cc9ffc  f30f103d14684400     movss    xmm7, dword ptr [rip + 0x446814]
0000000142cca004  440f294c2450         movaps   xmmword ptr [rsp + 0x50], xmm9
0000000142cca00a  440f29542440         movaps   xmmword ptr [rsp + 0x40], xmm10
0000000142cca010  440f295c2430         movaps   xmmword ptr [rsp + 0x30], xmm11
0000000142cca016  f3440f105920         movss    xmm11, dword ptr [rcx + 0x20]
0000000142cca01c  f3440f585a20         addss    xmm11, dword ptr [rdx + 0x20]
0000000142cca022  440f29642420         movaps   xmmword ptr [rsp + 0x20], xmm12
0000000142cca028  440f106110           movups   xmm12, xmmword ptr [rcx + 0x10]
0000000142cca02d  440f296c2410         movaps   xmmword ptr [rsp + 0x10], xmm13
0000000142cca033  440f106a10           movups   xmm13, xmmword ptr [rdx + 0x10]
0000000142cca038  440f5c2a             subps    xmm13, xmmword ptr [rdx]
0000000142cca03c  440f293424           movaps   xmmword ptr [rsp], xmm14
0000000142cca041  440f1031             movups   xmm14, xmmword ptr [rcx]
0000000142cca045  450f5ce6             subps    xmm12, xmm14
0000000142cca049  450fc6db00           shufps   xmm11, xmm11, 0
0000000142cca04e  410f28de             movaps   xmm3, xmm14
0000000142cca052  0f5c1a               subps    xmm3, xmmword ptr [rdx]
0000000142cca055  450f28cd             movaps   xmm9, xmm13
0000000142cca059  450f59cd             mulps    xmm9, xmm13
0000000142cca05d  450f28d4             movaps   xmm10, xmm12
0000000142cca061  450f59d4             mulps    xmm10, xmm12
0000000142cca065  410f28ca             movaps   xmm1, xmm10
0000000142cca069  410fc6ca99           shufps   xmm1, xmm10, 0x99
0000000142cca06e  f3440f58d1           addss    xmm10, xmm1
0000000142cca073  0f28c1               movaps   xmm0, xmm1
0000000142cca076  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cca07a  410f28c9             movaps   xmm1, xmm9
0000000142cca07e  410fc6c999           shufps   xmm1, xmm9, 0x99
0000000142cca083  f3440f58c9           addss    xmm9, xmm1
0000000142cca088  f3440f58d0           addss    xmm10, xmm0
0000000142cca08d  0f28c1               movaps   xmm0, xmm1
0000000142cca090  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cca094  f3440f58c8           addss    xmm9, xmm0
0000000142cca099  450fc6d200           shufps   xmm10, xmm10, 0
0000000142cca09e  410f28d2             movaps   xmm2, xmm10
0000000142cca0a2  410f59d2             mulps    xmm2, xmm10
0000000142cca0a6  450fc6c900           shufps   xmm9, xmm9, 0
0000000142cca0ab  0f28ca               movaps   xmm1, xmm2
0000000142cca0ae  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cca0b2  f30f58d1             addss    xmm2, xmm1
0000000142cca0b6  0f28c1               movaps   xmm0, xmm1
0000000142cca0b9  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cca0bd  f30f58d0             addss    xmm2, xmm0
0000000142cca0c1  0f2fd7               comiss   xmm2, xmm7
0000000142cca0c4  410f28d1             movaps   xmm2, xmm9
0000000142cca0c8  410f59d1             mulps    xmm2, xmm9
0000000142cca0cc  0f97c1               seta     cl
0000000142cca0cf  0f28ca               movaps   xmm1, xmm2
0000000142cca0d2  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cca0d6  f30f58d1             addss    xmm2, xmm1
0000000142cca0da  0f28c1               movaps   xmm0, xmm1
0000000142cca0dd  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cca0e1  f30f58d0             addss    xmm2, xmm0
0000000142cca0e5  0f2fd7               comiss   xmm2, xmm7
0000000142cca0e8  0f97c0               seta     al
0000000142cca0eb  84c9                 test     cl, cl
0000000142cca0ed  752e                 jne      0x142cca11d
0000000142cca0ef  84c0                 test     al, al
0000000142cca0f1  752a                 jne      0x142cca11d
0000000142cca0f3  0f59db               mulps    xmm3, xmm3
0000000142cca0f6  0f28cb               movaps   xmm1, xmm3
0000000142cca0f9  0fc6cb99             shufps   xmm1, xmm3, 0x99
0000000142cca0fd  f30f58d9             addss    xmm3, xmm1
0000000142cca101  0f28c1               movaps   xmm0, xmm1
0000000142cca104  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cca108  f30f58d8             addss    xmm3, xmm0
0000000142cca10c  0fc6db00             shufps   xmm3, xmm3, 0
0000000142cca110  410fc2db01           cmpltps  xmm3, xmm11
0000000142cca115  0f50c3               movmskps eax, xmm3
0000000142cca118  e9c7010000           jmp      0x142cca2e4
0000000142cca11d  0f28eb               movaps   xmm5, xmm3
0000000142cca120  410f59ed             mulps    xmm5, xmm13
0000000142cca124  0f28cd               movaps   xmm1, xmm5
0000000142cca127  0fc6cd99             shufps   xmm1, xmm5, 0x99
0000000142cca12b  f30f58e9             addss    xmm5, xmm1
0000000142cca12f  0f28c1               movaps   xmm0, xmm1
0000000142cca132  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cca136  f30f58e8             addss    xmm5, xmm0
0000000142cca13a  0fc6ed00             shufps   xmm5, xmm5, 0
0000000142cca13e  84c9                 test     cl, cl
0000000142cca140  751d                 jne      0x142cca15f
0000000142cca142  0f2825b7a82b00       movaps   xmm4, xmmword ptr [rip + 0x2ba8b7]
0000000142cca149  410f5ee9             divps    xmm5, xmm9
0000000142cca14d  0f28d4               movaps   xmm2, xmm4
0000000142cca150  0f5d2dc90b3a00       minps    xmm5, xmmword ptr [rip + 0x3a0bc9]
0000000142cca157  0f5fd5               maxps    xmm2, xmm5
0000000142cca15a  e94a010000           jmp      0x142cca2a9
0000000142cca15f  410f59dc             mulps    xmm3, xmm12
0000000142cca163  0f28cb               movaps   xmm1, xmm3
0000000142cca166  0fc6cb99             shufps   xmm1, xmm3, 0x99
0000000142cca16a  f30f58d9             addss    xmm3, xmm1
0000000142cca16e  0f28c1               movaps   xmm0, xmm1
0000000142cca171  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cca175  f30f58d8             addss    xmm3, xmm0
0000000142cca179  0fc6db00             shufps   xmm3, xmm3, 0
0000000142cca17d  84c0                 test     al, al
0000000142cca17f  7528                 jne      0x142cca1a9
0000000142cca181  660f6f0517762b00     movdqa   xmm0, xmmword ptr [rip + 0x2b7617]
0000000142cca189  0f281570a82b00       movaps   xmm2, xmmword ptr [rip + 0x2ba870]
0000000142cca190  0f57c3               xorps    xmm0, xmm3
0000000142cca193  410f5ec2             divps    xmm0, xmm10
0000000142cca197  0f28e2               movaps   xmm4, xmm2
0000000142cca19a  0f5d057f0b3a00       minps    xmm0, xmmword ptr [rip + 0x3a0b7f]
0000000142cca1a1  0f5fe0               maxps    xmm4, xmm0
0000000142cca1a4  e900010000           jmp      0x142cca2a9
0000000142cca1a9  0f29b42480000000     movaps   xmmword ptr [rsp + 0x80], xmm6
0000000142cca1b1  410f28e1             movaps   xmm4, xmm9
0000000142cca1b5  410f28f5             movaps   xmm6, xmm13
0000000142cca1b9  410f59e2             mulps    xmm4, xmm10
0000000142cca1bd  410f59f4             mulps    xmm6, xmm12
0000000142cca1c1  440f29442460         movaps   xmmword ptr [rsp + 0x60], xmm8
0000000142cca1c7  440f2805510b3a00     movaps   xmm8, xmmword ptr [rip + 0x3a0b51]
0000000142cca1cf  0f28ce               movaps   xmm1, xmm6
0000000142cca1d2  0fc6ce99             shufps   xmm1, xmm6, 0x99
0000000142cca1d6  f30f58f1             addss    xmm6, xmm1
0000000142cca1da  0f28c1               movaps   xmm0, xmm1
0000000142cca1dd  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cca1e1  f30f58f0             addss    xmm6, xmm0
0000000142cca1e5  0fc6f600             shufps   xmm6, xmm6, 0
0000000142cca1e9  0f28c6               movaps   xmm0, xmm6
0000000142cca1ec  0f59c6               mulps    xmm0, xmm6
0000000142cca1ef  0f5ce0               subps    xmm4, xmm0
0000000142cca1f2  0f28d4               movaps   xmm2, xmm4
0000000142cca1f5  0f59d4               mulps    xmm2, xmm4
0000000142cca1f8  0f28ca               movaps   xmm1, xmm2
0000000142cca1fb  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cca1ff  f30f58d1             addss    xmm2, xmm1
0000000142cca203  0f28c1               movaps   xmm0, xmm1
0000000142cca206  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cca20a  f30f58d0             addss    xmm2, xmm0
0000000142cca20e  0f2fd7               comiss   xmm2, xmm7
0000000142cca211  0f283de8a72b00       movaps   xmm7, xmmword ptr [rip + 0x2ba7e8]
0000000142cca218  761f                 jbe      0x142cca239
0000000142cca21a  0f28ce               movaps   xmm1, xmm6
0000000142cca21d  0f28c3               movaps   xmm0, xmm3
0000000142cca220  0f59cd               mulps    xmm1, xmm5
0000000142cca223  410f59c1             mulps    xmm0, xmm9
0000000142cca227  0f5cc8               subps    xmm1, xmm0
0000000142cca22a  0f5ecc               divps    xmm1, xmm4
0000000142cca22d  0f28e7               movaps   xmm4, xmm7
0000000142cca230  410f5dc8             minps    xmm1, xmm8
0000000142cca234  0f5fe1               maxps    xmm4, xmm1
0000000142cca237  eb03                 jmp      0x142cca23c
0000000142cca239  0f28e7               movaps   xmm4, xmm7
0000000142cca23c  0f28d6               movaps   xmm2, xmm6
0000000142cca23f  0f59d4               mulps    xmm2, xmm4
0000000142cca242  0f58d5               addps    xmm2, xmm5
0000000142cca245  410f5ed1             divps    xmm2, xmm9
0000000142cca249  0f28c2               movaps   xmm0, xmm2
0000000142cca24c  0fc2c701             cmpltps  xmm0, xmm7
0000000142cca250  0f50c0               movmskps eax, xmm0
0000000142cca253  83f80f               cmp      eax, 0xf
0000000142cca256  751e                 jne      0x142cca276
0000000142cca258  660f6f0540752b00     movdqa   xmm0, xmmword ptr [rip + 0x2b7540]
0000000142cca260  0f28e7               movaps   xmm4, xmm7
0000000142cca263  0f57c3               xorps    xmm0, xmm3
0000000142cca266  0f28d7               movaps   xmm2, xmm7
0000000142cca269  410f5ec2             divps    xmm0, xmm10
0000000142cca26d  410f5dc0             minps    xmm0, xmm8
0000000142cca271  0f5fe0               maxps    xmm4, xmm0
0000000142cca274  eb25                 jmp      0x142cca29b
0000000142cca276  410f28c0             movaps   xmm0, xmm8
0000000142cca27a  0fc2c201             cmpltps  xmm0, xmm2
0000000142cca27e  0f50c0               movmskps eax, xmm0
0000000142cca281  83f80f               cmp      eax, 0xf
0000000142cca284  7515                 jne      0x142cca29b
0000000142cca286  0f5cf3               subps    xmm6, xmm3
0000000142cca289  0f28e7               movaps   xmm4, xmm7
0000000142cca28c  410f28d0             movaps   xmm2, xmm8
0000000142cca290  410f5ef2             divps    xmm6, xmm10
0000000142cca294  410f5df0             minps    xmm6, xmm8
0000000142cca298  0f5fe6               maxps    xmm4, xmm6
0000000142cca29b  0f28b42480000000     movaps   xmm6, xmmword ptr [rsp + 0x80]
0000000142cca2a3  440f28442460         movaps   xmm8, xmmword ptr [rsp + 0x60]
0000000142cca2a9  410f59d5             mulps    xmm2, xmm13
0000000142cca2ad  410f59e4             mulps    xmm4, xmm12
0000000142cca2b1  450f59db             mulps    xmm11, xmm11
0000000142cca2b5  0f5812               addps    xmm2, xmmword ptr [rdx]
0000000142cca2b8  410f58e6             addps    xmm4, xmm14
0000000142cca2bc  0f5cd4               subps    xmm2, xmm4
0000000142cca2bf  0f59d2               mulps    xmm2, xmm2
0000000142cca2c2  0f28ca               movaps   xmm1, xmm2
0000000142cca2c5  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cca2c9  f30f58d1             addss    xmm2, xmm1
0000000142cca2cd  0f28c1               movaps   xmm0, xmm1
0000000142cca2d0  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cca2d4  f30f58d0             addss    xmm2, xmm0
0000000142cca2d8  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cca2dc  410fc2d301           cmpltps  xmm2, xmm11
0000000142cca2e1  0f50c2               movmskps eax, xmm2
0000000142cca2e4  0f287c2470           movaps   xmm7, xmmword ptr [rsp + 0x70]
0000000142cca2e9  83f80f               cmp      eax, 0xf
0000000142cca2ec  440f284c2450         movaps   xmm9, xmmword ptr [rsp + 0x50]
0000000142cca2f2  440f28542440         movaps   xmm10, xmmword ptr [rsp + 0x40]
0000000142cca2f8  0f94c0               sete     al
0000000142cca2fb  440f285c2430         movaps   xmm11, xmmword ptr [rsp + 0x30]
0000000142cca301  440f28642420         movaps   xmm12, xmmword ptr [rsp + 0x20]
0000000142cca307  440f286c2410         movaps   xmm13, xmmword ptr [rsp + 0x10]
0000000142cca30d  440f283424           movaps   xmm14, xmmword ptr [rsp]
0000000142cca312  4881c498000000       add      rsp, 0x98
0000000142cca319  c3                   ret      
