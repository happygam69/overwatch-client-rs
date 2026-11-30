; 0x142ccc1e0..0x142ccc672 linear .pdata disassembly
0000000142ccc1e0  4881ec88000000       sub      rsp, 0x88
0000000142ccc1e7  410f1009             movups   xmm1, xmmword ptr [r9]
0000000142ccc1eb  410f5c08             subps    xmm1, xmmword ptr [r8]
0000000142ccc1ef  0f105110             movups   xmm2, xmmword ptr [rcx + 0x10]
0000000142ccc1f3  0f1019               movups   xmm3, xmmword ptr [rcx]
0000000142ccc1f6  0f282da30b9200       movaps   xmm5, xmmword ptr [rip + 0x920ba3]
0000000142ccc1fd  0f29742470           movaps   xmmword ptr [rsp + 0x70], xmm6
0000000142ccc202  440f294c2440         movaps   xmmword ptr [rsp + 0x40], xmm9
0000000142ccc208  0f28c1               movaps   xmm0, xmm1
0000000142ccc20b  f3440f104920         movss    xmm9, dword ptr [rcx + 0x20]
0000000142ccc211  0fc6c1c9             shufps   xmm0, xmm1, 0xc9
0000000142ccc215  440f29542430         movaps   xmmword ptr [rsp + 0x30], xmm10
0000000142ccc21b  450f105010           movups   xmm10, xmmword ptr [r8 + 0x10]
0000000142ccc220  410f59c2             mulps    xmm0, xmm10
0000000142ccc224  440f295c2420         movaps   xmmword ptr [rsp + 0x20], xmm11
0000000142ccc22a  440f28da             movaps   xmm11, xmm2
0000000142ccc22e  440f29642410         movaps   xmmword ptr [rsp + 0x10], xmm12
0000000142ccc234  440f5cdb             subps    xmm11, xmm3
0000000142ccc238  440f292c24           movaps   xmmword ptr [rsp], xmm13
0000000142ccc23d  450f28e2             movaps   xmm12, xmm10
0000000142ccc241  450fc6e2c9           shufps   xmm12, xmm10, 0xc9
0000000142ccc246  450f28ea             movaps   xmm13, xmm10
0000000142ccc24a  410f28f4             movaps   xmm6, xmm12
0000000142ccc24e  450fc6eaff           shufps   xmm13, xmm10, 0xff
0000000142ccc253  0f59f1               mulps    xmm6, xmm1
0000000142ccc256  410f28e3             movaps   xmm4, xmm11
0000000142ccc25a  0f59ed               mulps    xmm5, xmm5
0000000142ccc25d  410f59e3             mulps    xmm4, xmm11
0000000142ccc261  0f5cf0               subps    xmm6, xmm0
0000000142ccc264  450fc6c900           shufps   xmm9, xmm9, 0
0000000142ccc269  410f28c5             movaps   xmm0, xmm13
0000000142ccc26d  0f59c1               mulps    xmm0, xmm1
0000000142ccc270  0fc6f6c9             shufps   xmm6, xmm6, 0xc9
0000000142ccc274  0f58f0               addps    xmm6, xmm0
0000000142ccc277  0f28c6               movaps   xmm0, xmm6
0000000142ccc27a  0fc6c6c9             shufps   xmm0, xmm6, 0xc9
0000000142ccc27e  410f59c2             mulps    xmm0, xmm10
0000000142ccc282  410f59f4             mulps    xmm6, xmm12
0000000142ccc286  0f5cf0               subps    xmm6, xmm0
0000000142ccc289  0fc6f6c9             shufps   xmm6, xmm6, 0xc9
0000000142ccc28d  0f58f6               addps    xmm6, xmm6
0000000142ccc290  0f58f1               addps    xmm6, xmm1
0000000142ccc293  0f28cc               movaps   xmm1, xmm4
0000000142ccc296  0fc6cc99             shufps   xmm1, xmm4, 0x99
0000000142ccc29a  f30f58e1             addss    xmm4, xmm1
0000000142ccc29e  0f28c1               movaps   xmm0, xmm1
0000000142ccc2a1  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142ccc2a5  f30f58e0             addss    xmm4, xmm0
0000000142ccc2a9  0f28c5               movaps   xmm0, xmm5
0000000142ccc2ac  0fc6e400             shufps   xmm4, xmm4, 0
0000000142ccc2b0  0fc2c401             cmpltps  xmm0, xmm4
0000000142ccc2b4  0f50c0               movmskps eax, xmm0
0000000142ccc2b7  83f80f               cmp      eax, 0xf
0000000142ccc2ba  0f856b020000         jne      0x142ccc52b
0000000142ccc2c0  0f297c2460           movaps   xmmword ptr [rsp + 0x60], xmm7
0000000142ccc2c5  0f28d6               movaps   xmm2, xmm6
0000000142ccc2c8  0f5cd3               subps    xmm2, xmm3
0000000142ccc2cb  440f29442450         movaps   xmmword ptr [rsp + 0x50], xmm8
0000000142ccc2d1  440f280527872b00     movaps   xmm8, xmmword ptr [rip + 0x2b8727]
0000000142ccc2d9  410f59d3             mulps    xmm2, xmm11
0000000142ccc2dd  0f28ca               movaps   xmm1, xmm2
0000000142ccc2e0  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142ccc2e4  f30f58d1             addss    xmm2, xmm1
0000000142ccc2e8  0f28c1               movaps   xmm0, xmm1
0000000142ccc2eb  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142ccc2ef  f30f58d0             addss    xmm2, xmm0
0000000142ccc2f3  0fc6d200             shufps   xmm2, xmm2, 0
0000000142ccc2f7  0f5ed4               divps    xmm2, xmm4
0000000142ccc2fa  0f5d151fea3900       minps    xmm2, xmmword ptr [rip + 0x39ea1f]
0000000142ccc301  440f5fc2             maxps    xmm8, xmm2
0000000142ccc305  450f59c3             mulps    xmm8, xmm11
0000000142ccc309  440f58c3             addps    xmm8, xmm3
0000000142ccc30d  410f5cf0             subps    xmm6, xmm8
0000000142ccc311  0f28fe               movaps   xmm7, xmm6
0000000142ccc314  0f59fe               mulps    xmm7, xmm6
0000000142ccc317  0f28cf               movaps   xmm1, xmm7
0000000142ccc31a  0fc6cf99             shufps   xmm1, xmm7, 0x99
0000000142ccc31e  f30f58f9             addss    xmm7, xmm1
0000000142ccc322  0f28c1               movaps   xmm0, xmm1
0000000142ccc325  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142ccc329  f30f58f8             addss    xmm7, xmm0
0000000142ccc32d  0fc6ff00             shufps   xmm7, xmm7, 0
0000000142ccc331  0fc2ef01             cmpltps  xmm5, xmm7
0000000142ccc335  0f50c5               movmskps eax, xmm5
0000000142ccc338  83f80f               cmp      eax, 0xf
0000000142ccc33b  7527                 jne      0x142ccc364
0000000142ccc33d  0f281d2c0a9200       movaps   xmm3, xmmword ptr [rip + 0x920a2c]
0000000142ccc344  0f52d7               rsqrtps  xmm2, xmm7
0000000142ccc347  0f28c3               movaps   xmm0, xmm3
0000000142ccc34a  0f59c7               mulps    xmm0, xmm7
0000000142ccc34d  0f28ca               movaps   xmm1, xmm2
0000000142ccc350  0f59ca               mulps    xmm1, xmm2
0000000142ccc353  0f59c8               mulps    xmm1, xmm0
0000000142ccc356  0f5cd9               subps    xmm3, xmm1
0000000142ccc359  0f59da               mulps    xmm3, xmm2
0000000142ccc35c  0f58da               addps    xmm3, xmm2
0000000142ccc35f  e900010000           jmp      0x142ccc464
0000000142ccc364  0f282d050a9200       movaps   xmm5, xmmword ptr [rip + 0x920a05]
0000000142ccc36b  0f52d4               rsqrtps  xmm2, xmm4
0000000142ccc36e  0f28c5               movaps   xmm0, xmm5
0000000142ccc371  0f59c4               mulps    xmm0, xmm4
0000000142ccc374  0f28ca               movaps   xmm1, xmm2
0000000142ccc377  0f59ca               mulps    xmm1, xmm2
0000000142ccc37a  0f59c8               mulps    xmm1, xmm0
0000000142ccc37d  0f5ce9               subps    xmm5, xmm1
0000000142ccc380  0f59ea               mulps    xmm5, xmm2
0000000142ccc383  0f58ea               addps    xmm5, xmm2
0000000142ccc386  410f59eb             mulps    xmm5, xmm11
0000000142ccc38a  0f28e5               movaps   xmm4, xmm5
0000000142ccc38d  0f59e5               mulps    xmm4, xmm5
0000000142ccc390  0f28c4               movaps   xmm0, xmm4
0000000142ccc393  0f28cc               movaps   xmm1, xmm4
0000000142ccc396  0fc6c455             shufps   xmm0, xmm4, 0x55
0000000142ccc39a  0fc6cc00             shufps   xmm1, xmm4, 0
0000000142ccc39e  0fc2c801             cmpltps  xmm1, xmm0
0000000142ccc3a2  0f28d9               movaps   xmm3, xmm1
0000000142ccc3a5  0f540df4049200       andps    xmm1, xmmword ptr [rip + 0x9204f4]
0000000142ccc3ac  0f551ded4c6c00       andnps   xmm3, xmmword ptr [rip + 0x6c4ced]
0000000142ccc3b3  0f56d9               orps     xmm3, xmm1
0000000142ccc3b6  0f28d3               movaps   xmm2, xmm3
0000000142ccc3b9  0f59d4               mulps    xmm2, xmm4
0000000142ccc3bc  0f28ca               movaps   xmm1, xmm2
0000000142ccc3bf  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142ccc3c3  f30f58d1             addss    xmm2, xmm1
0000000142ccc3c7  0f28c1               movaps   xmm0, xmm1
0000000142ccc3ca  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142ccc3ce  0f28cc               movaps   xmm1, xmm4
0000000142ccc3d1  0fc6cc99             shufps   xmm1, xmm4, 0x99
0000000142ccc3d5  f30f58d0             addss    xmm2, xmm0
0000000142ccc3d9  0f28c4               movaps   xmm0, xmm4
0000000142ccc3dc  0fc6c4aa             shufps   xmm0, xmm4, 0xaa
0000000142ccc3e0  f30f58e1             addss    xmm4, xmm1
0000000142ccc3e4  0fc6d200             shufps   xmm2, xmm2, 0
0000000142ccc3e8  0fc2d001             cmpltps  xmm2, xmm0
0000000142ccc3ec  0f28f2               movaps   xmm6, xmm2
0000000142ccc3ef  0f28c1               movaps   xmm0, xmm1
0000000142ccc3f2  0f5535a7069200       andnps   xmm6, xmmword ptr [rip + 0x9206a7]
0000000142ccc3f9  0f54d3               andps    xmm2, xmm3
0000000142ccc3fc  f30f101de0e62a00     movss    xmm3, dword ptr [rip + 0x2ae6e0]
0000000142ccc404  0f56f2               orps     xmm6, xmm2
0000000142ccc407  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142ccc40b  0f28d5               movaps   xmm2, xmm5
0000000142ccc40e  0f59d6               mulps    xmm2, xmm6
0000000142ccc411  f30f58e0             addss    xmm4, xmm0
0000000142ccc415  0f28ca               movaps   xmm1, xmm2
0000000142ccc418  0fc6e400             shufps   xmm4, xmm4, 0
0000000142ccc41c  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142ccc420  f30f58d1             addss    xmm2, xmm1
0000000142ccc424  0f28c1               movaps   xmm0, xmm1
0000000142ccc427  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142ccc42b  f30f58d0             addss    xmm2, xmm0
0000000142ccc42f  0fc6d200             shufps   xmm2, xmm2, 0
0000000142ccc433  0f59d5               mulps    xmm2, xmm5
0000000142ccc436  0f5ed4               divps    xmm2, xmm4
0000000142ccc439  0f5cf2               subps    xmm6, xmm2
0000000142ccc43c  0f28d6               movaps   xmm2, xmm6
0000000142ccc43f  0f59d6               mulps    xmm2, xmm6
0000000142ccc442  0f28ca               movaps   xmm1, xmm2
0000000142ccc445  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142ccc449  f30f58d1             addss    xmm2, xmm1
0000000142ccc44d  0f28c1               movaps   xmm0, xmm1
0000000142ccc450  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142ccc454  f30f58d0             addss    xmm2, xmm0
0000000142ccc458  f30f51d2             sqrtss   xmm2, xmm2
0000000142ccc45c  f30f5eda             divss    xmm3, xmm2
0000000142ccc460  0fc6db00             shufps   xmm3, xmm3, 0
0000000142ccc464  0f59f3               mulps    xmm6, xmm3
0000000142ccc467  0f28d6               movaps   xmm2, xmm6
0000000142ccc46a  410f59d1             mulps    xmm2, xmm9
0000000142ccc46e  450f59c9             mulps    xmm9, xmm9
0000000142ccc472  410f58d0             addps    xmm2, xmm8
0000000142ccc476  410fc2f902           cmpleps  xmm7, xmm9
0000000142ccc47b  0f50c7               movmskps eax, xmm7
0000000142ccc47e  0f28ca               movaps   xmm1, xmm2
0000000142ccc481  0f28c2               movaps   xmm0, xmm2
0000000142ccc484  0fc6cac9             shufps   xmm1, xmm2, 0xc9
0000000142ccc488  83f80f               cmp      eax, 0xf
0000000142ccc48b  410f59c4             mulps    xmm0, xmm12
0000000142ccc48f  0f94c1               sete     cl
0000000142ccc492  410f59ca             mulps    xmm1, xmm10
0000000142ccc496  0f5cc8               subps    xmm1, xmm0
0000000142ccc499  0f28c2               movaps   xmm0, xmm2
0000000142ccc49c  410f59c5             mulps    xmm0, xmm13
0000000142ccc4a0  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ccc4a4  0f58c8               addps    xmm1, xmm0
0000000142ccc4a7  0f28c1               movaps   xmm0, xmm1
0000000142ccc4aa  0fc6c1c9             shufps   xmm0, xmm1, 0xc9
0000000142ccc4ae  410f59cc             mulps    xmm1, xmm12
0000000142ccc4b2  410f59c2             mulps    xmm0, xmm10
0000000142ccc4b6  0f5cc1               subps    xmm0, xmm1
0000000142ccc4b9  0f28ce               movaps   xmm1, xmm6
0000000142ccc4bc  0fc6cec9             shufps   xmm1, xmm6, 0xc9
0000000142ccc4c0  0fc6c0c9             shufps   xmm0, xmm0, 0xc9
0000000142ccc4c4  0f58c0               addps    xmm0, xmm0
0000000142ccc4c7  0f58c2               addps    xmm0, xmm2
0000000142ccc4ca  410f5800             addps    xmm0, xmmword ptr [r8]
0000000142ccc4ce  0f1102               movups   xmmword ptr [rdx], xmm0
0000000142ccc4d1  410f105010           movups   xmm2, xmmword ptr [r8 + 0x10]
0000000142ccc4d6  0f59ca               mulps    xmm1, xmm2
0000000142ccc4d9  0f28da               movaps   xmm3, xmm2
0000000142ccc4dc  0fc6dac9             shufps   xmm3, xmm2, 0xc9
0000000142ccc4e0  0f28c3               movaps   xmm0, xmm3
0000000142ccc4e3  0f59c6               mulps    xmm0, xmm6
0000000142ccc4e6  0f5cc8               subps    xmm1, xmm0
0000000142ccc4e9  0f28c2               movaps   xmm0, xmm2
0000000142ccc4ec  0fc6c2ff             shufps   xmm0, xmm2, 0xff
0000000142ccc4f0  0f59c6               mulps    xmm0, xmm6
0000000142ccc4f3  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ccc4f7  0f58c1               addps    xmm0, xmm1
0000000142ccc4fa  0f28c8               movaps   xmm1, xmm0
0000000142ccc4fd  0fc6c8c9             shufps   xmm1, xmm0, 0xc9
0000000142ccc501  0f59ca               mulps    xmm1, xmm2
0000000142ccc504  0f59c3               mulps    xmm0, xmm3
0000000142ccc507  0f5cc8               subps    xmm1, xmm0
0000000142ccc50a  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ccc50e  0f58c9               addps    xmm1, xmm1
0000000142ccc511  0f58ce               addps    xmm1, xmm6
0000000142ccc514  0f114a10             movups   xmmword ptr [rdx + 0x10], xmm1
0000000142ccc518  884a20               mov      byte ptr [rdx + 0x20], cl
0000000142ccc51b  440f28442450         movaps   xmm8, xmmword ptr [rsp + 0x50]
0000000142ccc521  0f287c2460           movaps   xmm7, xmmword ptr [rsp + 0x60]
0000000142ccc526  e91d010000           jmp      0x142ccc648
0000000142ccc52b  0f282d3e089200       movaps   xmm5, xmmword ptr [rip + 0x92083e]
0000000142ccc532  0f58da               addps    xmm3, xmm2
0000000142ccc535  0f59dd               mulps    xmm3, xmm5
0000000142ccc538  0f5cf3               subps    xmm6, xmm3
0000000142ccc53b  0f28e6               movaps   xmm4, xmm6
0000000142ccc53e  0f59e6               mulps    xmm4, xmm6
0000000142ccc541  0f28cc               movaps   xmm1, xmm4
0000000142ccc544  0fc6cc99             shufps   xmm1, xmm4, 0x99
0000000142ccc548  f30f58e1             addss    xmm4, xmm1
0000000142ccc54c  0f28c1               movaps   xmm0, xmm1
0000000142ccc54f  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142ccc553  f30f58e0             addss    xmm4, xmm0
0000000142ccc557  0f280552089200       movaps   xmm0, xmmword ptr [rip + 0x920852]
0000000142ccc55e  0fc6e400             shufps   xmm4, xmm4, 0
0000000142ccc562  0fc2c401             cmpltps  xmm0, xmm4
0000000142ccc566  0f50c0               movmskps eax, xmm0
0000000142ccc569  83f80f               cmp      eax, 0xf
0000000142ccc56c  7520                 jne      0x142ccc58e
0000000142ccc56e  0f52d4               rsqrtps  xmm2, xmm4
0000000142ccc571  0f28c5               movaps   xmm0, xmm5
0000000142ccc574  0f59c4               mulps    xmm0, xmm4
0000000142ccc577  0f28ca               movaps   xmm1, xmm2
0000000142ccc57a  0f59ca               mulps    xmm1, xmm2
0000000142ccc57d  0f59c8               mulps    xmm1, xmm0
0000000142ccc580  0f5ce9               subps    xmm5, xmm1
0000000142ccc583  0f59ea               mulps    xmm5, xmm2
0000000142ccc586  0f58ea               addps    xmm5, xmm2
0000000142ccc589  0f59ee               mulps    xmm5, xmm6
0000000142ccc58c  eb07                 jmp      0x142ccc595
0000000142ccc58e  0f282d0b039200       movaps   xmm5, xmmword ptr [rip + 0x92030b]
0000000142ccc595  0f28d5               movaps   xmm2, xmm5
0000000142ccc598  410f59d1             mulps    xmm2, xmm9
0000000142ccc59c  450f59c9             mulps    xmm9, xmm9
0000000142ccc5a0  0f58d3               addps    xmm2, xmm3
0000000142ccc5a3  410fc2e102           cmpleps  xmm4, xmm9
0000000142ccc5a8  0f50c4               movmskps eax, xmm4
0000000142ccc5ab  0f28ca               movaps   xmm1, xmm2
0000000142ccc5ae  0f28c2               movaps   xmm0, xmm2
0000000142ccc5b1  0fc6cac9             shufps   xmm1, xmm2, 0xc9
0000000142ccc5b5  83f80f               cmp      eax, 0xf
0000000142ccc5b8  410f59c4             mulps    xmm0, xmm12
0000000142ccc5bc  0f94c1               sete     cl
0000000142ccc5bf  410f59ca             mulps    xmm1, xmm10
0000000142ccc5c3  0f5cc8               subps    xmm1, xmm0
0000000142ccc5c6  0f28c2               movaps   xmm0, xmm2
0000000142ccc5c9  410f59c5             mulps    xmm0, xmm13
0000000142ccc5cd  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ccc5d1  0f58c8               addps    xmm1, xmm0
0000000142ccc5d4  0f28c1               movaps   xmm0, xmm1
0000000142ccc5d7  0fc6c1c9             shufps   xmm0, xmm1, 0xc9
0000000142ccc5db  410f59cc             mulps    xmm1, xmm12
0000000142ccc5df  410f59c2             mulps    xmm0, xmm10
0000000142ccc5e3  0f5cc1               subps    xmm0, xmm1
0000000142ccc5e6  0f28cd               movaps   xmm1, xmm5
0000000142ccc5e9  0fc6cdc9             shufps   xmm1, xmm5, 0xc9
0000000142ccc5ed  0fc6c0c9             shufps   xmm0, xmm0, 0xc9
0000000142ccc5f1  0f58c0               addps    xmm0, xmm0
0000000142ccc5f4  0f58c2               addps    xmm0, xmm2
0000000142ccc5f7  410f5800             addps    xmm0, xmmword ptr [r8]
0000000142ccc5fb  0f1102               movups   xmmword ptr [rdx], xmm0
0000000142ccc5fe  410f105010           movups   xmm2, xmmword ptr [r8 + 0x10]
0000000142ccc603  0f59ca               mulps    xmm1, xmm2
0000000142ccc606  0f28da               movaps   xmm3, xmm2
0000000142ccc609  0fc6dac9             shufps   xmm3, xmm2, 0xc9
0000000142ccc60d  0f28c3               movaps   xmm0, xmm3
0000000142ccc610  0f59c5               mulps    xmm0, xmm5
0000000142ccc613  0f5cc8               subps    xmm1, xmm0
0000000142ccc616  0f28c2               movaps   xmm0, xmm2
0000000142ccc619  0fc6c2ff             shufps   xmm0, xmm2, 0xff
0000000142ccc61d  0f59c5               mulps    xmm0, xmm5
0000000142ccc620  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ccc624  0f58c1               addps    xmm0, xmm1
0000000142ccc627  0f28c8               movaps   xmm1, xmm0
0000000142ccc62a  0fc6c8c9             shufps   xmm1, xmm0, 0xc9
0000000142ccc62e  0f59ca               mulps    xmm1, xmm2
0000000142ccc631  0f59c3               mulps    xmm0, xmm3
0000000142ccc634  0f5cc8               subps    xmm1, xmm0
0000000142ccc637  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ccc63b  0f58c9               addps    xmm1, xmm1
0000000142ccc63e  0f58cd               addps    xmm1, xmm5
0000000142ccc641  0f114a10             movups   xmmword ptr [rdx + 0x10], xmm1
0000000142ccc645  884a20               mov      byte ptr [rdx + 0x20], cl
0000000142ccc648  0f28742470           movaps   xmm6, xmmword ptr [rsp + 0x70]
0000000142ccc64d  440f284c2440         movaps   xmm9, xmmword ptr [rsp + 0x40]
0000000142ccc653  440f28542430         movaps   xmm10, xmmword ptr [rsp + 0x30]
0000000142ccc659  440f285c2420         movaps   xmm11, xmmword ptr [rsp + 0x20]
0000000142ccc65f  440f28642410         movaps   xmm12, xmmword ptr [rsp + 0x10]
0000000142ccc665  440f282c24           movaps   xmm13, xmmword ptr [rsp]
0000000142ccc66a  4881c488000000       add      rsp, 0x88
0000000142ccc671  c3                   ret      
