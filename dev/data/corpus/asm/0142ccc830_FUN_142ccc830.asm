; 0x142ccc830..0x142cccd08 linear .pdata disassembly
0000000142ccc830  488bc4               mov      rax, rsp
0000000142ccc833  53                   push     rbx
0000000142ccc834  4881ec00010000       sub      rsp, 0x100
0000000142ccc83b  0f2970e8             movaps   xmmword ptr [rax - 0x18], xmm6
0000000142ccc83f  488bda               mov      rbx, rdx
0000000142ccc842  0f2978d8             movaps   xmmword ptr [rax - 0x28], xmm7
0000000142ccc846  440f2940c8           movaps   xmmword ptr [rax - 0x38], xmm8
0000000142ccc84b  440f2948b8           movaps   xmmword ptr [rax - 0x48], xmm9
0000000142ccc850  440f2950a8           movaps   xmmword ptr [rax - 0x58], xmm10
0000000142ccc855  440f105110           movups   xmm10, xmmword ptr [rcx + 0x10]
0000000142ccc85a  440f5c11             subps    xmm10, xmmword ptr [rcx]
0000000142ccc85e  440f295898           movaps   xmmword ptr [rax - 0x68], xmm11
0000000142ccc863  66440f6f1d747c2b00   movdqa   xmm11, xmmword ptr [rip + 0x2b7c74]
0000000142ccc86c  440f296088           movaps   xmmword ptr [rax - 0x78], xmm12
0000000142ccc871  440f29a878ffffff     movaps   xmmword ptr [rax - 0x88], xmm13
0000000142ccc879  450f28ca             movaps   xmm9, xmm10
0000000142ccc87d  48c744244400000000   mov      qword ptr [rsp + 0x44], 0
0000000142ccc886  450f59ca             mulps    xmm9, xmm10
0000000142ccc88a  c744244c00000000     mov      dword ptr [rsp + 0x4c], 0
0000000142ccc892  c744242000000000     mov      dword ptr [rsp + 0x20], 0
0000000142ccc89a  48c744242800000000   mov      qword ptr [rsp + 0x28], 0
0000000142ccc8a3  48c744243000000000   mov      qword ptr [rsp + 0x30], 0
0000000142ccc8ac  410f28c9             movaps   xmm1, xmm9
0000000142ccc8b0  c744243c00000000     mov      dword ptr [rsp + 0x3c], 0
0000000142ccc8b8  410fc6c999           shufps   xmm1, xmm9, 0x99
0000000142ccc8bd  f3440f58c9           addss    xmm9, xmm1
0000000142ccc8c2  0f28c1               movaps   xmm0, xmm1
0000000142ccc8c5  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142ccc8c9  f30f104920           movss    xmm1, dword ptr [rcx + 0x20]
0000000142ccc8ce  0f28f9               movaps   xmm7, xmm1
0000000142ccc8d1  f30f59f9             mulss    xmm7, xmm1
0000000142ccc8d5  f3440f58c8           addss    xmm9, xmm0
0000000142ccc8da  0f28e7               movaps   xmm4, xmm7
0000000142ccc8dd  0f28c7               movaps   xmm0, xmm7
0000000142ccc8e0  f30f59054c822b00     mulss    xmm0, dword ptr [rip + 0x2b824c]
0000000142ccc8e8  f30f59e1             mulss    xmm4, xmm1
0000000142ccc8ec  f3450f51c9           sqrtss   xmm9, xmm9
0000000142ccc8f1  410f28f1             movaps   xmm6, xmm9
0000000142ccc8f5  0f28ce               movaps   xmm1, xmm6
0000000142ccc8f8  440f28c6             movaps   xmm8, xmm6
0000000142ccc8fc  f30f590df4462b00     mulss    xmm1, dword ptr [rip + 0x2b46f4]
0000000142ccc904  f3440f59c2           mulss    xmm8, xmm2
0000000142ccc909  f30f5915336c6c00     mulss    xmm2, dword ptr [rip + 0x6c6c33]
0000000142ccc911  f3440f59c0           mulss    xmm8, xmm0
0000000142ccc916  f30f59e2             mulss    xmm4, xmm2
0000000142ccc91a  0f28d7               movaps   xmm2, xmm7
0000000142ccc91d  f30f59f6             mulss    xmm6, xmm6
0000000142ccc921  f30f59d4             mulss    xmm2, xmm4
0000000142ccc925  440f28ec             movaps   xmm13, xmm4
0000000142ccc929  f30f593523f66400     mulss    xmm6, dword ptr [rip + 0x64f623]
0000000142ccc931  f3440f58ec           addss    xmm13, xmm4
0000000142ccc936  f3450f58e8           addss    xmm13, xmm8
0000000142ccc93b  f3440f116a50         movss    dword ptr [rdx + 0x50], xmm13
0000000142ccc941  f30f104120           movss    xmm0, dword ptr [rcx + 0x20]
0000000142ccc946  f30f5905ea854600     mulss    xmm0, dword ptr [rip + 0x4685ea]
0000000142ccc94e  440f1021             movups   xmm12, xmmword ptr [rcx]
0000000142ccc952  440f586110           addps    xmm12, xmmword ptr [rcx + 0x10]
0000000142ccc957  f30f58c8             addss    xmm1, xmm0
0000000142ccc95b  0f28c2               movaps   xmm0, xmm2
0000000142ccc95e  f30f59153a434400     mulss    xmm2, dword ptr [rip + 0x44433a]
0000000142ccc966  f30f590552049200     mulss    xmm0, dword ptr [rip + 0x920452]
0000000142ccc96e  0f28d9               movaps   xmm3, xmm1
0000000142ccc971  450f59e3             mulps    xmm12, xmm11
0000000142ccc975  f30f58d9             addss    xmm3, xmm1
0000000142ccc979  f30f59cc             mulss    xmm1, xmm4
0000000142ccc97d  660f6f253b742c00     movdqa   xmm4, xmmword ptr [rip + 0x2c743b]
0000000142ccc985  440f116240           movups   xmmword ptr [rdx + 0x40], xmm12
0000000142ccc98a  f30f59d9             mulss    xmm3, xmm1
0000000142ccc98e  f30f58d8             addss    xmm3, xmm0
0000000142ccc992  0f28c7               movaps   xmm0, xmm7
0000000142ccc995  f30f59053bb92b00     mulss    xmm0, dword ptr [rip + 0x2bb93b]
0000000142ccc99d  f30f58f0             addss    xmm6, xmm0
0000000142ccc9a1  f3410f59f0           mulss    xmm6, xmm8
0000000142ccc9a6  f3440f590549462b00   mulss    xmm8, dword ptr [rip + 0x2b4649]
0000000142ccc9af  f30f58de             addss    xmm3, xmm6
0000000142ccc9b3  f3440f59c7           mulss    xmm8, xmm7
0000000142ccc9b8  f30f115c2440         movss    dword ptr [rsp + 0x40], xmm3
0000000142ccc9be  f3440f58c2           addss    xmm8, xmm2
0000000142ccc9c3  f30f115c2438         movss    dword ptr [rsp + 0x38], xmm3
0000000142ccc9c9  f30f101d13e12a00     movss    xmm3, dword ptr [rip + 0x2ae113]
0000000142ccc9d1  0f28d3               movaps   xmm2, xmm3
0000000142ccc9d4  f3410f5ed1           divss    xmm2, xmm9
0000000142ccc9d9  f3440f11442424       movss    dword ptr [rsp + 0x24], xmm8
0000000142ccc9e0  0fc6d200             shufps   xmm2, xmm2, 0
0000000142ccc9e4  410f59d2             mulps    xmm2, xmm10
0000000142ccc9e8  0f28c4               movaps   xmm0, xmm4
0000000142ccc9eb  0fc6c4c9             shufps   xmm0, xmm4, 0xc9
0000000142ccc9ef  0f58d4               addps    xmm2, xmm4
0000000142ccc9f2  410f59d3             mulps    xmm2, xmm11
0000000142ccc9f6  0f59c2               mulps    xmm0, xmm2
0000000142ccc9f9  0f28ea               movaps   xmm5, xmm2
0000000142ccc9fc  0fc6eac9             shufps   xmm5, xmm2, 0xc9
0000000142ccca00  0f59d4               mulps    xmm2, xmm4
0000000142ccca03  0f59ec               mulps    xmm5, xmm4
0000000142ccca06  0f28ca               movaps   xmm1, xmm2
0000000142ccca09  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142ccca0d  f30f58d1             addss    xmm2, xmm1
0000000142ccca11  0f5ce8               subps    xmm5, xmm0
0000000142ccca14  0f28c1               movaps   xmm0, xmm1
0000000142ccca17  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142ccca1b  0f57c9               xorps    xmm1, xmm1
0000000142ccca1e  f30f58d0             addss    xmm2, xmm0
0000000142ccca22  0fc6ed4b             shufps   xmm5, xmm5, 0x4b
0000000142ccca26  f30f10ca             movss    xmm1, xmm2
0000000142ccca2a  f30f10e9             movss    xmm5, xmm1
0000000142ccca2e  0fc6ed27             shufps   xmm5, xmm5, 0x27
0000000142ccca32  0f28c5               movaps   xmm0, xmm5
0000000142ccca35  0f59c5               mulps    xmm0, xmm5
0000000142ccca38  0f28c8               movaps   xmm1, xmm0
0000000142ccca3b  0fc6c8b1             shufps   xmm1, xmm0, 0xb1
0000000142ccca3f  0f58c8               addps    xmm1, xmm0
0000000142ccca42  660f6f05e6009200     movdqa   xmm0, xmmword ptr [rip + 0x9200e6]
0000000142ccca4a  0f28d1               movaps   xmm2, xmm1
0000000142ccca4d  0fc6d14e             shufps   xmm2, xmm1, 0x4e
0000000142ccca51  0f58d1               addps    xmm2, xmm1
0000000142ccca54  0fc2c201             cmpltps  xmm0, xmm2
0000000142ccca58  0f50c0               movmskps eax, xmm0
0000000142ccca5b  83f80f               cmp      eax, 0xf
0000000142ccca5e  750d                 jne      0x142ccca6d
0000000142ccca60  f30f51d2             sqrtss   xmm2, xmm2
0000000142ccca64  f30f5eda             divss    xmm3, xmm2
0000000142ccca68  e983000000           jmp      0x142cccaf0
0000000142ccca6d  660f6f057be02a00     movdqa   xmm0, xmmword ptr [rip + 0x2ae07b]
0000000142ccca75  0f28cc               movaps   xmm1, xmm4
0000000142ccca78  660f6f15204d2b00     movdqa   xmm2, xmmword ptr [rip + 0x2b4d20]
0000000142ccca80  0f28ec               movaps   xmm5, xmm4
0000000142ccca83  0fc6cc00             shufps   xmm1, xmm4, 0
0000000142ccca87  0f54c1               andps    xmm0, xmm1
0000000142ccca8a  440fc2d801           cmpltps  xmm11, xmm0
0000000142ccca8f  410f50c3             movmskps eax, xmm11
0000000142ccca93  83f80f               cmp      eax, 0xf
0000000142ccca96  7517                 jne      0x142cccaaf
0000000142ccca98  0f57ca               xorps    xmm1, xmm2
0000000142ccca9b  0fc6ec55             shufps   xmm5, xmm4, 0x55
0000000142ccca9f  0f590dfa456c00       mulps    xmm1, xmmword ptr [rip + 0x6c45fa]
0000000142cccaa6  0f592df3fd9100       mulps    xmm5, xmmword ptr [rip + 0x91fdf3]
0000000142cccaad  eb1c                 jmp      0x142cccacb
0000000142cccaaf  0f28cc               movaps   xmm1, xmm4
0000000142cccab2  0fc6ecaa             shufps   xmm5, xmm4, 0xaa
0000000142cccab6  0f592de3456c00       mulps    xmm5, xmmword ptr [rip + 0x6c45e3]
0000000142cccabd  0fc6cc55             shufps   xmm1, xmm4, 0x55
0000000142cccac1  0f57ca               xorps    xmm1, xmm2
0000000142cccac4  0f590dd5ff9100       mulps    xmm1, xmmword ptr [rip + 0x91ffd5]
0000000142cccacb  0f58e9               addps    xmm5, xmm1
0000000142cccace  0f28c5               movaps   xmm0, xmm5
0000000142cccad1  0f59c5               mulps    xmm0, xmm5
0000000142cccad4  0f28c8               movaps   xmm1, xmm0
0000000142cccad7  0fc6c8b1             shufps   xmm1, xmm0, 0xb1
0000000142cccadb  0f58c8               addps    xmm1, xmm0
0000000142cccade  0f28c1               movaps   xmm0, xmm1
0000000142cccae1  0fc6c14e             shufps   xmm0, xmm1, 0x4e
0000000142cccae5  0f58c1               addps    xmm0, xmm1
0000000142cccae8  f30f51c0             sqrtss   xmm0, xmm0
0000000142cccaec  f30f5ed8             divss    xmm3, xmm0
0000000142cccaf0  660f6f25f8803d00     movdqa   xmm4, xmmword ptr [rip + 0x3d80f8]
0000000142cccaf8  0fc6db00             shufps   xmm3, xmm3, 0
0000000142cccafc  0f59eb               mulps    xmm5, xmm3
0000000142cccaff  0f28dd               movaps   xmm3, xmm5
0000000142cccb02  0f28cd               movaps   xmm1, xmm5
0000000142cccb05  0fc6cdd0             shufps   xmm1, xmm5, 0xd0
0000000142cccb09  0f58dd               addps    xmm3, xmm5
0000000142cccb0c  0f28d3               movaps   xmm2, xmm3
0000000142cccb0f  0f59d5               mulps    xmm2, xmm5
0000000142cccb12  0fc6edff             shufps   xmm5, xmm5, 0xff
0000000142cccb16  0f28c2               movaps   xmm0, xmm2
0000000142cccb19  0fc6c2c1             shufps   xmm0, xmm2, 0xc1
0000000142cccb1d  0f54051c803d00       andps    xmm0, xmmword ptr [rip + 0x3d801c]
0000000142cccb24  0f5ce0               subps    xmm4, xmm0
0000000142cccb27  0fc6d2da             shufps   xmm2, xmm2, 0xda
0000000142cccb2b  0f54150e803d00       andps    xmm2, xmmword ptr [rip + 0x3d800e]
0000000142cccb32  0f28c3               movaps   xmm0, xmm3
0000000142cccb35  0fc6c3e6             shufps   xmm0, xmm3, 0xe6
0000000142cccb39  0f59c8               mulps    xmm1, xmm0
0000000142cccb3c  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142cccb40  0f5ce2               subps    xmm4, xmm2
0000000142cccb43  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000142cccb48  0f59eb               mulps    xmm5, xmm3
0000000142cccb4b  0f285c2420           movaps   xmm3, xmmword ptr [rsp + 0x20]
0000000142cccb50  440f28c4             movaps   xmm8, xmm4
0000000142cccb54  440f28d4             movaps   xmm10, xmm4
0000000142cccb58  440f28cd             movaps   xmm9, xmm5
0000000142cccb5c  440f58c9             addps    xmm9, xmm1
0000000142cccb60  0f5ccd               subps    xmm1, xmm5
0000000142cccb63  410f28c1             movaps   xmm0, xmm9
0000000142cccb67  0fc6c149             shufps   xmm0, xmm1, 0x49
0000000142cccb6b  0fc6c078             shufps   xmm0, xmm0, 0x78
0000000142cccb6f  440fc6c0ed           shufps   xmm8, xmm0, 0xed
0000000142cccb74  440fc6d04c           shufps   xmm10, xmm0, 0x4c
0000000142cccb79  440fc6c9a0           shufps   xmm9, xmm1, 0xa0
0000000142cccb7e  450fc6c072           shufps   xmm8, xmm8, 0x72
0000000142cccb83  450fc6d278           shufps   xmm10, xmm10, 0x78
0000000142cccb88  410f28c0             movaps   xmm0, xmm8
0000000142cccb8c  410fc6c000           shufps   xmm0, xmm8, 0
0000000142cccb91  410f28ca             movaps   xmm1, xmm10
0000000142cccb95  0f59c3               mulps    xmm0, xmm3
0000000142cccb98  410fc6ca00           shufps   xmm1, xmm10, 0
0000000142cccb9d  0f59ca               mulps    xmm1, xmm2
0000000142cccba0  450fc6c988           shufps   xmm9, xmm9, 0x88
0000000142cccba5  440fc6cce4           shufps   xmm9, xmm4, 0xe4
0000000142cccbaa  0f28642430           movaps   xmm4, xmmword ptr [rsp + 0x30]
0000000142cccbaf  410f28f1             movaps   xmm6, xmm9
0000000142cccbb3  410fc6f100           shufps   xmm6, xmm9, 0
0000000142cccbb8  410f28f9             movaps   xmm7, xmm9
0000000142cccbbc  0f59f4               mulps    xmm6, xmm4
0000000142cccbbf  410f28e9             movaps   xmm5, xmm9
0000000142cccbc3  410fc6f955           shufps   xmm7, xmm9, 0x55
0000000142cccbc8  410fc6e9aa           shufps   xmm5, xmm9, 0xaa
0000000142cccbcd  0f59fc               mulps    xmm7, xmm4
0000000142cccbd0  0f58f0               addps    xmm6, xmm0
0000000142cccbd3  0f59ec               mulps    xmm5, xmm4
0000000142cccbd6  410f28c0             movaps   xmm0, xmm8
0000000142cccbda  410fc6c055           shufps   xmm0, xmm8, 0x55
0000000142cccbdf  0f59c3               mulps    xmm0, xmm3
0000000142cccbe2  0f58f1               addps    xmm6, xmm1
0000000142cccbe5  410f28ca             movaps   xmm1, xmm10
0000000142cccbe9  410fc6ca55           shufps   xmm1, xmm10, 0x55
0000000142cccbee  0f59ca               mulps    xmm1, xmm2
0000000142cccbf1  0f58f8               addps    xmm7, xmm0
0000000142cccbf4  410f28c0             movaps   xmm0, xmm8
0000000142cccbf8  410fc6c0aa           shufps   xmm0, xmm8, 0xaa
0000000142cccbfd  0f59c3               mulps    xmm0, xmm3
0000000142cccc00  0f28de               movaps   xmm3, xmm6
0000000142cccc03  0fc6deaa             shufps   xmm3, xmm6, 0xaa
0000000142cccc07  0f58f9               addps    xmm7, xmm1
0000000142cccc0a  410f59d9             mulps    xmm3, xmm9
0000000142cccc0e  0f58e8               addps    xmm5, xmm0
0000000142cccc11  410f28ca             movaps   xmm1, xmm10
0000000142cccc15  0f28c6               movaps   xmm0, xmm6
0000000142cccc18  410fc6caaa           shufps   xmm1, xmm10, 0xaa
0000000142cccc1d  0fc6c655             shufps   xmm0, xmm6, 0x55
0000000142cccc21  410f59c0             mulps    xmm0, xmm8
0000000142cccc25  0f59ca               mulps    xmm1, xmm2
0000000142cccc28  0fc6f600             shufps   xmm6, xmm6, 0
0000000142cccc2c  0f58d8               addps    xmm3, xmm0
0000000142cccc2f  0f58e9               addps    xmm5, xmm1
0000000142cccc32  0f28cf               movaps   xmm1, xmm7
0000000142cccc35  410f59f2             mulps    xmm6, xmm10
0000000142cccc39  4c8d442420           lea      r8, [rsp + 0x20]
0000000142cccc3e  0fc6cdaa             shufps   xmm1, xmm5, 0xaa
0000000142cccc42  488d4c2440           lea      rcx, [rsp + 0x40]
0000000142cccc47  0f28c7               movaps   xmm0, xmm7
0000000142cccc4a  450fc6c9e9           shufps   xmm9, xmm9, 0xe9
0000000142cccc4f  0fc6c555             shufps   xmm0, xmm5, 0x55
0000000142cccc53  0f58de               addps    xmm3, xmm6
0000000142cccc56  410f59c9             mulps    xmm1, xmm9
0000000142cccc5a  450fc6c0e9           shufps   xmm8, xmm8, 0xe9
0000000142cccc5f  410f59c0             mulps    xmm0, xmm8
0000000142cccc63  0f28d3               movaps   xmm2, xmm3
0000000142cccc66  0fc6fd00             shufps   xmm7, xmm5, 0
0000000142cccc6a  450fc6d2e9           shufps   xmm10, xmm10, 0xe9
0000000142cccc6f  410f59fa             mulps    xmm7, xmm10
0000000142cccc73  0f58c8               addps    xmm1, xmm0
0000000142cccc76  0f28c3               movaps   xmm0, xmm3
0000000142cccc79  0f58cf               addps    xmm1, xmm7
0000000142cccc7c  0fc6c14d             shufps   xmm0, xmm1, 0x4d
0000000142cccc80  0fc6d19e             shufps   xmm2, xmm1, 0x9e
0000000142cccc84  0f280d757d2b00       movaps   xmm1, xmmword ptr [rip + 0x2b7d75]
0000000142cccc8b  0f111a               movups   xmmword ptr [rdx], xmm3
0000000142cccc8e  0fc6c078             shufps   xmm0, xmm0, 0x78
0000000142cccc92  410f28dd             movaps   xmm3, xmm13
0000000142cccc96  0f114210             movups   xmmword ptr [rdx + 0x10], xmm0
0000000142cccc9a  0fc6d278             shufps   xmm2, xmm2, 0x78
0000000142cccc9e  0f115220             movups   xmmword ptr [rdx + 0x20], xmm2
0000000142cccca2  0f114a30             movups   xmmword ptr [rdx + 0x30], xmm1
0000000142cccca6  450f5c21             subps    xmm12, xmmword ptr [r9]
0000000142ccccaa  440f29642420         movaps   xmmword ptr [rsp + 0x20], xmm12
0000000142ccccb0  e8eb240000           call     0x142ccf1a0
0000000142ccccb5  4c8d9c2400010000     lea      r11, [rsp + 0x100]
0000000142ccccbd  410f2873f0           movaps   xmm6, xmmword ptr [r11 - 0x10]
0000000142ccccc2  410f287be0           movaps   xmm7, xmmword ptr [r11 - 0x20]
0000000142ccccc7  0f1000               movups   xmm0, xmmword ptr [rax]
0000000142ccccca  0f104810             movups   xmm1, xmmword ptr [rax + 0x10]
0000000142ccccce  0f105020             movups   xmm2, xmmword ptr [rax + 0x20]
0000000142ccccd2  0f105830             movups   xmm3, xmmword ptr [rax + 0x30]
0000000142ccccd6  450f2843d0           movaps   xmm8, xmmword ptr [r11 - 0x30]
0000000142ccccdb  450f284bc0           movaps   xmm9, xmmword ptr [r11 - 0x40]
0000000142cccce0  450f2853b0           movaps   xmm10, xmmword ptr [r11 - 0x50]
0000000142cccce5  450f285ba0           movaps   xmm11, xmmword ptr [r11 - 0x60]
0000000142ccccea  450f286390           movaps   xmm12, xmmword ptr [r11 - 0x70]
0000000142ccccef  450f286b80           movaps   xmm13, xmmword ptr [r11 - 0x80]
0000000142ccccf4  0f1103               movups   xmmword ptr [rbx], xmm0
0000000142ccccf7  0f114b10             movups   xmmword ptr [rbx + 0x10], xmm1
0000000142ccccfb  0f115320             movups   xmmword ptr [rbx + 0x20], xmm2
0000000142ccccff  0f115b30             movups   xmmword ptr [rbx + 0x30], xmm3
0000000142cccd03  498be3               mov      rsp, r11
0000000142cccd06  5b                   pop      rbx
0000000142cccd07  c3                   ret      
