; 0x141c65f60..0x141c6617c linear .pdata disassembly
0000000141c65f60  4883ec38             sub      rsp, 0x38
0000000141c65f64  0f106220             movups   xmm4, xmmword ptr [rdx + 0x20]
0000000141c65f68  f30f1005744b3101     movss    xmm0, dword ptr [rip + 0x1314b74]
0000000141c65f70  0f101a               movups   xmm3, xmmword ptr [rdx]
0000000141c65f73  0f29742420           movaps   xmmword ptr [rsp + 0x20], xmm6
0000000141c65f78  0f297c2410           movaps   xmmword ptr [rsp + 0x10], xmm7
0000000141c65f7d  0f28fc               movaps   xmm7, xmm4
0000000141c65f80  440f290424           movaps   xmmword ptr [rsp], xmm8
0000000141c65f85  440f104210           movups   xmm8, xmmword ptr [rdx + 0x10]
0000000141c65f8a  410f28f0             movaps   xmm6, xmm8
0000000141c65f8e  0fc6fcaa             shufps   xmm7, xmm4, 0xaa
0000000141c65f92  410fc6f055           shufps   xmm6, xmm8, 0x55
0000000141c65f97  0f28ee               movaps   xmm5, xmm6
0000000141c65f9a  f30f58eb             addss    xmm5, xmm3
0000000141c65f9e  f30f58ef             addss    xmm5, xmm7
0000000141c65fa2  f30f58e8             addss    xmm5, xmm0
0000000141c65fa6  0f2fe8               comiss   xmm5, xmm0
0000000141c65fa9  723b                 jb       0x141c65fe6
0000000141c65fab  0f28c4               movaps   xmm0, xmm4
0000000141c65fae  f30f11690c           movss    dword ptr [rcx + 0xc], xmm5
0000000141c65fb3  0fc6c455             shufps   xmm0, xmm4, 0x55
0000000141c65fb7  410f28d0             movaps   xmm2, xmm8
0000000141c65fbb  410fc6d0aa           shufps   xmm2, xmm8, 0xaa
0000000141c65fc0  f30f5cd0             subss    xmm2, xmm0
0000000141c65fc4  0f28c3               movaps   xmm0, xmm3
0000000141c65fc7  0fc6c3aa             shufps   xmm0, xmm3, 0xaa
0000000141c65fcb  0fc6db55             shufps   xmm3, xmm3, 0x55
0000000141c65fcf  f30f5ce0             subss    xmm4, xmm0
0000000141c65fd3  f3410f5cd8           subss    xmm3, xmm8
0000000141c65fd8  f30f1111             movss    dword ptr [rcx], xmm2
0000000141c65fdc  f30f115908           movss    dword ptr [rcx + 8], xmm3
0000000141c65fe1  e900010000           jmp      0x141c660e6
0000000141c65fe6  0f2fde               comiss   xmm3, xmm6
0000000141c65fe9  7657                 jbe      0x141c66042
0000000141c65feb  0f2fdf               comiss   xmm3, xmm7
0000000141c65fee  7652                 jbe      0x141c66042
0000000141c65ff0  0f28d3               movaps   xmm2, xmm3
0000000141c65ff3  410f28c8             movaps   xmm1, xmm8
0000000141c65ff7  f30f5cd6             subss    xmm2, xmm6
0000000141c65ffb  410f28e8             movaps   xmm5, xmm8
0000000141c65fff  410fc6e8aa           shufps   xmm5, xmm8, 0xaa
0000000141c66004  f30f5cd7             subss    xmm2, xmm7
0000000141c66008  f30f58d0             addss    xmm2, xmm0
0000000141c6600c  0f28c3               movaps   xmm0, xmm3
0000000141c6600f  0fc6c355             shufps   xmm0, xmm3, 0x55
0000000141c66013  f30f58c8             addss    xmm1, xmm0
0000000141c66017  0fc6dbaa             shufps   xmm3, xmm3, 0xaa
0000000141c6601b  f30f58dc             addss    xmm3, xmm4
0000000141c6601f  0fc6e455             shufps   xmm4, xmm4, 0x55
0000000141c66023  f30f5cec             subss    xmm5, xmm4
0000000141c66027  f30f1111             movss    dword ptr [rcx], xmm2
0000000141c6602b  f30f114904           movss    dword ptr [rcx + 4], xmm1
0000000141c66030  0f28e1               movaps   xmm4, xmm1
0000000141c66033  f30f115908           movss    dword ptr [rcx + 8], xmm3
0000000141c66038  f30f11690c           movss    dword ptr [rcx + 0xc], xmm5
0000000141c6603d  e9a9000000           jmp      0x141c660eb
0000000141c66042  0f2ff7               comiss   xmm6, xmm7
0000000141c66045  7657                 jbe      0x141c6609e
0000000141c66047  f30f5cf7             subss    xmm6, xmm7
0000000141c6604b  0f28cc               movaps   xmm1, xmm4
0000000141c6604e  0fc6cc55             shufps   xmm1, xmm4, 0x55
0000000141c66052  f30f5cf3             subss    xmm6, xmm3
0000000141c66056  f30f58f0             addss    xmm6, xmm0
0000000141c6605a  410f28c0             movaps   xmm0, xmm8
0000000141c6605e  410fc6c0aa           shufps   xmm0, xmm8, 0xaa
0000000141c66063  f30f58c8             addss    xmm1, xmm0
0000000141c66067  0f28c3               movaps   xmm0, xmm3
0000000141c6606a  0fc6c355             shufps   xmm0, xmm3, 0x55
0000000141c6606e  0fc6dbaa             shufps   xmm3, xmm3, 0xaa
0000000141c66072  f3440f58c0           addss    xmm8, xmm0
0000000141c66077  f30f5ce3             subss    xmm4, xmm3
0000000141c6607b  f30f117104           movss    dword ptr [rcx + 4], xmm6
0000000141c66080  f30f114908           movss    dword ptr [rcx + 8], xmm1
0000000141c66085  0f28d9               movaps   xmm3, xmm1
0000000141c66088  f3440f1101           movss    dword ptr [rcx], xmm8
0000000141c6608d  410f28d0             movaps   xmm2, xmm8
0000000141c66091  f30f11610c           movss    dword ptr [rcx + 0xc], xmm4
0000000141c66096  0f28ec               movaps   xmm5, xmm4
0000000141c66099  0f28e6               movaps   xmm4, xmm6
0000000141c6609c  eb4d                 jmp      0x141c660eb
0000000141c6609e  f30f5cfb             subss    xmm7, xmm3
0000000141c660a2  0f28cb               movaps   xmm1, xmm3
0000000141c660a5  0fc6cbaa             shufps   xmm1, xmm3, 0xaa
0000000141c660a9  f30f58cc             addss    xmm1, xmm4
0000000141c660ad  0fc6db55             shufps   xmm3, xmm3, 0x55
0000000141c660b1  f3410f5cd8           subss    xmm3, xmm8
0000000141c660b6  0fc6e455             shufps   xmm4, xmm4, 0x55
0000000141c660ba  f30f5cfe             subss    xmm7, xmm6
0000000141c660be  f30f1109             movss    dword ptr [rcx], xmm1
0000000141c660c2  0f28d1               movaps   xmm2, xmm1
0000000141c660c5  f30f11590c           movss    dword ptr [rcx + 0xc], xmm3
0000000141c660ca  0f28eb               movaps   xmm5, xmm3
0000000141c660cd  f30f58f8             addss    xmm7, xmm0
0000000141c660d1  410f28c0             movaps   xmm0, xmm8
0000000141c660d5  410fc6c0aa           shufps   xmm0, xmm8, 0xaa
0000000141c660da  f30f58e0             addss    xmm4, xmm0
0000000141c660de  f30f117908           movss    dword ptr [rcx + 8], xmm7
0000000141c660e3  0f28df               movaps   xmm3, xmm7
0000000141c660e6  f30f116104           movss    dword ptr [rcx + 4], xmm4
0000000141c660eb  f30f59e4             mulss    xmm4, xmm4
0000000141c660ef  488bc1               mov      rax, rcx
0000000141c660f2  f30f59d2             mulss    xmm2, xmm2
0000000141c660f6  f30f59db             mulss    xmm3, xmm3
0000000141c660fa  f30f59ed             mulss    xmm5, xmm5
0000000141c660fe  f30f58e2             addss    xmm4, xmm2
0000000141c66102  f30f58dd             addss    xmm3, xmm5
0000000141c66106  f30f58e3             addss    xmm4, xmm3
0000000141c6610a  0f2f25bf493101       comiss   xmm4, dword ptr [rip + 0x13149bf]
0000000141c66111  724b                 jb       0x141c6615e
0000000141c66113  0f1019               movups   xmm3, xmmword ptr [rcx]
0000000141c66116  0f28cb               movaps   xmm1, xmm3
0000000141c66119  0f59cb               mulps    xmm1, xmm3
0000000141c6611c  f20f7cc9             haddps   xmm1, xmm1
0000000141c66120  f20f7cc9             haddps   xmm1, xmm1
0000000141c66124  0f52d1               rsqrtps  xmm2, xmm1
0000000141c66127  0f28c2               movaps   xmm0, xmm2
0000000141c6612a  0f59c2               mulps    xmm0, xmm2
0000000141c6612d  0f59153c726201       mulps    xmm2, xmmword ptr [rip + 0x162723c]
0000000141c66134  0f59c1               mulps    xmm0, xmm1
0000000141c66137  0f280d22726201       movaps   xmm1, xmmword ptr [rip + 0x1627222]
0000000141c6613e  0f5cc8               subps    xmm1, xmm0
0000000141c66141  0f59ca               mulps    xmm1, xmm2
0000000141c66144  0f59cb               mulps    xmm1, xmm3
0000000141c66147  0f1109               movups   xmmword ptr [rcx], xmm1
0000000141c6614a  0f28742420           movaps   xmm6, xmmword ptr [rsp + 0x20]
0000000141c6614f  0f287c2410           movaps   xmm7, xmmword ptr [rsp + 0x10]
0000000141c66154  440f280424           movaps   xmm8, xmmword ptr [rsp]
0000000141c66159  4883c438             add      rsp, 0x38
0000000141c6615d  c3                   ret      
0000000141c6615e  0f2805fb6b6201       movaps   xmm0, xmmword ptr [rip + 0x1626bfb]
0000000141c66165  0f28742420           movaps   xmm6, xmmword ptr [rsp + 0x20]
0000000141c6616a  0f287c2410           movaps   xmm7, xmmword ptr [rsp + 0x10]
0000000141c6616f  440f280424           movaps   xmm8, xmmword ptr [rsp]
0000000141c66174  0f1101               movups   xmmword ptr [rcx], xmm0
0000000141c66177  4883c438             add      rsp, 0x38
0000000141c6617b  c3                   ret      
