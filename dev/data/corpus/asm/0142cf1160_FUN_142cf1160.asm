; 0x142cf1160..0x142cf2009 linear .pdata disassembly
0000000142cf1160  488bc4               mov      rax, rsp
0000000142cf1163  48895818             mov      qword ptr [rax + 0x18], rbx
0000000142cf1167  55                   push     rbp
0000000142cf1168  56                   push     rsi
0000000142cf1169  57                   push     rdi
0000000142cf116a  4154                 push     r12
0000000142cf116c  4155                 push     r13
0000000142cf116e  4156                 push     r14
0000000142cf1170  4157                 push     r15
0000000142cf1172  488da848f9ffff       lea      rbp, [rax - 0x6b8]
0000000142cf1179  4881ec80070000       sub      rsp, 0x780
0000000142cf1180  0f2970b8             movaps   xmmword ptr [rax - 0x48], xmm6
0000000142cf1184  0f2978a8             movaps   xmmword ptr [rax - 0x58], xmm7
0000000142cf1188  440f294098           movaps   xmmword ptr [rax - 0x68], xmm8
0000000142cf118d  440f294888           movaps   xmmword ptr [rax - 0x78], xmm9
0000000142cf1192  440f299078ffffff     movaps   xmmword ptr [rax - 0x88], xmm10
0000000142cf119a  488b059f4ddd00       mov      rax, qword ptr [rip + 0xdd4d9f]
0000000142cf11a1  4833c4               xor      rax, rsp
0000000142cf11a4  488985f0050000       mov      qword ptr [rbp + 0x5f0], rax
0000000142cf11ab  48637a18             movsxd   rdi, dword ptr [rdx + 0x18]
0000000142cf11af  488d354a982800       lea      rsi, [rip + 0x28984a]
0000000142cf11b6  41be10000000         mov      r14d, 0x10
0000000142cf11bc  48894c2460           mov      qword ptr [rsp + 0x60], rcx
0000000142cf11c1  453bc6               cmp      r8d, r14d
0000000142cf11c4  4889742420           mov      qword ptr [rsp + 0x20], rsi
0000000142cf11c9  418bc0               mov      eax, r8d
0000000142cf11cc  440f28d3             movaps   xmm10, xmm3
0000000142cf11d0  410f4fc6             cmovg    eax, r14d
0000000142cf11d4  488bda               mov      rbx, rdx
0000000142cf11d7  4533c9               xor      r9d, r9d
0000000142cf11da  89442458             mov      dword ptr [rsp + 0x58], eax
0000000142cf11de  4c8bf9               mov      r15, rcx
0000000142cf11e1  4c8bc6               mov      r8, rsi
0000000142cf11e4  83f803               cmp      eax, 3
0000000142cf11e7  0f8f07040000         jg       0x142cf15f4
0000000142cf11ed  8d0c7f               lea      ecx, [rdi + rdi*2]
0000000142cf11f0  418bd6               mov      edx, r14d
0000000142cf11f3  c1e104               shl      ecx, 4
0000000142cf11f6  e8e5ccfbff           call     0x142cadee0
0000000142cf11fb  498907               mov      qword ptr [r15], rax
0000000142cf11fe  4533c9               xor      r9d, r9d
0000000142cf1201  8b4b18               mov      ecx, dword ptr [rbx + 0x18]
0000000142cf1204  4c8bc6               mov      r8, rsi
0000000142cf1207  418bd6               mov      edx, r14d
0000000142cf120a  4889742420           mov      qword ptr [rsp + 0x20], rsi
0000000142cf120f  8d0c8d04000000       lea      ecx, [rcx*4 + 4]
0000000142cf1216  e8c5ccfbff           call     0x142cadee0
0000000142cf121b  4533ed               xor      r13d, r13d
0000000142cf121e  49894708             mov      qword ptr [r15 + 8], rax
0000000142cf1222  450f57c9             xorps    xmm9, xmm9
0000000142cf1226  450f2ed1             ucomiss  xmm10, xmm9
0000000142cf122a  448928               mov      dword ptr [rax], r13d
0000000142cf122d  8b4318               mov      eax, dword ptr [rbx + 0x18]
0000000142cf1230  0f858d000000         jne      0x142cf12c3
0000000142cf1236  85c0                 test     eax, eax
0000000142cf1238  0f8ead030000         jle      0x142cf15eb
0000000142cf123e  458bd5               mov      r10d, r13d
0000000142cf1241  458bc5               mov      r8d, r13d
0000000142cf1244  458bcd               mov      r9d, r13d
0000000142cf1247  41bb03000000         mov      r11d, 3
0000000142cf124d  0f1f00               nop      dword ptr [rax]
0000000142cf1250  488b4b10             mov      rcx, qword ptr [rbx + 0x10]
0000000142cf1254  4d8d4918             lea      r9, [r9 + 0x18]
0000000142cf1258  488b13               mov      rdx, qword ptr [rbx]
0000000142cf125b  4d8d4030             lea      r8, [r8 + 0x30]
0000000142cf125f  41ffc5               inc      r13d
0000000142cf1262  4d8d5204             lea      r10, [r10 + 4]
0000000142cf1266  4a634409f0           movsxd   rax, dword ptr [rcx + r9 - 0x10]
0000000142cf126b  4803c0               add      rax, rax
0000000142cf126e  0f1014c2             movups   xmm2, xmmword ptr [rdx + rax*8]
0000000142cf1272  4a634409f8           movsxd   rax, dword ptr [rcx + r9 - 8]
0000000142cf1277  4a634c09e8           movsxd   rcx, dword ptr [rcx + r9 - 0x18]
0000000142cf127c  4803c0               add      rax, rax
0000000142cf127f  4803c9               add      rcx, rcx
0000000142cf1282  0f100cc2             movups   xmm1, xmmword ptr [rdx + rax*8]
0000000142cf1286  498b07               mov      rax, qword ptr [r15]
0000000142cf1289  0f1004ca             movups   xmm0, xmmword ptr [rdx + rcx*8]
0000000142cf128d  410f114400d0         movups   xmmword ptr [r8 + rax - 0x30], xmm0
0000000142cf1293  498b07               mov      rax, qword ptr [r15]
0000000142cf1296  420f115400e0         movups   xmmword ptr [rax + r8 - 0x20], xmm2
0000000142cf129c  498b07               mov      rax, qword ptr [r15]
0000000142cf129f  420f114c00f0         movups   xmmword ptr [rax + r8 - 0x10], xmm1
0000000142cf12a5  498b4708             mov      rax, qword ptr [r15 + 8]
0000000142cf12a9  45895c02fc           mov      dword ptr [r10 + rax - 4], r11d
0000000142cf12ae  4183c303             add      r11d, 3
0000000142cf12b2  8b4318               mov      eax, dword ptr [rbx + 0x18]
0000000142cf12b5  443be8               cmp      r13d, eax
0000000142cf12b8  7c96                 jl       0x142cf1250
0000000142cf12ba  41894710             mov      dword ptr [r15 + 0x10], eax
0000000142cf12be  e9030d0000           jmp      0x142cf1fc6
0000000142cf12c3  458bf5               mov      r14d, r13d
0000000142cf12c6  85c0                 test     eax, eax
0000000142cf12c8  0f8e1a030000         jle      0x142cf15e8
0000000142cf12ce  0f2825cbbe8f00       movaps   xmm4, xmmword ptr [rip + 0x8fbecb]
0000000142cf12d5  41b803000000         mov      r8d, 3
0000000142cf12db  440f299c2420070000   movaps   xmmword ptr [rsp + 0x720], xmm11
0000000142cf12e4  4d8be5               mov      r12, r13
0000000142cf12e7  440f29a42410070000   movaps   xmmword ptr [rsp + 0x710], xmm12
0000000142cf12f0  498bf5               mov      rsi, r13
0000000142cf12f3  440f29ac2400070000   movaps   xmmword ptr [rsp + 0x700], xmm13
0000000142cf12fc  498bfd               mov      rdi, r13
0000000142cf12ff  f3440f102ddc972800   movss    xmm13, dword ptr [rip + 0x2897dc]
0000000142cf1308  4489442430           mov      dword ptr [rsp + 0x30], r8d
0000000142cf130d  0f1f00               nop      dword ptr [rax]
0000000142cf1310  488b5310             mov      rdx, qword ptr [rbx + 0x10]
0000000142cf1314  0f28dc               movaps   xmm3, xmm4
0000000142cf1317  488b0b               mov      rcx, qword ptr [rbx]
0000000142cf131a  0f59dc               mulps    xmm3, xmm4
0000000142cf131d  4863043a             movsxd   rax, dword ptr [rdx + rdi]
0000000142cf1321  4803c0               add      rax, rax
0000000142cf1324  0f1034c1             movups   xmm6, xmmword ptr [rcx + rax*8]
0000000142cf1328  4863443a08           movsxd   rax, dword ptr [rdx + rdi + 8]
0000000142cf132d  440f28c6             movaps   xmm8, xmm6
0000000142cf1331  4803c0               add      rax, rax
0000000142cf1334  440f101cc1           movups   xmm11, xmmword ptr [rcx + rax*8]
0000000142cf1339  4863443a10           movsxd   rax, dword ptr [rdx + rdi + 0x10]
0000000142cf133e  410f28eb             movaps   xmm5, xmm11
0000000142cf1342  4803c0               add      rax, rax
0000000142cf1345  0f5cee               subps    xmm5, xmm6
0000000142cf1348  440f1024c1           movups   xmm12, xmmword ptr [rcx + rax*8]
0000000142cf134d  0f28d5               movaps   xmm2, xmm5
0000000142cf1350  450f5cc4             subps    xmm8, xmm12
0000000142cf1354  0f59d5               mulps    xmm2, xmm5
0000000142cf1357  410f28fc             movaps   xmm7, xmm12
0000000142cf135b  410f5cfb             subps    xmm7, xmm11
0000000142cf135f  0f28ca               movaps   xmm1, xmm2
0000000142cf1362  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cf1366  f30f58d1             addss    xmm2, xmm1
0000000142cf136a  0f28c1               movaps   xmm0, xmm1
0000000142cf136d  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cf1371  f30f58d0             addss    xmm2, xmm0
0000000142cf1375  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cf1379  0fc2d301             cmpltps  xmm2, xmm3
0000000142cf137d  0f50c2               movmskps eax, xmm2
0000000142cf1380  83f80f               cmp      eax, 0xf
0000000142cf1383  0f8433020000         je       0x142cf15bc
0000000142cf1389  0f28d7               movaps   xmm2, xmm7
0000000142cf138c  0f59d7               mulps    xmm2, xmm7
0000000142cf138f  0f28ca               movaps   xmm1, xmm2
0000000142cf1392  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cf1396  f30f58d1             addss    xmm2, xmm1
0000000142cf139a  0f28c1               movaps   xmm0, xmm1
0000000142cf139d  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cf13a1  f30f58d0             addss    xmm2, xmm0
0000000142cf13a5  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cf13a9  0fc2d301             cmpltps  xmm2, xmm3
0000000142cf13ad  0f50c2               movmskps eax, xmm2
0000000142cf13b0  83f80f               cmp      eax, 0xf
0000000142cf13b3  0f8403020000         je       0x142cf15bc
0000000142cf13b9  410f28d0             movaps   xmm2, xmm8
0000000142cf13bd  410f59d0             mulps    xmm2, xmm8
0000000142cf13c1  0f28ca               movaps   xmm1, xmm2
0000000142cf13c4  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cf13c8  f30f58d1             addss    xmm2, xmm1
0000000142cf13cc  0f28c1               movaps   xmm0, xmm1
0000000142cf13cf  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cf13d3  f30f58d0             addss    xmm2, xmm0
0000000142cf13d7  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cf13db  0fc2d301             cmpltps  xmm2, xmm3
0000000142cf13df  0f50c2               movmskps eax, xmm2
0000000142cf13e2  83f80f               cmp      eax, 0xf
0000000142cf13e5  0f84d1010000         je       0x142cf15bc
0000000142cf13eb  0f2825aeb68f00       movaps   xmm4, xmmword ptr [rip + 0x8fb6ae]
0000000142cf13f2  0f28c5               movaps   xmm0, xmm5
0000000142cf13f5  0fc6c5c9             shufps   xmm0, xmm5, 0xc9
0000000142cf13f9  0f59c4               mulps    xmm0, xmm4
0000000142cf13fc  44898590050000       mov      dword ptr [rbp + 0x590], r8d
0000000142cf1403  0f29b590030000       movaps   xmmword ptr [rbp + 0x390], xmm6
0000000142cf140a  0f28f4               movaps   xmm6, xmm4
0000000142cf140d  0fc6f4c9             shufps   xmm6, xmm4, 0xc9
0000000142cf1411  0f28de               movaps   xmm3, xmm6
0000000142cf1414  440f299da0030000     movaps   xmmword ptr [rbp + 0x3a0], xmm11
0000000142cf141c  0f59dd               mulps    xmm3, xmm5
0000000142cf141f  0f57ed               xorps    xmm5, xmm5
0000000142cf1422  f3410f10ed           movss    xmm5, xmm13
0000000142cf1427  440f29a5b0030000     movaps   xmmword ptr [rbp + 0x3b0], xmm12
0000000142cf142f  0f5cd8               subps    xmm3, xmm0
0000000142cf1432  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142cf1436  0f28d3               movaps   xmm2, xmm3
0000000142cf1439  0f59d3               mulps    xmm2, xmm3
0000000142cf143c  0f28ca               movaps   xmm1, xmm2
0000000142cf143f  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cf1443  f30f58d1             addss    xmm2, xmm1
0000000142cf1447  0f28c1               movaps   xmm0, xmm1
0000000142cf144a  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cf144e  0f28cf               movaps   xmm1, xmm7
0000000142cf1451  0fc6cfc9             shufps   xmm1, xmm7, 0xc9
0000000142cf1455  0f59cc               mulps    xmm1, xmm4
0000000142cf1458  f30f58d0             addss    xmm2, xmm0
0000000142cf145c  0f28c5               movaps   xmm0, xmm5
0000000142cf145f  f30f51d2             sqrtss   xmm2, xmm2
0000000142cf1463  f30f5ec2             divss    xmm0, xmm2
0000000142cf1467  0fc6c000             shufps   xmm0, xmm0, 0
0000000142cf146b  0f59c3               mulps    xmm0, xmm3
0000000142cf146e  0f28de               movaps   xmm3, xmm6
0000000142cf1471  0f59df               mulps    xmm3, xmm7
0000000142cf1474  410f59f0             mulps    xmm6, xmm8
0000000142cf1478  0f298590040000       movaps   xmmword ptr [rbp + 0x490], xmm0
0000000142cf147f  0f5cd9               subps    xmm3, xmm1
0000000142cf1482  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142cf1486  0f28d3               movaps   xmm2, xmm3
0000000142cf1489  0f59d3               mulps    xmm2, xmm3
0000000142cf148c  0f28ca               movaps   xmm1, xmm2
0000000142cf148f  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cf1493  f30f58d1             addss    xmm2, xmm1
0000000142cf1497  0f28c1               movaps   xmm0, xmm1
0000000142cf149a  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cf149e  410f28c8             movaps   xmm1, xmm8
0000000142cf14a2  410fc6c8c9           shufps   xmm1, xmm8, 0xc9
0000000142cf14a7  0f59cc               mulps    xmm1, xmm4
0000000142cf14aa  f30f58d0             addss    xmm2, xmm0
0000000142cf14ae  0f28c5               movaps   xmm0, xmm5
0000000142cf14b1  0f5cf1               subps    xmm6, xmm1
0000000142cf14b4  f30f51d2             sqrtss   xmm2, xmm2
0000000142cf14b8  0fc6f6c9             shufps   xmm6, xmm6, 0xc9
0000000142cf14bc  f30f5ec2             divss    xmm0, xmm2
0000000142cf14c0  0f28d6               movaps   xmm2, xmm6
0000000142cf14c3  0f59d6               mulps    xmm2, xmm6
0000000142cf14c6  0fc6c000             shufps   xmm0, xmm0, 0
0000000142cf14ca  0f59c3               mulps    xmm0, xmm3
0000000142cf14cd  0f28ca               movaps   xmm1, xmm2
0000000142cf14d0  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cf14d4  f30f58d1             addss    xmm2, xmm1
0000000142cf14d8  0f2985a0040000       movaps   xmmword ptr [rbp + 0x4a0], xmm0
0000000142cf14df  0f28c1               movaps   xmm0, xmm1
0000000142cf14e2  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cf14e6  f30f58d0             addss    xmm2, xmm0
0000000142cf14ea  f30f51d2             sqrtss   xmm2, xmm2
0000000142cf14ee  f30f5eea             divss    xmm5, xmm2
0000000142cf14f2  0fc6ed00             shufps   xmm5, xmm5, 0
0000000142cf14f6  0f59ee               mulps    xmm5, xmm6
0000000142cf14f9  0f29adb0040000       movaps   xmmword ptr [rbp + 0x4b0], xmm5
0000000142cf1500  837c3a04ff           cmp      dword ptr [rdx + rdi + 4], -1
0000000142cf1505  7506                 jne      0x142cf150d
0000000142cf1507  410f28c2             movaps   xmm0, xmm10
0000000142cf150b  eb04                 jmp      0x142cf1511
0000000142cf150d  410f28c1             movaps   xmm0, xmm9
0000000142cf1511  f30f1185a0050000     movss    dword ptr [rbp + 0x5a0], xmm0
0000000142cf1519  837c3a0cff           cmp      dword ptr [rdx + rdi + 0xc], -1
0000000142cf151e  7506                 jne      0x142cf1526
0000000142cf1520  410f28c2             movaps   xmm0, xmm10
0000000142cf1524  eb04                 jmp      0x142cf152a
0000000142cf1526  410f28c1             movaps   xmm0, xmm9
0000000142cf152a  f30f1185a4050000     movss    dword ptr [rbp + 0x5a4], xmm0
0000000142cf1532  837c3a14ff           cmp      dword ptr [rdx + rdi + 0x14], -1
0000000142cf1537  7506                 jne      0x142cf153f
0000000142cf1539  410f28c2             movaps   xmm0, xmm10
0000000142cf153d  eb04                 jmp      0x142cf1543
0000000142cf153f  410f28c1             movaps   xmm0, xmm9
0000000142cf1543  488d95a0050000       lea      rdx, [rbp + 0x5a0]
0000000142cf154a  f30f1185a8050000     movss    dword ptr [rbp + 0x5a8], xmm0
0000000142cf1552  488d8d90030000       lea      rcx, [rbp + 0x390]
0000000142cf1559  e852070100           call     0x142d01cb0
0000000142cf155e  0f28253bbc8f00       movaps   xmm4, xmmword ptr [rip + 0x8fbc3b]
0000000142cf1565  84c0                 test     al, al
0000000142cf1567  744d                 je       0x142cf15b6
0000000142cf1569  498b07               mov      rax, qword ptr [r15]
0000000142cf156c  41ffc5               inc      r13d
0000000142cf156f  0f288590030000       movaps   xmm0, xmmword ptr [rbp + 0x390]
0000000142cf1576  448b442430           mov      r8d, dword ptr [rsp + 0x30]
0000000142cf157b  0f110406             movups   xmmword ptr [rsi + rax], xmm0
0000000142cf157f  498b07               mov      rax, qword ptr [r15]
0000000142cf1582  0f288da0030000       movaps   xmm1, xmmword ptr [rbp + 0x3a0]
0000000142cf1589  0f114c3010           movups   xmmword ptr [rax + rsi + 0x10], xmm1
0000000142cf158e  498b07               mov      rax, qword ptr [r15]
0000000142cf1591  0f2885b0030000       movaps   xmm0, xmmword ptr [rbp + 0x3b0]
0000000142cf1598  0f11443020           movups   xmmword ptr [rax + rsi + 0x20], xmm0
0000000142cf159d  4883c630             add      rsi, 0x30
0000000142cf15a1  498b4708             mov      rax, qword ptr [r15 + 8]
0000000142cf15a5  45890404             mov      dword ptr [r12 + rax], r8d
0000000142cf15a9  4183c003             add      r8d, 3
0000000142cf15ad  4489442430           mov      dword ptr [rsp + 0x30], r8d
0000000142cf15b2  4983c404             add      r12, 4
0000000142cf15b6  41b803000000         mov      r8d, 3
0000000142cf15bc  41ffc6               inc      r14d
0000000142cf15bf  4883c718             add      rdi, 0x18
0000000142cf15c3  443b7318             cmp      r14d, dword ptr [rbx + 0x18]
0000000142cf15c7  0f8c43fdffff         jl       0x142cf1310
0000000142cf15cd  440f28ac2400070000   movaps   xmm13, xmmword ptr [rsp + 0x700]
0000000142cf15d6  440f28a42410070000   movaps   xmm12, xmmword ptr [rsp + 0x710]
0000000142cf15df  440f289c2420070000   movaps   xmm11, xmmword ptr [rsp + 0x720]
0000000142cf15e8  418bc5               mov      eax, r13d
0000000142cf15eb  41894710             mov      dword ptr [r15 + 0x10], eax
0000000142cf15ef  e9d2090000           jmp      0x142cf1fc6
0000000142cf15f4  488b02               mov      rax, qword ptr [rdx]
0000000142cf15f7  418bd6               mov      edx, r14d
0000000142cf15fa  6bcf78               imul     ecx, edi, 0x78
0000000142cf15fd  4889442450           mov      qword ptr [rsp + 0x50], rax
0000000142cf1602  e8d9c8fbff           call     0x142cadee0
0000000142cf1607  8bcf                 mov      ecx, edi
0000000142cf1609  488985a0050000       mov      qword ptr [rbp + 0x5a0], rax
0000000142cf1610  c1e104               shl      ecx, 4
0000000142cf1613  4533c9               xor      r9d, r9d
0000000142cf1616  4c8bc6               mov      r8, rsi
0000000142cf1619  4889742420           mov      qword ptr [rsp + 0x20], rsi
0000000142cf161e  418bd6               mov      edx, r14d
0000000142cf1621  e8bac8fbff           call     0x142cadee0
0000000142cf1626  4533ed               xor      r13d, r13d
0000000142cf1629  4889442468           mov      qword ptr [rsp + 0x68], rax
0000000142cf162e  488bc8               mov      rcx, rax
0000000142cf1631  488bc7               mov      rax, rdi
0000000142cf1634  4889442440           mov      qword ptr [rsp + 0x40], rax
0000000142cf1639  458be5               mov      r12d, r13d
0000000142cf163c  85ff                 test     edi, edi
0000000142cf163e  0f8e7f010000         jle      0x142cf17c3
0000000142cf1644  488bb5a0050000       mov      rsi, qword ptr [rbp + 0x5a0]
0000000142cf164b  458bdd               mov      r11d, r13d
0000000142cf164e  4c8b7c2450           mov      r15, qword ptr [rsp + 0x50]
0000000142cf1653  458bcd               mov      r9d, r13d
0000000142cf1656  488bf9               mov      rdi, rcx
0000000142cf1659  4889442438           mov      qword ptr [rsp + 0x38], rax
0000000142cf165e  4c8bd1               mov      r10, rcx
0000000142cf1661  4c8d4638             lea      r8, [rsi + 0x38]
0000000142cf1665  6666660f1f840000000000 nop      word ptr [rax + rax]
0000000142cf1670  488b4310             mov      rax, qword ptr [rbx + 0x10]
0000000142cf1674  4d8b3401             mov      r14, qword ptr [r9 + rax]
0000000142cf1678  498bc6               mov      rax, r14
0000000142cf167b  48c1e820             shr      rax, 0x20
0000000142cf167f  83f8ff               cmp      eax, -1
0000000142cf1682  7505                 jne      0x142cf1689
0000000142cf1684  498bc5               mov      rax, r13
0000000142cf1687  eb0a                 jmp      0x142cf1693
0000000142cf1689  4898                 cdqe     
0000000142cf168b  488d0c80             lea      rcx, [rax + rax*4]
0000000142cf168f  488d04ce             lea      rax, [rsi + rcx*8]
0000000142cf1693  498940c8             mov      qword ptr [r8 - 0x38], rax
0000000142cf1697  418d5301             lea      edx, [r11 + 1]
0000000142cf169b  8d4201               lea      eax, [rdx + 1]
0000000142cf169e  4863c8               movsxd   rcx, eax
0000000142cf16a1  488d0489             lea      rax, [rcx + rcx*4]
0000000142cf16a5  488d04c6             lea      rax, [rsi + rax*8]
0000000142cf16a9  498940d0             mov      qword ptr [r8 - 0x30], rax
0000000142cf16ad  4889442450           mov      qword ptr [rsp + 0x50], rax
0000000142cf16b2  4863c2               movsxd   rax, edx
0000000142cf16b5  488d0c80             lea      rcx, [rax + rax*4]
0000000142cf16b9  488d04ce             lea      rax, [rsi + rcx*8]
0000000142cf16bd  498940d8             mov      qword ptr [r8 - 0x28], rax
0000000142cf16c1  4889442448           mov      qword ptr [rsp + 0x48], rax
0000000142cf16c6  4963c4               movsxd   rax, r12d
0000000142cf16c9  48c1e004             shl      rax, 4
0000000142cf16cd  4803f8               add      rdi, rax
0000000142cf16d0  4963c6               movsxd   rax, r14d
0000000142cf16d3  48c1e004             shl      rax, 4
0000000142cf16d7  4903c7               add      rax, r15
0000000142cf16da  498978e0             mov      qword ptr [r8 - 0x20], rdi
0000000142cf16de  498940e8             mov      qword ptr [r8 - 0x18], rax
0000000142cf16e2  488b4310             mov      rax, qword ptr [rbx + 0x10]
0000000142cf16e6  4e8b740808           mov      r14, qword ptr [rax + r9 + 8]
0000000142cf16eb  498bc6               mov      rax, r14
0000000142cf16ee  48c1e820             shr      rax, 0x20
0000000142cf16f2  83f8ff               cmp      eax, -1
0000000142cf16f5  7505                 jne      0x142cf16fc
0000000142cf16f7  498bc5               mov      rax, r13
0000000142cf16fa  eb0a                 jmp      0x142cf1706
0000000142cf16fc  4898                 cdqe     
0000000142cf16fe  488d0c80             lea      rcx, [rax + rax*4]
0000000142cf1702  488d04ce             lea      rax, [rsi + rcx*8]
0000000142cf1706  498940f0             mov      qword ptr [r8 - 0x10], rax
0000000142cf170a  4963c3               movsxd   rax, r11d
0000000142cf170d  488d0c80             lea      rcx, [rax + rax*4]
0000000142cf1711  488b442450           mov      rax, qword ptr [rsp + 0x50]
0000000142cf1716  488d14ce             lea      rdx, [rsi + rcx*8]
0000000142cf171a  498950f8             mov      qword ptr [r8 - 8], rdx
0000000142cf171e  498900               mov      qword ptr [r8], rax
0000000142cf1721  49897808             mov      qword ptr [r8 + 8], rdi
0000000142cf1725  4963c6               movsxd   rax, r14d
0000000142cf1728  48c1e004             shl      rax, 4
0000000142cf172c  4903c7               add      rax, r15
0000000142cf172f  49894010             mov      qword ptr [r8 + 0x10], rax
0000000142cf1733  488b4310             mov      rax, qword ptr [rbx + 0x10]
0000000142cf1737  4e8b740810           mov      r14, qword ptr [rax + r9 + 0x10]
0000000142cf173c  498bc6               mov      rax, r14
0000000142cf173f  48c1e820             shr      rax, 0x20
0000000142cf1743  83f8ff               cmp      eax, -1
0000000142cf1746  7505                 jne      0x142cf174d
0000000142cf1748  498bc5               mov      rax, r13
0000000142cf174b  eb0a                 jmp      0x142cf1757
0000000142cf174d  4898                 cdqe     
0000000142cf174f  488d0c80             lea      rcx, [rax + rax*4]
0000000142cf1753  488d04ce             lea      rax, [rsi + rcx*8]
0000000142cf1757  49894018             mov      qword ptr [r8 + 0x18], rax
0000000142cf175b  41ffc4               inc      r12d
0000000142cf175e  488b442448           mov      rax, qword ptr [rsp + 0x48]
0000000142cf1763  4183c303             add      r11d, 3
0000000142cf1767  49894020             mov      qword ptr [r8 + 0x20], rax
0000000142cf176b  4983c118             add      r9, 0x18
0000000142cf176f  49895028             mov      qword ptr [r8 + 0x28], rdx
0000000142cf1773  49897830             mov      qword ptr [r8 + 0x30], rdi
0000000142cf1777  488b7c2468           mov      rdi, qword ptr [rsp + 0x68]
0000000142cf177c  4963c6               movsxd   rax, r14d
0000000142cf177f  48c1e004             shl      rax, 4
0000000142cf1783  4903c7               add      rax, r15
0000000142cf1786  49894038             mov      qword ptr [r8 + 0x38], rax
0000000142cf178a  4983c078             add      r8, 0x78
0000000142cf178e  498912               mov      qword ptr [r10], rdx
0000000142cf1791  41c74208ffffffff     mov      dword ptr [r10 + 8], 0xffffffff
0000000142cf1799  4983c210             add      r10, 0x10
0000000142cf179d  48836c243801         sub      qword ptr [rsp + 0x38], 1
0000000142cf17a3  0f85c7feffff         jne      0x142cf1670
0000000142cf17a9  4c8b7c2460           mov      r15, qword ptr [rsp + 0x60]
0000000142cf17ae  488d354b922800       lea      rsi, [rip + 0x28924b]
0000000142cf17b5  488b442440           mov      rax, qword ptr [rsp + 0x40]
0000000142cf17ba  488bcf               mov      rcx, rdi
0000000142cf17bd  41be10000000         mov      r14d, 0x10
0000000142cf17c3  488d9580010000       lea      rdx, [rbp + 0x180]
0000000142cf17ca  bf40000000           mov      edi, 0x40
0000000142cf17cf  48899580030000       mov      qword ptr [rbp + 0x380], rdx
0000000142cf17d6  418bdd               mov      ebx, r13d
0000000142cf17d9  4889bd88030000       mov      qword ptr [rbp + 0x388], rdi
0000000142cf17e0  ba02000000           mov      edx, 2
0000000142cf17e5  895c2430             mov      dword ptr [rsp + 0x30], ebx
0000000142cf17e9  4885c0               test     rax, rax
0000000142cf17ec  0f8e03040000         jle      0x142cf1bf5
0000000142cf17f2  4c8b7c2440           mov      r15, qword ptr [rsp + 0x40]
0000000142cf17f7  488bc1               mov      rax, rcx
0000000142cf17fa  48894c2438           mov      qword ptr [rsp + 0x38], rcx
0000000142cf17ff  b903000000           mov      ecx, 3
0000000142cf1804  eb10                 jmp      0x142cf1816
0000000142cf1806  66660f1f840000000000 nop      word ptr [rax + rax]
0000000142cf1810  41be10000000         mov      r14d, 0x10
0000000142cf1816  837808ff             cmp      dword ptr [rax + 8], -1
0000000142cf181a  0f85b8030000         jne      0x142cf1bd8
0000000142cf1820  4c8b38               mov      r15, qword ptr [rax]
0000000142cf1823  4c8d442470           lea      r8, [rsp + 0x70]
0000000142cf1828  8b7c2430             mov      edi, dword ptr [rsp + 0x30]
0000000142cf182c  448b6c2458           mov      r13d, dword ptr [rsp + 0x58]
0000000142cf1831  895808               mov      dword ptr [rax + 8], ebx
0000000142cf1834  0f2835c5312900       movaps   xmm6, xmmword ptr [rip + 0x2931c5]
0000000142cf183b  48c7857801000040000000 mov      qword ptr [rbp + 0x178], 0x40
0000000142cf1846  4c898570010000       mov      qword ptr [rbp + 0x170], r8
0000000142cf184d  498b4708             mov      rax, qword ptr [r15 + 8]
0000000142cf1851  89957c010000         mov      dword ptr [rbp + 0x17c], edx
0000000142cf1857  8bd1                 mov      edx, ecx
0000000142cf1859  4889442470           mov      qword ptr [rsp + 0x70], rax
0000000142cf185e  4c897c2478           mov      qword ptr [rsp + 0x78], r15
0000000142cf1863  498b4710             mov      rax, qword ptr [r15 + 0x10]
0000000142cf1867  48894580             mov      qword ptr [rbp - 0x80], rax
0000000142cf186b  898d7c010000         mov      dword ptr [rbp + 0x17c], ecx
0000000142cf1871  894c2448             mov      dword ptr [rsp + 0x48], ecx
0000000142cf1875  eb0f                 jmp      0x142cf1886
0000000142cf1877  660f1f840000000000   nop      word ptr [rax + rax]
0000000142cf1880  41be10000000         mov      r14d, 0x10
0000000142cf1886  ffca                 dec      edx
0000000142cf1888  4863c2               movsxd   rax, edx
0000000142cf188b  498b1cc0             mov      rbx, qword ptr [r8 + rax*8]
0000000142cf188f  89957c010000         mov      dword ptr [rbp + 0x17c], edx
0000000142cf1895  399578010000         cmp      dword ptr [rbp + 0x178], edx
0000000142cf189b  7d4f                 jge      0x142cf18ec
0000000142cf189d  488d442470           lea      rax, [rsp + 0x70]
0000000142cf18a2  899578010000         mov      dword ptr [rbp + 0x178], edx
0000000142cf18a8  4c3bc0               cmp      r8, rax
0000000142cf18ab  740e                 je       0x142cf18bb
0000000142cf18ad  498bc8               mov      rcx, r8
0000000142cf18b0  e84bc6fbff           call     0x142cadf00
0000000142cf18b5  8b9578010000         mov      edx, dword ptr [rbp + 0x178]
0000000142cf18bb  8d0cd500000000       lea      ecx, [rdx*8]
0000000142cf18c2  4889742420           mov      qword ptr [rsp + 0x20], rsi
0000000142cf18c7  418bd6               mov      edx, r14d
0000000142cf18ca  4533c9               xor      r9d, r9d
0000000142cf18cd  4c8bc6               mov      r8, rsi
0000000142cf18d0  e80bc6fbff           call     0x142cadee0
0000000142cf18d5  8b957c010000         mov      edx, dword ptr [rbp + 0x17c]
0000000142cf18db  4c8bc0               mov      r8, rax
0000000142cf18de  0f28351b312900       movaps   xmm6, xmmword ptr [rip + 0x29311b]
0000000142cf18e5  48898570010000       mov      qword ptr [rbp + 0x170], rax
0000000142cf18ec  4c8b0b               mov      r9, qword ptr [rbx]
0000000142cf18ef  4d85c9               test     r9, r9
0000000142cf18f2  0f840e020000         je       0x142cf1b06
0000000142cf18f8  4d8b5918             mov      r11, qword ptr [r9 + 0x18]
0000000142cf18fc  41837b08ff           cmp      dword ptr [r11 + 8], -1
0000000142cf1901  0f85ff010000         jne      0x142cf1b06
0000000142cf1907  498b4108             mov      rax, qword ptr [r9 + 8]
0000000142cf190b  4c8b7310             mov      r14, qword ptr [rbx + 0x10]
0000000142cf190f  4c8b5308             mov      r10, qword ptr [rbx + 8]
0000000142cf1913  488b4820             mov      rcx, qword ptr [rax + 0x20]
0000000142cf1917  498b4220             mov      rax, qword ptr [r10 + 0x20]
0000000142cf191b  0f1021               movups   xmm4, xmmword ptr [rcx]
0000000142cf191e  0f28d4               movaps   xmm2, xmm4
0000000142cf1921  0f1000               movups   xmm0, xmmword ptr [rax]
0000000142cf1924  498b4620             mov      rax, qword ptr [r14 + 0x20]
0000000142cf1928  0f5cd0               subps    xmm2, xmm0
0000000142cf192b  0f1008               movups   xmm1, xmmword ptr [rax]
0000000142cf192e  488b4320             mov      rax, qword ptr [rbx + 0x20]
0000000142cf1932  0f5ce1               subps    xmm4, xmm1
0000000142cf1935  0f1018               movups   xmm3, xmmword ptr [rax]
0000000142cf1938  498b4610             mov      rax, qword ptr [r14 + 0x10]
0000000142cf193c  0f5cd8               subps    xmm3, xmm0
0000000142cf193f  488b4820             mov      rcx, qword ptr [rax + 0x20]
0000000142cf1943  0f28c3               movaps   xmm0, xmm3
0000000142cf1946  0fc6c355             shufps   xmm0, xmm3, 0x55
0000000142cf194a  0fc6db00             shufps   xmm3, xmm3, 0
0000000142cf194e  0f1029               movups   xmm5, xmmword ptr [rcx]
0000000142cf1951  0f5ce9               subps    xmm5, xmm1
0000000142cf1954  0f28ca               movaps   xmm1, xmm2
0000000142cf1957  0fc6ca00             shufps   xmm1, xmm2, 0
0000000142cf195b  0f59c8               mulps    xmm1, xmm0
0000000142cf195e  0f28c6               movaps   xmm0, xmm6
0000000142cf1961  0fc6d255             shufps   xmm2, xmm2, 0x55
0000000142cf1965  0f59d3               mulps    xmm2, xmm3
0000000142cf1968  0f5cca               subps    xmm1, xmm2
0000000142cf196b  0fc2c101             cmpltps  xmm0, xmm1
0000000142cf196f  0f50c0               movmskps eax, xmm0
0000000142cf1972  83f80f               cmp      eax, 0xf
0000000142cf1975  0f848b010000         je       0x142cf1b06
0000000142cf197b  0f28c4               movaps   xmm0, xmm4
0000000142cf197e  0f28cd               movaps   xmm1, xmm5
0000000142cf1981  0fc6c400             shufps   xmm0, xmm4, 0
0000000142cf1985  0fc6cd55             shufps   xmm1, xmm5, 0x55
0000000142cf1989  0f59c8               mulps    xmm1, xmm0
0000000142cf198c  0f28c6               movaps   xmm0, xmm6
0000000142cf198f  0fc6e455             shufps   xmm4, xmm4, 0x55
0000000142cf1993  0fc6ed00             shufps   xmm5, xmm5, 0
0000000142cf1997  0f59e5               mulps    xmm4, xmm5
0000000142cf199a  0f5ccc               subps    xmm1, xmm4
0000000142cf199d  0fc2c101             cmpltps  xmm0, xmm1
0000000142cf19a1  0f50c0               movmskps eax, xmm0
0000000142cf19a4  83f80f               cmp      eax, 0xf
0000000142cf19a7  0f8459010000         je       0x142cf1b06
0000000142cf19ad  41897b08             mov      dword ptr [r11 + 8], edi
0000000142cf19b1  4d8b7908             mov      r15, qword ptr [r9 + 8]
0000000142cf19b5  4d8b6110             mov      r12, qword ptr [r9 + 0x10]
0000000142cf19b9  4d897710             mov      qword ptr [r15 + 0x10], r14
0000000142cf19bd  4d896210             mov      qword ptr [r10 + 0x10], r12
0000000142cf19c1  4d897e08             mov      qword ptr [r14 + 8], r15
0000000142cf19c5  4d89542408           mov      qword ptr [r12 + 8], r10
0000000142cf19ca  8b857c010000         mov      eax, dword ptr [rbp + 0x17c]
0000000142cf19d0  8b8d78010000         mov      ecx, dword ptr [rbp + 0x178]
0000000142cf19d6  3bc1                 cmp      eax, ecx
0000000142cf19d8  7566                 jne      0x142cf1a40
0000000142cf19da  03c9                 add      ecx, ecx
0000000142cf19dc  4889742420           mov      qword ptr [rsp + 0x20], rsi
0000000142cf19e1  898d78010000         mov      dword ptr [rbp + 0x178], ecx
0000000142cf19e7  4533c9               xor      r9d, r9d
0000000142cf19ea  4c8bc6               mov      r8, rsi
0000000142cf19ed  ba10000000           mov      edx, 0x10
0000000142cf19f2  8d0ccd00000000       lea      ecx, [rcx*8]
0000000142cf19f9  e8e2c4fbff           call     0x142cadee0
0000000142cf19fe  4c63857c010000       movsxd   r8, dword ptr [rbp + 0x17c]
0000000142cf1a05  488bc8               mov      rcx, rax
0000000142cf1a08  488b9570010000       mov      rdx, qword ptr [rbp + 0x170]
0000000142cf1a0f  488bd8               mov      rbx, rax
0000000142cf1a12  49c1e003             shl      r8, 3
0000000142cf1a16  e895c82000           call     0x142efe2b0
0000000142cf1a1b  488b8d70010000       mov      rcx, qword ptr [rbp + 0x170]
0000000142cf1a22  488d442470           lea      rax, [rsp + 0x70]
0000000142cf1a27  483bc8               cmp      rcx, rax
0000000142cf1a2a  7405                 je       0x142cf1a31
0000000142cf1a2c  e8cfc4fbff           call     0x142cadf00
0000000142cf1a31  8b857c010000         mov      eax, dword ptr [rbp + 0x17c]
0000000142cf1a37  48899d70010000       mov      qword ptr [rbp + 0x170], rbx
0000000142cf1a3e  eb07                 jmp      0x142cf1a47
0000000142cf1a40  488b9d70010000       mov      rbx, qword ptr [rbp + 0x170]
0000000142cf1a47  4898                 cdqe     
0000000142cf1a49  4c893cc3             mov      qword ptr [rbx + rax*8], r15
0000000142cf1a4d  8b857c010000         mov      eax, dword ptr [rbp + 0x17c]
0000000142cf1a53  8b8d78010000         mov      ecx, dword ptr [rbp + 0x178]
0000000142cf1a59  ffc0                 inc      eax
0000000142cf1a5b  89857c010000         mov      dword ptr [rbp + 0x17c], eax
0000000142cf1a61  3bc1                 cmp      eax, ecx
0000000142cf1a63  7566                 jne      0x142cf1acb
0000000142cf1a65  03c9                 add      ecx, ecx
0000000142cf1a67  4889742420           mov      qword ptr [rsp + 0x20], rsi
0000000142cf1a6c  898d78010000         mov      dword ptr [rbp + 0x178], ecx
0000000142cf1a72  4533c9               xor      r9d, r9d
0000000142cf1a75  4c8bc6               mov      r8, rsi
0000000142cf1a78  ba10000000           mov      edx, 0x10
0000000142cf1a7d  8d0ccd00000000       lea      ecx, [rcx*8]
0000000142cf1a84  e857c4fbff           call     0x142cadee0
0000000142cf1a89  4c63857c010000       movsxd   r8, dword ptr [rbp + 0x17c]
0000000142cf1a90  488bc8               mov      rcx, rax
0000000142cf1a93  488b9570010000       mov      rdx, qword ptr [rbp + 0x170]
0000000142cf1a9a  488bd8               mov      rbx, rax
0000000142cf1a9d  49c1e003             shl      r8, 3
0000000142cf1aa1  e80ac82000           call     0x142efe2b0
0000000142cf1aa6  488b8d70010000       mov      rcx, qword ptr [rbp + 0x170]
0000000142cf1aad  488d442470           lea      rax, [rsp + 0x70]
0000000142cf1ab2  483bc8               cmp      rcx, rax
0000000142cf1ab5  7405                 je       0x142cf1abc
0000000142cf1ab7  e844c4fbff           call     0x142cadf00
0000000142cf1abc  8b857c010000         mov      eax, dword ptr [rbp + 0x17c]
0000000142cf1ac2  48899d70010000       mov      qword ptr [rbp + 0x170], rbx
0000000142cf1ac9  eb07                 jmp      0x142cf1ad2
0000000142cf1acb  488b9d70010000       mov      rbx, qword ptr [rbp + 0x170]
0000000142cf1ad2  8b4c2448             mov      ecx, dword ptr [rsp + 0x48]
0000000142cf1ad6  4d8bfe               mov      r15, r14
0000000142cf1ad9  ffc1                 inc      ecx
0000000142cf1adb  4898                 cdqe     
0000000142cf1add  894c2448             mov      dword ptr [rsp + 0x48], ecx
0000000142cf1ae1  4c8924c3             mov      qword ptr [rbx + rax*8], r12
0000000142cf1ae5  8b957c010000         mov      edx, dword ptr [rbp + 0x17c]
0000000142cf1aeb  ffc2                 inc      edx
0000000142cf1aed  89957c010000         mov      dword ptr [rbp + 0x17c], edx
0000000142cf1af3  413bcd               cmp      ecx, r13d
0000000142cf1af6  7416                 je       0x142cf1b0e
0000000142cf1af8  0f2835012f2900       movaps   xmm6, xmmword ptr [rip + 0x292f01]
0000000142cf1aff  4c8b8570010000       mov      r8, qword ptr [rbp + 0x170]
0000000142cf1b06  85d2                 test     edx, edx
0000000142cf1b08  0f8f72fdffff         jg       0x142cf1880
0000000142cf1b0e  8b858c030000         mov      eax, dword ptr [rbp + 0x38c]
0000000142cf1b14  8b8d88030000         mov      ecx, dword ptr [rbp + 0x388]
0000000142cf1b1a  3bc1                 cmp      eax, ecx
0000000142cf1b1c  7568                 jne      0x142cf1b86
0000000142cf1b1e  03c9                 add      ecx, ecx
0000000142cf1b20  4889742420           mov      qword ptr [rsp + 0x20], rsi
0000000142cf1b25  898d88030000         mov      dword ptr [rbp + 0x388], ecx
0000000142cf1b2b  4533c9               xor      r9d, r9d
0000000142cf1b2e  4c8bc6               mov      r8, rsi
0000000142cf1b31  ba10000000           mov      edx, 0x10
0000000142cf1b36  8d0ccd00000000       lea      ecx, [rcx*8]
0000000142cf1b3d  e89ec3fbff           call     0x142cadee0
0000000142cf1b42  4c63858c030000       movsxd   r8, dword ptr [rbp + 0x38c]
0000000142cf1b49  488bc8               mov      rcx, rax
0000000142cf1b4c  488b9580030000       mov      rdx, qword ptr [rbp + 0x380]
0000000142cf1b53  488bd8               mov      rbx, rax
0000000142cf1b56  49c1e003             shl      r8, 3
0000000142cf1b5a  e851c72000           call     0x142efe2b0
0000000142cf1b5f  488b8d80030000       mov      rcx, qword ptr [rbp + 0x380]
0000000142cf1b66  488d8580010000       lea      rax, [rbp + 0x180]
0000000142cf1b6d  483bc8               cmp      rcx, rax
0000000142cf1b70  7405                 je       0x142cf1b77
0000000142cf1b72  e889c3fbff           call     0x142cadf00
0000000142cf1b77  8b858c030000         mov      eax, dword ptr [rbp + 0x38c]
0000000142cf1b7d  48899d80030000       mov      qword ptr [rbp + 0x380], rbx
0000000142cf1b84  eb07                 jmp      0x142cf1b8d
0000000142cf1b86  488b9d80030000       mov      rbx, qword ptr [rbp + 0x380]
0000000142cf1b8d  ffc7                 inc      edi
0000000142cf1b8f  4898                 cdqe     
0000000142cf1b91  897c2430             mov      dword ptr [rsp + 0x30], edi
0000000142cf1b95  41bd00000000         mov      r13d, 0
0000000142cf1b9b  bf40000000           mov      edi, 0x40
0000000142cf1ba0  4c893cc3             mov      qword ptr [rbx + rax*8], r15
0000000142cf1ba4  488d442470           lea      rax, [rsp + 0x70]
0000000142cf1ba9  ff858c030000         inc      dword ptr [rbp + 0x38c]
0000000142cf1baf  488b8d70010000       mov      rcx, qword ptr [rbp + 0x170]
0000000142cf1bb6  483bc8               cmp      rcx, rax
0000000142cf1bb9  7405                 je       0x142cf1bc0
0000000142cf1bbb  e840c3fbff           call     0x142cadf00
0000000142cf1bc0  4c8b7c2440           mov      r15, qword ptr [rsp + 0x40]
0000000142cf1bc5  ba02000000           mov      edx, 2
0000000142cf1bca  488b442438           mov      rax, qword ptr [rsp + 0x38]
0000000142cf1bcf  b903000000           mov      ecx, 3
0000000142cf1bd4  8b5c2430             mov      ebx, dword ptr [rsp + 0x30]
0000000142cf1bd8  4883c010             add      rax, 0x10
0000000142cf1bdc  4983ef01             sub      r15, 1
0000000142cf1be0  4889442438           mov      qword ptr [rsp + 0x38], rax
0000000142cf1be5  4c897c2440           mov      qword ptr [rsp + 0x40], r15
0000000142cf1bea  0f8520fcffff         jne      0x142cf1810
0000000142cf1bf0  4c8b7c2460           mov      r15, qword ptr [rsp + 0x60]
0000000142cf1bf5  8d0c9d04000000       lea      ecx, [rbx*4 + 4]
0000000142cf1bfc  4889742420           mov      qword ptr [rsp + 0x20], rsi
0000000142cf1c01  4533c9               xor      r9d, r9d
0000000142cf1c04  4c8bc6               mov      r8, rsi
0000000142cf1c07  ba10000000           mov      edx, 0x10
0000000142cf1c0c  e8cfc2fbff           call     0x142cadee0
0000000142cf1c11  33c9                 xor      ecx, ecx
0000000142cf1c13  49894708             mov      qword ptr [r15 + 8], rax
0000000142cf1c17  458bf5               mov      r14d, r13d
0000000142cf1c1a  e8e1c2fbff           call     0x142cadf00
0000000142cf1c1f  4533c9               xor      r9d, r9d
0000000142cf1c22  4889742420           mov      qword ptr [rsp + 0x20], rsi
0000000142cf1c27  4c8bc6               mov      r8, rsi
0000000142cf1c2a  ba10000000           mov      edx, 0x10
0000000142cf1c2f  b900040000           mov      ecx, 0x400
0000000142cf1c34  e8a7c2fbff           call     0x142cadee0
0000000142cf1c39  498b4f08             mov      rcx, qword ptr [r15 + 8]
0000000142cf1c3d  450f57c0             xorps    xmm8, xmm8
0000000142cf1c41  450f2ed0             ucomiss  xmm10, xmm8
0000000142cf1c45  4c8be0               mov      r12, rax
0000000142cf1c48  448929               mov      dword ptr [rcx], r13d
0000000142cf1c4b  4863cb               movsxd   rcx, ebx
0000000142cf1c4e  48894c2450           mov      qword ptr [rsp + 0x50], rcx
0000000142cf1c53  0f85d8000000         jne      0x142cf1d31
0000000142cf1c59  85db                 test     ebx, ebx
0000000142cf1c5b  0f8ef0020000         jle      0x142cf1f51
0000000142cf1c61  0f1f4000             nop      dword ptr [rax]
0000000142cf1c65  6666660f1f840000000000 nop      word ptr [rax + rax]
0000000142cf1c70  488b8580030000       mov      rax, qword ptr [rbp + 0x380]
0000000142cf1c77  4a8b0ce8             mov      rcx, qword ptr [rax + r13*8]
0000000142cf1c7b  48894c2438           mov      qword ptr [rsp + 0x38], rcx
0000000142cf1c80  488b4120             mov      rax, qword ptr [rcx + 0x20]
0000000142cf1c84  4889442440           mov      qword ptr [rsp + 0x40], rax
0000000142cf1c89  4d63fe               movsxd   r15, r14d
0000000142cf1c8c  443bf7               cmp      r14d, edi
0000000142cf1c8f  7557                 jne      0x142cf1ce8
0000000142cf1c91  8bcf                 mov      ecx, edi
0000000142cf1c93  4889742420           mov      qword ptr [rsp + 0x20], rsi
0000000142cf1c98  d1f9                 sar      ecx, 1
0000000142cf1c9a  b802000000           mov      eax, 2
0000000142cf1c9f  03cf                 add      ecx, edi
0000000142cf1ca1  4c8bc6               mov      r8, rsi
0000000142cf1ca4  83f902               cmp      ecx, 2
0000000142cf1ca7  8bf9                 mov      edi, ecx
0000000142cf1ca9  ba10000000           mov      edx, 0x10
0000000142cf1cae  0f4cf8               cmovl    edi, eax
0000000142cf1cb1  4533c9               xor      r9d, r9d
0000000142cf1cb4  8bcf                 mov      ecx, edi
0000000142cf1cb6  c1e104               shl      ecx, 4
0000000142cf1cb9  e822c2fbff           call     0x142cadee0
0000000142cf1cbe  4d8bc7               mov      r8, r15
0000000142cf1cc1  498bd4               mov      rdx, r12
0000000142cf1cc4  49c1e004             shl      r8, 4
0000000142cf1cc8  488bc8               mov      rcx, rax
0000000142cf1ccb  488bd8               mov      rbx, rax
0000000142cf1cce  e8ddc52000           call     0x142efe2b0
0000000142cf1cd3  498bcc               mov      rcx, r12
0000000142cf1cd6  e825c2fbff           call     0x142cadf00
0000000142cf1cdb  488b4c2438           mov      rcx, qword ptr [rsp + 0x38]
0000000142cf1ce0  4c8be3               mov      r12, rbx
0000000142cf1ce3  488b442440           mov      rax, qword ptr [rsp + 0x40]
0000000142cf1ce8  0f1000               movups   xmm0, xmmword ptr [rax]
0000000142cf1ceb  4d03ff               add      r15, r15
0000000142cf1cee  41ffc6               inc      r14d
0000000142cf1cf1  430f1104fc           movups   xmmword ptr [r12 + r15*8], xmm0
0000000142cf1cf6  488b4910             mov      rcx, qword ptr [rcx + 0x10]
0000000142cf1cfa  488b8580030000       mov      rax, qword ptr [rbp + 0x380]
0000000142cf1d01  48894c2438           mov      qword ptr [rsp + 0x38], rcx
0000000142cf1d06  4a3b0ce8             cmp      rcx, qword ptr [rax + r13*8]
0000000142cf1d0a  0f8570ffffff         jne      0x142cf1c80
0000000142cf1d10  4c8b7c2460           mov      r15, qword ptr [rsp + 0x60]
0000000142cf1d15  498b4708             mov      rax, qword ptr [r15 + 8]
0000000142cf1d19  468974a804           mov      dword ptr [rax + r13*4 + 4], r14d
0000000142cf1d1e  49ffc5               inc      r13
0000000142cf1d21  4c3b6c2450           cmp      r13, qword ptr [rsp + 0x50]
0000000142cf1d26  0f8c44ffffff         jl       0x142cf1c70
0000000142cf1d2c  e920020000           jmp      0x142cf1f51
0000000142cf1d31  418bc5               mov      eax, r13d
0000000142cf1d34  89442430             mov      dword ptr [rsp + 0x30], eax
0000000142cf1d38  85db                 test     ebx, ebx
0000000142cf1d3a  0f8e15020000         jle      0x142cf1f55
0000000142cf1d40  f3440f100d9b8d2800   movss    xmm9, dword ptr [rip + 0x288d9b]
0000000142cf1d49  498bdd               mov      rbx, r13
0000000142cf1d4c  48895c2458           mov      qword ptr [rsp + 0x58], rbx
0000000142cf1d51  4c896c2440           mov      qword ptr [rsp + 0x40], r13
0000000142cf1d56  0f283543ad8f00       movaps   xmm6, xmmword ptr [rip + 0x8fad43]
0000000142cf1d5d  418bcd               mov      ecx, r13d
0000000142cf1d60  4c8b8d80030000       mov      r9, qword ptr [rbp + 0x380]
0000000142cf1d67  0f28fe               movaps   xmm7, xmm6
0000000142cf1d6a  0f282d1fb48f00       movaps   xmm5, xmmword ptr [rip + 0x8fb41f]
0000000142cf1d71  898d90050000         mov      dword ptr [rbp + 0x590], ecx
0000000142cf1d77  0fc6fec9             shufps   xmm7, xmm6, 0xc9
0000000142cf1d7b  498b14d9             mov      rdx, qword ptr [r9 + rbx*8]
0000000142cf1d7f  0f59ed               mulps    xmm5, xmm5
0000000142cf1d82  0f1f4000             nop      dword ptr [rax]
0000000142cf1d86  66660f1f840000000000 nop      word ptr [rax + rax]
0000000142cf1d90  488b4220             mov      rax, qword ptr [rdx + 0x20]
0000000142cf1d94  4c8b4210             mov      r8, qword ptr [rdx + 0x10]
0000000142cf1d98  0f1020               movups   xmm4, xmmword ptr [rax]
0000000142cf1d9b  498b4020             mov      rax, qword ptr [r8 + 0x20]
0000000142cf1d9f  0f1010               movups   xmm2, xmmword ptr [rax]
0000000142cf1da2  0f5cd4               subps    xmm2, xmm4
0000000142cf1da5  0f28c2               movaps   xmm0, xmm2
0000000142cf1da8  0fc6c2c9             shufps   xmm0, xmm2, 0xc9
0000000142cf1dac  0f59c6               mulps    xmm0, xmm6
0000000142cf1daf  0f59d7               mulps    xmm2, xmm7
0000000142cf1db2  0f5cd0               subps    xmm2, xmm0
0000000142cf1db5  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000142cf1db9  0f28da               movaps   xmm3, xmm2
0000000142cf1dbc  0f59da               mulps    xmm3, xmm2
0000000142cf1dbf  0f28cb               movaps   xmm1, xmm3
0000000142cf1dc2  0fc6cb99             shufps   xmm1, xmm3, 0x99
0000000142cf1dc6  f30f58d9             addss    xmm3, xmm1
0000000142cf1dca  0f28c1               movaps   xmm0, xmm1
0000000142cf1dcd  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cf1dd1  f30f58d8             addss    xmm3, xmm0
0000000142cf1dd5  0f28c5               movaps   xmm0, xmm5
0000000142cf1dd8  0f28cb               movaps   xmm1, xmm3
0000000142cf1ddb  0fc6cb00             shufps   xmm1, xmm3, 0
0000000142cf1ddf  0fc2c101             cmpltps  xmm0, xmm1
0000000142cf1de3  0f50c0               movmskps eax, xmm0
0000000142cf1de6  83f80f               cmp      eax, 0xf
0000000142cf1de9  755f                 jne      0x142cf1e4a
0000000142cf1deb  0f57c9               xorps    xmm1, xmm1
0000000142cf1dee  f30f51db             sqrtss   xmm3, xmm3
0000000142cf1df2  4863c1               movsxd   rax, ecx
0000000142cf1df5  4803c0               add      rax, rax
0000000142cf1df8  f3410f10c9           movss    xmm1, xmm9
0000000142cf1dfd  0f11a4c590030000     movups   xmmword ptr [rbp + rax*8 + 0x390], xmm4
0000000142cf1e05  48638590050000       movsxd   rax, dword ptr [rbp + 0x590]
0000000142cf1e0c  f30f5ecb             divss    xmm1, xmm3
0000000142cf1e10  4803c0               add      rax, rax
0000000142cf1e13  0fc6c900             shufps   xmm1, xmm1, 0
0000000142cf1e17  0f59ca               mulps    xmm1, xmm2
0000000142cf1e1a  0f118cc590040000     movups   xmmword ptr [rbp + rax*8 + 0x490], xmm1
0000000142cf1e22  48833a00             cmp      qword ptr [rdx], 0
0000000142cf1e26  7506                 jne      0x142cf1e2e
0000000142cf1e28  410f28c2             movaps   xmm0, xmm10
0000000142cf1e2c  eb04                 jmp      0x142cf1e32
0000000142cf1e2e  410f28c0             movaps   xmm0, xmm8
0000000142cf1e32  48638d90050000       movsxd   rcx, dword ptr [rbp + 0x590]
0000000142cf1e39  f30f11848db0050000   movss    dword ptr [rbp + rcx*4 + 0x5b0], xmm0
0000000142cf1e42  ffc1                 inc      ecx
0000000142cf1e44  898d90050000         mov      dword ptr [rbp + 0x590], ecx
0000000142cf1e4a  498bd0               mov      rdx, r8
0000000142cf1e4d  4d3b04d9             cmp      r8, qword ptr [r9 + rbx*8]
0000000142cf1e51  0f8539ffffff         jne      0x142cf1d90
0000000142cf1e57  488d95b0050000       lea      rdx, [rbp + 0x5b0]
0000000142cf1e5e  488d8d90030000       lea      rcx, [rbp + 0x390]
0000000142cf1e65  e846fe0000           call     0x142d01cb0
0000000142cf1e6a  84c0                 test     al, al
0000000142cf1e6c  0f84cc000000         je       0x142cf1f3e
0000000142cf1e72  83bd9005000000       cmp      dword ptr [rbp + 0x590], 0
0000000142cf1e79  418bcd               mov      ecx, r13d
0000000142cf1e7c  894c2448             mov      dword ptr [rsp + 0x48], ecx
0000000142cf1e80  0f8e9e000000         jle      0x142cf1f24
0000000142cf1e86  488d8590030000       lea      rax, [rbp + 0x390]
0000000142cf1e8d  41bd02000000         mov      r13d, 2
0000000142cf1e93  4889442438           mov      qword ptr [rsp + 0x38], rax
0000000142cf1e98  4d63fe               movsxd   r15, r14d
0000000142cf1e9b  443bf7               cmp      r14d, edi
0000000142cf1e9e  7552                 jne      0x142cf1ef2
0000000142cf1ea0  8bcf                 mov      ecx, edi
0000000142cf1ea2  4889742420           mov      qword ptr [rsp + 0x20], rsi
0000000142cf1ea7  d1f9                 sar      ecx, 1
0000000142cf1ea9  4c8bc6               mov      r8, rsi
0000000142cf1eac  03cf                 add      ecx, edi
0000000142cf1eae  ba10000000           mov      edx, 0x10
0000000142cf1eb3  413bcd               cmp      ecx, r13d
0000000142cf1eb6  8bf9                 mov      edi, ecx
0000000142cf1eb8  410f4cfd             cmovl    edi, r13d
0000000142cf1ebc  4533c9               xor      r9d, r9d
0000000142cf1ebf  8bcf                 mov      ecx, edi
0000000142cf1ec1  c1e104               shl      ecx, 4
0000000142cf1ec4  e817c0fbff           call     0x142cadee0
0000000142cf1ec9  4d8bc7               mov      r8, r15
0000000142cf1ecc  498bd4               mov      rdx, r12
0000000142cf1ecf  49c1e004             shl      r8, 4
0000000142cf1ed3  488bc8               mov      rcx, rax
0000000142cf1ed6  488bd8               mov      rbx, rax
0000000142cf1ed9  e8d2c32000           call     0x142efe2b0
0000000142cf1ede  498bcc               mov      rcx, r12
0000000142cf1ee1  e81ac0fbff           call     0x142cadf00
0000000142cf1ee6  488b442438           mov      rax, qword ptr [rsp + 0x38]
0000000142cf1eeb  4c8be3               mov      r12, rbx
0000000142cf1eee  8b4c2448             mov      ecx, dword ptr [rsp + 0x48]
0000000142cf1ef2  0f1000               movups   xmm0, xmmword ptr [rax]
0000000142cf1ef5  4d03ff               add      r15, r15
0000000142cf1ef8  ffc1                 inc      ecx
0000000142cf1efa  4883c010             add      rax, 0x10
0000000142cf1efe  41ffc6               inc      r14d
0000000142cf1f01  894c2448             mov      dword ptr [rsp + 0x48], ecx
0000000142cf1f05  4889442438           mov      qword ptr [rsp + 0x38], rax
0000000142cf1f0a  430f1104fc           movups   xmmword ptr [r12 + r15*8], xmm0
0000000142cf1f0f  3b8d90050000         cmp      ecx, dword ptr [rbp + 0x590]
0000000142cf1f15  7c81                 jl       0x142cf1e98
0000000142cf1f17  488b5c2458           mov      rbx, qword ptr [rsp + 0x58]
0000000142cf1f1c  4533ed               xor      r13d, r13d
0000000142cf1f1f  4c8b7c2460           mov      r15, qword ptr [rsp + 0x60]
0000000142cf1f24  4c8b442440           mov      r8, qword ptr [rsp + 0x40]
0000000142cf1f29  ff442430             inc      dword ptr [rsp + 0x30]
0000000142cf1f2d  498b4708             mov      rax, qword ptr [r15 + 8]
0000000142cf1f31  4983c004             add      r8, 4
0000000142cf1f35  4c89442440           mov      qword ptr [rsp + 0x40], r8
0000000142cf1f3a  45893400             mov      dword ptr [r8 + rax], r14d
0000000142cf1f3e  48ffc3               inc      rbx
0000000142cf1f41  48895c2458           mov      qword ptr [rsp + 0x58], rbx
0000000142cf1f46  483b5c2450           cmp      rbx, qword ptr [rsp + 0x50]
0000000142cf1f4b  0f8c05feffff         jl       0x142cf1d56
0000000142cf1f51  8b442430             mov      eax, dword ptr [rsp + 0x30]
0000000142cf1f55  418bce               mov      ecx, r14d
0000000142cf1f58  41894710             mov      dword ptr [r15 + 0x10], eax
0000000142cf1f5c  c1e104               shl      ecx, 4
0000000142cf1f5f  4533c9               xor      r9d, r9d
0000000142cf1f62  4c8bc6               mov      r8, rsi
0000000142cf1f65  4889742420           mov      qword ptr [rsp + 0x20], rsi
0000000142cf1f6a  ba10000000           mov      edx, 0x10
0000000142cf1f6f  e86cbffbff           call     0x142cadee0
0000000142cf1f74  4d63c6               movsxd   r8, r14d
0000000142cf1f77  498bd4               mov      rdx, r12
0000000142cf1f7a  49c1e004             shl      r8, 4
0000000142cf1f7e  488bc8               mov      rcx, rax
0000000142cf1f81  498907               mov      qword ptr [r15], rax
0000000142cf1f84  e827c32000           call     0x142efe2b0
0000000142cf1f89  488b8da0050000       mov      rcx, qword ptr [rbp + 0x5a0]
0000000142cf1f90  e86bbffbff           call     0x142cadf00
0000000142cf1f95  488b4c2468           mov      rcx, qword ptr [rsp + 0x68]
0000000142cf1f9a  e861bffbff           call     0x142cadf00
0000000142cf1f9f  498bcc               mov      rcx, r12
0000000142cf1fa2  e859bffbff           call     0x142cadf00
0000000142cf1fa7  33c9                 xor      ecx, ecx
0000000142cf1fa9  e852bffbff           call     0x142cadf00
0000000142cf1fae  488b8d80030000       mov      rcx, qword ptr [rbp + 0x380]
0000000142cf1fb5  488d8580010000       lea      rax, [rbp + 0x180]
0000000142cf1fbc  483bc8               cmp      rcx, rax
0000000142cf1fbf  7405                 je       0x142cf1fc6
0000000142cf1fc1  e83abffbff           call     0x142cadf00
0000000142cf1fc6  488b8df0050000       mov      rcx, qword ptr [rbp + 0x5f0]
0000000142cf1fcd  4833cc               xor      rcx, rsp
0000000142cf1fd0  e86b1d9dff           call     0x1426c3d40
0000000142cf1fd5  4c8d9c2480070000     lea      r11, [rsp + 0x780]
0000000142cf1fdd  498b5b50             mov      rbx, qword ptr [r11 + 0x50]
0000000142cf1fe1  410f2873f0           movaps   xmm6, xmmword ptr [r11 - 0x10]
0000000142cf1fe6  410f287be0           movaps   xmm7, xmmword ptr [r11 - 0x20]
0000000142cf1feb  450f2843d0           movaps   xmm8, xmmword ptr [r11 - 0x30]
0000000142cf1ff0  450f284bc0           movaps   xmm9, xmmword ptr [r11 - 0x40]
0000000142cf1ff5  450f2853b0           movaps   xmm10, xmmword ptr [r11 - 0x50]
0000000142cf1ffa  498be3               mov      rsp, r11
0000000142cf1ffd  415f                 pop      r15
0000000142cf1fff  415e                 pop      r14
0000000142cf2001  415d                 pop      r13
0000000142cf2003  415c                 pop      r12
0000000142cf2005  5f                   pop      rdi
0000000142cf2006  5e                   pop      rsi
0000000142cf2007  5d                   pop      rbp
0000000142cf2008  c3                   ret      
