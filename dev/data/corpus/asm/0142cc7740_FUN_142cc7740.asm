; 0x142cc7740..0x142cc8d72 linear .pdata disassembly
0000000142cc7740  488bc4               mov      rax, rsp
0000000142cc7743  4881ec58030000       sub      rsp, 0x358
0000000142cc774a  0f102a               movups   xmm5, xmmword ptr [rdx]
0000000142cc774d  0f2970e8             movaps   xmmword ptr [rax - 0x18], xmm6
0000000142cc7751  0f2978d8             movaps   xmmword ptr [rax - 0x28], xmm7
0000000142cc7755  0f107a50             movups   xmm7, xmmword ptr [rdx + 0x50]
0000000142cc7759  440f2940c8           movaps   xmmword ptr [rax - 0x38], xmm8
0000000142cc775e  0f28cf               movaps   xmm1, xmm7
0000000142cc7761  440f2948b8           movaps   xmmword ptr [rax - 0x48], xmm9
0000000142cc7766  0f5ccd               subps    xmm1, xmm5
0000000142cc7769  440f2950a8           movaps   xmmword ptr [rax - 0x58], xmm10
0000000142cc776e  440f295898           movaps   xmmword ptr [rax - 0x68], xmm11
0000000142cc7773  440f109af0000000     movups   xmm11, xmmword ptr [rdx + 0xf0]
0000000142cc777b  440f296088           movaps   xmmword ptr [rax - 0x78], xmm12
0000000142cc7780  440f29a878ffffff     movaps   xmmword ptr [rax - 0x88], xmm13
0000000142cc7788  0f28c1               movaps   xmm0, xmm1
0000000142cc778b  0fc6c1c9             shufps   xmm0, xmm1, 0xc9
0000000142cc778f  440f29b068ffffff     movaps   xmmword ptr [rax - 0x98], xmm14
0000000142cc7797  440f29b858ffffff     movaps   xmmword ptr [rax - 0xa8], xmm15
0000000142cc779f  440f10baa0000000     movups   xmm15, xmmword ptr [rdx + 0xa0]
0000000142cc77a7  410f28d7             movaps   xmm2, xmm15
0000000142cc77ab  0f296c2470           movaps   xmmword ptr [rsp + 0x70], xmm5
0000000142cc77b0  0f5cd5               subps    xmm2, xmm5
0000000142cc77b3  0f297c2450           movaps   xmmword ptr [rsp + 0x50], xmm7
0000000142cc77b8  440f297c2460         movaps   xmmword ptr [rsp + 0x60], xmm15
0000000142cc77be  0f59c2               mulps    xmm0, xmm2
0000000142cc77c1  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000142cc77c5  0f59d1               mulps    xmm2, xmm1
0000000142cc77c8  0f5cd0               subps    xmm2, xmm0
0000000142cc77cb  0f28c5               movaps   xmm0, xmm5
0000000142cc77ce  410f5cc3             subps    xmm0, xmm11
0000000142cc77d2  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000142cc77d6  0f59d0               mulps    xmm2, xmm0
0000000142cc77d9  0f28ca               movaps   xmm1, xmm2
0000000142cc77dc  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cc77e0  f30f58d1             addss    xmm2, xmm1
0000000142cc77e4  0f28c1               movaps   xmm0, xmm1
0000000142cc77e7  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc77eb  f30f58d0             addss    xmm2, xmm0
0000000142cc77ef  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cc77f3  0fc21505d22b0001     cmpltps  xmm2, xmmword ptr [rip + 0x2bd205]
0000000142cc77fb  0f50c2               movmskps eax, xmm2
0000000142cc77fe  83f80f               cmp      eax, 0xf
0000000142cc7801  0f8590000000         jne      0x142cc7897
0000000142cc7807  0f10aa80000000       movups   xmm5, xmmword ptr [rdx + 0x80]
0000000142cc780e  410f28c7             movaps   xmm0, xmm15
0000000142cc7812  0f105a60             movups   xmm3, xmmword ptr [rdx + 0x60]
0000000142cc7816  0f28d7               movaps   xmm2, xmm7
0000000142cc7819  0f106270             movups   xmm4, xmmword ptr [rdx + 0x70]
0000000142cc781d  0f10b290000000       movups   xmm6, xmmword ptr [rdx + 0x90]
0000000142cc7824  0f114250             movups   xmmword ptr [rdx + 0x50], xmm0
0000000142cc7828  0f108ab0000000       movups   xmm1, xmmword ptr [rdx + 0xb0]
0000000142cc782f  0f114a60             movups   xmmword ptr [rdx + 0x60], xmm1
0000000142cc7833  0f1082c0000000       movups   xmm0, xmmword ptr [rdx + 0xc0]
0000000142cc783a  0f114270             movups   xmmword ptr [rdx + 0x70], xmm0
0000000142cc783e  0f108ad0000000       movups   xmm1, xmmword ptr [rdx + 0xd0]
0000000142cc7845  0f118a80000000       movups   xmmword ptr [rdx + 0x80], xmm1
0000000142cc784c  0f1082e0000000       movups   xmm0, xmmword ptr [rdx + 0xe0]
0000000142cc7853  0f118290000000       movups   xmmword ptr [rdx + 0x90], xmm0
0000000142cc785a  0f28c7               movaps   xmm0, xmm7
0000000142cc785d  0f11baa0000000       movups   xmmword ptr [rdx + 0xa0], xmm7
0000000142cc7864  410f28ff             movaps   xmm7, xmm15
0000000142cc7868  0f119ab0000000       movups   xmmword ptr [rdx + 0xb0], xmm3
0000000142cc786f  440f28f8             movaps   xmm15, xmm0
0000000142cc7873  0f11a2c0000000       movups   xmmword ptr [rdx + 0xc0], xmm4
0000000142cc787a  0f11aad0000000       movups   xmmword ptr [rdx + 0xd0], xmm5
0000000142cc7881  0f286c2470           movaps   xmm5, xmmword ptr [rsp + 0x70]
0000000142cc7886  0f11b2e0000000       movups   xmmword ptr [rdx + 0xe0], xmm6
0000000142cc788d  0f297c2450           movaps   xmmword ptr [rsp + 0x50], xmm7
0000000142cc7892  0f29442460           movaps   xmmword ptr [rsp + 0x60], xmm0
0000000142cc7897  66440f6f25009f2b00   movdqa   xmm12, xmmword ptr [rip + 0x2b9f00]
0000000142cc78a0  0f28d7               movaps   xmm2, xmm7
0000000142cc78a3  0f5cd5               subps    xmm2, xmm5
0000000142cc78a6  450f28d7             movaps   xmm10, xmm15
0000000142cc78aa  440f5cd5             subps    xmm10, xmm5
0000000142cc78ae  410f28e7             movaps   xmm4, xmm15
0000000142cc78b2  0f5ce7               subps    xmm4, xmm7
0000000142cc78b5  0f28da               movaps   xmm3, xmm2
0000000142cc78b8  0f299424e0000000     movaps   xmmword ptr [rsp + 0xe0], xmm2
0000000142cc78c0  0f59d7               mulps    xmm2, xmm7
0000000142cc78c3  0f59dd               mulps    xmm3, xmm5
0000000142cc78c6  440f29942400010000   movaps   xmmword ptr [rsp + 0x100], xmm10
0000000142cc78cf  0f29a424c0010000     movaps   xmmword ptr [rsp + 0x1c0], xmm4
0000000142cc78d7  0f28cb               movaps   xmm1, xmm3
0000000142cc78da  0fc6cb99             shufps   xmm1, xmm3, 0x99
0000000142cc78de  f30f58d9             addss    xmm3, xmm1
0000000142cc78e2  0f28c1               movaps   xmm0, xmm1
0000000142cc78e5  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc78e9  0f28ca               movaps   xmm1, xmm2
0000000142cc78ec  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cc78f0  f30f58d1             addss    xmm2, xmm1
0000000142cc78f4  f30f58d8             addss    xmm3, xmm0
0000000142cc78f8  0f28c1               movaps   xmm0, xmm1
0000000142cc78fb  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc78ff  f30f58d0             addss    xmm2, xmm0
0000000142cc7903  0fc6db00             shufps   xmm3, xmm3, 0
0000000142cc7907  410f57dc             xorps    xmm3, xmm12
0000000142cc790b  0f299c24d0000000     movaps   xmmword ptr [rsp + 0xd0], xmm3
0000000142cc7913  410f28da             movaps   xmm3, xmm10
0000000142cc7917  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cc791b  0f299424f0010000     movaps   xmmword ptr [rsp + 0x1f0], xmm2
0000000142cc7923  410f28d2             movaps   xmm2, xmm10
0000000142cc7927  0f59d5               mulps    xmm2, xmm5
0000000142cc792a  410f59df             mulps    xmm3, xmm15
0000000142cc792e  0f28ca               movaps   xmm1, xmm2
0000000142cc7931  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cc7935  f30f58d1             addss    xmm2, xmm1
0000000142cc7939  0f28c1               movaps   xmm0, xmm1
0000000142cc793c  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc7940  0f28cb               movaps   xmm1, xmm3
0000000142cc7943  0fc6cb99             shufps   xmm1, xmm3, 0x99
0000000142cc7947  f30f58d9             addss    xmm3, xmm1
0000000142cc794b  f30f58d0             addss    xmm2, xmm0
0000000142cc794f  0f28c1               movaps   xmm0, xmm1
0000000142cc7952  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc7956  f30f58d8             addss    xmm3, xmm0
0000000142cc795a  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cc795e  410f57d4             xorps    xmm2, xmm12
0000000142cc7962  0f29942420010000     movaps   xmmword ptr [rsp + 0x120], xmm2
0000000142cc796a  0fc6db00             shufps   xmm3, xmm3, 0
0000000142cc796e  0f299c2400020000     movaps   xmmword ptr [rsp + 0x200], xmm3
0000000142cc7976  410f28db             movaps   xmm3, xmm11
0000000142cc797a  0f5cdd               subps    xmm3, xmm5
0000000142cc797d  0f28d3               movaps   xmm2, xmm3
0000000142cc7980  0f299c24f0000000     movaps   xmmword ptr [rsp + 0xf0], xmm3
0000000142cc7988  0f59d5               mulps    xmm2, xmm5
0000000142cc798b  410f59db             mulps    xmm3, xmm11
0000000142cc798f  0f28ca               movaps   xmm1, xmm2
0000000142cc7992  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cc7996  f30f58d1             addss    xmm2, xmm1
0000000142cc799a  0f28c1               movaps   xmm0, xmm1
0000000142cc799d  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc79a1  0f28cb               movaps   xmm1, xmm3
0000000142cc79a4  0fc6cb99             shufps   xmm1, xmm3, 0x99
0000000142cc79a8  f30f58d9             addss    xmm3, xmm1
0000000142cc79ac  f30f58d0             addss    xmm2, xmm0
0000000142cc79b0  0f28c1               movaps   xmm0, xmm1
0000000142cc79b3  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc79b7  f30f58d8             addss    xmm3, xmm0
0000000142cc79bb  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cc79bf  410f57d4             xorps    xmm2, xmm12
0000000142cc79c3  0f299424c0000000     movaps   xmmword ptr [rsp + 0xc0], xmm2
0000000142cc79cb  0f28d4               movaps   xmm2, xmm4
0000000142cc79ce  0f59d7               mulps    xmm2, xmm7
0000000142cc79d1  0fc6db00             shufps   xmm3, xmm3, 0
0000000142cc79d5  0f299c2440010000     movaps   xmmword ptr [rsp + 0x140], xmm3
0000000142cc79dd  0f28ca               movaps   xmm1, xmm2
0000000142cc79e0  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cc79e4  0f28c1               movaps   xmm0, xmm1
0000000142cc79e7  f30f58d1             addss    xmm2, xmm1
0000000142cc79eb  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc79ef  f30f58d0             addss    xmm2, xmm0
0000000142cc79f3  0f28dc               movaps   xmm3, xmm4
0000000142cc79f6  410f59df             mulps    xmm3, xmm15
0000000142cc79fa  440f28ec             movaps   xmm13, xmm4
0000000142cc79fe  410f28f3             movaps   xmm6, xmm11
0000000142cc7a02  440fc6ecc9           shufps   xmm13, xmm4, 0xc9
0000000142cc7a07  0f5cf7               subps    xmm6, xmm7
0000000142cc7a0a  450f28f3             movaps   xmm14, xmm11
0000000142cc7a0e  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cc7a12  450f5cf7             subps    xmm14, xmm15
0000000142cc7a16  0f28cb               movaps   xmm1, xmm3
0000000142cc7a19  410f57d4             xorps    xmm2, xmm12
0000000142cc7a1d  0fc6cb99             shufps   xmm1, xmm3, 0x99
0000000142cc7a21  450f28cd             movaps   xmm9, xmm13
0000000142cc7a25  f30f58d9             addss    xmm3, xmm1
0000000142cc7a29  0f29942460010000     movaps   xmmword ptr [rsp + 0x160], xmm2
0000000142cc7a31  0f28c1               movaps   xmm0, xmm1
0000000142cc7a34  440f59ce             mulps    xmm9, xmm6
0000000142cc7a38  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc7a3c  0f28d6               movaps   xmm2, xmm6
0000000142cc7a3f  0f59d7               mulps    xmm2, xmm7
0000000142cc7a42  450f28c7             movaps   xmm8, xmm15
0000000142cc7a46  f30f58d8             addss    xmm3, xmm0
0000000142cc7a4a  450fc6c7c9           shufps   xmm8, xmm15, 0xc9
0000000142cc7a4f  0f29b42410020000     movaps   xmmword ptr [rsp + 0x210], xmm6
0000000142cc7a57  0f28ca               movaps   xmm1, xmm2
0000000142cc7a5a  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cc7a5e  f30f58d1             addss    xmm2, xmm1
0000000142cc7a62  0fc6db00             shufps   xmm3, xmm3, 0
0000000142cc7a66  0f299c2450010000     movaps   xmmword ptr [rsp + 0x150], xmm3
0000000142cc7a6e  0f28c1               movaps   xmm0, xmm1
0000000142cc7a71  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc7a75  0f28de               movaps   xmm3, xmm6
0000000142cc7a78  410f59db             mulps    xmm3, xmm11
0000000142cc7a7c  f30f58d0             addss    xmm2, xmm0
0000000142cc7a80  0f28cb               movaps   xmm1, xmm3
0000000142cc7a83  0fc6cb99             shufps   xmm1, xmm3, 0x99
0000000142cc7a87  f30f58d9             addss    xmm3, xmm1
0000000142cc7a8b  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cc7a8f  410f57d4             xorps    xmm2, xmm12
0000000142cc7a93  0f28c1               movaps   xmm0, xmm1
0000000142cc7a96  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc7a9a  0f29942480010000     movaps   xmmword ptr [rsp + 0x180], xmm2
0000000142cc7aa2  410f28d6             movaps   xmm2, xmm14
0000000142cc7aa6  410f59d7             mulps    xmm2, xmm15
0000000142cc7aaa  f30f58d8             addss    xmm3, xmm0
0000000142cc7aae  0f28ca               movaps   xmm1, xmm2
0000000142cc7ab1  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cc7ab5  0fc6db00             shufps   xmm3, xmm3, 0
0000000142cc7ab9  f30f58d1             addss    xmm2, xmm1
0000000142cc7abd  0f299c2470010000     movaps   xmmword ptr [rsp + 0x170], xmm3
0000000142cc7ac5  0f28c1               movaps   xmm0, xmm1
0000000142cc7ac8  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc7acc  410f28de             movaps   xmm3, xmm14
0000000142cc7ad0  410f59db             mulps    xmm3, xmm11
0000000142cc7ad4  f30f58d0             addss    xmm2, xmm0
0000000142cc7ad8  0f28cb               movaps   xmm1, xmm3
0000000142cc7adb  0fc6cb99             shufps   xmm1, xmm3, 0x99
0000000142cc7adf  f30f58d9             addss    xmm3, xmm1
0000000142cc7ae3  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cc7ae7  410f57d4             xorps    xmm2, xmm12
0000000142cc7aeb  0f28c1               movaps   xmm0, xmm1
0000000142cc7aee  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc7af2  0f299424a0010000     movaps   xmmword ptr [rsp + 0x1a0], xmm2
0000000142cc7afa  410f28d0             movaps   xmm2, xmm8
0000000142cc7afe  410f59d3             mulps    xmm2, xmm11
0000000142cc7b02  f30f58d8             addss    xmm3, xmm0
0000000142cc7b06  0f28c6               movaps   xmm0, xmm6
0000000142cc7b09  0fc6c6c9             shufps   xmm0, xmm6, 0xc9
0000000142cc7b0d  0f29842420020000     movaps   xmmword ptr [rsp + 0x220], xmm0
0000000142cc7b15  0f59c4               mulps    xmm0, xmm4
0000000142cc7b18  410f28e3             movaps   xmm4, xmm11
0000000142cc7b1c  0fc6db00             shufps   xmm3, xmm3, 0
0000000142cc7b20  410fc6e3c9           shufps   xmm4, xmm11, 0xc9
0000000142cc7b25  0f299c2490010000     movaps   xmmword ptr [rsp + 0x190], xmm3
0000000142cc7b2d  0f28da               movaps   xmm3, xmm2
0000000142cc7b30  440f5cc8             subps    xmm9, xmm0
0000000142cc7b34  0f28c4               movaps   xmm0, xmm4
0000000142cc7b37  410f59c7             mulps    xmm0, xmm15
0000000142cc7b3b  450fc6c9c9           shufps   xmm9, xmm9, 0xc9
0000000142cc7b40  0f29442420           movaps   xmmword ptr [rsp + 0x20], xmm0
0000000142cc7b45  0f5cd8               subps    xmm3, xmm0
0000000142cc7b48  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142cc7b4c  410f59d9             mulps    xmm3, xmm9
0000000142cc7b50  0f28cb               movaps   xmm1, xmm3
0000000142cc7b53  0fc6cb99             shufps   xmm1, xmm3, 0x99
0000000142cc7b57  f30f58d9             addss    xmm3, xmm1
0000000142cc7b5b  0f28c1               movaps   xmm0, xmm1
0000000142cc7b5e  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc7b62  410f28c8             movaps   xmm1, xmm8
0000000142cc7b66  0f59cf               mulps    xmm1, xmm7
0000000142cc7b69  f30f58d8             addss    xmm3, xmm0
0000000142cc7b6d  0f294c2440           movaps   xmmword ptr [rsp + 0x40], xmm1
0000000142cc7b72  0fc6db00             shufps   xmm3, xmm3, 0
0000000142cc7b76  0f299c2480000000     movaps   xmmword ptr [rsp + 0x80], xmm3
0000000142cc7b7e  0f28df               movaps   xmm3, xmm7
0000000142cc7b81  0fc6dfc9             shufps   xmm3, xmm7, 0xc9
0000000142cc7b85  0f28f3               movaps   xmm6, xmm3
0000000142cc7b88  0f299c24a0000000     movaps   xmmword ptr [rsp + 0xa0], xmm3
0000000142cc7b90  410f59f7             mulps    xmm6, xmm15
0000000142cc7b94  440f28fe             movaps   xmm15, xmm6
0000000142cc7b98  440f5cf9             subps    xmm15, xmm1
0000000142cc7b9c  450fc6ffc9           shufps   xmm15, xmm15, 0xc9
0000000142cc7ba1  450f59f9             mulps    xmm15, xmm9
0000000142cc7ba5  410f28cf             movaps   xmm1, xmm15
0000000142cc7ba9  410fc6cf99           shufps   xmm1, xmm15, 0x99
0000000142cc7bae  f3440f58f9           addss    xmm15, xmm1
0000000142cc7bb3  0f28c1               movaps   xmm0, xmm1
0000000142cc7bb6  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc7bba  f3440f58f8           addss    xmm15, xmm0
0000000142cc7bbf  0f28c3               movaps   xmm0, xmm3
0000000142cc7bc2  410f59c3             mulps    xmm0, xmm11
0000000142cc7bc6  0f28dc               movaps   xmm3, xmm4
0000000142cc7bc9  0f59df               mulps    xmm3, xmm7
0000000142cc7bcc  450fc6ff00           shufps   xmm15, xmm15, 0
0000000142cc7bd1  0f29442410           movaps   xmmword ptr [rsp + 0x10], xmm0
0000000142cc7bd6  440f29bc24b0010000   movaps   xmmword ptr [rsp + 0x1b0], xmm15
0000000142cc7bdf  0f28fb               movaps   xmm7, xmm3
0000000142cc7be2  0f59e5               mulps    xmm4, xmm5
0000000142cc7be5  0f5cf8               subps    xmm7, xmm0
0000000142cc7be8  0f292424             movaps   xmmword ptr [rsp], xmm4
0000000142cc7bec  0f28e5               movaps   xmm4, xmm5
0000000142cc7bef  0fc6e5c9             shufps   xmm4, xmm5, 0xc9
0000000142cc7bf3  0fc6ffc9             shufps   xmm7, xmm7, 0xc9
0000000142cc7bf7  410f59f9             mulps    xmm7, xmm9
0000000142cc7bfb  0f28cf               movaps   xmm1, xmm7
0000000142cc7bfe  0fc6cf99             shufps   xmm1, xmm7, 0x99
0000000142cc7c02  f30f58f9             addss    xmm7, xmm1
0000000142cc7c06  0f28c1               movaps   xmm0, xmm1
0000000142cc7c09  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc7c0d  0f288c24f0000000     movaps   xmm1, xmmword ptr [rsp + 0xf0]
0000000142cc7c15  440f28f9             movaps   xmm15, xmm1
0000000142cc7c19  440fc6f9c9           shufps   xmm15, xmm1, 0xc9
0000000142cc7c1e  f30f58f8             addss    xmm7, xmm0
0000000142cc7c22  410f28c2             movaps   xmm0, xmm10
0000000142cc7c26  410fc6c2c9           shufps   xmm0, xmm10, 0xc9
0000000142cc7c2b  0f29842410010000     movaps   xmmword ptr [rsp + 0x110], xmm0
0000000142cc7c33  0f59c1               mulps    xmm0, xmm1
0000000142cc7c36  0fc6ff00             shufps   xmm7, xmm7, 0
0000000142cc7c3a  0f29bc24b0000000     movaps   xmmword ptr [rsp + 0xb0], xmm7
0000000142cc7c42  410f28ff             movaps   xmm7, xmm15
0000000142cc7c46  410f59fa             mulps    xmm7, xmm10
0000000142cc7c4a  0f5cf8               subps    xmm7, xmm0
0000000142cc7c4d  0f28442420           movaps   xmm0, xmmword ptr [rsp + 0x20]
0000000142cc7c52  0f5cc2               subps    xmm0, xmm2
0000000142cc7c55  0fc6ffc9             shufps   xmm7, xmm7, 0xc9
0000000142cc7c59  0f28d0               movaps   xmm2, xmm0
0000000142cc7c5c  0f29442420           movaps   xmmword ptr [rsp + 0x20], xmm0
0000000142cc7c61  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000142cc7c65  0f59d7               mulps    xmm2, xmm7
0000000142cc7c68  0f28ca               movaps   xmm1, xmm2
0000000142cc7c6b  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cc7c6f  f30f58d1             addss    xmm2, xmm1
0000000142cc7c73  0f28c1               movaps   xmm0, xmm1
0000000142cc7c76  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc7c7a  f30f58d0             addss    xmm2, xmm0
0000000142cc7c7e  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cc7c82  0f29542420           movaps   xmmword ptr [rsp + 0x20], xmm2
0000000142cc7c87  0f28d4               movaps   xmm2, xmm4
0000000142cc7c8a  410f59d3             mulps    xmm2, xmm11
0000000142cc7c8e  0f28c2               movaps   xmm0, xmm2
0000000142cc7c91  0f5c0424             subps    xmm0, xmmword ptr [rsp]
0000000142cc7c95  0fc6c0c9             shufps   xmm0, xmm0, 0xc9
0000000142cc7c99  0f59c7               mulps    xmm0, xmm7
0000000142cc7c9c  440f59c5             mulps    xmm8, xmm5
0000000142cc7ca0  0f29442430           movaps   xmmword ptr [rsp + 0x30], xmm0
0000000142cc7ca5  0f28c8               movaps   xmm1, xmm0
0000000142cc7ca8  440f28542430         movaps   xmm10, xmmword ptr [rsp + 0x30]
0000000142cc7cae  0fc6c899             shufps   xmm1, xmm0, 0x99
0000000142cc7cb2  410f28e8             movaps   xmm5, xmm8
0000000142cc7cb6  f3440f58d1           addss    xmm10, xmm1
0000000142cc7cbb  0f28c1               movaps   xmm0, xmm1
0000000142cc7cbe  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc7cc2  410f28ca             movaps   xmm1, xmm10
0000000142cc7cc6  440f29542430         movaps   xmmword ptr [rsp + 0x30], xmm10
0000000142cc7ccc  f30f58c8             addss    xmm1, xmm0
0000000142cc7cd0  0f28c4               movaps   xmm0, xmm4
0000000142cc7cd3  0f59442460           mulps    xmm0, xmmword ptr [rsp + 0x60]
0000000142cc7cd8  0f59642450           mulps    xmm4, xmmword ptr [rsp + 0x50]
0000000142cc7cdd  0fc6c900             shufps   xmm1, xmm1, 0
0000000142cc7ce1  0f5ce8               subps    xmm5, xmm0
0000000142cc7ce4  0f29842490000000     movaps   xmmword ptr [rsp + 0x90], xmm0
0000000142cc7cec  0f294c2430           movaps   xmmword ptr [rsp + 0x30], xmm1
0000000142cc7cf1  440f28d4             movaps   xmm10, xmm4
0000000142cc7cf5  0fc6edc9             shufps   xmm5, xmm5, 0xc9
0000000142cc7cf9  0f59ef               mulps    xmm5, xmm7
0000000142cc7cfc  0f28cd               movaps   xmm1, xmm5
0000000142cc7cff  0fc6cd99             shufps   xmm1, xmm5, 0x99
0000000142cc7d03  f30f58e9             addss    xmm5, xmm1
0000000142cc7d07  0f28c1               movaps   xmm0, xmm1
0000000142cc7d0a  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc7d0e  0f288c24e0000000     movaps   xmm1, xmmword ptr [rsp + 0xe0]
0000000142cc7d16  f30f58e8             addss    xmm5, xmm0
0000000142cc7d1a  410f28c7             movaps   xmm0, xmm15
0000000142cc7d1e  0f59c1               mulps    xmm0, xmm1
0000000142cc7d21  0fc6ed00             shufps   xmm5, xmm5, 0
0000000142cc7d25  0f29842470020000     movaps   xmmword ptr [rsp + 0x270], xmm0
0000000142cc7d2d  0f29ac24d0010000     movaps   xmmword ptr [rsp + 0x1d0], xmm5
0000000142cc7d35  0f28e9               movaps   xmm5, xmm1
0000000142cc7d38  0fc6e9c9             shufps   xmm5, xmm1, 0xc9
0000000142cc7d3c  0f28cd               movaps   xmm1, xmm5
0000000142cc7d3f  0f29ac2430010000     movaps   xmmword ptr [rsp + 0x130], xmm5
0000000142cc7d47  0f598c24f0000000     mulps    xmm1, xmmword ptr [rsp + 0xf0]
0000000142cc7d4f  0f28e9               movaps   xmm5, xmm1
0000000142cc7d52  0f298c2480020000     movaps   xmmword ptr [rsp + 0x280], xmm1
0000000142cc7d5a  0f5ce8               subps    xmm5, xmm0
0000000142cc7d5d  0f28442410           movaps   xmm0, xmmword ptr [rsp + 0x10]
0000000142cc7d62  0f5cc3               subps    xmm0, xmm3
0000000142cc7d65  0fc6edc9             shufps   xmm5, xmm5, 0xc9
0000000142cc7d69  0f28d8               movaps   xmm3, xmm0
0000000142cc7d6c  0f29442410           movaps   xmmword ptr [rsp + 0x10], xmm0
0000000142cc7d71  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142cc7d75  0f59dd               mulps    xmm3, xmm5
0000000142cc7d78  0f28cb               movaps   xmm1, xmm3
0000000142cc7d7b  0fc6cb99             shufps   xmm1, xmm3, 0x99
0000000142cc7d7f  f30f58d9             addss    xmm3, xmm1
0000000142cc7d83  0f28c1               movaps   xmm0, xmm1
0000000142cc7d86  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc7d8a  f30f58d8             addss    xmm3, xmm0
0000000142cc7d8e  0fc6db00             shufps   xmm3, xmm3, 0
0000000142cc7d92  0f295c2410           movaps   xmmword ptr [rsp + 0x10], xmm3
0000000142cc7d97  0f289c24a0000000     movaps   xmm3, xmmword ptr [rsp + 0xa0]
0000000142cc7d9f  0f595c2470           mulps    xmm3, xmmword ptr [rsp + 0x70]
0000000142cc7da4  440f5cd3             subps    xmm10, xmm3
0000000142cc7da8  450fc6d2c9           shufps   xmm10, xmm10, 0xc9
0000000142cc7dad  440f59d5             mulps    xmm10, xmm5
0000000142cc7db1  410f28ca             movaps   xmm1, xmm10
0000000142cc7db5  410fc6ca99           shufps   xmm1, xmm10, 0x99
0000000142cc7dba  f3440f58d1           addss    xmm10, xmm1
0000000142cc7dbf  0f28c1               movaps   xmm0, xmm1
0000000142cc7dc2  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc7dc6  f3440f58d0           addss    xmm10, xmm0
0000000142cc7dcb  0f280424             movaps   xmm0, xmmword ptr [rsp]
0000000142cc7dcf  0f5cc2               subps    xmm0, xmm2
0000000142cc7dd2  450fc6d200           shufps   xmm10, xmm10, 0
0000000142cc7dd7  0f28d0               movaps   xmm2, xmm0
0000000142cc7dda  0f290424             movaps   xmmword ptr [rsp], xmm0
0000000142cc7dde  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000142cc7de2  0f59d5               mulps    xmm2, xmm5
0000000142cc7de5  440f299424e0010000   movaps   xmmword ptr [rsp + 0x1e0], xmm10
0000000142cc7dee  0f28ca               movaps   xmm1, xmm2
0000000142cc7df1  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cc7df5  0f28c1               movaps   xmm0, xmm1
0000000142cc7df8  f30f58d1             addss    xmm2, xmm1
0000000142cc7dfc  440f28942410010000   movaps   xmm10, xmmword ptr [rsp + 0x110]
0000000142cc7e05  440f599424e0000000   mulps    xmm10, xmmword ptr [rsp + 0xe0]
0000000142cc7e0e  0f5cdc               subps    xmm3, xmm4
0000000142cc7e11  0f28642450           movaps   xmm4, xmmword ptr [rsp + 0x50]
0000000142cc7e16  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc7e1a  f30f58d0             addss    xmm2, xmm0
0000000142cc7e1e  0f28842430010000     movaps   xmm0, xmmword ptr [rsp + 0x130]
0000000142cc7e26  0f59842400010000     mulps    xmm0, xmmword ptr [rsp + 0x100]
0000000142cc7e2e  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142cc7e32  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cc7e36  0f291424             movaps   xmmword ptr [rsp], xmm2
0000000142cc7e3a  440f5cd0             subps    xmm10, xmm0
0000000142cc7e3e  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000142cc7e43  0f5cd6               subps    xmm2, xmm6
0000000142cc7e46  0f28742460           movaps   xmm6, xmmword ptr [rsp + 0x60]
0000000142cc7e4b  450fc6d2c9           shufps   xmm10, xmm10, 0xc9
0000000142cc7e50  410f59da             mulps    xmm3, xmm10
0000000142cc7e54  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000142cc7e58  410f59d2             mulps    xmm2, xmm10
0000000142cc7e5c  440f299424a0020000   movaps   xmmword ptr [rsp + 0x2a0], xmm10
0000000142cc7e65  0f28ca               movaps   xmm1, xmm2
0000000142cc7e68  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cc7e6c  f30f58d1             addss    xmm2, xmm1
0000000142cc7e70  0f28c1               movaps   xmm0, xmm1
0000000142cc7e73  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc7e77  f30f58d0             addss    xmm2, xmm0
0000000142cc7e7b  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cc7e7f  0f29542440           movaps   xmmword ptr [rsp + 0x40], xmm2
0000000142cc7e84  0f28942490000000     movaps   xmm2, xmmword ptr [rsp + 0x90]
0000000142cc7e8c  410f5cd0             subps    xmm2, xmm8
0000000142cc7e90  440f28442470         movaps   xmm8, xmmword ptr [rsp + 0x70]
0000000142cc7e96  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000142cc7e9a  410f59d2             mulps    xmm2, xmm10
0000000142cc7e9e  0f28ca               movaps   xmm1, xmm2
0000000142cc7ea1  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cc7ea5  f30f58d1             addss    xmm2, xmm1
0000000142cc7ea9  0f28c1               movaps   xmm0, xmm1
0000000142cc7eac  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc7eb0  0f28cb               movaps   xmm1, xmm3
0000000142cc7eb3  0fc6cb99             shufps   xmm1, xmm3, 0x99
0000000142cc7eb7  f30f58d9             addss    xmm3, xmm1
0000000142cc7ebb  f30f58d0             addss    xmm2, xmm0
0000000142cc7ebf  0f28c1               movaps   xmm0, xmm1
0000000142cc7ec2  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc7ec6  f30f58d8             addss    xmm3, xmm0
0000000142cc7eca  0f28c6               movaps   xmm0, xmm6
0000000142cc7ecd  0f58c4               addps    xmm0, xmm4
0000000142cc7ed0  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cc7ed4  0f29942490000000     movaps   xmmword ptr [rsp + 0x90], xmm2
0000000142cc7edc  0fc6db00             shufps   xmm3, xmm3, 0
0000000142cc7ee0  0f29442450           movaps   xmmword ptr [rsp + 0x50], xmm0
0000000142cc7ee5  410f58c3             addps    xmm0, xmm11
0000000142cc7ee9  0f299c24a0000000     movaps   xmmword ptr [rsp + 0xa0], xmm3
0000000142cc7ef1  0f28d0               movaps   xmm2, xmm0
0000000142cc7ef4  0f29842430020000     movaps   xmmword ptr [rsp + 0x230], xmm0
0000000142cc7efc  410f59d1             mulps    xmm2, xmm9
0000000142cc7f00  0f28ca               movaps   xmm1, xmm2
0000000142cc7f03  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cc7f07  f30f58d1             addss    xmm2, xmm1
0000000142cc7f0b  0f28c1               movaps   xmm0, xmm1
0000000142cc7f0e  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc7f12  f30f58d0             addss    xmm2, xmm0
0000000142cc7f16  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cc7f1a  0f29542460           movaps   xmmword ptr [rsp + 0x60], xmm2
0000000142cc7f1f  0f28d6               movaps   xmm2, xmm6
0000000142cc7f22  410f58d0             addps    xmm2, xmm8
0000000142cc7f26  0f28c2               movaps   xmm0, xmm2
0000000142cc7f29  410f58c3             addps    xmm0, xmm11
0000000142cc7f2d  0f28d8               movaps   xmm3, xmm0
0000000142cc7f30  0f29842450020000     movaps   xmmword ptr [rsp + 0x250], xmm0
0000000142cc7f38  0f59df               mulps    xmm3, xmm7
0000000142cc7f3b  0f28cb               movaps   xmm1, xmm3
0000000142cc7f3e  0fc6cb99             shufps   xmm1, xmm3, 0x99
0000000142cc7f42  f30f58d9             addss    xmm3, xmm1
0000000142cc7f46  0f28c1               movaps   xmm0, xmm1
0000000142cc7f49  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc7f4d  f30f58d8             addss    xmm3, xmm0
0000000142cc7f51  410f28c3             movaps   xmm0, xmm11
0000000142cc7f55  0fc6db00             shufps   xmm3, xmm3, 0
0000000142cc7f59  0f299c2440020000     movaps   xmmword ptr [rsp + 0x240], xmm3
0000000142cc7f61  0f28bc2420010000     movaps   xmm7, xmmword ptr [rsp + 0x120]
0000000142cc7f69  410f58c0             addps    xmm0, xmm8
0000000142cc7f6d  440f288c24c0000000   movaps   xmm9, xmmword ptr [rsp + 0xc0]
0000000142cc7f76  0f28d8               movaps   xmm3, xmm0
0000000142cc7f79  0f29442470           movaps   xmmword ptr [rsp + 0x70], xmm0
0000000142cc7f7e  0f58dc               addps    xmm3, xmm4
0000000142cc7f81  0f59dd               mulps    xmm3, xmm5
0000000142cc7f84  0f28cb               movaps   xmm1, xmm3
0000000142cc7f87  0fc6cb99             shufps   xmm1, xmm3, 0x99
0000000142cc7f8b  f30f58d9             addss    xmm3, xmm1
0000000142cc7f8f  0f28c1               movaps   xmm0, xmm1
0000000142cc7f92  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc7f96  f30f58d8             addss    xmm3, xmm0
0000000142cc7f9a  0fc6db00             shufps   xmm3, xmm3, 0
0000000142cc7f9e  0f299c2460020000     movaps   xmmword ptr [rsp + 0x260], xmm3
0000000142cc7fa6  0f28dc               movaps   xmm3, xmm4
0000000142cc7fa9  410f58d8             addps    xmm3, xmm8
0000000142cc7fad  0f28eb               movaps   xmm5, xmm3
0000000142cc7fb0  0f58ee               addps    xmm5, xmm6
0000000142cc7fb3  410f59ea             mulps    xmm5, xmm10
0000000142cc7fb7  440f281541ca2b00     movaps   xmm10, xmmword ptr [rip + 0x2bca41]
0000000142cc7fbf  0f28cd               movaps   xmm1, xmm5
0000000142cc7fc2  0fc6cd99             shufps   xmm1, xmm5, 0x99
0000000142cc7fc6  f30f58e9             addss    xmm5, xmm1
0000000142cc7fca  0f28c1               movaps   xmm0, xmm1
0000000142cc7fcd  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc7fd1  f30f58e8             addss    xmm5, xmm0
0000000142cc7fd5  0f288424d0000000     movaps   xmm0, xmmword ptr [rsp + 0xd0]
0000000142cc7fdd  410fc2c202           cmpleps  xmm0, xmm10
0000000142cc7fe2  0f50c0               movmskps eax, xmm0
0000000142cc7fe5  0fc6ed00             shufps   xmm5, xmm5, 0
0000000142cc7fe9  0f29ac2490020000     movaps   xmmword ptr [rsp + 0x290], xmm5
0000000142cc7ff1  83f80f               cmp      eax, 0xf
0000000142cc7ff4  7543                 jne      0x142cc8039
0000000142cc7ff6  0f28c7               movaps   xmm0, xmm7
0000000142cc7ff9  410fc2c202           cmpleps  xmm0, xmm10
0000000142cc7ffe  0f50c0               movmskps eax, xmm0
0000000142cc8001  83f80f               cmp      eax, 0xf
0000000142cc8004  7533                 jne      0x142cc8039
0000000142cc8006  410f28c1             movaps   xmm0, xmm9
0000000142cc800a  410fc2c202           cmpleps  xmm0, xmm10
0000000142cc800f  0f50c0               movmskps eax, xmm0
0000000142cc8012  83f80f               cmp      eax, 0xf
0000000142cc8015  7522                 jne      0x142cc8039
0000000142cc8017  0f2805022d3a00       movaps   xmm0, xmmword ptr [rip + 0x3a2d02]
0000000142cc801e  450f57e0             xorps    xmm12, xmm8
0000000142cc8022  0f114230             movups   xmmword ptr [rdx + 0x30], xmm0
0000000142cc8026  c7824001000001000000 mov      dword ptr [rdx + 0x140], 1
0000000142cc8030  440f1121             movups   xmmword ptr [rcx], xmm12
0000000142cc8034  e9f00c0000           jmp      0x142cc8d29
0000000142cc8039  0f28ac24f0010000     movaps   xmm5, xmmword ptr [rsp + 0x1f0]
0000000142cc8041  0f28c5               movaps   xmm0, xmm5
0000000142cc8044  410fc2c202           cmpleps  xmm0, xmm10
0000000142cc8049  0f50c0               movmskps eax, xmm0
0000000142cc804c  83f80f               cmp      eax, 0xf
0000000142cc804f  757c                 jne      0x142cc80cd
0000000142cc8051  0f28842460010000     movaps   xmm0, xmmword ptr [rsp + 0x160]
0000000142cc8059  410fc2c202           cmpleps  xmm0, xmm10
0000000142cc805e  0f50c0               movmskps eax, xmm0
0000000142cc8061  83f80f               cmp      eax, 0xf
0000000142cc8064  7567                 jne      0x142cc80cd
0000000142cc8066  0f28842480010000     movaps   xmm0, xmmword ptr [rsp + 0x180]
0000000142cc806e  410fc2c202           cmpleps  xmm0, xmm10
0000000142cc8073  0f50c0               movmskps eax, xmm0
0000000142cc8076  83f80f               cmp      eax, 0xf
0000000142cc8079  7552                 jne      0x142cc80cd
0000000142cc807b  0f28059e2c3a00       movaps   xmm0, xmmword ptr [rip + 0x3a2c9e]
0000000142cc8082  440f57e4             xorps    xmm12, xmm4
0000000142cc8086  0f118280000000       movups   xmmword ptr [rdx + 0x80], xmm0
0000000142cc808d  0f104250             movups   xmm0, xmmword ptr [rdx + 0x50]
0000000142cc8091  c7824001000001000000 mov      dword ptr [rdx + 0x140], 1
0000000142cc809b  0f104a60             movups   xmm1, xmmword ptr [rdx + 0x60]
0000000142cc809f  0f1102               movups   xmmword ptr [rdx], xmm0
0000000142cc80a2  0f104270             movups   xmm0, xmmword ptr [rdx + 0x70]
0000000142cc80a6  0f114a10             movups   xmmword ptr [rdx + 0x10], xmm1
0000000142cc80aa  0f108a80000000       movups   xmm1, xmmword ptr [rdx + 0x80]
0000000142cc80b1  0f114220             movups   xmmword ptr [rdx + 0x20], xmm0
0000000142cc80b5  0f108290000000       movups   xmm0, xmmword ptr [rdx + 0x90]
0000000142cc80bc  0f114a30             movups   xmmword ptr [rdx + 0x30], xmm1
0000000142cc80c0  0f114240             movups   xmmword ptr [rdx + 0x40], xmm0
0000000142cc80c4  440f1121             movups   xmmword ptr [rcx], xmm12
0000000142cc80c8  e95c0c0000           jmp      0x142cc8d29
0000000142cc80cd  440f28842400020000   movaps   xmm8, xmmword ptr [rsp + 0x200]
0000000142cc80d6  410f28c0             movaps   xmm0, xmm8
0000000142cc80da  410fc2c202           cmpleps  xmm0, xmm10
0000000142cc80df  0f50c0               movmskps eax, xmm0
0000000142cc80e2  83f80f               cmp      eax, 0xf
0000000142cc80e5  0f8585000000         jne      0x142cc8170
0000000142cc80eb  0f28842450010000     movaps   xmm0, xmmword ptr [rsp + 0x150]
0000000142cc80f3  410fc2c202           cmpleps  xmm0, xmm10
0000000142cc80f8  0f50c0               movmskps eax, xmm0
0000000142cc80fb  83f80f               cmp      eax, 0xf
0000000142cc80fe  7570                 jne      0x142cc8170
0000000142cc8100  0f288424a0010000     movaps   xmm0, xmmword ptr [rsp + 0x1a0]
0000000142cc8108  410fc2c202           cmpleps  xmm0, xmm10
0000000142cc810d  0f50c0               movmskps eax, xmm0
0000000142cc8110  83f80f               cmp      eax, 0xf
0000000142cc8113  755b                 jne      0x142cc8170
0000000142cc8115  0f2805042c3a00       movaps   xmm0, xmmword ptr [rip + 0x3a2c04]
0000000142cc811c  440f57e6             xorps    xmm12, xmm6
0000000142cc8120  0f1182d0000000       movups   xmmword ptr [rdx + 0xd0], xmm0
0000000142cc8127  0f1082a0000000       movups   xmm0, xmmword ptr [rdx + 0xa0]
0000000142cc812e  c7824001000001000000 mov      dword ptr [rdx + 0x140], 1
0000000142cc8138  0f108ab0000000       movups   xmm1, xmmword ptr [rdx + 0xb0]
0000000142cc813f  0f1102               movups   xmmword ptr [rdx], xmm0
0000000142cc8142  0f1082c0000000       movups   xmm0, xmmword ptr [rdx + 0xc0]
0000000142cc8149  0f114a10             movups   xmmword ptr [rdx + 0x10], xmm1
0000000142cc814d  0f108ad0000000       movups   xmm1, xmmword ptr [rdx + 0xd0]
0000000142cc8154  0f114220             movups   xmmword ptr [rdx + 0x20], xmm0
0000000142cc8158  0f1082e0000000       movups   xmm0, xmmword ptr [rdx + 0xe0]
0000000142cc815f  0f114a30             movups   xmmword ptr [rdx + 0x30], xmm1
0000000142cc8163  0f114240             movups   xmmword ptr [rdx + 0x40], xmm0
0000000142cc8167  440f1121             movups   xmmword ptr [rcx], xmm12
0000000142cc816b  e9b90b0000           jmp      0x142cc8d29
0000000142cc8170  0f288c2440010000     movaps   xmm1, xmmword ptr [rsp + 0x140]
0000000142cc8178  0f28c1               movaps   xmm0, xmm1
0000000142cc817b  410fc2c202           cmpleps  xmm0, xmm10
0000000142cc8180  0f50c0               movmskps eax, xmm0
0000000142cc8183  83f80f               cmp      eax, 0xf
0000000142cc8186  0f8585000000         jne      0x142cc8211
0000000142cc818c  0f28842470010000     movaps   xmm0, xmmword ptr [rsp + 0x170]
0000000142cc8194  410fc2c202           cmpleps  xmm0, xmm10
0000000142cc8199  0f50c0               movmskps eax, xmm0
0000000142cc819c  83f80f               cmp      eax, 0xf
0000000142cc819f  7570                 jne      0x142cc8211
0000000142cc81a1  0f28842490010000     movaps   xmm0, xmmword ptr [rsp + 0x190]
0000000142cc81a9  410fc2c202           cmpleps  xmm0, xmm10
0000000142cc81ae  0f50c0               movmskps eax, xmm0
0000000142cc81b1  83f80f               cmp      eax, 0xf
0000000142cc81b4  755b                 jne      0x142cc8211
0000000142cc81b6  0f2805632b3a00       movaps   xmm0, xmmword ptr [rip + 0x3a2b63]
0000000142cc81bd  450f57e3             xorps    xmm12, xmm11
0000000142cc81c1  0f118220010000       movups   xmmword ptr [rdx + 0x120], xmm0
0000000142cc81c8  0f1082f0000000       movups   xmm0, xmmword ptr [rdx + 0xf0]
0000000142cc81cf  c7824001000001000000 mov      dword ptr [rdx + 0x140], 1
0000000142cc81d9  0f108a00010000       movups   xmm1, xmmword ptr [rdx + 0x100]
0000000142cc81e0  0f1102               movups   xmmword ptr [rdx], xmm0
0000000142cc81e3  0f108210010000       movups   xmm0, xmmword ptr [rdx + 0x110]
0000000142cc81ea  0f114a10             movups   xmmword ptr [rdx + 0x10], xmm1
0000000142cc81ee  0f108a20010000       movups   xmm1, xmmword ptr [rdx + 0x120]
0000000142cc81f5  0f114220             movups   xmmword ptr [rdx + 0x20], xmm0
0000000142cc81f9  0f108230010000       movups   xmm0, xmmword ptr [rdx + 0x130]
0000000142cc8200  0f114a30             movups   xmmword ptr [rdx + 0x30], xmm1
0000000142cc8204  0f114240             movups   xmmword ptr [rdx + 0x40], xmm0
0000000142cc8208  440f1121             movups   xmmword ptr [rcx], xmm12
0000000142cc820c  e9180b0000           jmp      0x142cc8d29
0000000142cc8211  410f28c2             movaps   xmm0, xmm10
0000000142cc8215  0fc2c501             cmpltps  xmm0, xmm5
0000000142cc8219  0f50c0               movmskps eax, xmm0
0000000142cc821c  83f80f               cmp      eax, 0xf
0000000142cc821f  0f85c3000000         jne      0x142cc82e8
0000000142cc8225  410f28c2             movaps   xmm0, xmm10
0000000142cc8229  0fc28424d000000001   cmpltps  xmm0, xmmword ptr [rsp + 0xd0]
0000000142cc8232  0f50c0               movmskps eax, xmm0
0000000142cc8235  83f80f               cmp      eax, 0xf
0000000142cc8238  0f85aa000000         jne      0x142cc82e8
0000000142cc823e  0f288424a0000000     movaps   xmm0, xmmword ptr [rsp + 0xa0]
0000000142cc8246  410fc2c202           cmpleps  xmm0, xmm10
0000000142cc824b  0f50c0               movmskps eax, xmm0
0000000142cc824e  83f80f               cmp      eax, 0xf
0000000142cc8251  0f8591000000         jne      0x142cc82e8
0000000142cc8257  0f288424e0010000     movaps   xmm0, xmmword ptr [rsp + 0x1e0]
0000000142cc825f  410fc2c202           cmpleps  xmm0, xmm10
0000000142cc8264  0f50c0               movmskps eax, xmm0
0000000142cc8267  83f80f               cmp      eax, 0xf
0000000142cc826a  757c                 jne      0x142cc82e8
0000000142cc826c  0f280dad2a3a00       movaps   xmm1, xmmword ptr [rip + 0x3a2aad]
0000000142cc8273  0f288424d0000000     movaps   xmm0, xmmword ptr [rsp + 0xd0]
0000000142cc827b  0f58c5               addps    xmm0, xmm5
0000000142cc827e  c7824001000002000000 mov      dword ptr [rdx + 0x140], 2
0000000142cc8288  0f5ec8               divps    xmm1, xmm0
0000000142cc828b  0f28c1               movaps   xmm0, xmm1
0000000142cc828e  0f598c24d0000000     mulps    xmm1, xmmword ptr [rsp + 0xd0]
0000000142cc8296  0f59c5               mulps    xmm0, xmm5
0000000142cc8299  0f118a80000000       movups   xmmword ptr [rdx + 0x80], xmm1
0000000142cc82a0  0f114230             movups   xmmword ptr [rdx + 0x30], xmm0
0000000142cc82a4  0f28c3               movaps   xmm0, xmm3
0000000142cc82a7  0fc6c3c9             shufps   xmm0, xmm3, 0xc9
0000000142cc82ab  0f599c2430010000     mulps    xmm3, xmmword ptr [rsp + 0x130]
0000000142cc82b3  0f598424e0000000     mulps    xmm0, xmmword ptr [rsp + 0xe0]
0000000142cc82bb  0f5cd8               subps    xmm3, xmm0
0000000142cc82be  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142cc82c2  0f28c3               movaps   xmm0, xmm3
0000000142cc82c5  0fc6c3c9             shufps   xmm0, xmm3, 0xc9
0000000142cc82c9  0f599c2430010000     mulps    xmm3, xmmword ptr [rsp + 0x130]
0000000142cc82d1  0f598424e0000000     mulps    xmm0, xmmword ptr [rsp + 0xe0]
0000000142cc82d9  0f5cd8               subps    xmm3, xmm0
0000000142cc82dc  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142cc82e0  0f1119               movups   xmmword ptr [rcx], xmm3
0000000142cc82e3  e9410a0000           jmp      0x142cc8d29
0000000142cc82e8  410f28c2             movaps   xmm0, xmm10
0000000142cc82ec  410fc2c001           cmpltps  xmm0, xmm8
0000000142cc82f1  0f50c0               movmskps eax, xmm0
0000000142cc82f4  83f80f               cmp      eax, 0xf
0000000142cc82f7  0f85f7000000         jne      0x142cc83f4
0000000142cc82fd  410f28c2             movaps   xmm0, xmm10
0000000142cc8301  0fc2c701             cmpltps  xmm0, xmm7
0000000142cc8305  0f50c0               movmskps eax, xmm0
0000000142cc8308  83f80f               cmp      eax, 0xf
0000000142cc830b  0f85e3000000         jne      0x142cc83f4
0000000142cc8311  0f28842490000000     movaps   xmm0, xmmword ptr [rsp + 0x90]
0000000142cc8319  410fc2c202           cmpleps  xmm0, xmm10
0000000142cc831e  0f50c0               movmskps eax, xmm0
0000000142cc8321  83f80f               cmp      eax, 0xf
0000000142cc8324  0f85ca000000         jne      0x142cc83f4
0000000142cc832a  0f288424d0010000     movaps   xmm0, xmmword ptr [rsp + 0x1d0]
0000000142cc8332  410fc2c202           cmpleps  xmm0, xmm10
0000000142cc8337  0f50c0               movmskps eax, xmm0
0000000142cc833a  83f80f               cmp      eax, 0xf
0000000142cc833d  0f85b1000000         jne      0x142cc83f4
0000000142cc8343  0f280dd6293a00       movaps   xmm1, xmmword ptr [rip + 0x3a29d6]
0000000142cc834a  0f28c7               movaps   xmm0, xmm7
0000000142cc834d  410f58c0             addps    xmm0, xmm8
0000000142cc8351  c7824001000002000000 mov      dword ptr [rdx + 0x140], 2
0000000142cc835b  0f5ec8               divps    xmm1, xmm0
0000000142cc835e  0f28c1               movaps   xmm0, xmm1
0000000142cc8361  0f59cf               mulps    xmm1, xmm7
0000000142cc8364  410f59c0             mulps    xmm0, xmm8
0000000142cc8368  0f118ad0000000       movups   xmmword ptr [rdx + 0xd0], xmm1
0000000142cc836f  0f108ab0000000       movups   xmm1, xmmword ptr [rdx + 0xb0]
0000000142cc8376  0f114230             movups   xmmword ptr [rdx + 0x30], xmm0
0000000142cc837a  0f1082a0000000       movups   xmm0, xmmword ptr [rdx + 0xa0]
0000000142cc8381  0f114250             movups   xmmword ptr [rdx + 0x50], xmm0
0000000142cc8385  0f1082c0000000       movups   xmm0, xmmword ptr [rdx + 0xc0]
0000000142cc838c  0f114a60             movups   xmmword ptr [rdx + 0x60], xmm1
0000000142cc8390  0f108ad0000000       movups   xmm1, xmmword ptr [rdx + 0xd0]
0000000142cc8397  0f114270             movups   xmmword ptr [rdx + 0x70], xmm0
0000000142cc839b  0f1082e0000000       movups   xmm0, xmmword ptr [rdx + 0xe0]
0000000142cc83a2  0f118a80000000       movups   xmmword ptr [rdx + 0x80], xmm1
0000000142cc83a9  0f28ca               movaps   xmm1, xmm2
0000000142cc83ac  0fc6cac9             shufps   xmm1, xmm2, 0xc9
0000000142cc83b0  0f59942410010000     mulps    xmm2, xmmword ptr [rsp + 0x110]
0000000142cc83b8  0f598c2400010000     mulps    xmm1, xmmword ptr [rsp + 0x100]
0000000142cc83c0  0f118290000000       movups   xmmword ptr [rdx + 0x90], xmm0
0000000142cc83c7  0f5cd1               subps    xmm2, xmm1
0000000142cc83ca  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000142cc83ce  0f28c2               movaps   xmm0, xmm2
0000000142cc83d1  0fc6c2c9             shufps   xmm0, xmm2, 0xc9
0000000142cc83d5  0f59942410010000     mulps    xmm2, xmmword ptr [rsp + 0x110]
0000000142cc83dd  0f59842400010000     mulps    xmm0, xmmword ptr [rsp + 0x100]
0000000142cc83e5  0f5cd0               subps    xmm2, xmm0
0000000142cc83e8  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000142cc83ec  0f1111               movups   xmmword ptr [rcx], xmm2
0000000142cc83ef  e935090000           jmp      0x142cc8d29
0000000142cc83f4  0f283c24             movaps   xmm7, xmmword ptr [rsp]
0000000142cc83f8  410f28c2             movaps   xmm0, xmm10
0000000142cc83fc  0fc2c101             cmpltps  xmm0, xmm1
0000000142cc8400  0f50c0               movmskps eax, xmm0
0000000142cc8403  83f80f               cmp      eax, 0xf
0000000142cc8406  0f85f8000000         jne      0x142cc8504
0000000142cc840c  410f28c2             movaps   xmm0, xmm10
0000000142cc8410  410fc2c101           cmpltps  xmm0, xmm9
0000000142cc8415  0f50c0               movmskps eax, xmm0
0000000142cc8418  83f80f               cmp      eax, 0xf
0000000142cc841b  0f85e3000000         jne      0x142cc8504
0000000142cc8421  0f28442430           movaps   xmm0, xmmword ptr [rsp + 0x30]
0000000142cc8426  410fc2c202           cmpleps  xmm0, xmm10
0000000142cc842b  0f50c0               movmskps eax, xmm0
0000000142cc842e  83f80f               cmp      eax, 0xf
0000000142cc8431  0f85cd000000         jne      0x142cc8504
0000000142cc8437  0f28c7               movaps   xmm0, xmm7
0000000142cc843a  410fc2c202           cmpleps  xmm0, xmm10
0000000142cc843f  0f50c0               movmskps eax, xmm0
0000000142cc8442  83f80f               cmp      eax, 0xf
0000000142cc8445  0f85b9000000         jne      0x142cc8504
0000000142cc844b  0f285c2470           movaps   xmm3, xmmword ptr [rsp + 0x70]
0000000142cc8450  410f28c1             movaps   xmm0, xmm9
0000000142cc8454  0f58c1               addps    xmm0, xmm1
0000000142cc8457  410f28d7             movaps   xmm2, xmm15
0000000142cc845b  0f280dbe283a00       movaps   xmm1, xmmword ptr [rip + 0x3a28be]
0000000142cc8462  0f59d3               mulps    xmm2, xmm3
0000000142cc8465  c7824001000002000000 mov      dword ptr [rdx + 0x140], 2
0000000142cc846f  0f5ec8               divps    xmm1, xmm0
0000000142cc8472  0f28c1               movaps   xmm0, xmm1
0000000142cc8475  410f59c9             mulps    xmm1, xmm9
0000000142cc8479  0f59842440010000     mulps    xmm0, xmmword ptr [rsp + 0x140]
0000000142cc8481  0f118a20010000       movups   xmmword ptr [rdx + 0x120], xmm1
0000000142cc8488  0f108a00010000       movups   xmm1, xmmword ptr [rdx + 0x100]
0000000142cc848f  0f114230             movups   xmmword ptr [rdx + 0x30], xmm0
0000000142cc8493  0f1082f0000000       movups   xmm0, xmmword ptr [rdx + 0xf0]
0000000142cc849a  0f114250             movups   xmmword ptr [rdx + 0x50], xmm0
0000000142cc849e  0f108210010000       movups   xmm0, xmmword ptr [rdx + 0x110]
0000000142cc84a5  0f114a60             movups   xmmword ptr [rdx + 0x60], xmm1
0000000142cc84a9  0f108a20010000       movups   xmm1, xmmword ptr [rdx + 0x120]
0000000142cc84b0  0f114270             movups   xmmword ptr [rdx + 0x70], xmm0
0000000142cc84b4  0f108230010000       movups   xmm0, xmmword ptr [rdx + 0x130]
0000000142cc84bb  0f118a80000000       movups   xmmword ptr [rdx + 0x80], xmm1
0000000142cc84c2  0f118290000000       movups   xmmword ptr [rdx + 0x90], xmm0
0000000142cc84c9  0f28cb               movaps   xmm1, xmm3
0000000142cc84cc  0fc6cbc9             shufps   xmm1, xmm3, 0xc9
0000000142cc84d0  0f598c24f0000000     mulps    xmm1, xmmword ptr [rsp + 0xf0]
0000000142cc84d8  0f5cd1               subps    xmm2, xmm1
0000000142cc84db  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000142cc84df  440f59fa             mulps    xmm15, xmm2
0000000142cc84e3  0f28c2               movaps   xmm0, xmm2
0000000142cc84e6  0fc6c2c9             shufps   xmm0, xmm2, 0xc9
0000000142cc84ea  0f598424f0000000     mulps    xmm0, xmmword ptr [rsp + 0xf0]
0000000142cc84f2  440f5cf8             subps    xmm15, xmm0
0000000142cc84f6  450fc6ffc9           shufps   xmm15, xmm15, 0xc9
0000000142cc84fb  440f1139             movups   xmmword ptr [rcx], xmm15
0000000142cc84ff  e925080000           jmp      0x142cc8d29
0000000142cc8504  0f28ac2450010000     movaps   xmm5, xmmword ptr [rsp + 0x150]
0000000142cc850c  410f28c2             movaps   xmm0, xmm10
0000000142cc8510  0f284c2440           movaps   xmm1, xmmword ptr [rsp + 0x40]
0000000142cc8515  0fc2c501             cmpltps  xmm0, xmm5
0000000142cc8519  0f50c0               movmskps eax, xmm0
0000000142cc851c  83f80f               cmp      eax, 0xf
0000000142cc851f  0f85f7000000         jne      0x142cc861c
0000000142cc8525  0f28942460010000     movaps   xmm2, xmmword ptr [rsp + 0x160]
0000000142cc852d  410f28c2             movaps   xmm0, xmm10
0000000142cc8531  0fc2c201             cmpltps  xmm0, xmm2
0000000142cc8535  0f50c0               movmskps eax, xmm0
0000000142cc8538  83f80f               cmp      eax, 0xf
0000000142cc853b  0f85db000000         jne      0x142cc861c
0000000142cc8541  0f28c1               movaps   xmm0, xmm1
0000000142cc8544  410fc2c202           cmpleps  xmm0, xmm10
0000000142cc8549  0f50c0               movmskps eax, xmm0
0000000142cc854c  83f80f               cmp      eax, 0xf
0000000142cc854f  0f85c7000000         jne      0x142cc861c
0000000142cc8555  0f288424b0010000     movaps   xmm0, xmmword ptr [rsp + 0x1b0]
0000000142cc855d  410fc2c202           cmpleps  xmm0, xmm10
0000000142cc8562  0f50c0               movmskps eax, xmm0
0000000142cc8565  83f80f               cmp      eax, 0xf
0000000142cc8568  0f85ae000000         jne      0x142cc861c
0000000142cc856e  0f280dab273a00       movaps   xmm1, xmmword ptr [rip + 0x3a27ab]
0000000142cc8575  0f28c2               movaps   xmm0, xmm2
0000000142cc8578  0f285c2450           movaps   xmm3, xmmword ptr [rsp + 0x50]
0000000142cc857d  0f58c5               addps    xmm0, xmm5
0000000142cc8580  c7824001000002000000 mov      dword ptr [rdx + 0x140], 2
0000000142cc858a  0f5ec8               divps    xmm1, xmm0
0000000142cc858d  0f28c1               movaps   xmm0, xmm1
0000000142cc8590  0f59ca               mulps    xmm1, xmm2
0000000142cc8593  0f59c5               mulps    xmm0, xmm5
0000000142cc8596  410f28d5             movaps   xmm2, xmm13
0000000142cc859a  0f59d3               mulps    xmm2, xmm3
0000000142cc859d  0f118ad0000000       movups   xmmword ptr [rdx + 0xd0], xmm1
0000000142cc85a4  0f108ab0000000       movups   xmm1, xmmword ptr [rdx + 0xb0]
0000000142cc85ab  0f118280000000       movups   xmmword ptr [rdx + 0x80], xmm0
0000000142cc85b2  0f1082a0000000       movups   xmm0, xmmword ptr [rdx + 0xa0]
0000000142cc85b9  0f1102               movups   xmmword ptr [rdx], xmm0
0000000142cc85bc  0f1082c0000000       movups   xmm0, xmmword ptr [rdx + 0xc0]
0000000142cc85c3  0f114a10             movups   xmmword ptr [rdx + 0x10], xmm1
0000000142cc85c7  0f108ad0000000       movups   xmm1, xmmword ptr [rdx + 0xd0]
0000000142cc85ce  0f114220             movups   xmmword ptr [rdx + 0x20], xmm0
0000000142cc85d2  0f1082e0000000       movups   xmm0, xmmword ptr [rdx + 0xe0]
0000000142cc85d9  0f114a30             movups   xmmword ptr [rdx + 0x30], xmm1
0000000142cc85dd  0f114240             movups   xmmword ptr [rdx + 0x40], xmm0
0000000142cc85e1  0f28cb               movaps   xmm1, xmm3
0000000142cc85e4  0fc6cbc9             shufps   xmm1, xmm3, 0xc9
0000000142cc85e8  0f598c24c0010000     mulps    xmm1, xmmword ptr [rsp + 0x1c0]
0000000142cc85f0  0f5cd1               subps    xmm2, xmm1
0000000142cc85f3  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000142cc85f7  440f59ea             mulps    xmm13, xmm2
0000000142cc85fb  0f28c2               movaps   xmm0, xmm2
0000000142cc85fe  0fc6c2c9             shufps   xmm0, xmm2, 0xc9
0000000142cc8602  0f598424c0010000     mulps    xmm0, xmmword ptr [rsp + 0x1c0]
0000000142cc860a  440f5ce8             subps    xmm13, xmm0
0000000142cc860e  450fc6edc9           shufps   xmm13, xmm13, 0xc9
0000000142cc8613  440f1129             movups   xmmword ptr [rcx], xmm13
0000000142cc8617  e90d070000           jmp      0x142cc8d29
0000000142cc861c  0f28ac2470010000     movaps   xmm5, xmmword ptr [rsp + 0x170]
0000000142cc8624  410f28c2             movaps   xmm0, xmm10
0000000142cc8628  440f28442410         movaps   xmm8, xmmword ptr [rsp + 0x10]
0000000142cc862e  440f288c24b0000000   movaps   xmm9, xmmword ptr [rsp + 0xb0]
0000000142cc8637  0fc2c501             cmpltps  xmm0, xmm5
0000000142cc863b  0f50c0               movmskps eax, xmm0
0000000142cc863e  83f80f               cmp      eax, 0xf
0000000142cc8641  0f8500010000         jne      0x142cc8747
0000000142cc8647  0f28942480010000     movaps   xmm2, xmmword ptr [rsp + 0x180]
0000000142cc864f  410f28c2             movaps   xmm0, xmm10
0000000142cc8653  0fc2c201             cmpltps  xmm0, xmm2
0000000142cc8657  0f50c0               movmskps eax, xmm0
0000000142cc865a  83f80f               cmp      eax, 0xf
0000000142cc865d  0f85e4000000         jne      0x142cc8747
0000000142cc8663  410f28c0             movaps   xmm0, xmm8
0000000142cc8667  410fc2c202           cmpleps  xmm0, xmm10
0000000142cc866c  0f50c0               movmskps eax, xmm0
0000000142cc866f  83f80f               cmp      eax, 0xf
0000000142cc8672  0f85cf000000         jne      0x142cc8747
0000000142cc8678  410f28c1             movaps   xmm0, xmm9
0000000142cc867c  410fc2c202           cmpleps  xmm0, xmm10
0000000142cc8681  0f50c0               movmskps eax, xmm0
0000000142cc8684  83f80f               cmp      eax, 0xf
0000000142cc8687  0f85ba000000         jne      0x142cc8747
0000000142cc868d  0f280d8c263a00       movaps   xmm1, xmmword ptr [rip + 0x3a268c]
0000000142cc8694  440f58dc             addps    xmm11, xmm4
0000000142cc8698  0f28c2               movaps   xmm0, xmm2
0000000142cc869b  c7824001000002000000 mov      dword ptr [rdx + 0x140], 2
0000000142cc86a5  0f58c5               addps    xmm0, xmm5
0000000142cc86a8  0f5ec8               divps    xmm1, xmm0
0000000142cc86ab  0f28c1               movaps   xmm0, xmm1
0000000142cc86ae  0f59ca               mulps    xmm1, xmm2
0000000142cc86b1  0f59c5               mulps    xmm0, xmm5
0000000142cc86b4  0f118a20010000       movups   xmmword ptr [rdx + 0x120], xmm1
0000000142cc86bb  0f108a00010000       movups   xmm1, xmmword ptr [rdx + 0x100]
0000000142cc86c2  0f118280000000       movups   xmmword ptr [rdx + 0x80], xmm0
0000000142cc86c9  0f1082f0000000       movups   xmm0, xmmword ptr [rdx + 0xf0]
0000000142cc86d0  0f1102               movups   xmmword ptr [rdx], xmm0
0000000142cc86d3  0f108210010000       movups   xmm0, xmmword ptr [rdx + 0x110]
0000000142cc86da  0f114a10             movups   xmmword ptr [rdx + 0x10], xmm1
0000000142cc86de  0f108a20010000       movups   xmm1, xmmword ptr [rdx + 0x120]
0000000142cc86e5  0f114220             movups   xmmword ptr [rdx + 0x20], xmm0
0000000142cc86e9  0f108230010000       movups   xmm0, xmmword ptr [rdx + 0x130]
0000000142cc86f0  0f114a30             movups   xmmword ptr [rdx + 0x30], xmm1
0000000142cc86f4  0f114240             movups   xmmword ptr [rdx + 0x40], xmm0
0000000142cc86f8  410f28c3             movaps   xmm0, xmm11
0000000142cc86fc  410fc6c3c9           shufps   xmm0, xmm11, 0xc9
0000000142cc8701  440f599c2420020000   mulps    xmm11, xmmword ptr [rsp + 0x220]
0000000142cc870a  0f59842410020000     mulps    xmm0, xmmword ptr [rsp + 0x210]
0000000142cc8712  440f5cd8             subps    xmm11, xmm0
0000000142cc8716  450fc6dbc9           shufps   xmm11, xmm11, 0xc9
0000000142cc871b  410f28c3             movaps   xmm0, xmm11
0000000142cc871f  410fc6c3c9           shufps   xmm0, xmm11, 0xc9
0000000142cc8724  440f599c2420020000   mulps    xmm11, xmmword ptr [rsp + 0x220]
0000000142cc872d  0f59842410020000     mulps    xmm0, xmmword ptr [rsp + 0x210]
0000000142cc8735  440f5cd8             subps    xmm11, xmm0
0000000142cc8739  450fc6dbc9           shufps   xmm11, xmm11, 0xc9
0000000142cc873e  440f1119             movups   xmmword ptr [rcx], xmm11
0000000142cc8742  e9e2050000           jmp      0x142cc8d29
0000000142cc8747  440f28bc2490010000   movaps   xmm15, xmmword ptr [rsp + 0x190]
0000000142cc8750  410f28c2             movaps   xmm0, xmm10
0000000142cc8754  0f286c2420           movaps   xmm5, xmmword ptr [rsp + 0x20]
0000000142cc8759  0f28a42480000000     movaps   xmm4, xmmword ptr [rsp + 0x80]
0000000142cc8761  410fc2c701           cmpltps  xmm0, xmm15
0000000142cc8766  0f50c0               movmskps eax, xmm0
0000000142cc8769  83f80f               cmp      eax, 0xf
0000000142cc876c  0f852f010000         jne      0x142cc88a1
0000000142cc8772  0f289424a0010000     movaps   xmm2, xmmword ptr [rsp + 0x1a0]
0000000142cc877a  410f28c2             movaps   xmm0, xmm10
0000000142cc877e  0fc2c201             cmpltps  xmm0, xmm2
0000000142cc8782  0f50c0               movmskps eax, xmm0
0000000142cc8785  83f80f               cmp      eax, 0xf
0000000142cc8788  0f8513010000         jne      0x142cc88a1
0000000142cc878e  0f28c5               movaps   xmm0, xmm5
0000000142cc8791  410fc2c202           cmpleps  xmm0, xmm10
0000000142cc8796  0f50c0               movmskps eax, xmm0
0000000142cc8799  83f80f               cmp      eax, 0xf
0000000142cc879c  0f85ff000000         jne      0x142cc88a1
0000000142cc87a2  0f28c4               movaps   xmm0, xmm4
0000000142cc87a5  410fc2c202           cmpleps  xmm0, xmm10
0000000142cc87aa  0f50c0               movmskps eax, xmm0
0000000142cc87ad  83f80f               cmp      eax, 0xf
0000000142cc87b0  0f85eb000000         jne      0x142cc88a1
0000000142cc87b6  0f280d63253a00       movaps   xmm1, xmmword ptr [rip + 0x3a2563]
0000000142cc87bd  440f58de             addps    xmm11, xmm6
0000000142cc87c1  0f28c2               movaps   xmm0, xmm2
0000000142cc87c4  c7824001000002000000 mov      dword ptr [rdx + 0x140], 2
0000000142cc87ce  410f58c7             addps    xmm0, xmm15
0000000142cc87d2  0f5ec8               divps    xmm1, xmm0
0000000142cc87d5  0f28c1               movaps   xmm0, xmm1
0000000142cc87d8  0f59ca               mulps    xmm1, xmm2
0000000142cc87db  410f59c7             mulps    xmm0, xmm15
0000000142cc87df  410f28d6             movaps   xmm2, xmm14
0000000142cc87e3  410fc6d6c9           shufps   xmm2, xmm14, 0xc9
0000000142cc87e8  0f118a20010000       movups   xmmword ptr [rdx + 0x120], xmm1
0000000142cc87ef  0f1182d0000000       movups   xmmword ptr [rdx + 0xd0], xmm0
0000000142cc87f6  0f1082a0000000       movups   xmm0, xmmword ptr [rdx + 0xa0]
0000000142cc87fd  0f108ab0000000       movups   xmm1, xmmword ptr [rdx + 0xb0]
0000000142cc8804  0f1102               movups   xmmword ptr [rdx], xmm0
0000000142cc8807  0f1082c0000000       movups   xmm0, xmmword ptr [rdx + 0xc0]
0000000142cc880e  0f114a10             movups   xmmword ptr [rdx + 0x10], xmm1
0000000142cc8812  0f108ad0000000       movups   xmm1, xmmword ptr [rdx + 0xd0]
0000000142cc8819  0f114220             movups   xmmword ptr [rdx + 0x20], xmm0
0000000142cc881d  0f1082e0000000       movups   xmm0, xmmword ptr [rdx + 0xe0]
0000000142cc8824  0f114a30             movups   xmmword ptr [rdx + 0x30], xmm1
0000000142cc8828  0f108a00010000       movups   xmm1, xmmword ptr [rdx + 0x100]
0000000142cc882f  0f114240             movups   xmmword ptr [rdx + 0x40], xmm0
0000000142cc8833  0f1082f0000000       movups   xmm0, xmmword ptr [rdx + 0xf0]
0000000142cc883a  0f114250             movups   xmmword ptr [rdx + 0x50], xmm0
0000000142cc883e  0f108210010000       movups   xmm0, xmmword ptr [rdx + 0x110]
0000000142cc8845  0f114a60             movups   xmmword ptr [rdx + 0x60], xmm1
0000000142cc8849  0f108a20010000       movups   xmm1, xmmword ptr [rdx + 0x120]
0000000142cc8850  0f114270             movups   xmmword ptr [rdx + 0x70], xmm0
0000000142cc8854  0f108230010000       movups   xmm0, xmmword ptr [rdx + 0x130]
0000000142cc885b  0f118a80000000       movups   xmmword ptr [rdx + 0x80], xmm1
0000000142cc8862  0f118290000000       movups   xmmword ptr [rdx + 0x90], xmm0
0000000142cc8869  410f28c3             movaps   xmm0, xmm11
0000000142cc886d  0f28ca               movaps   xmm1, xmm2
0000000142cc8870  410f59cb             mulps    xmm1, xmm11
0000000142cc8874  410fc6c3c9           shufps   xmm0, xmm11, 0xc9
0000000142cc8879  410f59c6             mulps    xmm0, xmm14
0000000142cc887d  0f5cc8               subps    xmm1, xmm0
0000000142cc8880  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cc8884  0f28c1               movaps   xmm0, xmm1
0000000142cc8887  0fc6c1c9             shufps   xmm0, xmm1, 0xc9
0000000142cc888b  0f59ca               mulps    xmm1, xmm2
0000000142cc888e  410f59c6             mulps    xmm0, xmm14
0000000142cc8892  0f5cc8               subps    xmm1, xmm0
0000000142cc8895  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cc8899  0f1109               movups   xmmword ptr [rcx], xmm1
0000000142cc889c  e988040000           jmp      0x142cc8d29
0000000142cc88a1  440f287c2460         movaps   xmm15, xmmword ptr [rsp + 0x60]
0000000142cc88a7  410f28c7             movaps   xmm0, xmm15
0000000142cc88ab  410fc2c202           cmpleps  xmm0, xmm10
0000000142cc88b0  0f50c0               movmskps eax, xmm0
0000000142cc88b3  83f80f               cmp      eax, 0xf
0000000142cc88b6  0f852a010000         jne      0x142cc89e6
0000000142cc88bc  410f28c2             movaps   xmm0, xmm10
0000000142cc88c0  0fc2c401             cmpltps  xmm0, xmm4
0000000142cc88c4  0f50c0               movmskps eax, xmm0
0000000142cc88c7  83f80f               cmp      eax, 0xf
0000000142cc88ca  0f8516010000         jne      0x142cc89e6
0000000142cc88d0  0f28b424b0010000     movaps   xmm6, xmmword ptr [rsp + 0x1b0]
0000000142cc88d8  410f28c2             movaps   xmm0, xmm10
0000000142cc88dc  0fc2c601             cmpltps  xmm0, xmm6
0000000142cc88e0  0f50c0               movmskps eax, xmm0
0000000142cc88e3  83f80f               cmp      eax, 0xf
0000000142cc88e6  0f85fa000000         jne      0x142cc89e6
0000000142cc88ec  410f28c2             movaps   xmm0, xmm10
0000000142cc88f0  410fc2c101           cmpltps  xmm0, xmm9
0000000142cc88f5  0f50c0               movmskps eax, xmm0
0000000142cc88f8  83f80f               cmp      eax, 0xf
0000000142cc88fb  0f85e5000000         jne      0x142cc89e6
0000000142cc8901  0f281518243a00       movaps   xmm2, xmmword ptr [rip + 0x3a2418]
0000000142cc8908  0f28c6               movaps   xmm0, xmm6
0000000142cc890b  0f58c4               addps    xmm0, xmm4
0000000142cc890e  450f59ee             mulps    xmm13, xmm14
0000000142cc8912  410f58c1             addps    xmm0, xmm9
0000000142cc8916  0f5ed0               divps    xmm2, xmm0
0000000142cc8919  0f28c2               movaps   xmm0, xmm2
0000000142cc891c  0f28ca               movaps   xmm1, xmm2
0000000142cc891f  0f59c4               mulps    xmm0, xmm4
0000000142cc8922  410f28e6             movaps   xmm4, xmm14
0000000142cc8926  0f59ce               mulps    xmm1, xmm6
0000000142cc8929  410fc6e6c9           shufps   xmm4, xmm14, 0xc9
0000000142cc892e  0f59a424c0010000     mulps    xmm4, xmmword ptr [rsp + 0x1c0]
0000000142cc8936  0f118a20010000       movups   xmmword ptr [rdx + 0x120], xmm1
0000000142cc893d  0f108a00010000       movups   xmm1, xmmword ptr [rdx + 0x100]
0000000142cc8944  0f118280000000       movups   xmmword ptr [rdx + 0x80], xmm0
0000000142cc894b  410f5ce5             subps    xmm4, xmm13
0000000142cc894f  0f1082f0000000       movups   xmm0, xmmword ptr [rdx + 0xf0]
0000000142cc8956  410f59d1             mulps    xmm2, xmm9
0000000142cc895a  0f1102               movups   xmmword ptr [rdx], xmm0
0000000142cc895d  0f108210010000       movups   xmm0, xmmword ptr [rdx + 0x110]
0000000142cc8964  0f114a10             movups   xmmword ptr [rdx + 0x10], xmm1
0000000142cc8968  0f108a20010000       movups   xmm1, xmmword ptr [rdx + 0x120]
0000000142cc896f  0f114220             movups   xmmword ptr [rdx + 0x20], xmm0
0000000142cc8973  0f108230010000       movups   xmm0, xmmword ptr [rdx + 0x130]
0000000142cc897a  0fc6e4c9             shufps   xmm4, xmm4, 0xc9
0000000142cc897e  0f28dc               movaps   xmm3, xmm4
0000000142cc8981  0f1192d0000000       movups   xmmword ptr [rdx + 0xd0], xmm2
0000000142cc8988  0f599c2430020000     mulps    xmm3, xmmword ptr [rsp + 0x230]
0000000142cc8990  0f114a30             movups   xmmword ptr [rdx + 0x30], xmm1
0000000142cc8994  0f114240             movups   xmmword ptr [rdx + 0x40], xmm0
0000000142cc8998  0f28cb               movaps   xmm1, xmm3
0000000142cc899b  c7824001000003000000 mov      dword ptr [rdx + 0x140], 3
0000000142cc89a5  0f281554c02b00       movaps   xmm2, xmmword ptr [rip + 0x2bc054]
0000000142cc89ac  0fc6cb99             shufps   xmm1, xmm3, 0x99
0000000142cc89b0  f30f58d9             addss    xmm3, xmm1
0000000142cc89b4  0f28c1               movaps   xmm0, xmm1
0000000142cc89b7  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc89bb  f30f58d8             addss    xmm3, xmm0
0000000142cc89bf  0f28c4               movaps   xmm0, xmm4
0000000142cc89c2  410f57c4             xorps    xmm0, xmm12
0000000142cc89c6  0fc6db00             shufps   xmm3, xmm3, 0
0000000142cc89ca  410f57dc             xorps    xmm3, xmm12
0000000142cc89ce  0fc2d301             cmpltps  xmm2, xmm3
0000000142cc89d2  0f28ca               movaps   xmm1, xmm2
0000000142cc89d5  0f54d4               andps    xmm2, xmm4
0000000142cc89d8  0f55c8               andnps   xmm1, xmm0
0000000142cc89db  0f56ca               orps     xmm1, xmm2
0000000142cc89de  0f1109               movups   xmmword ptr [rcx], xmm1
0000000142cc89e1  e943030000           jmp      0x142cc8d29
0000000142cc89e6  440f288c2440020000   movaps   xmm9, xmmword ptr [rsp + 0x240]
0000000142cc89ef  410f28c1             movaps   xmm0, xmm9
0000000142cc89f3  410fc2c202           cmpleps  xmm0, xmm10
0000000142cc89f8  0f50c0               movmskps eax, xmm0
0000000142cc89fb  83f80f               cmp      eax, 0xf
0000000142cc89fe  0f85e7000000         jne      0x142cc8aeb
0000000142cc8a04  410f28c2             movaps   xmm0, xmm10
0000000142cc8a08  0fc2c501             cmpltps  xmm0, xmm5
0000000142cc8a0c  0f50c0               movmskps eax, xmm0
0000000142cc8a0f  83f80f               cmp      eax, 0xf
0000000142cc8a12  0f85d3000000         jne      0x142cc8aeb
0000000142cc8a18  0f28642430           movaps   xmm4, xmmword ptr [rsp + 0x30]
0000000142cc8a1d  410f28c2             movaps   xmm0, xmm10
0000000142cc8a21  0fc2c401             cmpltps  xmm0, xmm4
0000000142cc8a25  0f50c0               movmskps eax, xmm0
0000000142cc8a28  83f80f               cmp      eax, 0xf
0000000142cc8a2b  0f85ba000000         jne      0x142cc8aeb
0000000142cc8a31  0f28b424d0010000     movaps   xmm6, xmmword ptr [rsp + 0x1d0]
0000000142cc8a39  410f28c2             movaps   xmm0, xmm10
0000000142cc8a3d  0fc2c601             cmpltps  xmm0, xmm6
0000000142cc8a41  0f50c0               movmskps eax, xmm0
0000000142cc8a44  83f80f               cmp      eax, 0xf
0000000142cc8a47  0f859e000000         jne      0x142cc8aeb
0000000142cc8a4d  0f2815cc223a00       movaps   xmm2, xmmword ptr [rip + 0x3a22cc]
0000000142cc8a54  0f28c4               movaps   xmm0, xmm4
0000000142cc8a57  0f58c5               addps    xmm0, xmm5
0000000142cc8a5a  0f58c6               addps    xmm0, xmm6
0000000142cc8a5d  0f5ed0               divps    xmm2, xmm0
0000000142cc8a60  0f28c2               movaps   xmm0, xmm2
0000000142cc8a63  0f28ca               movaps   xmm1, xmm2
0000000142cc8a66  0f59cc               mulps    xmm1, xmm4
0000000142cc8a69  410f28e6             movaps   xmm4, xmm14
0000000142cc8a6d  0f59c5               mulps    xmm0, xmm5
0000000142cc8a70  410fc6e6c9           shufps   xmm4, xmm14, 0xc9
0000000142cc8a75  0f59a42400010000     mulps    xmm4, xmmword ptr [rsp + 0x100]
0000000142cc8a7d  0f114230             movups   xmmword ptr [rdx + 0x30], xmm0
0000000142cc8a81  0f59d6               mulps    xmm2, xmm6
0000000142cc8a84  0f118ad0000000       movups   xmmword ptr [rdx + 0xd0], xmm1
0000000142cc8a8b  0f119220010000       movups   xmmword ptr [rdx + 0x120], xmm2
0000000142cc8a92  0f1082f0000000       movups   xmm0, xmmword ptr [rdx + 0xf0]
0000000142cc8a99  0f108a00010000       movups   xmm1, xmmword ptr [rdx + 0x100]
0000000142cc8aa0  0f114250             movups   xmmword ptr [rdx + 0x50], xmm0
0000000142cc8aa4  0f108210010000       movups   xmm0, xmmword ptr [rdx + 0x110]
0000000142cc8aab  0f114a60             movups   xmmword ptr [rdx + 0x60], xmm1
0000000142cc8aaf  0f114270             movups   xmmword ptr [rdx + 0x70], xmm0
0000000142cc8ab3  0f108230010000       movups   xmm0, xmmword ptr [rdx + 0x130]
0000000142cc8aba  0f119280000000       movups   xmmword ptr [rdx + 0x80], xmm2
0000000142cc8ac1  0f118290000000       movups   xmmword ptr [rdx + 0x90], xmm0
0000000142cc8ac8  0f28842410010000     movaps   xmm0, xmmword ptr [rsp + 0x110]
0000000142cc8ad0  410f59c6             mulps    xmm0, xmm14
0000000142cc8ad4  0f5ce0               subps    xmm4, xmm0
0000000142cc8ad7  0fc6e4c9             shufps   xmm4, xmm4, 0xc9
0000000142cc8adb  0f28dc               movaps   xmm3, xmm4
0000000142cc8ade  0f599c2450020000     mulps    xmm3, xmmword ptr [rsp + 0x250]
0000000142cc8ae6  e9adfeffff           jmp      0x142cc8998
0000000142cc8aeb  0f28b42460020000     movaps   xmm6, xmmword ptr [rsp + 0x260]
0000000142cc8af3  0f28c6               movaps   xmm0, xmm6
0000000142cc8af6  410fc2c202           cmpleps  xmm0, xmm10
0000000142cc8afb  0f50c0               movmskps eax, xmm0
0000000142cc8afe  83f80f               cmp      eax, 0xf
0000000142cc8b01  0f85e1000000         jne      0x142cc8be8
0000000142cc8b07  410f28c2             movaps   xmm0, xmm10
0000000142cc8b0b  410fc2c001           cmpltps  xmm0, xmm8
0000000142cc8b10  0f50c0               movmskps eax, xmm0
0000000142cc8b13  83f80f               cmp      eax, 0xf
0000000142cc8b16  0f85cc000000         jne      0x142cc8be8
0000000142cc8b1c  0f28a424e0010000     movaps   xmm4, xmmword ptr [rsp + 0x1e0]
0000000142cc8b24  410f28c2             movaps   xmm0, xmm10
0000000142cc8b28  0fc2c401             cmpltps  xmm0, xmm4
0000000142cc8b2c  0f50c0               movmskps eax, xmm0
0000000142cc8b2f  83f80f               cmp      eax, 0xf
0000000142cc8b32  0f85b0000000         jne      0x142cc8be8
0000000142cc8b38  410f28c2             movaps   xmm0, xmm10
0000000142cc8b3c  0fc2c701             cmpltps  xmm0, xmm7
0000000142cc8b40  0f50c0               movmskps eax, xmm0
0000000142cc8b43  83f80f               cmp      eax, 0xf
0000000142cc8b46  0f859c000000         jne      0x142cc8be8
0000000142cc8b4c  0f2815cd213a00       movaps   xmm2, xmmword ptr [rip + 0x3a21cd]
0000000142cc8b53  410f58db             addps    xmm3, xmm11
0000000142cc8b57  0f28c4               movaps   xmm0, xmm4
0000000142cc8b5a  410f58c0             addps    xmm0, xmm8
0000000142cc8b5e  0f58c7               addps    xmm0, xmm7
0000000142cc8b61  0f5ed0               divps    xmm2, xmm0
0000000142cc8b64  0f28c2               movaps   xmm0, xmm2
0000000142cc8b67  0f28ca               movaps   xmm1, xmm2
0000000142cc8b6a  0f59cc               mulps    xmm1, xmm4
0000000142cc8b6d  0f28a42470020000     movaps   xmm4, xmmword ptr [rsp + 0x270]
0000000142cc8b75  0f5ca42480020000     subps    xmm4, xmmword ptr [rsp + 0x280]
0000000142cc8b7d  410f59c0             mulps    xmm0, xmm8
0000000142cc8b81  0f118a20010000       movups   xmmword ptr [rdx + 0x120], xmm1
0000000142cc8b88  0f108a00010000       movups   xmm1, xmmword ptr [rdx + 0x100]
0000000142cc8b8f  0f114230             movups   xmmword ptr [rdx + 0x30], xmm0
0000000142cc8b93  0f1082f0000000       movups   xmm0, xmmword ptr [rdx + 0xf0]
0000000142cc8b9a  0f59d7               mulps    xmm2, xmm7
0000000142cc8b9d  0f1182a0000000       movups   xmmword ptr [rdx + 0xa0], xmm0
0000000142cc8ba4  0f108210010000       movups   xmm0, xmmword ptr [rdx + 0x110]
0000000142cc8bab  0f118ab0000000       movups   xmmword ptr [rdx + 0xb0], xmm1
0000000142cc8bb2  0f108a20010000       movups   xmm1, xmmword ptr [rdx + 0x120]
0000000142cc8bb9  0f1182c0000000       movups   xmmword ptr [rdx + 0xc0], xmm0
0000000142cc8bc0  0f108230010000       movups   xmm0, xmmword ptr [rdx + 0x130]
0000000142cc8bc7  0fc6e4c9             shufps   xmm4, xmm4, 0xc9
0000000142cc8bcb  0f118ad0000000       movups   xmmword ptr [rdx + 0xd0], xmm1
0000000142cc8bd2  0f1182e0000000       movups   xmmword ptr [rdx + 0xe0], xmm0
0000000142cc8bd9  0f119280000000       movups   xmmword ptr [rdx + 0x80], xmm2
0000000142cc8be0  0f59dc               mulps    xmm3, xmm4
0000000142cc8be3  e9b0fdffff           jmp      0x142cc8998
0000000142cc8be8  0f289c2490020000     movaps   xmm3, xmmword ptr [rsp + 0x290]
0000000142cc8bf0  0f28c3               movaps   xmm0, xmm3
0000000142cc8bf3  410fc2c202           cmpleps  xmm0, xmm10
0000000142cc8bf8  0f50c0               movmskps eax, xmm0
0000000142cc8bfb  83f80f               cmp      eax, 0xf
0000000142cc8bfe  0f85b5000000         jne      0x142cc8cb9
0000000142cc8c04  410f28c2             movaps   xmm0, xmm10
0000000142cc8c08  0fc2c101             cmpltps  xmm0, xmm1
0000000142cc8c0c  0f50c0               movmskps eax, xmm0
0000000142cc8c0f  83f80f               cmp      eax, 0xf
0000000142cc8c12  0f85a1000000         jne      0x142cc8cb9
0000000142cc8c18  0f28ac2490000000     movaps   xmm5, xmmword ptr [rsp + 0x90]
0000000142cc8c20  410f28c2             movaps   xmm0, xmm10
0000000142cc8c24  0fc2c501             cmpltps  xmm0, xmm5
0000000142cc8c28  0f50c0               movmskps eax, xmm0
0000000142cc8c2b  83f80f               cmp      eax, 0xf
0000000142cc8c2e  0f8585000000         jne      0x142cc8cb9
0000000142cc8c34  0f28a424a0000000     movaps   xmm4, xmmword ptr [rsp + 0xa0]
0000000142cc8c3c  410f28c2             movaps   xmm0, xmm10
0000000142cc8c40  0fc2c401             cmpltps  xmm0, xmm4
0000000142cc8c44  0f50c0               movmskps eax, xmm0
0000000142cc8c47  83f80f               cmp      eax, 0xf
0000000142cc8c4a  756d                 jne      0x142cc8cb9
0000000142cc8c4c  0f2815cd203a00       movaps   xmm2, xmmword ptr [rip + 0x3a20cd]
0000000142cc8c53  0f28c5               movaps   xmm0, xmm5
0000000142cc8c56  0f58c1               addps    xmm0, xmm1
0000000142cc8c59  c7824001000003000000 mov      dword ptr [rdx + 0x140], 3
0000000142cc8c63  0f58c4               addps    xmm0, xmm4
0000000142cc8c66  0f5ed0               divps    xmm2, xmm0
0000000142cc8c69  0f28c2               movaps   xmm0, xmm2
0000000142cc8c6c  0f59c1               mulps    xmm0, xmm1
0000000142cc8c6f  0f28ca               movaps   xmm1, xmm2
0000000142cc8c72  0f59cd               mulps    xmm1, xmm5
0000000142cc8c75  0f59d4               mulps    xmm2, xmm4
0000000142cc8c78  0f114230             movups   xmmword ptr [rdx + 0x30], xmm0
0000000142cc8c7c  410f28c4             movaps   xmm0, xmm12
0000000142cc8c80  440f57a424a0020000   xorps    xmm12, xmmword ptr [rsp + 0x2a0]
0000000142cc8c89  0f57c3               xorps    xmm0, xmm3
0000000142cc8c8c  0f118a80000000       movups   xmmword ptr [rdx + 0x80], xmm1
0000000142cc8c93  0f1192d0000000       movups   xmmword ptr [rdx + 0xd0], xmm2
0000000142cc8c9a  0f280d5fbd2b00       movaps   xmm1, xmmword ptr [rip + 0x2bbd5f]
0000000142cc8ca1  0fc2c801             cmpltps  xmm1, xmm0
0000000142cc8ca5  0f28c1               movaps   xmm0, xmm1
0000000142cc8ca8  0f548c24a0020000     andps    xmm1, xmmword ptr [rsp + 0x2a0]
0000000142cc8cb0  410f55c4             andnps   xmm0, xmm12
0000000142cc8cb4  0f56c1               orps     xmm0, xmm1
0000000142cc8cb7  eb6d                 jmp      0x142cc8d26
0000000142cc8cb9  410f28c9             movaps   xmm1, xmm9
0000000142cc8cbd  410f58cf             addps    xmm1, xmm15
0000000142cc8cc1  0f58ce               addps    xmm1, xmm6
0000000142cc8cc4  0f58cb               addps    xmm1, xmm3
0000000142cc8cc7  0f28c1               movaps   xmm0, xmm1
0000000142cc8cca  410fc2c202           cmpleps  xmm0, xmm10
0000000142cc8ccf  0f50c0               movmskps eax, xmm0
0000000142cc8cd2  83f80f               cmp      eax, 0xf
0000000142cc8cd5  7504                 jne      0x142cc8cdb
0000000142cc8cd7  32c0                 xor      al, al
0000000142cc8cd9  eb50                 jmp      0x142cc8d2b
0000000142cc8cdb  0f28153e203a00       movaps   xmm2, xmmword ptr [rip + 0x3a203e]
0000000142cc8ce2  0f5ed1               divps    xmm2, xmm1
0000000142cc8ce5  c7824001000004000000 mov      dword ptr [rdx + 0x140], 4
0000000142cc8cef  0f28c2               movaps   xmm0, xmm2
0000000142cc8cf2  0f28ca               movaps   xmm1, xmm2
0000000142cc8cf5  410f59c7             mulps    xmm0, xmm15
0000000142cc8cf9  410f59c9             mulps    xmm1, xmm9
0000000142cc8cfd  0f114230             movups   xmmword ptr [rdx + 0x30], xmm0
0000000142cc8d01  0f28c2               movaps   xmm0, xmm2
0000000142cc8d04  0f59c6               mulps    xmm0, xmm6
0000000142cc8d07  0f59d3               mulps    xmm2, xmm3
0000000142cc8d0a  0f118a80000000       movups   xmmword ptr [rdx + 0x80], xmm1
0000000142cc8d11  0f1182d0000000       movups   xmmword ptr [rdx + 0xd0], xmm0
0000000142cc8d18  0f119220010000       movups   xmmword ptr [rdx + 0x120], xmm2
0000000142cc8d1f  0f2805dabc2b00       movaps   xmm0, xmmword ptr [rip + 0x2bbcda]
0000000142cc8d26  0f1101               movups   xmmword ptr [rcx], xmm0
0000000142cc8d29  b001                 mov      al, 1
0000000142cc8d2b  4c8d9c2458030000     lea      r11, [rsp + 0x358]
0000000142cc8d33  410f2873e8           movaps   xmm6, xmmword ptr [r11 - 0x18]
0000000142cc8d38  410f287bd8           movaps   xmm7, xmmword ptr [r11 - 0x28]
0000000142cc8d3d  450f2843c8           movaps   xmm8, xmmword ptr [r11 - 0x38]
0000000142cc8d42  450f284bb8           movaps   xmm9, xmmword ptr [r11 - 0x48]
0000000142cc8d47  450f2853a8           movaps   xmm10, xmmword ptr [r11 - 0x58]
0000000142cc8d4c  450f285b98           movaps   xmm11, xmmword ptr [r11 - 0x68]
0000000142cc8d51  450f286388           movaps   xmm12, xmmword ptr [r11 - 0x78]
0000000142cc8d56  450f28ab78ffffff     movaps   xmm13, xmmword ptr [r11 - 0x88]
0000000142cc8d5e  450f28b368ffffff     movaps   xmm14, xmmword ptr [r11 - 0x98]
0000000142cc8d66  450f28bb58ffffff     movaps   xmm15, xmmword ptr [r11 - 0xa8]
0000000142cc8d6e  498be3               mov      rsp, r11
0000000142cc8d71  c3                   ret      
