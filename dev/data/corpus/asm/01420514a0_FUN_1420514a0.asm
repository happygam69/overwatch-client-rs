; 0x1420514a0..0x142052681 linear .pdata disassembly
00000001420514a0  488bc4               mov      rax, rsp
00000001420514a3  48895808             mov      qword ptr [rax + 8], rbx
00000001420514a7  48897020             mov      qword ptr [rax + 0x20], rsi
00000001420514ab  57                   push     rdi
00000001420514ac  4881ec00020000       sub      rsp, 0x200
00000001420514b3  4883ba9802000000     cmp      qword ptr [rdx + 0x298], 0
00000001420514bb  498bd8               mov      rbx, r8
00000001420514be  660f6f1d8ae90b01     movdqa   xmm3, xmmword ptr [rip + 0x10be98a]
00000001420514c6  488bfa               mov      rdi, rdx
00000001420514c9  0f2970e8             movaps   xmmword ptr [rax - 0x18], xmm6
00000001420514cd  488bf1               mov      rsi, rcx
00000001420514d0  0f2978d8             movaps   xmmword ptr [rax - 0x28], xmm7
00000001420514d4  440f2940c8           movaps   xmmword ptr [rax - 0x38], xmm8
00000001420514d9  440f2948b8           movaps   xmmword ptr [rax - 0x48], xmm9
00000001420514de  440f2950a8           movaps   xmmword ptr [rax - 0x58], xmm10
00000001420514e3  440f295898           movaps   xmmword ptr [rax - 0x68], xmm11
00000001420514e8  440f296088           movaps   xmmword ptr [rax - 0x78], xmm12
00000001420514ed  440f29a878ffffff     movaps   xmmword ptr [rax - 0x88], xmm13
00000001420514f5  440f29b068ffffff     movaps   xmmword ptr [rax - 0x98], xmm14
00000001420514fd  440f29b858ffffff     movaps   xmmword ptr [rax - 0xa8], xmm15
0000000142051505  488b4120             mov      rax, qword ptr [rcx + 0x20]
0000000142051509  c744244000000000     mov      dword ptr [rsp + 0x40], 0
0000000142051511  c744244800000000     mov      dword ptr [rsp + 0x48], 0
0000000142051519  48c744244c0000803f   mov      qword ptr [rsp + 0x4c], 0x3f800000
0000000142051522  f3440f10b08c000000   movss    xmm14, dword ptr [rax + 0x8c]
000000014205152b  f3440f593524aa2c01   mulss    xmm14, dword ptr [rip + 0x12caa24]
0000000142051534  c744245400000000     mov      dword ptr [rsp + 0x54], 0
000000014205153c  c744245c0000803f     mov      dword ptr [rsp + 0x5c], 0x3f800000
0000000142051544  410f28c6             movaps   xmm0, xmm14
0000000142051548  f3440f11742444       movss    dword ptr [rsp + 0x44], xmm14
000000014205154f  f30f588098000000     addss    xmm0, dword ptr [rax + 0x98]
0000000142051557  f30f58c0             addss    xmm0, xmm0
000000014205155b  f30f11442458         movss    dword ptr [rsp + 0x58], xmm0
0000000142051561  0f8451020000         je       0x1420517b8
0000000142051567  488d542470           lea      rdx, [rsp + 0x70]
000000014205156c  488bcf               mov      rcx, rdi
000000014205156f  e81c96faff           call     0x141ffab90
0000000142051574  0f10b7d0000000       movups   xmm6, xmmword ptr [rdi + 0xd0]
000000014205157b  f3440f105c247c       movss    xmm11, dword ptr [rsp + 0x7c]
0000000142051582  0f28ce               movaps   xmm1, xmm6
0000000142051585  f3440f10642470       movss    xmm12, dword ptr [rsp + 0x70]
000000014205158c  0f28d6               movaps   xmm2, xmm6
000000014205158f  f3440f104c2474       movss    xmm9, dword ptr [rsp + 0x74]
0000000142051596  410f28dc             movaps   xmm3, xmm12
000000014205159a  f3440f10542478       movss    xmm10, dword ptr [rsp + 0x78]
00000001420515a1  410f28fc             movaps   xmm7, xmm12
00000001420515a5  440f10aff0000000     movups   xmm13, xmmword ptr [rdi + 0xf0]
00000001420515ad  440f28c6             movaps   xmm8, xmm6
00000001420515b1  0fc6ffe1             shufps   xmm7, xmm7, 0xe1
00000001420515b5  0f28ee               movaps   xmm5, xmm6
00000001420515b8  f3410f10f9           movss    xmm7, xmm9
00000001420515bd  0fc6dbe1             shufps   xmm3, xmm3, 0xe1
00000001420515c1  0fc6ffc6             shufps   xmm7, xmm7, 0xc6
00000001420515c5  f3410f10d9           movss    xmm3, xmm9
00000001420515ca  f3410f10fa           movss    xmm7, xmm10
00000001420515cf  0fc6dbc6             shufps   xmm3, xmm3, 0xc6
00000001420515d3  0fc6ff27             shufps   xmm7, xmm7, 0x27
00000001420515d7  f3410f10da           movss    xmm3, xmm10
00000001420515dc  440fc6c6ff           shufps   xmm8, xmm6, 0xff
00000001420515e1  f3410f10fb           movss    xmm7, xmm11
00000001420515e6  0fc6cec9             shufps   xmm1, xmm6, 0xc9
00000001420515ea  450fc6e4e1           shufps   xmm12, xmm12, 0xe1
00000001420515ef  0fc6ff39             shufps   xmm7, xmm7, 0x39
00000001420515f3  f3450f10e1           movss    xmm12, xmm9
00000001420515f8  0f297c2420           movaps   xmmword ptr [rsp + 0x20], xmm7
00000001420515fd  0fc6ffff             shufps   xmm7, xmm7, 0xff
0000000142051601  0fc6db27             shufps   xmm3, xmm3, 0x27
0000000142051605  f3410f10db           movss    xmm3, xmm11
000000014205160a  0fc6d6d2             shufps   xmm2, xmm6, 0xd2
000000014205160e  0fc6db39             shufps   xmm3, xmm3, 0x39
0000000142051612  0f59eb               mulps    xmm5, xmm3
0000000142051615  0f28c3               movaps   xmm0, xmm3
0000000142051618  0fc6c3d2             shufps   xmm0, xmm3, 0xd2
000000014205161c  0f59c8               mulps    xmm1, xmm0
000000014205161f  0f28c3               movaps   xmm0, xmm3
0000000142051622  0fc6c3c9             shufps   xmm0, xmm3, 0xc9
0000000142051626  0f59d0               mulps    xmm2, xmm0
0000000142051629  410f28c0             movaps   xmm0, xmm8
000000014205162d  0f59c3               mulps    xmm0, xmm3
0000000142051630  440f59c7             mulps    xmm8, xmm7
0000000142051634  0f59f7               mulps    xmm6, xmm7
0000000142051637  0f5cd1               subps    xmm2, xmm1
000000014205163a  450fc6e4c6           shufps   xmm12, xmm12, 0xc6
000000014205163f  0f28cd               movaps   xmm1, xmm5
0000000142051642  f3450f10e2           movss    xmm12, xmm10
0000000142051647  0f295c2420           movaps   xmmword ptr [rsp + 0x20], xmm3
000000014205164c  0f281d9d939c01       movaps   xmm3, xmmword ptr [rip + 0x19c939d]
0000000142051653  410f28fd             movaps   xmm7, xmm13
0000000142051657  0f58c6               addps    xmm0, xmm6
000000014205165a  0fc6cd55             shufps   xmm1, xmm5, 0x55
000000014205165e  450fc6e427           shufps   xmm12, xmm12, 0x27
0000000142051663  f3450f10e3           movss    xmm12, xmm11
0000000142051668  410fc6fdd2           shufps   xmm7, xmm13, 0xd2
000000014205166d  450fc6e439           shufps   xmm12, xmm12, 0x39
0000000142051672  440f29642420         movaps   xmmword ptr [rsp + 0x20], xmm12
0000000142051678  0f58d0               addps    xmm2, xmm0
000000014205167b  0f28c5               movaps   xmm0, xmm5
000000014205167e  0fc6c500             shufps   xmm0, xmm5, 0
0000000142051682  0f58c8               addps    xmm1, xmm0
0000000142051685  0fc6edaa             shufps   xmm5, xmm5, 0xaa
0000000142051689  410f28c5             movaps   xmm0, xmm13
000000014205168d  410fc6c5c9           shufps   xmm0, xmm13, 0xc9
0000000142051692  0f55da               andnps   xmm3, xmm2
0000000142051695  0f58cd               addps    xmm1, xmm5
0000000142051698  440f5cc1             subps    xmm8, xmm1
000000014205169c  440f54054c939c01     andps    xmm8, xmmword ptr [rip + 0x19c934c]
00000001420516a4  410f56d8             orps     xmm3, xmm8
00000001420516a8  450f28c4             movaps   xmm8, xmm12
00000001420516ac  450fc6c4d2           shufps   xmm8, xmm12, 0xd2
00000001420516b1  410f59c0             mulps    xmm0, xmm8
00000001420516b5  450fc6e4c9           shufps   xmm12, xmm12, 0xc9
00000001420516ba  410f59fc             mulps    xmm7, xmm12
00000001420516be  0f5cf8               subps    xmm7, xmm0
00000001420516c1  410f28c3             movaps   xmm0, xmm11
00000001420516c5  0fc6c000             shufps   xmm0, xmm0, 0
00000001420516c9  410f59c5             mulps    xmm0, xmm13
00000001420516cd  0f28eb               movaps   xmm5, xmm3
00000001420516d0  0f58eb               addps    xmm5, xmm3
00000001420516d3  0f58f8               addps    xmm7, xmm0
00000001420516d6  0f28c3               movaps   xmm0, xmm3
00000001420516d9  0fc6c341             shufps   xmm0, xmm3, 0x41
00000001420516dd  0f28f5               movaps   xmm6, xmm5
00000001420516e0  0f28e5               movaps   xmm4, xmm5
00000001420516e3  0fc6e51a             shufps   xmm4, xmm5, 0x1a
00000001420516e7  0fc6f5a5             shufps   xmm6, xmm5, 0xa5
00000001420516eb  0f59f0               mulps    xmm6, xmm0
00000001420516ee  0f28d7               movaps   xmm2, xmm7
00000001420516f1  0fc6d7d2             shufps   xmm2, xmm7, 0xd2
00000001420516f5  0f28c3               movaps   xmm0, xmm3
00000001420516f8  0fc6c3fe             shufps   xmm0, xmm3, 0xfe
00000001420516fc  0f59e0               mulps    xmm4, xmm0
00000001420516ff  410f59d4             mulps    xmm2, xmm12
0000000142051703  440f28fe             movaps   xmm15, xmm6
0000000142051707  440f573d01939c01     xorps    xmm15, xmmword ptr [rip + 0x19c9301]
000000014205170f  440f28ce             movaps   xmm9, xmm6
0000000142051713  0f28c4               movaps   xmm0, xmm4
0000000142051716  0fc6db00             shufps   xmm3, xmm3, 0
000000014205171a  0f5705ff929c01       xorps    xmm0, xmmword ptr [rip + 0x19c92ff]
0000000142051721  440f28de             movaps   xmm11, xmm6
0000000142051725  440f5cf8             subps    xmm15, xmm0
0000000142051729  0fc6ffc9             shufps   xmm7, xmm7, 0xc9
000000014205172d  0f28c4               movaps   xmm0, xmm4
0000000142051730  410f59f8             mulps    xmm7, xmm8
0000000142051734  0fc6c431             shufps   xmm0, xmm4, 0x31
0000000142051738  0f5705f1929c01       xorps    xmm0, xmmword ptr [rip + 0x19c92f1]
000000014205173f  440f583d79b62301     addps    xmm15, xmmword ptr [rip + 0x123b679]
0000000142051747  0f5cd7               subps    xmm2, xmm7
000000014205174a  0fc6ed00             shufps   xmm5, xmm5, 0
000000014205174e  0f59eb               mulps    xmm5, xmm3
0000000142051751  660f6f1df7e60b01     movdqa   xmm3, xmmword ptr [rip + 0x10be6f7]
0000000142051759  0fc6e60e             shufps   xmm4, xmm6, 0xe
000000014205175d  0f59151cb62301       mulps    xmm2, xmmword ptr [rip + 0x123b61c]
0000000142051764  0f5725a5929c01       xorps    xmm4, xmmword ptr [rip + 0x19c92a5]
000000014205176b  440fc6cd0d           shufps   xmm9, xmm5, 0xd
0000000142051770  450fc6c918           shufps   xmm9, xmm9, 0x18
0000000142051775  440f570da3929c01     xorps    xmm9, xmmword ptr [rip + 0x19c92a3]
000000014205177d  410f58d5             addps    xmm2, xmm13
0000000142051781  440fc6dd0e           shufps   xmm11, xmm5, 0xe
0000000142051786  440f5cc8             subps    xmm9, xmm0
000000014205178a  440f571d9e929c01     xorps    xmm11, xmmword ptr [rip + 0x19c929e]
0000000142051792  440f5cdc             subps    xmm11, xmm4
0000000142051796  0f59942480000000     mulps    xmm2, xmmword ptr [rsp + 0x80]
000000014205179e  440f580d2ab62301     addps    xmm9, xmmword ptr [rip + 0x123b62a]
00000001420517a6  440f581d32b62301     addps    xmm11, xmmword ptr [rip + 0x123b632]
00000001420517ae  0f58942490000000     addps    xmm2, xmmword ptr [rsp + 0x90]
00000001420517b6  eb19                 jmp      0x1420517d1
00000001420517b8  0f109290000000       movups   xmm2, xmmword ptr [rdx + 0x90]
00000001420517bf  440f107a60           movups   xmm15, xmmword ptr [rdx + 0x60]
00000001420517c4  440f104a70           movups   xmm9, xmmword ptr [rdx + 0x70]
00000001420517c9  440f109a80000000     movups   xmm11, xmmword ptr [rdx + 0x80]
00000001420517d1  0f280d58b92301       movaps   xmm1, xmmword ptr [rip + 0x123b958]
00000001420517d8  0f280561b52301       movaps   xmm0, xmmword ptr [rip + 0x123b561]
00000001420517df  0f28e1               movaps   xmm4, xmm1
00000001420517e2  0f54c1               andps    xmm0, xmm1
00000001420517e5  48c744242400000000   mov      qword ptr [rsp + 0x24], 0
00000001420517ee  0f28e9               movaps   xmm5, xmm1
00000001420517f1  c744242c0000803f     mov      dword ptr [rsp + 0x2c], 0x3f800000
00000001420517f9  0f28f1               movaps   xmm6, xmm1
00000001420517fc  0f28f9               movaps   xmm7, xmm1
00000001420517ff  410f55e7             andnps   xmm4, xmm15
0000000142051803  410f55f3             andnps   xmm6, xmm11
0000000142051807  0f56e0               orps     xmm4, xmm0
000000014205180a  0f56f0               orps     xmm6, xmm0
000000014205180d  440f28db             movaps   xmm11, xmm3
0000000142051811  0f29a424b0000000     movaps   xmmword ptr [rsp + 0xb0], xmm4
0000000142051819  440fc6dbaa           shufps   xmm11, xmm3, 0xaa
000000014205181e  410f55e9             andnps   xmm5, xmm9
0000000142051822  0f56e8               orps     xmm5, xmm0
0000000142051825  440f59de             mulps    xmm11, xmm6
0000000142051829  0f280540b52301       movaps   xmm0, xmmword ptr [rip + 0x123b540]
0000000142051830  0f55fa               andnps   xmm7, xmm2
0000000142051833  0f54c1               andps    xmm0, xmm1
0000000142051836  0f29ac24a0000000     movaps   xmmword ptr [rsp + 0xa0], xmm5
000000014205183e  0f284c2420           movaps   xmm1, xmmword ptr [rsp + 0x20]
0000000142051843  0f56f8               orps     xmm7, xmm0
0000000142051846  f3410f10ce           movss    xmm1, xmm14
000000014205184b  0f29b424c0000000     movaps   xmmword ptr [rsp + 0xc0], xmm6
0000000142051853  440f28e1             movaps   xmm12, xmm1
0000000142051857  0f294c2420           movaps   xmmword ptr [rsp + 0x20], xmm1
000000014205185c  440fc6e1aa           shufps   xmm12, xmm1, 0xaa
0000000142051861  0f28c1               movaps   xmm0, xmm1
0000000142051864  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142051868  0f59c5               mulps    xmm0, xmm5
000000014205186b  0fc6c900             shufps   xmm1, xmm1, 0
000000014205186f  0f59cc               mulps    xmm1, xmm4
0000000142051872  440f59e6             mulps    xmm12, xmm6
0000000142051876  0f29bc24d0000000     movaps   xmmword ptr [rsp + 0xd0], xmm7
000000014205187e  440f58e0             addps    xmm12, xmm0
0000000142051882  440f58e1             addps    xmm12, xmm1
0000000142051886  0f284c2440           movaps   xmm1, xmmword ptr [rsp + 0x40]
000000014205188b  440f28f1             movaps   xmm14, xmm1
000000014205188f  0f28c1               movaps   xmm0, xmm1
0000000142051892  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142051896  0f59c5               mulps    xmm0, xmm5
0000000142051899  440fc6f1aa           shufps   xmm14, xmm1, 0xaa
000000014205189e  0fc6c900             shufps   xmm1, xmm1, 0
00000001420518a2  0f59cc               mulps    xmm1, xmm4
00000001420518a5  440f59f6             mulps    xmm14, xmm6
00000001420518a9  440f58f0             addps    xmm14, xmm0
00000001420518ad  440f58f1             addps    xmm14, xmm1
00000001420518b1  0f284c2450           movaps   xmm1, xmmword ptr [rsp + 0x50]
00000001420518b6  440f28f9             movaps   xmm15, xmm1
00000001420518ba  0f28c1               movaps   xmm0, xmm1
00000001420518bd  0fc6c155             shufps   xmm0, xmm1, 0x55
00000001420518c1  0f59c5               mulps    xmm0, xmm5
00000001420518c4  440fc6f9aa           shufps   xmm15, xmm1, 0xaa
00000001420518c9  410f28d6             movaps   xmm2, xmm14
00000001420518cd  440f59fe             mulps    xmm15, xmm6
00000001420518d1  0fc6c900             shufps   xmm1, xmm1, 0
00000001420518d5  0f59cc               mulps    xmm1, xmm4
00000001420518d8  440f58f8             addps    xmm15, xmm0
00000001420518dc  410fc6d6d2           shufps   xmm2, xmm14, 0xd2
00000001420518e1  0f28c3               movaps   xmm0, xmm3
00000001420518e4  0fc6c355             shufps   xmm0, xmm3, 0x55
00000001420518e8  0f59c5               mulps    xmm0, xmm5
00000001420518eb  410f28ec             movaps   xmm5, xmm12
00000001420518ef  0fc6db00             shufps   xmm3, xmm3, 0
00000001420518f3  440f58f9             addps    xmm15, xmm1
00000001420518f7  0f59dc               mulps    xmm3, xmm4
00000001420518fa  410f28e6             movaps   xmm4, xmm14
00000001420518fe  440f58d8             addps    xmm11, xmm0
0000000142051902  410fc6ecd2           shufps   xmm5, xmm12, 0xd2
0000000142051907  410fc6e6c9           shufps   xmm4, xmm14, 0xc9
000000014205190c  0f28c5               movaps   xmm0, xmm5
000000014205190f  0f59c4               mulps    xmm0, xmm4
0000000142051912  0f58df               addps    xmm3, xmm7
0000000142051915  440f58db             addps    xmm11, xmm3
0000000142051919  410f28dc             movaps   xmm3, xmm12
000000014205191d  410fc6dcc9           shufps   xmm3, xmm12, 0xc9
0000000142051922  440f28c3             movaps   xmm8, xmm3
0000000142051926  440f59c2             mulps    xmm8, xmm2
000000014205192a  f3440f100d9d91f200   movss    xmm9, dword ptr [rip + 0xf2919d]
0000000142051933  440f5cc0             subps    xmm8, xmm0
0000000142051937  410f28ff             movaps   xmm7, xmm15
000000014205193b  410f28cf             movaps   xmm1, xmm15
000000014205193f  410fc6cfd2           shufps   xmm1, xmm15, 0xd2
0000000142051944  0f28f1               movaps   xmm6, xmm1
0000000142051947  410fc6ffc9           shufps   xmm7, xmm15, 0xc9
000000014205194c  0f59cb               mulps    xmm1, xmm3
000000014205194f  0f28c7               movaps   xmm0, xmm7
0000000142051952  0f59c2               mulps    xmm0, xmm2
0000000142051955  0f59f4               mulps    xmm6, xmm4
0000000142051958  0f59fd               mulps    xmm7, xmm5
000000014205195b  0f5cf0               subps    xmm6, xmm0
000000014205195e  0f5cf9               subps    xmm7, xmm1
0000000142051961  0f28ce               movaps   xmm1, xmm6
0000000142051964  410f59cc             mulps    xmm1, xmm12
0000000142051968  0f28d1               movaps   xmm2, xmm1
000000014205196b  0f28c1               movaps   xmm0, xmm1
000000014205196e  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000142051972  0fc6c100             shufps   xmm0, xmm1, 0
0000000142051976  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
000000014205197a  0f58d0               addps    xmm2, xmm0
000000014205197d  0f58d1               addps    xmm2, xmm1
0000000142051980  0f280dd9bf3101       movaps   xmm1, xmmword ptr [rip + 0x131bfd9]
0000000142051987  410f2fd1             comiss   xmm2, xmm9
000000014205198b  760e                 jbe      0x14205199b
000000014205198d  0f53c2               rcpps    xmm0, xmm2
0000000142051990  0f59d0               mulps    xmm2, xmm0
0000000142051993  0f5cca               subps    xmm1, xmm2
0000000142051996  0f59c8               mulps    xmm1, xmm0
0000000142051999  eb03                 jmp      0x14205199e
000000014205199b  0f57c9               xorps    xmm1, xmm1
000000014205199e  660f6f2d2ac13101     movdqa   xmm5, xmmword ptr [rip + 0x131c12a]
00000001420519a6  410f28d3             movaps   xmm2, xmm11
00000001420519aa  0f59f1               mulps    xmm6, xmm1
00000001420519ad  410f28c3             movaps   xmm0, xmm11
00000001420519b1  440f59c1             mulps    xmm8, xmm1
00000001420519b5  0f59f9               mulps    xmm7, xmm1
00000001420519b8  410f28cb             movaps   xmm1, xmm11
00000001420519bc  410fc6cbaa           shufps   xmm1, xmm11, 0xaa
00000001420519c1  0f28e6               movaps   xmm4, xmm6
00000001420519c4  410fc6c300           shufps   xmm0, xmm11, 0
00000001420519c9  0f28de               movaps   xmm3, xmm6
00000001420519cc  410fc6d355           shufps   xmm2, xmm11, 0x55
00000001420519d1  0fc6e700             shufps   xmm4, xmm7, 0
00000001420519d5  410fc6e008           shufps   xmm4, xmm8, 8
00000001420519da  0f59c4               mulps    xmm0, xmm4
00000001420519dd  0fc6df55             shufps   xmm3, xmm7, 0x55
00000001420519e1  410fc6d858           shufps   xmm3, xmm8, 0x58
00000001420519e6  0f59d3               mulps    xmm2, xmm3
00000001420519e9  0fc6f7aa             shufps   xmm6, xmm7, 0xaa
00000001420519ed  410fc6f0a8           shufps   xmm6, xmm8, 0xa8
00000001420519f2  440f280556bf3101     movaps   xmm8, xmmword ptr [rip + 0x131bf56]
00000001420519fa  0f58d0               addps    xmm2, xmm0
00000001420519fd  0f59ce               mulps    xmm1, xmm6
0000000142051a00  0f58d1               addps    xmm2, xmm1
0000000142051a03  660f6f0d95c03101     movdqa   xmm1, xmmword ptr [rip + 0x131c095]
0000000142051a0b  0f28c1               movaps   xmm0, xmm1
0000000142051a0e  0fc6c100             shufps   xmm0, xmm1, 0
0000000142051a12  410f59c4             mulps    xmm0, xmm12
0000000142051a16  0f571533b32301       xorps    xmm2, xmmword ptr [rip + 0x123b333]
0000000142051a1d  0f115360             movups   xmmword ptr [rbx + 0x60], xmm2
0000000142051a21  660f6f1597c03101     movdqa   xmm2, xmmword ptr [rip + 0x131c097]
0000000142051a29  0f116330             movups   xmmword ptr [rbx + 0x30], xmm4
0000000142051a2d  0f28e2               movaps   xmm4, xmm2
0000000142051a30  0fc6e255             shufps   xmm4, xmm2, 0x55
0000000142051a34  0f115b40             movups   xmmword ptr [rbx + 0x40], xmm3
0000000142051a38  0f28d9               movaps   xmm3, xmm1
0000000142051a3b  0fc6d955             shufps   xmm3, xmm1, 0x55
0000000142051a3f  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142051a43  410f59cf             mulps    xmm1, xmm15
0000000142051a47  410f59e6             mulps    xmm4, xmm14
0000000142051a4b  410f59de             mulps    xmm3, xmm14
0000000142051a4f  0f117350             movups   xmmword ptr [rbx + 0x50], xmm6
0000000142051a53  0f58d8               addps    xmm3, xmm0
0000000142051a56  0f28c2               movaps   xmm0, xmm2
0000000142051a59  0fc6c200             shufps   xmm0, xmm2, 0
0000000142051a5d  410f59c4             mulps    xmm0, xmm12
0000000142051a61  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000142051a65  0f58d9               addps    xmm3, xmm1
0000000142051a68  410f59d7             mulps    xmm2, xmm15
0000000142051a6c  0f58e0               addps    xmm4, xmm0
0000000142051a6f  0f28cd               movaps   xmm1, xmm5
0000000142051a72  0fc6cd55             shufps   xmm1, xmm5, 0x55
0000000142051a76  0f28c5               movaps   xmm0, xmm5
0000000142051a79  410f59ce             mulps    xmm1, xmm14
0000000142051a7d  0fc6c500             shufps   xmm0, xmm5, 0
0000000142051a81  410f58db             addps    xmm3, xmm11
0000000142051a85  0f58e2               addps    xmm4, xmm2
0000000142051a88  410f59c4             mulps    xmm0, xmm12
0000000142051a8c  0fc6edaa             shufps   xmm5, xmm5, 0xaa
0000000142051a90  410f59ef             mulps    xmm5, xmm15
0000000142051a94  0f58c8               addps    xmm1, xmm0
0000000142051a97  0f111b               movups   xmmword ptr [rbx], xmm3
0000000142051a9a  410f58e3             addps    xmm4, xmm11
0000000142051a9e  0f58cd               addps    xmm1, xmm5
0000000142051aa1  0f116310             movups   xmmword ptr [rbx + 0x10], xmm4
0000000142051aa5  410f58cb             addps    xmm1, xmm11
0000000142051aa9  0f5ccc               subps    xmm1, xmm4
0000000142051aac  0f57e4               xorps    xmm4, xmm4
0000000142051aaf  0f59c9               mulps    xmm1, xmm1
0000000142051ab2  0f28d1               movaps   xmm2, xmm1
0000000142051ab5  0f28c1               movaps   xmm0, xmm1
0000000142051ab8  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000142051abc  0fc6c100             shufps   xmm0, xmm1, 0
0000000142051ac0  0f58d0               addps    xmm2, xmm0
0000000142051ac3  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142051ac7  0f58d1               addps    xmm2, xmm1
0000000142051aca  410f2fd1             comiss   xmm2, xmm9
0000000142051ace  7631                 jbe      0x142051b01
0000000142051ad0  f30f10e2             movss    xmm4, xmm2
0000000142051ad4  410f28d0             movaps   xmm2, xmm8
0000000142051ad8  0f28dc               movaps   xmm3, xmm4
0000000142051adb  0f28cc               movaps   xmm1, xmm4
0000000142051ade  f30f52dc             rsqrtss  xmm3, xmm4
0000000142051ae2  0f28c3               movaps   xmm0, xmm3
0000000142051ae5  f30f59c3             mulss    xmm0, xmm3
0000000142051ae9  f30f591d7fbe3101     mulss    xmm3, dword ptr [rip + 0x131be7f]
0000000142051af1  f30f59c8             mulss    xmm1, xmm0
0000000142051af5  f30f5cd1             subss    xmm2, xmm1
0000000142051af9  f30f59d3             mulss    xmm2, xmm3
0000000142051afd  f30f59e2             mulss    xmm4, xmm2
0000000142051b01  66440f6f2da6bf3101   movdqa   xmm13, xmmword ptr [rip + 0x131bfa6]
0000000142051b0a  f30f116320           movss    dword ptr [rbx + 0x20], xmm4
0000000142051b0f  450f28d5             movaps   xmm10, xmm13
0000000142051b13  440f571535b22301     xorps    xmm10, xmmword ptr [rip + 0x123b235]
0000000142051b1b  410f28d2             movaps   xmm2, xmm10
0000000142051b1f  c78424f00000000000803f mov      dword ptr [rsp + 0xf0], 0x3f800000
0000000142051b2a  410fc6d255           shufps   xmm2, xmm10, 0x55
0000000142051b2f  410f28c2             movaps   xmm0, xmm10
0000000142051b33  410f59d6             mulps    xmm2, xmm14
0000000142051b37  410f28ca             movaps   xmm1, xmm10
0000000142051b3b  c78424fc00000000000000 mov      dword ptr [rsp + 0xfc], 0
0000000142051b46  410fc6c200           shufps   xmm0, xmm10, 0
0000000142051b4b  410f28da             movaps   xmm3, xmm10
0000000142051b4f  0f28bc24f0000000     movaps   xmm7, xmmword ptr [rsp + 0xf0]
0000000142051b57  410f28e2             movaps   xmm4, xmm10
0000000142051b5b  410f59c4             mulps    xmm0, xmm12
0000000142051b5f  48c78424080100000000003f mov      qword ptr [rsp + 0x108], 0x3f000000
0000000142051b6b  0f28ac2400010000     movaps   xmm5, xmmword ptr [rsp + 0x100]
0000000142051b73  410fc6caaa           shufps   xmm1, xmm10, 0xaa
0000000142051b78  f3410f10ea           movss    xmm5, xmm10
0000000142051b7d  410f59cf             mulps    xmm1, xmm15
0000000142051b81  c78424100100000000803f mov      dword ptr [rsp + 0x110], 0x3f800000
0000000142051b8c  0f58d0               addps    xmm2, xmm0
0000000142051b8f  0fc6ffe1             shufps   xmm7, xmm7, 0xe1
0000000142051b93  410fc6da55           shufps   xmm3, xmm10, 0x55
0000000142051b98  f30f10fb             movss    xmm7, xmm3
0000000142051b9c  0fc6ede1             shufps   xmm5, xmm5, 0xe1
0000000142051ba0  0fc6ffc6             shufps   xmm7, xmm7, 0xc6
0000000142051ba4  f30f10eb             movss    xmm5, xmm3
0000000142051ba8  0fc6ede1             shufps   xmm5, xmm5, 0xe1
0000000142051bac  0f58d1               addps    xmm2, xmm1
0000000142051baf  410fc6e2aa           shufps   xmm4, xmm10, 0xaa
0000000142051bb4  f30f10fc             movss    xmm7, xmm4
0000000142051bb8  48c78424180100000000003f mov      qword ptr [rsp + 0x118], 0x3f000000
0000000142051bc4  0f28b42410010000     movaps   xmm6, xmmword ptr [rsp + 0x110]
0000000142051bcc  0fc6ffc9             shufps   xmm7, xmm7, 0xc9
0000000142051bd0  0f28c7               movaps   xmm0, xmm7
0000000142051bd3  0fc6f6e1             shufps   xmm6, xmm6, 0xe1
0000000142051bd7  410f58d3             addps    xmm2, xmm11
0000000142051bdb  0fc6c700             shufps   xmm0, xmm7, 0
0000000142051bdf  410f59c4             mulps    xmm0, xmm12
0000000142051be3  0f28cf               movaps   xmm1, xmm7
0000000142051be6  c78424240100000000803f mov      dword ptr [rsp + 0x124], 0x3f800000
0000000142051bf1  0fc6cfaa             shufps   xmm1, xmm7, 0xaa
0000000142051bf5  f30f10f3             movss    xmm6, xmm3
0000000142051bf9  410f59cf             mulps    xmm1, xmm15
0000000142051bfd  c784242c01000000000000 mov      dword ptr [rsp + 0x12c], 0
0000000142051c08  0f119320010000       movups   xmmword ptr [rbx + 0x120], xmm2
0000000142051c0f  0f28d7               movaps   xmm2, xmm7
0000000142051c12  0fc6d755             shufps   xmm2, xmm7, 0x55
0000000142051c16  410f59d6             mulps    xmm2, xmm14
0000000142051c1a  c78424300100000000803f mov      dword ptr [rsp + 0x130], 0x3f800000
0000000142051c25  0fc6f6e1             shufps   xmm6, xmm6, 0xe1
0000000142051c29  c78424340100000000803f mov      dword ptr [rsp + 0x134], 0x3f800000
0000000142051c34  c784243c01000000000000 mov      dword ptr [rsp + 0x13c], 0
0000000142051c3f  0f58d0               addps    xmm2, xmm0
0000000142051c42  c78424440100000000803f mov      dword ptr [rsp + 0x144], 0x3f800000
0000000142051c4d  0f28c5               movaps   xmm0, xmm5
0000000142051c50  48c78424480100000000003f mov      qword ptr [rsp + 0x148], 0x3f000000
0000000142051c5c  0fc6c500             shufps   xmm0, xmm5, 0
0000000142051c60  410f59c4             mulps    xmm0, xmm12
0000000142051c64  0f58d1               addps    xmm2, xmm1
0000000142051c67  0f28cd               movaps   xmm1, xmm5
0000000142051c6a  0fc6cdaa             shufps   xmm1, xmm5, 0xaa
0000000142051c6e  410f59cf             mulps    xmm1, xmm15
0000000142051c72  410f58d3             addps    xmm2, xmm11
0000000142051c76  0f119330010000       movups   xmmword ptr [rbx + 0x130], xmm2
0000000142051c7d  0f28d5               movaps   xmm2, xmm5
0000000142051c80  0fc6d555             shufps   xmm2, xmm5, 0x55
0000000142051c84  410f59d6             mulps    xmm2, xmm14
0000000142051c88  0f58d0               addps    xmm2, xmm0
0000000142051c8b  0f28c6               movaps   xmm0, xmm6
0000000142051c8e  0fc6c600             shufps   xmm0, xmm6, 0
0000000142051c92  410f59c4             mulps    xmm0, xmm12
0000000142051c96  0f58d1               addps    xmm2, xmm1
0000000142051c99  410f58d3             addps    xmm2, xmm11
0000000142051c9d  0f119340010000       movups   xmmword ptr [rbx + 0x140], xmm2
0000000142051ca4  0f28d6               movaps   xmm2, xmm6
0000000142051ca7  0fc6d655             shufps   xmm2, xmm6, 0x55
0000000142051cab  410f59d6             mulps    xmm2, xmm14
0000000142051caf  0f58d0               addps    xmm2, xmm0
0000000142051cb2  0f289c2420010000     movaps   xmm3, xmmword ptr [rsp + 0x120]
0000000142051cba  0f28ce               movaps   xmm1, xmm6
0000000142051cbd  440f288c2430010000   movaps   xmm9, xmmword ptr [rsp + 0x130]
0000000142051cc6  f3410f10da           movss    xmm3, xmm10
0000000142051ccb  0fc6ceaa             shufps   xmm1, xmm6, 0xaa
0000000142051ccf  33c0                 xor      eax, eax
0000000142051cd1  410f59cf             mulps    xmm1, xmm15
0000000142051cd5  0fc6dbd2             shufps   xmm3, xmm3, 0xd2
0000000142051cd9  f30f10dc             movss    xmm3, xmm4
0000000142051cdd  450fc6c9d2           shufps   xmm9, xmm9, 0xd2
0000000142051ce2  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142051ce6  f3440f10cc           movss    xmm9, xmm4
0000000142051ceb  0f58d1               addps    xmm2, xmm1
0000000142051cee  0f28a42440010000     movaps   xmm4, xmmword ptr [rsp + 0x140]
0000000142051cf6  450fc6c9c9           shufps   xmm9, xmm9, 0xc9
0000000142051cfb  0f28c3               movaps   xmm0, xmm3
0000000142051cfe  0fc6c355             shufps   xmm0, xmm3, 0x55
0000000142051d02  0f28cb               movaps   xmm1, xmm3
0000000142051d05  0fc6cbaa             shufps   xmm1, xmm3, 0xaa
0000000142051d09  f3410f10e2           movss    xmm4, xmm10
0000000142051d0e  410f59c6             mulps    xmm0, xmm14
0000000142051d12  410f58d3             addps    xmm2, xmm11
0000000142051d16  410f59cf             mulps    xmm1, xmm15
0000000142051d1a  0f295c2420           movaps   xmmword ptr [rsp + 0x20], xmm3
0000000142051d1f  0f119350010000       movups   xmmword ptr [rbx + 0x150], xmm2
0000000142051d26  0f28d3               movaps   xmm2, xmm3
0000000142051d29  0fc6d300             shufps   xmm2, xmm3, 0
0000000142051d2d  410f28dd             movaps   xmm3, xmm13
0000000142051d31  410f59d4             mulps    xmm2, xmm12
0000000142051d35  410fc6dd00           shufps   xmm3, xmm13, 0
0000000142051d3a  410f59dc             mulps    xmm3, xmm12
0000000142051d3e  0f58d0               addps    xmm2, xmm0
0000000142051d41  410f28c1             movaps   xmm0, xmm9
0000000142051d45  410fc6c155           shufps   xmm0, xmm9, 0x55
0000000142051d4a  410f59c6             mulps    xmm0, xmm14
0000000142051d4e  0f58d1               addps    xmm2, xmm1
0000000142051d51  410f28c9             movaps   xmm1, xmm9
0000000142051d55  410fc6c9aa           shufps   xmm1, xmm9, 0xaa
0000000142051d5a  410f59cf             mulps    xmm1, xmm15
0000000142051d5e  410f58d3             addps    xmm2, xmm11
0000000142051d62  0f119360010000       movups   xmmword ptr [rbx + 0x160], xmm2
0000000142051d69  410f28d1             movaps   xmm2, xmm9
0000000142051d6d  410fc6d100           shufps   xmm2, xmm9, 0
0000000142051d72  410f59d4             mulps    xmm2, xmm12
0000000142051d76  0f58d0               addps    xmm2, xmm0
0000000142051d79  0f28c4               movaps   xmm0, xmm4
0000000142051d7c  0fc6c455             shufps   xmm0, xmm4, 0x55
0000000142051d80  410f59c6             mulps    xmm0, xmm14
0000000142051d84  0f58d1               addps    xmm2, xmm1
0000000142051d87  0f28cc               movaps   xmm1, xmm4
0000000142051d8a  0fc6ccaa             shufps   xmm1, xmm4, 0xaa
0000000142051d8e  410f59cf             mulps    xmm1, xmm15
0000000142051d92  410f58d3             addps    xmm2, xmm11
0000000142051d96  0f119370010000       movups   xmmword ptr [rbx + 0x170], xmm2
0000000142051d9d  0f28d4               movaps   xmm2, xmm4
0000000142051da0  0fc6d400             shufps   xmm2, xmm4, 0
0000000142051da4  410f5ce1             subps    xmm4, xmm9
0000000142051da8  410f59d4             mulps    xmm2, xmm12
0000000142051dac  0f58d0               addps    xmm2, xmm0
0000000142051daf  410f28c5             movaps   xmm0, xmm13
0000000142051db3  410fc6c555           shufps   xmm0, xmm13, 0x55
0000000142051db8  410f59c6             mulps    xmm0, xmm14
0000000142051dbc  440f28742420         movaps   xmm14, xmmword ptr [rsp + 0x20]
0000000142051dc2  0f58d1               addps    xmm2, xmm1
0000000142051dc5  410f28cd             movaps   xmm1, xmm13
0000000142051dc9  410fc6cdaa           shufps   xmm1, xmm13, 0xaa
0000000142051dce  0f58d8               addps    xmm3, xmm0
0000000142051dd1  410f59cf             mulps    xmm1, xmm15
0000000142051dd5  410f58d3             addps    xmm2, xmm11
0000000142051dd9  0f58d9               addps    xmm3, xmm1
0000000142051ddc  0f28cc               movaps   xmm1, xmm4
0000000142051ddf  0fc6ccc9             shufps   xmm1, xmm4, 0xc9
0000000142051de3  0f119380010000       movups   xmmword ptr [rbx + 0x180], xmm2
0000000142051dea  410f28d6             movaps   xmm2, xmm14
0000000142051dee  410f5cd1             subps    xmm2, xmm9
0000000142051df2  410f58db             addps    xmm3, xmm11
0000000142051df6  0f28c2               movaps   xmm0, xmm2
0000000142051df9  0f119b90010000       movups   xmmword ptr [rbx + 0x190], xmm3
0000000142051e00  488983c0000000       mov      qword ptr [rbx + 0xc0], rax
0000000142051e07  c783c8000000000080bf mov      dword ptr [rbx + 0xc8], 0xbf800000
0000000142051e11  8983cc000000         mov      dword ptr [rbx + 0xcc], eax
0000000142051e17  f3440f103db08cf200   movss    xmm15, dword ptr [rip + 0xf28cb0]
0000000142051e20  450f57e4             xorps    xmm12, xmm12
0000000142051e24  440f281d44bb3101     movaps   xmm11, xmmword ptr [rip + 0x131bb44]
0000000142051e2c  0fc6c2d2             shufps   xmm0, xmm2, 0xd2
0000000142051e30  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000142051e34  0f59c8               mulps    xmm1, xmm0
0000000142051e37  0fc6e4d2             shufps   xmm4, xmm4, 0xd2
0000000142051e3b  0f59e2               mulps    xmm4, xmm2
0000000142051e3e  0f5ce1               subps    xmm4, xmm1
0000000142051e41  0f28d4               movaps   xmm2, xmm4
0000000142051e44  0f11a3d0000000       movups   xmmword ptr [rbx + 0xd0], xmm4
0000000142051e4b  0fc6d255             shufps   xmm2, xmm2, 0x55
0000000142051e4f  0f28c4               movaps   xmm0, xmm4
0000000142051e52  f30f59d2             mulss    xmm2, xmm2
0000000142051e56  0f28cc               movaps   xmm1, xmm4
0000000142051e59  f30f59c4             mulss    xmm0, xmm4
0000000142051e5d  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142051e61  f30f59c9             mulss    xmm1, xmm1
0000000142051e65  f30f58d0             addss    xmm2, xmm0
0000000142051e69  f30f58d1             addss    xmm2, xmm1
0000000142051e6d  410f2fd7             comiss   xmm2, xmm15
0000000142051e71  7237                 jb       0x142051eaa
0000000142051e73  0f28da               movaps   xmm3, xmm2
0000000142051e76  410f28d0             movaps   xmm2, xmm8
0000000142051e7a  0fc6db00             shufps   xmm3, xmm3, 0
0000000142051e7e  0f52cb               rsqrtps  xmm1, xmm3
0000000142051e81  0f28c1               movaps   xmm0, xmm1
0000000142051e84  0f59c1               mulps    xmm0, xmm1
0000000142051e87  410f59cb             mulps    xmm1, xmm11
0000000142051e8b  0f59c3               mulps    xmm0, xmm3
0000000142051e8e  0f5cd0               subps    xmm2, xmm0
0000000142051e91  0f59d1               mulps    xmm2, xmm1
0000000142051e94  0f28c2               movaps   xmm0, xmm2
0000000142051e97  0f59d3               mulps    xmm2, xmm3
0000000142051e9a  0f59c4               mulps    xmm0, xmm4
0000000142051e9d  410f2fd4             comiss   xmm2, xmm12
0000000142051ea1  0f1183d0000000       movups   xmmword ptr [rbx + 0xd0], xmm0
0000000142051ea8  730e                 jae      0x142051eb8
0000000142051eaa  0f2805afae2301       movaps   xmm0, xmmword ptr [rip + 0x123aeaf]
0000000142051eb1  0f1183d0000000       movups   xmmword ptr [rbx + 0xd0], xmm0
0000000142051eb8  440f5ccf             subps    xmm9, xmm7
0000000142051ebc  440f5cef             subps    xmm13, xmm7
0000000142051ec0  410f28e1             movaps   xmm4, xmm9
0000000142051ec4  410fc6e1c9           shufps   xmm4, xmm9, 0xc9
0000000142051ec9  410f28c5             movaps   xmm0, xmm13
0000000142051ecd  410fc6c5d2           shufps   xmm0, xmm13, 0xd2
0000000142051ed2  0f59e0               mulps    xmm4, xmm0
0000000142051ed5  450fc6c9d2           shufps   xmm9, xmm9, 0xd2
0000000142051eda  450fc6edc9           shufps   xmm13, xmm13, 0xc9
0000000142051edf  450f59cd             mulps    xmm9, xmm13
0000000142051ee3  410f5ce1             subps    xmm4, xmm9
0000000142051ee7  0f28d4               movaps   xmm2, xmm4
0000000142051eea  0f11a3e0000000       movups   xmmword ptr [rbx + 0xe0], xmm4
0000000142051ef1  0fc6d255             shufps   xmm2, xmm2, 0x55
0000000142051ef5  0f28c4               movaps   xmm0, xmm4
0000000142051ef8  f30f59d2             mulss    xmm2, xmm2
0000000142051efc  0f28cc               movaps   xmm1, xmm4
0000000142051eff  f30f59c4             mulss    xmm0, xmm4
0000000142051f03  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142051f07  f30f59c9             mulss    xmm1, xmm1
0000000142051f0b  f30f58d0             addss    xmm2, xmm0
0000000142051f0f  f30f58d1             addss    xmm2, xmm1
0000000142051f13  410f2fd7             comiss   xmm2, xmm15
0000000142051f17  7237                 jb       0x142051f50
0000000142051f19  0f28da               movaps   xmm3, xmm2
0000000142051f1c  410f28d0             movaps   xmm2, xmm8
0000000142051f20  0fc6db00             shufps   xmm3, xmm3, 0
0000000142051f24  0f52cb               rsqrtps  xmm1, xmm3
0000000142051f27  0f28c1               movaps   xmm0, xmm1
0000000142051f2a  0f59c1               mulps    xmm0, xmm1
0000000142051f2d  410f59cb             mulps    xmm1, xmm11
0000000142051f31  0f59c3               mulps    xmm0, xmm3
0000000142051f34  0f5cd0               subps    xmm2, xmm0
0000000142051f37  0f59d1               mulps    xmm2, xmm1
0000000142051f3a  0f28c2               movaps   xmm0, xmm2
0000000142051f3d  0f59d3               mulps    xmm2, xmm3
0000000142051f40  0f59c4               mulps    xmm0, xmm4
0000000142051f43  410f2fd4             comiss   xmm2, xmm12
0000000142051f47  0f1183e0000000       movups   xmmword ptr [rbx + 0xe0], xmm0
0000000142051f4e  730e                 jae      0x142051f5e
0000000142051f50  0f280509ae2301       movaps   xmm0, xmmword ptr [rip + 0x123ae09]
0000000142051f57  0f1183e0000000       movups   xmmword ptr [rbx + 0xe0], xmm0
0000000142051f5e  410f5cf2             subps    xmm6, xmm10
0000000142051f62  410f5cfa             subps    xmm7, xmm10
0000000142051f66  0f28ce               movaps   xmm1, xmm6
0000000142051f69  0fc6cec9             shufps   xmm1, xmm6, 0xc9
0000000142051f6d  0f28c7               movaps   xmm0, xmm7
0000000142051f70  0fc6c7d2             shufps   xmm0, xmm7, 0xd2
0000000142051f74  0f59c8               mulps    xmm1, xmm0
0000000142051f77  0fc6f6d2             shufps   xmm6, xmm6, 0xd2
0000000142051f7b  0fc6ffc9             shufps   xmm7, xmm7, 0xc9
0000000142051f7f  0f59f7               mulps    xmm6, xmm7
0000000142051f82  0f5cf1               subps    xmm6, xmm1
0000000142051f85  0f28d6               movaps   xmm2, xmm6
0000000142051f88  0f11b3f0000000       movups   xmmword ptr [rbx + 0xf0], xmm6
0000000142051f8f  0fc6d255             shufps   xmm2, xmm2, 0x55
0000000142051f93  0f28c6               movaps   xmm0, xmm6
0000000142051f96  f30f59d2             mulss    xmm2, xmm2
0000000142051f9a  0f28ce               movaps   xmm1, xmm6
0000000142051f9d  f30f59c6             mulss    xmm0, xmm6
0000000142051fa1  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142051fa5  f30f59c9             mulss    xmm1, xmm1
0000000142051fa9  f30f58d0             addss    xmm2, xmm0
0000000142051fad  f30f58d1             addss    xmm2, xmm1
0000000142051fb1  410f2fd7             comiss   xmm2, xmm15
0000000142051fb5  7237                 jb       0x142051fee
0000000142051fb7  0f28da               movaps   xmm3, xmm2
0000000142051fba  410f28d0             movaps   xmm2, xmm8
0000000142051fbe  0fc6db00             shufps   xmm3, xmm3, 0
0000000142051fc2  0f52cb               rsqrtps  xmm1, xmm3
0000000142051fc5  0f28c1               movaps   xmm0, xmm1
0000000142051fc8  0f59c1               mulps    xmm0, xmm1
0000000142051fcb  410f59cb             mulps    xmm1, xmm11
0000000142051fcf  0f59c3               mulps    xmm0, xmm3
0000000142051fd2  0f5cd0               subps    xmm2, xmm0
0000000142051fd5  0f59d1               mulps    xmm2, xmm1
0000000142051fd8  0f28c2               movaps   xmm0, xmm2
0000000142051fdb  0f59d3               mulps    xmm2, xmm3
0000000142051fde  0f59c6               mulps    xmm0, xmm6
0000000142051fe1  410f2fd4             comiss   xmm2, xmm12
0000000142051fe5  0f1183f0000000       movups   xmmword ptr [rbx + 0xf0], xmm0
0000000142051fec  730e                 jae      0x142051ffc
0000000142051fee  0f28056bad2301       movaps   xmm0, xmmword ptr [rip + 0x123ad6b]
0000000142051ff5  0f1183f0000000       movups   xmmword ptr [rbx + 0xf0], xmm0
0000000142051ffc  410f5cee             subps    xmm5, xmm14
0000000142052000  450f5cd6             subps    xmm10, xmm14
0000000142052004  0f28cd               movaps   xmm1, xmm5
0000000142052007  0fc6cdc9             shufps   xmm1, xmm5, 0xc9
000000014205200b  410f28c2             movaps   xmm0, xmm10
000000014205200f  410fc6c2d2           shufps   xmm0, xmm10, 0xd2
0000000142052014  0f59c8               mulps    xmm1, xmm0
0000000142052017  0fc6edd2             shufps   xmm5, xmm5, 0xd2
000000014205201b  450fc6d2c9           shufps   xmm10, xmm10, 0xc9
0000000142052020  410f59ea             mulps    xmm5, xmm10
0000000142052024  0f5ce9               subps    xmm5, xmm1
0000000142052027  0f28d5               movaps   xmm2, xmm5
000000014205202a  0f11ab00010000       movups   xmmword ptr [rbx + 0x100], xmm5
0000000142052031  0fc6d255             shufps   xmm2, xmm2, 0x55
0000000142052035  0f28c5               movaps   xmm0, xmm5
0000000142052038  f30f59d2             mulss    xmm2, xmm2
000000014205203c  0f28cd               movaps   xmm1, xmm5
000000014205203f  f30f59c5             mulss    xmm0, xmm5
0000000142052043  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142052047  f30f59c9             mulss    xmm1, xmm1
000000014205204b  f30f58d0             addss    xmm2, xmm0
000000014205204f  f30f58d1             addss    xmm2, xmm1
0000000142052053  410f2fd7             comiss   xmm2, xmm15
0000000142052057  7234                 jb       0x14205208d
0000000142052059  0fc6d200             shufps   xmm2, xmm2, 0
000000014205205d  0f52ca               rsqrtps  xmm1, xmm2
0000000142052060  0f28c1               movaps   xmm0, xmm1
0000000142052063  0f59c1               mulps    xmm0, xmm1
0000000142052066  410f59cb             mulps    xmm1, xmm11
000000014205206a  0f59c2               mulps    xmm0, xmm2
000000014205206d  440f5cc0             subps    xmm8, xmm0
0000000142052071  440f59c1             mulps    xmm8, xmm1
0000000142052075  410f28c0             movaps   xmm0, xmm8
0000000142052079  440f59c2             mulps    xmm8, xmm2
000000014205207d  0f59c5               mulps    xmm0, xmm5
0000000142052080  450f2fc4             comiss   xmm8, xmm12
0000000142052084  0f118300010000       movups   xmmword ptr [rbx + 0x100], xmm0
000000014205208b  730e                 jae      0x14205209b
000000014205208d  0f2805ccac2301       movaps   xmm0, xmmword ptr [rip + 0x123accc]
0000000142052094  0f118300010000       movups   xmmword ptr [rbx + 0x100], xmm0
000000014205209b  440f288424a0000000   movaps   xmm8, xmmword ptr [rsp + 0xa0]
00000001420520a4  0f28bc24b0000000     movaps   xmm7, xmmword ptr [rsp + 0xb0]
00000001420520ac  440f28ac24c0000000   movaps   xmm13, xmmword ptr [rsp + 0xc0]
00000001420520b5  f30f1025e3f6f200     movss    xmm4, dword ptr [rip + 0xf2f6e3]
00000001420520bd  48898310010000       mov      qword ptr [rbx + 0x110], rax
00000001420520c4  48c783180100000000803f mov      qword ptr [rbx + 0x118], 0x3f800000
00000001420520cf  0f108bc0000000       movups   xmm1, xmmword ptr [rbx + 0xc0]
00000001420520d6  0f28d1               movaps   xmm2, xmm1
00000001420520d9  0f28c1               movaps   xmm0, xmm1
00000001420520dc  0fc6d155             shufps   xmm2, xmm1, 0x55
00000001420520e0  0fc6c100             shufps   xmm0, xmm1, 0
00000001420520e4  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
00000001420520e8  410f59cd             mulps    xmm1, xmm13
00000001420520ec  410f59d0             mulps    xmm2, xmm8
00000001420520f0  0f59c7               mulps    xmm0, xmm7
00000001420520f3  0f58d0               addps    xmm2, xmm0
00000001420520f6  0f58d1               addps    xmm2, xmm1
00000001420520f9  0f1193c0000000       movups   xmmword ptr [rbx + 0xc0], xmm2
0000000142052100  0f108b60010000       movups   xmm1, xmmword ptr [rbx + 0x160]
0000000142052107  0f59ca               mulps    xmm1, xmm2
000000014205210a  0f28d1               movaps   xmm2, xmm1
000000014205210d  0f28c1               movaps   xmm0, xmm1
0000000142052110  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000142052114  0fc6c100             shufps   xmm0, xmm1, 0
0000000142052118  0f58d0               addps    xmm2, xmm0
000000014205211b  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
000000014205211f  0f58d1               addps    xmm2, xmm1
0000000142052122  0f57d4               xorps    xmm2, xmm4
0000000142052125  f30f1193cc000000     movss    dword ptr [rbx + 0xcc], xmm2
000000014205212d  0f108bd0000000       movups   xmm1, xmmword ptr [rbx + 0xd0]
0000000142052134  0f28d9               movaps   xmm3, xmm1
0000000142052137  0f28c1               movaps   xmm0, xmm1
000000014205213a  0fc6c100             shufps   xmm0, xmm1, 0
000000014205213e  0fc6d955             shufps   xmm3, xmm1, 0x55
0000000142052142  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142052146  410f59cd             mulps    xmm1, xmm13
000000014205214a  0f59c7               mulps    xmm0, xmm7
000000014205214d  410f59d8             mulps    xmm3, xmm8
0000000142052151  0f58d8               addps    xmm3, xmm0
0000000142052154  0f58d9               addps    xmm3, xmm1
0000000142052157  0f119bd0000000       movups   xmmword ptr [rbx + 0xd0], xmm3
000000014205215e  0f109370010000       movups   xmm2, xmmword ptr [rbx + 0x170]
0000000142052165  0f59d3               mulps    xmm2, xmm3
0000000142052168  0f28ca               movaps   xmm1, xmm2
000000014205216b  0f28c2               movaps   xmm0, xmm2
000000014205216e  0fc6ca55             shufps   xmm1, xmm2, 0x55
0000000142052172  0fc6c200             shufps   xmm0, xmm2, 0
0000000142052176  0f58c8               addps    xmm1, xmm0
0000000142052179  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
000000014205217d  0f58ca               addps    xmm1, xmm2
0000000142052180  0f57cc               xorps    xmm1, xmm4
0000000142052183  f30f118bdc000000     movss    dword ptr [rbx + 0xdc], xmm1
000000014205218b  0f1093e0000000       movups   xmm2, xmmword ptr [rbx + 0xe0]
0000000142052192  0f28ca               movaps   xmm1, xmm2
0000000142052195  0f28c2               movaps   xmm0, xmm2
0000000142052198  0fc6ca55             shufps   xmm1, xmm2, 0x55
000000014205219c  0fc6c200             shufps   xmm0, xmm2, 0
00000001420521a0  410f59c8             mulps    xmm1, xmm8
00000001420521a4  0f59c7               mulps    xmm0, xmm7
00000001420521a7  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
00000001420521ab  410f59d5             mulps    xmm2, xmm13
00000001420521af  0f58c8               addps    xmm1, xmm0
00000001420521b2  0f58ca               addps    xmm1, xmm2
00000001420521b5  0f118be0000000       movups   xmmword ptr [rbx + 0xe0], xmm1
00000001420521bc  0f109330010000       movups   xmm2, xmmword ptr [rbx + 0x130]
00000001420521c3  0f59d1               mulps    xmm2, xmm1
00000001420521c6  0f28ca               movaps   xmm1, xmm2
00000001420521c9  0f28c2               movaps   xmm0, xmm2
00000001420521cc  0fc6ca55             shufps   xmm1, xmm2, 0x55
00000001420521d0  0fc6c200             shufps   xmm0, xmm2, 0
00000001420521d4  0f58c8               addps    xmm1, xmm0
00000001420521d7  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
00000001420521db  0f58ca               addps    xmm1, xmm2
00000001420521de  0f57cc               xorps    xmm1, xmm4
00000001420521e1  f30f118bec000000     movss    dword ptr [rbx + 0xec], xmm1
00000001420521e9  0f1093f0000000       movups   xmm2, xmmword ptr [rbx + 0xf0]
00000001420521f0  0f28ca               movaps   xmm1, xmm2
00000001420521f3  0f28c2               movaps   xmm0, xmm2
00000001420521f6  0fc6ca55             shufps   xmm1, xmm2, 0x55
00000001420521fa  410f59c8             mulps    xmm1, xmm8
00000001420521fe  0fc6c200             shufps   xmm0, xmm2, 0
0000000142052202  0f59c7               mulps    xmm0, xmm7
0000000142052205  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000142052209  410f59d5             mulps    xmm2, xmm13
000000014205220d  0f58c8               addps    xmm1, xmm0
0000000142052210  0f58ca               addps    xmm1, xmm2
0000000142052213  0f118bf0000000       movups   xmmword ptr [rbx + 0xf0], xmm1
000000014205221a  0f109320010000       movups   xmm2, xmmword ptr [rbx + 0x120]
0000000142052221  0f59d1               mulps    xmm2, xmm1
0000000142052224  0f28ca               movaps   xmm1, xmm2
0000000142052227  0f28c2               movaps   xmm0, xmm2
000000014205222a  0fc6ca55             shufps   xmm1, xmm2, 0x55
000000014205222e  0fc6c200             shufps   xmm0, xmm2, 0
0000000142052232  0f58c8               addps    xmm1, xmm0
0000000142052235  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000142052239  0f58ca               addps    xmm1, xmm2
000000014205223c  0f57cc               xorps    xmm1, xmm4
000000014205223f  f30f118bfc000000     movss    dword ptr [rbx + 0xfc], xmm1
0000000142052247  0f109300010000       movups   xmm2, xmmword ptr [rbx + 0x100]
000000014205224e  0f28ca               movaps   xmm1, xmm2
0000000142052251  0f28c2               movaps   xmm0, xmm2
0000000142052254  0fc6ca55             shufps   xmm1, xmm2, 0x55
0000000142052258  0fc6c200             shufps   xmm0, xmm2, 0
000000014205225c  410f59c8             mulps    xmm1, xmm8
0000000142052260  0f59c7               mulps    xmm0, xmm7
0000000142052263  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000142052267  410f59d5             mulps    xmm2, xmm13
000000014205226b  0f58c8               addps    xmm1, xmm0
000000014205226e  0f58ca               addps    xmm1, xmm2
0000000142052271  0f118b00010000       movups   xmmword ptr [rbx + 0x100], xmm1
0000000142052278  0f109360010000       movups   xmm2, xmmword ptr [rbx + 0x160]
000000014205227f  0f59d1               mulps    xmm2, xmm1
0000000142052282  0f28ca               movaps   xmm1, xmm2
0000000142052285  0f28c2               movaps   xmm0, xmm2
0000000142052288  0fc6ca55             shufps   xmm1, xmm2, 0x55
000000014205228c  0fc6c200             shufps   xmm0, xmm2, 0
0000000142052290  0f58c8               addps    xmm1, xmm0
0000000142052293  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000142052297  0f58ca               addps    xmm1, xmm2
000000014205229a  0f57cc               xorps    xmm1, xmm4
000000014205229d  f30f118b0c010000     movss    dword ptr [rbx + 0x10c], xmm1
00000001420522a5  0f109310010000       movups   xmm2, xmmword ptr [rbx + 0x110]
00000001420522ac  0f28ca               movaps   xmm1, xmm2
00000001420522af  0f28c2               movaps   xmm0, xmm2
00000001420522b2  0fc6ca55             shufps   xmm1, xmm2, 0x55
00000001420522b6  0fc6c200             shufps   xmm0, xmm2, 0
00000001420522ba  410f59c8             mulps    xmm1, xmm8
00000001420522be  0f59c7               mulps    xmm0, xmm7
00000001420522c1  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
00000001420522c5  410f59d5             mulps    xmm2, xmm13
00000001420522c9  0f58c8               addps    xmm1, xmm0
00000001420522cc  0f58ca               addps    xmm1, xmm2
00000001420522cf  0f118b10010000       movups   xmmword ptr [rbx + 0x110], xmm1
00000001420522d6  0f109390010000       movups   xmm2, xmmword ptr [rbx + 0x190]
00000001420522dd  0f59d1               mulps    xmm2, xmm1
00000001420522e0  0f28ca               movaps   xmm1, xmm2
00000001420522e3  0f28c2               movaps   xmm0, xmm2
00000001420522e6  0fc6c200             shufps   xmm0, xmm2, 0
00000001420522ea  0fc6ca55             shufps   xmm1, xmm2, 0x55
00000001420522ee  0f58c8               addps    xmm1, xmm0
00000001420522f1  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
00000001420522f5  0f58ca               addps    xmm1, xmm2
00000001420522f8  0f57cc               xorps    xmm1, xmm4
00000001420522fb  f30f118b1c010000     movss    dword ptr [rbx + 0x11c], xmm1
0000000142052303  488b4620             mov      rax, qword ptr [rsi + 0x20]
0000000142052307  0f105030             movups   xmm2, xmmword ptr [rax + 0x30]
000000014205230b  0f1193b0000000       movups   xmmword ptr [rbx + 0xb0], xmm2
0000000142052312  0f59d2               mulps    xmm2, xmm2
0000000142052315  0f28ca               movaps   xmm1, xmm2
0000000142052318  0f28c2               movaps   xmm0, xmm2
000000014205231b  0fc6c200             shufps   xmm0, xmm2, 0
000000014205231f  0fc6ca55             shufps   xmm1, xmm2, 0x55
0000000142052323  0f58c1               addps    xmm0, xmm1
0000000142052326  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
000000014205232a  0f58c2               addps    xmm0, xmm2
000000014205232d  0f28c0               movaps   xmm0, xmm0
0000000142052330  0f5405b987f200       andps    xmm0, xmmword ptr [rip + 0xf287b9]
0000000142052337  0f2f0542f4f200       comiss   xmm0, dword ptr [rip + 0xf2f442]
000000014205233e  0f86ab020000         jbe      0x1420525ef
0000000142052344  488b4620             mov      rax, qword ptr [rsi + 0x20]
0000000142052348  0f104840             movups   xmm1, xmmword ptr [rax + 0x40]
000000014205234c  0f28e1               movaps   xmm4, xmm1
000000014205234f  0f28c1               movaps   xmm0, xmm1
0000000142052352  0fc6c141             shufps   xmm0, xmm1, 0x41
0000000142052356  0f58e1               addps    xmm4, xmm1
0000000142052359  0f28ec               movaps   xmm5, xmm4
000000014205235c  0f28dc               movaps   xmm3, xmm4
000000014205235f  0fc6dc1a             shufps   xmm3, xmm4, 0x1a
0000000142052363  0fc6eca5             shufps   xmm5, xmm4, 0xa5
0000000142052367  0f59e8               mulps    xmm5, xmm0
000000014205236a  0f28c1               movaps   xmm0, xmm1
000000014205236d  0fc6c1fe             shufps   xmm0, xmm1, 0xfe
0000000142052371  0f59d8               mulps    xmm3, xmm0
0000000142052374  0fc6c900             shufps   xmm1, xmm1, 0
0000000142052378  0f28d5               movaps   xmm2, xmm5
000000014205237b  0fc6e400             shufps   xmm4, xmm4, 0
000000014205237f  0f59e1               mulps    xmm4, xmm1
0000000142052382  0f28cd               movaps   xmm1, xmm5
0000000142052385  0f570d84869c01       xorps    xmm1, xmmword ptr [rip + 0x19c8684]
000000014205238c  0f28c3               movaps   xmm0, xmm3
000000014205238f  0f57058a869c01       xorps    xmm0, xmmword ptr [rip + 0x19c868a]
0000000142052396  0f5cc8               subps    xmm1, xmm0
0000000142052399  0f28c3               movaps   xmm0, xmm3
000000014205239c  0fc6c331             shufps   xmm0, xmm3, 0x31
00000001420523a0  0fc6d40d             shufps   xmm2, xmm4, 0xd
00000001420523a4  0fc6d218             shufps   xmm2, xmm2, 0x18
00000001420523a8  0fc6dd0e             shufps   xmm3, xmm5, 0xe
00000001420523ac  0f580d0daa2301       addps    xmm1, xmmword ptr [rip + 0x123aa0d]
00000001420523b3  0f114b70             movups   xmmword ptr [rbx + 0x70], xmm1
00000001420523b7  0f570572869c01       xorps    xmm0, xmmword ptr [rip + 0x19c8672]
00000001420523be  0f57155b869c01       xorps    xmm2, xmmword ptr [rip + 0x19c865b]
00000001420523c5  0f5cd0               subps    xmm2, xmm0
00000001420523c8  0f28c5               movaps   xmm0, xmm5
00000001420523cb  0fc6c40e             shufps   xmm0, xmm4, 0xe
00000001420523cf  0f5815faa92301       addps    xmm2, xmmword ptr [rip + 0x123a9fa]
00000001420523d6  0f119380000000       movups   xmmword ptr [rbx + 0x80], xmm2
00000001420523dd  0f57054c869c01       xorps    xmm0, xmmword ptr [rip + 0x19c864c]
00000001420523e4  0f571d25869c01       xorps    xmm3, xmmword ptr [rip + 0x19c8625]
00000001420523eb  0f5cc3               subps    xmm0, xmm3
00000001420523ee  0f5805eba92301       addps    xmm0, xmmword ptr [rip + 0x123a9eb]
00000001420523f5  0f118390000000       movups   xmmword ptr [rbx + 0x90], xmm0
00000001420523fc  0f28053da92301       movaps   xmm0, xmmword ptr [rip + 0x123a93d]
0000000142052403  0f1183a0000000       movups   xmmword ptr [rbx + 0xa0], xmm0
000000014205240a  488b4620             mov      rax, qword ptr [rsi + 0x20]
000000014205240e  0f106020             movups   xmm4, xmmword ptr [rax + 0x20]
0000000142052412  0f11a3a0000000       movups   xmmword ptr [rbx + 0xa0], xmm4
0000000142052419  440f28dc             movaps   xmm11, xmm4
000000014205241d  0f104b70             movups   xmm1, xmmword ptr [rbx + 0x70]
0000000142052421  0f109380000000       movups   xmm2, xmmword ptr [rbx + 0x80]
0000000142052428  0f28f1               movaps   xmm6, xmm1
000000014205242b  0f109b90000000       movups   xmm3, xmmword ptr [rbx + 0x90]
0000000142052432  0f28c1               movaps   xmm0, xmm1
0000000142052435  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142052439  440f28d2             movaps   xmm10, xmm2
000000014205243d  410f59c0             mulps    xmm0, xmm8
0000000142052441  440f28cb             movaps   xmm9, xmm3
0000000142052445  0fc6f1aa             shufps   xmm6, xmm1, 0xaa
0000000142052449  440fc6d2aa           shufps   xmm10, xmm2, 0xaa
000000014205244e  440fc6cbaa           shufps   xmm9, xmm3, 0xaa
0000000142052453  410f59f5             mulps    xmm6, xmm13
0000000142052457  450f59d5             mulps    xmm10, xmm13
000000014205245b  450f59cd             mulps    xmm9, xmm13
000000014205245f  0f58f0               addps    xmm6, xmm0
0000000142052462  0fc6c900             shufps   xmm1, xmm1, 0
0000000142052466  0f28c2               movaps   xmm0, xmm2
0000000142052469  0f59cf               mulps    xmm1, xmm7
000000014205246c  0fc6c255             shufps   xmm0, xmm2, 0x55
0000000142052470  410f59c0             mulps    xmm0, xmm8
0000000142052474  0fc6d200             shufps   xmm2, xmm2, 0
0000000142052478  0f58f1               addps    xmm6, xmm1
000000014205247b  0f59d7               mulps    xmm2, xmm7
000000014205247e  440f58d0             addps    xmm10, xmm0
0000000142052482  0f28c3               movaps   xmm0, xmm3
0000000142052485  0fc6c355             shufps   xmm0, xmm3, 0x55
0000000142052489  410f59c0             mulps    xmm0, xmm8
000000014205248d  0fc6db00             shufps   xmm3, xmm3, 0
0000000142052491  0f59df               mulps    xmm3, xmm7
0000000142052494  440f58d2             addps    xmm10, xmm2
0000000142052498  440f58c8             addps    xmm9, xmm0
000000014205249c  440f58cb             addps    xmm9, xmm3
00000001420524a0  0f117370             movups   xmmword ptr [rbx + 0x70], xmm6
00000001420524a4  0f28c4               movaps   xmm0, xmm4
00000001420524a7  0fc6c455             shufps   xmm0, xmm4, 0x55
00000001420524ab  410f28ea             movaps   xmm5, xmm10
00000001420524af  410f59c0             mulps    xmm0, xmm8
00000001420524b3  440f28c6             movaps   xmm8, xmm6
00000001420524b7  440fc6dcaa           shufps   xmm11, xmm4, 0xaa
00000001420524bc  440f118b90000000     movups   xmmword ptr [rbx + 0x90], xmm9
00000001420524c4  440f119380000000     movups   xmmword ptr [rbx + 0x80], xmm10
00000001420524cc  440fc6c6c9           shufps   xmm8, xmm6, 0xc9
00000001420524d1  0fc6e400             shufps   xmm4, xmm4, 0
00000001420524d5  0f59e7               mulps    xmm4, xmm7
00000001420524d8  410f28f9             movaps   xmm7, xmm9
00000001420524dc  410fc6f9c9           shufps   xmm7, xmm9, 0xc9
00000001420524e1  450f59dd             mulps    xmm11, xmm13
00000001420524e5  0f58a424d0000000     addps    xmm4, xmmword ptr [rsp + 0xd0]
00000001420524ed  410fc6eac9           shufps   xmm5, xmm10, 0xc9
00000001420524f2  450fc6c9d2           shufps   xmm9, xmm9, 0xd2
00000001420524f7  440f58d8             addps    xmm11, xmm0
00000001420524fb  450fc6d2d2           shufps   xmm10, xmm10, 0xd2
0000000142052500  0f28c7               movaps   xmm0, xmm7
0000000142052503  410f28d9             movaps   xmm3, xmm9
0000000142052507  410f59c2             mulps    xmm0, xmm10
000000014205250b  0f59dd               mulps    xmm3, xmm5
000000014205250e  440f58dc             addps    xmm11, xmm4
0000000142052512  450f59c8             mulps    xmm9, xmm8
0000000142052516  0f28e6               movaps   xmm4, xmm6
0000000142052519  450f59c2             mulps    xmm8, xmm10
000000014205251d  0f5cd8               subps    xmm3, xmm0
0000000142052520  0fc6e6d2             shufps   xmm4, xmm6, 0xd2
0000000142052524  440f119ba0000000     movups   xmmword ptr [rbx + 0xa0], xmm11
000000014205252c  0f59fc               mulps    xmm7, xmm4
000000014205252f  0f59e5               mulps    xmm4, xmm5
0000000142052532  0f28cb               movaps   xmm1, xmm3
0000000142052535  0f59ce               mulps    xmm1, xmm6
0000000142052538  410f5cf9             subps    xmm7, xmm9
000000014205253c  440f5cc4             subps    xmm8, xmm4
0000000142052540  0f28d1               movaps   xmm2, xmm1
0000000142052543  0f28c1               movaps   xmm0, xmm1
0000000142052546  0fc6d155             shufps   xmm2, xmm1, 0x55
000000014205254a  0fc6c100             shufps   xmm0, xmm1, 0
000000014205254e  0f58d0               addps    xmm2, xmm0
0000000142052551  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142052555  0f58d1               addps    xmm2, xmm1
0000000142052558  0f53ca               rcpps    xmm1, xmm2
000000014205255b  0f28c1               movaps   xmm0, xmm1
000000014205255e  0f59c2               mulps    xmm0, xmm2
0000000142052561  0f2815f8b33101       movaps   xmm2, xmmword ptr [rip + 0x131b3f8]
0000000142052568  0f5cd0               subps    xmm2, xmm0
000000014205256b  410f28c3             movaps   xmm0, xmm11
000000014205256f  410fc6c300           shufps   xmm0, xmm11, 0
0000000142052574  0f59d1               mulps    xmm2, xmm1
0000000142052577  410f28cb             movaps   xmm1, xmm11
000000014205257b  410fc6cb55           shufps   xmm1, xmm11, 0x55
0000000142052580  450fc6dbaa           shufps   xmm11, xmm11, 0xaa
0000000142052585  0f59fa               mulps    xmm7, xmm2
0000000142052588  0f28f2               movaps   xmm6, xmm2
000000014205258b  0f59f3               mulps    xmm6, xmm3
000000014205258e  440f59c2             mulps    xmm8, xmm2
0000000142052592  0f28de               movaps   xmm3, xmm6
0000000142052595  0f28d6               movaps   xmm2, xmm6
0000000142052598  0fc6df00             shufps   xmm3, xmm7, 0
000000014205259c  410fc6d808           shufps   xmm3, xmm8, 8
00000001420525a1  0fc6d755             shufps   xmm2, xmm7, 0x55
00000001420525a5  410fc6d058           shufps   xmm2, xmm8, 0x58
00000001420525aa  0f59ca               mulps    xmm1, xmm2
00000001420525ad  0f59c3               mulps    xmm0, xmm3
00000001420525b0  0fc6f7aa             shufps   xmm6, xmm7, 0xaa
00000001420525b4  410fc6f0a8           shufps   xmm6, xmm8, 0xa8
00000001420525b9  440f59de             mulps    xmm11, xmm6
00000001420525bd  0f58c8               addps    xmm1, xmm0
00000001420525c0  410f58cb             addps    xmm1, xmm11
00000001420525c4  0f570d85a72301       xorps    xmm1, xmmword ptr [rip + 0x123a785]
00000001420525cb  0f118ba0000000       movups   xmmword ptr [rbx + 0xa0], xmm1
00000001420525d2  0f115b70             movups   xmmword ptr [rbx + 0x70], xmm3
00000001420525d6  0f119380000000       movups   xmmword ptr [rbx + 0x80], xmm2
00000001420525dd  0f11b390000000       movups   xmmword ptr [rbx + 0x90], xmm6
00000001420525e4  f3440f11a3bc000000   movss    dword ptr [rbx + 0xbc], xmm12
00000001420525ed  eb45                 jmp      0x142052634
00000001420525ef  0f2805caa72301       movaps   xmm0, xmmword ptr [rip + 0x123a7ca]
00000001420525f6  0f114370             movups   xmmword ptr [rbx + 0x70], xmm0
00000001420525fa  0f280dcfa72301       movaps   xmm1, xmmword ptr [rip + 0x123a7cf]
0000000142052601  0f118b80000000       movups   xmmword ptr [rbx + 0x80], xmm1
0000000142052608  0f2805d1a72301       movaps   xmm0, xmmword ptr [rip + 0x123a7d1]
000000014205260f  0f118390000000       movups   xmmword ptr [rbx + 0x90], xmm0
0000000142052616  0f280dd3a72301       movaps   xmm1, xmmword ptr [rip + 0x123a7d3]
000000014205261d  f30f1005132bf300     movss    xmm0, dword ptr [rip + 0xf32b13]
0000000142052625  0f118ba0000000       movups   xmmword ptr [rbx + 0xa0], xmm1
000000014205262c  f30f1183bc000000     movss    dword ptr [rbx + 0xbc], xmm0
0000000142052634  4c8d9c2400020000     lea      r11, [rsp + 0x200]
000000014205263c  498b5b10             mov      rbx, qword ptr [r11 + 0x10]
0000000142052640  498b7328             mov      rsi, qword ptr [r11 + 0x28]
0000000142052644  410f2873f0           movaps   xmm6, xmmword ptr [r11 - 0x10]
0000000142052649  410f287be0           movaps   xmm7, xmmword ptr [r11 - 0x20]
000000014205264e  450f2843d0           movaps   xmm8, xmmword ptr [r11 - 0x30]
0000000142052653  450f284bc0           movaps   xmm9, xmmword ptr [r11 - 0x40]
0000000142052658  450f2853b0           movaps   xmm10, xmmword ptr [r11 - 0x50]
000000014205265d  450f285ba0           movaps   xmm11, xmmword ptr [r11 - 0x60]
0000000142052662  450f286390           movaps   xmm12, xmmword ptr [r11 - 0x70]
0000000142052667  450f286b80           movaps   xmm13, xmmword ptr [r11 - 0x80]
000000014205266c  450f28b370ffffff     movaps   xmm14, xmmword ptr [r11 - 0x90]
0000000142052674  450f28bb60ffffff     movaps   xmm15, xmmword ptr [r11 - 0xa0]
000000014205267c  498be3               mov      rsp, r11
000000014205267f  5f                   pop      rdi
0000000142052680  c3                   ret      
