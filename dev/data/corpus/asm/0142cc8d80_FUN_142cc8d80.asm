; 0x142cc8d80..0x142cc9452 linear .pdata disassembly
0000000142cc8d80  488bc4               mov      rax, rsp
0000000142cc8d83  4881ec18010000       sub      rsp, 0x118
0000000142cc8d8a  0f106250             movups   xmm4, xmmword ptr [rdx + 0x50]
0000000142cc8d8e  660f6f2d0a8a2b00     movdqa   xmm5, xmmword ptr [rip + 0x2b8a0a]
0000000142cc8d96  0f28dc               movaps   xmm3, xmm4
0000000142cc8d99  0f2970e8             movaps   xmmword ptr [rax - 0x18], xmm6
0000000142cc8d9d  0f10b2a0000000       movups   xmm6, xmmword ptr [rdx + 0xa0]
0000000142cc8da4  0f2978d8             movaps   xmmword ptr [rax - 0x28], xmm7
0000000142cc8da8  440f2940c8           movaps   xmmword ptr [rax - 0x38], xmm8
0000000142cc8dad  440f2948b8           movaps   xmmword ptr [rax - 0x48], xmm9
0000000142cc8db2  440f2950a8           movaps   xmmword ptr [rax - 0x58], xmm10
0000000142cc8db7  440f295898           movaps   xmmword ptr [rax - 0x68], xmm11
0000000142cc8dbc  440f296088           movaps   xmmword ptr [rax - 0x78], xmm12
0000000142cc8dc1  440f29a878ffffff     movaps   xmmword ptr [rax - 0x88], xmm13
0000000142cc8dc9  440f29b068ffffff     movaps   xmmword ptr [rax - 0x98], xmm14
0000000142cc8dd1  440f1032             movups   xmm14, xmmword ptr [rdx]
0000000142cc8dd5  410f5cde             subps    xmm3, xmm14
0000000142cc8dd9  440f297c2470         movaps   xmmword ptr [rsp + 0x70], xmm15
0000000142cc8ddf  440f28fe             movaps   xmm15, xmm6
0000000142cc8de3  440f5cfc             subps    xmm15, xmm4
0000000142cc8de7  0f28d3               movaps   xmm2, xmm3
0000000142cc8dea  0f295c2440           movaps   xmmword ptr [rsp + 0x40], xmm3
0000000142cc8def  410f59d6             mulps    xmm2, xmm14
0000000142cc8df3  440f28cb             movaps   xmm9, xmm3
0000000142cc8df7  440f59cc             mulps    xmm9, xmm4
0000000142cc8dfb  450f28df             movaps   xmm11, xmm15
0000000142cc8dff  440f59dc             mulps    xmm11, xmm4
0000000142cc8e03  450f28ef             movaps   xmm13, xmm15
0000000142cc8e07  0f28ca               movaps   xmm1, xmm2
0000000142cc8e0a  440f59ee             mulps    xmm13, xmm6
0000000142cc8e0e  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cc8e12  f30f58d1             addss    xmm2, xmm1
0000000142cc8e16  0f28c1               movaps   xmm0, xmm1
0000000142cc8e19  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc8e1d  410f28c9             movaps   xmm1, xmm9
0000000142cc8e21  410fc6c999           shufps   xmm1, xmm9, 0x99
0000000142cc8e26  f3440f58c9           addss    xmm9, xmm1
0000000142cc8e2b  f30f58d0             addss    xmm2, xmm0
0000000142cc8e2f  0f28c1               movaps   xmm0, xmm1
0000000142cc8e32  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc8e36  f3440f58c8           addss    xmm9, xmm0
0000000142cc8e3b  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cc8e3f  0f57d5               xorps    xmm2, xmm5
0000000142cc8e42  0f29542430           movaps   xmmword ptr [rsp + 0x30], xmm2
0000000142cc8e47  0f28d6               movaps   xmm2, xmm6
0000000142cc8e4a  410f5cd6             subps    xmm2, xmm14
0000000142cc8e4e  450fc6c900           shufps   xmm9, xmm9, 0
0000000142cc8e53  440f28d2             movaps   xmm10, xmm2
0000000142cc8e57  0f29542460           movaps   xmmword ptr [rsp + 0x60], xmm2
0000000142cc8e5c  450f59d6             mulps    xmm10, xmm14
0000000142cc8e60  440f28e2             movaps   xmm12, xmm2
0000000142cc8e64  440f59e6             mulps    xmm12, xmm6
0000000142cc8e68  410f28ca             movaps   xmm1, xmm10
0000000142cc8e6c  410fc6ca99           shufps   xmm1, xmm10, 0x99
0000000142cc8e71  f3440f58d1           addss    xmm10, xmm1
0000000142cc8e76  0f28c1               movaps   xmm0, xmm1
0000000142cc8e79  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc8e7d  410f28cc             movaps   xmm1, xmm12
0000000142cc8e81  410fc6cc99           shufps   xmm1, xmm12, 0x99
0000000142cc8e86  f3440f58e1           addss    xmm12, xmm1
0000000142cc8e8b  f3440f58d0           addss    xmm10, xmm0
0000000142cc8e90  0f28c1               movaps   xmm0, xmm1
0000000142cc8e93  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc8e97  410f28cb             movaps   xmm1, xmm11
0000000142cc8e9b  410fc6cb99           shufps   xmm1, xmm11, 0x99
0000000142cc8ea0  f3440f58e0           addss    xmm12, xmm0
0000000142cc8ea5  0f28c1               movaps   xmm0, xmm1
0000000142cc8ea8  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc8eac  f3440f58d9           addss    xmm11, xmm1
0000000142cc8eb1  410f28cd             movaps   xmm1, xmm13
0000000142cc8eb5  450fc6d200           shufps   xmm10, xmm10, 0
0000000142cc8eba  410fc6cd99           shufps   xmm1, xmm13, 0x99
0000000142cc8ebf  440f57d5             xorps    xmm10, xmm5
0000000142cc8ec3  f3440f58e9           addss    xmm13, xmm1
0000000142cc8ec8  450fc6e400           shufps   xmm12, xmm12, 0
0000000142cc8ecd  f3440f58d8           addss    xmm11, xmm0
0000000142cc8ed2  0f28c1               movaps   xmm0, xmm1
0000000142cc8ed5  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc8ed9  f3440f58e8           addss    xmm13, xmm0
0000000142cc8ede  0f28c3               movaps   xmm0, xmm3
0000000142cc8ee1  450fc6db00           shufps   xmm11, xmm11, 0
0000000142cc8ee6  440f57dd             xorps    xmm11, xmm5
0000000142cc8eea  450fc6ed00           shufps   xmm13, xmm13, 0
0000000142cc8eef  0fc6c3c9             shufps   xmm0, xmm3, 0xc9
0000000142cc8ef3  0f28fa               movaps   xmm7, xmm2
0000000142cc8ef6  0f29442450           movaps   xmmword ptr [rsp + 0x50], xmm0
0000000142cc8efb  0f59c2               mulps    xmm0, xmm2
0000000142cc8efe  0fc6fac9             shufps   xmm7, xmm2, 0xc9
0000000142cc8f02  440f28c7             movaps   xmm8, xmm7
0000000142cc8f06  440f59c3             mulps    xmm8, xmm3
0000000142cc8f0a  0f28de               movaps   xmm3, xmm6
0000000142cc8f0d  0fc6dec9             shufps   xmm3, xmm6, 0xc9
0000000142cc8f11  0f28d3               movaps   xmm2, xmm3
0000000142cc8f14  410f59de             mulps    xmm3, xmm14
0000000142cc8f18  440f5cc0             subps    xmm8, xmm0
0000000142cc8f1c  0f59d4               mulps    xmm2, xmm4
0000000142cc8f1f  0f28c4               movaps   xmm0, xmm4
0000000142cc8f22  0fc6c4c9             shufps   xmm0, xmm4, 0xc9
0000000142cc8f26  0f29442420           movaps   xmmword ptr [rsp + 0x20], xmm0
0000000142cc8f2b  0f59c6               mulps    xmm0, xmm6
0000000142cc8f2e  450fc6c0c9           shufps   xmm8, xmm8, 0xc9
0000000142cc8f33  0f5cd0               subps    xmm2, xmm0
0000000142cc8f36  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000142cc8f3a  410f59d0             mulps    xmm2, xmm8
0000000142cc8f3e  0f28ca               movaps   xmm1, xmm2
0000000142cc8f41  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cc8f45  f30f58d1             addss    xmm2, xmm1
0000000142cc8f49  0f28c1               movaps   xmm0, xmm1
0000000142cc8f4c  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc8f50  f30f58d0             addss    xmm2, xmm0
0000000142cc8f54  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cc8f58  0f29542410           movaps   xmmword ptr [rsp + 0x10], xmm2
0000000142cc8f5d  410f28d6             movaps   xmm2, xmm14
0000000142cc8f61  410fc6d6c9           shufps   xmm2, xmm14, 0xc9
0000000142cc8f66  0f28c2               movaps   xmm0, xmm2
0000000142cc8f69  0f59d4               mulps    xmm2, xmm4
0000000142cc8f6c  0f59c6               mulps    xmm0, xmm6
0000000142cc8f6f  0f5cc3               subps    xmm0, xmm3
0000000142cc8f72  0f28d8               movaps   xmm3, xmm0
0000000142cc8f75  0f290424             movaps   xmmword ptr [rsp], xmm0
0000000142cc8f79  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142cc8f7d  410f59d8             mulps    xmm3, xmm8
0000000142cc8f81  0f28cb               movaps   xmm1, xmm3
0000000142cc8f84  0fc6cb99             shufps   xmm1, xmm3, 0x99
0000000142cc8f88  f30f58d9             addss    xmm3, xmm1
0000000142cc8f8c  0f28c1               movaps   xmm0, xmm1
0000000142cc8f8f  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc8f93  f30f58d8             addss    xmm3, xmm0
0000000142cc8f97  0fc6db00             shufps   xmm3, xmm3, 0
0000000142cc8f9b  0f291c24             movaps   xmmword ptr [rsp], xmm3
0000000142cc8f9f  0f285c2420           movaps   xmm3, xmmword ptr [rsp + 0x20]
0000000142cc8fa4  410f59de             mulps    xmm3, xmm14
0000000142cc8fa8  0f5cda               subps    xmm3, xmm2
0000000142cc8fab  0f28542430           movaps   xmm2, xmmword ptr [rsp + 0x30]
0000000142cc8fb0  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142cc8fb4  410f59d8             mulps    xmm3, xmm8
0000000142cc8fb8  0f28cb               movaps   xmm1, xmm3
0000000142cc8fbb  0fc6cb99             shufps   xmm1, xmm3, 0x99
0000000142cc8fbf  f30f58d9             addss    xmm3, xmm1
0000000142cc8fc3  0f28c1               movaps   xmm0, xmm1
0000000142cc8fc6  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc8fca  0f280d2fba2b00       movaps   xmm1, xmmword ptr [rip + 0x2bba2f]
0000000142cc8fd1  f30f58d8             addss    xmm3, xmm0
0000000142cc8fd5  0f28c2               movaps   xmm0, xmm2
0000000142cc8fd8  0fc2c102             cmpleps  xmm0, xmm1
0000000142cc8fdc  0f50c0               movmskps eax, xmm0
0000000142cc8fdf  0fc6db00             shufps   xmm3, xmm3, 0
0000000142cc8fe3  0f295c2420           movaps   xmmword ptr [rsp + 0x20], xmm3
0000000142cc8fe8  83f80f               cmp      eax, 0xf
0000000142cc8feb  7531                 jne      0x142cc901e
0000000142cc8fed  410f28c2             movaps   xmm0, xmm10
0000000142cc8ff1  0fc2c102             cmpleps  xmm0, xmm1
0000000142cc8ff5  0f50c0               movmskps eax, xmm0
0000000142cc8ff8  83f80f               cmp      eax, 0xf
0000000142cc8ffb  7521                 jne      0x142cc901e
0000000142cc8ffd  0f28051c1d3a00       movaps   xmm0, xmmword ptr [rip + 0x3a1d1c]
0000000142cc9004  410f57ee             xorps    xmm5, xmm14
0000000142cc9008  0f114230             movups   xmmword ptr [rdx + 0x30], xmm0
0000000142cc900c  c7824001000001000000 mov      dword ptr [rdx + 0x140], 1
0000000142cc9016  0f1129               movups   xmmword ptr [rcx], xmm5
0000000142cc9019  e9ed030000           jmp      0x142cc940b
0000000142cc901e  410f28c1             movaps   xmm0, xmm9
0000000142cc9022  0fc2c102             cmpleps  xmm0, xmm1
0000000142cc9026  0f50c0               movmskps eax, xmm0
0000000142cc9029  83f80f               cmp      eax, 0xf
0000000142cc902c  755c                 jne      0x142cc908a
0000000142cc902e  410f28c3             movaps   xmm0, xmm11
0000000142cc9032  0fc2c102             cmpleps  xmm0, xmm1
0000000142cc9036  0f50c0               movmskps eax, xmm0
0000000142cc9039  83f80f               cmp      eax, 0xf
0000000142cc903c  754c                 jne      0x142cc908a
0000000142cc903e  0f2805db1c3a00       movaps   xmm0, xmmword ptr [rip + 0x3a1cdb]
0000000142cc9045  0f57ec               xorps    xmm5, xmm4
0000000142cc9048  0f118280000000       movups   xmmword ptr [rdx + 0x80], xmm0
0000000142cc904f  0f104a60             movups   xmm1, xmmword ptr [rdx + 0x60]
0000000142cc9053  c7824001000001000000 mov      dword ptr [rdx + 0x140], 1
0000000142cc905d  0f104270             movups   xmm0, xmmword ptr [rdx + 0x70]
0000000142cc9061  0f1122               movups   xmmword ptr [rdx], xmm4
0000000142cc9064  0f114a10             movups   xmmword ptr [rdx + 0x10], xmm1
0000000142cc9068  0f108a80000000       movups   xmm1, xmmword ptr [rdx + 0x80]
0000000142cc906f  0f114220             movups   xmmword ptr [rdx + 0x20], xmm0
0000000142cc9073  0f108290000000       movups   xmm0, xmmword ptr [rdx + 0x90]
0000000142cc907a  0f114a30             movups   xmmword ptr [rdx + 0x30], xmm1
0000000142cc907e  0f114240             movups   xmmword ptr [rdx + 0x40], xmm0
0000000142cc9082  0f1129               movups   xmmword ptr [rcx], xmm5
0000000142cc9085  e981030000           jmp      0x142cc940b
0000000142cc908a  410f28c4             movaps   xmm0, xmm12
0000000142cc908e  0fc2c102             cmpleps  xmm0, xmm1
0000000142cc9092  0f50c0               movmskps eax, xmm0
0000000142cc9095  83f80f               cmp      eax, 0xf
0000000142cc9098  7562                 jne      0x142cc90fc
0000000142cc909a  410f28c5             movaps   xmm0, xmm13
0000000142cc909e  0fc2c102             cmpleps  xmm0, xmm1
0000000142cc90a2  0f50c0               movmskps eax, xmm0
0000000142cc90a5  83f80f               cmp      eax, 0xf
0000000142cc90a8  7552                 jne      0x142cc90fc
0000000142cc90aa  0f28056f1c3a00       movaps   xmm0, xmmword ptr [rip + 0x3a1c6f]
0000000142cc90b1  0f57ee               xorps    xmm5, xmm6
0000000142cc90b4  0f1182d0000000       movups   xmmword ptr [rdx + 0xd0], xmm0
0000000142cc90bb  0f108ab0000000       movups   xmm1, xmmword ptr [rdx + 0xb0]
0000000142cc90c2  c7824001000001000000 mov      dword ptr [rdx + 0x140], 1
0000000142cc90cc  0f1082c0000000       movups   xmm0, xmmword ptr [rdx + 0xc0]
0000000142cc90d3  0f1132               movups   xmmword ptr [rdx], xmm6
0000000142cc90d6  0f114a10             movups   xmmword ptr [rdx + 0x10], xmm1
0000000142cc90da  0f108ad0000000       movups   xmm1, xmmword ptr [rdx + 0xd0]
0000000142cc90e1  0f114220             movups   xmmword ptr [rdx + 0x20], xmm0
0000000142cc90e5  0f1082e0000000       movups   xmm0, xmmword ptr [rdx + 0xe0]
0000000142cc90ec  0f114a30             movups   xmmword ptr [rdx + 0x30], xmm1
0000000142cc90f0  0f114240             movups   xmmword ptr [rdx + 0x40], xmm0
0000000142cc90f4  0f1129               movups   xmmword ptr [rcx], xmm5
0000000142cc90f7  e90f030000           jmp      0x142cc940b
0000000142cc90fc  0f28c1               movaps   xmm0, xmm1
0000000142cc90ff  410fc2c101           cmpltps  xmm0, xmm9
0000000142cc9104  0f50c0               movmskps eax, xmm0
0000000142cc9107  83f80f               cmp      eax, 0xf
0000000142cc910a  0f858b000000         jne      0x142cc919b
0000000142cc9110  0f28c1               movaps   xmm0, xmm1
0000000142cc9113  0fc2c201             cmpltps  xmm0, xmm2
0000000142cc9117  0f50c0               movmskps eax, xmm0
0000000142cc911a  83f80f               cmp      eax, 0xf
0000000142cc911d  757c                 jne      0x142cc919b
0000000142cc911f  0f28c3               movaps   xmm0, xmm3
0000000142cc9122  0fc2c102             cmpleps  xmm0, xmm1
0000000142cc9126  0f50c0               movmskps eax, xmm0
0000000142cc9129  83f80f               cmp      eax, 0xf
0000000142cc912c  756d                 jne      0x142cc919b
0000000142cc912e  660f6f0dbad12d00     movdqa   xmm1, xmmword ptr [rip + 0x2dd1ba]
0000000142cc9136  410f58e6             addps    xmm4, xmm14
0000000142cc913a  0f28c2               movaps   xmm0, xmm2
0000000142cc913d  c7824001000002000000 mov      dword ptr [rdx + 0x140], 2
0000000142cc9147  410f58c1             addps    xmm0, xmm9
0000000142cc914b  0f5ec8               divps    xmm1, xmm0
0000000142cc914e  0f28c1               movaps   xmm0, xmm1
0000000142cc9151  0f59ca               mulps    xmm1, xmm2
0000000142cc9154  410f59c1             mulps    xmm0, xmm9
0000000142cc9158  0f118a80000000       movups   xmmword ptr [rdx + 0x80], xmm1
0000000142cc915f  0f114230             movups   xmmword ptr [rdx + 0x30], xmm0
0000000142cc9163  0f28c4               movaps   xmm0, xmm4
0000000142cc9166  0fc6c4c9             shufps   xmm0, xmm4, 0xc9
0000000142cc916a  0f59642450           mulps    xmm4, xmmword ptr [rsp + 0x50]
0000000142cc916f  0f59442440           mulps    xmm0, xmmword ptr [rsp + 0x40]
0000000142cc9174  0f5ce0               subps    xmm4, xmm0
0000000142cc9177  0fc6e4c9             shufps   xmm4, xmm4, 0xc9
0000000142cc917b  0f28c4               movaps   xmm0, xmm4
0000000142cc917e  0fc6c4c9             shufps   xmm0, xmm4, 0xc9
0000000142cc9182  0f59642450           mulps    xmm4, xmmword ptr [rsp + 0x50]
0000000142cc9187  0f59442440           mulps    xmm0, xmmword ptr [rsp + 0x40]
0000000142cc918c  0f5ce0               subps    xmm4, xmm0
0000000142cc918f  0fc6e4c9             shufps   xmm4, xmm4, 0xc9
0000000142cc9193  0f1121               movups   xmmword ptr [rcx], xmm4
0000000142cc9196  e970020000           jmp      0x142cc940b
0000000142cc919b  0f281424             movaps   xmm2, xmmword ptr [rsp]
0000000142cc919f  0f28c1               movaps   xmm0, xmm1
0000000142cc91a2  410fc2c401           cmpltps  xmm0, xmm12
0000000142cc91a7  0f50c0               movmskps eax, xmm0
0000000142cc91aa  83f80f               cmp      eax, 0xf
0000000142cc91ad  0f85cb000000         jne      0x142cc927e
0000000142cc91b3  0f28c1               movaps   xmm0, xmm1
0000000142cc91b6  410fc2c201           cmpltps  xmm0, xmm10
0000000142cc91bb  0f50c0               movmskps eax, xmm0
0000000142cc91be  83f80f               cmp      eax, 0xf
0000000142cc91c1  0f85b7000000         jne      0x142cc927e
0000000142cc91c7  0f28c2               movaps   xmm0, xmm2
0000000142cc91ca  0fc2c102             cmpleps  xmm0, xmm1
0000000142cc91ce  0f50c0               movmskps eax, xmm0
0000000142cc91d1  83f80f               cmp      eax, 0xf
0000000142cc91d4  0f85a4000000         jne      0x142cc927e
0000000142cc91da  660f6f0d0ed12d00     movdqa   xmm1, xmmword ptr [rip + 0x2dd10e]
0000000142cc91e2  410f28c2             movaps   xmm0, xmm10
0000000142cc91e6  410f58c4             addps    xmm0, xmm12
0000000142cc91ea  c7824001000002000000 mov      dword ptr [rdx + 0x140], 2
0000000142cc91f4  0f117250             movups   xmmword ptr [rdx + 0x50], xmm6
0000000142cc91f8  410f58f6             addps    xmm6, xmm14
0000000142cc91fc  0f5ec8               divps    xmm1, xmm0
0000000142cc91ff  0f28c1               movaps   xmm0, xmm1
0000000142cc9202  410f59ca             mulps    xmm1, xmm10
0000000142cc9206  410f59c4             mulps    xmm0, xmm12
0000000142cc920a  0f118ad0000000       movups   xmmword ptr [rdx + 0xd0], xmm1
0000000142cc9211  0f108ab0000000       movups   xmm1, xmmword ptr [rdx + 0xb0]
0000000142cc9218  0f114230             movups   xmmword ptr [rdx + 0x30], xmm0
0000000142cc921c  0f1082c0000000       movups   xmm0, xmmword ptr [rdx + 0xc0]
0000000142cc9223  0f114a60             movups   xmmword ptr [rdx + 0x60], xmm1
0000000142cc9227  0f108ad0000000       movups   xmm1, xmmword ptr [rdx + 0xd0]
0000000142cc922e  0f114270             movups   xmmword ptr [rdx + 0x70], xmm0
0000000142cc9232  0f1082e0000000       movups   xmm0, xmmword ptr [rdx + 0xe0]
0000000142cc9239  0f118a80000000       movups   xmmword ptr [rdx + 0x80], xmm1
0000000142cc9240  0f118290000000       movups   xmmword ptr [rdx + 0x90], xmm0
0000000142cc9247  0f28cf               movaps   xmm1, xmm7
0000000142cc924a  0f28c6               movaps   xmm0, xmm6
0000000142cc924d  0fc6c6c9             shufps   xmm0, xmm6, 0xc9
0000000142cc9251  0f59442460           mulps    xmm0, xmmword ptr [rsp + 0x60]
0000000142cc9256  0f59ce               mulps    xmm1, xmm6
0000000142cc9259  0f5cc8               subps    xmm1, xmm0
0000000142cc925c  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cc9260  0f59f9               mulps    xmm7, xmm1
0000000142cc9263  0f28c1               movaps   xmm0, xmm1
0000000142cc9266  0fc6c1c9             shufps   xmm0, xmm1, 0xc9
0000000142cc926a  0f59442460           mulps    xmm0, xmmword ptr [rsp + 0x60]
0000000142cc926f  0f5cf8               subps    xmm7, xmm0
0000000142cc9272  0fc6ffc9             shufps   xmm7, xmm7, 0xc9
0000000142cc9276  0f1139               movups   xmmword ptr [rcx], xmm7
0000000142cc9279  e98d010000           jmp      0x142cc940b
0000000142cc927e  440f284c2410         movaps   xmm9, xmmword ptr [rsp + 0x10]
0000000142cc9284  0f28c1               movaps   xmm0, xmm1
0000000142cc9287  410fc2c501           cmpltps  xmm0, xmm13
0000000142cc928c  0f50c0               movmskps eax, xmm0
0000000142cc928f  83f80f               cmp      eax, 0xf
0000000142cc9292  0f85cb000000         jne      0x142cc9363
0000000142cc9298  0f28c1               movaps   xmm0, xmm1
0000000142cc929b  410fc2c301           cmpltps  xmm0, xmm11
0000000142cc92a0  0f50c0               movmskps eax, xmm0
0000000142cc92a3  83f80f               cmp      eax, 0xf
0000000142cc92a6  0f85b7000000         jne      0x142cc9363
0000000142cc92ac  410f28c1             movaps   xmm0, xmm9
0000000142cc92b0  0fc2c102             cmpleps  xmm0, xmm1
0000000142cc92b4  0f50c0               movmskps eax, xmm0
0000000142cc92b7  83f80f               cmp      eax, 0xf
0000000142cc92ba  0f85a3000000         jne      0x142cc9363
0000000142cc92c0  660f6f0d28d02d00     movdqa   xmm1, xmmword ptr [rip + 0x2dd028]
0000000142cc92c8  410f28c3             movaps   xmm0, xmm11
0000000142cc92cc  410f58c5             addps    xmm0, xmm13
0000000142cc92d0  c7824001000002000000 mov      dword ptr [rdx + 0x140], 2
0000000142cc92da  0f1132               movups   xmmword ptr [rdx], xmm6
0000000142cc92dd  0f58f4               addps    xmm6, xmm4
0000000142cc92e0  410f28d7             movaps   xmm2, xmm15
0000000142cc92e4  410fc6d7c9           shufps   xmm2, xmm15, 0xc9
0000000142cc92e9  0f5ec8               divps    xmm1, xmm0
0000000142cc92ec  0f28c1               movaps   xmm0, xmm1
0000000142cc92ef  410f59cb             mulps    xmm1, xmm11
0000000142cc92f3  410f59c5             mulps    xmm0, xmm13
0000000142cc92f7  0f118ad0000000       movups   xmmword ptr [rdx + 0xd0], xmm1
0000000142cc92fe  0f108ab0000000       movups   xmm1, xmmword ptr [rdx + 0xb0]
0000000142cc9305  0f118280000000       movups   xmmword ptr [rdx + 0x80], xmm0
0000000142cc930c  0f1082c0000000       movups   xmm0, xmmword ptr [rdx + 0xc0]
0000000142cc9313  0f114a10             movups   xmmword ptr [rdx + 0x10], xmm1
0000000142cc9317  0f108ad0000000       movups   xmm1, xmmword ptr [rdx + 0xd0]
0000000142cc931e  0f114220             movups   xmmword ptr [rdx + 0x20], xmm0
0000000142cc9322  0f1082e0000000       movups   xmm0, xmmword ptr [rdx + 0xe0]
0000000142cc9329  0f114a30             movups   xmmword ptr [rdx + 0x30], xmm1
0000000142cc932d  0f114240             movups   xmmword ptr [rdx + 0x40], xmm0
0000000142cc9331  0f28c6               movaps   xmm0, xmm6
0000000142cc9334  0f28ca               movaps   xmm1, xmm2
0000000142cc9337  0f59ce               mulps    xmm1, xmm6
0000000142cc933a  0fc6c6c9             shufps   xmm0, xmm6, 0xc9
0000000142cc933e  410f59c7             mulps    xmm0, xmm15
0000000142cc9342  0f5cc8               subps    xmm1, xmm0
0000000142cc9345  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cc9349  0f28c1               movaps   xmm0, xmm1
0000000142cc934c  0fc6c1c9             shufps   xmm0, xmm1, 0xc9
0000000142cc9350  0f59ca               mulps    xmm1, xmm2
0000000142cc9353  410f59c7             mulps    xmm0, xmm15
0000000142cc9357  0f5cc8               subps    xmm1, xmm0
0000000142cc935a  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cc935e  e9a5000000           jmp      0x142cc9408
0000000142cc9363  0f287c2420           movaps   xmm7, xmmword ptr [rsp + 0x20]
0000000142cc9368  0f28da               movaps   xmm3, xmm2
0000000142cc936b  410f58d9             addps    xmm3, xmm9
0000000142cc936f  0f58df               addps    xmm3, xmm7
0000000142cc9372  0f28c3               movaps   xmm0, xmm3
0000000142cc9375  0fc2c102             cmpleps  xmm0, xmm1
0000000142cc9379  0f50c0               movmskps eax, xmm0
0000000142cc937c  83f80f               cmp      eax, 0xf
0000000142cc937f  7507                 jne      0x142cc9388
0000000142cc9381  32c0                 xor      al, al
0000000142cc9383  e985000000           jmp      0x142cc940d
0000000142cc9388  660f6f1560cf2d00     movdqa   xmm2, xmmword ptr [rip + 0x2dcf60]
0000000142cc9390  410f58e6             addps    xmm4, xmm14
0000000142cc9394  0f5ed3               divps    xmm2, xmm3
0000000142cc9397  c7824001000003000000 mov      dword ptr [rdx + 0x140], 3
0000000142cc93a1  0f58e6               addps    xmm4, xmm6
0000000142cc93a4  0f28ca               movaps   xmm1, xmm2
0000000142cc93a7  0f28c2               movaps   xmm0, xmm2
0000000142cc93aa  0f590c24             mulps    xmm1, xmmword ptr [rsp]
0000000142cc93ae  410f59c1             mulps    xmm0, xmm9
0000000142cc93b2  410f59e0             mulps    xmm4, xmm8
0000000142cc93b6  0f118a80000000       movups   xmmword ptr [rdx + 0x80], xmm1
0000000142cc93bd  0f114230             movups   xmmword ptr [rdx + 0x30], xmm0
0000000142cc93c1  0f59d7               mulps    xmm2, xmm7
0000000142cc93c4  0f28cc               movaps   xmm1, xmm4
0000000142cc93c7  0fc6cc99             shufps   xmm1, xmm4, 0x99
0000000142cc93cb  f30f58e1             addss    xmm4, xmm1
0000000142cc93cf  0f28c1               movaps   xmm0, xmm1
0000000142cc93d2  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc93d6  0f1192d0000000       movups   xmmword ptr [rdx + 0xd0], xmm2
0000000142cc93dd  0f28151cb62b00       movaps   xmm2, xmmword ptr [rip + 0x2bb61c]
0000000142cc93e4  f30f58e0             addss    xmm4, xmm0
0000000142cc93e8  410f28c0             movaps   xmm0, xmm8
0000000142cc93ec  0f57c5               xorps    xmm0, xmm5
0000000142cc93ef  0fc6e400             shufps   xmm4, xmm4, 0
0000000142cc93f3  0f57e5               xorps    xmm4, xmm5
0000000142cc93f6  0fc2d401             cmpltps  xmm2, xmm4
0000000142cc93fa  0f28ca               movaps   xmm1, xmm2
0000000142cc93fd  440f54c2             andps    xmm8, xmm2
0000000142cc9401  0f55c8               andnps   xmm1, xmm0
0000000142cc9404  410f56c8             orps     xmm1, xmm8
0000000142cc9408  0f1109               movups   xmmword ptr [rcx], xmm1
0000000142cc940b  b001                 mov      al, 1
0000000142cc940d  440f287c2470         movaps   xmm15, xmmword ptr [rsp + 0x70]
0000000142cc9413  4c8d9c2418010000     lea      r11, [rsp + 0x118]
0000000142cc941b  410f2873e8           movaps   xmm6, xmmword ptr [r11 - 0x18]
0000000142cc9420  410f287bd8           movaps   xmm7, xmmword ptr [r11 - 0x28]
0000000142cc9425  450f2843c8           movaps   xmm8, xmmword ptr [r11 - 0x38]
0000000142cc942a  450f284bb8           movaps   xmm9, xmmword ptr [r11 - 0x48]
0000000142cc942f  450f2853a8           movaps   xmm10, xmmword ptr [r11 - 0x58]
0000000142cc9434  450f285b98           movaps   xmm11, xmmword ptr [r11 - 0x68]
0000000142cc9439  450f286388           movaps   xmm12, xmmword ptr [r11 - 0x78]
0000000142cc943e  450f28ab78ffffff     movaps   xmm13, xmmword ptr [r11 - 0x88]
0000000142cc9446  450f28b368ffffff     movaps   xmm14, xmmword ptr [r11 - 0x98]
0000000142cc944e  498be3               mov      rsp, r11
0000000142cc9451  c3                   ret      
