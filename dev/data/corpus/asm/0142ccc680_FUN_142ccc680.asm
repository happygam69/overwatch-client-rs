; 0x142ccc680..0x142ccc829 linear .pdata disassembly
0000000142ccc680  4883ec48             sub      rsp, 0x48
0000000142ccc684  410f1009             movups   xmm1, xmmword ptr [r9]
0000000142ccc688  410f5c08             subps    xmm1, xmmword ptr [r8]
0000000142ccc68c  0f29742430           movaps   xmmword ptr [rsp + 0x30], xmm6
0000000142ccc691  410f107010           movups   xmm6, xmmword ptr [r8 + 0x10]
0000000142ccc696  0f297c2420           movaps   xmmword ptr [rsp + 0x20], xmm7
0000000142ccc69b  0f28fe               movaps   xmm7, xmm6
0000000142ccc69e  440f29442410         movaps   xmmword ptr [rsp + 0x10], xmm8
0000000142ccc6a4  f3440f104110         movss    xmm8, dword ptr [rcx + 0x10]
0000000142ccc6aa  0f28c1               movaps   xmm0, xmm1
0000000142ccc6ad  0fc6c1c9             shufps   xmm0, xmm1, 0xc9
0000000142ccc6b1  0f59c6               mulps    xmm0, xmm6
0000000142ccc6b4  0fc6fec9             shufps   xmm7, xmm6, 0xc9
0000000142ccc6b8  440f290c24           movaps   xmmword ptr [rsp], xmm9
0000000142ccc6bd  0f28df               movaps   xmm3, xmm7
0000000142ccc6c0  0f59d9               mulps    xmm3, xmm1
0000000142ccc6c3  440f28ce             movaps   xmm9, xmm6
0000000142ccc6c7  440fc6ceff           shufps   xmm9, xmm6, 0xff
0000000142ccc6cc  450fc6c000           shufps   xmm8, xmm8, 0
0000000142ccc6d1  0f5cd8               subps    xmm3, xmm0
0000000142ccc6d4  410f28c1             movaps   xmm0, xmm9
0000000142ccc6d8  0f59c1               mulps    xmm0, xmm1
0000000142ccc6db  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142ccc6df  0f58d8               addps    xmm3, xmm0
0000000142ccc6e2  0f28c3               movaps   xmm0, xmm3
0000000142ccc6e5  0fc6c3c9             shufps   xmm0, xmm3, 0xc9
0000000142ccc6e9  0f59c6               mulps    xmm0, xmm6
0000000142ccc6ec  0f59df               mulps    xmm3, xmm7
0000000142ccc6ef  0f5cd8               subps    xmm3, xmm0
0000000142ccc6f2  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142ccc6f6  0f58db               addps    xmm3, xmm3
0000000142ccc6f9  0f58d9               addps    xmm3, xmm1
0000000142ccc6fc  0f5c19               subps    xmm3, xmmword ptr [rcx]
0000000142ccc6ff  0f28eb               movaps   xmm5, xmm3
0000000142ccc702  0f59eb               mulps    xmm5, xmm3
0000000142ccc705  0f28cd               movaps   xmm1, xmm5
0000000142ccc708  0fc6cd99             shufps   xmm1, xmm5, 0x99
0000000142ccc70c  f30f58e9             addss    xmm5, xmm1
0000000142ccc710  0f28c1               movaps   xmm0, xmm1
0000000142ccc713  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142ccc717  f30f58e8             addss    xmm5, xmm0
0000000142ccc71b  0f28058e069200       movaps   xmm0, xmmword ptr [rip + 0x92068e]
0000000142ccc722  0fc6ed00             shufps   xmm5, xmm5, 0
0000000142ccc726  0fc2c501             cmpltps  xmm0, xmm5
0000000142ccc72a  0f50c0               movmskps eax, xmm0
0000000142ccc72d  83f80f               cmp      eax, 0xf
0000000142ccc730  7527                 jne      0x142ccc759
0000000142ccc732  0f282537069200       movaps   xmm4, xmmword ptr [rip + 0x920637]
0000000142ccc739  0f52d5               rsqrtps  xmm2, xmm5
0000000142ccc73c  0f28c4               movaps   xmm0, xmm4
0000000142ccc73f  0f59c5               mulps    xmm0, xmm5
0000000142ccc742  0f28ca               movaps   xmm1, xmm2
0000000142ccc745  0f59ca               mulps    xmm1, xmm2
0000000142ccc748  0f59c8               mulps    xmm1, xmm0
0000000142ccc74b  0f5ce1               subps    xmm4, xmm1
0000000142ccc74e  0f59e2               mulps    xmm4, xmm2
0000000142ccc751  0f58e2               addps    xmm4, xmm2
0000000142ccc754  0f59e3               mulps    xmm4, xmm3
0000000142ccc757  eb07                 jmp      0x142ccc760
0000000142ccc759  0f282540019200       movaps   xmm4, xmmword ptr [rip + 0x920140]
0000000142ccc760  0f28d4               movaps   xmm2, xmm4
0000000142ccc763  410f59d0             mulps    xmm2, xmm8
0000000142ccc767  450f59c0             mulps    xmm8, xmm8
0000000142ccc76b  0f5811               addps    xmm2, xmmword ptr [rcx]
0000000142ccc76e  410fc2e802           cmpleps  xmm5, xmm8
0000000142ccc773  440f28442410         movaps   xmm8, xmmword ptr [rsp + 0x10]
0000000142ccc779  0f50c5               movmskps eax, xmm5
0000000142ccc77c  0f28ca               movaps   xmm1, xmm2
0000000142ccc77f  0f28c2               movaps   xmm0, xmm2
0000000142ccc782  0f59c7               mulps    xmm0, xmm7
0000000142ccc785  83f80f               cmp      eax, 0xf
0000000142ccc788  0fc6cac9             shufps   xmm1, xmm2, 0xc9
0000000142ccc78c  0f59ce               mulps    xmm1, xmm6
0000000142ccc78f  0f94c0               sete     al
0000000142ccc792  0f5cc8               subps    xmm1, xmm0
0000000142ccc795  0f28c2               movaps   xmm0, xmm2
0000000142ccc798  410f59c1             mulps    xmm0, xmm9
0000000142ccc79c  440f280c24           movaps   xmm9, xmmword ptr [rsp]
0000000142ccc7a1  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ccc7a5  0f58c8               addps    xmm1, xmm0
0000000142ccc7a8  0f28c1               movaps   xmm0, xmm1
0000000142ccc7ab  0fc6c1c9             shufps   xmm0, xmm1, 0xc9
0000000142ccc7af  0f59cf               mulps    xmm1, xmm7
0000000142ccc7b2  0f287c2420           movaps   xmm7, xmmword ptr [rsp + 0x20]
0000000142ccc7b7  0f59c6               mulps    xmm0, xmm6
0000000142ccc7ba  0f28742430           movaps   xmm6, xmmword ptr [rsp + 0x30]
0000000142ccc7bf  0f5cc1               subps    xmm0, xmm1
0000000142ccc7c2  0f28cc               movaps   xmm1, xmm4
0000000142ccc7c5  0fc6ccc9             shufps   xmm1, xmm4, 0xc9
0000000142ccc7c9  0fc6c0c9             shufps   xmm0, xmm0, 0xc9
0000000142ccc7cd  0f58c0               addps    xmm0, xmm0
0000000142ccc7d0  0f58c2               addps    xmm0, xmm2
0000000142ccc7d3  410f5800             addps    xmm0, xmmword ptr [r8]
0000000142ccc7d7  0f1102               movups   xmmword ptr [rdx], xmm0
0000000142ccc7da  410f105010           movups   xmm2, xmmword ptr [r8 + 0x10]
0000000142ccc7df  0f59ca               mulps    xmm1, xmm2
0000000142ccc7e2  0f28da               movaps   xmm3, xmm2
0000000142ccc7e5  884220               mov      byte ptr [rdx + 0x20], al
0000000142ccc7e8  0fc6dac9             shufps   xmm3, xmm2, 0xc9
0000000142ccc7ec  0f28c3               movaps   xmm0, xmm3
0000000142ccc7ef  0f59c4               mulps    xmm0, xmm4
0000000142ccc7f2  0f5cc8               subps    xmm1, xmm0
0000000142ccc7f5  0f28c2               movaps   xmm0, xmm2
0000000142ccc7f8  0fc6c2ff             shufps   xmm0, xmm2, 0xff
0000000142ccc7fc  0f59c4               mulps    xmm0, xmm4
0000000142ccc7ff  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ccc803  0f58c1               addps    xmm0, xmm1
0000000142ccc806  0f28c8               movaps   xmm1, xmm0
0000000142ccc809  0fc6c8c9             shufps   xmm1, xmm0, 0xc9
0000000142ccc80d  0f59ca               mulps    xmm1, xmm2
0000000142ccc810  0f59c3               mulps    xmm0, xmm3
0000000142ccc813  0f5cc8               subps    xmm1, xmm0
0000000142ccc816  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ccc81a  0f58c9               addps    xmm1, xmm1
0000000142ccc81d  0f58cc               addps    xmm1, xmm4
0000000142ccc820  0f114a10             movups   xmmword ptr [rdx + 0x10], xmm1
0000000142ccc824  4883c448             add      rsp, 0x48
0000000142ccc828  c3                   ret      
