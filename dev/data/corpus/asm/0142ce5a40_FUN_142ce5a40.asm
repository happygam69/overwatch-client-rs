; 0x142ce5a40..0x142ce62f5 linear .pdata disassembly
0000000142ce5a40  488bc4               mov      rax, rsp
0000000142ce5a43  48895808             mov      qword ptr [rax + 8], rbx
0000000142ce5a47  48896810             mov      qword ptr [rax + 0x10], rbp
0000000142ce5a4b  48897018             mov      qword ptr [rax + 0x18], rsi
0000000142ce5a4f  57                   push     rdi
0000000142ce5a50  4156                 push     r14
0000000142ce5a52  4157                 push     r15
0000000142ce5a54  4881ec80010000       sub      rsp, 0x180
0000000142ce5a5b  4c8b9910010000       mov      r11, qword ptr [rcx + 0x110]
0000000142ce5a62  4d8bd0               mov      r10, r8
0000000142ce5a65  410f108880010000     movups   xmm1, xmmword ptr [r8 + 0x180]
0000000142ce5a6d  4c8bf1               mov      r14, rcx
0000000142ce5a70  488b4940             mov      rcx, qword ptr [rcx + 0x40]
0000000142ce5a74  0f28c1               movaps   xmm0, xmm1
0000000142ce5a77  0f2970d8             movaps   xmmword ptr [rax - 0x28], xmm6
0000000142ce5a7b  4d8bf9               mov      r15, r9
0000000142ce5a7e  4c634a04             movsxd   r9, dword ptr [rdx + 4]
0000000142ce5a82  0f2978c8             movaps   xmmword ptr [rax - 0x38], xmm7
0000000142ce5a86  498bf9               mov      rdi, r9
0000000142ce5a89  440f2940b8           movaps   xmmword ptr [rax - 0x48], xmm8
0000000142ce5a8e  4803ff               add      rdi, rdi
0000000142ce5a91  440f2948a8           movaps   xmmword ptr [rax - 0x58], xmm9
0000000142ce5a96  440f295098           movaps   xmmword ptr [rax - 0x68], xmm10
0000000142ce5a9b  440f295888           movaps   xmmword ptr [rax - 0x78], xmm11
0000000142ce5aa0  410f101cfb           movups   xmm3, xmmword ptr [r11 + rdi*8]
0000000142ce5aa5  440f29a078ffffff     movaps   xmmword ptr [rax - 0x88], xmm12
0000000142ce5aad  450f10a200010000     movups   xmm12, xmmword ptr [r10 + 0x100]
0000000142ce5ab5  440f29a868ffffff     movaps   xmmword ptr [rax - 0x98], xmm13
0000000142ce5abd  410f28fc             movaps   xmm7, xmm12
0000000142ce5ac1  440f29b058ffffff     movaps   xmmword ptr [rax - 0xa8], xmm14
0000000142ce5ac9  440f29b848ffffff     movaps   xmmword ptr [rax - 0xb8], xmm15
0000000142ce5ad1  48634208             movsxd   rax, dword ptr [rdx + 8]
0000000142ce5ad5  0fc6c100             shufps   xmm0, xmm1, 0
0000000142ce5ad9  488bd8               mov      rbx, rax
0000000142ce5adc  0f298424a0000000     movaps   xmmword ptr [rsp + 0xa0], xmm0
0000000142ce5ae4  4803db               add      rbx, rbx
0000000142ce5ae7  0f28c1               movaps   xmm0, xmm1
0000000142ce5aea  410fc6fc00           shufps   xmm7, xmm12, 0
0000000142ce5aef  480fbf0441           movsx    rax, word ptr [rcx + rax*2]
0000000142ce5af4  0fc6c1aa             shufps   xmm0, xmm1, 0xaa
0000000142ce5af8  4803c0               add      rax, rax
0000000142ce5afb  0f29842480000000     movaps   xmmword ptr [rsp + 0x80], xmm0
0000000142ce5b03  410f108090010000     movups   xmm0, xmmword ptr [r8 + 0x190]
0000000142ce5b0b  4c6302               movsxd   r8, dword ptr [rdx]
0000000142ce5b0e  0f28c8               movaps   xmm1, xmm0
0000000142ce5b11  410f1014c3           movups   xmm2, xmmword ptr [r11 + rax*8]
0000000142ce5b16  498bf0               mov      rsi, r8
0000000142ce5b19  4863520c             movsxd   rdx, dword ptr [rdx + 0xc]
0000000142ce5b1d  4803f6               add      rsi, rsi
0000000142ce5b20  4a0fbf0449           movsx    rax, word ptr [rcx + r9*2]
0000000142ce5b25  488bea               mov      rbp, rdx
0000000142ce5b28  0fc6c800             shufps   xmm1, xmm0, 0
0000000142ce5b2c  4803c0               add      rax, rax
0000000142ce5b2f  0fc6c055             shufps   xmm0, xmm0, 0x55
0000000142ce5b33  4803ed               add      rbp, rbp
0000000142ce5b36  410f102cf3           movups   xmm5, xmmword ptr [r11 + rsi*8]
0000000142ce5b3b  0f29842490000000     movaps   xmmword ptr [rsp + 0x90], xmm0
0000000142ce5b43  0f28e5               movaps   xmm4, xmm5
0000000142ce5b46  410f1424db           unpcklps xmm4, xmmword ptr [r11 + rbx*8]
0000000142ce5b4b  0f28c3               movaps   xmm0, xmm3
0000000142ce5b4e  410f1404eb           unpcklps xmm0, xmmword ptr [r11 + rbp*8]
0000000142ce5b53  0f28f4               movaps   xmm6, xmm4
0000000142ce5b56  410f151ceb           unpckhps xmm3, xmmword ptr [r11 + rbp*8]
0000000142ce5b5b  410f152cdb           unpckhps xmm5, xmmword ptr [r11 + rbx*8]
0000000142ce5b60  0f14eb               unpcklps xmm5, xmm3
0000000142ce5b63  410f101cc3           movups   xmm3, xmmword ptr [r11 + rax*8]
0000000142ce5b68  4a0fbf0441           movsx    rax, word ptr [rcx + r8*2]
0000000142ce5b6d  4803c0               add      rax, rax
0000000142ce5b70  0f14f0               unpcklps xmm6, xmm0
0000000142ce5b73  0f15e0               unpckhps xmm4, xmm0
0000000142ce5b76  0f28c3               movaps   xmm0, xmm3
0000000142ce5b79  0f298c24d0000000     movaps   xmmword ptr [rsp + 0xd0], xmm1
0000000142ce5b81  0f29742430           movaps   xmmword ptr [rsp + 0x30], xmm6
0000000142ce5b86  450f103cc3           movups   xmm15, xmmword ptr [r11 + rax*8]
0000000142ce5b8b  480fbf0451           movsx    rax, word ptr [rcx + rdx*2]
0000000142ce5b90  450f28f7             movaps   xmm14, xmm15
0000000142ce5b94  440f14f2             unpcklps xmm14, xmm2
0000000142ce5b98  4803c0               add      rax, rax
0000000142ce5b9b  440f15fa             unpckhps xmm15, xmm2
0000000142ce5b9f  450f28ee             movaps   xmm13, xmm14
0000000142ce5ba3  410f109210010000     movups   xmm2, xmmword ptr [r10 + 0x110]
0000000142ce5bab  0f29642440           movaps   xmmword ptr [rsp + 0x40], xmm4
0000000142ce5bb0  0f28ca               movaps   xmm1, xmm2
0000000142ce5bb3  410f1404c3           unpcklps xmm0, xmmword ptr [r11 + rax*8]
0000000142ce5bb8  410f151cc3           unpckhps xmm3, xmmword ptr [r11 + rax*8]
0000000142ce5bbd  440f14e8             unpcklps xmm13, xmm0
0000000142ce5bc1  440f15f0             unpckhps xmm14, xmm0
0000000142ce5bc5  440f14fb             unpcklps xmm15, xmm3
0000000142ce5bc9  0f296c2450           movaps   xmmword ptr [rsp + 0x50], xmm5
0000000142ce5bce  450f109a20010000     movups   xmm11, xmmword ptr [r10 + 0x120]
0000000142ce5bd6  0f28c2               movaps   xmm0, xmm2
0000000142ce5bd9  450f109230010000     movups   xmm10, xmmword ptr [r10 + 0x130]
0000000142ce5be1  410f28eb             movaps   xmm5, xmm11
0000000142ce5be5  0fc6c255             shufps   xmm0, xmm2, 0x55
0000000142ce5be9  410f28e2             movaps   xmm4, xmm10
0000000142ce5bed  0f298424b0000000     movaps   xmmword ptr [rsp + 0xb0], xmm0
0000000142ce5bf5  450f28cc             movaps   xmm9, xmm12
0000000142ce5bf9  410f108270010000     movups   xmm0, xmmword ptr [r10 + 0x170]
0000000142ce5c01  450f28c3             movaps   xmm8, xmm11
0000000142ce5c05  0f28d8               movaps   xmm3, xmm0
0000000142ce5c08  0fc6ca00             shufps   xmm1, xmm2, 0
0000000142ce5c0c  0fc6d855             shufps   xmm3, xmm0, 0x55
0000000142ce5c10  410f28f2             movaps   xmm6, xmm10
0000000142ce5c14  0f294c2460           movaps   xmmword ptr [rsp + 0x60], xmm1
0000000142ce5c19  0f594c2440           mulps    xmm1, xmmword ptr [rsp + 0x40]
0000000142ce5c1e  410fc6e200           shufps   xmm4, xmm10, 0
0000000142ce5c23  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000142ce5c27  0f299424c0000000     movaps   xmmword ptr [rsp + 0xc0], xmm2
0000000142ce5c2f  0f28d0               movaps   xmm2, xmm0
0000000142ce5c32  0fc6d000             shufps   xmm2, xmm0, 0
0000000142ce5c36  0fc6c0aa             shufps   xmm0, xmm0, 0xaa
0000000142ce5c3a  0f29442470           movaps   xmmword ptr [rsp + 0x70], xmm0
0000000142ce5c3f  0f28c7               movaps   xmm0, xmm7
0000000142ce5c42  0f59442430           mulps    xmm0, xmmword ptr [rsp + 0x30]
0000000142ce5c47  410fc6eb00           shufps   xmm5, xmm11, 0
0000000142ce5c4c  450fc6cc55           shufps   xmm9, xmm12, 0x55
0000000142ce5c51  410f59fd             mulps    xmm7, xmm13
0000000142ce5c55  0f58c8               addps    xmm1, xmm0
0000000142ce5c58  450fc6c355           shufps   xmm8, xmm11, 0x55
0000000142ce5c5d  410fc6f255           shufps   xmm6, xmm10, 0x55
0000000142ce5c62  450fc6e4aa           shufps   xmm12, xmm12, 0xaa
0000000142ce5c67  450fc6dbaa           shufps   xmm11, xmm11, 0xaa
0000000142ce5c6c  450fc6d2aa           shufps   xmm10, xmm10, 0xaa
0000000142ce5c71  0f290c24             movaps   xmmword ptr [rsp], xmm1
0000000142ce5c75  0f28cd               movaps   xmm1, xmm5
0000000142ce5c78  0f594c2450           mulps    xmm1, xmmword ptr [rsp + 0x50]
0000000142ce5c7d  0f280424             movaps   xmm0, xmmword ptr [rsp]
0000000142ce5c81  410f59ef             mulps    xmm5, xmm15
0000000142ce5c85  0f58c1               addps    xmm0, xmm1
0000000142ce5c88  0f288c24b0000000     movaps   xmm1, xmmword ptr [rsp + 0xb0]
0000000142ce5c90  0f594c2440           mulps    xmm1, xmmword ptr [rsp + 0x40]
0000000142ce5c95  0f58c4               addps    xmm0, xmm4
0000000142ce5c98  0f59c2               mulps    xmm0, xmm2
0000000142ce5c9b  0f290424             movaps   xmmword ptr [rsp], xmm0
0000000142ce5c9f  410f28c1             movaps   xmm0, xmm9
0000000142ce5ca3  0f59442430           mulps    xmm0, xmmword ptr [rsp + 0x30]
0000000142ce5ca8  450f59cd             mulps    xmm9, xmm13
0000000142ce5cac  0f58c8               addps    xmm1, xmm0
0000000142ce5caf  0f294c2410           movaps   xmmword ptr [rsp + 0x10], xmm1
0000000142ce5cb4  410f28c8             movaps   xmm1, xmm8
0000000142ce5cb8  0f594c2450           mulps    xmm1, xmmword ptr [rsp + 0x50]
0000000142ce5cbd  0f28442410           movaps   xmm0, xmmword ptr [rsp + 0x10]
0000000142ce5cc2  0f58c1               addps    xmm0, xmm1
0000000142ce5cc5  0f288c24c0000000     movaps   xmm1, xmmword ptr [rsp + 0xc0]
0000000142ce5ccd  0f594c2440           mulps    xmm1, xmmword ptr [rsp + 0x40]
0000000142ce5cd2  0f58c6               addps    xmm0, xmm6
0000000142ce5cd5  0f59c3               mulps    xmm0, xmm3
0000000142ce5cd8  0f29442410           movaps   xmmword ptr [rsp + 0x10], xmm0
0000000142ce5cdd  410f28c4             movaps   xmm0, xmm12
0000000142ce5ce1  0f59442430           mulps    xmm0, xmmword ptr [rsp + 0x30]
0000000142ce5ce6  0f58c8               addps    xmm1, xmm0
0000000142ce5ce9  0f294c2420           movaps   xmmword ptr [rsp + 0x20], xmm1
0000000142ce5cee  410f28cb             movaps   xmm1, xmm11
0000000142ce5cf2  0f28442420           movaps   xmm0, xmmword ptr [rsp + 0x20]
0000000142ce5cf7  0f594c2450           mulps    xmm1, xmmword ptr [rsp + 0x50]
0000000142ce5cfc  0f58c1               addps    xmm0, xmm1
0000000142ce5cff  410f58c2             addps    xmm0, xmm10
0000000142ce5d03  0f59442470           mulps    xmm0, xmmword ptr [rsp + 0x70]
0000000142ce5d08  0f29442420           movaps   xmmword ptr [rsp + 0x20], xmm0
0000000142ce5d0d  0f28442460           movaps   xmm0, xmmword ptr [rsp + 0x60]
0000000142ce5d12  410f59c6             mulps    xmm0, xmm14
0000000142ce5d16  0f58c7               addps    xmm0, xmm7
0000000142ce5d19  0f28f8               movaps   xmm7, xmm0
0000000142ce5d1c  0f29442460           movaps   xmmword ptr [rsp + 0x60], xmm0
0000000142ce5d21  0f58fd               addps    xmm7, xmm5
0000000142ce5d24  0f58fc               addps    xmm7, xmm4
0000000142ce5d27  0f28a424b0000000     movaps   xmm4, xmmword ptr [rsp + 0xb0]
0000000142ce5d2f  410f59e6             mulps    xmm4, xmm14
0000000142ce5d33  0f59fa               mulps    xmm7, xmm2
0000000142ce5d36  410f58e1             addps    xmm4, xmm9
0000000142ce5d3a  0f28ac24c0000000     movaps   xmm5, xmmword ptr [rsp + 0xc0]
0000000142ce5d42  440f280c24           movaps   xmm9, xmmword ptr [rsp]
0000000142ce5d47  410f59ee             mulps    xmm5, xmm14
0000000142ce5d4b  450f59c7             mulps    xmm8, xmm15
0000000142ce5d4f  450f59df             mulps    xmm11, xmm15
0000000142ce5d53  450f59e5             mulps    xmm12, xmm13
0000000142ce5d57  440f28ac2490000000   movaps   xmm13, xmmword ptr [rsp + 0x90]
0000000142ce5d60  410f58e0             addps    xmm4, xmm8
0000000142ce5d64  440f28842480000000   movaps   xmm8, xmmword ptr [rsp + 0x80]
0000000142ce5d6d  410f58ec             addps    xmm5, xmm12
0000000142ce5d71  440f28642420         movaps   xmm12, xmmword ptr [rsp + 0x20]
0000000142ce5d77  0f58e6               addps    xmm4, xmm6
0000000142ce5d7a  660f6f351eba2900     movdqa   xmm6, xmmword ptr [rip + 0x29ba1e]
0000000142ce5d82  410f57f0             xorps    xmm6, xmm8
0000000142ce5d86  410f58eb             addps    xmm5, xmm11
0000000142ce5d8a  440f285c2410         movaps   xmm11, xmmword ptr [rsp + 0x10]
0000000142ce5d90  0f59e3               mulps    xmm4, xmm3
0000000142ce5d93  0f28de               movaps   xmm3, xmm6
0000000142ce5d96  410f58ea             addps    xmm5, xmm10
0000000142ce5d9a  440f2815fe729000     movaps   xmm10, xmmword ptr [rip + 0x9072fe]
0000000142ce5da2  0f28c4               movaps   xmm0, xmm4
0000000142ce5da5  0f59c4               mulps    xmm0, xmm4
0000000142ce5da8  0f596c2470           mulps    xmm5, xmmword ptr [rsp + 0x70]
0000000142ce5dad  0f28d5               movaps   xmm2, xmm5
0000000142ce5db0  0f59d5               mulps    xmm2, xmm5
0000000142ce5db3  0f58d0               addps    xmm2, xmm0
0000000142ce5db6  0f28c2               movaps   xmm0, xmm2
0000000142ce5db9  410f58c2             addps    xmm0, xmm10
0000000142ce5dbd  0f52c8               rsqrtps  xmm1, xmm0
0000000142ce5dc0  0f59ca               mulps    xmm1, xmm2
0000000142ce5dc3  410f59cd             mulps    xmm1, xmm13
0000000142ce5dc7  0f58cf               addps    xmm1, xmm7
0000000142ce5dca  410f5dc8             minps    xmm1, xmm8
0000000142ce5dce  0f5fd9               maxps    xmm3, xmm1
0000000142ce5dd1  0f5cfb               subps    xmm7, xmm3
0000000142ce5dd4  0f28c7               movaps   xmm0, xmm7
0000000142ce5dd7  0f59c7               mulps    xmm0, xmm7
0000000142ce5dda  0f58c2               addps    xmm0, xmm2
0000000142ce5ddd  410f58c2             addps    xmm0, xmm10
0000000142ce5de1  440f52f0             rsqrtps  xmm14, xmm0
0000000142ce5de5  450f28fe             movaps   xmm15, xmm14
0000000142ce5de9  440f59ff             mulps    xmm15, xmm7
0000000142ce5ded  410f28fe             movaps   xmm7, xmm14
0000000142ce5df1  0f59fc               mulps    xmm7, xmm4
0000000142ce5df4  410f28e1             movaps   xmm4, xmm9
0000000142ce5df8  0f5ce3               subps    xmm4, xmm3
0000000142ce5dfb  440f59f5             mulps    xmm14, xmm5
0000000142ce5dff  0f28ac24a0000000     movaps   xmm5, xmmword ptr [rsp + 0xa0]
0000000142ce5e07  410f58d8             addps    xmm3, xmm8
0000000142ce5e0b  0f28c7               movaps   xmm0, xmm7
0000000142ce5e0e  410f59c3             mulps    xmm0, xmm11
0000000142ce5e12  410f59e7             mulps    xmm4, xmm15
0000000142ce5e16  410f28ce             movaps   xmm1, xmm14
0000000142ce5e1a  0f599c24d0000000     mulps    xmm3, xmmword ptr [rsp + 0xd0]
0000000142ce5e22  410f59cc             mulps    xmm1, xmm12
0000000142ce5e26  0f58e0               addps    xmm4, xmm0
0000000142ce5e29  0f58dd               addps    xmm3, xmm5
0000000142ce5e2c  0f58e1               addps    xmm4, xmm1
0000000142ce5e2f  0f5ce3               subps    xmm4, xmm3
0000000142ce5e32  0f281dc7eb2900       movaps   xmm3, xmmword ptr [rip + 0x29ebc7]
0000000142ce5e39  0f28c3               movaps   xmm0, xmm3
0000000142ce5e3c  0fc2c401             cmpltps  xmm0, xmm4
0000000142ce5e40  0f50c0               movmskps eax, xmm0
0000000142ce5e43  83f80f               cmp      eax, 0xf
0000000142ce5e46  0f8454040000         je       0x142ce62a0
0000000142ce5e4c  0f5de3               minps    xmm4, xmm3
0000000142ce5e4f  0f28c4               movaps   xmm0, xmm4
0000000142ce5e52  410f59c7             mulps    xmm0, xmm15
0000000142ce5e56  440f5cc8             subps    xmm9, xmm0
0000000142ce5e5a  0f28c4               movaps   xmm0, xmm4
0000000142ce5e5d  0f59c7               mulps    xmm0, xmm7
0000000142ce5e60  440f5cd8             subps    xmm11, xmm0
0000000142ce5e64  0f28c4               movaps   xmm0, xmm4
0000000142ce5e67  410f59c6             mulps    xmm0, xmm14
0000000142ce5e6b  440f5ce0             subps    xmm12, xmm0
0000000142ce5e6f  410f28c3             movaps   xmm0, xmm11
0000000142ce5e73  410f59c3             mulps    xmm0, xmm11
0000000142ce5e77  410f28d4             movaps   xmm2, xmm12
0000000142ce5e7b  410f59d4             mulps    xmm2, xmm12
0000000142ce5e7f  0f58d0               addps    xmm2, xmm0
0000000142ce5e82  0f28c2               movaps   xmm0, xmm2
0000000142ce5e85  410f58c2             addps    xmm0, xmm10
0000000142ce5e89  0f52c8               rsqrtps  xmm1, xmm0
0000000142ce5e8c  0f59ca               mulps    xmm1, xmm2
0000000142ce5e8f  410f59cd             mulps    xmm1, xmm13
0000000142ce5e93  410f58c9             addps    xmm1, xmm9
0000000142ce5e97  410f5dc8             minps    xmm1, xmm8
0000000142ce5e9b  0f5ff1               maxps    xmm6, xmm1
0000000142ce5e9e  410f28c9             movaps   xmm1, xmm9
0000000142ce5ea2  0f5cce               subps    xmm1, xmm6
0000000142ce5ea5  410f58f0             addps    xmm6, xmm8
0000000142ce5ea9  0f59c9               mulps    xmm1, xmm1
0000000142ce5eac  0f59b424d0000000     mulps    xmm6, xmmword ptr [rsp + 0xd0]
0000000142ce5eb4  0f58ca               addps    xmm1, xmm2
0000000142ce5eb7  0f58f5               addps    xmm6, xmm5
0000000142ce5eba  0f28c1               movaps   xmm0, xmm1
0000000142ce5ebd  410f58c2             addps    xmm0, xmm10
0000000142ce5ec1  0f52d0               rsqrtps  xmm2, xmm0
0000000142ce5ec4  0f28c3               movaps   xmm0, xmm3
0000000142ce5ec7  0f59d1               mulps    xmm2, xmm1
0000000142ce5eca  0f5cd6               subps    xmm2, xmm6
0000000142ce5ecd  0fc2c201             cmpltps  xmm0, xmm2
0000000142ce5ed1  0f50c0               movmskps eax, xmm0
0000000142ce5ed4  83f80f               cmp      eax, 0xf
0000000142ce5ed7  7403                 je       0x142ce5edc
0000000142ce5ed9  0f58d3               addps    xmm2, xmm3
0000000142ce5edc  410f109a60010000     movups   xmm3, xmmword ptr [r10 + 0x160]
0000000142ce5ee4  410f10b2c0000000     movups   xmm6, xmmword ptr [r10 + 0xc0]
0000000142ce5eec  0f28cb               movaps   xmm1, xmm3
0000000142ce5eef  660f6f05a9b82900     movdqa   xmm0, xmmword ptr [rip + 0x29b8a9]
0000000142ce5ef7  0f28ee               movaps   xmm5, xmm6
0000000142ce5efa  450f108290000000     movups   xmm8, xmmword ptr [r10 + 0x90]
0000000142ce5f02  0f57c4               xorps    xmm0, xmm4
0000000142ce5f05  410f10a2f0000000     movups   xmm4, xmmword ptr [r10 + 0xf0]
0000000142ce5f0d  450f109280000000     movups   xmm10, xmmword ptr [r10 + 0x80]
0000000142ce5f15  0f5dd0               minps    xmm2, xmm0
0000000142ce5f18  0fc6cb00             shufps   xmm1, xmm3, 0
0000000142ce5f1c  0f28c2               movaps   xmm0, xmm2
0000000142ce5f1f  0fc6ee55             shufps   xmm5, xmm6, 0x55
0000000142ce5f23  410f59c7             mulps    xmm0, xmm15
0000000142ce5f27  440f5cc8             subps    xmm9, xmm0
0000000142ce5f2b  0f28c2               movaps   xmm0, xmm2
0000000142ce5f2e  0f59c7               mulps    xmm0, xmm7
0000000142ce5f31  0f28fe               movaps   xmm7, xmm6
0000000142ce5f34  410f59d6             mulps    xmm2, xmm14
0000000142ce5f38  440f59c9             mulps    xmm9, xmm1
0000000142ce5f3c  0f28cb               movaps   xmm1, xmm3
0000000142ce5f3f  440f5cd8             subps    xmm11, xmm0
0000000142ce5f43  0fc6cb55             shufps   xmm1, xmm3, 0x55
0000000142ce5f47  0fc6fe00             shufps   xmm7, xmm6, 0
0000000142ce5f4b  440f5ce2             subps    xmm12, xmm2
0000000142ce5f4f  410f1092d0000000     movups   xmm2, xmmword ptr [r10 + 0xd0]
0000000142ce5f57  0f28c2               movaps   xmm0, xmm2
0000000142ce5f5a  0fc6dbaa             shufps   xmm3, xmm3, 0xaa
0000000142ce5f5e  0fc6c200             shufps   xmm0, xmm2, 0
0000000142ce5f62  440f59d9             mulps    xmm11, xmm1
0000000142ce5f66  440f59e3             mulps    xmm12, xmm3
0000000142ce5f6a  410f109ae0000000     movups   xmm3, xmmword ptr [r10 + 0xe0]
0000000142ce5f72  410f59c3             mulps    xmm0, xmm11
0000000142ce5f76  0f28cb               movaps   xmm1, xmm3
0000000142ce5f79  0fc6cb00             shufps   xmm1, xmm3, 0
0000000142ce5f7d  410f59cc             mulps    xmm1, xmm12
0000000142ce5f81  410f59f9             mulps    xmm7, xmm9
0000000142ce5f85  0fc6f6aa             shufps   xmm6, xmm6, 0xaa
0000000142ce5f89  410f59e9             mulps    xmm5, xmm9
0000000142ce5f8d  0f58f8               addps    xmm7, xmm0
0000000142ce5f90  410f59f1             mulps    xmm6, xmm9
0000000142ce5f94  0f28c4               movaps   xmm0, xmm4
0000000142ce5f97  440f290c24           movaps   xmmword ptr [rsp], xmm9
0000000142ce5f9c  0fc6c400             shufps   xmm0, xmm4, 0
0000000142ce5fa0  440f295c2410         movaps   xmmword ptr [rsp + 0x10], xmm11
0000000142ce5fa6  0f58f9               addps    xmm7, xmm1
0000000142ce5fa9  440f29642420         movaps   xmmword ptr [rsp + 0x20], xmm12
0000000142ce5faf  0f28cb               movaps   xmm1, xmm3
0000000142ce5fb2  0fc6cb55             shufps   xmm1, xmm3, 0x55
0000000142ce5fb6  410f59cc             mulps    xmm1, xmm12
0000000142ce5fba  0f58f8               addps    xmm7, xmm0
0000000142ce5fbd  0fc6dbaa             shufps   xmm3, xmm3, 0xaa
0000000142ce5fc1  0f28c2               movaps   xmm0, xmm2
0000000142ce5fc4  410f59dc             mulps    xmm3, xmm12
0000000142ce5fc8  0fc6c255             shufps   xmm0, xmm2, 0x55
0000000142ce5fcc  410f59c3             mulps    xmm0, xmm11
0000000142ce5fd0  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000142ce5fd4  440f28ff             movaps   xmm15, xmm7
0000000142ce5fd8  440f5c7c2430         subps    xmm15, xmmword ptr [rsp + 0x30]
0000000142ce5fde  410f59d3             mulps    xmm2, xmm11
0000000142ce5fe2  0f58e8               addps    xmm5, xmm0
0000000142ce5fe5  0f29bc2490000000     movaps   xmmword ptr [rsp + 0x90], xmm7
0000000142ce5fed  0f28c4               movaps   xmm0, xmm4
0000000142ce5ff0  0fc6c455             shufps   xmm0, xmm4, 0x55
0000000142ce5ff4  0f58f2               addps    xmm6, xmm2
0000000142ce5ff7  0fc6e4aa             shufps   xmm4, xmm4, 0xaa
0000000142ce5ffb  0f58e9               addps    xmm5, xmm1
0000000142ce5ffe  0f58f3               addps    xmm6, xmm3
0000000142ce6001  0f58e8               addps    xmm5, xmm0
0000000142ce6004  410f28c7             movaps   xmm0, xmm15
0000000142ce6008  410f59c7             mulps    xmm0, xmm15
0000000142ce600c  0f58f4               addps    xmm6, xmm4
0000000142ce600f  440f28ed             movaps   xmm13, xmm5
0000000142ce6013  0f29ac24a0000000     movaps   xmmword ptr [rsp + 0xa0], xmm5
0000000142ce601b  440f5c6c2440         subps    xmm13, xmmword ptr [rsp + 0x40]
0000000142ce6021  440f28f6             movaps   xmm14, xmm6
0000000142ce6025  0f29742470           movaps   xmmword ptr [rsp + 0x70], xmm6
0000000142ce602a  440f5c742450         subps    xmm14, xmmword ptr [rsp + 0x50]
0000000142ce6030  410f28d5             movaps   xmm2, xmm13
0000000142ce6034  410f59d5             mulps    xmm2, xmm13
0000000142ce6038  0f58d0               addps    xmm2, xmm0
0000000142ce603b  498b8618010000       mov      rax, qword ptr [r14 + 0x118]
0000000142ce6042  410f28c0             movaps   xmm0, xmm8
0000000142ce6046  410fc6c000           shufps   xmm0, xmm8, 0
0000000142ce604b  410f28ce             movaps   xmm1, xmm14
0000000142ce604f  0f59442410           mulps    xmm0, xmmword ptr [rsp + 0x10]
0000000142ce6054  0f103cf0             movups   xmm7, xmmword ptr [rax + rsi*8]
0000000142ce6058  0f1034f8             movups   xmm6, xmmword ptr [rax + rdi*8]
0000000142ce605c  0f28df               movaps   xmm3, xmm7
0000000142ce605f  0f141cd8             unpcklps xmm3, xmmword ptr [rax + rbx*8]
0000000142ce6063  0f153cd8             unpckhps xmm7, xmmword ptr [rax + rbx*8]
0000000142ce6067  410f59ce             mulps    xmm1, xmm14
0000000142ce606b  450fc6d200           shufps   xmm10, xmm10, 0
0000000142ce6070  440f591424           mulps    xmm10, xmmword ptr [rsp]
0000000142ce6075  0f58d1               addps    xmm2, xmm1
0000000142ce6078  440f58d0             addps    xmm10, xmm0
0000000142ce607c  410f1082a0000000     movups   xmm0, xmmword ptr [r10 + 0xa0]
0000000142ce6084  0f28c8               movaps   xmm1, xmm0
0000000142ce6087  0f581512709000       addps    xmm2, xmmword ptr [rip + 0x907012]
0000000142ce608e  0fc6c800             shufps   xmm1, xmm0, 0
0000000142ce6092  0f594c2420           mulps    xmm1, xmmword ptr [rsp + 0x20]
0000000142ce6097  440f52da             rsqrtps  xmm11, xmm2
0000000142ce609b  0f28d6               movaps   xmm2, xmm6
0000000142ce609e  0f1414e8             unpcklps xmm2, xmmword ptr [rax + rbp*8]
0000000142ce60a2  440f58d1             addps    xmm10, xmm1
0000000142ce60a6  410f108ab0000000     movups   xmm1, xmmword ptr [r10 + 0xb0]
0000000142ce60ae  450f28cb             movaps   xmm9, xmm11
0000000142ce60b2  0f1534e8             unpckhps xmm6, xmmword ptr [rax + rbp*8]
0000000142ce60b6  0f28c1               movaps   xmm0, xmm1
0000000142ce60b9  0fc6c100             shufps   xmm0, xmm1, 0
0000000142ce60bd  450f28e3             movaps   xmm12, xmm11
0000000142ce60c1  0f28cb               movaps   xmm1, xmm3
0000000142ce60c4  450f59cf             mulps    xmm9, xmm15
0000000142ce60c8  440f58d0             addps    xmm10, xmm0
0000000142ce60cc  0f14ca               unpcklps xmm1, xmm2
0000000142ce60cf  410f108280000000     movups   xmm0, xmmword ptr [r10 + 0x80]
0000000142ce60d7  440f28c0             movaps   xmm8, xmm0
0000000142ce60db  0f15da               unpckhps xmm3, xmm2
0000000142ce60de  440fc6c055           shufps   xmm8, xmm0, 0x55
0000000142ce60e3  440f590424           mulps    xmm8, xmmword ptr [rsp]
0000000142ce60e8  440f5cd1             subps    xmm10, xmm1
0000000142ce60ec  450f59e5             mulps    xmm12, xmm13
0000000142ce60f0  410f108a90000000     movups   xmm1, xmmword ptr [r10 + 0x90]
0000000142ce60f8  0f28c1               movaps   xmm0, xmm1
0000000142ce60fb  450f59de             mulps    xmm11, xmm14
0000000142ce60ff  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142ce6103  410f28d4             movaps   xmm2, xmm12
0000000142ce6107  0f59442410           mulps    xmm0, xmmword ptr [rsp + 0x10]
0000000142ce610c  0f14fe               unpcklps xmm7, xmm6
0000000142ce610f  440f58c0             addps    xmm8, xmm0
0000000142ce6113  410f1082a0000000     movups   xmm0, xmmword ptr [r10 + 0xa0]
0000000142ce611b  0f28c8               movaps   xmm1, xmm0
0000000142ce611e  0fc6c855             shufps   xmm1, xmm0, 0x55
0000000142ce6122  0f594c2420           mulps    xmm1, xmmword ptr [rsp + 0x20]
0000000142ce6127  440f58c1             addps    xmm8, xmm1
0000000142ce612b  410f108ab0000000     movups   xmm1, xmmword ptr [r10 + 0xb0]
0000000142ce6133  0f28c1               movaps   xmm0, xmm1
0000000142ce6136  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142ce613a  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142ce613e  440f58c0             addps    xmm8, xmm0
0000000142ce6142  410f108290000000     movups   xmm0, xmmword ptr [r10 + 0x90]
0000000142ce614a  0fc6c0aa             shufps   xmm0, xmm0, 0xaa
0000000142ce614e  0f59442410           mulps    xmm0, xmmword ptr [rsp + 0x10]
0000000142ce6153  440f5cc3             subps    xmm8, xmm3
0000000142ce6157  410f109a80000000     movups   xmm3, xmmword ptr [r10 + 0x80]
0000000142ce615f  0fc6dbaa             shufps   xmm3, xmm3, 0xaa
0000000142ce6163  0f591c24             mulps    xmm3, xmmword ptr [rsp]
0000000142ce6167  410f59d0             mulps    xmm2, xmm8
0000000142ce616b  0f58d8               addps    xmm3, xmm0
0000000142ce616e  410f1082a0000000     movups   xmm0, xmmword ptr [r10 + 0xa0]
0000000142ce6176  0fc6c0aa             shufps   xmm0, xmm0, 0xaa
0000000142ce617a  0f59442420           mulps    xmm0, xmmword ptr [rsp + 0x20]
0000000142ce617f  0f58d8               addps    xmm3, xmm0
0000000142ce6182  410f28c1             movaps   xmm0, xmm9
0000000142ce6186  410f59c2             mulps    xmm0, xmm10
0000000142ce618a  0f58d9               addps    xmm3, xmm1
0000000142ce618d  410f28cb             movaps   xmm1, xmm11
0000000142ce6191  0f58d0               addps    xmm2, xmm0
0000000142ce6194  0f5cdf               subps    xmm3, xmm7
0000000142ce6197  0f59cb               mulps    xmm1, xmm3
0000000142ce619a  0f58d1               addps    xmm2, xmm1
0000000142ce619d  0f28c2               movaps   xmm0, xmm2
0000000142ce61a0  0f28642470           movaps   xmm4, xmmword ptr [rsp + 0x70]
0000000142ce61a5  410f59c1             mulps    xmm0, xmm9
0000000142ce61a9  450f59cf             mulps    xmm9, xmm15
0000000142ce61ad  440f5cd0             subps    xmm10, xmm0
0000000142ce61b1  0f28c2               movaps   xmm0, xmm2
0000000142ce61b4  410f59c4             mulps    xmm0, xmm12
0000000142ce61b8  410f59d3             mulps    xmm2, xmm11
0000000142ce61bc  450f59e5             mulps    xmm12, xmm13
0000000142ce61c0  440f5cc0             subps    xmm8, xmm0
0000000142ce61c4  450f59de             mulps    xmm11, xmm14
0000000142ce61c8  0f5cda               subps    xmm3, xmm2
0000000142ce61cb  410f28c2             movaps   xmm0, xmm10
0000000142ce61cf  410f59c2             mulps    xmm0, xmm10
0000000142ce61d3  450f58e1             addps    xmm12, xmm9
0000000142ce61d7  410f28d0             movaps   xmm2, xmm8
0000000142ce61db  410f59d0             mulps    xmm2, xmm8
0000000142ce61df  0f28cb               movaps   xmm1, xmm3
0000000142ce61e2  0f299c2480000000     movaps   xmmword ptr [rsp + 0x80], xmm3
0000000142ce61ea  0f59cb               mulps    xmm1, xmm3
0000000142ce61ed  450f58e3             addps    xmm12, xmm11
0000000142ce61f1  0f58d0               addps    xmm2, xmm0
0000000142ce61f4  0f28dd               movaps   xmm3, xmm5
0000000142ce61f7  0f28ac2490000000     movaps   xmm5, xmmword ptr [rsp + 0x90]
0000000142ce61ff  410f108280010000     movups   xmm0, xmmword ptr [r10 + 0x180]
0000000142ce6207  0fc6c0ff             shufps   xmm0, xmm0, 0xff
0000000142ce620b  410f5907             mulps    xmm0, xmmword ptr [r15]
0000000142ce620f  0f58d1               addps    xmm2, xmm1
0000000142ce6212  440f59e0             mulps    xmm12, xmm0
0000000142ce6216  0f5815836e9000       addps    xmm2, xmmword ptr [rip + 0x906e83]
0000000142ce621d  0f52ca               rsqrtps  xmm1, xmm2
0000000142ce6220  410f59cc             mulps    xmm1, xmm12
0000000142ce6224  0f5d0df54a3800       minps    xmm1, xmmword ptr [rip + 0x384af5]
0000000142ce622b  0f28c1               movaps   xmm0, xmm1
0000000142ce622e  410f59c0             mulps    xmm0, xmm8
0000000142ce6232  0f5cd8               subps    xmm3, xmm0
0000000142ce6235  0f28c1               movaps   xmm0, xmm1
0000000142ce6238  0f598c2480000000     mulps    xmm1, xmmword ptr [rsp + 0x80]
0000000142ce6240  410f59c2             mulps    xmm0, xmm10
0000000142ce6244  0f5ce1               subps    xmm4, xmm1
0000000142ce6247  0f5ce8               subps    xmm5, xmm0
0000000142ce624a  0f28cc               movaps   xmm1, xmm4
0000000142ce624d  0f1525ace72900       unpckhps xmm4, xmmword ptr [rip + 0x29e7ac]
0000000142ce6254  0f140da5e72900       unpcklps xmm1, xmmword ptr [rip + 0x29e7a5]
0000000142ce625b  0f28d5               movaps   xmm2, xmm5
0000000142ce625e  0f15eb               unpckhps xmm5, xmm3
0000000142ce6261  0f14d3               unpcklps xmm2, xmm3
0000000142ce6264  0f28c2               movaps   xmm0, xmm2
0000000142ce6267  0fc6d1ee             shufps   xmm2, xmm1, 0xee
0000000142ce626b  0fc6c144             shufps   xmm0, xmm1, 0x44
0000000142ce626f  410f1104f3           movups   xmmword ptr [r11 + rsi*8], xmm0
0000000142ce6274  0f28c5               movaps   xmm0, xmm5
0000000142ce6277  498b8610010000       mov      rax, qword ptr [r14 + 0x110]
0000000142ce627e  0fc6c444             shufps   xmm0, xmm4, 0x44
0000000142ce6282  0fc6ecee             shufps   xmm5, xmm4, 0xee
0000000142ce6286  0f1114f8             movups   xmmword ptr [rax + rdi*8], xmm2
0000000142ce628a  498b8610010000       mov      rax, qword ptr [r14 + 0x110]
0000000142ce6291  0f1104d8             movups   xmmword ptr [rax + rbx*8], xmm0
0000000142ce6295  498b8610010000       mov      rax, qword ptr [r14 + 0x110]
0000000142ce629c  0f112ce8             movups   xmmword ptr [rax + rbp*8], xmm5
0000000142ce62a0  4c8d9c2480010000     lea      r11, [rsp + 0x180]
0000000142ce62a8  498b5b20             mov      rbx, qword ptr [r11 + 0x20]
0000000142ce62ac  498b6b28             mov      rbp, qword ptr [r11 + 0x28]
0000000142ce62b0  498b7330             mov      rsi, qword ptr [r11 + 0x30]
0000000142ce62b4  410f2873f0           movaps   xmm6, xmmword ptr [r11 - 0x10]
0000000142ce62b9  410f287be0           movaps   xmm7, xmmword ptr [r11 - 0x20]
0000000142ce62be  450f2843d0           movaps   xmm8, xmmword ptr [r11 - 0x30]
0000000142ce62c3  450f284bc0           movaps   xmm9, xmmword ptr [r11 - 0x40]
0000000142ce62c8  450f2853b0           movaps   xmm10, xmmword ptr [r11 - 0x50]
0000000142ce62cd  450f285ba0           movaps   xmm11, xmmword ptr [r11 - 0x60]
0000000142ce62d2  450f286390           movaps   xmm12, xmmword ptr [r11 - 0x70]
0000000142ce62d7  450f286b80           movaps   xmm13, xmmword ptr [r11 - 0x80]
0000000142ce62dc  450f28b370ffffff     movaps   xmm14, xmmword ptr [r11 - 0x90]
0000000142ce62e4  450f28bb60ffffff     movaps   xmm15, xmmword ptr [r11 - 0xa0]
0000000142ce62ec  498be3               mov      rsp, r11
0000000142ce62ef  415f                 pop      r15
0000000142ce62f1  415e                 pop      r14
0000000142ce62f3  5f                   pop      rdi
0000000142ce62f4  c3                   ret      
