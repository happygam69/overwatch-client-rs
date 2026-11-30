; 0x142ce3e80..0x142ce486e linear .pdata disassembly
0000000142ce3e80  488bc4               mov      rax, rsp
0000000142ce3e83  48895820             mov      qword ptr [rax + 0x20], rbx
0000000142ce3e87  57                   push     rdi
0000000142ce3e88  4881ecd0000000       sub      rsp, 0xd0
0000000142ce3e8f  0f1002               movups   xmm0, xmmword ptr [rdx]
0000000142ce3e92  33db                 xor      ebx, ebx
0000000142ce3e94  498bf8               mov      rdi, r8
0000000142ce3e97  660f6f2d510d3c00     movdqa   xmm5, xmmword ptr [rip + 0x3c0d51]
0000000142ce3e9f  4c8bd9               mov      r11, rcx
0000000142ce3ea2  0f2970e8             movaps   xmmword ptr [rax - 0x18], xmm6
0000000142ce3ea6  448bd3               mov      r10d, ebx
0000000142ce3ea9  48896810             mov      qword ptr [rax + 0x10], rbp
0000000142ce3ead  0f2978d8             movaps   xmmword ptr [rax - 0x28], xmm7
0000000142ce3eb1  0f1181b0010000       movups   xmmword ptr [rcx + 0x1b0], xmm0
0000000142ce3eb8  0f104a10             movups   xmm1, xmmword ptr [rdx + 0x10]
0000000142ce3ebc  440f2940c8           movaps   xmmword ptr [rax - 0x38], xmm8
0000000142ce3ec1  440f2948b8           movaps   xmmword ptr [rax - 0x48], xmm9
0000000142ce3ec6  440f2950a8           movaps   xmmword ptr [rax - 0x58], xmm10
0000000142ce3ecb  66440f6f150c222a00   movdqa   xmm10, xmmword ptr [rip + 0x2a220c]
0000000142ce3ed4  0f1189c0010000       movups   xmmword ptr [rcx + 0x1c0], xmm1
0000000142ce3edb  0f104220             movups   xmm0, xmmword ptr [rdx + 0x20]
0000000142ce3edf  440f295898           movaps   xmmword ptr [rax - 0x68], xmm11
0000000142ce3ee4  66440f6f1d73ce4200   movdqa   xmm11, xmmword ptr [rip + 0x42ce73]
0000000142ce3eed  440f296088           movaps   xmmword ptr [rax - 0x78], xmm12
0000000142ce3ef2  66440f6f2575ce4200   movdqa   xmm12, xmmword ptr [rip + 0x42ce75]
0000000142ce3efb  0f1181d0010000       movups   xmmword ptr [rcx + 0x1d0], xmm0
0000000142ce3f02  0f1002               movups   xmm0, xmmword ptr [rdx]
0000000142ce3f05  0f1181e0010000       movups   xmmword ptr [rcx + 0x1e0], xmm0
0000000142ce3f0c  0f104a10             movups   xmm1, xmmword ptr [rdx + 0x10]
0000000142ce3f10  0f1189f0010000       movups   xmmword ptr [rcx + 0x1f0], xmm1
0000000142ce3f17  0f104220             movups   xmm0, xmmword ptr [rdx + 0x20]
0000000142ce3f1b  440f296c2450         movaps   xmmword ptr [rsp + 0x50], xmm13
0000000142ce3f21  440f29742440         movaps   xmmword ptr [rsp + 0x40], xmm14
0000000142ce3f27  440f297c2430         movaps   xmmword ptr [rsp + 0x30], xmm15
0000000142ce3f2d  66440f6f3dba232c00   movdqa   xmm15, xmmword ptr [rip + 0x2c23ba]
0000000142ce3f36  0f118100020000       movups   xmmword ptr [rcx + 0x200], xmm0
0000000142ce3f3d  663b99fa000000       cmp      bx, word ptr [rcx + 0xfa]
0000000142ce3f44  0f8d81020000         jge      0x142ce41cb
0000000142ce3f4a  440f282deed25b01     movaps   xmm13, xmmword ptr [rip + 0x15bd2ee]
0000000142ce3f52  448bcb               mov      r9d, ebx
0000000142ce3f55  66440f6f35f2cd4200   movdqa   xmm14, xmmword ptr [rip + 0x42cdf2]
0000000142ce3f5e  6690                 nop      
0000000142ce3f60  498b83d0000000       mov      rax, qword ptr [r11 + 0xd0]
0000000142ce3f67  490fbf0c01           movsx    rcx, word ptr [r9 + rax]
0000000142ce3f6c  83f9ff               cmp      ecx, -1
0000000142ce3f6f  0f843a020000         je       0x142ce41af
0000000142ce3f75  498b8360010000       mov      rax, qword ptr [r11 + 0x160]
0000000142ce3f7c  488d1449             lea      rdx, [rcx + rcx*2]
0000000142ce3f80  0f1007               movups   xmm0, xmmword ptr [rdi]
0000000142ce3f83  4803d2               add      rdx, rdx
0000000142ce3f86  4c8bc1               mov      r8, rcx
0000000142ce3f89  450f28cf             movaps   xmm9, xmm15
0000000142ce3f8d  49c1e006             shl      r8, 6
0000000142ce3f91  410f28e6             movaps   xmm4, xmm14
0000000142ce3f95  0f1104d0             movups   xmmword ptr [rax + rdx*8], xmm0
0000000142ce3f99  0f104f10             movups   xmm1, xmmword ptr [rdi + 0x10]
0000000142ce3f9d  0f114cd010           movups   xmmword ptr [rax + rdx*8 + 0x10], xmm1
0000000142ce3fa2  0f104720             movups   xmm0, xmmword ptr [rdi + 0x20]
0000000142ce3fa6  0f1144d020           movups   xmmword ptr [rax + rdx*8 + 0x20], xmm0
0000000142ce3fab  498b8368010000       mov      rax, qword ptr [r11 + 0x168]
0000000142ce3fb2  0f1007               movups   xmm0, xmmword ptr [rdi]
0000000142ce3fb5  0f1104d0             movups   xmmword ptr [rax + rdx*8], xmm0
0000000142ce3fb9  0f104f10             movups   xmm1, xmmword ptr [rdi + 0x10]
0000000142ce3fbd  0f114cd010           movups   xmmword ptr [rax + rdx*8 + 0x10], xmm1
0000000142ce3fc2  0f104720             movups   xmm0, xmmword ptr [rdi + 0x20]
0000000142ce3fc6  0f1144d020           movups   xmmword ptr [rax + rdx*8 + 0x20], xmm0
0000000142ce3fcb  498b8360010000       mov      rax, qword ptr [r11 + 0x160]
0000000142ce3fd2  0f1044d020           movups   xmm0, xmmword ptr [rax + rdx*8 + 0x20]
0000000142ce3fd7  410f5fc5             maxps    xmm0, xmm13
0000000142ce3fdb  0f1144d020           movups   xmmword ptr [rax + rdx*8 + 0x20], xmm0
0000000142ce3fe0  498b8368010000       mov      rax, qword ptr [r11 + 0x168]
0000000142ce3fe7  0f1044d020           movups   xmm0, xmmword ptr [rax + rdx*8 + 0x20]
0000000142ce3fec  410f5fc5             maxps    xmm0, xmm13
0000000142ce3ff0  0f1144d020           movups   xmmword ptr [rax + rdx*8 + 0x20], xmm0
0000000142ce3ff5  498b8370010000       mov      rax, qword ptr [r11 + 0x170]
0000000142ce3ffc  0f28052d6c7b00       movaps   xmm0, xmmword ptr [rip + 0x7b6c2d]
0000000142ce4003  420f110400           movups   xmmword ptr [rax + r8], xmm0
0000000142ce4008  0f280d316c7b00       movaps   xmm1, xmmword ptr [rip + 0x7b6c31]
0000000142ce400f  420f114c0010         movups   xmmword ptr [rax + r8 + 0x10], xmm1
0000000142ce4015  0f2805346c7b00       movaps   xmm0, xmmword ptr [rip + 0x7b6c34]
0000000142ce401c  420f11440020         movups   xmmword ptr [rax + r8 + 0x20], xmm0
0000000142ce4022  0f280d376c7b00       movaps   xmm1, xmmword ptr [rip + 0x7b6c37]
0000000142ce4029  420f114c0030         movups   xmmword ptr [rax + r8 + 0x30], xmm1
0000000142ce402f  498b83c8000000       mov      rax, qword ptr [r11 + 0xc8]
0000000142ce4036  498b8b68010000       mov      rcx, qword ptr [r11 + 0x168]
0000000142ce403d  0f5764d010           xorps    xmm4, xmmword ptr [rax + rdx*8 + 0x10]
0000000142ce4042  0f105cd110           movups   xmm3, xmmword ptr [rcx + rdx*8 + 0x10]
0000000142ce4047  0f28c4               movaps   xmm0, xmm4
0000000142ce404a  0f103cd0             movups   xmm7, xmmword ptr [rax + rdx*8]
0000000142ce404e  440f28c3             movaps   xmm8, xmm3
0000000142ce4052  440f5e4cd020         divps    xmm9, xmmword ptr [rax + rdx*8 + 0x20]
0000000142ce4058  0fc6c400             shufps   xmm0, xmm4, 0
0000000142ce405c  0f28cc               movaps   xmm1, xmm4
0000000142ce405f  440f594cd120         mulps    xmm9, xmmword ptr [rcx + rdx*8 + 0x20]
0000000142ce4065  0f28d3               movaps   xmm2, xmm3
0000000142ce4068  0fc6ccff             shufps   xmm1, xmm4, 0xff
0000000142ce406c  0f59cb               mulps    xmm1, xmm3
0000000142ce406f  440fc6c31b           shufps   xmm8, xmm3, 0x1b
0000000142ce4074  0fc6d34e             shufps   xmm2, xmm3, 0x4e
0000000142ce4078  450f57c4             xorps    xmm8, xmm12
0000000142ce407c  440f59c0             mulps    xmm8, xmm0
0000000142ce4080  410f57d3             xorps    xmm2, xmm11
0000000142ce4084  0f28c4               movaps   xmm0, xmm4
0000000142ce4087  0fc6dbb1             shufps   xmm3, xmm3, 0xb1
0000000142ce408b  0fc6c455             shufps   xmm0, xmm4, 0x55
0000000142ce408f  410f57da             xorps    xmm3, xmm10
0000000142ce4093  0f59d0               mulps    xmm2, xmm0
0000000142ce4096  440f58c1             addps    xmm8, xmm1
0000000142ce409a  0fc6e4aa             shufps   xmm4, xmm4, 0xaa
0000000142ce409e  0f59dc               mulps    xmm3, xmm4
0000000142ce40a1  0f28cf               movaps   xmm1, xmm7
0000000142ce40a4  0fc6cfc9             shufps   xmm1, xmm7, 0xc9
0000000142ce40a8  440f58c2             addps    xmm8, xmm2
0000000142ce40ac  440f58c3             addps    xmm8, xmm3
0000000142ce40b0  410f59c8             mulps    xmm1, xmm8
0000000142ce40b4  410f28d0             movaps   xmm2, xmm8
0000000142ce40b8  410fc6d0c9           shufps   xmm2, xmm8, 0xc9
0000000142ce40bd  410f28e0             movaps   xmm4, xmm8
0000000142ce40c1  0f28c2               movaps   xmm0, xmm2
0000000142ce40c4  410fc6e0ff           shufps   xmm4, xmm8, 0xff
0000000142ce40c9  0f59c7               mulps    xmm0, xmm7
0000000142ce40cc  0f5cc8               subps    xmm1, xmm0
0000000142ce40cf  0f28c4               movaps   xmm0, xmm4
0000000142ce40d2  0f59c7               mulps    xmm0, xmm7
0000000142ce40d5  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ce40d9  0f58c8               addps    xmm1, xmm0
0000000142ce40dc  0f28f1               movaps   xmm6, xmm1
0000000142ce40df  498b8378010000       mov      rax, qword ptr [r11 + 0x178]
0000000142ce40e6  410f28d8             movaps   xmm3, xmm8
0000000142ce40ea  0fc6f1c9             shufps   xmm6, xmm1, 0xc9
0000000142ce40ee  410f58d8             addps    xmm3, xmm8
0000000142ce40f2  0f59ca               mulps    xmm1, xmm2
0000000142ce40f5  410f28d0             movaps   xmm2, xmm8
0000000142ce40f9  410f59f0             mulps    xmm6, xmm8
0000000142ce40fd  0f59d3               mulps    xmm2, xmm3
0000000142ce4100  450fc6c0d0           shufps   xmm8, xmm8, 0xd0
0000000142ce4105  0f5cf1               subps    xmm6, xmm1
0000000142ce4108  0f28cb               movaps   xmm1, xmm3
0000000142ce410b  0fc6cbe6             shufps   xmm1, xmm3, 0xe6
0000000142ce410f  0f28c2               movaps   xmm0, xmm2
0000000142ce4112  410f59c8             mulps    xmm1, xmm8
0000000142ce4116  0fc6c2c1             shufps   xmm0, xmm2, 0xc1
0000000142ce411a  0f54051f0a3c00       andps    xmm0, xmmword ptr [rip + 0x3c0a1f]
0000000142ce4121  0f5ce8               subps    xmm5, xmm0
0000000142ce4124  0fc6d2da             shufps   xmm2, xmm2, 0xda
0000000142ce4128  0f5415110a3c00       andps    xmm2, xmmword ptr [rip + 0x3c0a11]
0000000142ce412f  0fc6f6c9             shufps   xmm6, xmm6, 0xc9
0000000142ce4133  0f58f6               addps    xmm6, xmm6
0000000142ce4136  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142ce413a  0f59dc               mulps    xmm3, xmm4
0000000142ce413d  0f5cea               subps    xmm5, xmm2
0000000142ce4140  0f58f7               addps    xmm6, xmm7
0000000142ce4143  0f28e3               movaps   xmm4, xmm3
0000000142ce4146  0f58e1               addps    xmm4, xmm1
0000000142ce4149  0f5ccb               subps    xmm1, xmm3
0000000142ce414c  0f28d5               movaps   xmm2, xmm5
0000000142ce414f  410f59f1             mulps    xmm6, xmm9
0000000142ce4153  0f28c4               movaps   xmm0, xmm4
0000000142ce4156  0fc6c149             shufps   xmm0, xmm1, 0x49
0000000142ce415a  0fc6e1a0             shufps   xmm4, xmm1, 0xa0
0000000142ce415e  0f28cd               movaps   xmm1, xmm5
0000000142ce4161  0fc6c078             shufps   xmm0, xmm0, 0x78
0000000142ce4165  0fc6d04c             shufps   xmm2, xmm0, 0x4c
0000000142ce4169  0fc6c8ed             shufps   xmm1, xmm0, 0xed
0000000142ce416d  0f1004d1             movups   xmm0, xmmword ptr [rcx + rdx*8]
0000000142ce4171  0fc6e488             shufps   xmm4, xmm4, 0x88
0000000142ce4175  0f5cc6               subps    xmm0, xmm6
0000000142ce4178  0fc6e5e4             shufps   xmm4, xmm5, 0xe4
0000000142ce417c  660f6f2d6c0a3c00     movdqa   xmm5, xmmword ptr [rip + 0x3c0a6c]
0000000142ce4184  0fc6d278             shufps   xmm2, xmm2, 0x78
0000000142ce4188  0fc6c972             shufps   xmm1, xmm1, 0x72
0000000142ce418c  410f59d1             mulps    xmm2, xmm9
0000000142ce4190  410f59c9             mulps    xmm1, xmm9
0000000142ce4194  410f59e1             mulps    xmm4, xmm9
0000000142ce4198  420f111400           movups   xmmword ptr [rax + r8], xmm2
0000000142ce419d  420f114c0010         movups   xmmword ptr [rax + r8 + 0x10], xmm1
0000000142ce41a3  420f11640020         movups   xmmword ptr [rax + r8 + 0x20], xmm4
0000000142ce41a9  420f11440030         movups   xmmword ptr [rax + r8 + 0x30], xmm0
0000000142ce41af  410fbf83fa000000     movsx    eax, word ptr [r11 + 0xfa]
0000000142ce41b7  41ffc2               inc      r10d
0000000142ce41ba  4983c102             add      r9, 2
0000000142ce41be  4883c730             add      rdi, 0x30
0000000142ce41c2  443bd0               cmp      r10d, eax
0000000142ce41c5  0f8c95fdffff         jl       0x142ce3f60
0000000142ce41cb  8beb                 mov      ebp, ebx
0000000142ce41cd  4889b424f0000000     mov      qword ptr [rsp + 0xf0], rsi
0000000142ce41d5  66413b9bfe000000     cmp      bx, word ptr [r11 + 0xfe]
0000000142ce41dd  0f8d56030000         jge      0x142ce4539
0000000142ce41e3  66440f6f3504692900   movdqa   xmm14, xmmword ptr [rip + 0x296904]
0000000142ce41ec  4c8bc3               mov      r8, rbx
0000000142ce41ef  66440f6f2df8093c00   movdqa   xmm13, xmmword ptr [rip + 0x3c09f8]
0000000142ce41f8  0f1f840000000000     nop      dword ptr [rax + rax]
0000000142ce4200  498b9380010000       mov      rdx, qword ptr [r11 + 0x180]
0000000142ce4207  450f10441010         movups   xmm8, xmmword ptr [r8 + rdx + 0x10]
0000000142ce420d  4d8d0c10             lea      r9, [r8 + rdx]
0000000142ce4211  490fbf81a0010000     movsx    rax, word ptr [r9 + 0x1a0]
0000000142ce4219  410f1031             movups   xmm6, xmmword ptr [r9]
0000000142ce421d  440f280dfb6a3800     movaps   xmm9, xmmword ptr [rip + 0x386afb]
0000000142ce4225  6683f8ff             cmp      ax, -1
0000000142ce4229  0f84c0000000         je       0x142ce42ef
0000000142ce422f  488d0c40             lea      rcx, [rax + rax*2]
0000000142ce4233  498b8360010000       mov      rax, qword ptr [r11 + 0x160]
0000000142ce423a  4803c9               add      rcx, rcx
0000000142ce423d  0f1064c810           movups   xmm4, xmmword ptr [rax + rcx*8 + 0x10]
0000000142ce4242  0f106cc820           movups   xmm5, xmmword ptr [rax + rcx*8 + 0x20]
0000000142ce4247  0f28d4               movaps   xmm2, xmm4
0000000142ce424a  440f594cc820         mulps    xmm9, xmmword ptr [rax + rcx*8 + 0x20]
0000000142ce4250  0f28fc               movaps   xmm7, xmm4
0000000142ce4253  0f59ee               mulps    xmm5, xmm6
0000000142ce4256  0fc6d4c9             shufps   xmm2, xmm4, 0xc9
0000000142ce425a  0fc6fc1b             shufps   xmm7, xmm4, 0x1b
0000000142ce425e  0f28c2               movaps   xmm0, xmm2
0000000142ce4261  410f57fc             xorps    xmm7, xmm12
0000000142ce4265  0f59c5               mulps    xmm0, xmm5
0000000142ce4268  0f28cd               movaps   xmm1, xmm5
0000000142ce426b  0fc6cdc9             shufps   xmm1, xmm5, 0xc9
0000000142ce426f  0f59cc               mulps    xmm1, xmm4
0000000142ce4272  0f5cc8               subps    xmm1, xmm0
0000000142ce4275  0f28c4               movaps   xmm0, xmm4
0000000142ce4278  0fc6c4ff             shufps   xmm0, xmm4, 0xff
0000000142ce427c  0f59c5               mulps    xmm0, xmm5
0000000142ce427f  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ce4283  0f58c1               addps    xmm0, xmm1
0000000142ce4286  410f28c8             movaps   xmm1, xmm8
0000000142ce428a  410fc6c8ff           shufps   xmm1, xmm8, 0xff
0000000142ce428f  0f59cc               mulps    xmm1, xmm4
0000000142ce4292  0f28f0               movaps   xmm6, xmm0
0000000142ce4295  0fc6f0c9             shufps   xmm6, xmm0, 0xc9
0000000142ce4299  0f59c2               mulps    xmm0, xmm2
0000000142ce429c  0f28d4               movaps   xmm2, xmm4
0000000142ce429f  0f59f4               mulps    xmm6, xmm4
0000000142ce42a2  0fc6d44e             shufps   xmm2, xmm4, 0x4e
0000000142ce42a6  0fc6e4b1             shufps   xmm4, xmm4, 0xb1
0000000142ce42aa  410f57d3             xorps    xmm2, xmm11
0000000142ce42ae  410f57e2             xorps    xmm4, xmm10
0000000142ce42b2  0f5cf0               subps    xmm6, xmm0
0000000142ce42b5  410f28c0             movaps   xmm0, xmm8
0000000142ce42b9  410fc6c000           shufps   xmm0, xmm8, 0
0000000142ce42be  0f59f8               mulps    xmm7, xmm0
0000000142ce42c1  410f28c0             movaps   xmm0, xmm8
0000000142ce42c5  410fc6c055           shufps   xmm0, xmm8, 0x55
0000000142ce42ca  0fc6f6c9             shufps   xmm6, xmm6, 0xc9
0000000142ce42ce  0f58f6               addps    xmm6, xmm6
0000000142ce42d1  0f59d0               mulps    xmm2, xmm0
0000000142ce42d4  0f58f9               addps    xmm7, xmm1
0000000142ce42d7  450fc6c0aa           shufps   xmm8, xmm8, 0xaa
0000000142ce42dc  410f59e0             mulps    xmm4, xmm8
0000000142ce42e0  0f58f5               addps    xmm6, xmm5
0000000142ce42e3  0f58fa               addps    xmm7, xmm2
0000000142ce42e6  0f5834c8             addps    xmm6, xmmword ptr [rax + rcx*8]
0000000142ce42ea  0f58fc               addps    xmm7, xmm4
0000000142ce42ed  eb04                 jmp      0x142ce42f3
0000000142ce42ef  410f28f8             movaps   xmm7, xmm8
0000000142ce42f3  498bc0               mov      rax, r8
0000000142ce42f6  0f28df               movaps   xmm3, xmm7
0000000142ce42f9  0f58df               addps    xmm3, xmm7
0000000142ce42fc  410f28ed             movaps   xmm5, xmm13
0000000142ce4300  498bf0               mov      rsi, r8
0000000142ce4303  488bfa               mov      rdi, rdx
0000000142ce4306  4d8bd0               mov      r10, r8
0000000142ce4309  488bca               mov      rcx, rdx
0000000142ce430c  0f11741020           movups   xmmword ptr [rax + rdx + 0x20], xmm6
0000000142ce4311  410f117c1030         movups   xmmword ptr [r8 + rdx + 0x30], xmm7
0000000142ce4317  450f114c1040         movups   xmmword ptr [r8 + rdx + 0x40], xmm9
0000000142ce431d  0f28d3               movaps   xmm2, xmm3
0000000142ce4320  0f28cb               movaps   xmm1, xmm3
0000000142ce4323  0fc6cbe6             shufps   xmm1, xmm3, 0xe6
0000000142ce4327  0f59d7               mulps    xmm2, xmm7
0000000142ce432a  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142ce432e  0f28c2               movaps   xmm0, xmm2
0000000142ce4331  0fc6c2c1             shufps   xmm0, xmm2, 0xc1
0000000142ce4335  0f540504083c00       andps    xmm0, xmmword ptr [rip + 0x3c0804]
0000000142ce433c  0f5ce8               subps    xmm5, xmm0
0000000142ce433f  0fc6d2da             shufps   xmm2, xmm2, 0xda
0000000142ce4343  0f5415f6073c00       andps    xmm2, xmmword ptr [rip + 0x3c07f6]
0000000142ce434a  0f28c7               movaps   xmm0, xmm7
0000000142ce434d  0fc6c7d0             shufps   xmm0, xmm7, 0xd0
0000000142ce4351  0f59c8               mulps    xmm1, xmm0
0000000142ce4354  0f5cea               subps    xmm5, xmm2
0000000142ce4357  0fc6ffff             shufps   xmm7, xmm7, 0xff
0000000142ce435b  0f59df               mulps    xmm3, xmm7
0000000142ce435e  0f28d5               movaps   xmm2, xmm5
0000000142ce4361  0f28e3               movaps   xmm4, xmm3
0000000142ce4364  0f58e1               addps    xmm4, xmm1
0000000142ce4367  0f5ccb               subps    xmm1, xmm3
0000000142ce436a  0f28dd               movaps   xmm3, xmm5
0000000142ce436d  0f28c4               movaps   xmm0, xmm4
0000000142ce4370  0fc6c149             shufps   xmm0, xmm1, 0x49
0000000142ce4374  0fc6c078             shufps   xmm0, xmm0, 0x78
0000000142ce4378  0fc6d84c             shufps   xmm3, xmm0, 0x4c
0000000142ce437c  0fc6d0ed             shufps   xmm2, xmm0, 0xed
0000000142ce4380  0f10441020           movups   xmm0, xmmword ptr [rax + rdx + 0x20]
0000000142ce4385  0fc6e1a0             shufps   xmm4, xmm1, 0xa0
0000000142ce4389  0f104c1030           movups   xmm1, xmmword ptr [rax + rdx + 0x30]
0000000142ce438e  410f114150           movups   xmmword ptr [r9 + 0x50], xmm0
0000000142ce4393  0f10441040           movups   xmm0, xmmword ptr [rax + rdx + 0x40]
0000000142ce4398  410f114960           movups   xmmword ptr [r9 + 0x60], xmm1
0000000142ce439d  410f114170           movups   xmmword ptr [r9 + 0x70], xmm0
0000000142ce43a2  0fc6db78             shufps   xmm3, xmm3, 0x78
0000000142ce43a6  410f59d9             mulps    xmm3, xmm9
0000000142ce43aa  0fc6e488             shufps   xmm4, xmm4, 0x88
0000000142ce43ae  0fc6e5e4             shufps   xmm4, xmm5, 0xe4
0000000142ce43b2  0fc6d272             shufps   xmm2, xmm2, 0x72
0000000142ce43b6  410f119980000000     movups   xmmword ptr [r9 + 0x80], xmm3
0000000142ce43be  410f1199c0000000     movups   xmmword ptr [r9 + 0xc0], xmm3
0000000142ce43c6  410f59d1             mulps    xmm2, xmm9
0000000142ce43ca  410f59e1             mulps    xmm4, xmm9
0000000142ce43ce  410f119190000000     movups   xmmword ptr [r9 + 0x90], xmm2
0000000142ce43d6  410f1191d0000000     movups   xmmword ptr [r9 + 0xd0], xmm2
0000000142ce43de  410f11a1a0000000     movups   xmmword ptr [r9 + 0xa0], xmm4
0000000142ce43e6  410f11b1b0000000     movups   xmmword ptr [r9 + 0xb0], xmm6
0000000142ce43ee  410f11a1e0000000     movups   xmmword ptr [r9 + 0xe0], xmm4
0000000142ce43f6  410f11b1f0000000     movups   xmmword ptr [r9 + 0xf0], xmm6
0000000142ce43fe  410f10a9d0000000     movups   xmm5, xmmword ptr [r9 + 0xd0]
0000000142ce4406  410f10a1c0000000     movups   xmm4, xmmword ptr [r9 + 0xc0]
0000000142ce440e  0f28d5               movaps   xmm2, xmm5
0000000142ce4411  410f10b9e0000000     movups   xmm7, xmmword ptr [r9 + 0xe0]
0000000142ce4419  0f28c5               movaps   xmm0, xmm5
0000000142ce441c  0fc6d5c9             shufps   xmm2, xmm5, 0xc9
0000000142ce4420  0f28dc               movaps   xmm3, xmm4
0000000142ce4423  0fc6dcc9             shufps   xmm3, xmm4, 0xc9
0000000142ce4427  0f28f4               movaps   xmm6, xmm4
0000000142ce442a  0f59c3               mulps    xmm0, xmm3
0000000142ce442d  0f28cf               movaps   xmm1, xmm7
0000000142ce4430  0fc6cfc9             shufps   xmm1, xmm7, 0xc9
0000000142ce4434  0f59e9               mulps    xmm5, xmm1
0000000142ce4437  0f59f2               mulps    xmm6, xmm2
0000000142ce443a  0f5cf0               subps    xmm6, xmm0
0000000142ce443d  0f28c7               movaps   xmm0, xmm7
0000000142ce4440  0f59c2               mulps    xmm0, xmm2
0000000142ce4443  0f5ce8               subps    xmm5, xmm0
0000000142ce4446  0f28c4               movaps   xmm0, xmm4
0000000142ce4449  0f59c1               mulps    xmm0, xmm1
0000000142ce444c  0fc6edc9             shufps   xmm5, xmm5, 0xc9
0000000142ce4450  0f59fb               mulps    xmm7, xmm3
0000000142ce4453  0f28d5               movaps   xmm2, xmm5
0000000142ce4456  ffc5                 inc      ebp
0000000142ce4458  4981c0b0010000       add      r8, 0x1b0
0000000142ce445f  0f59d4               mulps    xmm2, xmm4
0000000142ce4462  0fc6f6c9             shufps   xmm6, xmm6, 0xc9
0000000142ce4466  0f5cf8               subps    xmm7, xmm0
0000000142ce4469  0f28ca               movaps   xmm1, xmm2
0000000142ce446c  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142ce4470  f30f58d1             addss    xmm2, xmm1
0000000142ce4474  0f28c1               movaps   xmm0, xmm1
0000000142ce4477  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142ce447b  660f6f0dadcb6a00     movdqa   xmm1, xmmword ptr [rip + 0x6acbad]
0000000142ce4483  0fc6ffc9             shufps   xmm7, xmm7, 0xc9
0000000142ce4487  f30f58d0             addss    xmm2, xmm0
0000000142ce448b  410f28c6             movaps   xmm0, xmm14
0000000142ce448f  0fc6d200             shufps   xmm2, xmm2, 0
0000000142ce4493  0f54c2               andps    xmm0, xmm2
0000000142ce4496  0fc2c801             cmpltps  xmm1, xmm0
0000000142ce449a  410f28c7             movaps   xmm0, xmm15
0000000142ce449e  0f5ec2               divps    xmm0, xmm2
0000000142ce44a1  0f54c1               andps    xmm0, xmm1
0000000142ce44a4  0f550d55052a00       andnps   xmm1, xmmword ptr [rip + 0x2a0555]
0000000142ce44ab  0f56c1               orps     xmm0, xmm1
0000000142ce44ae  0f59f8               mulps    xmm7, xmm0
0000000142ce44b1  0f28c8               movaps   xmm1, xmm0
0000000142ce44b4  0f59cd               mulps    xmm1, xmm5
0000000142ce44b7  0f59f0               mulps    xmm6, xmm0
0000000142ce44ba  0f28e1               movaps   xmm4, xmm1
0000000142ce44bd  0f16e7               movlhps  xmm4, xmm7
0000000142ce44c0  0f543579063c00       andps    xmm6, xmmword ptr [rip + 0x3c0679]
0000000142ce44c7  0f28dc               movaps   xmm3, xmm4
0000000142ce44ca  0f12f9               movhlps  xmm7, xmm1
0000000142ce44cd  410f1089f0000000     movups   xmm1, xmmword ptr [r9 + 0xf0]
0000000142ce44d5  0f28d1               movaps   xmm2, xmm1
0000000142ce44d8  0fc6dec8             shufps   xmm3, xmm6, 0xc8
0000000142ce44dc  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000142ce44e0  0f28c1               movaps   xmm0, xmm1
0000000142ce44e3  410f119900010000     movups   xmmword ptr [r9 + 0x100], xmm3
0000000142ce44eb  0fc6c100             shufps   xmm0, xmm1, 0
0000000142ce44ef  0fc6e6dd             shufps   xmm4, xmm6, 0xdd
0000000142ce44f3  0f59d4               mulps    xmm2, xmm4
0000000142ce44f6  410f11a110010000     movups   xmmword ptr [r9 + 0x110], xmm4
0000000142ce44fe  0fc6fee8             shufps   xmm7, xmm6, 0xe8
0000000142ce4502  410f11b920010000     movups   xmmword ptr [r9 + 0x120], xmm7
0000000142ce450a  0f59c3               mulps    xmm0, xmm3
0000000142ce450d  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142ce4511  0f59cf               mulps    xmm1, xmm7
0000000142ce4514  0f58d0               addps    xmm2, xmm0
0000000142ce4517  0f58d1               addps    xmm2, xmm1
0000000142ce451a  0f57157fd22900       xorps    xmm2, xmmword ptr [rip + 0x29d27f]
0000000142ce4521  410f119130010000     movups   xmmword ptr [r9 + 0x130], xmm2
0000000142ce4529  410fbf83fe000000     movsx    eax, word ptr [r11 + 0xfe]
0000000142ce4531  3be8                 cmp      ebp, eax
0000000142ce4533  0f8cc7fcffff         jl       0x142ce4200
0000000142ce4539  448bcb               mov      r9d, ebx
0000000142ce453c  440f287c2430         movaps   xmm15, xmmword ptr [rsp + 0x30]
0000000142ce4542  440f28742440         movaps   xmm14, xmmword ptr [rsp + 0x40]
0000000142ce4548  440f286c2450         movaps   xmm13, xmmword ptr [rsp + 0x50]
0000000142ce454e  440f28642460         movaps   xmm12, xmmword ptr [rsp + 0x60]
0000000142ce4554  440f285c2470         movaps   xmm11, xmmword ptr [rsp + 0x70]
0000000142ce455a  440f28942480000000   movaps   xmm10, xmmword ptr [rsp + 0x80]
0000000142ce4563  440f288c2490000000   movaps   xmm9, xmmword ptr [rsp + 0x90]
0000000142ce456c  440f288424a0000000   movaps   xmm8, xmmword ptr [rsp + 0xa0]
0000000142ce4575  0f28bc24b0000000     movaps   xmm7, xmmword ptr [rsp + 0xb0]
0000000142ce457d  488bac24e8000000     mov      rbp, qword ptr [rsp + 0xe8]
0000000142ce4585  66413b9b00010000     cmp      bx, word ptr [r11 + 0x100]
0000000142ce458d  0f8db5000000         jge      0x142ce4648
0000000142ce4593  488bd3               mov      rdx, rbx
0000000142ce4596  66660f1f840000000000 nop      word ptr [rax + rax]
0000000142ce45a0  4d8b8388010000       mov      r8, qword ptr [r11 + 0x188]
0000000142ce45a7  4a0fbf840288000000   movsx    rax, word ptr [rdx + r8 + 0x88]
0000000142ce45b0  83f8ff               cmp      eax, -1
0000000142ce45b3  742f                 je       0x142ce45e4
0000000142ce45b5  488d0c40             lea      rcx, [rax + rax*2]
0000000142ce45b9  498b8360010000       mov      rax, qword ptr [r11 + 0x160]
0000000142ce45c0  4803c9               add      rcx, rcx
0000000142ce45c3  0f1004c8             movups   xmm0, xmmword ptr [rax + rcx*8]
0000000142ce45c7  0f104cc810           movups   xmm1, xmmword ptr [rax + rcx*8 + 0x10]
0000000142ce45cc  0f1054c820           movups   xmm2, xmmword ptr [rax + rcx*8 + 0x20]
0000000142ce45d1  420f110402           movups   xmmword ptr [rdx + r8], xmm0
0000000142ce45d6  420f114c0210         movups   xmmword ptr [rdx + r8 + 0x10], xmm1
0000000142ce45dc  420f11540220         movups   xmmword ptr [rdx + r8 + 0x20], xmm2
0000000142ce45e2  eb26                 jmp      0x142ce460a
0000000142ce45e4  0f2805d5657b00       movaps   xmm0, xmmword ptr [rip + 0x7b65d5]
0000000142ce45eb  420f110402           movups   xmmword ptr [rdx + r8], xmm0
0000000142ce45f0  0f280dd9657b00       movaps   xmm1, xmmword ptr [rip + 0x7b65d9]
0000000142ce45f7  420f114c0210         movups   xmmword ptr [rdx + r8 + 0x10], xmm1
0000000142ce45fd  0f2805dc657b00       movaps   xmm0, xmmword ptr [rip + 0x7b65dc]
0000000142ce4604  420f11440220         movups   xmmword ptr [rdx + r8 + 0x20], xmm0
0000000142ce460a  420f100402           movups   xmm0, xmmword ptr [rdx + r8]
0000000142ce460f  41ffc1               inc      r9d
0000000142ce4612  420f104c0210         movups   xmm1, xmmword ptr [rdx + r8 + 0x10]
0000000142ce4618  420f11440230         movups   xmmword ptr [rdx + r8 + 0x30], xmm0
0000000142ce461e  420f10440220         movups   xmm0, xmmword ptr [rdx + r8 + 0x20]
0000000142ce4624  420f114c0240         movups   xmmword ptr [rdx + r8 + 0x40], xmm1
0000000142ce462a  420f11440250         movups   xmmword ptr [rdx + r8 + 0x50], xmm0
0000000142ce4630  410fbf8300010000     movsx    eax, word ptr [r11 + 0x100]
0000000142ce4638  4881c290000000       add      rdx, 0x90
0000000142ce463f  443bc8               cmp      r9d, eax
0000000142ce4642  0f8c58ffffff         jl       0x142ce45a0
0000000142ce4648  410fb783e4000000     movzx    eax, word ptr [r11 + 0xe4]
0000000142ce4650  6641399bfa000000     cmp      word ptr [r11 + 0xfa], bx
0000000142ce4658  0f8e7a010000         jle      0x142ce47d8
0000000142ce465e  663bd8               cmp      bx, ax
0000000142ce4661  0f8dc5010000         jge      0x142ce482c
0000000142ce4667  488bfb               mov      rdi, rbx
0000000142ce466a  488bf3               mov      rsi, rbx
0000000142ce466d  0f1f00               nop      dword ptr [rax]
0000000142ce4670  4d8b9378010000       mov      r10, qword ptr [r11 + 0x178]
0000000142ce4677  ffc3                 inc      ebx
0000000142ce4679  498b4358             mov      rax, qword ptr [r11 + 0x58]
0000000142ce467d  0f103407             movups   xmm6, xmmword ptr [rdi + rax]
0000000142ce4681  498b03               mov      rax, qword ptr [r11]
0000000142ce4684  0f102c07             movups   xmm5, xmmword ptr [rdi + rax]
0000000142ce4688  498b4360             mov      rax, qword ptr [r11 + 0x60]
0000000142ce468c  0f28dd               movaps   xmm3, xmm5
0000000142ce468f  0fc6ddaa             shufps   xmm3, xmm5, 0xaa
0000000142ce4693  0f28d5               movaps   xmm2, xmm5
0000000142ce4696  0fc6d555             shufps   xmm2, xmm5, 0x55
0000000142ce469a  0fc6ed00             shufps   xmm5, xmm5, 0
0000000142ce469e  480fbf0c06           movsx    rcx, word ptr [rsi + rax]
0000000142ce46a3  0f28e5               movaps   xmm4, xmm5
0000000142ce46a6  480fbf540602         movsx    rdx, word ptr [rsi + rax + 2]
0000000142ce46ac  4c0fbf440604         movsx    r8, word ptr [rsi + rax + 4]
0000000142ce46b2  4c0fbf4c0606         movsx    r9, word ptr [rsi + rax + 6]
0000000142ce46b8  4883c608             add      rsi, 8
0000000142ce46bc  498b8310010000       mov      rax, qword ptr [r11 + 0x110]
0000000142ce46c3  48c1e106             shl      rcx, 6
0000000142ce46c7  48c1e206             shl      rdx, 6
0000000142ce46cb  49c1e006             shl      r8, 6
0000000142ce46cf  49c1e106             shl      r9, 6
0000000142ce46d3  420f592411           mulps    xmm4, xmmword ptr [rcx + r10]
0000000142ce46d8  420f10441110         movups   xmm0, xmmword ptr [rcx + r10 + 0x10]
0000000142ce46de  420f100c12           movups   xmm1, xmmword ptr [rdx + r10]
0000000142ce46e3  0f59c2               mulps    xmm0, xmm2
0000000142ce46e6  420f58641130         addps    xmm4, xmmword ptr [rcx + r10 + 0x30]
0000000142ce46ec  0f59cd               mulps    xmm1, xmm5
0000000142ce46ef  0f58e0               addps    xmm4, xmm0
0000000142ce46f2  420f10441120         movups   xmm0, xmmword ptr [rcx + r10 + 0x20]
0000000142ce46f8  420f584c1230         addps    xmm1, xmmword ptr [rdx + r10 + 0x30]
0000000142ce46fe  0f59c3               mulps    xmm0, xmm3
0000000142ce4701  0f58e0               addps    xmm4, xmm0
0000000142ce4704  0f28c6               movaps   xmm0, xmm6
0000000142ce4707  0fc6c600             shufps   xmm0, xmm6, 0
0000000142ce470b  0f59e0               mulps    xmm4, xmm0
0000000142ce470e  420f10441210         movups   xmm0, xmmword ptr [rdx + r10 + 0x10]
0000000142ce4714  0f59c2               mulps    xmm0, xmm2
0000000142ce4717  0f5825e2022a00       addps    xmm4, xmmword ptr [rip + 0x2a02e2]
0000000142ce471e  0f58c8               addps    xmm1, xmm0
0000000142ce4721  420f10441220         movups   xmm0, xmmword ptr [rdx + r10 + 0x20]
0000000142ce4727  0f59c3               mulps    xmm0, xmm3
0000000142ce472a  0f58c8               addps    xmm1, xmm0
0000000142ce472d  0f28c6               movaps   xmm0, xmm6
0000000142ce4730  0fc6c655             shufps   xmm0, xmm6, 0x55
0000000142ce4734  0f59c8               mulps    xmm1, xmm0
0000000142ce4737  430f10441010         movups   xmm0, xmmword ptr [r8 + r10 + 0x10]
0000000142ce473d  0f59c2               mulps    xmm0, xmm2
0000000142ce4740  0f58e1               addps    xmm4, xmm1
0000000142ce4743  0f28cd               movaps   xmm1, xmm5
0000000142ce4746  430f590c10           mulps    xmm1, xmmword ptr [r8 + r10]
0000000142ce474b  430f592c11           mulps    xmm5, xmmword ptr [r9 + r10]
0000000142ce4750  430f584c1030         addps    xmm1, xmmword ptr [r8 + r10 + 0x30]
0000000142ce4756  430f586c1130         addps    xmm5, xmmword ptr [r9 + r10 + 0x30]
0000000142ce475c  0f58c8               addps    xmm1, xmm0
0000000142ce475f  430f10441020         movups   xmm0, xmmword ptr [r8 + r10 + 0x20]
0000000142ce4765  0f59c3               mulps    xmm0, xmm3
0000000142ce4768  0f58c8               addps    xmm1, xmm0
0000000142ce476b  0f28c6               movaps   xmm0, xmm6
0000000142ce476e  0fc6c6aa             shufps   xmm0, xmm6, 0xaa
0000000142ce4772  0fc6f6ff             shufps   xmm6, xmm6, 0xff
0000000142ce4776  0f59c8               mulps    xmm1, xmm0
0000000142ce4779  430f10441110         movups   xmm0, xmmword ptr [r9 + r10 + 0x10]
0000000142ce477f  0f59c2               mulps    xmm0, xmm2
0000000142ce4782  0f58e1               addps    xmm4, xmm1
0000000142ce4785  0f58e8               addps    xmm5, xmm0
0000000142ce4788  430f10441120         movups   xmm0, xmmword ptr [r9 + r10 + 0x20]
0000000142ce478e  0f59c3               mulps    xmm0, xmm3
0000000142ce4791  0f58e8               addps    xmm5, xmm0
0000000142ce4794  0f59ee               mulps    xmm5, xmm6
0000000142ce4797  0f58e5               addps    xmm4, xmm5
0000000142ce479a  0f112407             movups   xmmword ptr [rdi + rax], xmm4
0000000142ce479e  498b8328010000       mov      rax, qword ptr [r11 + 0x128]
0000000142ce47a5  0f280554022a00       movaps   xmm0, xmmword ptr [rip + 0x2a0254]
0000000142ce47ac  0f110407             movups   xmmword ptr [rdi + rax], xmm0
0000000142ce47b0  498b8330010000       mov      rax, qword ptr [r11 + 0x130]
0000000142ce47b7  0f280542022a00       movaps   xmm0, xmmword ptr [rip + 0x2a0242]
0000000142ce47be  0f110407             movups   xmmword ptr [rdi + rax], xmm0
0000000142ce47c2  4883c710             add      rdi, 0x10
0000000142ce47c6  410fbf83e4000000     movsx    eax, word ptr [r11 + 0xe4]
0000000142ce47ce  3bd8                 cmp      ebx, eax
0000000142ce47d0  0f8c9afeffff         jl       0x142ce4670
0000000142ce47d6  eb54                 jmp      0x142ce482c
0000000142ce47d8  663bd8               cmp      bx, ax
0000000142ce47db  7d4f                 jge      0x142ce482c
0000000142ce47dd  488bd3               mov      rdx, rbx
0000000142ce47e0  498b03               mov      rax, qword ptr [r11]
0000000142ce47e3  488d5210             lea      rdx, [rdx + 0x10]
0000000142ce47e7  498b8b10010000       mov      rcx, qword ptr [r11 + 0x110]
0000000142ce47ee  ffc3                 inc      ebx
0000000142ce47f0  0f104402f0           movups   xmm0, xmmword ptr [rdx + rax - 0x10]
0000000142ce47f5  0f11440af0           movups   xmmword ptr [rdx + rcx - 0x10], xmm0
0000000142ce47fa  498b8328010000       mov      rax, qword ptr [r11 + 0x128]
0000000142ce4801  0f2805f8012a00       movaps   xmm0, xmmword ptr [rip + 0x2a01f8]
0000000142ce4808  0f114402f0           movups   xmmword ptr [rdx + rax - 0x10], xmm0
0000000142ce480d  498b8330010000       mov      rax, qword ptr [r11 + 0x130]
0000000142ce4814  0f2805e5012a00       movaps   xmm0, xmmword ptr [rip + 0x2a01e5]
0000000142ce481b  0f114402f0           movups   xmmword ptr [rdx + rax - 0x10], xmm0
0000000142ce4820  410fbf83e4000000     movsx    eax, word ptr [r11 + 0xe4]
0000000142ce4828  3bd8                 cmp      ebx, eax
0000000142ce482a  7cb4                 jl       0x142ce47e0
0000000142ce482c  41c6835403000000     mov      byte ptr [r11 + 0x354], 0
0000000142ce4834  488d542420           lea      rdx, [rsp + 0x20]
0000000142ce4839  0f2805c0012a00       movaps   xmm0, xmmword ptr [rip + 0x2a01c0]
0000000142ce4840  498bcb               mov      rcx, r11
0000000142ce4843  0f29442420           movaps   xmmword ptr [rsp + 0x20], xmm0
0000000142ce4848  e8535f0000           call     0x142cea7a0
0000000142ce484d  488bb424f0000000     mov      rsi, qword ptr [rsp + 0xf0]
0000000142ce4855  488b9c24f8000000     mov      rbx, qword ptr [rsp + 0xf8]
0000000142ce485d  0f28b424c0000000     movaps   xmm6, xmmword ptr [rsp + 0xc0]
0000000142ce4865  4881c4d0000000       add      rsp, 0xd0
0000000142ce486c  5f                   pop      rdi
0000000142ce486d  c3                   ret      
