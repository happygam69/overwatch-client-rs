; 0x142cc6090..0x142cc6585 linear .pdata disassembly
0000000142cc6090  488bc4               mov      rax, rsp
0000000142cc6093  4881ecb8000000       sub      rsp, 0xb8
0000000142cc609a  0f2970e8             movaps   xmmword ptr [rax - 0x18], xmm6
0000000142cc609e  410f107110           movups   xmm6, xmmword ptr [r9 + 0x10]
0000000142cc60a3  0f2978d8             movaps   xmmword ptr [rax - 0x28], xmm7
0000000142cc60a7  f30f103d69a74400     movss    xmm7, dword ptr [rip + 0x44a769]
0000000142cc60af  440f2940c8           movaps   xmmword ptr [rax - 0x38], xmm8
0000000142cc60b4  f3450f104020         movss    xmm8, dword ptr [r8 + 0x20]
0000000142cc60ba  440f2948b8           movaps   xmmword ptr [rax - 0x48], xmm9
0000000142cc60bf  450f1009             movups   xmm9, xmmword ptr [r9]
0000000142cc60c3  440f295898           movaps   xmmword ptr [rax - 0x68], xmm11
0000000142cc60c8  410f5cf1             subps    xmm6, xmm9
0000000142cc60cc  450f1018             movups   xmm11, xmmword ptr [r8]
0000000142cc60d0  440f296088           movaps   xmmword ptr [rax - 0x78], xmm12
0000000142cc60d5  410f28eb             movaps   xmm5, xmm11
0000000142cc60d9  440f296c2430         movaps   xmmword ptr [rsp + 0x30], xmm13
0000000142cc60df  410f5ce9             subps    xmm5, xmm9
0000000142cc60e3  440f29742420         movaps   xmmword ptr [rsp + 0x20], xmm14
0000000142cc60e9  f3450f107120         movss    xmm14, dword ptr [r9 + 0x20]
0000000142cc60ef  440f28e6             movaps   xmm12, xmm6
0000000142cc60f3  440f59e6             mulps    xmm12, xmm6
0000000142cc60f7  440f297c2410         movaps   xmmword ptr [rsp + 0x10], xmm15
0000000142cc60fd  450f107810           movups   xmm15, xmmword ptr [r8 + 0x10]
0000000142cc6102  450f5cfb             subps    xmm15, xmm11
0000000142cc6106  0f293424             movaps   xmmword ptr [rsp], xmm6
0000000142cc610a  450f28ef             movaps   xmm13, xmm15
0000000142cc610e  450f59ef             mulps    xmm13, xmm15
0000000142cc6112  410f28cd             movaps   xmm1, xmm13
0000000142cc6116  410fc6cd99           shufps   xmm1, xmm13, 0x99
0000000142cc611b  f3440f58e9           addss    xmm13, xmm1
0000000142cc6120  0f28c1               movaps   xmm0, xmm1
0000000142cc6123  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc6127  410f28cc             movaps   xmm1, xmm12
0000000142cc612b  410fc6cc99           shufps   xmm1, xmm12, 0x99
0000000142cc6130  f3440f58e1           addss    xmm12, xmm1
0000000142cc6135  f3440f58e8           addss    xmm13, xmm0
0000000142cc613a  0f28c1               movaps   xmm0, xmm1
0000000142cc613d  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc6141  f3440f58e0           addss    xmm12, xmm0
0000000142cc6146  450fc6ed00           shufps   xmm13, xmm13, 0
0000000142cc614b  410f28d5             movaps   xmm2, xmm13
0000000142cc614f  410f59d5             mulps    xmm2, xmm13
0000000142cc6153  450fc6e400           shufps   xmm12, xmm12, 0
0000000142cc6158  0f28ca               movaps   xmm1, xmm2
0000000142cc615b  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cc615f  f30f58d1             addss    xmm2, xmm1
0000000142cc6163  0f28c1               movaps   xmm0, xmm1
0000000142cc6166  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc616a  f30f58d0             addss    xmm2, xmm0
0000000142cc616e  0f2fd7               comiss   xmm2, xmm7
0000000142cc6171  410f28d4             movaps   xmm2, xmm12
0000000142cc6175  410f59d4             mulps    xmm2, xmm12
0000000142cc6179  410f97c2             seta     r10b
0000000142cc617d  0f28ca               movaps   xmm1, xmm2
0000000142cc6180  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cc6184  f30f58d1             addss    xmm2, xmm1
0000000142cc6188  0f28c1               movaps   xmm0, xmm1
0000000142cc618b  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc618f  f30f58d0             addss    xmm2, xmm0
0000000142cc6193  0f2fd7               comiss   xmm2, xmm7
0000000142cc6196  0f97c0               seta     al
0000000142cc6199  4584d2               test     r10b, r10b
0000000142cc619c  0f85eb000000         jne      0x142cc628d
0000000142cc61a2  84c0                 test     al, al
0000000142cc61a4  0f85e3000000         jne      0x142cc628d
0000000142cc61aa  410f28d8             movaps   xmm3, xmm8
0000000142cc61ae  410f28e1             movaps   xmm4, xmm9
0000000142cc61b2  410f5ce3             subps    xmm4, xmm11
0000000142cc61b6  410f28e8             movaps   xmm5, xmm8
0000000142cc61ba  f3410f58de           addss    xmm3, xmm14
0000000142cc61bf  0fc6ed00             shufps   xmm5, xmm5, 0
0000000142cc61c3  410f28f6             movaps   xmm6, xmm14
0000000142cc61c7  0fc6f600             shufps   xmm6, xmm6, 0
0000000142cc61cb  0f28d4               movaps   xmm2, xmm4
0000000142cc61ce  0f59d4               mulps    xmm2, xmm4
0000000142cc61d1  0fc6db00             shufps   xmm3, xmm3, 0
0000000142cc61d5  0f28ca               movaps   xmm1, xmm2
0000000142cc61d8  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cc61dc  f30f58d1             addss    xmm2, xmm1
0000000142cc61e0  0f28c1               movaps   xmm0, xmm1
0000000142cc61e3  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc61e7  f30f58d0             addss    xmm2, xmm0
0000000142cc61eb  0f28fa               movaps   xmm7, xmm2
0000000142cc61ee  0fc6fa00             shufps   xmm7, xmm2, 0
0000000142cc61f2  0f2f3d1fa64400       comiss   xmm7, dword ptr [rip + 0x44a61f]
0000000142cc61f9  767e                 jbe      0x142cc6279
0000000142cc61fb  f30f100de1482b00     movss    xmm1, dword ptr [rip + 0x2b48e1]
0000000142cc6203  0f28c3               movaps   xmm0, xmm3
0000000142cc6206  f30f51d2             sqrtss   xmm2, xmm2
0000000142cc620a  0f59c3               mulps    xmm0, xmm3
0000000142cc620d  f30f5eca             divss    xmm1, xmm2
0000000142cc6211  0fc2c701             cmpltps  xmm0, xmm7
0000000142cc6215  0f50c0               movmskps eax, xmm0
0000000142cc6218  0fc6c900             shufps   xmm1, xmm1, 0
0000000142cc621c  0f59cc               mulps    xmm1, xmm4
0000000142cc621f  83f80f               cmp      eax, 0xf
0000000142cc6222  7524                 jne      0x142cc6248
0000000142cc6224  0f28c1               movaps   xmm0, xmm1
0000000142cc6227  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cc622b  0f59c5               mulps    xmm0, xmm5
0000000142cc622e  0f5cd3               subps    xmm2, xmm3
0000000142cc6231  0f59ce               mulps    xmm1, xmm6
0000000142cc6234  410f58c3             addps    xmm0, xmm11
0000000142cc6238  440f5cc9             subps    xmm9, xmm1
0000000142cc623c  0f1101               movups   xmmword ptr [rcx], xmm0
0000000142cc623f  440f110a             movups   xmmword ptr [rdx], xmm9
0000000142cc6243  e9fe020000           jmp      0x142cc6546
0000000142cc6248  f3450f5cc6           subss    xmm8, xmm14
0000000142cc624d  450f58cb             addps    xmm9, xmm11
0000000142cc6251  410f28c0             movaps   xmm0, xmm8
0000000142cc6255  0fc6c000             shufps   xmm0, xmm0, 0
0000000142cc6259  0f59c1               mulps    xmm0, xmm1
0000000142cc625c  410f58c1             addps    xmm0, xmm9
0000000142cc6260  0f5905396a9200       mulps    xmm0, xmmword ptr [rip + 0x926a39]
0000000142cc6267  0f1101               movups   xmmword ptr [rcx], xmm0
0000000142cc626a  0f1102               movups   xmmword ptr [rdx], xmm0
0000000142cc626d  0f28158ce72b00       movaps   xmm2, xmmword ptr [rip + 0x2be78c]
0000000142cc6274  e9cd020000           jmp      0x142cc6546
0000000142cc6279  440f1119             movups   xmmword ptr [rcx], xmm11
0000000142cc627d  440f111a             movups   xmmword ptr [rdx], xmm11
0000000142cc6281  0f281578e72b00       movaps   xmm2, xmmword ptr [rip + 0x2be778]
0000000142cc6288  e9b9020000           jmp      0x142cc6546
0000000142cc628d  440f29542460         movaps   xmmword ptr [rsp + 0x60], xmm10
0000000142cc6293  0f28dd               movaps   xmm3, xmm5
0000000142cc6296  0f59de               mulps    xmm3, xmm6
0000000142cc6299  0f28cb               movaps   xmm1, xmm3
0000000142cc629c  0fc6cb99             shufps   xmm1, xmm3, 0x99
0000000142cc62a0  f30f58d9             addss    xmm3, xmm1
0000000142cc62a4  0f28c1               movaps   xmm0, xmm1
0000000142cc62a7  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc62ab  f30f58d8             addss    xmm3, xmm0
0000000142cc62af  0fc6db00             shufps   xmm3, xmm3, 0
0000000142cc62b3  4584d2               test     r10b, r10b
0000000142cc62b6  751d                 jne      0x142cc62d5
0000000142cc62b8  0f283d41e72b00       movaps   xmm7, xmmword ptr [rip + 0x2be741]
0000000142cc62bf  410f5edc             divps    xmm3, xmm12
0000000142cc62c3  0f28f7               movaps   xmm6, xmm7
0000000142cc62c6  0f5d1d534a3a00       minps    xmm3, xmmword ptr [rip + 0x3a4a53]
0000000142cc62cd  0f5ff3               maxps    xmm6, xmm3
0000000142cc62d0  e928010000           jmp      0x142cc63fd
0000000142cc62d5  410f59ef             mulps    xmm5, xmm15
0000000142cc62d9  0f28cd               movaps   xmm1, xmm5
0000000142cc62dc  0fc6cd99             shufps   xmm1, xmm5, 0x99
0000000142cc62e0  f30f58e9             addss    xmm5, xmm1
0000000142cc62e4  0f28c1               movaps   xmm0, xmm1
0000000142cc62e7  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc62eb  f30f58e8             addss    xmm5, xmm0
0000000142cc62ef  0fc6ed00             shufps   xmm5, xmm5, 0
0000000142cc62f3  84c0                 test     al, al
0000000142cc62f5  7528                 jne      0x142cc631f
0000000142cc62f7  660f6f05a1b42b00     movdqa   xmm0, xmmword ptr [rip + 0x2bb4a1]
0000000142cc62ff  0f2835fae62b00       movaps   xmm6, xmmword ptr [rip + 0x2be6fa]
0000000142cc6306  0f57c5               xorps    xmm0, xmm5
0000000142cc6309  410f5ec5             divps    xmm0, xmm13
0000000142cc630d  0f28fe               movaps   xmm7, xmm6
0000000142cc6310  0f5d05094a3a00       minps    xmm0, xmmword ptr [rip + 0x3a4a09]
0000000142cc6317  0f5ff8               maxps    xmm7, xmm0
0000000142cc631a  e9de000000           jmp      0x142cc63fd
0000000142cc631f  440f2815f9493a00     movaps   xmm10, xmmword ptr [rip + 0x3a49f9]
0000000142cc6327  0f28e6               movaps   xmm4, xmm6
0000000142cc632a  410f59e7             mulps    xmm4, xmm15
0000000142cc632e  410f28f4             movaps   xmm6, xmm12
0000000142cc6332  410f59f5             mulps    xmm6, xmm13
0000000142cc6336  0f28cc               movaps   xmm1, xmm4
0000000142cc6339  0fc6cc99             shufps   xmm1, xmm4, 0x99
0000000142cc633d  f30f58e1             addss    xmm4, xmm1
0000000142cc6341  0f28c1               movaps   xmm0, xmm1
0000000142cc6344  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc6348  f30f58e0             addss    xmm4, xmm0
0000000142cc634c  0fc6e400             shufps   xmm4, xmm4, 0
0000000142cc6350  0f28c4               movaps   xmm0, xmm4
0000000142cc6353  0f59c4               mulps    xmm0, xmm4
0000000142cc6356  0f5cf0               subps    xmm6, xmm0
0000000142cc6359  0f28d6               movaps   xmm2, xmm6
0000000142cc635c  0f59d6               mulps    xmm2, xmm6
0000000142cc635f  0f28ca               movaps   xmm1, xmm2
0000000142cc6362  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cc6366  f30f58d1             addss    xmm2, xmm1
0000000142cc636a  0f28c1               movaps   xmm0, xmm1
0000000142cc636d  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc6371  f30f58d0             addss    xmm2, xmm0
0000000142cc6375  0f2fd7               comiss   xmm2, xmm7
0000000142cc6378  0f281581e62b00       movaps   xmm2, xmmword ptr [rip + 0x2be681]
0000000142cc637f  0f28fa               movaps   xmm7, xmm2
0000000142cc6382  761a                 jbe      0x142cc639e
0000000142cc6384  0f28cc               movaps   xmm1, xmm4
0000000142cc6387  0f28c5               movaps   xmm0, xmm5
0000000142cc638a  0f59cb               mulps    xmm1, xmm3
0000000142cc638d  410f59c4             mulps    xmm0, xmm12
0000000142cc6391  0f5cc8               subps    xmm1, xmm0
0000000142cc6394  0f5ece               divps    xmm1, xmm6
0000000142cc6397  410f5dca             minps    xmm1, xmm10
0000000142cc639b  0f5ff9               maxps    xmm7, xmm1
0000000142cc639e  0f28f4               movaps   xmm6, xmm4
0000000142cc63a1  0f59f7               mulps    xmm6, xmm7
0000000142cc63a4  0f58f3               addps    xmm6, xmm3
0000000142cc63a7  410f5ef4             divps    xmm6, xmm12
0000000142cc63ab  0f28c6               movaps   xmm0, xmm6
0000000142cc63ae  0fc2c201             cmpltps  xmm0, xmm2
0000000142cc63b2  0f50c0               movmskps eax, xmm0
0000000142cc63b5  83f80f               cmp      eax, 0xf
0000000142cc63b8  751e                 jne      0x142cc63d8
0000000142cc63ba  660f6f05deb32b00     movdqa   xmm0, xmmword ptr [rip + 0x2bb3de]
0000000142cc63c2  0f28fa               movaps   xmm7, xmm2
0000000142cc63c5  0f57c5               xorps    xmm0, xmm5
0000000142cc63c8  0f28f2               movaps   xmm6, xmm2
0000000142cc63cb  410f5ec5             divps    xmm0, xmm13
0000000142cc63cf  410f5dc2             minps    xmm0, xmm10
0000000142cc63d3  0f5ff8               maxps    xmm7, xmm0
0000000142cc63d6  eb25                 jmp      0x142cc63fd
0000000142cc63d8  410f28c2             movaps   xmm0, xmm10
0000000142cc63dc  0fc2c601             cmpltps  xmm0, xmm6
0000000142cc63e0  0f50c0               movmskps eax, xmm0
0000000142cc63e3  83f80f               cmp      eax, 0xf
0000000142cc63e6  7515                 jne      0x142cc63fd
0000000142cc63e8  0f5ce5               subps    xmm4, xmm5
0000000142cc63eb  0f28fa               movaps   xmm7, xmm2
0000000142cc63ee  410f28f2             movaps   xmm6, xmm10
0000000142cc63f2  410f5ee5             divps    xmm4, xmm13
0000000142cc63f6  410f5de2             minps    xmm4, xmm10
0000000142cc63fa  0f5ffc               maxps    xmm7, xmm4
0000000142cc63fd  0f593424             mulps    xmm6, xmmword ptr [rsp]
0000000142cc6401  410f59ff             mulps    xmm7, xmm15
0000000142cc6405  410f58f1             addps    xmm6, xmm9
0000000142cc6409  410f58fb             addps    xmm7, xmm11
0000000142cc640d  0f28c6               movaps   xmm0, xmm6
0000000142cc6410  0f28ce               movaps   xmm1, xmm6
0000000142cc6413  0fc6c655             shufps   xmm0, xmm6, 0x55
0000000142cc6417  0f28d6               movaps   xmm2, xmm6
0000000142cc641a  0fc6d6ff             shufps   xmm2, xmm6, 0xff
0000000142cc641e  0f28df               movaps   xmm3, xmm7
0000000142cc6421  0fc6df55             shufps   xmm3, xmm7, 0x55
0000000142cc6425  0f28e7               movaps   xmm4, xmm7
0000000142cc6428  0fc6ceaa             shufps   xmm1, xmm6, 0xaa
0000000142cc642c  0f28ef               movaps   xmm5, xmm7
0000000142cc642f  0fc6e7aa             shufps   xmm4, xmm7, 0xaa
0000000142cc6433  0fc6efff             shufps   xmm5, xmm7, 0xff
0000000142cc6437  0fc6f6e1             shufps   xmm6, xmm6, 0xe1
0000000142cc643b  f30f10f0             movss    xmm6, xmm0
0000000142cc643f  0fc6ffe1             shufps   xmm7, xmm7, 0xe1
0000000142cc6443  f30f10fb             movss    xmm7, xmm3
0000000142cc6447  0fc6f6c6             shufps   xmm6, xmm6, 0xc6
0000000142cc644b  f30f10f1             movss    xmm6, xmm1
0000000142cc644f  0fc6ffc6             shufps   xmm7, xmm7, 0xc6
0000000142cc6453  f30f10fc             movss    xmm7, xmm4
0000000142cc6457  0fc6f627             shufps   xmm6, xmm6, 0x27
0000000142cc645b  f30f10f2             movss    xmm6, xmm2
0000000142cc645f  0fc6ff27             shufps   xmm7, xmm7, 0x27
0000000142cc6463  f30f10fd             movss    xmm7, xmm5
0000000142cc6467  0fc6f639             shufps   xmm6, xmm6, 0x39
0000000142cc646b  410f28d8             movaps   xmm3, xmm8
0000000142cc646f  0fc6ff39             shufps   xmm7, xmm7, 0x39
0000000142cc6473  440f28ce             movaps   xmm9, xmm6
0000000142cc6477  f3410f58de           addss    xmm3, xmm14
0000000142cc647c  440f5ccf             subps    xmm9, xmm7
0000000142cc6480  410f28e0             movaps   xmm4, xmm8
0000000142cc6484  410f28ee             movaps   xmm5, xmm14
0000000142cc6488  0fc6e400             shufps   xmm4, xmm4, 0
0000000142cc648c  0fc6ed00             shufps   xmm5, xmm5, 0
0000000142cc6490  0fc6db00             shufps   xmm3, xmm3, 0
0000000142cc6494  410f28d1             movaps   xmm2, xmm9
0000000142cc6498  410f59d1             mulps    xmm2, xmm9
0000000142cc649c  0f28ca               movaps   xmm1, xmm2
0000000142cc649f  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cc64a3  f30f58d1             addss    xmm2, xmm1
0000000142cc64a7  0f28c1               movaps   xmm0, xmm1
0000000142cc64aa  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc64ae  f30f58d0             addss    xmm2, xmm0
0000000142cc64b2  440f28d2             movaps   xmm10, xmm2
0000000142cc64b6  440fc6d200           shufps   xmm10, xmm2, 0
0000000142cc64bb  440f2f1555a34400     comiss   xmm10, dword ptr [rip + 0x44a355]
0000000142cc64c3  766e                 jbe      0x142cc6533
0000000142cc64c5  f30f100d17462b00     movss    xmm1, dword ptr [rip + 0x2b4617]
0000000142cc64cd  0f28c3               movaps   xmm0, xmm3
0000000142cc64d0  f30f51d2             sqrtss   xmm2, xmm2
0000000142cc64d4  0f59c3               mulps    xmm0, xmm3
0000000142cc64d7  f30f5eca             divss    xmm1, xmm2
0000000142cc64db  410fc2c201           cmpltps  xmm0, xmm10
0000000142cc64e0  0f50c0               movmskps eax, xmm0
0000000142cc64e3  0fc6c900             shufps   xmm1, xmm1, 0
0000000142cc64e7  410f59c9             mulps    xmm1, xmm9
0000000142cc64eb  83f80f               cmp      eax, 0xf
0000000142cc64ee  751e                 jne      0x142cc650e
0000000142cc64f0  0f28c1               movaps   xmm0, xmm1
0000000142cc64f3  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cc64f7  0f59c4               mulps    xmm0, xmm4
0000000142cc64fa  0f5cd3               subps    xmm2, xmm3
0000000142cc64fd  0f59cd               mulps    xmm1, xmm5
0000000142cc6500  0f58c7               addps    xmm0, xmm7
0000000142cc6503  0f5cf1               subps    xmm6, xmm1
0000000142cc6506  0f1101               movups   xmmword ptr [rcx], xmm0
0000000142cc6509  0f1132               movups   xmmword ptr [rdx], xmm6
0000000142cc650c  eb32                 jmp      0x142cc6540
0000000142cc650e  f3450f5cc6           subss    xmm8, xmm14
0000000142cc6513  0f58f7               addps    xmm6, xmm7
0000000142cc6516  410f28c0             movaps   xmm0, xmm8
0000000142cc651a  0fc6c000             shufps   xmm0, xmm0, 0
0000000142cc651e  0f59c1               mulps    xmm0, xmm1
0000000142cc6521  0f58c6               addps    xmm0, xmm6
0000000142cc6524  0f590575679200       mulps    xmm0, xmmword ptr [rip + 0x926775]
0000000142cc652b  0f1101               movups   xmmword ptr [rcx], xmm0
0000000142cc652e  0f1102               movups   xmmword ptr [rdx], xmm0
0000000142cc6531  eb06                 jmp      0x142cc6539
0000000142cc6533  0f1139               movups   xmmword ptr [rcx], xmm7
0000000142cc6536  0f113a               movups   xmmword ptr [rdx], xmm7
0000000142cc6539  0f2815c0e42b00       movaps   xmm2, xmmword ptr [rip + 0x2be4c0]
0000000142cc6540  440f28542460         movaps   xmm10, xmmword ptr [rsp + 0x60]
0000000142cc6546  440f286c2430         movaps   xmm13, xmmword ptr [rsp + 0x30]
0000000142cc654c  4c8d9c24b8000000     lea      r11, [rsp + 0xb8]
0000000142cc6554  410f2873e8           movaps   xmm6, xmmword ptr [r11 - 0x18]
0000000142cc6559  0f28c2               movaps   xmm0, xmm2
0000000142cc655c  410f287bd8           movaps   xmm7, xmmword ptr [r11 - 0x28]
0000000142cc6561  450f2843c8           movaps   xmm8, xmmword ptr [r11 - 0x38]
0000000142cc6566  450f284bb8           movaps   xmm9, xmmword ptr [r11 - 0x48]
0000000142cc656b  450f285b98           movaps   xmm11, xmmword ptr [r11 - 0x68]
0000000142cc6570  450f286388           movaps   xmm12, xmmword ptr [r11 - 0x78]
0000000142cc6575  440f28742420         movaps   xmm14, xmmword ptr [rsp + 0x20]
0000000142cc657b  440f287c2410         movaps   xmm15, xmmword ptr [rsp + 0x10]
0000000142cc6581  498be3               mov      rsp, r11
0000000142cc6584  c3                   ret      
