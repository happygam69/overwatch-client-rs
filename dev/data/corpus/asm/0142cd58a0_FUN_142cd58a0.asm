; 0x142cd58a0..0x142cd5c79 linear .pdata disassembly
0000000142cd58a0  488bc4               mov      rax, rsp
0000000142cd58a3  4881ecc8000000       sub      rsp, 0xc8
0000000142cd58aa  410f1018             movups   xmm3, xmmword ptr [r8]
0000000142cd58ae  410f1029             movups   xmm5, xmmword ptr [r9]
0000000142cd58b2  0f282547f12a00       movaps   xmm4, xmmword ptr [rip + 0x2af147]
0000000142cd58b9  0f2970e8             movaps   xmmword ptr [rax - 0x18], xmm6
0000000142cd58bd  0f107110             movups   xmm6, xmmword ptr [rcx + 0x10]
0000000142cd58c1  0f2978d8             movaps   xmmword ptr [rax - 0x28], xmm7
0000000142cd58c5  0f28d6               movaps   xmm2, xmm6
0000000142cd58c8  0f5811               addps    xmm2, xmmword ptr [rcx]
0000000142cd58cb  0f5c31               subps    xmm6, xmmword ptr [rcx]
0000000142cd58ce  440f2940c8           movaps   xmmword ptr [rax - 0x38], xmm8
0000000142cd58d3  440f2948b8           movaps   xmmword ptr [rax - 0x48], xmm9
0000000142cd58d8  440f28cd             movaps   xmm9, xmm5
0000000142cd58dc  440f2950a8           movaps   xmmword ptr [rax - 0x58], xmm10
0000000142cd58e1  0f5915f8eb2a00       mulps    xmm2, xmmword ptr [rip + 0x2aebf8]
0000000142cd58e8  0f5935f1eb2a00       mulps    xmm6, xmmword ptr [rip + 0x2aebf1]
0000000142cd58ef  440f295898           movaps   xmmword ptr [rax - 0x68], xmm11
0000000142cd58f4  440f101a             movups   xmm11, xmmword ptr [rdx]
0000000142cd58f8  440f5cca             subps    xmm9, xmm2
0000000142cd58fc  440f296088           movaps   xmmword ptr [rax - 0x78], xmm12
0000000142cd5901  440f296c2440         movaps   xmmword ptr [rsp + 0x40], xmm13
0000000142cd5907  450f28eb             movaps   xmm13, xmm11
0000000142cd590b  440f29742430         movaps   xmmword ptr [rsp + 0x30], xmm14
0000000142cd5911  440f297c2420         movaps   xmmword ptr [rsp + 0x20], xmm15
0000000142cd5917  440f5cea             subps    xmm13, xmm2
0000000142cd591b  440f28fb             movaps   xmm15, xmm3
0000000142cd591f  440f5cfa             subps    xmm15, xmm2
0000000142cd5923  660f6f1575be2a00     movdqa   xmm2, xmmword ptr [rip + 0x2abe75]
0000000142cd592b  0f57d6               xorps    xmm2, xmm6
0000000142cd592e  410f28c5             movaps   xmm0, xmm13
0000000142cd5932  410f28cd             movaps   xmm1, xmm13
0000000142cd5936  410f5fc7             maxps    xmm0, xmm15
0000000142cd593a  410f5dcf             minps    xmm1, xmm15
0000000142cd593e  410f5fc1             maxps    xmm0, xmm9
0000000142cd5942  410f5dc9             minps    xmm1, xmm9
0000000142cd5946  0f5cd0               subps    xmm2, xmm0
0000000142cd5949  0f28c4               movaps   xmm0, xmm4
0000000142cd594c  0f5cce               subps    xmm1, xmm6
0000000142cd594f  0f5fca               maxps    xmm1, xmm2
0000000142cd5952  0fc2c101             cmpltps  xmm0, xmm1
0000000142cd5956  0f50c0               movmskps eax, xmm0
0000000142cd5959  a807                 test     al, 7
0000000142cd595b  0f85d5020000         jne      0x142cd5c36
0000000142cd5961  66440f6f2586512a00   movdqa   xmm12, xmmword ptr [rip + 0x2a5186]
0000000142cd596a  440f28f3             movaps   xmm14, xmm3
0000000142cd596e  450f5cf3             subps    xmm14, xmm11
0000000142cd5972  440f28d5             movaps   xmm10, xmm5
0000000142cd5976  440f5cd3             subps    xmm10, xmm3
0000000142cd597a  410f28d4             movaps   xmm2, xmm12
0000000142cd597e  440f5cdd             subps    xmm11, xmm5
0000000142cd5982  410f28c6             movaps   xmm0, xmm14
0000000142cd5986  410fc6c6c9           shufps   xmm0, xmm14, 0xc9
0000000142cd598b  410f28fa             movaps   xmm7, xmm10
0000000142cd598f  0f290424             movaps   xmmword ptr [rsp], xmm0
0000000142cd5993  410f59c2             mulps    xmm0, xmm10
0000000142cd5997  410fc6fac9           shufps   xmm7, xmm10, 0xc9
0000000142cd599c  0f28df               movaps   xmm3, xmm7
0000000142cd599f  410f59de             mulps    xmm3, xmm14
0000000142cd59a3  0f5cd8               subps    xmm3, xmm0
0000000142cd59a6  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142cd59aa  0f54d3               andps    xmm2, xmm3
0000000142cd59ad  410f59dd             mulps    xmm3, xmm13
0000000142cd59b1  0f59d6               mulps    xmm2, xmm6
0000000142cd59b4  0f28ca               movaps   xmm1, xmm2
0000000142cd59b7  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cd59bb  f30f58d1             addss    xmm2, xmm1
0000000142cd59bf  0f28c1               movaps   xmm0, xmm1
0000000142cd59c2  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cd59c6  0f28cb               movaps   xmm1, xmm3
0000000142cd59c9  0fc6cb99             shufps   xmm1, xmm3, 0x99
0000000142cd59cd  f30f58d9             addss    xmm3, xmm1
0000000142cd59d1  f30f58d0             addss    xmm2, xmm0
0000000142cd59d5  0f28c1               movaps   xmm0, xmm1
0000000142cd59d8  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cd59dc  f30f58d8             addss    xmm3, xmm0
0000000142cd59e0  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cd59e4  0fc6db00             shufps   xmm3, xmm3, 0
0000000142cd59e8  410f54dc             andps    xmm3, xmm12
0000000142cd59ec  0f5cda               subps    xmm3, xmm2
0000000142cd59ef  0fc2e301             cmpltps  xmm4, xmm3
0000000142cd59f3  0f50c4               movmskps eax, xmm4
0000000142cd59f6  83f80f               cmp      eax, 0xf
0000000142cd59f9  0f8437020000         je       0x142cd5c36
0000000142cd59ff  f3440f1005dc502a00   movss    xmm8, dword ptr [rip + 0x2a50dc]
0000000142cd5a08  410f28d6             movaps   xmm2, xmm14
0000000142cd5a0c  410f59d6             mulps    xmm2, xmm14
0000000142cd5a10  410f28d8             movaps   xmm3, xmm8
0000000142cd5a14  410f28e3             movaps   xmm4, xmm11
0000000142cd5a18  410fc6e3c9           shufps   xmm4, xmm11, 0xc9
0000000142cd5a1d  0f28ca               movaps   xmm1, xmm2
0000000142cd5a20  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cd5a24  f30f58d1             addss    xmm2, xmm1
0000000142cd5a28  0f28c1               movaps   xmm0, xmm1
0000000142cd5a2b  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cd5a2f  410f28c9             movaps   xmm1, xmm9
0000000142cd5a33  410f58cd             addps    xmm1, xmm13
0000000142cd5a37  f30f58d0             addss    xmm2, xmm0
0000000142cd5a3b  0f28e9               movaps   xmm5, xmm1
0000000142cd5a3e  0fc6e9c9             shufps   xmm5, xmm1, 0xc9
0000000142cd5a42  f30f51d2             sqrtss   xmm2, xmm2
0000000142cd5a46  f30f5eda             divss    xmm3, xmm2
0000000142cd5a4a  0fc6db00             shufps   xmm3, xmm3, 0
0000000142cd5a4e  410f59de             mulps    xmm3, xmm14
0000000142cd5a52  0f59eb               mulps    xmm5, xmm3
0000000142cd5a55  0f28d3               movaps   xmm2, xmm3
0000000142cd5a58  0fc6d3c9             shufps   xmm2, xmm3, 0xc9
0000000142cd5a5c  0f28c2               movaps   xmm0, xmm2
0000000142cd5a5f  0f59e3               mulps    xmm4, xmm3
0000000142cd5a62  0f59c1               mulps    xmm0, xmm1
0000000142cd5a65  410f28cc             movaps   xmm1, xmm12
0000000142cd5a69  410f59d3             mulps    xmm2, xmm11
0000000142cd5a6d  0f54cb               andps    xmm1, xmm3
0000000142cd5a70  0f5ce8               subps    xmm5, xmm0
0000000142cd5a73  0f28c6               movaps   xmm0, xmm6
0000000142cd5a76  0fc6c6c9             shufps   xmm0, xmm6, 0xc9
0000000142cd5a7a  0f5ce2               subps    xmm4, xmm2
0000000142cd5a7d  0f29442410           movaps   xmmword ptr [rsp + 0x10], xmm0
0000000142cd5a82  0f59c1               mulps    xmm0, xmm1
0000000142cd5a85  0f28d1               movaps   xmm2, xmm1
0000000142cd5a88  0fc6edc9             shufps   xmm5, xmm5, 0xc9
0000000142cd5a8c  0fc6d1c9             shufps   xmm2, xmm1, 0xc9
0000000142cd5a90  410f54ec             andps    xmm5, xmm12
0000000142cd5a94  0f592d25759100       mulps    xmm5, xmmword ptr [rip + 0x917525]
0000000142cd5a9b  0fc6e4c9             shufps   xmm4, xmm4, 0xc9
0000000142cd5a9f  0f59d6               mulps    xmm2, xmm6
0000000142cd5aa2  410f54e4             andps    xmm4, xmm12
0000000142cd5aa6  0f592513759100       mulps    xmm4, xmmword ptr [rip + 0x917513]
0000000142cd5aad  0f58d0               addps    xmm2, xmm0
0000000142cd5ab0  0f280519759100       movaps   xmm0, xmmword ptr [rip + 0x917519]
0000000142cd5ab7  0f5cec               subps    xmm5, xmm4
0000000142cd5aba  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000142cd5abe  0f5cea               subps    xmm5, xmm2
0000000142cd5ac1  0fc2c501             cmpltps  xmm0, xmm5
0000000142cd5ac5  0f50c0               movmskps eax, xmm0
0000000142cd5ac8  a807                 test     al, 7
0000000142cd5aca  0f8566010000         jne      0x142cd5c36
0000000142cd5ad0  410f28d2             movaps   xmm2, xmm10
0000000142cd5ad4  410f28d8             movaps   xmm3, xmm8
0000000142cd5ad8  410f59d2             mulps    xmm2, xmm10
0000000142cd5adc  0f28ca               movaps   xmm1, xmm2
0000000142cd5adf  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cd5ae3  f30f58d1             addss    xmm2, xmm1
0000000142cd5ae7  0f28c1               movaps   xmm0, xmm1
0000000142cd5aea  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cd5aee  410f28cf             movaps   xmm1, xmm15
0000000142cd5af2  410f58cd             addps    xmm1, xmm13
0000000142cd5af6  440f286c2410         movaps   xmm13, xmmword ptr [rsp + 0x10]
0000000142cd5afc  f30f58d0             addss    xmm2, xmm0
0000000142cd5b00  0f28e9               movaps   xmm5, xmm1
0000000142cd5b03  0fc6e9c9             shufps   xmm5, xmm1, 0xc9
0000000142cd5b07  f30f51d2             sqrtss   xmm2, xmm2
0000000142cd5b0b  f30f5eda             divss    xmm3, xmm2
0000000142cd5b0f  0fc6db00             shufps   xmm3, xmm3, 0
0000000142cd5b13  410f59da             mulps    xmm3, xmm10
0000000142cd5b17  0f59eb               mulps    xmm5, xmm3
0000000142cd5b1a  0f28d3               movaps   xmm2, xmm3
0000000142cd5b1d  0fc6d3c9             shufps   xmm2, xmm3, 0xc9
0000000142cd5b21  0f28e3               movaps   xmm4, xmm3
0000000142cd5b24  0f592424             mulps    xmm4, xmmword ptr [rsp]
0000000142cd5b28  0f28c2               movaps   xmm0, xmm2
0000000142cd5b2b  0f59c1               mulps    xmm0, xmm1
0000000142cd5b2e  410f59d6             mulps    xmm2, xmm14
0000000142cd5b32  0f5ce8               subps    xmm5, xmm0
0000000142cd5b35  410f28c4             movaps   xmm0, xmm12
0000000142cd5b39  0f54c3               andps    xmm0, xmm3
0000000142cd5b3c  0f281d7d749100       movaps   xmm3, xmmword ptr [rip + 0x91747d]
0000000142cd5b43  0f5ce2               subps    xmm4, xmm2
0000000142cd5b46  0f28c8               movaps   xmm1, xmm0
0000000142cd5b49  0fc6c8c9             shufps   xmm1, xmm0, 0xc9
0000000142cd5b4d  410f59c5             mulps    xmm0, xmm13
0000000142cd5b51  0fc6edc9             shufps   xmm5, xmm5, 0xc9
0000000142cd5b55  0fc6e4c9             shufps   xmm4, xmm4, 0xc9
0000000142cd5b59  410f54ec             andps    xmm5, xmm12
0000000142cd5b5d  0f59ce               mulps    xmm1, xmm6
0000000142cd5b60  410f54e4             andps    xmm4, xmm12
0000000142cd5b64  0f59e3               mulps    xmm4, xmm3
0000000142cd5b67  0f59eb               mulps    xmm5, xmm3
0000000142cd5b6a  0f58c8               addps    xmm1, xmm0
0000000142cd5b6d  0f5cec               subps    xmm5, xmm4
0000000142cd5b70  0f282559749100       movaps   xmm4, xmmword ptr [rip + 0x917459]
0000000142cd5b77  0f28c4               movaps   xmm0, xmm4
0000000142cd5b7a  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cd5b7e  0f5ce9               subps    xmm5, xmm1
0000000142cd5b81  0fc2c501             cmpltps  xmm0, xmm5
0000000142cd5b85  0f50c0               movmskps eax, xmm0
0000000142cd5b88  a807                 test     al, 7
0000000142cd5b8a  0f85a6000000         jne      0x142cd5c36
0000000142cd5b90  410f28d3             movaps   xmm2, xmm11
0000000142cd5b94  450f58cf             addps    xmm9, xmm15
0000000142cd5b98  410f59d3             mulps    xmm2, xmm11
0000000142cd5b9c  0f28ca               movaps   xmm1, xmm2
0000000142cd5b9f  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cd5ba3  f30f58d1             addss    xmm2, xmm1
0000000142cd5ba7  0f28c1               movaps   xmm0, xmm1
0000000142cd5baa  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cd5bae  f30f58d0             addss    xmm2, xmm0
0000000142cd5bb2  f30f51d2             sqrtss   xmm2, xmm2
0000000142cd5bb6  f3440f5ec2           divss    xmm8, xmm2
0000000142cd5bbb  410f28d1             movaps   xmm2, xmm9
0000000142cd5bbf  410fc6d1c9           shufps   xmm2, xmm9, 0xc9
0000000142cd5bc4  450fc6c000           shufps   xmm8, xmm8, 0
0000000142cd5bc9  450f59c3             mulps    xmm8, xmm11
0000000142cd5bcd  410f59d0             mulps    xmm2, xmm8
0000000142cd5bd1  410f28c8             movaps   xmm1, xmm8
0000000142cd5bd5  410fc6c8c9           shufps   xmm1, xmm8, 0xc9
0000000142cd5bda  0f28c1               movaps   xmm0, xmm1
0000000142cd5bdd  410f59f8             mulps    xmm7, xmm8
0000000142cd5be1  410f59ca             mulps    xmm1, xmm10
0000000142cd5be5  410f59c1             mulps    xmm0, xmm9
0000000142cd5be9  0f5cf9               subps    xmm7, xmm1
0000000142cd5bec  0f5cd0               subps    xmm2, xmm0
0000000142cd5bef  410f28c4             movaps   xmm0, xmm12
0000000142cd5bf3  410f54c0             andps    xmm0, xmm8
0000000142cd5bf7  0f28c8               movaps   xmm1, xmm0
0000000142cd5bfa  0fc6c8c9             shufps   xmm1, xmm0, 0xc9
0000000142cd5bfe  0fc6ffc9             shufps   xmm7, xmm7, 0xc9
0000000142cd5c02  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000142cd5c06  410f54fc             andps    xmm7, xmm12
0000000142cd5c0a  410f54d4             andps    xmm2, xmm12
0000000142cd5c0e  0f59ce               mulps    xmm1, xmm6
0000000142cd5c11  0f59d3               mulps    xmm2, xmm3
0000000142cd5c14  410f59c5             mulps    xmm0, xmm13
0000000142cd5c18  0f59fb               mulps    xmm7, xmm3
0000000142cd5c1b  0f58c8               addps    xmm1, xmm0
0000000142cd5c1e  0f5cd7               subps    xmm2, xmm7
0000000142cd5c21  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cd5c25  0f5cd1               subps    xmm2, xmm1
0000000142cd5c28  0fc2e201             cmpltps  xmm4, xmm2
0000000142cd5c2c  0f50c4               movmskps eax, xmm4
0000000142cd5c2f  a807                 test     al, 7
0000000142cd5c31  0f94c0               sete     al
0000000142cd5c34  eb02                 jmp      0x142cd5c38
0000000142cd5c36  32c0                 xor      al, al
0000000142cd5c38  440f286c2440         movaps   xmm13, xmmword ptr [rsp + 0x40]
0000000142cd5c3e  4c8d9c24c8000000     lea      r11, [rsp + 0xc8]
0000000142cd5c46  410f2873e8           movaps   xmm6, xmmword ptr [r11 - 0x18]
0000000142cd5c4b  410f287bd8           movaps   xmm7, xmmword ptr [r11 - 0x28]
0000000142cd5c50  450f2843c8           movaps   xmm8, xmmword ptr [r11 - 0x38]
0000000142cd5c55  450f284bb8           movaps   xmm9, xmmword ptr [r11 - 0x48]
0000000142cd5c5a  450f2853a8           movaps   xmm10, xmmword ptr [r11 - 0x58]
0000000142cd5c5f  450f285b98           movaps   xmm11, xmmword ptr [r11 - 0x68]
0000000142cd5c64  450f286388           movaps   xmm12, xmmword ptr [r11 - 0x78]
0000000142cd5c69  440f28742430         movaps   xmm14, xmmword ptr [rsp + 0x30]
0000000142cd5c6f  440f287c2420         movaps   xmm15, xmmword ptr [rsp + 0x20]
0000000142cd5c75  498be3               mov      rsp, r11
0000000142cd5c78  c3                   ret      
