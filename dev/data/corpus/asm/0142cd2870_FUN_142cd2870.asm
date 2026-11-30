; 0x142cd2870..0x142cd2dc7 linear .pdata disassembly
0000000142cd2870  4055                 push     rbp
0000000142cd2872  53                   push     rbx
0000000142cd2873  56                   push     rsi
0000000142cd2874  4155                 push     r13
0000000142cd2876  4156                 push     r14
0000000142cd2878  488dac2470efffff     lea      rbp, [rsp - 0x1090]
0000000142cd2880  b890110000           mov      eax, 0x1190
0000000142cd2885  e856149fff           call     0x1426c3ce0
0000000142cd288a  482be0               sub      rsp, rax
0000000142cd288d  0f29b42480110000     movaps   xmmword ptr [rsp + 0x1180], xmm6
0000000142cd2895  0f29bc2470110000     movaps   xmmword ptr [rsp + 0x1170], xmm7
0000000142cd289d  440f29842460110000   movaps   xmmword ptr [rsp + 0x1160], xmm8
0000000142cd28a6  440f298c2450110000   movaps   xmmword ptr [rsp + 0x1150], xmm9
0000000142cd28af  440f29942440110000   movaps   xmmword ptr [rsp + 0x1140], xmm10
0000000142cd28b8  440f29bc24f0100000   movaps   xmmword ptr [rsp + 0x10f0], xmm15
0000000142cd28c1  488b057836df00       mov      rax, qword ptr [rip + 0xdf3678]
0000000142cd28c8  4833c4               xor      rax, rsp
0000000142cd28cb  488985e00f0000       mov      qword ptr [rbp + 0xfe0], rax
0000000142cd28d2  450f104810           movups   xmm9, xmmword ptr [r8 + 0x10]
0000000142cd28d7  4533f6               xor      r14d, r14d
0000000142cd28da  410f1009             movups   xmm1, xmmword ptr [r9]
0000000142cd28de  450f28f9             movaps   xmm15, xmm9
0000000142cd28e2  450f1010             movups   xmm10, xmmword ptr [r8]
0000000142cd28e6  0f28c1               movaps   xmm0, xmm1
0000000142cd28e9  448b5930             mov      r11d, dword ptr [rcx + 0x30]
0000000142cd28ed  410f28f9             movaps   xmm7, xmm9
0000000142cd28f1  f30f10ade0100000     movss    xmm5, dword ptr [rbp + 0x10e0]
0000000142cd28f9  410f28d2             movaps   xmm2, xmm10
0000000142cd28fd  440f2805fb202b00     movaps   xmm8, xmmword ptr [rip + 0x2b20fb]
0000000142cd2905  488bd9               mov      rbx, rcx
0000000142cd2908  0fc6c1c9             shufps   xmm0, xmm1, 0xc9
0000000142cd290c  4c8bea               mov      r13, rdx
0000000142cd290f  410f59c1             mulps    xmm0, xmm9
0000000142cd2913  458bc6               mov      r8d, r14d
0000000142cd2916  458bd6               mov      r10d, r14d
0000000142cd2919  418bce               mov      ecx, r14d
0000000142cd291c  0f59d1               mulps    xmm2, xmm1
0000000142cd291f  450fc6f9c9           shufps   xmm15, xmm9, 0xc9
0000000142cd2924  410fc6f9ff           shufps   xmm7, xmm9, 0xff
0000000142cd2929  410f28df             movaps   xmm3, xmm15
0000000142cd292d  0f59d9               mulps    xmm3, xmm1
0000000142cd2930  0fc6ed00             shufps   xmm5, xmm5, 0
0000000142cd2934  440f294dd0           movaps   xmmword ptr [rbp - 0x30], xmm9
0000000142cd2939  0f297dc0             movaps   xmmword ptr [rbp - 0x40], xmm7
0000000142cd293d  440f2955e0           movaps   xmmword ptr [rbp - 0x20], xmm10
0000000142cd2942  0f5cd8               subps    xmm3, xmm0
0000000142cd2945  0f28c7               movaps   xmm0, xmm7
0000000142cd2948  0f59c1               mulps    xmm0, xmm1
0000000142cd294b  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142cd294f  0f58d8               addps    xmm3, xmm0
0000000142cd2952  0f28c3               movaps   xmm0, xmm3
0000000142cd2955  0fc6c3c9             shufps   xmm0, xmm3, 0xc9
0000000142cd2959  410f59df             mulps    xmm3, xmm15
0000000142cd295d  410f59c1             mulps    xmm0, xmm9
0000000142cd2961  0f5cd8               subps    xmm3, xmm0
0000000142cd2964  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142cd2968  0f58db               addps    xmm3, xmm3
0000000142cd296b  0f58d9               addps    xmm3, xmm1
0000000142cd296e  0f28ca               movaps   xmm1, xmm2
0000000142cd2971  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cd2975  f30f58d1             addss    xmm2, xmm1
0000000142cd2979  0f28c1               movaps   xmm0, xmm1
0000000142cd297c  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cd2980  f30f58d0             addss    xmm2, xmm0
0000000142cd2984  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cd2988  0f5cea               subps    xmm5, xmm2
0000000142cd298b  4585db               test     r11d, r11d
0000000142cd298e  0f8ee8030000         jle      0x142cd2d7c
0000000142cd2994  488b7310             mov      rsi, qword ptr [rbx + 0x10]
0000000142cd2998  488d45f0             lea      rax, [rbp - 0x10]
0000000142cd299c  660f6f25fced2a00     movdqa   xmm4, xmmword ptr [rip + 0x2aedfc]
0000000142cd29a4  488d55f0             lea      rdx, [rbp - 0x10]
0000000142cd29a8  0f572551a59100       xorps    xmm4, xmmword ptr [rip + 0x91a551]
0000000142cd29af  4c8bce               mov      r9, rsi
0000000142cd29b2  4c2bc8               sub      r9, rax
0000000142cd29b5  6666660f1f840000000000 nop      word ptr [rax + rax]
0000000142cd29c0  0f28d3               movaps   xmm2, xmm3
0000000142cd29c3  420f59140a           mulps    xmm2, xmmword ptr [rdx + r9]
0000000142cd29c8  0f28ca               movaps   xmm1, xmm2
0000000142cd29cb  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cd29cf  f30f58d1             addss    xmm2, xmm1
0000000142cd29d3  0f28c1               movaps   xmm0, xmm1
0000000142cd29d6  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cd29da  f30f58d0             addss    xmm2, xmm0
0000000142cd29de  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cd29e2  0f5cd5               subps    xmm2, xmm5
0000000142cd29e5  0f1112               movups   xmmword ptr [rdx], xmm2
0000000142cd29e8  0fc2d401             cmpltps  xmm2, xmm4
0000000142cd29ec  0f50c2               movmskps eax, xmm2
0000000142cd29ef  83f80f               cmp      eax, 0xf
0000000142cd29f2  7506                 jne      0x142cd29fa
0000000142cd29f4  41ffc0               inc      r8d
0000000142cd29f7  448bd1               mov      r10d, ecx
0000000142cd29fa  ffc1                 inc      ecx
0000000142cd29fc  4883c210             add      rdx, 0x10
0000000142cd2a00  413bcb               cmp      ecx, r11d
0000000142cd2a03  7cbb                 jl       0x142cd29c0
0000000142cd2a05  4585c0               test     r8d, r8d
0000000142cd2a08  0f846e030000         je       0x142cd2d7c
0000000142cd2a0e  4c89bc24d8110000     mov      qword ptr [rsp + 0x11d8], r15
0000000142cd2a16  410f28f0             movaps   xmm6, xmm8
0000000142cd2a1a  4c637b34             movsxd   r15, dword ptr [rbx + 0x34]
0000000142cd2a1e  440f29a42420110000   movaps   xmmword ptr [rsp + 0x1120], xmm12
0000000142cd2a27  4963c2               movsxd   rax, r10d
0000000142cd2a2a  4803c0               add      rax, rax
0000000142cd2a2d  440f29442440         movaps   xmmword ptr [rsp + 0x40], xmm8
0000000142cd2a33  0f595cc5f0           mulps    xmm3, xmmword ptr [rbp + rax*8 - 0x10]
0000000142cd2a38  440f1024c6           movups   xmm12, xmmword ptr [rsi + rax*8]
0000000142cd2a3d  440f5ce3             subps    xmm12, xmm3
0000000142cd2a41  4d85ff               test     r15, r15
0000000142cd2a44  0f8ebc020000         jle      0x142cd2d06
0000000142cd2a4a  4c8b5328             mov      r10, qword ptr [rbx + 0x28]
0000000142cd2a4e  4889bc24c0110000     mov      qword ptr [rsp + 0x11c0], rdi
0000000142cd2a56  4c89a424d0110000     mov      qword ptr [rsp + 0x11d0], r12
0000000142cd2a5e  4c8b6320             mov      r12, qword ptr [rbx + 0x20]
0000000142cd2a62  440f299c2430110000   movaps   xmmword ptr [rsp + 0x1130], xmm11
0000000142cd2a6b  440f29ac2410110000   movaps   xmmword ptr [rsp + 0x1110], xmm13
0000000142cd2a74  440f282d74a49100     movaps   xmm13, xmmword ptr [rip + 0x91a474]
0000000142cd2a7c  440f29b42400110000   movaps   xmmword ptr [rsp + 0x1100], xmm14
0000000142cd2a85  440f283553a49100     movaps   xmm14, xmmword ptr [rip + 0x91a453]
0000000142cd2a8d  0f1f00               nop      dword ptr [rax]
0000000142cd2a90  430fb63c26           movzx    edi, byte ptr [r14 + r12]
0000000142cd2a95  410fb64cba03         movzx    ecx, byte ptr [r10 + rdi*4 + 3]
0000000142cd2a9b  410fb644ba01         movzx    eax, byte ptr [r10 + rdi*4 + 1]
0000000142cd2aa1  4803c0               add      rax, rax
0000000142cd2aa4  440f101cc6           movups   xmm11, xmmword ptr [rsi + rax*8]
0000000142cd2aa9  440f104cc5f0         movups   xmm9, xmmword ptr [rbp + rax*8 - 0x10]
0000000142cd2aaf  410fb6448a01         movzx    eax, byte ptr [r10 + rcx*4 + 1]
0000000142cd2ab5  4803c0               add      rax, rax
0000000142cd2ab8  0f1024c6             movups   xmm4, xmmword ptr [rsi + rax*8]
0000000142cd2abc  0f104cc5f0           movups   xmm1, xmmword ptr [rbp + rax*8 - 0x10]
0000000142cd2ac1  410fb6448a03         movzx    eax, byte ptr [r10 + rcx*4 + 3]
0000000142cd2ac7  660f1f840000000000   nop      word ptr [rax + rax]
0000000142cd2ad0  8bd8                 mov      ebx, eax
0000000142cd2ad2  0f28c1               movaps   xmm0, xmm1
0000000142cd2ad5  410fb6448201         movzx    eax, byte ptr [r10 + rax*4 + 1]
0000000142cd2adb  4803c0               add      rax, rax
0000000142cd2ade  410f59c1             mulps    xmm0, xmm9
0000000142cd2ae2  440f1014c6           movups   xmm10, xmmword ptr [rsi + rax*8]
0000000142cd2ae7  0f107cc5f0           movups   xmm7, xmmword ptr [rbp + rax*8 - 0x10]
0000000142cd2aec  410fc2c001           cmpltps  xmm0, xmm8
0000000142cd2af1  0f50c0               movmskps eax, xmm0
0000000142cd2af4  83f80f               cmp      eax, 0xf
0000000142cd2af7  754d                 jne      0x142cd2b46
0000000142cd2af9  488d442450           lea      rax, [rsp + 0x50]
0000000142cd2afe  0f297c2450           movaps   xmmword ptr [rsp + 0x50], xmm7
0000000142cd2b03  4889442438           mov      qword ptr [rsp + 0x38], rax
0000000142cd2b08  4c8d4d90             lea      r9, [rbp - 0x70]
0000000142cd2b0c  488d442460           lea      rax, [rsp + 0x60]
0000000142cd2b11  0f294c2460           movaps   xmmword ptr [rsp + 0x60], xmm1
0000000142cd2b16  4889442430           mov      qword ptr [rsp + 0x30], rax
0000000142cd2b1b  4c8d45a0             lea      r8, [rbp - 0x60]
0000000142cd2b1f  488d442470           lea      rax, [rsp + 0x70]
0000000142cd2b24  440f294c2470         movaps   xmmword ptr [rsp + 0x70], xmm9
0000000142cd2b2a  440f295580           movaps   xmmword ptr [rbp - 0x80], xmm10
0000000142cd2b2f  488d55b0             lea      rdx, [rbp - 0x50]
0000000142cd2b33  0f296590             movaps   xmmword ptr [rbp - 0x70], xmm4
0000000142cd2b37  440f295da0           movaps   xmmword ptr [rbp - 0x60], xmm11
0000000142cd2b3c  440f2965b0           movaps   xmmword ptr [rbp - 0x50], xmm12
0000000142cd2b41  e98e000000           jmp      0x142cd2bd4
0000000142cd2b46  0f28c7               movaps   xmm0, xmm7
0000000142cd2b49  410f59c1             mulps    xmm0, xmm9
0000000142cd2b4d  410fc2c001           cmpltps  xmm0, xmm8
0000000142cd2b52  0f50c0               movmskps eax, xmm0
0000000142cd2b55  83f80f               cmp      eax, 0xf
0000000142cd2b58  751f                 jne      0x142cd2b79
0000000142cd2b5a  0f294db0             movaps   xmmword ptr [rbp - 0x50], xmm1
0000000142cd2b5e  440f294da0           movaps   xmmword ptr [rbp - 0x60], xmm9
0000000142cd2b63  0f297d90             movaps   xmmword ptr [rbp - 0x70], xmm7
0000000142cd2b67  0f296580             movaps   xmmword ptr [rbp - 0x80], xmm4
0000000142cd2b6b  440f295c2470         movaps   xmmword ptr [rsp + 0x70], xmm11
0000000142cd2b71  440f29542460         movaps   xmmword ptr [rsp + 0x60], xmm10
0000000142cd2b77  eb30                 jmp      0x142cd2ba9
0000000142cd2b79  0f28c7               movaps   xmm0, xmm7
0000000142cd2b7c  0f59c1               mulps    xmm0, xmm1
0000000142cd2b7f  410fc2c001           cmpltps  xmm0, xmm8
0000000142cd2b84  0f50c0               movmskps eax, xmm0
0000000142cd2b87  83f80f               cmp      eax, 0xf
0000000142cd2b8a  7568                 jne      0x142cd2bf4
0000000142cd2b8c  440f294db0           movaps   xmmword ptr [rbp - 0x50], xmm9
0000000142cd2b91  0f297da0             movaps   xmmword ptr [rbp - 0x60], xmm7
0000000142cd2b95  0f294d90             movaps   xmmword ptr [rbp - 0x70], xmm1
0000000142cd2b99  440f295d80           movaps   xmmword ptr [rbp - 0x80], xmm11
0000000142cd2b9e  440f29542470         movaps   xmmword ptr [rsp + 0x70], xmm10
0000000142cd2ba4  0f29642460           movaps   xmmword ptr [rsp + 0x60], xmm4
0000000142cd2ba9  488d45b0             lea      rax, [rbp - 0x50]
0000000142cd2bad  440f29642450         movaps   xmmword ptr [rsp + 0x50], xmm12
0000000142cd2bb3  4889442438           mov      qword ptr [rsp + 0x38], rax
0000000142cd2bb8  4c8d4c2470           lea      r9, [rsp + 0x70]
0000000142cd2bbd  488d45a0             lea      rax, [rbp - 0x60]
0000000142cd2bc1  4889442430           mov      qword ptr [rsp + 0x30], rax
0000000142cd2bc6  4c8d442460           lea      r8, [rsp + 0x60]
0000000142cd2bcb  488d4590             lea      rax, [rbp - 0x70]
0000000142cd2bcf  488d542450           lea      rdx, [rsp + 0x50]
0000000142cd2bd4  4889442428           mov      qword ptr [rsp + 0x28], rax
0000000142cd2bd9  488d4c2440           lea      rcx, [rsp + 0x40]
0000000142cd2bde  488d4580             lea      rax, [rbp - 0x80]
0000000142cd2be2  4889442420           mov      qword ptr [rsp + 0x20], rax
0000000142cd2be7  e8b4ebffff           call     0x142cd17a0
0000000142cd2bec  0f58f0               addps    xmm6, xmm0
0000000142cd2bef  e9b8000000           jmp      0x142cd2cac
0000000142cd2bf4  410f28c1             movaps   xmm0, xmm9
0000000142cd2bf8  410fc2c001           cmpltps  xmm0, xmm8
0000000142cd2bfd  0f50c0               movmskps eax, xmm0
0000000142cd2c00  83f80f               cmp      eax, 0xf
0000000142cd2c03  7421                 je       0x142cd2c26
0000000142cd2c05  410fc2c801           cmpltps  xmm1, xmm8
0000000142cd2c0a  0f50c1               movmskps eax, xmm1
0000000142cd2c0d  83f80f               cmp      eax, 0xf
0000000142cd2c10  7414                 je       0x142cd2c26
0000000142cd2c12  0f28c7               movaps   xmm0, xmm7
0000000142cd2c15  410fc2c001           cmpltps  xmm0, xmm8
0000000142cd2c1a  0f50c0               movmskps eax, xmm0
0000000142cd2c1d  83f80f               cmp      eax, 0xf
0000000142cd2c20  0f8586000000         jne      0x142cd2cac
0000000142cd2c26  0f28d4               movaps   xmm2, xmm4
0000000142cd2c29  410f28ca             movaps   xmm1, xmm10
0000000142cd2c2d  410f5ccb             subps    xmm1, xmm11
0000000142cd2c31  410f5cd3             subps    xmm2, xmm11
0000000142cd2c35  410f58e3             addps    xmm4, xmm11
0000000142cd2c39  0f28d9               movaps   xmm3, xmm1
0000000142cd2c3c  0fc6d9c9             shufps   xmm3, xmm1, 0xc9
0000000142cd2c40  0f28c2               movaps   xmm0, xmm2
0000000142cd2c43  0fc6c2d2             shufps   xmm0, xmm2, 0xd2
0000000142cd2c47  410f58e2             addps    xmm4, xmm10
0000000142cd2c4b  0f59d8               mulps    xmm3, xmm0
0000000142cd2c4e  410f28c4             movaps   xmm0, xmm12
0000000142cd2c52  410f5cc3             subps    xmm0, xmm11
0000000142cd2c56  0fc6c9d2             shufps   xmm1, xmm1, 0xd2
0000000142cd2c5a  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000142cd2c5e  0f59ca               mulps    xmm1, xmm2
0000000142cd2c61  410f58e4             addps    xmm4, xmm12
0000000142cd2c65  0f5cd9               subps    xmm3, xmm1
0000000142cd2c68  0f59d8               mulps    xmm3, xmm0
0000000142cd2c6b  0f28cb               movaps   xmm1, xmm3
0000000142cd2c6e  0f28c3               movaps   xmm0, xmm3
0000000142cd2c71  0fc6c300             shufps   xmm0, xmm3, 0
0000000142cd2c75  0fc6cb55             shufps   xmm1, xmm3, 0x55
0000000142cd2c79  0f58c8               addps    xmm1, xmm0
0000000142cd2c7c  0fc6dbaa             shufps   xmm3, xmm3, 0xaa
0000000142cd2c80  410f28c5             movaps   xmm0, xmm13
0000000142cd2c84  410f59c6             mulps    xmm0, xmm14
0000000142cd2c88  0f58cb               addps    xmm1, xmm3
0000000142cd2c8b  0f59c8               mulps    xmm1, xmm0
0000000142cd2c8e  410f28c5             movaps   xmm0, xmm13
0000000142cd2c92  410f59c5             mulps    xmm0, xmm13
0000000142cd2c96  0f58f1               addps    xmm6, xmm1
0000000142cd2c99  0f59c1               mulps    xmm0, xmm1
0000000142cd2c9c  0f59e0               mulps    xmm4, xmm0
0000000142cd2c9f  0f28442440           movaps   xmm0, xmmword ptr [rsp + 0x40]
0000000142cd2ca4  0f58c4               addps    xmm0, xmm4
0000000142cd2ca7  0f29442440           movaps   xmmword ptr [rsp + 0x40], xmm0
0000000142cd2cac  410fb6449a03         movzx    eax, byte ptr [r10 + rbx*4 + 3]
0000000142cd2cb2  410f28e2             movaps   xmm4, xmm10
0000000142cd2cb6  0f28cf               movaps   xmm1, xmm7
0000000142cd2cb9  3bc7                 cmp      eax, edi
0000000142cd2cbb  0f850ffeffff         jne      0x142cd2ad0
0000000142cd2cc1  49ffc6               inc      r14
0000000142cd2cc4  4d3bf7               cmp      r14, r15
0000000142cd2cc7  0f8cc3fdffff         jl       0x142cd2a90
0000000142cd2ccd  440f28b42400110000   movaps   xmm14, xmmword ptr [rsp + 0x1100]
0000000142cd2cd6  440f28ac2410110000   movaps   xmm13, xmmword ptr [rsp + 0x1110]
0000000142cd2cdf  440f289c2430110000   movaps   xmm11, xmmword ptr [rsp + 0x1130]
0000000142cd2ce8  4c8ba424d0110000     mov      r12, qword ptr [rsp + 0x11d0]
0000000142cd2cf0  488bbc24c0110000     mov      rdi, qword ptr [rsp + 0x11c0]
0000000142cd2cf8  0f287dc0             movaps   xmm7, xmmword ptr [rbp - 0x40]
0000000142cd2cfc  440f284dd0           movaps   xmm9, xmmword ptr [rbp - 0x30]
0000000142cd2d01  440f2855e0           movaps   xmm10, xmmword ptr [rbp - 0x20]
0000000142cd2d06  440f28a42420110000   movaps   xmm12, xmmword ptr [rsp + 0x1120]
0000000142cd2d0f  0f28c6               movaps   xmm0, xmm6
0000000142cd2d12  0fc205e6a1910001     cmpltps  xmm0, xmmword ptr [rip + 0x91a1e6]
0000000142cd2d1a  4c8bbc24d8110000     mov      r15, qword ptr [rsp + 0x11d8]
0000000142cd2d22  0f50c0               movmskps eax, xmm0
0000000142cd2d25  83f80f               cmp      eax, 0xf
0000000142cd2d28  7452                 je       0x142cd2d7c
0000000142cd2d2a  0f285c2440           movaps   xmm3, xmmword ptr [rsp + 0x40]
0000000142cd2d2f  410f28c7             movaps   xmm0, xmm15
0000000142cd2d33  0f5ede               divps    xmm3, xmm6
0000000142cd2d36  0f59c3               mulps    xmm0, xmm3
0000000142cd2d39  0f28d3               movaps   xmm2, xmm3
0000000142cd2d3c  0fc6d3c9             shufps   xmm2, xmm3, 0xc9
0000000142cd2d40  410f59d1             mulps    xmm2, xmm9
0000000142cd2d44  0f59fb               mulps    xmm7, xmm3
0000000142cd2d47  0f5cd0               subps    xmm2, xmm0
0000000142cd2d4a  0f28c6               movaps   xmm0, xmm6
0000000142cd2d4d  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000142cd2d51  0f58d7               addps    xmm2, xmm7
0000000142cd2d54  0f28ca               movaps   xmm1, xmm2
0000000142cd2d57  440f59fa             mulps    xmm15, xmm2
0000000142cd2d5b  0fc6cac9             shufps   xmm1, xmm2, 0xc9
0000000142cd2d5f  410f59c9             mulps    xmm1, xmm9
0000000142cd2d63  410f5ccf             subps    xmm1, xmm15
0000000142cd2d67  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cd2d6b  0f58c9               addps    xmm1, xmm1
0000000142cd2d6e  0f58cb               addps    xmm1, xmm3
0000000142cd2d71  410f58ca             addps    xmm1, xmm10
0000000142cd2d75  410f114d00           movups   xmmword ptr [r13], xmm1
0000000142cd2d7a  eb08                 jmp      0x142cd2d84
0000000142cd2d7c  450f114500           movups   xmmword ptr [r13], xmm8
0000000142cd2d81  0f57c0               xorps    xmm0, xmm0
0000000142cd2d84  488b8de00f0000       mov      rcx, qword ptr [rbp + 0xfe0]
0000000142cd2d8b  4833cc               xor      rcx, rsp
0000000142cd2d8e  e8ad0f9fff           call     0x1426c3d40
0000000142cd2d93  4c8d9c2490110000     lea      r11, [rsp + 0x1190]
0000000142cd2d9b  410f2873f0           movaps   xmm6, xmmword ptr [r11 - 0x10]
0000000142cd2da0  410f287be0           movaps   xmm7, xmmword ptr [r11 - 0x20]
0000000142cd2da5  450f2843d0           movaps   xmm8, xmmword ptr [r11 - 0x30]
0000000142cd2daa  450f284bc0           movaps   xmm9, xmmword ptr [r11 - 0x40]
0000000142cd2daf  450f2853b0           movaps   xmm10, xmmword ptr [r11 - 0x50]
0000000142cd2db4  450f28bb60ffffff     movaps   xmm15, xmmword ptr [r11 - 0xa0]
0000000142cd2dbc  498be3               mov      rsp, r11
0000000142cd2dbf  415e                 pop      r14
0000000142cd2dc1  415d                 pop      r13
0000000142cd2dc3  5e                   pop      rsi
0000000142cd2dc4  5b                   pop      rbx
0000000142cd2dc5  5d                   pop      rbp
0000000142cd2dc6  c3                   ret      
