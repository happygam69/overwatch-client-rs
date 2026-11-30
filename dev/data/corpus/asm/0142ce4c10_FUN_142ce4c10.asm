; 0x142ce4c10..0x142ce53ef linear .pdata disassembly
0000000142ce4c10  488bc4               mov      rax, rsp
0000000142ce4c13  48895808             mov      qword ptr [rax + 8], rbx
0000000142ce4c17  48896810             mov      qword ptr [rax + 0x10], rbp
0000000142ce4c1b  48897018             mov      qword ptr [rax + 0x18], rsi
0000000142ce4c1f  57                   push     rdi
0000000142ce4c20  4156                 push     r14
0000000142ce4c22  4157                 push     r15
0000000142ce4c24  4881ec50010000       sub      rsp, 0x150
0000000142ce4c2b  488b9910010000       mov      rbx, qword ptr [rcx + 0x110]
0000000142ce4c32  4d8bd8               mov      r11, r8
0000000142ce4c35  4c635204             movsxd   r10, dword ptr [rdx + 4]
0000000142ce4c39  4c8bf1               mov      r14, rcx
0000000142ce4c3c  488b4940             mov      rcx, qword ptr [rcx + 0x40]
0000000142ce4c40  4d8bf9               mov      r15, r9
0000000142ce4c43  4c630a               movsxd   r9, dword ptr [rdx]
0000000142ce4c46  498bf2               mov      rsi, r10
0000000142ce4c49  410f108880010000     movups   xmm1, xmmword ptr [r8 + 0x180]
0000000142ce4c51  4803f6               add      rsi, rsi
0000000142ce4c54  4c63420c             movsxd   r8, dword ptr [rdx + 0xc]
0000000142ce4c58  0f28c1               movaps   xmm0, xmm1
0000000142ce4c5b  0f2970d8             movaps   xmmword ptr [rax - 0x28], xmm6
0000000142ce4c5f  498be9               mov      rbp, r9
0000000142ce4c62  0f2978c8             movaps   xmmword ptr [rax - 0x38], xmm7
0000000142ce4c66  440f2940b8           movaps   xmmword ptr [rax - 0x48], xmm8
0000000142ce4c6b  440f2948a8           movaps   xmmword ptr [rax - 0x58], xmm9
0000000142ce4c70  440f295098           movaps   xmmword ptr [rax - 0x68], xmm10
0000000142ce4c75  440f295888           movaps   xmmword ptr [rax - 0x78], xmm11
0000000142ce4c7a  440f29a078ffffff     movaps   xmmword ptr [rax - 0x88], xmm12
0000000142ce4c82  440f29a868ffffff     movaps   xmmword ptr [rax - 0x98], xmm13
0000000142ce4c8a  440f29b058ffffff     movaps   xmmword ptr [rax - 0xa8], xmm14
0000000142ce4c92  440f29b848ffffff     movaps   xmmword ptr [rax - 0xb8], xmm15
0000000142ce4c9a  4803ed               add      rbp, rbp
0000000142ce4c9d  0f101cf3             movups   xmm3, xmmword ptr [rbx + rsi*8]
0000000142ce4ca1  48634208             movsxd   rax, dword ptr [rdx + 8]
0000000142ce4ca5  498bd0               mov      rdx, r8
0000000142ce4ca8  450f10a300010000     movups   xmm12, xmmword ptr [r11 + 0x100]
0000000142ce4cb0  488bf8               mov      rdi, rax
0000000142ce4cb3  0f102ceb             movups   xmm5, xmmword ptr [rbx + rbp*8]
0000000142ce4cb7  4803ff               add      rdi, rdi
0000000142ce4cba  450f109b20010000     movups   xmm11, xmmword ptr [r11 + 0x120]
0000000142ce4cc2  0f28e5               movaps   xmm4, xmm5
0000000142ce4cc5  480fbf0441           movsx    rax, word ptr [rcx + rax*2]
0000000142ce4cca  4803d2               add      rdx, rdx
0000000142ce4ccd  450f109330010000     movups   xmm10, xmmword ptr [r11 + 0x130]
0000000142ce4cd5  4803c0               add      rax, rax
0000000142ce4cd8  0f1424fb             unpcklps xmm4, xmmword ptr [rbx + rdi*8]
0000000142ce4cdc  410f28fc             movaps   xmm7, xmm12
0000000142ce4ce0  0f152cfb             unpckhps xmm5, xmmword ptr [rbx + rdi*8]
0000000142ce4ce4  0f28f4               movaps   xmm6, xmm4
0000000142ce4ce7  0fc6c1aa             shufps   xmm0, xmm1, 0xaa
0000000142ce4ceb  450f28cc             movaps   xmm9, xmm12
0000000142ce4cef  0f1014c3             movups   xmm2, xmmword ptr [rbx + rax*8]
0000000142ce4cf3  4a0fbf0451           movsx    rax, word ptr [rcx + r10*2]
0000000142ce4cf8  4803c0               add      rax, rax
0000000142ce4cfb  0f298424a0000000     movaps   xmmword ptr [rsp + 0xa0], xmm0
0000000142ce4d03  0f28c3               movaps   xmm0, xmm3
0000000142ce4d06  410fc6fc00           shufps   xmm7, xmm12, 0
0000000142ce4d0b  0f1404d3             unpcklps xmm0, xmmword ptr [rbx + rdx*8]
0000000142ce4d0f  0f151cd3             unpckhps xmm3, xmmword ptr [rbx + rdx*8]
0000000142ce4d13  0f14eb               unpcklps xmm5, xmm3
0000000142ce4d16  0f101cc3             movups   xmm3, xmmword ptr [rbx + rax*8]
0000000142ce4d1a  4a0fbf0449           movsx    rax, word ptr [rcx + r9*2]
0000000142ce4d1f  0f15e0               unpckhps xmm4, xmm0
0000000142ce4d22  4803c0               add      rax, rax
0000000142ce4d25  0f14f0               unpcklps xmm6, xmm0
0000000142ce4d28  0f28c3               movaps   xmm0, xmm3
0000000142ce4d2b  0f29642440           movaps   xmmword ptr [rsp + 0x40], xmm4
0000000142ce4d30  410f28e2             movaps   xmm4, xmm10
0000000142ce4d34  0f296c2450           movaps   xmmword ptr [rsp + 0x50], xmm5
0000000142ce4d39  410f28eb             movaps   xmm5, xmm11
0000000142ce4d3d  440f103cc3           movups   xmm15, xmmword ptr [rbx + rax*8]
0000000142ce4d42  4a0fbf0441           movsx    rax, word ptr [rcx + r8*2]
0000000142ce4d47  450f28f7             movaps   xmm14, xmm15
0000000142ce4d4b  440f14f2             unpcklps xmm14, xmm2
0000000142ce4d4f  4803c0               add      rax, rax
0000000142ce4d52  440f15fa             unpckhps xmm15, xmm2
0000000142ce4d56  450f28ee             movaps   xmm13, xmm14
0000000142ce4d5a  410f109310010000     movups   xmm2, xmmword ptr [r11 + 0x110]
0000000142ce4d62  0f28ca               movaps   xmm1, xmm2
0000000142ce4d65  0f29742430           movaps   xmmword ptr [rsp + 0x30], xmm6
0000000142ce4d6a  0f1404c3             unpcklps xmm0, xmmword ptr [rbx + rax*8]
0000000142ce4d6e  0f151cc3             unpckhps xmm3, xmmword ptr [rbx + rax*8]
0000000142ce4d72  0fc6ca00             shufps   xmm1, xmm2, 0
0000000142ce4d76  0f298c2480000000     movaps   xmmword ptr [rsp + 0x80], xmm1
0000000142ce4d7e  440f14e8             unpcklps xmm13, xmm0
0000000142ce4d82  440f15f0             unpckhps xmm14, xmm0
0000000142ce4d86  440f14fb             unpcklps xmm15, xmm3
0000000142ce4d8a  410fc6eb00           shufps   xmm5, xmm11, 0
0000000142ce4d8f  410fc6e200           shufps   xmm4, xmm10, 0
0000000142ce4d94  0f594c2440           mulps    xmm1, xmmword ptr [rsp + 0x40]
0000000142ce4d99  0f28c2               movaps   xmm0, xmm2
0000000142ce4d9c  0fc6c255             shufps   xmm0, xmm2, 0x55
0000000142ce4da0  450f28c3             movaps   xmm8, xmm11
0000000142ce4da4  0f29442460           movaps   xmmword ptr [rsp + 0x60], xmm0
0000000142ce4da9  410f28f2             movaps   xmm6, xmm10
0000000142ce4dad  410f108370010000     movups   xmm0, xmmword ptr [r11 + 0x170]
0000000142ce4db5  0f28d8               movaps   xmm3, xmm0
0000000142ce4db8  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000142ce4dbc  0fc6d855             shufps   xmm3, xmm0, 0x55
0000000142ce4dc0  0f29542470           movaps   xmmword ptr [rsp + 0x70], xmm2
0000000142ce4dc5  0f28d0               movaps   xmm2, xmm0
0000000142ce4dc8  0fc6d000             shufps   xmm2, xmm0, 0
0000000142ce4dcc  0fc6c0aa             shufps   xmm0, xmm0, 0xaa
0000000142ce4dd0  0f29842490000000     movaps   xmmword ptr [rsp + 0x90], xmm0
0000000142ce4dd8  0f28c7               movaps   xmm0, xmm7
0000000142ce4ddb  0f59442430           mulps    xmm0, xmmword ptr [rsp + 0x30]
0000000142ce4de0  450fc6cc55           shufps   xmm9, xmm12, 0x55
0000000142ce4de5  450fc6c355           shufps   xmm8, xmm11, 0x55
0000000142ce4dea  410f59fd             mulps    xmm7, xmm13
0000000142ce4dee  0f58c8               addps    xmm1, xmm0
0000000142ce4df1  410fc6f255           shufps   xmm6, xmm10, 0x55
0000000142ce4df6  450fc6e4aa           shufps   xmm12, xmm12, 0xaa
0000000142ce4dfb  450fc6dbaa           shufps   xmm11, xmm11, 0xaa
0000000142ce4e00  450fc6d2aa           shufps   xmm10, xmm10, 0xaa
0000000142ce4e05  0f290c24             movaps   xmmword ptr [rsp], xmm1
0000000142ce4e09  0f28cd               movaps   xmm1, xmm5
0000000142ce4e0c  0f594c2450           mulps    xmm1, xmmword ptr [rsp + 0x50]
0000000142ce4e11  0f280424             movaps   xmm0, xmmword ptr [rsp]
0000000142ce4e15  410f59ef             mulps    xmm5, xmm15
0000000142ce4e19  0f58c1               addps    xmm0, xmm1
0000000142ce4e1c  0f284c2460           movaps   xmm1, xmmword ptr [rsp + 0x60]
0000000142ce4e21  0f594c2440           mulps    xmm1, xmmword ptr [rsp + 0x40]
0000000142ce4e26  0f58c4               addps    xmm0, xmm4
0000000142ce4e29  0f59c2               mulps    xmm0, xmm2
0000000142ce4e2c  0f290424             movaps   xmmword ptr [rsp], xmm0
0000000142ce4e30  410f28c1             movaps   xmm0, xmm9
0000000142ce4e34  0f59442430           mulps    xmm0, xmmword ptr [rsp + 0x30]
0000000142ce4e39  450f59cd             mulps    xmm9, xmm13
0000000142ce4e3d  0f58c8               addps    xmm1, xmm0
0000000142ce4e40  0f294c2410           movaps   xmmword ptr [rsp + 0x10], xmm1
0000000142ce4e45  410f28c8             movaps   xmm1, xmm8
0000000142ce4e49  0f594c2450           mulps    xmm1, xmmword ptr [rsp + 0x50]
0000000142ce4e4e  0f28442410           movaps   xmm0, xmmword ptr [rsp + 0x10]
0000000142ce4e53  450f59c7             mulps    xmm8, xmm15
0000000142ce4e57  0f58c1               addps    xmm0, xmm1
0000000142ce4e5a  0f284c2470           movaps   xmm1, xmmword ptr [rsp + 0x70]
0000000142ce4e5f  0f594c2440           mulps    xmm1, xmmword ptr [rsp + 0x40]
0000000142ce4e64  0f58c6               addps    xmm0, xmm6
0000000142ce4e67  0f59c3               mulps    xmm0, xmm3
0000000142ce4e6a  0f29442410           movaps   xmmword ptr [rsp + 0x10], xmm0
0000000142ce4e6f  410f28c4             movaps   xmm0, xmm12
0000000142ce4e73  0f59442430           mulps    xmm0, xmmword ptr [rsp + 0x30]
0000000142ce4e78  450f59e5             mulps    xmm12, xmm13
0000000142ce4e7c  0f58c8               addps    xmm1, xmm0
0000000142ce4e7f  0f294c2420           movaps   xmmword ptr [rsp + 0x20], xmm1
0000000142ce4e84  410f28cb             movaps   xmm1, xmm11
0000000142ce4e88  0f28442420           movaps   xmm0, xmmword ptr [rsp + 0x20]
0000000142ce4e8d  0f594c2450           mulps    xmm1, xmmword ptr [rsp + 0x50]
0000000142ce4e92  450f59df             mulps    xmm11, xmm15
0000000142ce4e96  0f58c1               addps    xmm0, xmm1
0000000142ce4e99  410f58c2             addps    xmm0, xmm10
0000000142ce4e9d  0f59842490000000     mulps    xmm0, xmmword ptr [rsp + 0x90]
0000000142ce4ea5  0f29442420           movaps   xmmword ptr [rsp + 0x20], xmm0
0000000142ce4eaa  0f28842480000000     movaps   xmm0, xmmword ptr [rsp + 0x80]
0000000142ce4eb2  410f59c6             mulps    xmm0, xmm14
0000000142ce4eb6  0f58c7               addps    xmm0, xmm7
0000000142ce4eb9  0f28f8               movaps   xmm7, xmm0
0000000142ce4ebc  0f29842480000000     movaps   xmmword ptr [rsp + 0x80], xmm0
0000000142ce4ec4  0f58fd               addps    xmm7, xmm5
0000000142ce4ec7  0f286c2470           movaps   xmm5, xmmword ptr [rsp + 0x70]
0000000142ce4ecc  410f59ee             mulps    xmm5, xmm14
0000000142ce4ed0  0f58fc               addps    xmm7, xmm4
0000000142ce4ed3  0f28642460           movaps   xmm4, xmmword ptr [rsp + 0x60]
0000000142ce4ed8  410f59e6             mulps    xmm4, xmm14
0000000142ce4edc  410f58ec             addps    xmm5, xmm12
0000000142ce4ee0  0f59fa               mulps    xmm7, xmm2
0000000142ce4ee3  410f58e1             addps    xmm4, xmm9
0000000142ce4ee7  410f58e0             addps    xmm4, xmm8
0000000142ce4eeb  0f58e6               addps    xmm4, xmm6
0000000142ce4eee  0f59e3               mulps    xmm4, xmm3
0000000142ce4ef1  450f108390010000     movups   xmm8, xmmword ptr [r11 + 0x190]
0000000142ce4ef9  410f58eb             addps    xmm5, xmm11
0000000142ce4efd  0f28b424a0000000     movaps   xmm6, xmmword ptr [rsp + 0xa0]
0000000142ce4f05  0f28c4               movaps   xmm0, xmm4
0000000142ce4f08  660f6f1d90c82900     movdqa   xmm3, xmmword ptr [rip + 0x29c890]
0000000142ce4f10  440f280c24           movaps   xmm9, xmmword ptr [rsp]
0000000142ce4f15  0f57de               xorps    xmm3, xmm6
0000000142ce4f18  440f285c2410         movaps   xmm11, xmmword ptr [rsp + 0x10]
0000000142ce4f1e  440f28642420         movaps   xmm12, xmmword ptr [rsp + 0x20]
0000000142ce4f24  410f58ea             addps    xmm5, xmm10
0000000142ce4f28  0f59c4               mulps    xmm0, xmm4
0000000142ce4f2b  0f59ac2490000000     mulps    xmm5, xmmword ptr [rsp + 0x90]
0000000142ce4f33  0f28d5               movaps   xmm2, xmm5
0000000142ce4f36  0f59d5               mulps    xmm2, xmm5
0000000142ce4f39  0f58d0               addps    xmm2, xmm0
0000000142ce4f3c  0f28c2               movaps   xmm0, xmm2
0000000142ce4f3f  0f58055a819000       addps    xmm0, xmmword ptr [rip + 0x90815a]
0000000142ce4f46  0f52c8               rsqrtps  xmm1, xmm0
0000000142ce4f49  410f28c0             movaps   xmm0, xmm8
0000000142ce4f4d  410fc6c055           shufps   xmm0, xmm8, 0x55
0000000142ce4f52  0f59ca               mulps    xmm1, xmm2
0000000142ce4f55  450fc6c000           shufps   xmm8, xmm8, 0
0000000142ce4f5a  0f59c8               mulps    xmm1, xmm0
0000000142ce4f5d  0f58cf               addps    xmm1, xmm7
0000000142ce4f60  0f5dce               minps    xmm1, xmm6
0000000142ce4f63  0f5fd9               maxps    xmm3, xmm1
0000000142ce4f66  0f5cfb               subps    xmm7, xmm3
0000000142ce4f69  0f28c7               movaps   xmm0, xmm7
0000000142ce4f6c  0f59c7               mulps    xmm0, xmm7
0000000142ce4f6f  0f58c2               addps    xmm0, xmm2
0000000142ce4f72  410f28d1             movaps   xmm2, xmm9
0000000142ce4f76  0f5cd3               subps    xmm2, xmm3
0000000142ce4f79  0f58de               addps    xmm3, xmm6
0000000142ce4f7c  0f58051d819000       addps    xmm0, xmmword ptr [rip + 0x90811d]
0000000142ce4f83  440f59c3             mulps    xmm8, xmm3
0000000142ce4f87  440f52d0             rsqrtps  xmm10, xmm0
0000000142ce4f8b  450f28ea             movaps   xmm13, xmm10
0000000142ce4f8f  440f59ef             mulps    xmm13, xmm7
0000000142ce4f93  410f28fa             movaps   xmm7, xmm10
0000000142ce4f97  0f59fc               mulps    xmm7, xmm4
0000000142ce4f9a  440f59d5             mulps    xmm10, xmm5
0000000142ce4f9e  410f59d5             mulps    xmm2, xmm13
0000000142ce4fa2  0f28c7               movaps   xmm0, xmm7
0000000142ce4fa5  410f59c3             mulps    xmm0, xmm11
0000000142ce4fa9  410f28ca             movaps   xmm1, xmm10
0000000142ce4fad  410f59cc             mulps    xmm1, xmm12
0000000142ce4fb1  0f58d0               addps    xmm2, xmm0
0000000142ce4fb4  0f58d1               addps    xmm2, xmm1
0000000142ce4fb7  410f108b80010000     movups   xmm1, xmmword ptr [r11 + 0x180]
0000000142ce4fbf  0f28c1               movaps   xmm0, xmm1
0000000142ce4fc2  0fc6c100             shufps   xmm0, xmm1, 0
0000000142ce4fc6  0f280d33fa2900       movaps   xmm1, xmmword ptr [rip + 0x29fa33]
0000000142ce4fcd  440f58c0             addps    xmm8, xmm0
0000000142ce4fd1  0f28c1               movaps   xmm0, xmm1
0000000142ce4fd4  410f5cd0             subps    xmm2, xmm8
0000000142ce4fd8  0fc2c201             cmpltps  xmm0, xmm2
0000000142ce4fdc  0f50c0               movmskps eax, xmm0
0000000142ce4fdf  83f80f               cmp      eax, 0xf
0000000142ce4fe2  0f84b2030000         je       0x142ce539a
0000000142ce4fe8  410f109b60010000     movups   xmm3, xmmword ptr [r11 + 0x160]
0000000142ce4ff0  410f10b3c0000000     movups   xmm6, xmmword ptr [r11 + 0xc0]
0000000142ce4ff8  410f10a3f0000000     movups   xmm4, xmmword ptr [r11 + 0xf0]
0000000142ce5000  0f28ee               movaps   xmm5, xmm6
0000000142ce5003  450f108390000000     movups   xmm8, xmmword ptr [r11 + 0x90]
0000000142ce500b  0f5dd1               minps    xmm2, xmm1
0000000142ce500e  0fc6ee55             shufps   xmm5, xmm6, 0x55
0000000142ce5012  0f28cb               movaps   xmm1, xmm3
0000000142ce5015  0fc6cb00             shufps   xmm1, xmm3, 0
0000000142ce5019  0f28c2               movaps   xmm0, xmm2
0000000142ce501c  410f59c5             mulps    xmm0, xmm13
0000000142ce5020  440f5cc8             subps    xmm9, xmm0
0000000142ce5024  0f28c2               movaps   xmm0, xmm2
0000000142ce5027  0f59c7               mulps    xmm0, xmm7
0000000142ce502a  0f28fe               movaps   xmm7, xmm6
0000000142ce502d  0fc6fe00             shufps   xmm7, xmm6, 0
0000000142ce5031  410f59d2             mulps    xmm2, xmm10
0000000142ce5035  450f109380000000     movups   xmm10, xmmword ptr [r11 + 0x80]
0000000142ce503d  440f5cd8             subps    xmm11, xmm0
0000000142ce5041  440f59c9             mulps    xmm9, xmm1
0000000142ce5045  0f28cb               movaps   xmm1, xmm3
0000000142ce5048  0fc6cb55             shufps   xmm1, xmm3, 0x55
0000000142ce504c  440f5ce2             subps    xmm12, xmm2
0000000142ce5050  410f1093d0000000     movups   xmm2, xmmword ptr [r11 + 0xd0]
0000000142ce5058  440f59d9             mulps    xmm11, xmm1
0000000142ce505c  0f28c2               movaps   xmm0, xmm2
0000000142ce505f  0fc6c200             shufps   xmm0, xmm2, 0
0000000142ce5063  0fc6dbaa             shufps   xmm3, xmm3, 0xaa
0000000142ce5067  440f59e3             mulps    xmm12, xmm3
0000000142ce506b  410f109be0000000     movups   xmm3, xmmword ptr [r11 + 0xe0]
0000000142ce5073  410f59c3             mulps    xmm0, xmm11
0000000142ce5077  0f28cb               movaps   xmm1, xmm3
0000000142ce507a  0fc6cb00             shufps   xmm1, xmm3, 0
0000000142ce507e  410f59cc             mulps    xmm1, xmm12
0000000142ce5082  0fc6f6aa             shufps   xmm6, xmm6, 0xaa
0000000142ce5086  410f59f9             mulps    xmm7, xmm9
0000000142ce508a  410f59e9             mulps    xmm5, xmm9
0000000142ce508e  410f59f1             mulps    xmm6, xmm9
0000000142ce5092  0f58f8               addps    xmm7, xmm0
0000000142ce5095  440f290c24           movaps   xmmword ptr [rsp], xmm9
0000000142ce509a  0f28c4               movaps   xmm0, xmm4
0000000142ce509d  440f295c2410         movaps   xmmword ptr [rsp + 0x10], xmm11
0000000142ce50a3  0fc6c400             shufps   xmm0, xmm4, 0
0000000142ce50a7  440f29642420         movaps   xmmword ptr [rsp + 0x20], xmm12
0000000142ce50ad  0f58f9               addps    xmm7, xmm1
0000000142ce50b0  0f28cb               movaps   xmm1, xmm3
0000000142ce50b3  0fc6cb55             shufps   xmm1, xmm3, 0x55
0000000142ce50b7  410f59cc             mulps    xmm1, xmm12
0000000142ce50bb  0fc6dbaa             shufps   xmm3, xmm3, 0xaa
0000000142ce50bf  0f58f8               addps    xmm7, xmm0
0000000142ce50c2  410f59dc             mulps    xmm3, xmm12
0000000142ce50c6  0f28c2               movaps   xmm0, xmm2
0000000142ce50c9  0fc6c255             shufps   xmm0, xmm2, 0x55
0000000142ce50cd  410f59c3             mulps    xmm0, xmm11
0000000142ce50d1  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000142ce50d5  440f28ff             movaps   xmm15, xmm7
0000000142ce50d9  440f5c7c2430         subps    xmm15, xmmword ptr [rsp + 0x30]
0000000142ce50df  410f59d3             mulps    xmm2, xmm11
0000000142ce50e3  0f58e8               addps    xmm5, xmm0
0000000142ce50e6  0f29bc2490000000     movaps   xmmword ptr [rsp + 0x90], xmm7
0000000142ce50ee  0f28c4               movaps   xmm0, xmm4
0000000142ce50f1  0fc6c455             shufps   xmm0, xmm4, 0x55
0000000142ce50f5  0f58f2               addps    xmm6, xmm2
0000000142ce50f8  0fc6e4aa             shufps   xmm4, xmm4, 0xaa
0000000142ce50fc  0f58e9               addps    xmm5, xmm1
0000000142ce50ff  0f58f3               addps    xmm6, xmm3
0000000142ce5102  0f58e8               addps    xmm5, xmm0
0000000142ce5105  410f28c7             movaps   xmm0, xmm15
0000000142ce5109  410f59c7             mulps    xmm0, xmm15
0000000142ce510d  0f58f4               addps    xmm6, xmm4
0000000142ce5110  440f28ed             movaps   xmm13, xmm5
0000000142ce5114  0f29ac24a0000000     movaps   xmmword ptr [rsp + 0xa0], xmm5
0000000142ce511c  440f5c6c2440         subps    xmm13, xmmword ptr [rsp + 0x40]
0000000142ce5122  440f28f6             movaps   xmm14, xmm6
0000000142ce5126  0f29742460           movaps   xmmword ptr [rsp + 0x60], xmm6
0000000142ce512b  440f5c742450         subps    xmm14, xmmword ptr [rsp + 0x50]
0000000142ce5131  410f28d5             movaps   xmm2, xmm13
0000000142ce5135  410f59d5             mulps    xmm2, xmm13
0000000142ce5139  410f28ce             movaps   xmm1, xmm14
0000000142ce513d  410f59ce             mulps    xmm1, xmm14
0000000142ce5141  0f58d0               addps    xmm2, xmm0
0000000142ce5144  498b8618010000       mov      rax, qword ptr [r14 + 0x118]
0000000142ce514b  0f58d1               addps    xmm2, xmm1
0000000142ce514e  410f28c0             movaps   xmm0, xmm8
0000000142ce5152  450fc6d200           shufps   xmm10, xmm10, 0
0000000142ce5157  440f591424           mulps    xmm10, xmmword ptr [rsp]
0000000142ce515c  0f103ce8             movups   xmm7, xmmword ptr [rax + rbp*8]
0000000142ce5160  0f5815397f9000       addps    xmm2, xmmword ptr [rip + 0x907f39]
0000000142ce5167  0f1034f0             movups   xmm6, xmmword ptr [rax + rsi*8]
0000000142ce516b  0f28df               movaps   xmm3, xmm7
0000000142ce516e  0f141cf8             unpcklps xmm3, xmmword ptr [rax + rdi*8]
0000000142ce5172  0f153cf8             unpckhps xmm7, xmmword ptr [rax + rdi*8]
0000000142ce5176  410fc6c000           shufps   xmm0, xmm8, 0
0000000142ce517b  0f59442410           mulps    xmm0, xmmword ptr [rsp + 0x10]
0000000142ce5180  440f52da             rsqrtps  xmm11, xmm2
0000000142ce5184  0f28d6               movaps   xmm2, xmm6
0000000142ce5187  0f1414d0             unpcklps xmm2, xmmword ptr [rax + rdx*8]
0000000142ce518b  440f58d0             addps    xmm10, xmm0
0000000142ce518f  410f1083a0000000     movups   xmm0, xmmword ptr [r11 + 0xa0]
0000000142ce5197  450f28cb             movaps   xmm9, xmm11
0000000142ce519b  0f1534d0             unpckhps xmm6, xmmword ptr [rax + rdx*8]
0000000142ce519f  0f28c8               movaps   xmm1, xmm0
0000000142ce51a2  0fc6c800             shufps   xmm1, xmm0, 0
0000000142ce51a6  450f28e3             movaps   xmm12, xmm11
0000000142ce51aa  0f594c2420           mulps    xmm1, xmmword ptr [rsp + 0x20]
0000000142ce51af  450f59cf             mulps    xmm9, xmm15
0000000142ce51b3  450f59e5             mulps    xmm12, xmm13
0000000142ce51b7  440f58d1             addps    xmm10, xmm1
0000000142ce51bb  0f14fe               unpcklps xmm7, xmm6
0000000142ce51be  410f108bb0000000     movups   xmm1, xmmword ptr [r11 + 0xb0]
0000000142ce51c6  0f28c1               movaps   xmm0, xmm1
0000000142ce51c9  450f59de             mulps    xmm11, xmm14
0000000142ce51cd  0fc6c100             shufps   xmm0, xmm1, 0
0000000142ce51d1  0f28cb               movaps   xmm1, xmm3
0000000142ce51d4  440f58d0             addps    xmm10, xmm0
0000000142ce51d8  0f14ca               unpcklps xmm1, xmm2
0000000142ce51db  410f108380000000     movups   xmm0, xmmword ptr [r11 + 0x80]
0000000142ce51e3  440f28c0             movaps   xmm8, xmm0
0000000142ce51e7  0f15da               unpckhps xmm3, xmm2
0000000142ce51ea  440fc6c055           shufps   xmm8, xmm0, 0x55
0000000142ce51ef  440f590424           mulps    xmm8, xmmword ptr [rsp]
0000000142ce51f4  440f5cd1             subps    xmm10, xmm1
0000000142ce51f8  410f108b90000000     movups   xmm1, xmmword ptr [r11 + 0x90]
0000000142ce5200  0f28c1               movaps   xmm0, xmm1
0000000142ce5203  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142ce5207  0f59442410           mulps    xmm0, xmmword ptr [rsp + 0x10]
0000000142ce520c  440f58c0             addps    xmm8, xmm0
0000000142ce5210  410f1083a0000000     movups   xmm0, xmmword ptr [r11 + 0xa0]
0000000142ce5218  0f28c8               movaps   xmm1, xmm0
0000000142ce521b  0fc6c855             shufps   xmm1, xmm0, 0x55
0000000142ce521f  0f594c2420           mulps    xmm1, xmmword ptr [rsp + 0x20]
0000000142ce5224  440f58c1             addps    xmm8, xmm1
0000000142ce5228  410f108bb0000000     movups   xmm1, xmmword ptr [r11 + 0xb0]
0000000142ce5230  0f28c1               movaps   xmm0, xmm1
0000000142ce5233  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142ce5237  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142ce523b  440f58c0             addps    xmm8, xmm0
0000000142ce523f  410f108390000000     movups   xmm0, xmmword ptr [r11 + 0x90]
0000000142ce5247  0fc6c0aa             shufps   xmm0, xmm0, 0xaa
0000000142ce524b  0f59442410           mulps    xmm0, xmmword ptr [rsp + 0x10]
0000000142ce5250  440f5cc3             subps    xmm8, xmm3
0000000142ce5254  410f109b80000000     movups   xmm3, xmmword ptr [r11 + 0x80]
0000000142ce525c  0fc6dbaa             shufps   xmm3, xmm3, 0xaa
0000000142ce5260  0f591c24             mulps    xmm3, xmmword ptr [rsp]
0000000142ce5264  410f28d0             movaps   xmm2, xmm8
0000000142ce5268  410f59d4             mulps    xmm2, xmm12
0000000142ce526c  0f58d8               addps    xmm3, xmm0
0000000142ce526f  410f1083a0000000     movups   xmm0, xmmword ptr [r11 + 0xa0]
0000000142ce5277  0fc6c0aa             shufps   xmm0, xmm0, 0xaa
0000000142ce527b  0f59442420           mulps    xmm0, xmmword ptr [rsp + 0x20]
0000000142ce5280  0f58d8               addps    xmm3, xmm0
0000000142ce5283  410f28c2             movaps   xmm0, xmm10
0000000142ce5287  410f59c1             mulps    xmm0, xmm9
0000000142ce528b  0f58d9               addps    xmm3, xmm1
0000000142ce528e  0f58d0               addps    xmm2, xmm0
0000000142ce5291  0f5cdf               subps    xmm3, xmm7
0000000142ce5294  0f28cb               movaps   xmm1, xmm3
0000000142ce5297  410f59cb             mulps    xmm1, xmm11
0000000142ce529b  0f58d1               addps    xmm2, xmm1
0000000142ce529e  0f28c2               movaps   xmm0, xmm2
0000000142ce52a1  410f59c1             mulps    xmm0, xmm9
0000000142ce52a5  440f5cd0             subps    xmm10, xmm0
0000000142ce52a9  0f28642460           movaps   xmm4, xmmword ptr [rsp + 0x60]
0000000142ce52ae  0f28c2               movaps   xmm0, xmm2
0000000142ce52b1  410f59c4             mulps    xmm0, xmm12
0000000142ce52b5  410f59d3             mulps    xmm2, xmm11
0000000142ce52b9  450f59e5             mulps    xmm12, xmm13
0000000142ce52bd  440f5cc0             subps    xmm8, xmm0
0000000142ce52c1  450f59cf             mulps    xmm9, xmm15
0000000142ce52c5  0f5cda               subps    xmm3, xmm2
0000000142ce52c8  450f59de             mulps    xmm11, xmm14
0000000142ce52cc  410f28c2             movaps   xmm0, xmm10
0000000142ce52d0  410f59c2             mulps    xmm0, xmm10
0000000142ce52d4  450f58e1             addps    xmm12, xmm9
0000000142ce52d8  0f28cb               movaps   xmm1, xmm3
0000000142ce52db  0f295c2470           movaps   xmmword ptr [rsp + 0x70], xmm3
0000000142ce52e0  0f59cb               mulps    xmm1, xmm3
0000000142ce52e3  410f28d0             movaps   xmm2, xmm8
0000000142ce52e7  410f59d0             mulps    xmm2, xmm8
0000000142ce52eb  0f28dd               movaps   xmm3, xmm5
0000000142ce52ee  0f28ac2490000000     movaps   xmm5, xmmword ptr [rsp + 0x90]
0000000142ce52f6  450f58e3             addps    xmm12, xmm11
0000000142ce52fa  0f58d0               addps    xmm2, xmm0
0000000142ce52fd  410f108380010000     movups   xmm0, xmmword ptr [r11 + 0x180]
0000000142ce5305  0fc6c0ff             shufps   xmm0, xmm0, 0xff
0000000142ce5309  410f5907             mulps    xmm0, xmmword ptr [r15]
0000000142ce530d  0f58d1               addps    xmm2, xmm1
0000000142ce5310  440f59e0             mulps    xmm12, xmm0
0000000142ce5314  0f5815857d9000       addps    xmm2, xmmword ptr [rip + 0x907d85]
0000000142ce531b  0f52ca               rsqrtps  xmm1, xmm2
0000000142ce531e  410f59cc             mulps    xmm1, xmm12
0000000142ce5322  0f5d0df7593800       minps    xmm1, xmmword ptr [rip + 0x3859f7]
0000000142ce5329  0f28c1               movaps   xmm0, xmm1
0000000142ce532c  410f59c0             mulps    xmm0, xmm8
0000000142ce5330  0f5cd8               subps    xmm3, xmm0
0000000142ce5333  0f28c1               movaps   xmm0, xmm1
0000000142ce5336  0f594c2470           mulps    xmm1, xmmword ptr [rsp + 0x70]
0000000142ce533b  410f59c2             mulps    xmm0, xmm10
0000000142ce533f  0f5ce1               subps    xmm4, xmm1
0000000142ce5342  0f5ce8               subps    xmm5, xmm0
0000000142ce5345  0f28cc               movaps   xmm1, xmm4
0000000142ce5348  0f1525b1f62900       unpckhps xmm4, xmmword ptr [rip + 0x29f6b1]
0000000142ce534f  0f140daaf62900       unpcklps xmm1, xmmword ptr [rip + 0x29f6aa]
0000000142ce5356  0f28d5               movaps   xmm2, xmm5
0000000142ce5359  0f15eb               unpckhps xmm5, xmm3
0000000142ce535c  0f14d3               unpcklps xmm2, xmm3
0000000142ce535f  0f28c2               movaps   xmm0, xmm2
0000000142ce5362  0fc6d1ee             shufps   xmm2, xmm1, 0xee
0000000142ce5366  0fc6c144             shufps   xmm0, xmm1, 0x44
0000000142ce536a  0f1104eb             movups   xmmword ptr [rbx + rbp*8], xmm0
0000000142ce536e  0f28c5               movaps   xmm0, xmm5
0000000142ce5371  498b8610010000       mov      rax, qword ptr [r14 + 0x110]
0000000142ce5378  0fc6c444             shufps   xmm0, xmm4, 0x44
0000000142ce537c  0fc6ecee             shufps   xmm5, xmm4, 0xee
0000000142ce5380  0f1114f0             movups   xmmword ptr [rax + rsi*8], xmm2
0000000142ce5384  498b8610010000       mov      rax, qword ptr [r14 + 0x110]
0000000142ce538b  0f1104f8             movups   xmmword ptr [rax + rdi*8], xmm0
0000000142ce538f  498b8610010000       mov      rax, qword ptr [r14 + 0x110]
0000000142ce5396  0f112cd0             movups   xmmword ptr [rax + rdx*8], xmm5
0000000142ce539a  4c8d9c2450010000     lea      r11, [rsp + 0x150]
0000000142ce53a2  498b5b20             mov      rbx, qword ptr [r11 + 0x20]
0000000142ce53a6  498b6b28             mov      rbp, qword ptr [r11 + 0x28]
0000000142ce53aa  498b7330             mov      rsi, qword ptr [r11 + 0x30]
0000000142ce53ae  410f2873f0           movaps   xmm6, xmmword ptr [r11 - 0x10]
0000000142ce53b3  410f287be0           movaps   xmm7, xmmword ptr [r11 - 0x20]
0000000142ce53b8  450f2843d0           movaps   xmm8, xmmword ptr [r11 - 0x30]
0000000142ce53bd  450f284bc0           movaps   xmm9, xmmword ptr [r11 - 0x40]
0000000142ce53c2  450f2853b0           movaps   xmm10, xmmword ptr [r11 - 0x50]
0000000142ce53c7  450f285ba0           movaps   xmm11, xmmword ptr [r11 - 0x60]
0000000142ce53cc  450f286390           movaps   xmm12, xmmword ptr [r11 - 0x70]
0000000142ce53d1  450f286b80           movaps   xmm13, xmmword ptr [r11 - 0x80]
0000000142ce53d6  450f28b370ffffff     movaps   xmm14, xmmword ptr [r11 - 0x90]
0000000142ce53de  450f28bb60ffffff     movaps   xmm15, xmmword ptr [r11 - 0xa0]
0000000142ce53e6  498be3               mov      rsp, r11
0000000142ce53e9  415f                 pop      r15
0000000142ce53eb  415e                 pop      r14
0000000142ce53ed  5f                   pop      rdi
0000000142ce53ee  c3                   ret      
