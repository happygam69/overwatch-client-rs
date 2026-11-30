; 0x142cd2e10..0x142cd31e2 linear .pdata disassembly
0000000142cd2e10  488bc4               mov      rax, rsp
0000000142cd2e13  4881ecd8000000       sub      rsp, 0xd8
0000000142cd2e1a  660f6f2d7ee92a00     movdqa   xmm5, xmmword ptr [rip + 0x2ae97e]
0000000142cd2e22  0f2970e8             movaps   xmmword ptr [rax - 0x18], xmm6
0000000142cd2e26  0f107210             movups   xmm6, xmmword ptr [rdx + 0x10]
0000000142cd2e2a  0f2978d8             movaps   xmmword ptr [rax - 0x28], xmm7
0000000142cd2e2e  440f2940c8           movaps   xmmword ptr [rax - 0x38], xmm8
0000000142cd2e33  440f104220           movups   xmm8, xmmword ptr [rdx + 0x20]
0000000142cd2e38  440f2948b8           movaps   xmmword ptr [rax - 0x48], xmm9
0000000142cd2e3d  410f28e0             movaps   xmm4, xmm8
0000000142cd2e41  440f100a             movups   xmm9, xmmword ptr [rdx]
0000000142cd2e45  0f5ce6               subps    xmm4, xmm6
0000000142cd2e48  440f2950a8           movaps   xmmword ptr [rax - 0x58], xmm10
0000000142cd2e4d  410f28c1             movaps   xmm0, xmm9
0000000142cd2e51  f3440f10158a7c2a00   movss    xmm10, dword ptr [rip + 0x2a7c8a]
0000000142cd2e5a  410f5cc0             subps    xmm0, xmm8
0000000142cd2e5e  440f295898           movaps   xmmword ptr [rax - 0x68], xmm11
0000000142cd2e63  410f28fa             movaps   xmm7, xmm10
0000000142cd2e67  440f296088           movaps   xmmword ptr [rax - 0x78], xmm12
0000000142cd2e6c  440f296c2450         movaps   xmmword ptr [rsp + 0x50], xmm13
0000000142cd2e72  440f28dc             movaps   xmm11, xmm4
0000000142cd2e76  66440f6f2de1a09100   movdqa   xmm13, xmmword ptr [rip + 0x91a0e1]
0000000142cd2e7f  0f29442420           movaps   xmmword ptr [rsp + 0x20], xmm0
0000000142cd2e84  440f29742440         movaps   xmmword ptr [rsp + 0x40], xmm14
0000000142cd2e8a  440f297c2430         movaps   xmmword ptr [rsp + 0x30], xmm15
0000000142cd2e90  440f28f6             movaps   xmm14, xmm6
0000000142cd2e94  450f5cf1             subps    xmm14, xmm9
0000000142cd2e98  440fc6dcc9           shufps   xmm11, xmm4, 0xc9
0000000142cd2e9d  410f28db             movaps   xmm3, xmm11
0000000142cd2ea1  0f292424             movaps   xmmword ptr [rsp], xmm4
0000000142cd2ea5  410f59de             mulps    xmm3, xmm14
0000000142cd2ea9  450f28fe             movaps   xmm15, xmm14
0000000142cd2ead  450fc6fec9           shufps   xmm15, xmm14, 0xc9
0000000142cd2eb2  410f28c7             movaps   xmm0, xmm15
0000000142cd2eb6  0f59c4               mulps    xmm0, xmm4
0000000142cd2eb9  0f5cd8               subps    xmm3, xmm0
0000000142cd2ebc  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142cd2ec0  0f28d3               movaps   xmm2, xmm3
0000000142cd2ec3  0f59d3               mulps    xmm2, xmm3
0000000142cd2ec6  0f28ca               movaps   xmm1, xmm2
0000000142cd2ec9  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cd2ecd  f30f58d1             addss    xmm2, xmm1
0000000142cd2ed1  0f28c1               movaps   xmm0, xmm1
0000000142cd2ed4  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cd2ed8  f30f58d0             addss    xmm2, xmm0
0000000142cd2edc  f30f51d2             sqrtss   xmm2, xmm2
0000000142cd2ee0  f30f5efa             divss    xmm7, xmm2
0000000142cd2ee4  0fc6ff00             shufps   xmm7, xmm7, 0
0000000142cd2ee8  0f59fb               mulps    xmm7, xmm3
0000000142cd2eeb  0f28d7               movaps   xmm2, xmm7
0000000142cd2eee  410f59d1             mulps    xmm2, xmm9
0000000142cd2ef2  0f28ca               movaps   xmm1, xmm2
0000000142cd2ef5  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cd2ef9  f30f58d1             addss    xmm2, xmm1
0000000142cd2efd  0f28c1               movaps   xmm0, xmm1
0000000142cd2f00  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cd2f04  0f28cf               movaps   xmm1, xmm7
0000000142cd2f07  0fc6cf27             shufps   xmm1, xmm7, 0x27
0000000142cd2f0b  f30f58d0             addss    xmm2, xmm0
0000000142cd2f0f  f30f10ca             movss    xmm1, xmm2
0000000142cd2f13  0fc6c927             shufps   xmm1, xmm1, 0x27
0000000142cd2f17  0f114930             movups   xmmword ptr [rcx + 0x30], xmm1
0000000142cd2f1b  807a7801             cmp      byte ptr [rdx + 0x78], 1
0000000142cd2f1f  0f104240             movups   xmm0, xmmword ptr [rdx + 0x40]
0000000142cd2f23  440f106250           movups   xmm12, xmmword ptr [rdx + 0x50]
0000000142cd2f28  0f29442410           movaps   xmmword ptr [rsp + 0x10], xmm0
0000000142cd2f2d  0f8587000000         jne      0x142cd2fba
0000000142cd2f33  0f106230             movups   xmm4, xmmword ptr [rdx + 0x30]
0000000142cd2f37  410f5ce1             subps    xmm4, xmm9
0000000142cd2f3b  0f28dc               movaps   xmm3, xmm4
0000000142cd2f3e  0f59df               mulps    xmm3, xmm7
0000000142cd2f41  0f28cb               movaps   xmm1, xmm3
0000000142cd2f44  0fc6cb99             shufps   xmm1, xmm3, 0x99
0000000142cd2f48  f30f58d9             addss    xmm3, xmm1
0000000142cd2f4c  0f28c1               movaps   xmm0, xmm1
0000000142cd2f4f  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cd2f53  0f28cc               movaps   xmm1, xmm4
0000000142cd2f56  0fc6ccc9             shufps   xmm1, xmm4, 0xc9
0000000142cd2f5a  410f59ce             mulps    xmm1, xmm14
0000000142cd2f5e  f30f58d8             addss    xmm3, xmm0
0000000142cd2f62  410f59e7             mulps    xmm4, xmm15
0000000142cd2f66  0f5ce1               subps    xmm4, xmm1
0000000142cd2f69  0fc6db00             shufps   xmm3, xmm3, 0
0000000142cd2f6d  0fc6e4c9             shufps   xmm4, xmm4, 0xc9
0000000142cd2f71  0f28d4               movaps   xmm2, xmm4
0000000142cd2f74  0f59d4               mulps    xmm2, xmm4
0000000142cd2f77  0f28ca               movaps   xmm1, xmm2
0000000142cd2f7a  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cd2f7e  f30f58d1             addss    xmm2, xmm1
0000000142cd2f82  0f28c1               movaps   xmm0, xmm1
0000000142cd2f85  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cd2f89  410f28cd             movaps   xmm1, xmm13
0000000142cd2f8d  0fc2cb01             cmpltps  xmm1, xmm3
0000000142cd2f91  0f28d9               movaps   xmm3, xmm1
0000000142cd2f94  0f54cf               andps    xmm1, xmm7
0000000142cd2f97  f30f58d0             addss    xmm2, xmm0
0000000142cd2f9b  410f28c2             movaps   xmm0, xmm10
0000000142cd2f9f  f30f51d2             sqrtss   xmm2, xmm2
0000000142cd2fa3  f30f5ec2             divss    xmm0, xmm2
0000000142cd2fa7  0fc6c000             shufps   xmm0, xmm0, 0
0000000142cd2fab  0f59c4               mulps    xmm0, xmm4
0000000142cd2fae  0f282424             movaps   xmm4, xmmword ptr [rsp]
0000000142cd2fb2  0f55d8               andnps   xmm3, xmm0
0000000142cd2fb5  0f56d9               orps     xmm3, xmm1
0000000142cd2fb8  eb06                 jmp      0x142cd2fc0
0000000142cd2fba  0f28dd               movaps   xmm3, xmm5
0000000142cd2fbd  0f57df               xorps    xmm3, xmm7
0000000142cd2fc0  0f115940             movups   xmmword ptr [rcx + 0x40], xmm3
0000000142cd2fc4  0f28d3               movaps   xmm2, xmm3
0000000142cd2fc7  410f59d1             mulps    xmm2, xmm9
0000000142cd2fcb  0fc6db27             shufps   xmm3, xmm3, 0x27
0000000142cd2fcf  0f28ca               movaps   xmm1, xmm2
0000000142cd2fd2  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cd2fd6  f30f58d1             addss    xmm2, xmm1
0000000142cd2fda  0f28c1               movaps   xmm0, xmm1
0000000142cd2fdd  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cd2fe1  f30f58d0             addss    xmm2, xmm0
0000000142cd2fe5  f30f10da             movss    xmm3, xmm2
0000000142cd2fe9  0fc6db27             shufps   xmm3, xmm3, 0x27
0000000142cd2fed  0f115940             movups   xmmword ptr [rcx + 0x40], xmm3
0000000142cd2ff1  807a7901             cmp      byte ptr [rdx + 0x79], 1
0000000142cd2ff5  0f8587000000         jne      0x142cd3082
0000000142cd2ffb  0f28542410           movaps   xmm2, xmmword ptr [rsp + 0x10]
0000000142cd3000  0f5cd6               subps    xmm2, xmm6
0000000142cd3003  440f59da             mulps    xmm11, xmm2
0000000142cd3007  0f28da               movaps   xmm3, xmm2
0000000142cd300a  0f59df               mulps    xmm3, xmm7
0000000142cd300d  0f28cb               movaps   xmm1, xmm3
0000000142cd3010  0fc6cb99             shufps   xmm1, xmm3, 0x99
0000000142cd3014  f30f58d9             addss    xmm3, xmm1
0000000142cd3018  0f28c1               movaps   xmm0, xmm1
0000000142cd301b  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cd301f  0f28ca               movaps   xmm1, xmm2
0000000142cd3022  0fc6cac9             shufps   xmm1, xmm2, 0xc9
0000000142cd3026  0f59cc               mulps    xmm1, xmm4
0000000142cd3029  f30f58d8             addss    xmm3, xmm0
0000000142cd302d  440f5cd9             subps    xmm11, xmm1
0000000142cd3031  0fc6db00             shufps   xmm3, xmm3, 0
0000000142cd3035  450fc6dbc9           shufps   xmm11, xmm11, 0xc9
0000000142cd303a  410f28d3             movaps   xmm2, xmm11
0000000142cd303e  410f59d3             mulps    xmm2, xmm11
0000000142cd3042  0f28ca               movaps   xmm1, xmm2
0000000142cd3045  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cd3049  f30f58d1             addss    xmm2, xmm1
0000000142cd304d  0f28c1               movaps   xmm0, xmm1
0000000142cd3050  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cd3054  410f28cd             movaps   xmm1, xmm13
0000000142cd3058  0fc2cb01             cmpltps  xmm1, xmm3
0000000142cd305c  0f28d9               movaps   xmm3, xmm1
0000000142cd305f  0f54cf               andps    xmm1, xmm7
0000000142cd3062  f30f58d0             addss    xmm2, xmm0
0000000142cd3066  410f28c2             movaps   xmm0, xmm10
0000000142cd306a  f30f51d2             sqrtss   xmm2, xmm2
0000000142cd306e  f30f5ec2             divss    xmm0, xmm2
0000000142cd3072  0fc6c000             shufps   xmm0, xmm0, 0
0000000142cd3076  410f59c3             mulps    xmm0, xmm11
0000000142cd307a  0f55d8               andnps   xmm3, xmm0
0000000142cd307d  0f56d9               orps     xmm3, xmm1
0000000142cd3080  eb06                 jmp      0x142cd3088
0000000142cd3082  0f28dd               movaps   xmm3, xmm5
0000000142cd3085  0f57df               xorps    xmm3, xmm7
0000000142cd3088  0f115950             movups   xmmword ptr [rcx + 0x50], xmm3
0000000142cd308c  0f28d3               movaps   xmm2, xmm3
0000000142cd308f  0f59d6               mulps    xmm2, xmm6
0000000142cd3092  0fc6db27             shufps   xmm3, xmm3, 0x27
0000000142cd3096  0f28ca               movaps   xmm1, xmm2
0000000142cd3099  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cd309d  f30f58d1             addss    xmm2, xmm1
0000000142cd30a1  0f28c1               movaps   xmm0, xmm1
0000000142cd30a4  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cd30a8  f30f58d0             addss    xmm2, xmm0
0000000142cd30ac  f30f10da             movss    xmm3, xmm2
0000000142cd30b0  0fc6db27             shufps   xmm3, xmm3, 0x27
0000000142cd30b4  0f115950             movups   xmmword ptr [rcx + 0x50], xmm3
0000000142cd30b8  807a7a01             cmp      byte ptr [rdx + 0x7a], 1
0000000142cd30bc  0f858b000000         jne      0x142cd314d
0000000142cd30c2  450f5ce0             subps    xmm12, xmm8
0000000142cd30c6  410f28e4             movaps   xmm4, xmm12
0000000142cd30ca  0f59e7               mulps    xmm4, xmm7
0000000142cd30cd  0f28cc               movaps   xmm1, xmm4
0000000142cd30d0  0fc6cc99             shufps   xmm1, xmm4, 0x99
0000000142cd30d4  f30f58e1             addss    xmm4, xmm1
0000000142cd30d8  0f28c1               movaps   xmm0, xmm1
0000000142cd30db  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cd30df  0f284c2420           movaps   xmm1, xmmword ptr [rsp + 0x20]
0000000142cd30e4  0f28d9               movaps   xmm3, xmm1
0000000142cd30e7  0fc6d9c9             shufps   xmm3, xmm1, 0xc9
0000000142cd30eb  410f59dc             mulps    xmm3, xmm12
0000000142cd30ef  f30f58e0             addss    xmm4, xmm0
0000000142cd30f3  450fc6e4c9           shufps   xmm12, xmm12, 0xc9
0000000142cd30f8  440f59e1             mulps    xmm12, xmm1
0000000142cd30fc  0fc6e400             shufps   xmm4, xmm4, 0
0000000142cd3100  440fc2ec01           cmpltps  xmm13, xmm4
0000000142cd3105  410f28ed             movaps   xmm5, xmm13
0000000142cd3109  440f54ef             andps    xmm13, xmm7
0000000142cd310d  410f5cdc             subps    xmm3, xmm12
0000000142cd3111  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142cd3115  0f28d3               movaps   xmm2, xmm3
0000000142cd3118  0f59d3               mulps    xmm2, xmm3
0000000142cd311b  0f28ca               movaps   xmm1, xmm2
0000000142cd311e  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cd3122  f30f58d1             addss    xmm2, xmm1
0000000142cd3126  0f28c1               movaps   xmm0, xmm1
0000000142cd3129  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cd312d  f30f58d0             addss    xmm2, xmm0
0000000142cd3131  f30f51d2             sqrtss   xmm2, xmm2
0000000142cd3135  f3440f5ed2           divss    xmm10, xmm2
0000000142cd313a  450fc6d200           shufps   xmm10, xmm10, 0
0000000142cd313f  440f59d3             mulps    xmm10, xmm3
0000000142cd3143  410f55ea             andnps   xmm5, xmm10
0000000142cd3147  410f56ed             orps     xmm5, xmm13
0000000142cd314b  eb03                 jmp      0x142cd3150
0000000142cd314d  0f57ef               xorps    xmm5, xmm7
0000000142cd3150  440f286c2450         movaps   xmm13, xmmword ptr [rsp + 0x50]
0000000142cd3156  4c8d9c24d8000000     lea      r11, [rsp + 0xd8]
0000000142cd315e  410f287bd8           movaps   xmm7, xmmword ptr [r11 - 0x28]
0000000142cd3163  0f28d5               movaps   xmm2, xmm5
0000000142cd3166  450f2853a8           movaps   xmm10, xmmword ptr [r11 - 0x58]
0000000142cd316b  450f285b98           movaps   xmm11, xmmword ptr [r11 - 0x68]
0000000142cd3170  450f286388           movaps   xmm12, xmmword ptr [r11 - 0x78]
0000000142cd3175  440f28742440         movaps   xmm14, xmmword ptr [rsp + 0x40]
0000000142cd317b  440f287c2430         movaps   xmm15, xmmword ptr [rsp + 0x30]
0000000142cd3181  410f59d0             mulps    xmm2, xmm8
0000000142cd3185  0f117110             movups   xmmword ptr [rcx + 0x10], xmm6
0000000142cd3189  410f58f1             addps    xmm6, xmm9
0000000142cd318d  0f116960             movups   xmmword ptr [rcx + 0x60], xmm5
0000000142cd3191  0fc6ed27             shufps   xmm5, xmm5, 0x27
0000000142cd3195  0f28ca               movaps   xmm1, xmm2
0000000142cd3198  440f1109             movups   xmmword ptr [rcx], xmm9
0000000142cd319c  450f284bb8           movaps   xmm9, xmmword ptr [r11 - 0x48]
0000000142cd31a1  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cd31a5  410f58f0             addps    xmm6, xmm8
0000000142cd31a9  f30f58d1             addss    xmm2, xmm1
0000000142cd31ad  440f114120           movups   xmmword ptr [rcx + 0x20], xmm8
0000000142cd31b2  450f2843c8           movaps   xmm8, xmmword ptr [r11 - 0x38]
0000000142cd31b7  0f28c1               movaps   xmm0, xmm1
0000000142cd31ba  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cd31be  0f59351b9d9100       mulps    xmm6, xmmword ptr [rip + 0x919d1b]
0000000142cd31c5  f30f58d0             addss    xmm2, xmm0
0000000142cd31c9  0f117170             movups   xmmword ptr [rcx + 0x70], xmm6
0000000142cd31cd  410f2873e8           movaps   xmm6, xmmword ptr [r11 - 0x18]
0000000142cd31d2  f30f10ea             movss    xmm5, xmm2
0000000142cd31d6  0fc6ed27             shufps   xmm5, xmm5, 0x27
0000000142cd31da  0f116960             movups   xmmword ptr [rcx + 0x60], xmm5
0000000142cd31de  498be3               mov      rsp, r11
0000000142cd31e1  c3                   ret      
