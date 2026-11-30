; 0x142cce830..0x142cced8a linear .pdata disassembly
0000000142cce830  488bc4               mov      rax, rsp
0000000142cce833  4881ec98000000       sub      rsp, 0x98
0000000142cce83a  410f105050           movups   xmm2, xmmword ptr [r8 + 0x50]
0000000142cce83f  4c8bd9               mov      r11, rcx
0000000142cce842  0f2970e8             movaps   xmmword ptr [rax - 0x18], xmm6
0000000142cce846  410f107110           movups   xmm6, xmmword ptr [r9 + 0x10]
0000000142cce84b  0f2978d8             movaps   xmmword ptr [rax - 0x28], xmm7
0000000142cce84f  440f2940c8           movaps   xmmword ptr [rax - 0x38], xmm8
0000000142cce854  440f28c6             movaps   xmm8, xmm6
0000000142cce858  440f2948b8           movaps   xmmword ptr [rax - 0x48], xmm9
0000000142cce85d  440f1009             movups   xmm9, xmmword ptr [rcx]
0000000142cce861  440f2950a8           movaps   xmmword ptr [rax - 0x58], xmm10
0000000142cce866  f3440f105110         movss    xmm10, dword ptr [rcx + 0x10]
0000000142cce86c  440f295898           movaps   xmmword ptr [rax - 0x68], xmm11
0000000142cce871  440f28de             movaps   xmm11, xmm6
0000000142cce875  440f296088           movaps   xmmword ptr [rax - 0x78], xmm12
0000000142cce87a  450f1021             movups   xmm12, xmmword ptr [r9]
0000000142cce87e  440f296c2410         movaps   xmmword ptr [rsp + 0x10], xmm13
0000000142cce884  440f282d74612b00     movaps   xmm13, xmmword ptr [rip + 0x2b6174]
0000000142cce88c  440fc6c6c9           shufps   xmm8, xmm6, 0xc9
0000000142cce891  440f293424           movaps   xmmword ptr [rsp], xmm14
0000000142cce896  410f28f8             movaps   xmm7, xmm8
0000000142cce89a  450f1030             movups   xmm14, xmmword ptr [r8]
0000000142cce89e  410f28ce             movaps   xmm1, xmm14
0000000142cce8a2  440fc6deff           shufps   xmm11, xmm6, 0xff
0000000142cce8a7  410f5ccc             subps    xmm1, xmm12
0000000142cce8ab  450fc6d200           shufps   xmm10, xmm10, 0
0000000142cce8b0  410f28e2             movaps   xmm4, xmm10
0000000142cce8b4  410f28ea             movaps   xmm5, xmm10
0000000142cce8b8  0f5ce2               subps    xmm4, xmm2
0000000142cce8bb  0f59f9               mulps    xmm7, xmm1
0000000142cce8be  0f28c1               movaps   xmm0, xmm1
0000000142cce8c1  0fc6c1c9             shufps   xmm0, xmm1, 0xc9
0000000142cce8c5  0f59c6               mulps    xmm0, xmm6
0000000142cce8c8  0f5cf8               subps    xmm7, xmm0
0000000142cce8cb  410f28c3             movaps   xmm0, xmm11
0000000142cce8cf  0f59c1               mulps    xmm0, xmm1
0000000142cce8d2  0fc6ffc9             shufps   xmm7, xmm7, 0xc9
0000000142cce8d6  0f58f8               addps    xmm7, xmm0
0000000142cce8d9  0f28c7               movaps   xmm0, xmm7
0000000142cce8dc  0fc6c7c9             shufps   xmm0, xmm7, 0xc9
0000000142cce8e0  0f59c6               mulps    xmm0, xmm6
0000000142cce8e3  410f59f8             mulps    xmm7, xmm8
0000000142cce8e7  0f5cf8               subps    xmm7, xmm0
0000000142cce8ea  0fc6ffc9             shufps   xmm7, xmm7, 0xc9
0000000142cce8ee  0f58ff               addps    xmm7, xmm7
0000000142cce8f1  0f58f9               addps    xmm7, xmm1
0000000142cce8f4  410f5cf9             subps    xmm7, xmm9
0000000142cce8f8  0f28df               movaps   xmm3, xmm7
0000000142cce8fb  0f59df               mulps    xmm3, xmm7
0000000142cce8fe  0f28cb               movaps   xmm1, xmm3
0000000142cce901  0fc6cb99             shufps   xmm1, xmm3, 0x99
0000000142cce905  f30f58d9             addss    xmm3, xmm1
0000000142cce909  0f28c1               movaps   xmm0, xmm1
0000000142cce90c  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cce910  0f28ca               movaps   xmm1, xmm2
0000000142cce913  410f58ca             addps    xmm1, xmm10
0000000142cce917  f30f58d8             addss    xmm3, xmm0
0000000142cce91b  f30f51db             sqrtss   xmm3, xmm3
0000000142cce91f  0fc6db00             shufps   xmm3, xmm3, 0
0000000142cce923  0f28c3               movaps   xmm0, xmm3
0000000142cce926  0fc2c102             cmpleps  xmm0, xmm1
0000000142cce92a  440f50d0             movmskps r10d, xmm0
0000000142cce92e  0f28c3               movaps   xmm0, xmm3
0000000142cce931  0fc2c401             cmpltps  xmm0, xmm4
0000000142cce935  0f50c0               movmskps eax, xmm0
0000000142cce938  410f28c5             movaps   xmm0, xmm13
0000000142cce93c  0fc2c201             cmpltps  xmm0, xmm2
0000000142cce940  83f80f               cmp      eax, 0xf
0000000142cce943  0f50c0               movmskps eax, xmm0
0000000142cce946  0f94c1               sete     cl
0000000142cce949  83f80f               cmp      eax, 0xf
0000000142cce94c  0f8569010000         jne      0x142cceabb
0000000142cce952  443bd0               cmp      r10d, eax
0000000142cce955  0f8554010000         jne      0x142cceaaf
0000000142cce95b  84c9                 test     cl, cl
0000000142cce95d  0f8550010000         jne      0x142cceab3
0000000142cce963  41384872             cmp      byte ptr [r8 + 0x72], cl
0000000142cce967  0f84e1030000         je       0x142cced4e
0000000142cce96d  410fc2da01           cmpltps  xmm3, xmm10
0000000142cce972  0f50c3               movmskps eax, xmm3
0000000142cce975  410f28c0             movaps   xmm0, xmm8
0000000142cce979  83f80f               cmp      eax, 0xf
0000000142cce97c  7549                 jne      0x142cce9c7
0000000142cce97e  660f6f251a2e2b00     movdqa   xmm4, xmmword ptr [rip + 0x2b2e1a]
0000000142cce986  0f28dc               movaps   xmm3, xmm4
0000000142cce989  0f572590c33900       xorps    xmm4, xmmword ptr [rip + 0x39c390]
0000000142cce990  0f57df               xorps    xmm3, xmm7
0000000142cce993  0f59c3               mulps    xmm0, xmm3
0000000142cce996  0f28cb               movaps   xmm1, xmm3
0000000142cce999  0fc6cbc9             shufps   xmm1, xmm3, 0xc9
0000000142cce99d  0f59ce               mulps    xmm1, xmm6
0000000142cce9a0  0f5cc8               subps    xmm1, xmm0
0000000142cce9a3  410f28c3             movaps   xmm0, xmm11
0000000142cce9a7  0f59c3               mulps    xmm0, xmm3
0000000142cce9aa  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cce9ae  0f58c8               addps    xmm1, xmm0
0000000142cce9b1  410f28c0             movaps   xmm0, xmm8
0000000142cce9b5  0f28d1               movaps   xmm2, xmm1
0000000142cce9b8  0f59c1               mulps    xmm0, xmm1
0000000142cce9bb  0fc6d1c9             shufps   xmm2, xmm1, 0xc9
0000000142cce9bf  0f59d6               mulps    xmm2, xmm6
0000000142cce9c2  0f5cd0               subps    xmm2, xmm0
0000000142cce9c5  eb39                 jmp      0x142ccea00
0000000142cce9c7  0f282552c33900       movaps   xmm4, xmmword ptr [rip + 0x39c352]
0000000142cce9ce  0f28cf               movaps   xmm1, xmm7
0000000142cce9d1  0fc6cfc9             shufps   xmm1, xmm7, 0xc9
0000000142cce9d5  0f28df               movaps   xmm3, xmm7
0000000142cce9d8  0f59ce               mulps    xmm1, xmm6
0000000142cce9db  0f59c7               mulps    xmm0, xmm7
0000000142cce9de  0f5cc8               subps    xmm1, xmm0
0000000142cce9e1  410f28c3             movaps   xmm0, xmm11
0000000142cce9e5  0f59c7               mulps    xmm0, xmm7
0000000142cce9e8  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cce9ec  0f58c8               addps    xmm1, xmm0
0000000142cce9ef  0f28d1               movaps   xmm2, xmm1
0000000142cce9f2  0fc6d1c9             shufps   xmm2, xmm1, 0xc9
0000000142cce9f6  0f59d6               mulps    xmm2, xmm6
0000000142cce9f9  410f59c8             mulps    xmm1, xmm8
0000000142cce9fd  0f5cd1               subps    xmm2, xmm1
0000000142ccea00  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000142ccea04  0f58d2               addps    xmm2, xmm2
0000000142ccea07  0f58d3               addps    xmm2, xmm3
0000000142ccea0a  0f28da               movaps   xmm3, xmm2
0000000142ccea0d  0f59da               mulps    xmm3, xmm2
0000000142ccea10  0f28cb               movaps   xmm1, xmm3
0000000142ccea13  0fc6cb99             shufps   xmm1, xmm3, 0x99
0000000142ccea17  f30f58d9             addss    xmm3, xmm1
0000000142ccea1b  0f28c1               movaps   xmm0, xmm1
0000000142ccea1e  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142ccea22  f30f58d8             addss    xmm3, xmm0
0000000142ccea26  0f2f1deb1d4400       comiss   xmm3, dword ptr [rip + 0x441deb]
0000000142ccea2d  7617                 jbe      0x142ccea46
0000000142ccea2f  f30f100dadc02a00     movss    xmm1, dword ptr [rip + 0x2ac0ad]
0000000142ccea37  f30f51db             sqrtss   xmm3, xmm3
0000000142ccea3b  f30f5ecb             divss    xmm1, xmm3
0000000142ccea3f  0fc6c900             shufps   xmm1, xmm1, 0
0000000142ccea43  0f59d1               mulps    xmm2, xmm1
0000000142ccea46  410f28c9             movaps   xmm1, xmm9
0000000142ccea4a  410f59e2             mulps    xmm4, xmm10
0000000142ccea4e  b001                 mov      al, 1
0000000142ccea50  410fc6c9c9           shufps   xmm1, xmm9, 0xc9
0000000142ccea55  410f28c1             movaps   xmm0, xmm9
0000000142ccea59  410f59c0             mulps    xmm0, xmm8
0000000142ccea5d  0f59ce               mulps    xmm1, xmm6
0000000142ccea60  0f59e2               mulps    xmm4, xmm2
0000000142ccea63  0f115210             movups   xmmword ptr [rdx + 0x10], xmm2
0000000142ccea67  0f5cc8               subps    xmm1, xmm0
0000000142ccea6a  410f28c1             movaps   xmm0, xmm9
0000000142ccea6e  410f59c3             mulps    xmm0, xmm11
0000000142ccea72  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ccea76  0f58c8               addps    xmm1, xmm0
0000000142ccea79  0f28c1               movaps   xmm0, xmm1
0000000142ccea7c  0fc6c1c9             shufps   xmm0, xmm1, 0xc9
0000000142ccea80  0f59c6               mulps    xmm0, xmm6
0000000142ccea83  410f59c8             mulps    xmm1, xmm8
0000000142ccea87  0f5cc1               subps    xmm0, xmm1
0000000142ccea8a  0fc6c0c9             shufps   xmm0, xmm0, 0xc9
0000000142ccea8e  0f58c0               addps    xmm0, xmm0
0000000142ccea91  410f58c1             addps    xmm0, xmm9
0000000142ccea95  410f58c4             addps    xmm0, xmm12
0000000142ccea99  0f58c4               addps    xmm0, xmm4
0000000142ccea9c  0f1102               movups   xmmword ptr [rdx], xmm0
0000000142ccea9f  0f28055a5f2b00       movaps   xmm0, xmmword ptr [rip + 0x2b5f5a]
0000000142cceaa6  0f114220             movups   xmmword ptr [rdx + 0x20], xmm0
0000000142cceaaa  e9a1020000           jmp      0x142cced50
0000000142cceaaf  84c9                 test     cl, cl
0000000142cceab1  7405                 je       0x142cceab8
0000000142cceab3  0f28ec               movaps   xmm5, xmm4
0000000142cceab6  eb03                 jmp      0x142cceabb
0000000142cceab8  0f28e9               movaps   xmm5, xmm1
0000000142cceabb  410f104810           movups   xmm1, xmmword ptr [r8 + 0x10]
0000000142cceac0  f3440f10254f1d4400   movss    xmm12, dword ptr [rip + 0x441d4f]
0000000142cceac9  410f5cce             subps    xmm1, xmm14
0000000142cceacd  0f28c1               movaps   xmm0, xmm1
0000000142ccead0  0f28d1               movaps   xmm2, xmm1
0000000142ccead3  0fc6c1c9             shufps   xmm0, xmm1, 0xc9
0000000142ccead7  0f59c6               mulps    xmm0, xmm6
0000000142cceada  410f59d0             mulps    xmm2, xmm8
0000000142cceade  0f5cd0               subps    xmm2, xmm0
0000000142cceae1  0f28c1               movaps   xmm0, xmm1
0000000142cceae4  410f59c3             mulps    xmm0, xmm11
0000000142cceae8  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000142cceaec  0f58d0               addps    xmm2, xmm0
0000000142cceaef  0f28c2               movaps   xmm0, xmm2
0000000142cceaf2  0fc6c2c9             shufps   xmm0, xmm2, 0xc9
0000000142cceaf6  410f59d0             mulps    xmm2, xmm8
0000000142cceafa  0f59c6               mulps    xmm0, xmm6
0000000142cceafd  0f5cd0               subps    xmm2, xmm0
0000000142cceb00  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000142cceb04  0f58d2               addps    xmm2, xmm2
0000000142cceb07  0f58d1               addps    xmm2, xmm1
0000000142cceb0a  0f28e2               movaps   xmm4, xmm2
0000000142cceb0d  0f59e2               mulps    xmm4, xmm2
0000000142cceb10  0f28cc               movaps   xmm1, xmm4
0000000142cceb13  0fc6cc99             shufps   xmm1, xmm4, 0x99
0000000142cceb17  f30f58e1             addss    xmm4, xmm1
0000000142cceb1b  0f28c1               movaps   xmm0, xmm1
0000000142cceb1e  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cceb22  f30f58e0             addss    xmm4, xmm0
0000000142cceb26  410f2fe4             comiss   xmm4, xmm12
0000000142cceb2a  0f861e020000         jbe      0x142cced4e
0000000142cceb30  f30f1035acbf2a00     movss    xmm6, dword ptr [rip + 0x2abfac]
0000000142cceb38  66440f6f055f2c2b00   movdqa   xmm8, xmmword ptr [rip + 0x2b2c5f]
0000000142cceb41  440f28ce             movaps   xmm9, xmm6
0000000142cceb45  f30f51e4             sqrtss   xmm4, xmm4
0000000142cceb49  0f59ed               mulps    xmm5, xmm5
0000000142cceb4c  f3440f5ecc           divss    xmm9, xmm4
0000000142cceb51  0fc6e400             shufps   xmm4, xmm4, 0
0000000142cceb55  450fc6c900           shufps   xmm9, xmm9, 0
0000000142cceb5a  440f59ca             mulps    xmm9, xmm2
0000000142cceb5e  410f28d1             movaps   xmm2, xmm9
0000000142cceb62  0f59d7               mulps    xmm2, xmm7
0000000142cceb65  0f28ca               movaps   xmm1, xmm2
0000000142cceb68  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cceb6c  f30f58d1             addss    xmm2, xmm1
0000000142cceb70  0f28c1               movaps   xmm0, xmm1
0000000142cceb73  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cceb77  f30f58d0             addss    xmm2, xmm0
0000000142cceb7b  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cceb7f  410f57d0             xorps    xmm2, xmm8
0000000142cceb83  0f28da               movaps   xmm3, xmm2
0000000142cceb86  410f59d9             mulps    xmm3, xmm9
0000000142cceb8a  0f58df               addps    xmm3, xmm7
0000000142cceb8d  0f59db               mulps    xmm3, xmm3
0000000142cceb90  0f28cb               movaps   xmm1, xmm3
0000000142cceb93  0fc6cb99             shufps   xmm1, xmm3, 0x99
0000000142cceb97  f30f58d9             addss    xmm3, xmm1
0000000142cceb9b  0f28c1               movaps   xmm0, xmm1
0000000142cceb9e  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cceba2  f30f58d8             addss    xmm3, xmm0
0000000142cceba6  0f28c5               movaps   xmm0, xmm5
0000000142cceba9  0fc6db00             shufps   xmm3, xmm3, 0
0000000142ccebad  0fc2c301             cmpltps  xmm0, xmm3
0000000142ccebb1  0f50c0               movmskps eax, xmm0
0000000142ccebb4  83f80f               cmp      eax, 0xf
0000000142ccebb7  0f8491010000         je       0x142cced4e
0000000142ccebbd  0f5ceb               subps    xmm5, xmm3
0000000142ccebc0  0f51ed               sqrtps   xmm5, xmm5
0000000142ccebc3  84c9                 test     cl, cl
0000000142ccebc5  7405                 je       0x142ccebcc
0000000142ccebc7  0f58ea               addps    xmm5, xmm2
0000000142ccebca  eb06                 jmp      0x142ccebd2
0000000142ccebcc  0f5cd5               subps    xmm2, xmm5
0000000142ccebcf  0f28ea               movaps   xmm5, xmm2
0000000142ccebd2  0f28c5               movaps   xmm0, xmm5
0000000142ccebd5  410fc2c501           cmpltps  xmm0, xmm13
0000000142ccebda  0f50c0               movmskps eax, xmm0
0000000142ccebdd  83f80f               cmp      eax, 0xf
0000000142ccebe0  0f8468010000         je       0x142cced4e
0000000142ccebe6  450f105820           movups   xmm11, xmmword ptr [r8 + 0x20]
0000000142ccebeb  410f28c3             movaps   xmm0, xmm11
0000000142ccebef  0f59c4               mulps    xmm0, xmm4
0000000142ccebf2  0fc2c501             cmpltps  xmm0, xmm5
0000000142ccebf6  0f50c0               movmskps eax, xmm0
0000000142ccebf9  83f80f               cmp      eax, 0xf
0000000142ccebfc  0f844c010000         je       0x142cced4e
0000000142ccec02  0f28dd               movaps   xmm3, xmm5
0000000142ccec05  410f59d9             mulps    xmm3, xmm9
0000000142ccec09  0f58df               addps    xmm3, xmm7
0000000142ccec0c  0f28d3               movaps   xmm2, xmm3
0000000142ccec0f  0f59d3               mulps    xmm2, xmm3
0000000142ccec12  0f28ca               movaps   xmm1, xmm2
0000000142ccec15  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142ccec19  f30f58d1             addss    xmm2, xmm1
0000000142ccec1d  0f28c1               movaps   xmm0, xmm1
0000000142ccec20  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142ccec24  f30f58d0             addss    xmm2, xmm0
0000000142ccec28  410f2fd4             comiss   xmm2, xmm12
0000000142ccec2c  7621                 jbe      0x142ccec4f
0000000142ccec2e  f30f51d2             sqrtss   xmm2, xmm2
0000000142ccec32  f30f5ef2             divss    xmm6, xmm2
0000000142ccec36  0fc6f600             shufps   xmm6, xmm6, 0
0000000142ccec3a  0f59de               mulps    xmm3, xmm6
0000000142ccec3d  84c9                 test     cl, cl
0000000142ccec3f  7409                 je       0x142ccec4a
0000000142ccec41  410f28f0             movaps   xmm6, xmm8
0000000142ccec45  0f57f3               xorps    xmm6, xmm3
0000000142ccec48  eb0d                 jmp      0x142ccec57
0000000142ccec4a  0f28f3               movaps   xmm6, xmm3
0000000142ccec4d  eb08                 jmp      0x142ccec57
0000000142ccec4f  410f28f0             movaps   xmm6, xmm8
0000000142ccec53  410f57f1             xorps    xmm6, xmm9
0000000142ccec57  660f6f0591be2a00     movdqa   xmm0, xmmword ptr [rip + 0x2abe91]
0000000142ccec5f  660f6f0dc9236c00     movdqa   xmm1, xmmword ptr [rip + 0x6c23c9]
0000000142ccec67  0f54c4               andps    xmm0, xmm4
0000000142ccec6a  0fc2c801             cmpltps  xmm1, xmm0
0000000142ccec6e  660f6f057a762d00     movdqa   xmm0, xmmword ptr [rip + 0x2d767a]
0000000142ccec76  0f5ec4               divps    xmm0, xmm4
0000000142ccec79  0f54c1               andps    xmm0, xmm1
0000000142ccec7c  410f55cd             andnps   xmm1, xmm13
0000000142ccec80  0f56c1               orps     xmm0, xmm1
0000000142ccec83  0f28ce               movaps   xmm1, xmm6
0000000142ccec86  0f59c5               mulps    xmm0, xmm5
0000000142ccec89  0fc6cec9             shufps   xmm1, xmm6, 0xc9
0000000142ccec8d  410f5dc3             minps    xmm0, xmm11
0000000142ccec91  0f114220             movups   xmmword ptr [rdx + 0x20], xmm0
0000000142ccec95  410f105110           movups   xmm2, xmmword ptr [r9 + 0x10]
0000000142ccec9a  0f59ca               mulps    xmm1, xmm2
0000000142ccec9d  0f28da               movaps   xmm3, xmm2
0000000142cceca0  0fc6dac9             shufps   xmm3, xmm2, 0xc9
0000000142cceca4  0f28c3               movaps   xmm0, xmm3
0000000142cceca7  0f59c6               mulps    xmm0, xmm6
0000000142ccecaa  0f5cc8               subps    xmm1, xmm0
0000000142ccecad  0f28c2               movaps   xmm0, xmm2
0000000142ccecb0  0fc6c2ff             shufps   xmm0, xmm2, 0xff
0000000142ccecb4  0f59c6               mulps    xmm0, xmm6
0000000142ccecb7  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ccecbb  0f58c1               addps    xmm0, xmm1
0000000142ccecbe  0f28e8               movaps   xmm5, xmm0
0000000142ccecc1  0fc6e8c9             shufps   xmm5, xmm0, 0xc9
0000000142ccecc5  0f59ea               mulps    xmm5, xmm2
0000000142ccecc8  0f59c3               mulps    xmm0, xmm3
0000000142cceccb  0f5ce8               subps    xmm5, xmm0
0000000142ccecce  0fc6edc9             shufps   xmm5, xmm5, 0xc9
0000000142ccecd2  0f58ed               addps    xmm5, xmm5
0000000142ccecd5  0f58ee               addps    xmm5, xmm6
0000000142ccecd8  0f116a10             movups   xmmword ptr [rdx + 0x10], xmm5
0000000142ccecdc  84c9                 test     cl, cl
0000000142ccecde  7406                 je       0x142ccece6
0000000142ccece0  450f57c2             xorps    xmm8, xmm10
0000000142ccece4  eb08                 jmp      0x142ccecee
0000000142ccece6  440f28c5             movaps   xmm8, xmm5
0000000142ccecea  410f28ea             movaps   xmm5, xmm10
0000000142ccecee  410f105110           movups   xmm2, xmmword ptr [r9 + 0x10]
0000000142ccecf3  b001                 mov      al, 1
0000000142ccecf5  410f1023             movups   xmm4, xmmword ptr [r11]
0000000142ccecf9  0f28da               movaps   xmm3, xmm2
0000000142ccecfc  0fc6dac9             shufps   xmm3, xmm2, 0xc9
0000000142cced00  0f28cc               movaps   xmm1, xmm4
0000000142cced03  0fc6ccc9             shufps   xmm1, xmm4, 0xc9
0000000142cced07  0f28c3               movaps   xmm0, xmm3
0000000142cced0a  0f59ca               mulps    xmm1, xmm2
0000000142cced0d  0f59c4               mulps    xmm0, xmm4
0000000142cced10  410f59e8             mulps    xmm5, xmm8
0000000142cced14  0f5cc8               subps    xmm1, xmm0
0000000142cced17  0f28c2               movaps   xmm0, xmm2
0000000142cced1a  0fc6c2ff             shufps   xmm0, xmm2, 0xff
0000000142cced1e  0f59c4               mulps    xmm0, xmm4
0000000142cced21  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cced25  0f58c1               addps    xmm0, xmm1
0000000142cced28  0f28c8               movaps   xmm1, xmm0
0000000142cced2b  0fc6c8c9             shufps   xmm1, xmm0, 0xc9
0000000142cced2f  0f59ca               mulps    xmm1, xmm2
0000000142cced32  0f59c3               mulps    xmm0, xmm3
0000000142cced35  0f5cc8               subps    xmm1, xmm0
0000000142cced38  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cced3c  0f58c9               addps    xmm1, xmm1
0000000142cced3f  0f58cc               addps    xmm1, xmm4
0000000142cced42  410f5809             addps    xmm1, xmmword ptr [r9]
0000000142cced46  0f58cd               addps    xmm1, xmm5
0000000142cced49  0f110a               movups   xmmword ptr [rdx], xmm1
0000000142cced4c  eb02                 jmp      0x142cced50
0000000142cced4e  32c0                 xor      al, al
0000000142cced50  0f287c2470           movaps   xmm7, xmmword ptr [rsp + 0x70]
0000000142cced55  4c8d9c2498000000     lea      r11, [rsp + 0x98]
0000000142cced5d  410f2873e8           movaps   xmm6, xmmword ptr [r11 - 0x18]
0000000142cced62  450f2843c8           movaps   xmm8, xmmword ptr [r11 - 0x38]
0000000142cced67  450f284bb8           movaps   xmm9, xmmword ptr [r11 - 0x48]
0000000142cced6c  450f2853a8           movaps   xmm10, xmmword ptr [r11 - 0x58]
0000000142cced71  450f285b98           movaps   xmm11, xmmword ptr [r11 - 0x68]
0000000142cced76  450f286388           movaps   xmm12, xmmword ptr [r11 - 0x78]
0000000142cced7b  440f286c2410         movaps   xmm13, xmmword ptr [rsp + 0x10]
0000000142cced81  440f283424           movaps   xmm14, xmmword ptr [rsp]
0000000142cced86  498be3               mov      rsp, r11
0000000142cced89  c3                   ret      
