; 0x142cc5bc0..0x142cc608d linear .pdata disassembly
0000000142cc5bc0  488bc4               mov      rax, rsp
0000000142cc5bc3  4881ecd8000000       sub      rsp, 0xd8
0000000142cc5bca  0f1002               movups   xmm0, xmmword ptr [rdx]
0000000142cc5bcd  660f6f1dcbbb2b00     movdqa   xmm3, xmmword ptr [rip + 0x2bbbcb]
0000000142cc5bd5  0f2970e8             movaps   xmmword ptr [rax - 0x18], xmm6
0000000142cc5bd9  0f2978d8             movaps   xmmword ptr [rax - 0x28], xmm7
0000000142cc5bdd  440f2940c8           movaps   xmmword ptr [rax - 0x38], xmm8
0000000142cc5be2  440f2948b8           movaps   xmmword ptr [rax - 0x48], xmm9
0000000142cc5be7  440f2950a8           movaps   xmmword ptr [rax - 0x58], xmm10
0000000142cc5bec  440f295898           movaps   xmmword ptr [rax - 0x68], xmm11
0000000142cc5bf1  440f296088           movaps   xmmword ptr [rax - 0x78], xmm12
0000000142cc5bf6  440f296c2450         movaps   xmmword ptr [rsp + 0x50], xmm13
0000000142cc5bfc  440f1029             movups   xmm13, xmmword ptr [rcx]
0000000142cc5c00  440f29742440         movaps   xmmword ptr [rsp + 0x40], xmm14
0000000142cc5c06  410f28d5             movaps   xmm2, xmm13
0000000142cc5c0a  440f107110           movups   xmm14, xmmword ptr [rcx + 0x10]
0000000142cc5c0f  0f5cd0               subps    xmm2, xmm0
0000000142cc5c12  410f28fe             movaps   xmm7, xmm14
0000000142cc5c16  440f297c2430         movaps   xmmword ptr [rsp + 0x30], xmm15
0000000142cc5c1c  440f107920           movups   xmm15, xmmword ptr [rcx + 0x20]
0000000142cc5c21  0f5cf8               subps    xmm7, xmm0
0000000142cc5c24  450f28e7             movaps   xmm12, xmm15
0000000142cc5c28  440f5ce0             subps    xmm12, xmm0
0000000142cc5c2c  0f28e2               movaps   xmm4, xmm2
0000000142cc5c2f  0f291424             movaps   xmmword ptr [rsp], xmm2
0000000142cc5c33  440f28c2             movaps   xmm8, xmm2
0000000142cc5c37  0f28f7               movaps   xmm6, xmm7
0000000142cc5c3a  440f28d7             movaps   xmm10, xmm7
0000000142cc5c3e  0f5cf2               subps    xmm6, xmm2
0000000142cc5c41  440f28cf             movaps   xmm9, xmm7
0000000142cc5c45  450f28dc             movaps   xmm11, xmm12
0000000142cc5c49  440f29642410         movaps   xmmword ptr [rsp + 0x10], xmm12
0000000142cc5c4f  0f59e6               mulps    xmm4, xmm6
0000000142cc5c52  440f59d6             mulps    xmm10, xmm6
0000000142cc5c56  0f28cc               movaps   xmm1, xmm4
0000000142cc5c59  0fc6cc99             shufps   xmm1, xmm4, 0x99
0000000142cc5c5d  f30f58e1             addss    xmm4, xmm1
0000000142cc5c61  0f28c1               movaps   xmm0, xmm1
0000000142cc5c64  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc5c68  410f28ca             movaps   xmm1, xmm10
0000000142cc5c6c  410fc6ca99           shufps   xmm1, xmm10, 0x99
0000000142cc5c71  f3440f58d1           addss    xmm10, xmm1
0000000142cc5c76  f30f58e0             addss    xmm4, xmm0
0000000142cc5c7a  0f28c1               movaps   xmm0, xmm1
0000000142cc5c7d  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc5c81  f3440f58d0           addss    xmm10, xmm0
0000000142cc5c86  0fc6e400             shufps   xmm4, xmm4, 0
0000000142cc5c8a  0f57e3               xorps    xmm4, xmm3
0000000142cc5c8d  0f29642420           movaps   xmmword ptr [rsp + 0x20], xmm4
0000000142cc5c92  410f28e4             movaps   xmm4, xmm12
0000000142cc5c96  0f5ce2               subps    xmm4, xmm2
0000000142cc5c99  450fc6d200           shufps   xmm10, xmm10, 0
0000000142cc5c9e  410f28d4             movaps   xmm2, xmm12
0000000142cc5ca2  0f5cd7               subps    xmm2, xmm7
0000000142cc5ca5  440f59c4             mulps    xmm8, xmm4
0000000142cc5ca9  440f59dc             mulps    xmm11, xmm4
0000000142cc5cad  440f59ca             mulps    xmm9, xmm2
0000000142cc5cb1  410f28c8             movaps   xmm1, xmm8
0000000142cc5cb5  440f59e2             mulps    xmm12, xmm2
0000000142cc5cb9  410fc6c899           shufps   xmm1, xmm8, 0x99
0000000142cc5cbe  f3440f58c1           addss    xmm8, xmm1
0000000142cc5cc3  0f28c1               movaps   xmm0, xmm1
0000000142cc5cc6  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc5cca  410f28cb             movaps   xmm1, xmm11
0000000142cc5cce  410fc6cb99           shufps   xmm1, xmm11, 0x99
0000000142cc5cd3  f3440f58d9           addss    xmm11, xmm1
0000000142cc5cd8  f3440f58c0           addss    xmm8, xmm0
0000000142cc5cdd  0f28c1               movaps   xmm0, xmm1
0000000142cc5ce0  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc5ce4  410f28c9             movaps   xmm1, xmm9
0000000142cc5ce8  410fc6c999           shufps   xmm1, xmm9, 0x99
0000000142cc5ced  f3440f58d8           addss    xmm11, xmm0
0000000142cc5cf2  0f28c1               movaps   xmm0, xmm1
0000000142cc5cf5  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc5cf9  f3440f58c9           addss    xmm9, xmm1
0000000142cc5cfe  410f28cc             movaps   xmm1, xmm12
0000000142cc5d02  450fc6c000           shufps   xmm8, xmm8, 0
0000000142cc5d07  410fc6cc99           shufps   xmm1, xmm12, 0x99
0000000142cc5d0c  440f57c3             xorps    xmm8, xmm3
0000000142cc5d10  450fc6db00           shufps   xmm11, xmm11, 0
0000000142cc5d15  f3440f58c8           addss    xmm9, xmm0
0000000142cc5d1a  0f28c1               movaps   xmm0, xmm1
0000000142cc5d1d  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc5d21  f3440f58e1           addss    xmm12, xmm1
0000000142cc5d26  450fc6c900           shufps   xmm9, xmm9, 0
0000000142cc5d2b  440f57cb             xorps    xmm9, xmm3
0000000142cc5d2f  0f28ec               movaps   xmm5, xmm4
0000000142cc5d32  0fc6ecc9             shufps   xmm5, xmm4, 0xc9
0000000142cc5d36  0f28d7               movaps   xmm2, xmm7
0000000142cc5d39  0f59ee               mulps    xmm5, xmm6
0000000142cc5d3c  f3440f58e0           addss    xmm12, xmm0
0000000142cc5d41  0fc6f6c9             shufps   xmm6, xmm6, 0xc9
0000000142cc5d45  0f59f4               mulps    xmm6, xmm4
0000000142cc5d48  0f28e7               movaps   xmm4, xmm7
0000000142cc5d4b  0fc6e7c9             shufps   xmm4, xmm7, 0xc9
0000000142cc5d4f  450fc6e400           shufps   xmm12, xmm12, 0
0000000142cc5d54  0f5cee               subps    xmm5, xmm6
0000000142cc5d57  0f28742410           movaps   xmm6, xmmword ptr [rsp + 0x10]
0000000142cc5d5c  0f28de               movaps   xmm3, xmm6
0000000142cc5d5f  0f28c6               movaps   xmm0, xmm6
0000000142cc5d62  0fc6dec9             shufps   xmm3, xmm6, 0xc9
0000000142cc5d66  0f59d3               mulps    xmm2, xmm3
0000000142cc5d69  0f59c4               mulps    xmm0, xmm4
0000000142cc5d6c  0fc6edc9             shufps   xmm5, xmm5, 0xc9
0000000142cc5d70  0f5cd0               subps    xmm2, xmm0
0000000142cc5d73  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000142cc5d77  0f59d5               mulps    xmm2, xmm5
0000000142cc5d7a  0f28ca               movaps   xmm1, xmm2
0000000142cc5d7d  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cc5d81  f30f58d1             addss    xmm2, xmm1
0000000142cc5d85  0f28c1               movaps   xmm0, xmm1
0000000142cc5d88  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc5d8c  0f280c24             movaps   xmm1, xmmword ptr [rsp]
0000000142cc5d90  f30f58d0             addss    xmm2, xmm0
0000000142cc5d94  0f28c1               movaps   xmm0, xmm1
0000000142cc5d97  0f59c3               mulps    xmm0, xmm3
0000000142cc5d9a  0f281c24             movaps   xmm3, xmmword ptr [rsp]
0000000142cc5d9e  0f59dc               mulps    xmm3, xmm4
0000000142cc5da1  0f282558ec2b00       movaps   xmm4, xmmword ptr [rip + 0x2bec58]
0000000142cc5da8  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cc5dac  0f29542410           movaps   xmmword ptr [rsp + 0x10], xmm2
0000000142cc5db1  0f28d1               movaps   xmm2, xmm1
0000000142cc5db4  0fc6d1c9             shufps   xmm2, xmm1, 0xc9
0000000142cc5db8  0f59f2               mulps    xmm6, xmm2
0000000142cc5dbb  0f59fa               mulps    xmm7, xmm2
0000000142cc5dbe  0f5cf0               subps    xmm6, xmm0
0000000142cc5dc1  0f5cdf               subps    xmm3, xmm7
0000000142cc5dc4  0fc6f6c9             shufps   xmm6, xmm6, 0xc9
0000000142cc5dc8  0f59f5               mulps    xmm6, xmm5
0000000142cc5dcb  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142cc5dcf  0f59dd               mulps    xmm3, xmm5
0000000142cc5dd2  0f286c2420           movaps   xmm5, xmmword ptr [rsp + 0x20]
0000000142cc5dd7  0f28ce               movaps   xmm1, xmm6
0000000142cc5dda  0fc6ce99             shufps   xmm1, xmm6, 0x99
0000000142cc5dde  f30f58f1             addss    xmm6, xmm1
0000000142cc5de2  0f28c1               movaps   xmm0, xmm1
0000000142cc5de5  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc5de9  0f28cb               movaps   xmm1, xmm3
0000000142cc5dec  0fc6cb99             shufps   xmm1, xmm3, 0x99
0000000142cc5df0  f30f58d9             addss    xmm3, xmm1
0000000142cc5df4  f30f58f0             addss    xmm6, xmm0
0000000142cc5df8  0f28c1               movaps   xmm0, xmm1
0000000142cc5dfb  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc5dff  0f28cd               movaps   xmm1, xmm5
0000000142cc5e02  0fc2cc02             cmpleps  xmm1, xmm4
0000000142cc5e06  f30f58d8             addss    xmm3, xmm0
0000000142cc5e0a  0f50c1               movmskps eax, xmm1
0000000142cc5e0d  0fc6f600             shufps   xmm6, xmm6, 0
0000000142cc5e11  0fc6db00             shufps   xmm3, xmm3, 0
0000000142cc5e15  0f291c24             movaps   xmmword ptr [rsp], xmm3
0000000142cc5e19  83f80f               cmp      eax, 0xf
0000000142cc5e1c  7519                 jne      0x142cc5e37
0000000142cc5e1e  410f28c8             movaps   xmm1, xmm8
0000000142cc5e22  0fc2cc02             cmpleps  xmm1, xmm4
0000000142cc5e26  0f50c1               movmskps eax, xmm1
0000000142cc5e29  83f80f               cmp      eax, 0xf
0000000142cc5e2c  7509                 jne      0x142cc5e37
0000000142cc5e2e  410f28c5             movaps   xmm0, xmm13
0000000142cc5e32  e915020000           jmp      0x142cc604c
0000000142cc5e37  410f28ca             movaps   xmm1, xmm10
0000000142cc5e3b  0fc2cc02             cmpleps  xmm1, xmm4
0000000142cc5e3f  0f50c1               movmskps eax, xmm1
0000000142cc5e42  83f80f               cmp      eax, 0xf
0000000142cc5e45  7519                 jne      0x142cc5e60
0000000142cc5e47  410f28c9             movaps   xmm1, xmm9
0000000142cc5e4b  0fc2cc02             cmpleps  xmm1, xmm4
0000000142cc5e4f  0f50c1               movmskps eax, xmm1
0000000142cc5e52  83f80f               cmp      eax, 0xf
0000000142cc5e55  7509                 jne      0x142cc5e60
0000000142cc5e57  410f28c6             movaps   xmm0, xmm14
0000000142cc5e5b  e9ec010000           jmp      0x142cc604c
0000000142cc5e60  410f28cb             movaps   xmm1, xmm11
0000000142cc5e64  0fc2cc02             cmpleps  xmm1, xmm4
0000000142cc5e68  0f50c1               movmskps eax, xmm1
0000000142cc5e6b  83f80f               cmp      eax, 0xf
0000000142cc5e6e  7519                 jne      0x142cc5e89
0000000142cc5e70  410f28cc             movaps   xmm1, xmm12
0000000142cc5e74  0fc2cc02             cmpleps  xmm1, xmm4
0000000142cc5e78  0f50c1               movmskps eax, xmm1
0000000142cc5e7b  83f80f               cmp      eax, 0xf
0000000142cc5e7e  7509                 jne      0x142cc5e89
0000000142cc5e80  410f28c7             movaps   xmm0, xmm15
0000000142cc5e84  e9c3010000           jmp      0x142cc604c
0000000142cc5e89  0f28c4               movaps   xmm0, xmm4
0000000142cc5e8c  410fc2c201           cmpltps  xmm0, xmm10
0000000142cc5e91  0f50c0               movmskps eax, xmm0
0000000142cc5e94  83f80f               cmp      eax, 0xf
0000000142cc5e97  7567                 jne      0x142cc5f00
0000000142cc5e99  0f28c4               movaps   xmm0, xmm4
0000000142cc5e9c  0fc2c501             cmpltps  xmm0, xmm5
0000000142cc5ea0  0f50c0               movmskps eax, xmm0
0000000142cc5ea3  83f80f               cmp      eax, 0xf
0000000142cc5ea6  7558                 jne      0x142cc5f00
0000000142cc5ea8  0f28c3               movaps   xmm0, xmm3
0000000142cc5eab  0fc2c402             cmpleps  xmm0, xmm4
0000000142cc5eaf  0f50c0               movmskps eax, xmm0
0000000142cc5eb2  83f80f               cmp      eax, 0xf
0000000142cc5eb5  7549                 jne      0x142cc5f00
0000000142cc5eb7  660f6f1d31042e00     movdqa   xmm3, xmmword ptr [rip + 0x2e0431]
0000000142cc5ebf  0f28cd               movaps   xmm1, xmm5
0000000142cc5ec2  660f6f05264c2b00     movdqa   xmm0, xmmword ptr [rip + 0x2b4c26]
0000000142cc5eca  410f58ca             addps    xmm1, xmm10
0000000142cc5ece  660f6f155ab16c00     movdqa   xmm2, xmmword ptr [rip + 0x6cb15a]
0000000142cc5ed6  0f5ed9               divps    xmm3, xmm1
0000000142cc5ed9  0f54c1               andps    xmm0, xmm1
0000000142cc5edc  0fc2d001             cmpltps  xmm2, xmm0
0000000142cc5ee0  0f54da               andps    xmm3, xmm2
0000000142cc5ee3  0f55d4               andnps   xmm2, xmm4
0000000142cc5ee6  0f56da               orps     xmm3, xmm2
0000000142cc5ee9  0f28c3               movaps   xmm0, xmm3
0000000142cc5eec  410f59da             mulps    xmm3, xmm10
0000000142cc5ef0  0f59c5               mulps    xmm0, xmm5
0000000142cc5ef3  410f59dd             mulps    xmm3, xmm13
0000000142cc5ef7  410f59c6             mulps    xmm0, xmm14
0000000142cc5efb  e949010000           jmp      0x142cc6049
0000000142cc5f00  0f28c4               movaps   xmm0, xmm4
0000000142cc5f03  410fc2c301           cmpltps  xmm0, xmm11
0000000142cc5f08  0f50c0               movmskps eax, xmm0
0000000142cc5f0b  83f80f               cmp      eax, 0xf
0000000142cc5f0e  756a                 jne      0x142cc5f7a
0000000142cc5f10  0f28c4               movaps   xmm0, xmm4
0000000142cc5f13  410fc2c001           cmpltps  xmm0, xmm8
0000000142cc5f18  0f50c0               movmskps eax, xmm0
0000000142cc5f1b  83f80f               cmp      eax, 0xf
0000000142cc5f1e  755a                 jne      0x142cc5f7a
0000000142cc5f20  0f28c6               movaps   xmm0, xmm6
0000000142cc5f23  0fc2c402             cmpleps  xmm0, xmm4
0000000142cc5f27  0f50c0               movmskps eax, xmm0
0000000142cc5f2a  83f80f               cmp      eax, 0xf
0000000142cc5f2d  754b                 jne      0x142cc5f7a
0000000142cc5f2f  660f6f1db9032e00     movdqa   xmm3, xmmword ptr [rip + 0x2e03b9]
0000000142cc5f37  410f28c8             movaps   xmm1, xmm8
0000000142cc5f3b  660f6f05ad4b2b00     movdqa   xmm0, xmmword ptr [rip + 0x2b4bad]
0000000142cc5f43  410f58cb             addps    xmm1, xmm11
0000000142cc5f47  660f6f15e1b06c00     movdqa   xmm2, xmmword ptr [rip + 0x6cb0e1]
0000000142cc5f4f  0f5ed9               divps    xmm3, xmm1
0000000142cc5f52  0f54c1               andps    xmm0, xmm1
0000000142cc5f55  0fc2d001             cmpltps  xmm2, xmm0
0000000142cc5f59  0f54da               andps    xmm3, xmm2
0000000142cc5f5c  0f55d4               andnps   xmm2, xmm4
0000000142cc5f5f  0f56da               orps     xmm3, xmm2
0000000142cc5f62  0f28c3               movaps   xmm0, xmm3
0000000142cc5f65  410f59db             mulps    xmm3, xmm11
0000000142cc5f69  410f59c0             mulps    xmm0, xmm8
0000000142cc5f6d  410f59dd             mulps    xmm3, xmm13
0000000142cc5f71  410f59c7             mulps    xmm0, xmm15
0000000142cc5f75  e9cf000000           jmp      0x142cc6049
0000000142cc5f7a  0f286c2410           movaps   xmm5, xmmword ptr [rsp + 0x10]
0000000142cc5f7f  0f28c4               movaps   xmm0, xmm4
0000000142cc5f82  410fc2c401           cmpltps  xmm0, xmm12
0000000142cc5f87  0f50c0               movmskps eax, xmm0
0000000142cc5f8a  83f80f               cmp      eax, 0xf
0000000142cc5f8d  7567                 jne      0x142cc5ff6
0000000142cc5f8f  0f28c4               movaps   xmm0, xmm4
0000000142cc5f92  410fc2c101           cmpltps  xmm0, xmm9
0000000142cc5f97  0f50c0               movmskps eax, xmm0
0000000142cc5f9a  83f80f               cmp      eax, 0xf
0000000142cc5f9d  7557                 jne      0x142cc5ff6
0000000142cc5f9f  0f28c5               movaps   xmm0, xmm5
0000000142cc5fa2  0fc2c402             cmpleps  xmm0, xmm4
0000000142cc5fa6  0f50c0               movmskps eax, xmm0
0000000142cc5fa9  83f80f               cmp      eax, 0xf
0000000142cc5fac  7548                 jne      0x142cc5ff6
0000000142cc5fae  660f6f1d3a032e00     movdqa   xmm3, xmmword ptr [rip + 0x2e033a]
0000000142cc5fb6  410f28c9             movaps   xmm1, xmm9
0000000142cc5fba  660f6f052e4b2b00     movdqa   xmm0, xmmword ptr [rip + 0x2b4b2e]
0000000142cc5fc2  410f58cc             addps    xmm1, xmm12
0000000142cc5fc6  660f6f1562b06c00     movdqa   xmm2, xmmword ptr [rip + 0x6cb062]
0000000142cc5fce  0f5ed9               divps    xmm3, xmm1
0000000142cc5fd1  0f54c1               andps    xmm0, xmm1
0000000142cc5fd4  0fc2d001             cmpltps  xmm2, xmm0
0000000142cc5fd8  0f54da               andps    xmm3, xmm2
0000000142cc5fdb  0f55d4               andnps   xmm2, xmm4
0000000142cc5fde  0f56da               orps     xmm3, xmm2
0000000142cc5fe1  0f28c3               movaps   xmm0, xmm3
0000000142cc5fe4  410f59dc             mulps    xmm3, xmm12
0000000142cc5fe8  410f59c1             mulps    xmm0, xmm9
0000000142cc5fec  410f59de             mulps    xmm3, xmm14
0000000142cc5ff0  410f59c7             mulps    xmm0, xmm15
0000000142cc5ff4  eb53                 jmp      0x142cc6049
0000000142cc5ff6  660f6f05f24a2b00     movdqa   xmm0, xmmword ptr [rip + 0x2b4af2]
0000000142cc5ffe  0f28d6               movaps   xmm2, xmm6
0000000142cc6001  660f6f0d27b06c00     movdqa   xmm1, xmmword ptr [rip + 0x6cb027]
0000000142cc6009  0f58d5               addps    xmm2, xmm5
0000000142cc600c  0f58d3               addps    xmm2, xmm3
0000000142cc600f  660f6f1dd9022e00     movdqa   xmm3, xmmword ptr [rip + 0x2e02d9]
0000000142cc6017  0f5eda               divps    xmm3, xmm2
0000000142cc601a  0f54c2               andps    xmm0, xmm2
0000000142cc601d  0fc2c801             cmpltps  xmm1, xmm0
0000000142cc6021  0f54d9               andps    xmm3, xmm1
0000000142cc6024  0f55cc               andnps   xmm1, xmm4
0000000142cc6027  0f56d9               orps     xmm3, xmm1
0000000142cc602a  0f28c3               movaps   xmm0, xmm3
0000000142cc602d  0f28cb               movaps   xmm1, xmm3
0000000142cc6030  0f591c24             mulps    xmm3, xmmword ptr [rsp]
0000000142cc6034  0f59c6               mulps    xmm0, xmm6
0000000142cc6037  0f59cd               mulps    xmm1, xmm5
0000000142cc603a  410f59df             mulps    xmm3, xmm15
0000000142cc603e  410f59c6             mulps    xmm0, xmm14
0000000142cc6042  410f59cd             mulps    xmm1, xmm13
0000000142cc6046  0f58c1               addps    xmm0, xmm1
0000000142cc6049  0f58c3               addps    xmm0, xmm3
0000000142cc604c  440f286c2450         movaps   xmm13, xmmword ptr [rsp + 0x50]
0000000142cc6052  4c8d9c24d8000000     lea      r11, [rsp + 0xd8]
0000000142cc605a  410f2873e8           movaps   xmm6, xmmword ptr [r11 - 0x18]
0000000142cc605f  410f287bd8           movaps   xmm7, xmmword ptr [r11 - 0x28]
0000000142cc6064  450f2843c8           movaps   xmm8, xmmword ptr [r11 - 0x38]
0000000142cc6069  450f284bb8           movaps   xmm9, xmmword ptr [r11 - 0x48]
0000000142cc606e  450f2853a8           movaps   xmm10, xmmword ptr [r11 - 0x58]
0000000142cc6073  450f285b98           movaps   xmm11, xmmword ptr [r11 - 0x68]
0000000142cc6078  450f286388           movaps   xmm12, xmmword ptr [r11 - 0x78]
0000000142cc607d  440f28742440         movaps   xmm14, xmmword ptr [rsp + 0x40]
0000000142cc6083  440f287c2430         movaps   xmm15, xmmword ptr [rsp + 0x30]
0000000142cc6089  498be3               mov      rsp, r11
0000000142cc608c  c3                   ret      
