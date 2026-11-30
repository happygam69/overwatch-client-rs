; 0x142cc6590..0x142cc6731 linear .pdata disassembly
0000000142cc6590  4883ec58             sub      rsp, 0x58
0000000142cc6594  410f1020             movups   xmm4, xmmword ptr [r8]
0000000142cc6598  410f1029             movups   xmm5, xmmword ptr [r9]
0000000142cc659c  0f29742440           movaps   xmmword ptr [rsp + 0x40], xmm6
0000000142cc65a1  0f28dd               movaps   xmm3, xmm5
0000000142cc65a4  0f297c2430           movaps   xmmword ptr [rsp + 0x30], xmm7
0000000142cc65a9  0f5cdc               subps    xmm3, xmm4
0000000142cc65ac  410f107810           movups   xmm7, xmmword ptr [r8 + 0x10]
0000000142cc65b1  0f28f7               movaps   xmm6, xmm7
0000000142cc65b4  440f29442420         movaps   xmmword ptr [rsp + 0x20], xmm8
0000000142cc65ba  0f5cf4               subps    xmm6, xmm4
0000000142cc65bd  440f294c2410         movaps   xmmword ptr [rsp + 0x10], xmm9
0000000142cc65c3  440f291424           movaps   xmmword ptr [rsp], xmm10
0000000142cc65c8  0f59de               mulps    xmm3, xmm6
0000000142cc65cb  0f28cb               movaps   xmm1, xmm3
0000000142cc65ce  0fc6cb99             shufps   xmm1, xmm3, 0x99
0000000142cc65d2  f30f58d9             addss    xmm3, xmm1
0000000142cc65d6  0f28c1               movaps   xmm0, xmm1
0000000142cc65d9  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc65dd  f30f58d8             addss    xmm3, xmm0
0000000142cc65e1  0fc6db00             shufps   xmm3, xmm3, 0
0000000142cc65e5  0f28c3               movaps   xmm0, xmm3
0000000142cc65e8  0fc20510e42b0002     cmpleps  xmm0, xmmword ptr [rip + 0x2be410]
0000000142cc65f0  0f50c0               movmskps eax, xmm0
0000000142cc65f3  83f80f               cmp      eax, 0xf
0000000142cc65f6  743d                 je       0x142cc6635
0000000142cc65f8  0f28d6               movaps   xmm2, xmm6
0000000142cc65fb  0f59d6               mulps    xmm2, xmm6
0000000142cc65fe  0f28ca               movaps   xmm1, xmm2
0000000142cc6601  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cc6605  f30f58d1             addss    xmm2, xmm1
0000000142cc6609  0f28c1               movaps   xmm0, xmm1
0000000142cc660c  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc6610  f30f58d0             addss    xmm2, xmm0
0000000142cc6614  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cc6618  0f28c2               movaps   xmm0, xmm2
0000000142cc661b  0fc2c302             cmpleps  xmm0, xmm3
0000000142cc661f  0f50c0               movmskps eax, xmm0
0000000142cc6622  83f80f               cmp      eax, 0xf
0000000142cc6625  7505                 jne      0x142cc662c
0000000142cc6627  0f28e7               movaps   xmm4, xmm7
0000000142cc662a  eb09                 jmp      0x142cc6635
0000000142cc662c  0f5eda               divps    xmm3, xmm2
0000000142cc662f  0f59de               mulps    xmm3, xmm6
0000000142cc6632  0f58e3               addps    xmm4, xmm3
0000000142cc6635  f3410f105820         movss    xmm3, dword ptr [r8 + 0x20]
0000000142cc663b  0f28fd               movaps   xmm7, xmm5
0000000142cc663e  f3410f107110         movss    xmm6, dword ptr [r9 + 0x10]
0000000142cc6644  0f5cfc               subps    xmm7, xmm4
0000000142cc6647  f3450f104910         movss    xmm9, dword ptr [r9 + 0x10]
0000000142cc664d  f30f58f3             addss    xmm6, xmm3
0000000142cc6651  440f28c3             movaps   xmm8, xmm3
0000000142cc6655  450fc6c900           shufps   xmm9, xmm9, 0
0000000142cc665a  450fc6c000           shufps   xmm8, xmm8, 0
0000000142cc665f  0f28d7               movaps   xmm2, xmm7
0000000142cc6662  0f59d7               mulps    xmm2, xmm7
0000000142cc6665  0fc6f600             shufps   xmm6, xmm6, 0
0000000142cc6669  0f28ca               movaps   xmm1, xmm2
0000000142cc666c  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cc6670  f30f58d1             addss    xmm2, xmm1
0000000142cc6674  0f28c1               movaps   xmm0, xmm1
0000000142cc6677  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc667b  f30f58d0             addss    xmm2, xmm0
0000000142cc667f  440f28d2             movaps   xmm10, xmm2
0000000142cc6683  440fc6d200           shufps   xmm10, xmm2, 0
0000000142cc6688  440f2f1588a14400     comiss   xmm10, dword ptr [rip + 0x44a188]
0000000142cc6690  7672                 jbe      0x142cc6704
0000000142cc6692  f30f100d4a442b00     movss    xmm1, dword ptr [rip + 0x2b444a]
0000000142cc669a  0f28c6               movaps   xmm0, xmm6
0000000142cc669d  f30f51d2             sqrtss   xmm2, xmm2
0000000142cc66a1  0f59c6               mulps    xmm0, xmm6
0000000142cc66a4  f30f5eca             divss    xmm1, xmm2
0000000142cc66a8  410fc2c201           cmpltps  xmm0, xmm10
0000000142cc66ad  0f50c0               movmskps eax, xmm0
0000000142cc66b0  0fc6c900             shufps   xmm1, xmm1, 0
0000000142cc66b4  0f59cf               mulps    xmm1, xmm7
0000000142cc66b7  83f80f               cmp      eax, 0xf
0000000142cc66ba  7523                 jne      0x142cc66df
0000000142cc66bc  0f28c1               movaps   xmm0, xmm1
0000000142cc66bf  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cc66c3  410f59c0             mulps    xmm0, xmm8
0000000142cc66c7  0f5cd6               subps    xmm2, xmm6
0000000142cc66ca  410f59c9             mulps    xmm1, xmm9
0000000142cc66ce  0f58c4               addps    xmm0, xmm4
0000000142cc66d1  0f5ce9               subps    xmm5, xmm1
0000000142cc66d4  0f1101               movups   xmmword ptr [rcx], xmm0
0000000142cc66d7  0f28c2               movaps   xmm0, xmm2
0000000142cc66da  0f112a               movups   xmmword ptr [rdx], xmm5
0000000142cc66dd  eb32                 jmp      0x142cc6711
0000000142cc66df  f3410f5c5910         subss    xmm3, dword ptr [r9 + 0x10]
0000000142cc66e5  0f58ec               addps    xmm5, xmm4
0000000142cc66e8  0f28c3               movaps   xmm0, xmm3
0000000142cc66eb  0fc6c000             shufps   xmm0, xmm0, 0
0000000142cc66ef  0f59c1               mulps    xmm0, xmm1
0000000142cc66f2  0f58c5               addps    xmm0, xmm5
0000000142cc66f5  0f5905a4659200       mulps    xmm0, xmmword ptr [rip + 0x9265a4]
0000000142cc66fc  0f1101               movups   xmmword ptr [rcx], xmm0
0000000142cc66ff  0f1102               movups   xmmword ptr [rdx], xmm0
0000000142cc6702  eb06                 jmp      0x142cc670a
0000000142cc6704  0f1121               movups   xmmword ptr [rcx], xmm4
0000000142cc6707  0f1122               movups   xmmword ptr [rdx], xmm4
0000000142cc670a  0f2805efe22b00       movaps   xmm0, xmmword ptr [rip + 0x2be2ef]
0000000142cc6711  0f28742440           movaps   xmm6, xmmword ptr [rsp + 0x40]
0000000142cc6716  0f287c2430           movaps   xmm7, xmmword ptr [rsp + 0x30]
0000000142cc671b  440f28442420         movaps   xmm8, xmmword ptr [rsp + 0x20]
0000000142cc6721  440f284c2410         movaps   xmm9, xmmword ptr [rsp + 0x10]
0000000142cc6727  440f281424           movaps   xmm10, xmmword ptr [rsp]
0000000142cc672c  4883c458             add      rsp, 0x58
0000000142cc6730  c3                   ret      
