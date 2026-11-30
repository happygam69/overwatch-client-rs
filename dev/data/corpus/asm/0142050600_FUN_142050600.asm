; 0x142050600..0x142051495 linear .pdata disassembly
0000000142050600  488bc4               mov      rax, rsp
0000000142050603  48896818             mov      qword ptr [rax + 0x18], rbp
0000000142050607  57                   push     rdi
0000000142050608  4881ec00010000       sub      rsp, 0x100
000000014205060f  0f2970e8             movaps   xmmword ptr [rax - 0x18], xmm6
0000000142050613  498bf8               mov      rdi, r8
0000000142050616  0f2978d8             movaps   xmmword ptr [rax - 0x28], xmm7
000000014205061a  488be9               mov      rbp, rcx
000000014205061d  440f2940c8           movaps   xmmword ptr [rax - 0x38], xmm8
0000000142050622  440f2948b8           movaps   xmmword ptr [rax - 0x48], xmm9
0000000142050627  440f2950a8           movaps   xmmword ptr [rax - 0x58], xmm10
000000014205062c  440f295898           movaps   xmmword ptr [rax - 0x68], xmm11
0000000142050631  440f29a878ffffff     movaps   xmmword ptr [rax - 0x88], xmm13
0000000142050639  440f29742470         movaps   xmmword ptr [rsp + 0x70], xmm14
000000014205063f  440f297c2460         movaps   xmmword ptr [rsp + 0x60], xmm15
0000000142050645  48895808             mov      qword ptr [rax + 8], rbx
0000000142050649  488b5920             mov      rbx, qword ptr [rcx + 0x20]
000000014205064d  48897010             mov      qword ptr [rax + 0x10], rsi
0000000142050651  488bf2               mov      rsi, rdx
0000000142050654  f30f10838c000000     movss    xmm0, dword ptr [rbx + 0x8c]
000000014205065c  f30f10b3a0000000     movss    xmm6, dword ptr [rbx + 0xa0]
0000000142050664  f3440f108394000000   movss    xmm8, dword ptr [rbx + 0x94]
000000014205066d  e81ee36800           call     0x1426de990
0000000142050672  0f28f8               movaps   xmm7, xmm0
0000000142050675  f30f108390000000     movss    xmm0, dword ptr [rbx + 0x90]
000000014205067d  e80ee36800           call     0x1426de990
0000000142050682  f3440f101d1511f300   movss    xmm11, dword ptr [rip + 0xf31115]
000000014205068b  0f28e8               movaps   xmm5, xmm0
000000014205068e  0f28d8               movaps   xmm3, xmm0
0000000142050691  f30f59ee             mulss    xmm5, xmm6
0000000142050695  33c0                 xor      eax, eax
0000000142050697  c787bc0000000000803f mov      dword ptr [rdi + 0xbc], 0x3f800000
00000001420506a1  0f28e7               movaps   xmm4, xmm7
00000001420506a4  f3440f1187d8000000   movss    dword ptr [rdi + 0xd8], xmm8
00000001420506ad  f30f59e6             mulss    xmm4, xmm6
00000001420506b1  410f28c8             movaps   xmm1, xmm8
00000001420506b5  8987b8000000         mov      dword ptr [rdi + 0xb8], eax
00000001420506bb  f30f58ce             addss    xmm1, xmm6
00000001420506bf  f3440f1187e8000000   movss    dword ptr [rdi + 0xe8], xmm8
00000001420506c8  f30f11aff4000000     movss    dword ptr [rdi + 0xf4], xmm5
00000001420506d0  0f28c5               movaps   xmm0, xmm5
00000001420506d3  410f57c3             xorps    xmm0, xmm11
00000001420506d7  f30f11a7c0000000     movss    dword ptr [rdi + 0xc0], xmm4
00000001420506df  f30f1187b4000000     movss    dword ptr [rdi + 0xb4], xmm0
00000001420506e7  0f28d4               movaps   xmm2, xmm4
00000001420506ea  f30f1187c4000000     movss    dword ptr [rdi + 0xc4], xmm0
00000001420506f2  410f57d3             xorps    xmm2, xmm11
00000001420506f6  f30f59d9             mulss    xmm3, xmm1
00000001420506fa  8987c8000000         mov      dword ptr [rdi + 0xc8], eax
0000000142050700  f30f59f9             mulss    xmm7, xmm1
0000000142050704  c787cc0000000000803f mov      dword ptr [rdi + 0xcc], 0x3f800000
000000014205070e  f30f1197b0000000     movss    dword ptr [rdi + 0xb0], xmm2
0000000142050716  0f28c3               movaps   xmm0, xmm3
0000000142050719  410f57c3             xorps    xmm0, xmm11
000000014205071d  f30f1197f0000000     movss    dword ptr [rdi + 0xf0], xmm2
0000000142050725  f30f1187d4000000     movss    dword ptr [rdi + 0xd4], xmm0
000000014205072d  0f28cf               movaps   xmm1, xmm7
0000000142050730  f30f1187e4000000     movss    dword ptr [rdi + 0xe4], xmm0
0000000142050738  410f57cb             xorps    xmm1, xmm11
000000014205073c  f30f118fd0000000     movss    dword ptr [rdi + 0xd0], xmm1
0000000142050744  f30f118f10010000     movss    dword ptr [rdi + 0x110], xmm1
000000014205074c  f30f11bfe0000000     movss    dword ptr [rdi + 0xe0], xmm7
0000000142050754  f30f119f14010000     movss    dword ptr [rdi + 0x114], xmm3
000000014205075c  f3440f118718010000   movss    dword ptr [rdi + 0x118], xmm8
0000000142050765  f30f11bf20010000     movss    dword ptr [rdi + 0x120], xmm7
000000014205076d  f30f119f24010000     movss    dword ptr [rdi + 0x124], xmm3
0000000142050775  f3440f118728010000   movss    dword ptr [rdi + 0x128], xmm8
000000014205077e  c787dc0000000000803f mov      dword ptr [rdi + 0xdc], 0x3f800000
0000000142050788  c787ec0000000000803f mov      dword ptr [rdi + 0xec], 0x3f800000
0000000142050792  8987f8000000         mov      dword ptr [rdi + 0xf8], eax
0000000142050798  c787fc0000000000803f mov      dword ptr [rdi + 0xfc], 0x3f800000
00000001420507a2  898708010000         mov      dword ptr [rdi + 0x108], eax
00000001420507a8  c7870c0100000000803f mov      dword ptr [rdi + 0x10c], 0x3f800000
00000001420507b2  c7871c0100000000803f mov      dword ptr [rdi + 0x11c], 0x3f800000
00000001420507bc  c7872c0100000000803f mov      dword ptr [rdi + 0x12c], 0x3f800000
00000001420507c6  48894750             mov      qword ptr [rdi + 0x50], rax
00000001420507ca  c74758000080bf       mov      dword ptr [rdi + 0x58], 0xbf800000
00000001420507d1  89475c               mov      dword ptr [rdi + 0x5c], eax
00000001420507d4  0f108700010000       movups   xmm0, xmmword ptr [rdi + 0x100]
00000001420507db  f30f10c4             movss    xmm0, xmm4
00000001420507df  0fc6c0e1             shufps   xmm0, xmm0, 0xe1
00000001420507e3  f30f10c5             movss    xmm0, xmm5
00000001420507e7  0fc6c0e1             shufps   xmm0, xmm0, 0xe1
00000001420507eb  0f118700010000       movups   xmmword ptr [rdi + 0x100], xmm0
00000001420507f2  0f1097f0000000       movups   xmm2, xmmword ptr [rdi + 0xf0]
00000001420507f9  0f10a710010000       movups   xmm4, xmmword ptr [rdi + 0x110]
0000000142050800  0f5cd0               subps    xmm2, xmm0
0000000142050803  f30f103dc5a2f200     movss    xmm7, dword ptr [rip + 0xf2a2c5]
000000014205080b  0f5ce0               subps    xmm4, xmm0
000000014205080e  0f282d3bd13101       movaps   xmm5, xmmword ptr [rip + 0x131d13b]
0000000142050815  450f57ed             xorps    xmm13, xmm13
0000000142050819  0f283550d13101       movaps   xmm6, xmmword ptr [rip + 0x131d150]
0000000142050820  488b9c2410010000     mov      rbx, qword ptr [rsp + 0x110]
0000000142050828  0f28c2               movaps   xmm0, xmm2
000000014205082b  0fc6c2d2             shufps   xmm0, xmm2, 0xd2
000000014205082f  0f28cc               movaps   xmm1, xmm4
0000000142050832  0fc6ccc9             shufps   xmm1, xmm4, 0xc9
0000000142050836  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
000000014205083a  0f59c8               mulps    xmm1, xmm0
000000014205083d  0fc6e4d2             shufps   xmm4, xmm4, 0xd2
0000000142050841  0f59e2               mulps    xmm4, xmm2
0000000142050844  0f5ce1               subps    xmm4, xmm1
0000000142050847  0f28d4               movaps   xmm2, xmm4
000000014205084a  0f116760             movups   xmmword ptr [rdi + 0x60], xmm4
000000014205084e  0fc6d255             shufps   xmm2, xmm2, 0x55
0000000142050852  0f28c4               movaps   xmm0, xmm4
0000000142050855  f30f59d2             mulss    xmm2, xmm2
0000000142050859  0f28cc               movaps   xmm1, xmm4
000000014205085c  f30f59c4             mulss    xmm0, xmm4
0000000142050860  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142050864  f30f59c9             mulss    xmm1, xmm1
0000000142050868  f30f58d0             addss    xmm2, xmm0
000000014205086c  f30f58d1             addss    xmm2, xmm1
0000000142050870  0f2fd7               comiss   xmm2, xmm7
0000000142050873  722f                 jb       0x1420508a4
0000000142050875  0f28da               movaps   xmm3, xmm2
0000000142050878  0f28d5               movaps   xmm2, xmm5
000000014205087b  0fc6db00             shufps   xmm3, xmm3, 0
000000014205087f  0f52cb               rsqrtps  xmm1, xmm3
0000000142050882  0f28c1               movaps   xmm0, xmm1
0000000142050885  0f59c1               mulps    xmm0, xmm1
0000000142050888  0f59ce               mulps    xmm1, xmm6
000000014205088b  0f59c3               mulps    xmm0, xmm3
000000014205088e  0f5cd0               subps    xmm2, xmm0
0000000142050891  0f59d1               mulps    xmm2, xmm1
0000000142050894  0f59e2               mulps    xmm4, xmm2
0000000142050897  0f59d3               mulps    xmm2, xmm3
000000014205089a  0f116760             movups   xmmword ptr [rdi + 0x60], xmm4
000000014205089e  410f2fd5             comiss   xmm2, xmm13
00000001420508a2  730b                 jae      0x1420508af
00000001420508a4  0f2805b5c42301       movaps   xmm0, xmmword ptr [rip + 0x123c4b5]
00000001420508ab  0f114760             movups   xmmword ptr [rdi + 0x60], xmm0
00000001420508af  0f1087c0000000       movups   xmm0, xmmword ptr [rdi + 0xc0]
00000001420508b6  0f109700010000       movups   xmm2, xmmword ptr [rdi + 0x100]
00000001420508bd  0f10a720010000       movups   xmm4, xmmword ptr [rdi + 0x120]
00000001420508c4  0f5cd0               subps    xmm2, xmm0
00000001420508c7  0f5ce0               subps    xmm4, xmm0
00000001420508ca  0f28c2               movaps   xmm0, xmm2
00000001420508cd  0fc6c2d2             shufps   xmm0, xmm2, 0xd2
00000001420508d1  0f28cc               movaps   xmm1, xmm4
00000001420508d4  0fc6ccc9             shufps   xmm1, xmm4, 0xc9
00000001420508d8  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
00000001420508dc  0f59c8               mulps    xmm1, xmm0
00000001420508df  0fc6e4d2             shufps   xmm4, xmm4, 0xd2
00000001420508e3  0f59e2               mulps    xmm4, xmm2
00000001420508e6  0f5ce1               subps    xmm4, xmm1
00000001420508e9  0f28d4               movaps   xmm2, xmm4
00000001420508ec  0f116770             movups   xmmword ptr [rdi + 0x70], xmm4
00000001420508f0  0fc6d255             shufps   xmm2, xmm2, 0x55
00000001420508f4  0f28c4               movaps   xmm0, xmm4
00000001420508f7  f30f59d2             mulss    xmm2, xmm2
00000001420508fb  0f28cc               movaps   xmm1, xmm4
00000001420508fe  f30f59c4             mulss    xmm0, xmm4
0000000142050902  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142050906  f30f59c9             mulss    xmm1, xmm1
000000014205090a  f30f58d0             addss    xmm2, xmm0
000000014205090e  f30f58d1             addss    xmm2, xmm1
0000000142050912  0f2fd7               comiss   xmm2, xmm7
0000000142050915  722f                 jb       0x142050946
0000000142050917  0f28da               movaps   xmm3, xmm2
000000014205091a  0f28d5               movaps   xmm2, xmm5
000000014205091d  0fc6db00             shufps   xmm3, xmm3, 0
0000000142050921  0f52cb               rsqrtps  xmm1, xmm3
0000000142050924  0f28c1               movaps   xmm0, xmm1
0000000142050927  0f59c1               mulps    xmm0, xmm1
000000014205092a  0f59ce               mulps    xmm1, xmm6
000000014205092d  0f59c3               mulps    xmm0, xmm3
0000000142050930  0f5cd0               subps    xmm2, xmm0
0000000142050933  0f59d1               mulps    xmm2, xmm1
0000000142050936  0f59e2               mulps    xmm4, xmm2
0000000142050939  0f59d3               mulps    xmm2, xmm3
000000014205093c  0f116770             movups   xmmword ptr [rdi + 0x70], xmm4
0000000142050940  410f2fd5             comiss   xmm2, xmm13
0000000142050944  730b                 jae      0x142050951
0000000142050946  0f280513c42301       movaps   xmm0, xmmword ptr [rip + 0x123c413]
000000014205094d  0f114770             movups   xmmword ptr [rdi + 0x70], xmm0
0000000142050951  0f1087b0000000       movups   xmm0, xmmword ptr [rdi + 0xb0]
0000000142050958  0f1097c0000000       movups   xmm2, xmmword ptr [rdi + 0xc0]
000000014205095f  0f10a7e0000000       movups   xmm4, xmmword ptr [rdi + 0xe0]
0000000142050966  0f5cd0               subps    xmm2, xmm0
0000000142050969  0f5ce0               subps    xmm4, xmm0
000000014205096c  0f28c2               movaps   xmm0, xmm2
000000014205096f  0fc6c2d2             shufps   xmm0, xmm2, 0xd2
0000000142050973  0f28cc               movaps   xmm1, xmm4
0000000142050976  0fc6ccc9             shufps   xmm1, xmm4, 0xc9
000000014205097a  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
000000014205097e  0f59c8               mulps    xmm1, xmm0
0000000142050981  0fc6e4d2             shufps   xmm4, xmm4, 0xd2
0000000142050985  0f59e2               mulps    xmm4, xmm2
0000000142050988  0f5ce1               subps    xmm4, xmm1
000000014205098b  0f28d4               movaps   xmm2, xmm4
000000014205098e  0f11a780000000       movups   xmmword ptr [rdi + 0x80], xmm4
0000000142050995  0fc6d255             shufps   xmm2, xmm2, 0x55
0000000142050999  0f28c4               movaps   xmm0, xmm4
000000014205099c  f30f59d2             mulss    xmm2, xmm2
00000001420509a0  0f28cc               movaps   xmm1, xmm4
00000001420509a3  f30f59c4             mulss    xmm0, xmm4
00000001420509a7  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
00000001420509ab  f30f59c9             mulss    xmm1, xmm1
00000001420509af  f30f58d0             addss    xmm2, xmm0
00000001420509b3  f30f58d1             addss    xmm2, xmm1
00000001420509b7  0f2fd7               comiss   xmm2, xmm7
00000001420509ba  7235                 jb       0x1420509f1
00000001420509bc  0f28da               movaps   xmm3, xmm2
00000001420509bf  0f28d5               movaps   xmm2, xmm5
00000001420509c2  0fc6db00             shufps   xmm3, xmm3, 0
00000001420509c6  0f52cb               rsqrtps  xmm1, xmm3
00000001420509c9  0f28c1               movaps   xmm0, xmm1
00000001420509cc  0f59c1               mulps    xmm0, xmm1
00000001420509cf  0f59ce               mulps    xmm1, xmm6
00000001420509d2  0f59c3               mulps    xmm0, xmm3
00000001420509d5  0f5cd0               subps    xmm2, xmm0
00000001420509d8  0f59d1               mulps    xmm2, xmm1
00000001420509db  0f28c2               movaps   xmm0, xmm2
00000001420509de  0f59d3               mulps    xmm2, xmm3
00000001420509e1  0f59c4               mulps    xmm0, xmm4
00000001420509e4  410f2fd5             comiss   xmm2, xmm13
00000001420509e8  0f118780000000       movups   xmmword ptr [rdi + 0x80], xmm0
00000001420509ef  730e                 jae      0x1420509ff
00000001420509f1  0f280568c32301       movaps   xmm0, xmmword ptr [rip + 0x123c368]
00000001420509f8  0f118780000000       movups   xmmword ptr [rdi + 0x80], xmm0
00000001420509ff  0f1087f0000000       movups   xmm0, xmmword ptr [rdi + 0xf0]
0000000142050a06  0f1097b0000000       movups   xmm2, xmmword ptr [rdi + 0xb0]
0000000142050a0d  0f109fd0000000       movups   xmm3, xmmword ptr [rdi + 0xd0]
0000000142050a14  0f5cd0               subps    xmm2, xmm0
0000000142050a17  0f5cd8               subps    xmm3, xmm0
0000000142050a1a  0f28c2               movaps   xmm0, xmm2
0000000142050a1d  0fc6c2d2             shufps   xmm0, xmm2, 0xd2
0000000142050a21  0f28cb               movaps   xmm1, xmm3
0000000142050a24  0fc6cbc9             shufps   xmm1, xmm3, 0xc9
0000000142050a28  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000142050a2c  0f59c8               mulps    xmm1, xmm0
0000000142050a2f  0fc6dbd2             shufps   xmm3, xmm3, 0xd2
0000000142050a33  0f59da               mulps    xmm3, xmm2
0000000142050a36  0f5cd9               subps    xmm3, xmm1
0000000142050a39  0f28d3               movaps   xmm2, xmm3
0000000142050a3c  0f119f90000000       movups   xmmword ptr [rdi + 0x90], xmm3
0000000142050a43  0fc6d255             shufps   xmm2, xmm2, 0x55
0000000142050a47  0f28c3               movaps   xmm0, xmm3
0000000142050a4a  f30f59d2             mulss    xmm2, xmm2
0000000142050a4e  0f28cb               movaps   xmm1, xmm3
0000000142050a51  f30f59c3             mulss    xmm0, xmm3
0000000142050a55  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142050a59  f30f59c9             mulss    xmm1, xmm1
0000000142050a5d  f30f58d0             addss    xmm2, xmm0
0000000142050a61  f30f58d1             addss    xmm2, xmm1
0000000142050a65  0f2fd7               comiss   xmm2, xmm7
0000000142050a68  722c                 jb       0x142050a96
0000000142050a6a  0fc6d200             shufps   xmm2, xmm2, 0
0000000142050a6e  0f52ca               rsqrtps  xmm1, xmm2
0000000142050a71  0f28c1               movaps   xmm0, xmm1
0000000142050a74  0f59c1               mulps    xmm0, xmm1
0000000142050a77  0f59ce               mulps    xmm1, xmm6
0000000142050a7a  0f59c2               mulps    xmm0, xmm2
0000000142050a7d  0f5ce8               subps    xmm5, xmm0
0000000142050a80  0f59e9               mulps    xmm5, xmm1
0000000142050a83  0f59dd               mulps    xmm3, xmm5
0000000142050a86  0f59ea               mulps    xmm5, xmm2
0000000142050a89  0f119f90000000       movups   xmmword ptr [rdi + 0x90], xmm3
0000000142050a90  410f2fed             comiss   xmm5, xmm13
0000000142050a94  730e                 jae      0x142050aa4
0000000142050a96  0f2805c3c22301       movaps   xmm0, xmmword ptr [rip + 0x123c2c3]
0000000142050a9d  0f118790000000       movups   xmmword ptr [rdi + 0x90], xmm0
0000000142050aa4  488987a0000000       mov      qword ptr [rdi + 0xa0], rax
0000000142050aab  48c787a80000000000803f mov      qword ptr [rdi + 0xa8], 0x3f800000
0000000142050ab6  440f29a42490000000   movaps   xmmword ptr [rsp + 0x90], xmm12
0000000142050abf  48398698020000       cmp      qword ptr [rsi + 0x298], rax
0000000142050ac6  0f8456020000         je       0x142050d22
0000000142050acc  488d542430           lea      rdx, [rsp + 0x30]
0000000142050ad1  488bce               mov      rcx, rsi
0000000142050ad4  e8b7a0faff           call     0x141ffab90
0000000142050ad9  0f10b6d0000000       movups   xmm6, xmmword ptr [rsi + 0xd0]
0000000142050ae0  f3440f105c243c       movss    xmm11, dword ptr [rsp + 0x3c]
0000000142050ae7  0f28c6               movaps   xmm0, xmm6
0000000142050aea  f3440f10642430       movss    xmm12, dword ptr [rsp + 0x30]
0000000142050af1  440f28c6             movaps   xmm8, xmm6
0000000142050af5  f3440f104c2434       movss    xmm9, dword ptr [rsp + 0x34]
0000000142050afc  410f28dc             movaps   xmm3, xmm12
0000000142050b00  f3440f10542438       movss    xmm10, dword ptr [rsp + 0x38]
0000000142050b07  410f28fc             movaps   xmm7, xmm12
0000000142050b0b  440f10aef0000000     movups   xmm13, xmmword ptr [rsi + 0xf0]
0000000142050b13  0f28ee               movaps   xmm5, xmm6
0000000142050b16  0fc6c6d2             shufps   xmm0, xmm6, 0xd2
0000000142050b1a  0fc6ffe1             shufps   xmm7, xmm7, 0xe1
0000000142050b1e  f3410f10f9           movss    xmm7, xmm9
0000000142050b23  0fc6dbe1             shufps   xmm3, xmm3, 0xe1
0000000142050b27  0fc6ffc6             shufps   xmm7, xmm7, 0xc6
0000000142050b2b  f3410f10d9           movss    xmm3, xmm9
0000000142050b30  f3410f10fa           movss    xmm7, xmm10
0000000142050b35  0fc6dbc6             shufps   xmm3, xmm3, 0xc6
0000000142050b39  0fc6ff27             shufps   xmm7, xmm7, 0x27
0000000142050b3d  f3410f10da           movss    xmm3, xmm10
0000000142050b42  440fc6c6ff           shufps   xmm8, xmm6, 0xff
0000000142050b47  f3410f10fb           movss    xmm7, xmm11
0000000142050b4c  450fc6e4e1           shufps   xmm12, xmm12, 0xe1
0000000142050b51  0fc6ff39             shufps   xmm7, xmm7, 0x39
0000000142050b55  f3450f10e1           movss    xmm12, xmm9
0000000142050b5a  0f297c2420           movaps   xmmword ptr [rsp + 0x20], xmm7
0000000142050b5f  0fc6ffff             shufps   xmm7, xmm7, 0xff
0000000142050b63  0fc6db27             shufps   xmm3, xmm3, 0x27
0000000142050b67  f3410f10db           movss    xmm3, xmm11
0000000142050b6c  450fc6e4c6           shufps   xmm12, xmm12, 0xc6
0000000142050b71  0fc6db39             shufps   xmm3, xmm3, 0x39
0000000142050b75  f3450f10e2           movss    xmm12, xmm10
0000000142050b7a  0f59eb               mulps    xmm5, xmm3
0000000142050b7d  0f28d3               movaps   xmm2, xmm3
0000000142050b80  0fc6d3c9             shufps   xmm2, xmm3, 0xc9
0000000142050b84  0f28cb               movaps   xmm1, xmm3
0000000142050b87  0f59d0               mulps    xmm2, xmm0
0000000142050b8a  0f28c6               movaps   xmm0, xmm6
0000000142050b8d  0fc6c6c9             shufps   xmm0, xmm6, 0xc9
0000000142050b91  0fc6cbd2             shufps   xmm1, xmm3, 0xd2
0000000142050b95  0f59c8               mulps    xmm1, xmm0
0000000142050b98  410f28c0             movaps   xmm0, xmm8
0000000142050b9c  0f59c3               mulps    xmm0, xmm3
0000000142050b9f  440f59c7             mulps    xmm8, xmm7
0000000142050ba3  0f59f7               mulps    xmm6, xmm7
0000000142050ba6  0f5cd1               subps    xmm2, xmm1
0000000142050ba9  0f295c2420           movaps   xmmword ptr [rsp + 0x20], xmm3
0000000142050bae  0f28cd               movaps   xmm1, xmm5
0000000142050bb1  0f281d389e9c01       movaps   xmm3, xmmword ptr [rip + 0x19c9e38]
0000000142050bb8  410f28fd             movaps   xmm7, xmm13
0000000142050bbc  0fc6cd55             shufps   xmm1, xmm5, 0x55
0000000142050bc0  0f58c6               addps    xmm0, xmm6
0000000142050bc3  450fc6e427           shufps   xmm12, xmm12, 0x27
0000000142050bc8  f3450f10e3           movss    xmm12, xmm11
0000000142050bcd  410fc6fdd2           shufps   xmm7, xmm13, 0xd2
0000000142050bd2  450fc6e439           shufps   xmm12, xmm12, 0x39
0000000142050bd7  440f29642420         movaps   xmmword ptr [rsp + 0x20], xmm12
0000000142050bdd  0f58d0               addps    xmm2, xmm0
0000000142050be0  0f28c5               movaps   xmm0, xmm5
0000000142050be3  0fc6c500             shufps   xmm0, xmm5, 0
0000000142050be7  0f58c8               addps    xmm1, xmm0
0000000142050bea  0fc6edaa             shufps   xmm5, xmm5, 0xaa
0000000142050bee  410f28c5             movaps   xmm0, xmm13
0000000142050bf2  410fc6c5c9           shufps   xmm0, xmm13, 0xc9
0000000142050bf7  0f55da               andnps   xmm3, xmm2
0000000142050bfa  0f58cd               addps    xmm1, xmm5
0000000142050bfd  440f5cc1             subps    xmm8, xmm1
0000000142050c01  440f5405e79d9c01     andps    xmm8, xmmword ptr [rip + 0x19c9de7]
0000000142050c09  410f56d8             orps     xmm3, xmm8
0000000142050c0d  450f28c4             movaps   xmm8, xmm12
0000000142050c11  450fc6c4d2           shufps   xmm8, xmm12, 0xd2
0000000142050c16  410f59c0             mulps    xmm0, xmm8
0000000142050c1a  450fc6e4c9           shufps   xmm12, xmm12, 0xc9
0000000142050c1f  410f59fc             mulps    xmm7, xmm12
0000000142050c23  0f5cf8               subps    xmm7, xmm0
0000000142050c26  410f28c3             movaps   xmm0, xmm11
0000000142050c2a  0fc6c000             shufps   xmm0, xmm0, 0
0000000142050c2e  f3440f101d690bf300   movss    xmm11, dword ptr [rip + 0xf30b69]
0000000142050c37  0f28eb               movaps   xmm5, xmm3
0000000142050c3a  410f59c5             mulps    xmm0, xmm13
0000000142050c3e  0f58eb               addps    xmm5, xmm3
0000000142050c41  0f58f8               addps    xmm7, xmm0
0000000142050c44  0f28f5               movaps   xmm6, xmm5
0000000142050c47  0fc6f5a5             shufps   xmm6, xmm5, 0xa5
0000000142050c4b  0f28e5               movaps   xmm4, xmm5
0000000142050c4e  0fc6e51a             shufps   xmm4, xmm5, 0x1a
0000000142050c52  0f28c3               movaps   xmm0, xmm3
0000000142050c55  0fc6c341             shufps   xmm0, xmm3, 0x41
0000000142050c59  0f59f0               mulps    xmm6, xmm0
0000000142050c5c  0f28c3               movaps   xmm0, xmm3
0000000142050c5f  0fc6c3fe             shufps   xmm0, xmm3, 0xfe
0000000142050c63  440f28cf             movaps   xmm9, xmm7
0000000142050c67  440fc6cfd2           shufps   xmm9, xmm7, 0xd2
0000000142050c6c  0f59e0               mulps    xmm4, xmm0
0000000142050c6f  450f59cc             mulps    xmm9, xmm12
0000000142050c73  440f28d6             movaps   xmm10, xmm6
0000000142050c77  440f5715919d9c01     xorps    xmm10, xmmword ptr [rip + 0x19c9d91]
0000000142050c7f  440f28f6             movaps   xmm14, xmm6
0000000142050c83  0f28c4               movaps   xmm0, xmm4
0000000142050c86  0fc6ffc9             shufps   xmm7, xmm7, 0xc9
0000000142050c8a  0f57058f9d9c01       xorps    xmm0, xmmword ptr [rip + 0x19c9d8f]
0000000142050c91  440f28fe             movaps   xmm15, xmm6
0000000142050c95  440f5cd0             subps    xmm10, xmm0
0000000142050c99  410f59f8             mulps    xmm7, xmm8
0000000142050c9d  0f28c4               movaps   xmm0, xmm4
0000000142050ca0  0fc6ed00             shufps   xmm5, xmm5, 0
0000000142050ca4  0fc6c431             shufps   xmm0, xmm4, 0x31
0000000142050ca8  0f5705819d9c01       xorps    xmm0, xmmword ptr [rip + 0x19c9d81]
0000000142050caf  440f581509c12301     addps    xmm10, xmmword ptr [rip + 0x123c109]
0000000142050cb7  440f5ccf             subps    xmm9, xmm7
0000000142050cbb  0fc6db00             shufps   xmm3, xmm3, 0
0000000142050cbf  0f59eb               mulps    xmm5, xmm3
0000000142050cc2  0fc6e60e             shufps   xmm4, xmm6, 0xe
0000000142050cc6  0f5725439d9c01       xorps    xmm4, xmmword ptr [rip + 0x19c9d43]
0000000142050ccd  440f590dabc02301     mulps    xmm9, xmmword ptr [rip + 0x123c0ab]
0000000142050cd5  440fc6f50d           shufps   xmm14, xmm5, 0xd
0000000142050cda  450fc6f618           shufps   xmm14, xmm14, 0x18
0000000142050cdf  440f5735399d9c01     xorps    xmm14, xmmword ptr [rip + 0x19c9d39]
0000000142050ce7  450f58cd             addps    xmm9, xmm13
0000000142050ceb  440fc6fd0e           shufps   xmm15, xmm5, 0xe
0000000142050cf0  440f573d389d9c01     xorps    xmm15, xmmword ptr [rip + 0x19c9d38]
0000000142050cf8  440f5cf0             subps    xmm14, xmm0
0000000142050cfc  440f5cfc             subps    xmm15, xmm4
0000000142050d00  450f57ed             xorps    xmm13, xmm13
0000000142050d04  440f594c2440         mulps    xmm9, xmmword ptr [rsp + 0x40]
0000000142050d0a  440f5835bec02301     addps    xmm14, xmmword ptr [rip + 0x123c0be]
0000000142050d12  440f583dc6c02301     addps    xmm15, xmmword ptr [rip + 0x123c0c6]
0000000142050d1a  440f584c2450         addps    xmm9, xmmword ptr [rsp + 0x50]
0000000142050d20  eb1a                 jmp      0x142050d3c
0000000142050d22  440f105660           movups   xmm10, xmmword ptr [rsi + 0x60]
0000000142050d27  440f107670           movups   xmm14, xmmword ptr [rsi + 0x70]
0000000142050d2c  440f10be80000000     movups   xmm15, xmmword ptr [rsi + 0x80]
0000000142050d34  440f108e90000000     movups   xmm9, xmmword ptr [rsi + 0x90]
0000000142050d3c  0f108fb0000000       movups   xmm1, xmmword ptr [rdi + 0xb0]
0000000142050d43  0f28d1               movaps   xmm2, xmm1
0000000142050d46  440f29542420         movaps   xmmword ptr [rsp + 0x20], xmm10
0000000142050d4c  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000142050d50  0f28c1               movaps   xmm0, xmm1
0000000142050d53  0fc6c100             shufps   xmm0, xmm1, 0
0000000142050d57  410f59d6             mulps    xmm2, xmm14
0000000142050d5b  410f59c2             mulps    xmm0, xmm10
0000000142050d5f  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142050d63  410f59cf             mulps    xmm1, xmm15
0000000142050d67  0f58d0               addps    xmm2, xmm0
0000000142050d6a  0f58d1               addps    xmm2, xmm1
0000000142050d6d  410f58d1             addps    xmm2, xmm9
0000000142050d71  0f1197b0000000       movups   xmmword ptr [rdi + 0xb0], xmm2
0000000142050d78  c787bc0000000000803f mov      dword ptr [rdi + 0xbc], 0x3f800000
0000000142050d82  0f108fc0000000       movups   xmm1, xmmword ptr [rdi + 0xc0]
0000000142050d89  0f28d1               movaps   xmm2, xmm1
0000000142050d8c  0f28c1               movaps   xmm0, xmm1
0000000142050d8f  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000142050d93  0fc6c100             shufps   xmm0, xmm1, 0
0000000142050d97  410f59d6             mulps    xmm2, xmm14
0000000142050d9b  410f59c2             mulps    xmm0, xmm10
0000000142050d9f  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142050da3  410f59cf             mulps    xmm1, xmm15
0000000142050da7  0f58d0               addps    xmm2, xmm0
0000000142050daa  0f58d1               addps    xmm2, xmm1
0000000142050dad  410f58d1             addps    xmm2, xmm9
0000000142050db1  0f1197c0000000       movups   xmmword ptr [rdi + 0xc0], xmm2
0000000142050db8  c787cc0000000000803f mov      dword ptr [rdi + 0xcc], 0x3f800000
0000000142050dc2  0f108fd0000000       movups   xmm1, xmmword ptr [rdi + 0xd0]
0000000142050dc9  0f28d1               movaps   xmm2, xmm1
0000000142050dcc  0f28c1               movaps   xmm0, xmm1
0000000142050dcf  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000142050dd3  0fc6c100             shufps   xmm0, xmm1, 0
0000000142050dd7  410f59d6             mulps    xmm2, xmm14
0000000142050ddb  410f59c2             mulps    xmm0, xmm10
0000000142050ddf  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142050de3  410f59cf             mulps    xmm1, xmm15
0000000142050de7  0f58d0               addps    xmm2, xmm0
0000000142050dea  0f58d1               addps    xmm2, xmm1
0000000142050ded  410f58d1             addps    xmm2, xmm9
0000000142050df1  0f1197d0000000       movups   xmmword ptr [rdi + 0xd0], xmm2
0000000142050df8  c787dc0000000000803f mov      dword ptr [rdi + 0xdc], 0x3f800000
0000000142050e02  0f108fe0000000       movups   xmm1, xmmword ptr [rdi + 0xe0]
0000000142050e09  0f28d1               movaps   xmm2, xmm1
0000000142050e0c  0f28c1               movaps   xmm0, xmm1
0000000142050e0f  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000142050e13  0fc6c100             shufps   xmm0, xmm1, 0
0000000142050e17  410f59d6             mulps    xmm2, xmm14
0000000142050e1b  410f59c2             mulps    xmm0, xmm10
0000000142050e1f  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142050e23  410f59cf             mulps    xmm1, xmm15
0000000142050e27  0f58d0               addps    xmm2, xmm0
0000000142050e2a  0f58d1               addps    xmm2, xmm1
0000000142050e2d  410f58d1             addps    xmm2, xmm9
0000000142050e31  0f1197e0000000       movups   xmmword ptr [rdi + 0xe0], xmm2
0000000142050e38  c787ec0000000000803f mov      dword ptr [rdi + 0xec], 0x3f800000
0000000142050e42  0f108ff0000000       movups   xmm1, xmmword ptr [rdi + 0xf0]
0000000142050e49  0f28d1               movaps   xmm2, xmm1
0000000142050e4c  0f28c1               movaps   xmm0, xmm1
0000000142050e4f  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000142050e53  0fc6c100             shufps   xmm0, xmm1, 0
0000000142050e57  410f59d6             mulps    xmm2, xmm14
0000000142050e5b  410f59c2             mulps    xmm0, xmm10
0000000142050e5f  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142050e63  410f59cf             mulps    xmm1, xmm15
0000000142050e67  0f58d0               addps    xmm2, xmm0
0000000142050e6a  0f58d1               addps    xmm2, xmm1
0000000142050e6d  410f58d1             addps    xmm2, xmm9
0000000142050e71  0f1197f0000000       movups   xmmword ptr [rdi + 0xf0], xmm2
0000000142050e78  c787fc0000000000803f mov      dword ptr [rdi + 0xfc], 0x3f800000
0000000142050e82  0f108f00010000       movups   xmm1, xmmword ptr [rdi + 0x100]
0000000142050e89  0f28d1               movaps   xmm2, xmm1
0000000142050e8c  0f28c1               movaps   xmm0, xmm1
0000000142050e8f  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000142050e93  0fc6c100             shufps   xmm0, xmm1, 0
0000000142050e97  410f59d6             mulps    xmm2, xmm14
0000000142050e9b  410f59c2             mulps    xmm0, xmm10
0000000142050e9f  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142050ea3  410f59cf             mulps    xmm1, xmm15
0000000142050ea7  0f58d0               addps    xmm2, xmm0
0000000142050eaa  0f58d1               addps    xmm2, xmm1
0000000142050ead  410f58d1             addps    xmm2, xmm9
0000000142050eb1  0f119700010000       movups   xmmword ptr [rdi + 0x100], xmm2
0000000142050eb8  c7870c0100000000803f mov      dword ptr [rdi + 0x10c], 0x3f800000
0000000142050ec2  0f108f10010000       movups   xmm1, xmmword ptr [rdi + 0x110]
0000000142050ec9  0f28d1               movaps   xmm2, xmm1
0000000142050ecc  0f28c1               movaps   xmm0, xmm1
0000000142050ecf  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000142050ed3  0fc6c100             shufps   xmm0, xmm1, 0
0000000142050ed7  410f59d6             mulps    xmm2, xmm14
0000000142050edb  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142050edf  410f59cf             mulps    xmm1, xmm15
0000000142050ee3  410f59c2             mulps    xmm0, xmm10
0000000142050ee7  0f58d0               addps    xmm2, xmm0
0000000142050eea  0f58d1               addps    xmm2, xmm1
0000000142050eed  410f58d1             addps    xmm2, xmm9
0000000142050ef1  0f119710010000       movups   xmmword ptr [rdi + 0x110], xmm2
0000000142050ef8  c7871c0100000000803f mov      dword ptr [rdi + 0x11c], 0x3f800000
0000000142050f02  0f108f20010000       movups   xmm1, xmmword ptr [rdi + 0x120]
0000000142050f09  0f28d1               movaps   xmm2, xmm1
0000000142050f0c  0f28c1               movaps   xmm0, xmm1
0000000142050f0f  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000142050f13  0fc6c100             shufps   xmm0, xmm1, 0
0000000142050f17  410f59d6             mulps    xmm2, xmm14
0000000142050f1b  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142050f1f  410f59cf             mulps    xmm1, xmm15
0000000142050f23  410f59c2             mulps    xmm0, xmm10
0000000142050f27  0f58d0               addps    xmm2, xmm0
0000000142050f2a  0f58d1               addps    xmm2, xmm1
0000000142050f2d  410f58d1             addps    xmm2, xmm9
0000000142050f31  0f119720010000       movups   xmmword ptr [rdi + 0x120], xmm2
0000000142050f38  c7872c0100000000803f mov      dword ptr [rdi + 0x12c], 0x3f800000
0000000142050f42  0f104f50             movups   xmm1, xmmword ptr [rdi + 0x50]
0000000142050f46  0f28d1               movaps   xmm2, xmm1
0000000142050f49  0f28c1               movaps   xmm0, xmm1
0000000142050f4c  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000142050f50  0fc6c100             shufps   xmm0, xmm1, 0
0000000142050f54  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142050f58  410f59cf             mulps    xmm1, xmm15
0000000142050f5c  410f59c2             mulps    xmm0, xmm10
0000000142050f60  410f59d6             mulps    xmm2, xmm14
0000000142050f64  0f58d0               addps    xmm2, xmm0
0000000142050f67  0f58d1               addps    xmm2, xmm1
0000000142050f6a  0f115750             movups   xmmword ptr [rdi + 0x50], xmm2
0000000142050f6e  0f5997f0000000       mulps    xmm2, xmmword ptr [rdi + 0xf0]
0000000142050f75  0f28ca               movaps   xmm1, xmm2
0000000142050f78  0f28c2               movaps   xmm0, xmm2
0000000142050f7b  0fc6ca55             shufps   xmm1, xmm2, 0x55
0000000142050f7f  0fc6c200             shufps   xmm0, xmm2, 0
0000000142050f83  0f58c8               addps    xmm1, xmm0
0000000142050f86  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000142050f8a  0f58ca               addps    xmm1, xmm2
0000000142050f8d  410f57cb             xorps    xmm1, xmm11
0000000142050f91  f30f114f5c           movss    dword ptr [rdi + 0x5c], xmm1
0000000142050f96  0f105760             movups   xmm2, xmmword ptr [rdi + 0x60]
0000000142050f9a  0f28da               movaps   xmm3, xmm2
0000000142050f9d  0f28c2               movaps   xmm0, xmm2
0000000142050fa0  0fc6da55             shufps   xmm3, xmm2, 0x55
0000000142050fa4  0fc6c200             shufps   xmm0, xmm2, 0
0000000142050fa8  410f59de             mulps    xmm3, xmm14
0000000142050fac  410f59c2             mulps    xmm0, xmm10
0000000142050fb0  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000142050fb4  410f59d7             mulps    xmm2, xmm15
0000000142050fb8  0f58d8               addps    xmm3, xmm0
0000000142050fbb  0f58da               addps    xmm3, xmm2
0000000142050fbe  0f115f60             movups   xmmword ptr [rdi + 0x60], xmm3
0000000142050fc2  0f599f00010000       mulps    xmm3, xmmword ptr [rdi + 0x100]
0000000142050fc9  0f28cb               movaps   xmm1, xmm3
0000000142050fcc  0f28c3               movaps   xmm0, xmm3
0000000142050fcf  0fc6cb55             shufps   xmm1, xmm3, 0x55
0000000142050fd3  0fc6c300             shufps   xmm0, xmm3, 0
0000000142050fd7  0fc6dbaa             shufps   xmm3, xmm3, 0xaa
0000000142050fdb  0f58c8               addps    xmm1, xmm0
0000000142050fde  0f58cb               addps    xmm1, xmm3
0000000142050fe1  410f57cb             xorps    xmm1, xmm11
0000000142050fe5  f30f114f6c           movss    dword ptr [rdi + 0x6c], xmm1
0000000142050fea  0f105770             movups   xmm2, xmmword ptr [rdi + 0x70]
0000000142050fee  0f28da               movaps   xmm3, xmm2
0000000142050ff1  0f28c2               movaps   xmm0, xmm2
0000000142050ff4  0fc6da55             shufps   xmm3, xmm2, 0x55
0000000142050ff8  410f59de             mulps    xmm3, xmm14
0000000142050ffc  0fc6c200             shufps   xmm0, xmm2, 0
0000000142051000  410f59c2             mulps    xmm0, xmm10
0000000142051004  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000142051008  410f59d7             mulps    xmm2, xmm15
000000014205100c  0f58d8               addps    xmm3, xmm0
000000014205100f  0f58da               addps    xmm3, xmm2
0000000142051012  0f115f70             movups   xmmword ptr [rdi + 0x70], xmm3
0000000142051016  0f599fc0000000       mulps    xmm3, xmmword ptr [rdi + 0xc0]
000000014205101d  0f28cb               movaps   xmm1, xmm3
0000000142051020  0f28c3               movaps   xmm0, xmm3
0000000142051023  0fc6cb55             shufps   xmm1, xmm3, 0x55
0000000142051027  0fc6c300             shufps   xmm0, xmm3, 0
000000014205102b  0f58c8               addps    xmm1, xmm0
000000014205102e  0fc6dbaa             shufps   xmm3, xmm3, 0xaa
0000000142051032  0f58cb               addps    xmm1, xmm3
0000000142051035  410f57cb             xorps    xmm1, xmm11
0000000142051039  f30f114f7c           movss    dword ptr [rdi + 0x7c], xmm1
000000014205103e  0f109780000000       movups   xmm2, xmmword ptr [rdi + 0x80]
0000000142051045  0f28da               movaps   xmm3, xmm2
0000000142051048  0f28c2               movaps   xmm0, xmm2
000000014205104b  0fc6da55             shufps   xmm3, xmm2, 0x55
000000014205104f  0fc6c200             shufps   xmm0, xmm2, 0
0000000142051053  410f59de             mulps    xmm3, xmm14
0000000142051057  410f59c2             mulps    xmm0, xmm10
000000014205105b  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
000000014205105f  410f59d7             mulps    xmm2, xmm15
0000000142051063  0f58d8               addps    xmm3, xmm0
0000000142051066  0f58da               addps    xmm3, xmm2
0000000142051069  0f119f80000000       movups   xmmword ptr [rdi + 0x80], xmm3
0000000142051070  0f599fb0000000       mulps    xmm3, xmmword ptr [rdi + 0xb0]
0000000142051077  0f28cb               movaps   xmm1, xmm3
000000014205107a  0f28c3               movaps   xmm0, xmm3
000000014205107d  0fc6cb55             shufps   xmm1, xmm3, 0x55
0000000142051081  0fc6c300             shufps   xmm0, xmm3, 0
0000000142051085  0f58c8               addps    xmm1, xmm0
0000000142051088  0fc6dbaa             shufps   xmm3, xmm3, 0xaa
000000014205108c  0f58cb               addps    xmm1, xmm3
000000014205108f  410f57cb             xorps    xmm1, xmm11
0000000142051093  f30f118f8c000000     movss    dword ptr [rdi + 0x8c], xmm1
000000014205109b  0f109790000000       movups   xmm2, xmmword ptr [rdi + 0x90]
00000001420510a2  0f28da               movaps   xmm3, xmm2
00000001420510a5  0f28c2               movaps   xmm0, xmm2
00000001420510a8  0fc6da55             shufps   xmm3, xmm2, 0x55
00000001420510ac  0fc6c200             shufps   xmm0, xmm2, 0
00000001420510b0  410f59de             mulps    xmm3, xmm14
00000001420510b4  410f59c2             mulps    xmm0, xmm10
00000001420510b8  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
00000001420510bc  410f59d7             mulps    xmm2, xmm15
00000001420510c0  0f58d8               addps    xmm3, xmm0
00000001420510c3  0f58da               addps    xmm3, xmm2
00000001420510c6  0f119f90000000       movups   xmmword ptr [rdi + 0x90], xmm3
00000001420510cd  0f599ff0000000       mulps    xmm3, xmmword ptr [rdi + 0xf0]
00000001420510d4  0f28cb               movaps   xmm1, xmm3
00000001420510d7  0f28c3               movaps   xmm0, xmm3
00000001420510da  0fc6cb55             shufps   xmm1, xmm3, 0x55
00000001420510de  0fc6c300             shufps   xmm0, xmm3, 0
00000001420510e2  0f58c8               addps    xmm1, xmm0
00000001420510e5  0fc6dbaa             shufps   xmm3, xmm3, 0xaa
00000001420510e9  0f58cb               addps    xmm1, xmm3
00000001420510ec  410f57cb             xorps    xmm1, xmm11
00000001420510f0  f30f118f9c000000     movss    dword ptr [rdi + 0x9c], xmm1
00000001420510f8  0f1097a0000000       movups   xmm2, xmmword ptr [rdi + 0xa0]
00000001420510ff  0f28da               movaps   xmm3, xmm2
0000000142051102  0f28c2               movaps   xmm0, xmm2
0000000142051105  0fc6da55             shufps   xmm3, xmm2, 0x55
0000000142051109  0fc6c200             shufps   xmm0, xmm2, 0
000000014205110d  410f59de             mulps    xmm3, xmm14
0000000142051111  410f59c2             mulps    xmm0, xmm10
0000000142051115  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000142051119  410f59d7             mulps    xmm2, xmm15
000000014205111d  0f58d8               addps    xmm3, xmm0
0000000142051120  0f58da               addps    xmm3, xmm2
0000000142051123  0f119fa0000000       movups   xmmword ptr [rdi + 0xa0], xmm3
000000014205112a  0f599f20010000       mulps    xmm3, xmmword ptr [rdi + 0x120]
0000000142051131  0f28cb               movaps   xmm1, xmm3
0000000142051134  0f28c3               movaps   xmm0, xmm3
0000000142051137  0fc6cb55             shufps   xmm1, xmm3, 0x55
000000014205113b  0fc6c300             shufps   xmm0, xmm3, 0
000000014205113f  0f58c8               addps    xmm1, xmm0
0000000142051142  0fc6dbaa             shufps   xmm3, xmm3, 0xaa
0000000142051146  0f58cb               addps    xmm1, xmm3
0000000142051149  488bb42418010000     mov      rsi, qword ptr [rsp + 0x118]
0000000142051151  410f57cb             xorps    xmm1, xmm11
0000000142051155  f30f118fac000000     movss    dword ptr [rdi + 0xac], xmm1
000000014205115d  488b4520             mov      rax, qword ptr [rbp + 0x20]
0000000142051161  0f105030             movups   xmm2, xmmword ptr [rax + 0x30]
0000000142051165  0f115740             movups   xmmword ptr [rdi + 0x40], xmm2
0000000142051169  0f59d2               mulps    xmm2, xmm2
000000014205116c  0f28ca               movaps   xmm1, xmm2
000000014205116f  0f28c2               movaps   xmm0, xmm2
0000000142051172  0fc6c200             shufps   xmm0, xmm2, 0
0000000142051176  0fc6ca55             shufps   xmm1, xmm2, 0x55
000000014205117a  0f58c1               addps    xmm0, xmm1
000000014205117d  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000142051181  0f58c2               addps    xmm0, xmm2
0000000142051184  0f28c0               movaps   xmm0, xmm0
0000000142051187  0f54056299f200       andps    xmm0, xmmword ptr [rip + 0xf29962]
000000014205118e  0f2f05eb05f300       comiss   xmm0, dword ptr [rip + 0xf305eb]
0000000142051195  0f8679020000         jbe      0x142051414
000000014205119b  488b4520             mov      rax, qword ptr [rbp + 0x20]
000000014205119f  0f105840             movups   xmm3, xmmword ptr [rax + 0x40]
00000001420511a3  0f28cb               movaps   xmm1, xmm3
00000001420511a6  0f28e3               movaps   xmm4, xmm3
00000001420511a9  0f58cb               addps    xmm1, xmm3
00000001420511ac  0fc6e341             shufps   xmm4, xmm3, 0x41
00000001420511b0  0f28c1               movaps   xmm0, xmm1
00000001420511b3  0f28d1               movaps   xmm2, xmm1
00000001420511b6  0fc6c1a5             shufps   xmm0, xmm1, 0xa5
00000001420511ba  0f59e0               mulps    xmm4, xmm0
00000001420511bd  0f28c3               movaps   xmm0, xmm3
00000001420511c0  0fc6c3fe             shufps   xmm0, xmm3, 0xfe
00000001420511c4  0fc6d11a             shufps   xmm2, xmm1, 0x1a
00000001420511c8  0f59d0               mulps    xmm2, xmm0
00000001420511cb  0fc6c900             shufps   xmm1, xmm1, 0
00000001420511cf  0f28f4               movaps   xmm6, xmm4
00000001420511d2  0fc6db00             shufps   xmm3, xmm3, 0
00000001420511d6  0f28ec               movaps   xmm5, xmm4
00000001420511d9  0f59d9               mulps    xmm3, xmm1
00000001420511dc  0f28cc               movaps   xmm1, xmm4
00000001420511df  0f570d2a989c01       xorps    xmm1, xmmword ptr [rip + 0x19c982a]
00000001420511e6  0f28c2               movaps   xmm0, xmm2
00000001420511e9  0f570530989c01       xorps    xmm0, xmmword ptr [rip + 0x19c9830]
00000001420511f0  0f5cc8               subps    xmm1, xmm0
00000001420511f3  0f28c2               movaps   xmm0, xmm2
00000001420511f6  0fc6c231             shufps   xmm0, xmm2, 0x31
00000001420511fa  0fc6f30d             shufps   xmm6, xmm3, 0xd
00000001420511fe  0fc6eb0e             shufps   xmm5, xmm3, 0xe
0000000142051202  0fc6f618             shufps   xmm6, xmm6, 0x18
0000000142051206  0f580db3bb2301       addps    xmm1, xmmword ptr [rip + 0x123bbb3]
000000014205120d  0fc6d40e             shufps   xmm2, xmm4, 0xe
0000000142051211  0f110f               movups   xmmword ptr [rdi], xmm1
0000000142051214  0f28d9               movaps   xmm3, xmm1
0000000142051217  0f570512989c01       xorps    xmm0, xmmword ptr [rip + 0x19c9812]
000000014205121e  0f5735fb979c01       xorps    xmm6, xmmword ptr [rip + 0x19c97fb]
0000000142051225  0f5cf0               subps    xmm6, xmm0
0000000142051228  0fc6d9aa             shufps   xmm3, xmm1, 0xaa
000000014205122c  410f59df             mulps    xmm3, xmm15
0000000142051230  0f583599bb2301       addps    xmm6, xmmword ptr [rip + 0x123bb99]
0000000142051237  0f117710             movups   xmmword ptr [rdi + 0x10], xmm6
000000014205123b  440f28de             movaps   xmm11, xmm6
000000014205123f  0f572dea979c01       xorps    xmm5, xmmword ptr [rip + 0x19c97ea]
0000000142051246  0f5715c3979c01       xorps    xmm2, xmmword ptr [rip + 0x19c97c3]
000000014205124d  440fc6deaa           shufps   xmm11, xmm6, 0xaa
0000000142051252  0f5cea               subps    xmm5, xmm2
0000000142051255  450f59df             mulps    xmm11, xmm15
0000000142051259  0f582d80bb2301       addps    xmm5, xmmword ptr [rip + 0x123bb80]
0000000142051260  0f116f20             movups   xmmword ptr [rdi + 0x20], xmm5
0000000142051264  0f2805d5ba2301       movaps   xmm0, xmmword ptr [rip + 0x123bad5]
000000014205126b  0f114730             movups   xmmword ptr [rdi + 0x30], xmm0
000000014205126f  0f28c1               movaps   xmm0, xmm1
0000000142051272  488b4520             mov      rax, qword ptr [rbp + 0x20]
0000000142051276  0fc6c155             shufps   xmm0, xmm1, 0x55
000000014205127a  410f59c6             mulps    xmm0, xmm14
000000014205127e  0f105020             movups   xmm2, xmmword ptr [rax + 0x20]
0000000142051282  0fc6c900             shufps   xmm1, xmm1, 0
0000000142051286  440f28e2             movaps   xmm12, xmm2
000000014205128a  410f59ca             mulps    xmm1, xmm10
000000014205128e  0f58d8               addps    xmm3, xmm0
0000000142051291  440fc6e2aa           shufps   xmm12, xmm2, 0xaa
0000000142051296  0f28c6               movaps   xmm0, xmm6
0000000142051299  450f59e7             mulps    xmm12, xmm15
000000014205129d  0fc6c655             shufps   xmm0, xmm6, 0x55
00000001420512a1  410f59c6             mulps    xmm0, xmm14
00000001420512a5  0fc6f600             shufps   xmm6, xmm6, 0
00000001420512a9  0f58d9               addps    xmm3, xmm1
00000001420512ac  410f59f2             mulps    xmm6, xmm10
00000001420512b0  440f28d5             movaps   xmm10, xmm5
00000001420512b4  440f58d8             addps    xmm11, xmm0
00000001420512b8  440fc6d5aa           shufps   xmm10, xmm5, 0xaa
00000001420512bd  0f28c5               movaps   xmm0, xmm5
00000001420512c0  450f59d7             mulps    xmm10, xmm15
00000001420512c4  0fc6c555             shufps   xmm0, xmm5, 0x55
00000001420512c8  410f59c6             mulps    xmm0, xmm14
00000001420512cc  0fc6ed00             shufps   xmm5, xmm5, 0
00000001420512d0  440f58de             addps    xmm11, xmm6
00000001420512d4  0f596c2420           mulps    xmm5, xmmword ptr [rsp + 0x20]
00000001420512d9  440f58d0             addps    xmm10, xmm0
00000001420512dd  0f28c2               movaps   xmm0, xmm2
00000001420512e0  0fc6c255             shufps   xmm0, xmm2, 0x55
00000001420512e4  440f58d5             addps    xmm10, xmm5
00000001420512e8  0f111f               movups   xmmword ptr [rdi], xmm3
00000001420512eb  0f28f3               movaps   xmm6, xmm3
00000001420512ee  410f59c6             mulps    xmm0, xmm14
00000001420512f2  450f28c2             movaps   xmm8, xmm10
00000001420512f6  0fc6d200             shufps   xmm2, xmm2, 0
00000001420512fa  410f28fb             movaps   xmm7, xmm11
00000001420512fe  0f59542420           mulps    xmm2, xmmword ptr [rsp + 0x20]
0000000142051303  440f58e0             addps    xmm12, xmm0
0000000142051307  440f115720           movups   xmmword ptr [rdi + 0x20], xmm10
000000014205130c  440f115f10           movups   xmmword ptr [rdi + 0x10], xmm11
0000000142051311  0fc6f3d2             shufps   xmm6, xmm3, 0xd2
0000000142051315  410f58d1             addps    xmm2, xmm9
0000000142051319  450fc6c2c9           shufps   xmm8, xmm10, 0xc9
000000014205131e  440f28cb             movaps   xmm9, xmm3
0000000142051322  410fc6fbc9           shufps   xmm7, xmm11, 0xc9
0000000142051327  440fc6cbc9           shufps   xmm9, xmm3, 0xc9
000000014205132c  410f28c0             movaps   xmm0, xmm8
0000000142051330  450fc6d2d2           shufps   xmm10, xmm10, 0xd2
0000000142051335  450fc6dbd2           shufps   xmm11, xmm11, 0xd2
000000014205133a  410f28e2             movaps   xmm4, xmm10
000000014205133e  440f58e2             addps    xmm12, xmm2
0000000142051342  410f59c3             mulps    xmm0, xmm11
0000000142051346  450f59d1             mulps    xmm10, xmm9
000000014205134a  440f59c6             mulps    xmm8, xmm6
000000014205134e  440f116730           movups   xmmword ptr [rdi + 0x30], xmm12
0000000142051353  0f59e7               mulps    xmm4, xmm7
0000000142051356  450f59cb             mulps    xmm9, xmm11
000000014205135a  450f5cc2             subps    xmm8, xmm10
000000014205135e  0f59f7               mulps    xmm6, xmm7
0000000142051361  0f5ce0               subps    xmm4, xmm0
0000000142051364  440f5cce             subps    xmm9, xmm6
0000000142051368  0f28cc               movaps   xmm1, xmm4
000000014205136b  0f59cb               mulps    xmm1, xmm3
000000014205136e  0f281debc53101       movaps   xmm3, xmmword ptr [rip + 0x131c5eb]
0000000142051375  0f28d1               movaps   xmm2, xmm1
0000000142051378  0f28c1               movaps   xmm0, xmm1
000000014205137b  0fc6c100             shufps   xmm0, xmm1, 0
000000014205137f  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000142051383  0f58d0               addps    xmm2, xmm0
0000000142051386  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
000000014205138a  0f58d1               addps    xmm2, xmm1
000000014205138d  0f53ca               rcpps    xmm1, xmm2
0000000142051390  0f28c1               movaps   xmm0, xmm1
0000000142051393  0f59c2               mulps    xmm0, xmm2
0000000142051396  0f5cd8               subps    xmm3, xmm0
0000000142051399  410f28c4             movaps   xmm0, xmm12
000000014205139d  410fc6c400           shufps   xmm0, xmm12, 0
00000001420513a2  0f59d9               mulps    xmm3, xmm1
00000001420513a5  410f28cc             movaps   xmm1, xmm12
00000001420513a9  410fc6cc55           shufps   xmm1, xmm12, 0x55
00000001420513ae  450fc6e4aa           shufps   xmm12, xmm12, 0xaa
00000001420513b3  440f59c3             mulps    xmm8, xmm3
00000001420513b7  0f28eb               movaps   xmm5, xmm3
00000001420513ba  440f59cb             mulps    xmm9, xmm3
00000001420513be  0f59ec               mulps    xmm5, xmm4
00000001420513c1  0f28dd               movaps   xmm3, xmm5
00000001420513c4  0f28d5               movaps   xmm2, xmm5
00000001420513c7  410fc6d800           shufps   xmm3, xmm8, 0
00000001420513cc  410fc6d908           shufps   xmm3, xmm9, 8
00000001420513d1  410fc6d055           shufps   xmm2, xmm8, 0x55
00000001420513d6  410fc6d158           shufps   xmm2, xmm9, 0x58
00000001420513db  0f59ca               mulps    xmm1, xmm2
00000001420513de  0f59c3               mulps    xmm0, xmm3
00000001420513e1  410fc6e8aa           shufps   xmm5, xmm8, 0xaa
00000001420513e6  410fc6e9a8           shufps   xmm5, xmm9, 0xa8
00000001420513eb  440f59e5             mulps    xmm12, xmm5
00000001420513ef  0f58c8               addps    xmm1, xmm0
00000001420513f2  410f58cc             addps    xmm1, xmm12
00000001420513f6  0f570d53b92301       xorps    xmm1, xmmword ptr [rip + 0x123b953]
00000001420513fd  0f114f30             movups   xmmword ptr [rdi + 0x30], xmm1
0000000142051401  0f111f               movups   xmmword ptr [rdi], xmm3
0000000142051404  0f115710             movups   xmmword ptr [rdi + 0x10], xmm2
0000000142051408  0f116f20             movups   xmmword ptr [rdi + 0x20], xmm5
000000014205140c  f3440f116f4c         movss    dword ptr [rdi + 0x4c], xmm13
0000000142051412  eb38                 jmp      0x14205144c
0000000142051414  0f2805a5b92301       movaps   xmm0, xmmword ptr [rip + 0x123b9a5]
000000014205141b  0f1107               movups   xmmword ptr [rdi], xmm0
000000014205141e  0f280dabb92301       movaps   xmm1, xmmword ptr [rip + 0x123b9ab]
0000000142051425  0f114f10             movups   xmmword ptr [rdi + 0x10], xmm1
0000000142051429  0f2805b0b92301       movaps   xmm0, xmmword ptr [rip + 0x123b9b0]
0000000142051430  0f114720             movups   xmmword ptr [rdi + 0x20], xmm0
0000000142051434  0f280db5b92301       movaps   xmm1, xmmword ptr [rip + 0x123b9b5]
000000014205143b  f30f1005f53cf300     movss    xmm0, dword ptr [rip + 0xf33cf5]
0000000142051443  0f114f30             movups   xmmword ptr [rdi + 0x30], xmm1
0000000142051447  f30f11474c           movss    dword ptr [rdi + 0x4c], xmm0
000000014205144c  440f28a42490000000   movaps   xmm12, xmmword ptr [rsp + 0x90]
0000000142051455  4c8d9c2400010000     lea      r11, [rsp + 0x100]
000000014205145d  498b6b20             mov      rbp, qword ptr [r11 + 0x20]
0000000142051461  410f2873f0           movaps   xmm6, xmmword ptr [r11 - 0x10]
0000000142051466  410f287be0           movaps   xmm7, xmmword ptr [r11 - 0x20]
000000014205146b  450f2843d0           movaps   xmm8, xmmword ptr [r11 - 0x30]
0000000142051470  450f284bc0           movaps   xmm9, xmmword ptr [r11 - 0x40]
0000000142051475  450f2853b0           movaps   xmm10, xmmword ptr [r11 - 0x50]
000000014205147a  450f285ba0           movaps   xmm11, xmmword ptr [r11 - 0x60]
000000014205147f  450f286b80           movaps   xmm13, xmmword ptr [r11 - 0x80]
0000000142051484  440f28742470         movaps   xmm14, xmmword ptr [rsp + 0x70]
000000014205148a  440f287c2460         movaps   xmm15, xmmword ptr [rsp + 0x60]
0000000142051490  498be3               mov      rsp, r11
0000000142051493  5f                   pop      rdi
0000000142051494  c3                   ret      
