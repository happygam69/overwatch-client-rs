; 0x142ce8870..0x142cea791 linear .pdata disassembly
0000000142ce8870  4055                 push     rbp
0000000142ce8872  56                   push     rsi
0000000142ce8873  4156                 push     r14
0000000142ce8875  4157                 push     r15
0000000142ce8877  488dac2418ffffff     lea      rbp, [rsp - 0xe8]
0000000142ce887f  4881ece8010000       sub      rsp, 0x1e8
0000000142ce8886  4533f6               xor      r14d, r14d
0000000142ce8889  488bf1               mov      rsi, rcx
0000000142ce888c  4c89b100030000       mov      qword ptr [rcx + 0x300], r14
0000000142ce8893  4c8bfa               mov      r15, rdx
0000000142ce8896  4c89b108030000       mov      qword ptr [rcx + 0x308], r14
0000000142ce889d  4c89b110030000       mov      qword ptr [rcx + 0x310], r14
0000000142ce88a4  4c89b118030000       mov      qword ptr [rcx + 0x318], r14
0000000142ce88ab  4c89b120030000       mov      qword ptr [rcx + 0x320], r14
0000000142ce88b2  4489b128030000       mov      dword ptr [rcx + 0x328], r14d
0000000142ce88b9  488d4c2460           lea      rcx, [rsp + 0x60]
0000000142ce88be  e8fd480100           call     0x142cfd1c0
0000000142ce88c3  488d4c2438           lea      rcx, [rsp + 0x38]
0000000142ce88c8  e8f3480100           call     0x142cfd1c0
0000000142ce88cd  45387774             cmp      byte ptr [r15 + 0x74], r14b
0000000142ce88d1  741e                 je       0x142ce88f1
0000000142ce88d3  4d8b4740             mov      r8, qword ptr [r15 + 0x40]
0000000142ce88d7  498d5710             lea      rdx, [r15 + 0x10]
0000000142ce88db  488bce               mov      rcx, rsi
0000000142ce88de  e89db5ffff           call     0x142ce3e80
0000000142ce88e3  4881c4e8010000       add      rsp, 0x1e8
0000000142ce88ea  415f                 pop      r15
0000000142ce88ec  415e                 pop      r14
0000000142ce88ee  5e                   pop      rsi
0000000142ce88ef  5d                   pop      rbp
0000000142ce88f0  c3                   ret      
0000000142ce88f1  f3410f100f           movss    xmm1, dword ptr [r15]
0000000142ce88f6  488d8e40030000       lea      rcx, [rsi + 0x340]
0000000142ce88fd  f30f5c09             subss    xmm1, dword ptr [rcx]
0000000142ce8901  f30f101587683800     movss    xmm2, dword ptr [rip + 0x386887]
0000000142ce8909  48899c2420020000     mov      qword ptr [rsp + 0x220], rbx
0000000142ce8911  4889bc24e0010000     mov      qword ptr [rsp + 0x1e0], rdi
0000000142ce8919  4c89ac24d0010000     mov      qword ptr [rsp + 0x1d0], r13
0000000142ce8921  f30f590d271c2a00     mulss    xmm1, dword ptr [rip + 0x2a1c27]
0000000142ce8929  c74424308988883d     mov      dword ptr [rsp + 0x30], 0x3d888889
0000000142ce8931  0f29b424c0010000     movaps   xmmword ptr [rsp + 0x1c0], xmm6
0000000142ce8939  0f29bc24b0010000     movaps   xmmword ptr [rsp + 0x1b0], xmm7
0000000142ce8941  f30f5809             addss    xmm1, dword ptr [rcx]
0000000142ce8945  440f29942480010000   movaps   xmmword ptr [rsp + 0x180], xmm10
0000000142ce894e  440f299c2470010000   movaps   xmmword ptr [rsp + 0x170], xmm11
0000000142ce8957  440f29a42460010000   movaps   xmmword ptr [rsp + 0x160], xmm12
0000000142ce8960  440f29ac2450010000   movaps   xmmword ptr [rsp + 0x150], xmm13
0000000142ce8969  0f2fca               comiss   xmm1, xmm2
0000000142ce896c  440f29b42440010000   movaps   xmmword ptr [rsp + 0x140], xmm14
0000000142ce8975  f30f1109             movss    dword ptr [rcx], xmm1
0000000142ce8979  440f29bc2430010000   movaps   xmmword ptr [rsp + 0x130], xmm15
0000000142ce8982  7214                 jb       0x142ce8998
0000000142ce8984  0f2f0d897a5900       comiss   xmm1, dword ptr [rip + 0x597a89]
0000000142ce898b  488d442430           lea      rax, [rsp + 0x30]
0000000142ce8990  480f46c1             cmovbe   rax, rcx
0000000142ce8994  f30f1010             movss    xmm2, dword ptr [rax]
0000000142ce8998  f3440f103d43212900   movss    xmm15, dword ptr [rip + 0x292143]
0000000142ce89a1  ff8648030000         inc      dword ptr [rsi + 0x348]
0000000142ce89a7  410f28c7             movaps   xmm0, xmm15
0000000142ce89ab  66440f6f1dbc834200   movdqa   xmm11, xmmword ptr [rip + 0x4283bc]
0000000142ce89b4  66440f6f25a3834200   movdqa   xmm12, xmmword ptr [rip + 0x4283a3]
0000000142ce89bd  660f6f3d1bd72900     movdqa   xmm7, xmmword ptr [rip + 0x29d71b]
0000000142ce89c5  66440f6f3582834200   movdqa   xmm14, xmmword ptr [rip + 0x428382]
0000000142ce89ce  66440f6f2d19d92b00   movdqa   xmm13, xmmword ptr [rip + 0x2bd919]
0000000142ce89d7  66440f6f1550866a00   movdqa   xmm10, xmmword ptr [rip + 0x6a8650]
0000000142ce89e0  660f6f0d08212900     movdqa   xmm1, xmmword ptr [rip + 0x292108]
0000000142ce89e8  f30f5ec2             divss    xmm0, xmm2
0000000142ce89ec  440f298424a0010000   movaps   xmmword ptr [rsp + 0x1a0], xmm8
0000000142ce89f5  f30f118644030000     movss    dword ptr [rsi + 0x344], xmm0
0000000142ce89fd  f30f1111             movss    dword ptr [rcx], xmm2
0000000142ce8a01  440f298c2490010000   movaps   xmmword ptr [rsp + 0x190], xmm9
0000000142ce8a0a  4438b6f5020000       cmp      byte ptr [rsi + 0x2f5], r14b
0000000142ce8a11  0f85cc080000         jne      0x142ce92e3
0000000142ce8a17  458bd6               mov      r10d, r14d
0000000142ce8a1a  0f28151f885b01       movaps   xmm2, xmmword ptr [rip + 0x15b881f]
0000000142ce8a21  0f1086e0010000       movups   xmm0, xmmword ptr [rsi + 0x1e0]
0000000142ce8a28  0f108ef0010000       movups   xmm1, xmmword ptr [rsi + 0x1f0]
0000000142ce8a2f  0f1186b0010000       movups   xmmword ptr [rsi + 0x1b0], xmm0
0000000142ce8a36  0f108600020000       movups   xmm0, xmmword ptr [rsi + 0x200]
0000000142ce8a3d  0f118ec0010000       movups   xmmword ptr [rsi + 0x1c0], xmm1
0000000142ce8a44  0f1186d0010000       movups   xmmword ptr [rsi + 0x1d0], xmm0
0000000142ce8a4b  410f104710           movups   xmm0, xmmword ptr [r15 + 0x10]
0000000142ce8a50  0f1186e0010000       movups   xmmword ptr [rsi + 0x1e0], xmm0
0000000142ce8a57  410f104f20           movups   xmm1, xmmword ptr [r15 + 0x20]
0000000142ce8a5c  0f118ef0010000       movups   xmmword ptr [rsi + 0x1f0], xmm1
0000000142ce8a63  410f104730           movups   xmm0, xmmword ptr [r15 + 0x30]
0000000142ce8a68  0f118600020000       movups   xmmword ptr [rsi + 0x200], xmm0
0000000142ce8a6f  0f5fc2               maxps    xmm0, xmm2
0000000142ce8a72  0f118600020000       movups   xmmword ptr [rsi + 0x200], xmm0
0000000142ce8a79  66443bb6fa000000     cmp      r14w, word ptr [rsi + 0xfa]
0000000142ce8a81  0f8df8030000         jge      0x142ce8e7f
0000000142ce8a87  66440f6f1560c13b00   movdqa   xmm10, xmmword ptr [rip + 0x3bc160]
0000000142ce8a90  4d8bde               mov      r11, r14
0000000142ce8a93  4d8bce               mov      r9, r14
0000000142ce8a96  66440f6fff           movdqa   xmm15, xmm7
0000000142ce8a9b  0f1f440000           nop      dword ptr [rax + rax]
0000000142ce8aa0  488b86d0000000       mov      rax, qword ptr [rsi + 0xd0]
0000000142ce8aa7  4a0fbf0c08           movsx    rcx, word ptr [rax + r9]
0000000142ce8aac  83f9ff               cmp      ecx, -1
0000000142ce8aaf  0f849d030000         je       0x142ce8e52
0000000142ce8ab5  488b8668010000       mov      rax, qword ptr [rsi + 0x168]
0000000142ce8abc  488d1449             lea      rdx, [rcx + rcx*2]
0000000142ce8ac0  4803d2               add      rdx, rdx
0000000142ce8ac3  4c8bc1               mov      r8, rcx
0000000142ce8ac6  488b8e60010000       mov      rcx, qword ptr [rsi + 0x160]
0000000142ce8acd  450f28cd             movaps   xmm9, xmm13
0000000142ce8ad1  0f1004d0             movups   xmm0, xmmword ptr [rax + rdx*8]
0000000142ce8ad5  0f1104d1             movups   xmmword ptr [rcx + rdx*8], xmm0
0000000142ce8ad9  0f104cd010           movups   xmm1, xmmword ptr [rax + rdx*8 + 0x10]
0000000142ce8ade  0f114cd110           movups   xmmword ptr [rcx + rdx*8 + 0x10], xmm1
0000000142ce8ae3  0f1044d020           movups   xmm0, xmmword ptr [rax + rdx*8 + 0x20]
0000000142ce8ae8  0f1144d120           movups   xmmword ptr [rcx + rdx*8 + 0x20], xmm0
0000000142ce8aed  498b4740             mov      rax, qword ptr [r15 + 0x40]
0000000142ce8af1  488b8e68010000       mov      rcx, qword ptr [rsi + 0x168]
0000000142ce8af8  420f100418           movups   xmm0, xmmword ptr [rax + r11]
0000000142ce8afd  0f1104d1             movups   xmmword ptr [rcx + rdx*8], xmm0
0000000142ce8b01  420f104c1810         movups   xmm1, xmmword ptr [rax + r11 + 0x10]
0000000142ce8b07  0f114cd110           movups   xmmword ptr [rcx + rdx*8 + 0x10], xmm1
0000000142ce8b0c  420f10441820         movups   xmm0, xmmword ptr [rax + r11 + 0x20]
0000000142ce8b12  0f1144d120           movups   xmmword ptr [rcx + rdx*8 + 0x20], xmm0
0000000142ce8b17  488b8660010000       mov      rax, qword ptr [rsi + 0x160]
0000000142ce8b1e  0f1044d020           movups   xmm0, xmmword ptr [rax + rdx*8 + 0x20]
0000000142ce8b23  0f5fc2               maxps    xmm0, xmm2
0000000142ce8b26  0f1144d020           movups   xmmword ptr [rax + rdx*8 + 0x20], xmm0
0000000142ce8b2b  488b8668010000       mov      rax, qword ptr [rsi + 0x168]
0000000142ce8b32  0f1044d020           movups   xmm0, xmmword ptr [rax + rdx*8 + 0x20]
0000000142ce8b37  0f5fc2               maxps    xmm0, xmm2
0000000142ce8b3a  0f1144d020           movups   xmmword ptr [rax + rdx*8 + 0x20], xmm0
0000000142ce8b3f  488b8660010000       mov      rax, qword ptr [rsi + 0x160]
0000000142ce8b46  488b8e68010000       mov      rcx, qword ptr [rsi + 0x168]
0000000142ce8b4d  0f103cd0             movups   xmm7, xmmword ptr [rax + rdx*8]
0000000142ce8b51  0f105cd110           movups   xmm3, xmmword ptr [rcx + rdx*8 + 0x10]
0000000142ce8b56  0f1064d010           movups   xmm4, xmmword ptr [rax + rdx*8 + 0x10]
0000000142ce8b5b  440f28c3             movaps   xmm8, xmm3
0000000142ce8b5f  440f5e4cd020         divps    xmm9, xmmword ptr [rax + rdx*8 + 0x20]
0000000142ce8b65  440fc6c31b           shufps   xmm8, xmm3, 0x1b
0000000142ce8b6a  410f57e6             xorps    xmm4, xmm14
0000000142ce8b6e  440f594cd120         mulps    xmm9, xmmword ptr [rcx + rdx*8 + 0x20]
0000000142ce8b74  0f28d3               movaps   xmm2, xmm3
0000000142ce8b77  0fc6d34e             shufps   xmm2, xmm3, 0x4e
0000000142ce8b7b  0f28c4               movaps   xmm0, xmm4
0000000142ce8b7e  0fc6c400             shufps   xmm0, xmm4, 0
0000000142ce8b82  0f28cc               movaps   xmm1, xmm4
0000000142ce8b85  0fc6ccff             shufps   xmm1, xmm4, 0xff
0000000142ce8b89  450f57c3             xorps    xmm8, xmm11
0000000142ce8b8d  0f59cb               mulps    xmm1, xmm3
0000000142ce8b90  410f57d4             xorps    xmm2, xmm12
0000000142ce8b94  440f59c0             mulps    xmm8, xmm0
0000000142ce8b98  0f28c4               movaps   xmm0, xmm4
0000000142ce8b9b  0fc6c455             shufps   xmm0, xmm4, 0x55
0000000142ce8b9f  0f59d0               mulps    xmm2, xmm0
0000000142ce8ba2  440f58c1             addps    xmm8, xmm1
0000000142ce8ba6  0fc6dbb1             shufps   xmm3, xmm3, 0xb1
0000000142ce8baa  410f57df             xorps    xmm3, xmm15
0000000142ce8bae  0fc6e4aa             shufps   xmm4, xmm4, 0xaa
0000000142ce8bb2  0f59dc               mulps    xmm3, xmm4
0000000142ce8bb5  0f28cf               movaps   xmm1, xmm7
0000000142ce8bb8  0fc6cfc9             shufps   xmm1, xmm7, 0xc9
0000000142ce8bbc  440f58c2             addps    xmm8, xmm2
0000000142ce8bc0  440f58c3             addps    xmm8, xmm3
0000000142ce8bc4  410f59c8             mulps    xmm1, xmm8
0000000142ce8bc8  410f28d0             movaps   xmm2, xmm8
0000000142ce8bcc  410fc6d0c9           shufps   xmm2, xmm8, 0xc9
0000000142ce8bd1  410f28e0             movaps   xmm4, xmm8
0000000142ce8bd5  0f28c2               movaps   xmm0, xmm2
0000000142ce8bd8  410fc6e0ff           shufps   xmm4, xmm8, 0xff
0000000142ce8bdd  0f59c7               mulps    xmm0, xmm7
0000000142ce8be0  410f28d8             movaps   xmm3, xmm8
0000000142ce8be4  410f58d8             addps    xmm3, xmm8
0000000142ce8be8  0f5cc8               subps    xmm1, xmm0
0000000142ce8beb  0f28c4               movaps   xmm0, xmm4
0000000142ce8bee  0f59c7               mulps    xmm0, xmm7
0000000142ce8bf1  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ce8bf5  0f58c8               addps    xmm1, xmm0
0000000142ce8bf8  0f28f1               movaps   xmm6, xmm1
0000000142ce8bfb  0fc6f1c9             shufps   xmm6, xmm1, 0xc9
0000000142ce8bff  410f59f0             mulps    xmm6, xmm8
0000000142ce8c03  0f59ca               mulps    xmm1, xmm2
0000000142ce8c06  0f28d3               movaps   xmm2, xmm3
0000000142ce8c09  0f5cf1               subps    xmm6, xmm1
0000000142ce8c0c  0fc6f6c9             shufps   xmm6, xmm6, 0xc9
0000000142ce8c10  488b8670010000       mov      rax, qword ptr [rsi + 0x170]
0000000142ce8c17  0f58f6               addps    xmm6, xmm6
0000000142ce8c1a  410f59d0             mulps    xmm2, xmm8
0000000142ce8c1e  0f28cb               movaps   xmm1, xmm3
0000000142ce8c21  49c1e006             shl      r8, 6
0000000142ce8c25  0fc6cbe6             shufps   xmm1, xmm3, 0xe6
0000000142ce8c29  410f28ea             movaps   xmm5, xmm10
0000000142ce8c2d  450fc6c0d0           shufps   xmm8, xmm8, 0xd0
0000000142ce8c32  410f59c8             mulps    xmm1, xmm8
0000000142ce8c36  0f58f7               addps    xmm6, xmm7
0000000142ce8c39  0f28c2               movaps   xmm0, xmm2
0000000142ce8c3c  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142ce8c40  0fc6c2c1             shufps   xmm0, xmm2, 0xc1
0000000142ce8c44  0f5405f5be3b00       andps    xmm0, xmmword ptr [rip + 0x3bbef5]
0000000142ce8c4b  0f59dc               mulps    xmm3, xmm4
0000000142ce8c4e  0f5ce8               subps    xmm5, xmm0
0000000142ce8c51  0fc6d2da             shufps   xmm2, xmm2, 0xda
0000000142ce8c55  0f5415e4be3b00       andps    xmm2, xmmword ptr [rip + 0x3bbee4]
0000000142ce8c5c  410f59f1             mulps    xmm6, xmm9
0000000142ce8c60  0f5cea               subps    xmm5, xmm2
0000000142ce8c63  0f28e3               movaps   xmm4, xmm3
0000000142ce8c66  0f58e1               addps    xmm4, xmm1
0000000142ce8c69  0f5ccb               subps    xmm1, xmm3
0000000142ce8c6c  0f28d5               movaps   xmm2, xmm5
0000000142ce8c6f  0f28c4               movaps   xmm0, xmm4
0000000142ce8c72  0fc6c149             shufps   xmm0, xmm1, 0x49
0000000142ce8c76  0fc6e1a0             shufps   xmm4, xmm1, 0xa0
0000000142ce8c7a  0f28cd               movaps   xmm1, xmm5
0000000142ce8c7d  0fc6c078             shufps   xmm0, xmm0, 0x78
0000000142ce8c81  0fc6d04c             shufps   xmm2, xmm0, 0x4c
0000000142ce8c85  0fc6c8ed             shufps   xmm1, xmm0, 0xed
0000000142ce8c89  0f1004d1             movups   xmm0, xmmword ptr [rcx + rdx*8]
0000000142ce8c8d  0fc6d278             shufps   xmm2, xmm2, 0x78
0000000142ce8c91  0f5cc6               subps    xmm0, xmm6
0000000142ce8c94  410f59d1             mulps    xmm2, xmm9
0000000142ce8c98  0fc6c972             shufps   xmm1, xmm1, 0x72
0000000142ce8c9c  410f59c9             mulps    xmm1, xmm9
0000000142ce8ca0  420f111400           movups   xmmword ptr [rax + r8], xmm2
0000000142ce8ca5  0fc6e488             shufps   xmm4, xmm4, 0x88
0000000142ce8ca9  0fc6e5e4             shufps   xmm4, xmm5, 0xe4
0000000142ce8cad  420f114c0010         movups   xmmword ptr [rax + r8 + 0x10], xmm1
0000000142ce8cb3  410f59e1             mulps    xmm4, xmm9
0000000142ce8cb7  450f28cd             movaps   xmm9, xmm13
0000000142ce8cbb  420f11640020         movups   xmmword ptr [rax + r8 + 0x20], xmm4
0000000142ce8cc1  420f11440030         movups   xmmword ptr [rax + r8 + 0x30], xmm0
0000000142ce8cc7  488b86c8000000       mov      rax, qword ptr [rsi + 0xc8]
0000000142ce8cce  488b8e68010000       mov      rcx, qword ptr [rsi + 0x168]
0000000142ce8cd5  440f5e4cd020         divps    xmm9, xmmword ptr [rax + rdx*8 + 0x20]
0000000142ce8cdb  0f105cd110           movups   xmm3, xmmword ptr [rcx + rdx*8 + 0x10]
0000000142ce8ce0  0f103cd0             movups   xmm7, xmmword ptr [rax + rdx*8]
0000000142ce8ce4  440f28c3             movaps   xmm8, xmm3
0000000142ce8ce8  0f1064d010           movups   xmm4, xmmword ptr [rax + rdx*8 + 0x10]
0000000142ce8ced  0f28d3               movaps   xmm2, xmm3
0000000142ce8cf0  440f594cd120         mulps    xmm9, xmmword ptr [rcx + rdx*8 + 0x20]
0000000142ce8cf6  410f57e6             xorps    xmm4, xmm14
0000000142ce8cfa  440fc6c31b           shufps   xmm8, xmm3, 0x1b
0000000142ce8cff  0f28c4               movaps   xmm0, xmm4
0000000142ce8d02  0fc6d34e             shufps   xmm2, xmm3, 0x4e
0000000142ce8d06  450f57c3             xorps    xmm8, xmm11
0000000142ce8d0a  0fc6c400             shufps   xmm0, xmm4, 0
0000000142ce8d0e  410f57d4             xorps    xmm2, xmm12
0000000142ce8d12  440f59c0             mulps    xmm8, xmm0
0000000142ce8d16  0f28cc               movaps   xmm1, xmm4
0000000142ce8d19  0fc6ccff             shufps   xmm1, xmm4, 0xff
0000000142ce8d1d  0f28c4               movaps   xmm0, xmm4
0000000142ce8d20  0f59cb               mulps    xmm1, xmm3
0000000142ce8d23  0fc6c455             shufps   xmm0, xmm4, 0x55
0000000142ce8d27  0f59d0               mulps    xmm2, xmm0
0000000142ce8d2a  440f58c1             addps    xmm8, xmm1
0000000142ce8d2e  0fc6dbb1             shufps   xmm3, xmm3, 0xb1
0000000142ce8d32  410f57df             xorps    xmm3, xmm15
0000000142ce8d36  0fc6e4aa             shufps   xmm4, xmm4, 0xaa
0000000142ce8d3a  0f59dc               mulps    xmm3, xmm4
0000000142ce8d3d  0f28cf               movaps   xmm1, xmm7
0000000142ce8d40  0fc6cfc9             shufps   xmm1, xmm7, 0xc9
0000000142ce8d44  440f58c2             addps    xmm8, xmm2
0000000142ce8d48  440f58c3             addps    xmm8, xmm3
0000000142ce8d4c  410f28d0             movaps   xmm2, xmm8
0000000142ce8d50  410f59c8             mulps    xmm1, xmm8
0000000142ce8d54  410fc6d0c9           shufps   xmm2, xmm8, 0xc9
0000000142ce8d59  0f28c2               movaps   xmm0, xmm2
0000000142ce8d5c  488b8678010000       mov      rax, qword ptr [rsi + 0x178]
0000000142ce8d63  410f28e0             movaps   xmm4, xmm8
0000000142ce8d67  0f59c7               mulps    xmm0, xmm7
0000000142ce8d6a  410f28d8             movaps   xmm3, xmm8
0000000142ce8d6e  410fc6e0ff           shufps   xmm4, xmm8, 0xff
0000000142ce8d73  410f58d8             addps    xmm3, xmm8
0000000142ce8d77  410f28ea             movaps   xmm5, xmm10
0000000142ce8d7b  0f5cc8               subps    xmm1, xmm0
0000000142ce8d7e  0f28c4               movaps   xmm0, xmm4
0000000142ce8d81  0f59c7               mulps    xmm0, xmm7
0000000142ce8d84  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ce8d88  0f58c8               addps    xmm1, xmm0
0000000142ce8d8b  0f28f1               movaps   xmm6, xmm1
0000000142ce8d8e  0fc6f1c9             shufps   xmm6, xmm1, 0xc9
0000000142ce8d92  0f59ca               mulps    xmm1, xmm2
0000000142ce8d95  0f28d3               movaps   xmm2, xmm3
0000000142ce8d98  410f59d0             mulps    xmm2, xmm8
0000000142ce8d9c  410f59f0             mulps    xmm6, xmm8
0000000142ce8da0  450fc6c0d0           shufps   xmm8, xmm8, 0xd0
0000000142ce8da5  0f28c2               movaps   xmm0, xmm2
0000000142ce8da8  0fc6c2c1             shufps   xmm0, xmm2, 0xc1
0000000142ce8dac  0f54058dbd3b00       andps    xmm0, xmmword ptr [rip + 0x3bbd8d]
0000000142ce8db3  0f5cf1               subps    xmm6, xmm1
0000000142ce8db6  0f5ce8               subps    xmm5, xmm0
0000000142ce8db9  0fc6d2da             shufps   xmm2, xmm2, 0xda
0000000142ce8dbd  0f54157cbd3b00       andps    xmm2, xmmword ptr [rip + 0x3bbd7c]
0000000142ce8dc4  0f28c3               movaps   xmm0, xmm3
0000000142ce8dc7  0fc6c3e6             shufps   xmm0, xmm3, 0xe6
0000000142ce8dcb  440f59c0             mulps    xmm8, xmm0
0000000142ce8dcf  0f5cea               subps    xmm5, xmm2
0000000142ce8dd2  0fc6f6c9             shufps   xmm6, xmm6, 0xc9
0000000142ce8dd6  0f58f6               addps    xmm6, xmm6
0000000142ce8dd9  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142ce8ddd  0f59dc               mulps    xmm3, xmm4
0000000142ce8de0  0f28d5               movaps   xmm2, xmm5
0000000142ce8de3  0f28cd               movaps   xmm1, xmm5
0000000142ce8de6  0f58f7               addps    xmm6, xmm7
0000000142ce8de9  0f28e3               movaps   xmm4, xmm3
0000000142ce8dec  410f58e0             addps    xmm4, xmm8
0000000142ce8df0  440f5cc3             subps    xmm8, xmm3
0000000142ce8df4  410f59f1             mulps    xmm6, xmm9
0000000142ce8df8  0f28c4               movaps   xmm0, xmm4
0000000142ce8dfb  410fc6c049           shufps   xmm0, xmm8, 0x49
0000000142ce8e00  0fc6c078             shufps   xmm0, xmm0, 0x78
0000000142ce8e04  0fc6d04c             shufps   xmm2, xmm0, 0x4c
0000000142ce8e08  0fc6c8ed             shufps   xmm1, xmm0, 0xed
0000000142ce8e0c  0f1004d1             movups   xmm0, xmmword ptr [rcx + rdx*8]
0000000142ce8e10  410fc6e0a0           shufps   xmm4, xmm8, 0xa0
0000000142ce8e15  0f5cc6               subps    xmm0, xmm6
0000000142ce8e18  0fc6d278             shufps   xmm2, xmm2, 0x78
0000000142ce8e1c  0fc6e488             shufps   xmm4, xmm4, 0x88
0000000142ce8e20  410f59d1             mulps    xmm2, xmm9
0000000142ce8e24  0fc6c972             shufps   xmm1, xmm1, 0x72
0000000142ce8e28  0fc6e5e4             shufps   xmm4, xmm5, 0xe4
0000000142ce8e2c  410f59c9             mulps    xmm1, xmm9
0000000142ce8e30  420f111400           movups   xmmword ptr [rax + r8], xmm2
0000000142ce8e35  0f281504845b01       movaps   xmm2, xmmword ptr [rip + 0x15b8404]
0000000142ce8e3c  410f59e1             mulps    xmm4, xmm9
0000000142ce8e40  420f114c0010         movups   xmmword ptr [rax + r8 + 0x10], xmm1
0000000142ce8e46  420f11640020         movups   xmmword ptr [rax + r8 + 0x20], xmm4
0000000142ce8e4c  420f11440030         movups   xmmword ptr [rax + r8 + 0x30], xmm0
0000000142ce8e52  0fbf86fa000000       movsx    eax, word ptr [rsi + 0xfa]
0000000142ce8e59  41ffc2               inc      r10d
0000000142ce8e5c  4983c102             add      r9, 2
0000000142ce8e60  4983c330             add      r11, 0x30
0000000142ce8e64  443bd0               cmp      r10d, eax
0000000142ce8e67  0f8c33fcffff         jl       0x142ce8aa0
0000000142ce8e6d  f3440f103d6e1c2900   movss    xmm15, dword ptr [rip + 0x291c6e]
0000000142ce8e76  66440f6f15b1816a00   movdqa   xmm10, xmmword ptr [rip + 0x6a81b1]
0000000142ce8e7f  458bce               mov      r9d, r14d
0000000142ce8e82  66443bb6fe000000     cmp      r14w, word ptr [rsi + 0xfe]
0000000142ce8e8a  0f8d8b030000         jge      0x142ce921b
0000000142ce8e90  66440f6f0d47d22900   movdqa   xmm9, xmmword ptr [rip + 0x29d247]
0000000142ce8e99  498bd6               mov      rdx, r14
0000000142ce8e9c  66440f6f3d4bbd3b00   movdqa   xmm15, xmmword ptr [rip + 0x3bbd4b]
0000000142ce8ea5  66440f6f35421c2900   movdqa   xmm14, xmmword ptr [rip + 0x291c42]
0000000142ce8eae  6690                 nop      
0000000142ce8eb0  4c8b8680010000       mov      r8, qword ptr [rsi + 0x180]
0000000142ce8eb7  420f10440250         movups   xmm0, xmmword ptr [rdx + r8 + 0x50]
0000000142ce8ebd  4a0fbf8402a0010000   movsx    rax, word ptr [rdx + r8 + 0x1a0]
0000000142ce8ec6  420f10640210         movups   xmm4, xmmword ptr [rdx + r8 + 0x10]
0000000142ce8ecc  420f103c02           movups   xmm7, xmmword ptr [rdx + r8]
0000000142ce8ed1  420f104c0260         movups   xmm1, xmmword ptr [rdx + r8 + 0x60]
0000000142ce8ed7  420f11440220         movups   xmmword ptr [rdx + r8 + 0x20], xmm0
0000000142ce8edd  420f10440270         movups   xmm0, xmmword ptr [rdx + r8 + 0x70]
0000000142ce8ee3  420f114c0230         movups   xmmword ptr [rdx + r8 + 0x30], xmm1
0000000142ce8ee9  420f108c02d0000000   movups   xmm1, xmmword ptr [rdx + r8 + 0xd0]
0000000142ce8ef2  420f11440240         movups   xmmword ptr [rdx + r8 + 0x40], xmm0
0000000142ce8ef8  420f108402c0000000   movups   xmm0, xmmword ptr [rdx + r8 + 0xc0]
0000000142ce8f01  420f11840280000000   movups   xmmword ptr [rdx + r8 + 0x80], xmm0
0000000142ce8f0a  420f108402e0000000   movups   xmm0, xmmword ptr [rdx + r8 + 0xe0]
0000000142ce8f13  420f118c0290000000   movups   xmmword ptr [rdx + r8 + 0x90], xmm1
0000000142ce8f1c  420f108c02f0000000   movups   xmm1, xmmword ptr [rdx + r8 + 0xf0]
0000000142ce8f25  420f118402a0000000   movups   xmmword ptr [rdx + r8 + 0xa0], xmm0
0000000142ce8f2e  420f118c02b0000000   movups   xmmword ptr [rdx + r8 + 0xb0], xmm1
0000000142ce8f37  0f282de21d3800       movaps   xmm5, xmmword ptr [rip + 0x381de2]
0000000142ce8f3e  6683f8ff             cmp      ax, -1
0000000142ce8f42  0f84b8000000         je       0x142ce9000
0000000142ce8f48  488d0c40             lea      rcx, [rax + rax*2]
0000000142ce8f4c  488b8668010000       mov      rax, qword ptr [rsi + 0x168]
0000000142ce8f53  4803c9               add      rcx, rcx
0000000142ce8f56  0f105cc810           movups   xmm3, xmmword ptr [rax + rcx*8 + 0x10]
0000000142ce8f5b  440f1044c820         movups   xmm8, xmmword ptr [rax + rcx*8 + 0x20]
0000000142ce8f61  0f28d3               movaps   xmm2, xmm3
0000000142ce8f64  0fc6d3c9             shufps   xmm2, xmm3, 0xc9
0000000142ce8f68  410f59f8             mulps    xmm7, xmm8
0000000142ce8f6c  0f28c2               movaps   xmm0, xmm2
0000000142ce8f6f  440f59c5             mulps    xmm8, xmm5
0000000142ce8f73  0f28eb               movaps   xmm5, xmm3
0000000142ce8f76  0fc6eb1b             shufps   xmm5, xmm3, 0x1b
0000000142ce8f7a  0f59c7               mulps    xmm0, xmm7
0000000142ce8f7d  410f57eb             xorps    xmm5, xmm11
0000000142ce8f81  0f28cf               movaps   xmm1, xmm7
0000000142ce8f84  0fc6cfc9             shufps   xmm1, xmm7, 0xc9
0000000142ce8f88  0f59cb               mulps    xmm1, xmm3
0000000142ce8f8b  0f5cc8               subps    xmm1, xmm0
0000000142ce8f8e  0f28c3               movaps   xmm0, xmm3
0000000142ce8f91  0fc6c3ff             shufps   xmm0, xmm3, 0xff
0000000142ce8f95  0f59c7               mulps    xmm0, xmm7
0000000142ce8f98  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ce8f9c  0f58c1               addps    xmm0, xmm1
0000000142ce8f9f  0f28cc               movaps   xmm1, xmm4
0000000142ce8fa2  0fc6ccff             shufps   xmm1, xmm4, 0xff
0000000142ce8fa6  0f59cb               mulps    xmm1, xmm3
0000000142ce8fa9  0f28f0               movaps   xmm6, xmm0
0000000142ce8fac  0fc6f0c9             shufps   xmm6, xmm0, 0xc9
0000000142ce8fb0  0f59c2               mulps    xmm0, xmm2
0000000142ce8fb3  0f28d3               movaps   xmm2, xmm3
0000000142ce8fb6  0f59f3               mulps    xmm6, xmm3
0000000142ce8fb9  0fc6d34e             shufps   xmm2, xmm3, 0x4e
0000000142ce8fbd  0fc6dbb1             shufps   xmm3, xmm3, 0xb1
0000000142ce8fc1  410f57d4             xorps    xmm2, xmm12
0000000142ce8fc5  410f57d9             xorps    xmm3, xmm9
0000000142ce8fc9  0f5cf0               subps    xmm6, xmm0
0000000142ce8fcc  0f28c4               movaps   xmm0, xmm4
0000000142ce8fcf  0fc6c400             shufps   xmm0, xmm4, 0
0000000142ce8fd3  0f59e8               mulps    xmm5, xmm0
0000000142ce8fd6  0f28c4               movaps   xmm0, xmm4
0000000142ce8fd9  0fc6c455             shufps   xmm0, xmm4, 0x55
0000000142ce8fdd  0fc6f6c9             shufps   xmm6, xmm6, 0xc9
0000000142ce8fe1  0f58f6               addps    xmm6, xmm6
0000000142ce8fe4  0f59d0               mulps    xmm2, xmm0
0000000142ce8fe7  0f58e9               addps    xmm5, xmm1
0000000142ce8fea  0fc6e4aa             shufps   xmm4, xmm4, 0xaa
0000000142ce8fee  0f59dc               mulps    xmm3, xmm4
0000000142ce8ff1  0f58f7               addps    xmm6, xmm7
0000000142ce8ff4  0f58ea               addps    xmm5, xmm2
0000000142ce8ff7  0f5834c8             addps    xmm6, xmmword ptr [rax + rcx*8]
0000000142ce8ffb  0f58eb               addps    xmm5, xmm3
0000000142ce8ffe  eb0a                 jmp      0x142ce900a
0000000142ce9000  440f28c5             movaps   xmm8, xmm5
0000000142ce9004  0f28f7               movaps   xmm6, xmm7
0000000142ce9007  0f28ec               movaps   xmm5, xmm4
0000000142ce900a  420f11740250         movups   xmmword ptr [rdx + r8 + 0x50], xmm6
0000000142ce9010  420f116c0260         movups   xmmword ptr [rdx + r8 + 0x60], xmm5
0000000142ce9016  460f11440270         movups   xmmword ptr [rdx + r8 + 0x70], xmm8
0000000142ce901c  0f28dd               movaps   xmm3, xmm5
0000000142ce901f  0f28cd               movaps   xmm1, xmm5
0000000142ce9022  0fc6cdd0             shufps   xmm1, xmm5, 0xd0
0000000142ce9026  0f58dd               addps    xmm3, xmm5
0000000142ce9029  410f28e7             movaps   xmm4, xmm15
0000000142ce902d  0f28d3               movaps   xmm2, xmm3
0000000142ce9030  0f59d5               mulps    xmm2, xmm5
0000000142ce9033  0fc6edff             shufps   xmm5, xmm5, 0xff
0000000142ce9037  0f28c2               movaps   xmm0, xmm2
0000000142ce903a  0fc6c2c1             shufps   xmm0, xmm2, 0xc1
0000000142ce903e  0f5405fbba3b00       andps    xmm0, xmmword ptr [rip + 0x3bbafb]
0000000142ce9045  0f5ce0               subps    xmm4, xmm0
0000000142ce9048  0fc6d2da             shufps   xmm2, xmm2, 0xda
0000000142ce904c  0f5415edba3b00       andps    xmm2, xmmword ptr [rip + 0x3bbaed]
0000000142ce9053  0f28c3               movaps   xmm0, xmm3
0000000142ce9056  0fc6c3e6             shufps   xmm0, xmm3, 0xe6
0000000142ce905a  0f59c8               mulps    xmm1, xmm0
0000000142ce905d  0f5ce2               subps    xmm4, xmm2
0000000142ce9060  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142ce9064  0f59eb               mulps    xmm5, xmm3
0000000142ce9067  0f28d4               movaps   xmm2, xmm4
0000000142ce906a  0f28dd               movaps   xmm3, xmm5
0000000142ce906d  0f58d9               addps    xmm3, xmm1
0000000142ce9070  0f5ccd               subps    xmm1, xmm5
0000000142ce9073  0f28c3               movaps   xmm0, xmm3
0000000142ce9076  0fc6c149             shufps   xmm0, xmm1, 0x49
0000000142ce907a  0fc6d9a0             shufps   xmm3, xmm1, 0xa0
0000000142ce907e  0f28cc               movaps   xmm1, xmm4
0000000142ce9081  0fc6c078             shufps   xmm0, xmm0, 0x78
0000000142ce9085  0fc6d04c             shufps   xmm2, xmm0, 0x4c
0000000142ce9089  0fc6c8ed             shufps   xmm1, xmm0, 0xed
0000000142ce908d  0fc6d278             shufps   xmm2, xmm2, 0x78
0000000142ce9091  410f59d0             mulps    xmm2, xmm8
0000000142ce9095  0fc6c972             shufps   xmm1, xmm1, 0x72
0000000142ce9099  410f59c8             mulps    xmm1, xmm8
0000000142ce909d  420f119402c0000000   movups   xmmword ptr [rdx + r8 + 0xc0], xmm2
0000000142ce90a6  0fc6db88             shufps   xmm3, xmm3, 0x88
0000000142ce90aa  420f118c02d0000000   movups   xmmword ptr [rdx + r8 + 0xd0], xmm1
0000000142ce90b3  0fc6dce4             shufps   xmm3, xmm4, 0xe4
0000000142ce90b7  410f59d8             mulps    xmm3, xmm8
0000000142ce90bb  420f119c02e0000000   movups   xmmword ptr [rdx + r8 + 0xe0], xmm3
0000000142ce90c4  420f11b402f0000000   movups   xmmword ptr [rdx + r8 + 0xf0], xmm6
0000000142ce90cd  420f10a402c0000000   movups   xmm4, xmmword ptr [rdx + r8 + 0xc0]
0000000142ce90d6  420f109c02d0000000   movups   xmm3, xmmword ptr [rdx + r8 + 0xd0]
0000000142ce90df  0f28fc               movaps   xmm7, xmm4
0000000142ce90e2  0fc6fcc9             shufps   xmm7, xmm4, 0xc9
0000000142ce90e6  0f28d3               movaps   xmm2, xmm3
0000000142ce90e9  0fc6d3c9             shufps   xmm2, xmm3, 0xc9
0000000142ce90ed  0f28c7               movaps   xmm0, xmm7
0000000142ce90f0  0f28f2               movaps   xmm6, xmm2
0000000142ce90f3  0f59c3               mulps    xmm0, xmm3
0000000142ce90f6  0f59f4               mulps    xmm6, xmm4
0000000142ce90f9  0f5cf0               subps    xmm6, xmm0
0000000142ce90fc  420f108402e0000000   movups   xmm0, xmmword ptr [rdx + r8 + 0xe0]
0000000142ce9105  0f59d0               mulps    xmm2, xmm0
0000000142ce9108  0f28c8               movaps   xmm1, xmm0
0000000142ce910b  0fc6c8c9             shufps   xmm1, xmm0, 0xc9
0000000142ce910f  0f28e9               movaps   xmm5, xmm1
0000000142ce9112  0f59f8               mulps    xmm7, xmm0
0000000142ce9115  0f59cc               mulps    xmm1, xmm4
0000000142ce9118  0f59eb               mulps    xmm5, xmm3
0000000142ce911b  0f5cf9               subps    xmm7, xmm1
0000000142ce911e  0f5cea               subps    xmm5, xmm2
0000000142ce9121  0fc6edc9             shufps   xmm5, xmm5, 0xc9
0000000142ce9125  0f28d5               movaps   xmm2, xmm5
0000000142ce9128  0f59d4               mulps    xmm2, xmm4
0000000142ce912b  0f28ca               movaps   xmm1, xmm2
0000000142ce912e  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142ce9132  f30f58d1             addss    xmm2, xmm1
0000000142ce9136  0f28c1               movaps   xmm0, xmm1
0000000142ce9139  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142ce913d  410f28ca             movaps   xmm1, xmm10
0000000142ce9141  f30f58d0             addss    xmm2, xmm0
0000000142ce9145  410f28c6             movaps   xmm0, xmm14
0000000142ce9149  0fc6d200             shufps   xmm2, xmm2, 0
0000000142ce914d  0f54c2               andps    xmm0, xmm2
0000000142ce9150  0fc2c801             cmpltps  xmm1, xmm0
0000000142ce9154  410f28c5             movaps   xmm0, xmm13
0000000142ce9158  0f5ec2               divps    xmm0, xmm2
0000000142ce915b  41ffc1               inc      r9d
0000000142ce915e  0fc6ffc9             shufps   xmm7, xmm7, 0xc9
0000000142ce9162  0f54c1               andps    xmm0, xmm1
0000000142ce9165  0fc6f6c9             shufps   xmm6, xmm6, 0xc9
0000000142ce9169  0f550d90b82900       andnps   xmm1, xmmword ptr [rip + 0x29b890]
0000000142ce9170  0f56c1               orps     xmm0, xmm1
0000000142ce9173  0f59f8               mulps    xmm7, xmm0
0000000142ce9176  0f28c8               movaps   xmm1, xmm0
0000000142ce9179  0f59cd               mulps    xmm1, xmm5
0000000142ce917c  0f59f0               mulps    xmm6, xmm0
0000000142ce917f  0f28e1               movaps   xmm4, xmm1
0000000142ce9182  0f16e7               movlhps  xmm4, xmm7
0000000142ce9185  0f5435b4b93b00       andps    xmm6, xmmword ptr [rip + 0x3bb9b4]
0000000142ce918c  0f28dc               movaps   xmm3, xmm4
0000000142ce918f  0f12f9               movhlps  xmm7, xmm1
0000000142ce9192  420f108c02f0000000   movups   xmm1, xmmword ptr [rdx + r8 + 0xf0]
0000000142ce919b  0f28d1               movaps   xmm2, xmm1
0000000142ce919e  0fc6dec8             shufps   xmm3, xmm6, 0xc8
0000000142ce91a2  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000142ce91a6  0f28c1               movaps   xmm0, xmm1
0000000142ce91a9  420f119c0200010000   movups   xmmword ptr [rdx + r8 + 0x100], xmm3
0000000142ce91b2  0fc6c100             shufps   xmm0, xmm1, 0
0000000142ce91b6  0fc6e6dd             shufps   xmm4, xmm6, 0xdd
0000000142ce91ba  420f11a40210010000   movups   xmmword ptr [rdx + r8 + 0x110], xmm4
0000000142ce91c3  0f59d4               mulps    xmm2, xmm4
0000000142ce91c6  0fc6fee8             shufps   xmm7, xmm6, 0xe8
0000000142ce91ca  420f11bc0220010000   movups   xmmword ptr [rdx + r8 + 0x120], xmm7
0000000142ce91d3  0f59c3               mulps    xmm0, xmm3
0000000142ce91d6  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142ce91da  0f59cf               mulps    xmm1, xmm7
0000000142ce91dd  0f58d0               addps    xmm2, xmm0
0000000142ce91e0  0f58d1               addps    xmm2, xmm1
0000000142ce91e3  0f5715b6852900       xorps    xmm2, xmmword ptr [rip + 0x2985b6]
0000000142ce91ea  420f11940230010000   movups   xmmword ptr [rdx + r8 + 0x130], xmm2
0000000142ce91f3  0fbf86fe000000       movsx    eax, word ptr [rsi + 0xfe]
0000000142ce91fa  4881c2b0010000       add      rdx, 0x1b0
0000000142ce9201  443bc8               cmp      r9d, eax
0000000142ce9204  0f8ca6fcffff         jl       0x142ce8eb0
0000000142ce920a  440f28353e7b4200     movaps   xmm14, xmmword ptr [rip + 0x427b3e]
0000000142ce9212  f3440f103dc9182900   movss    xmm15, dword ptr [rip + 0x2918c9]
0000000142ce921b  458bce               mov      r9d, r14d
0000000142ce921e  66443bb600010000     cmp      r14w, word ptr [rsi + 0x100]
0000000142ce9226  0f8da7000000         jge      0x142ce92d3
0000000142ce922c  498bd6               mov      rdx, r14
0000000142ce922f  90                   nop      
0000000142ce9230  4c8b8688010000       mov      r8, qword ptr [rsi + 0x188]
0000000142ce9237  420f10440230         movups   xmm0, xmmword ptr [rdx + r8 + 0x30]
0000000142ce923d  4a0fbf840288000000   movsx    rax, word ptr [rdx + r8 + 0x88]
0000000142ce9246  420f104c0240         movups   xmm1, xmmword ptr [rdx + r8 + 0x40]
0000000142ce924c  420f110402           movups   xmmword ptr [rdx + r8], xmm0
0000000142ce9251  420f10440250         movups   xmm0, xmmword ptr [rdx + r8 + 0x50]
0000000142ce9257  420f114c0210         movups   xmmword ptr [rdx + r8 + 0x10], xmm1
0000000142ce925d  420f11440220         movups   xmmword ptr [rdx + r8 + 0x20], xmm0
0000000142ce9263  83f8ff               cmp      eax, -1
0000000142ce9266  742a                 je       0x142ce9292
0000000142ce9268  488d0c40             lea      rcx, [rax + rax*2]
0000000142ce926c  488b8668010000       mov      rax, qword ptr [rsi + 0x168]
0000000142ce9273  4803c9               add      rcx, rcx
0000000142ce9276  0f1004c8             movups   xmm0, xmmword ptr [rax + rcx*8]
0000000142ce927a  420f11440230         movups   xmmword ptr [rdx + r8 + 0x30], xmm0
0000000142ce9280  0f104cc810           movups   xmm1, xmmword ptr [rax + rcx*8 + 0x10]
0000000142ce9285  420f114c0240         movups   xmmword ptr [rdx + r8 + 0x40], xmm1
0000000142ce928b  0f1044c820           movups   xmm0, xmmword ptr [rax + rcx*8 + 0x20]
0000000142ce9290  eb21                 jmp      0x142ce92b3
0000000142ce9292  0f280527197b00       movaps   xmm0, xmmword ptr [rip + 0x7b1927]
0000000142ce9299  420f11440230         movups   xmmword ptr [rdx + r8 + 0x30], xmm0
0000000142ce929f  0f280d2a197b00       movaps   xmm1, xmmword ptr [rip + 0x7b192a]
0000000142ce92a6  420f114c0240         movups   xmmword ptr [rdx + r8 + 0x40], xmm1
0000000142ce92ac  0f28052d197b00       movaps   xmm0, xmmword ptr [rip + 0x7b192d]
0000000142ce92b3  420f11440250         movups   xmmword ptr [rdx + r8 + 0x50], xmm0
0000000142ce92b9  0fbf8600010000       movsx    eax, word ptr [rsi + 0x100]
0000000142ce92c0  4881c290000000       add      rdx, 0x90
0000000142ce92c7  41ffc1               inc      r9d
0000000142ce92ca  443bc8               cmp      r9d, eax
0000000142ce92cd  0f8c5dffffff         jl       0x142ce9230
0000000142ce92d3  660f6f0d15182900     movdqa   xmm1, xmmword ptr [rip + 0x291815]
0000000142ce92db  660f6f3dfdcd2900     movdqa   xmm7, xmmword ptr [rip + 0x29cdfd]
0000000142ce92e3  418b4750             mov      eax, dword ptr [r15 + 0x50]
0000000142ce92e7  488d1d12172900       lea      rbx, [rip + 0x291712]
0000000142ce92ee  89864c020000         mov      dword ptr [rsi + 0x24c], eax
0000000142ce92f4  398648020000         cmp      dword ptr [rsi + 0x248], eax
0000000142ce92fa  7d49                 jge      0x142ce9345
0000000142ce92fc  488b8e40020000       mov      rcx, qword ptr [rsi + 0x240]
0000000142ce9303  898648020000         mov      dword ptr [rsi + 0x248], eax
0000000142ce9309  e8f24bfcff           call     0x142cadf00
0000000142ce930e  698e48020000b0010000 imul     ecx, dword ptr [rsi + 0x248], 0x1b0
0000000142ce9318  4533c9               xor      r9d, r9d
0000000142ce931b  4c8bc3               mov      r8, rbx
0000000142ce931e  48895c2420           mov      qword ptr [rsp + 0x20], rbx
0000000142ce9323  ba10000000           mov      edx, 0x10
0000000142ce9328  e8b34bfcff           call     0x142cadee0
0000000142ce932d  660f6f0dbb172900     movdqa   xmm1, xmmword ptr [rip + 0x2917bb]
0000000142ce9335  66440f6f15f27c6a00   movdqa   xmm10, xmmword ptr [rip + 0x6a7cf2]
0000000142ce933e  48898640020000       mov      qword ptr [rsi + 0x240], rax
0000000142ce9345  458bee               mov      r13d, r14d
0000000142ce9348  45397750             cmp      dword ptr [r15 + 0x50], r14d
0000000142ce934c  0f8eaf040000         jle      0x142ce9801
0000000142ce9352  66440f6f3d057a4200   movdqa   xmm15, xmmword ptr [rip + 0x427a05]
0000000142ce935b  498bce               mov      rcx, r14
0000000142ce935e  4c89a424d8010000     mov      qword ptr [rsp + 0x1d8], r12
0000000142ce9366  4d8be6               mov      r12, r14
0000000142ce9369  48894c2450           mov      qword ptr [rsp + 0x50], rcx
0000000142ce936e  6690                 nop      
0000000142ce9370  498b5f48             mov      rbx, qword ptr [r15 + 0x48]
0000000142ce9374  488d55e0             lea      rdx, [rbp - 0x20]
0000000142ce9378  0f280521187b00       movaps   xmm0, xmmword ptr [rip + 0x7b1821]
0000000142ce937f  4533c0               xor      r8d, r8d
0000000142ce9382  0f280d27187b00       movaps   xmm1, xmmword ptr [rip + 0x7b1827]
0000000142ce9389  488bbe40020000       mov      rdi, qword ptr [rsi + 0x240]
0000000142ce9390  0f2945e0             movaps   xmmword ptr [rbp - 0x20], xmm0
0000000142ce9394  4803f9               add      rdi, rcx
0000000142ce9397  0f280582193800       movaps   xmm0, xmmword ptr [rip + 0x381982]
0000000142ce939e  488bcf               mov      rcx, rdi
0000000142ce93a1  0f294500             movaps   xmmword ptr [rbp], xmm0
0000000142ce93a5  f3420f10442340       movss    xmm0, dword ptr [rbx + r12 + 0x40]
0000000142ce93ac  f30f114510           movss    dword ptr [rbp + 0x10], xmm0
0000000142ce93b1  f3420f10442348       movss    xmm0, dword ptr [rbx + r12 + 0x48]
0000000142ce93b8  0f294df0             movaps   xmmword ptr [rbp - 0x10], xmm1
0000000142ce93bc  f3420f104c2344       movss    xmm1, dword ptr [rbx + r12 + 0x44]
0000000142ce93c3  f30f114518           movss    dword ptr [rbp + 0x18], xmm0
0000000142ce93c8  f30f114d14           movss    dword ptr [rbp + 0x14], xmm1
0000000142ce93cd  c7451ccdcccc3d       mov      dword ptr [rbp + 0x1c], 0x3dcccccd
0000000142ce93d4  6644897520           mov      word ptr [rbp + 0x20], r14w
0000000142ce93d9  c6452204             mov      byte ptr [rbp + 0x22], 4
0000000142ce93dd  e87e86ffff           call     0x142ce1a60
0000000142ce93e2  420f105c2310         movups   xmm3, xmmword ptr [rbx + r12 + 0x10]
0000000142ce93e8  410f28ed             movaps   xmm5, xmm13
0000000142ce93ec  0f115f30             movups   xmmword ptr [rdi + 0x30], xmm3
0000000142ce93f0  0f28c3               movaps   xmm0, xmm3
0000000142ce93f3  420f103423           movups   xmm6, xmmword ptr [rbx + r12]
0000000142ce93f8  0f28cb               movaps   xmm1, xmm3
0000000142ce93fb  0fc6c300             shufps   xmm0, xmm3, 0
0000000142ce93ff  0fc6cbff             shufps   xmm1, xmm3, 0xff
0000000142ce9403  0f117720             movups   xmmword ptr [rdi + 0x20], xmm6
0000000142ce9407  0f5cb6e0010000       subps    xmm6, xmmword ptr [rsi + 0x1e0]
0000000142ce940e  0f5eae00020000       divps    xmm5, xmmword ptr [rsi + 0x200]
0000000142ce9415  0f10a6f0010000       movups   xmm4, xmmword ptr [rsi + 0x1f0]
0000000142ce941c  410f57e6             xorps    xmm4, xmm14
0000000142ce9420  440f28e5             movaps   xmm12, xmm5
0000000142ce9424  440f596740           mulps    xmm12, xmmword ptr [rdi + 0x40]
0000000142ce9429  440f28d4             movaps   xmm10, xmm4
0000000142ce942d  0f59cc               mulps    xmm1, xmm4
0000000142ce9430  0f28d4               movaps   xmm2, xmm4
0000000142ce9433  440fc6d41b           shufps   xmm10, xmm4, 0x1b
0000000142ce9438  450f57d3             xorps    xmm10, xmm11
0000000142ce943c  0fc6d44e             shufps   xmm2, xmm4, 0x4e
0000000142ce9440  440f59d0             mulps    xmm10, xmm0
0000000142ce9444  410f57d7             xorps    xmm2, xmm15
0000000142ce9448  0f28c3               movaps   xmm0, xmm3
0000000142ce944b  0fc6c355             shufps   xmm0, xmm3, 0x55
0000000142ce944f  0f59d0               mulps    xmm2, xmm0
0000000142ce9452  0f28c4               movaps   xmm0, xmm4
0000000142ce9455  0fc6c4b1             shufps   xmm0, xmm4, 0xb1
0000000142ce9459  440f58d1             addps    xmm10, xmm1
0000000142ce945d  0f57c7               xorps    xmm0, xmm7
0000000142ce9460  0fc6dbaa             shufps   xmm3, xmm3, 0xaa
0000000142ce9464  0f59c3               mulps    xmm0, xmm3
0000000142ce9467  0f28ce               movaps   xmm1, xmm6
0000000142ce946a  0fc6cec9             shufps   xmm1, xmm6, 0xc9
0000000142ce946e  440f58d2             addps    xmm10, xmm2
0000000142ce9472  0f59cc               mulps    xmm1, xmm4
0000000142ce9475  0f28d4               movaps   xmm2, xmm4
0000000142ce9478  0fc6d4c9             shufps   xmm2, xmm4, 0xc9
0000000142ce947c  440f58d0             addps    xmm10, xmm0
0000000142ce9480  0f28c2               movaps   xmm0, xmm2
0000000142ce9483  0f59c6               mulps    xmm0, xmm6
0000000142ce9486  440f115730           movups   xmmword ptr [rdi + 0x30], xmm10
0000000142ce948b  0f5cc8               subps    xmm1, xmm0
0000000142ce948e  0f28c4               movaps   xmm0, xmm4
0000000142ce9491  0fc6c4ff             shufps   xmm0, xmm4, 0xff
0000000142ce9495  0f59c6               mulps    xmm0, xmm6
0000000142ce9498  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ce949c  0f58c1               addps    xmm0, xmm1
0000000142ce949f  440f28c8             movaps   xmm9, xmm0
0000000142ce94a3  440fc6c8c9           shufps   xmm9, xmm0, 0xc9
0000000142ce94a8  440f59cc             mulps    xmm9, xmm4
0000000142ce94ac  0f59c2               mulps    xmm0, xmm2
0000000142ce94af  440f5cc8             subps    xmm9, xmm0
0000000142ce94b3  450fc6c9c9           shufps   xmm9, xmm9, 0xc9
0000000142ce94b8  450f58c9             addps    xmm9, xmm9
0000000142ce94bc  440f58ce             addps    xmm9, xmm6
0000000142ce94c0  440f59cd             mulps    xmm9, xmm5
0000000142ce94c4  440f114f20           movups   xmmword ptr [rdi + 0x20], xmm9
0000000142ce94c9  440f116740           movups   xmmword ptr [rdi + 0x40], xmm12
0000000142ce94ce  420f105c2330         movups   xmm3, xmmword ptr [rbx + r12 + 0x30]
0000000142ce94d4  410f28ed             movaps   xmm5, xmm13
0000000142ce94d8  0f115f60             movups   xmmword ptr [rdi + 0x60], xmm3
0000000142ce94dc  0f28c3               movaps   xmm0, xmm3
0000000142ce94df  420f10742320         movups   xmm6, xmmword ptr [rbx + r12 + 0x20]
0000000142ce94e5  0f28cb               movaps   xmm1, xmm3
0000000142ce94e8  0fc6c300             shufps   xmm0, xmm3, 0
0000000142ce94ec  0fc6cbff             shufps   xmm1, xmm3, 0xff
0000000142ce94f0  0f117750             movups   xmmword ptr [rdi + 0x50], xmm6
0000000142ce94f4  0f5eae00020000       divps    xmm5, xmmword ptr [rsi + 0x200]
0000000142ce94fb  0f5cb6e0010000       subps    xmm6, xmmword ptr [rsi + 0x1e0]
0000000142ce9502  0f10a6f0010000       movups   xmm4, xmmword ptr [rsi + 0x1f0]
0000000142ce9509  440f28dd             movaps   xmm11, xmm5
0000000142ce950d  440f595f70           mulps    xmm11, xmmword ptr [rdi + 0x70]
0000000142ce9512  410f57e6             xorps    xmm4, xmm14
0000000142ce9516  0f59cc               mulps    xmm1, xmm4
0000000142ce9519  440f28c4             movaps   xmm8, xmm4
0000000142ce951d  440fc6c41b           shufps   xmm8, xmm4, 0x1b
0000000142ce9522  0f28d4               movaps   xmm2, xmm4
0000000142ce9525  440f570543784200     xorps    xmm8, xmmword ptr [rip + 0x427843]
0000000142ce952d  440f59c0             mulps    xmm8, xmm0
0000000142ce9531  0f28c3               movaps   xmm0, xmm3
0000000142ce9534  0fc6c355             shufps   xmm0, xmm3, 0x55
0000000142ce9538  0fc6d44e             shufps   xmm2, xmm4, 0x4e
0000000142ce953c  410f57d7             xorps    xmm2, xmm15
0000000142ce9540  0fc6dbaa             shufps   xmm3, xmm3, 0xaa
0000000142ce9544  0f59d0               mulps    xmm2, xmm0
0000000142ce9547  440f58c1             addps    xmm8, xmm1
0000000142ce954b  0f28c4               movaps   xmm0, xmm4
0000000142ce954e  0f28ce               movaps   xmm1, xmm6
0000000142ce9551  0fc6c4b1             shufps   xmm0, xmm4, 0xb1
0000000142ce9555  0f57c7               xorps    xmm0, xmm7
0000000142ce9558  0fc6cec9             shufps   xmm1, xmm6, 0xc9
0000000142ce955c  0f59c3               mulps    xmm0, xmm3
0000000142ce955f  440f58c2             addps    xmm8, xmm2
0000000142ce9563  0f59cc               mulps    xmm1, xmm4
0000000142ce9566  0f28d4               movaps   xmm2, xmm4
0000000142ce9569  0fc6d4c9             shufps   xmm2, xmm4, 0xc9
0000000142ce956d  410f28da             movaps   xmm3, xmm10
0000000142ce9571  440f58c0             addps    xmm8, xmm0
0000000142ce9575  0f28c2               movaps   xmm0, xmm2
0000000142ce9578  0f59c6               mulps    xmm0, xmm6
0000000142ce957b  410f58da             addps    xmm3, xmm10
0000000142ce957f  440f114760           movups   xmmword ptr [rdi + 0x60], xmm8
0000000142ce9584  0f5cc8               subps    xmm1, xmm0
0000000142ce9587  0f28c4               movaps   xmm0, xmm4
0000000142ce958a  0fc6c4ff             shufps   xmm0, xmm4, 0xff
0000000142ce958e  0f59c6               mulps    xmm0, xmm6
0000000142ce9591  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ce9595  0f58c1               addps    xmm0, xmm1
0000000142ce9598  0f28cb               movaps   xmm1, xmm3
0000000142ce959b  0fc6cbe6             shufps   xmm1, xmm3, 0xe6
0000000142ce959f  0f28f8               movaps   xmm7, xmm0
0000000142ce95a2  0fc6f8c9             shufps   xmm7, xmm0, 0xc9
0000000142ce95a6  0f59c2               mulps    xmm0, xmm2
0000000142ce95a9  0f28d3               movaps   xmm2, xmm3
0000000142ce95ac  0f59fc               mulps    xmm7, xmm4
0000000142ce95af  410f59d2             mulps    xmm2, xmm10
0000000142ce95b3  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142ce95b7  0f5cf8               subps    xmm7, xmm0
0000000142ce95ba  0f28c2               movaps   xmm0, xmm2
0000000142ce95bd  0fc6c2c1             shufps   xmm0, xmm2, 0xc1
0000000142ce95c1  0fc6d2da             shufps   xmm2, xmm2, 0xda
0000000142ce95c5  0fc6ffc9             shufps   xmm7, xmm7, 0xc9
0000000142ce95c9  0f58ff               addps    xmm7, xmm7
0000000142ce95cc  0f58fe               addps    xmm7, xmm6
0000000142ce95cf  0f59fd               mulps    xmm7, xmm5
0000000142ce95d2  0f117f50             movups   xmmword ptr [rdi + 0x50], xmm7
0000000142ce95d6  440f115f70           movups   xmmword ptr [rdi + 0x70], xmm11
0000000142ce95db  0f54055eb53b00       andps    xmm0, xmmword ptr [rip + 0x3bb55e]
0000000142ce95e2  660f6f2d06b63b00     movdqa   xmm5, xmmword ptr [rip + 0x3bb606]
0000000142ce95ea  0f54154fb53b00       andps    xmm2, xmmword ptr [rip + 0x3bb54f]
0000000142ce95f1  0f5ce8               subps    xmm5, xmm0
0000000142ce95f4  410f28c2             movaps   xmm0, xmm10
0000000142ce95f8  410fc6c2d0           shufps   xmm0, xmm10, 0xd0
0000000142ce95fd  450fc6d2ff           shufps   xmm10, xmm10, 0xff
0000000142ce9602  410f59da             mulps    xmm3, xmm10
0000000142ce9606  0f59c8               mulps    xmm1, xmm0
0000000142ce9609  0f5cea               subps    xmm5, xmm2
0000000142ce960c  0f28e3               movaps   xmm4, xmm3
0000000142ce960f  0f58e1               addps    xmm4, xmm1
0000000142ce9612  0f5ccb               subps    xmm1, xmm3
0000000142ce9615  0f28c4               movaps   xmm0, xmm4
0000000142ce9618  0f28d5               movaps   xmm2, xmm5
0000000142ce961b  410f28d8             movaps   xmm3, xmm8
0000000142ce961f  410f58d8             addps    xmm3, xmm8
0000000142ce9623  0fc6c149             shufps   xmm0, xmm1, 0x49
0000000142ce9627  0fc6e1a0             shufps   xmm4, xmm1, 0xa0
0000000142ce962b  0f28cd               movaps   xmm1, xmm5
0000000142ce962e  0fc6c078             shufps   xmm0, xmm0, 0x78
0000000142ce9632  0fc6d04c             shufps   xmm2, xmm0, 0x4c
0000000142ce9636  0fc6c8ed             shufps   xmm1, xmm0, 0xed
0000000142ce963a  0fc6d278             shufps   xmm2, xmm2, 0x78
0000000142ce963e  410f59d4             mulps    xmm2, xmm12
0000000142ce9642  0fc6c972             shufps   xmm1, xmm1, 0x72
0000000142ce9646  410f59cc             mulps    xmm1, xmm12
0000000142ce964a  0f119780000000       movups   xmmword ptr [rdi + 0x80], xmm2
0000000142ce9651  0fc6e488             shufps   xmm4, xmm4, 0x88
0000000142ce9655  410f28d0             movaps   xmm2, xmm8
0000000142ce9659  0f59d3               mulps    xmm2, xmm3
0000000142ce965c  0f118f90000000       movups   xmmword ptr [rdi + 0x90], xmm1
0000000142ce9663  0fc6e5e4             shufps   xmm4, xmm5, 0xe4
0000000142ce9667  410f28c8             movaps   xmm1, xmm8
0000000142ce966b  0f28c2               movaps   xmm0, xmm2
0000000142ce966e  410fc6c8d0           shufps   xmm1, xmm8, 0xd0
0000000142ce9673  0fc6c2c1             shufps   xmm0, xmm2, 0xc1
0000000142ce9677  0fc6d2da             shufps   xmm2, xmm2, 0xda
0000000142ce967b  410f59e4             mulps    xmm4, xmm12
0000000142ce967f  450fc6c0ff           shufps   xmm8, xmm8, 0xff
0000000142ce9684  0f11a7a0000000       movups   xmmword ptr [rdi + 0xa0], xmm4
0000000142ce968b  660f6f255db53b00     movdqa   xmm4, xmmword ptr [rip + 0x3bb55d]
0000000142ce9693  440f118fb0000000     movups   xmmword ptr [rdi + 0xb0], xmm9
0000000142ce969b  0f54059eb43b00       andps    xmm0, xmmword ptr [rip + 0x3bb49e]
0000000142ce96a2  0f541597b43b00       andps    xmm2, xmmword ptr [rip + 0x3bb497]
0000000142ce96a9  0f5ce0               subps    xmm4, xmm0
0000000142ce96ac  0f28c3               movaps   xmm0, xmm3
0000000142ce96af  0fc6c3e6             shufps   xmm0, xmm3, 0xe6
0000000142ce96b3  0f59c8               mulps    xmm1, xmm0
0000000142ce96b6  0f5ce2               subps    xmm4, xmm2
0000000142ce96b9  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142ce96bd  440f59c3             mulps    xmm8, xmm3
0000000142ce96c1  0f28d4               movaps   xmm2, xmm4
0000000142ce96c4  410f28d8             movaps   xmm3, xmm8
0000000142ce96c8  0f58d9               addps    xmm3, xmm1
0000000142ce96cb  410f5cc8             subps    xmm1, xmm8
0000000142ce96cf  0f28c3               movaps   xmm0, xmm3
0000000142ce96d2  0fc6c149             shufps   xmm0, xmm1, 0x49
0000000142ce96d6  0fc6d9a0             shufps   xmm3, xmm1, 0xa0
0000000142ce96da  0f28cc               movaps   xmm1, xmm4
0000000142ce96dd  0fc6c078             shufps   xmm0, xmm0, 0x78
0000000142ce96e1  0fc6d04c             shufps   xmm2, xmm0, 0x4c
0000000142ce96e5  0fc6c8ed             shufps   xmm1, xmm0, 0xed
0000000142ce96e9  0fc6d278             shufps   xmm2, xmm2, 0x78
0000000142ce96ed  410f59d3             mulps    xmm2, xmm11
0000000142ce96f1  0fc6db88             shufps   xmm3, xmm3, 0x88
0000000142ce96f5  0fc6dce4             shufps   xmm3, xmm4, 0xe4
0000000142ce96f9  0fc6c972             shufps   xmm1, xmm1, 0x72
0000000142ce96fd  0f1197c0000000       movups   xmmword ptr [rdi + 0xc0], xmm2
0000000142ce9704  410f59cb             mulps    xmm1, xmm11
0000000142ce9708  0f28d7               movaps   xmm2, xmm7
0000000142ce970b  410f59db             mulps    xmm3, xmm11
0000000142ce970f  0fc6d755             shufps   xmm2, xmm7, 0x55
0000000142ce9713  0f118fd0000000       movups   xmmword ptr [rdi + 0xd0], xmm1
0000000142ce971a  0f119fe0000000       movups   xmmword ptr [rdi + 0xe0], xmm3
0000000142ce9721  0f11bff0000000       movups   xmmword ptr [rdi + 0xf0], xmm7
0000000142ce9728  0f108fc0000000       movups   xmm1, xmmword ptr [rdi + 0xc0]
0000000142ce972f  0f10afd0000000       movups   xmm5, xmmword ptr [rdi + 0xd0]
0000000142ce9736  0f28e1               movaps   xmm4, xmm1
0000000142ce9739  0f1087e0000000       movups   xmm0, xmmword ptr [rdi + 0xe0]
0000000142ce9740  0f5405f9b33b00       andps    xmm0, xmmword ptr [rip + 0x3bb3f9]
0000000142ce9747  0f16e5               movlhps  xmm4, xmm5
0000000142ce974a  0f28dc               movaps   xmm3, xmm4
0000000142ce974d  0f12e9               movhlps  xmm5, xmm1
0000000142ce9750  0fc6e0dd             shufps   xmm4, xmm0, 0xdd
0000000142ce9754  0f28cf               movaps   xmm1, xmm7
0000000142ce9757  0fc6d8c8             shufps   xmm3, xmm0, 0xc8
0000000142ce975b  0fc6e8e8             shufps   xmm5, xmm0, 0xe8
0000000142ce975f  0f28c7               movaps   xmm0, xmm7
0000000142ce9762  0fc6c700             shufps   xmm0, xmm7, 0
0000000142ce9766  0f59c3               mulps    xmm0, xmm3
0000000142ce9769  0f59d4               mulps    xmm2, xmm4
0000000142ce976c  0f58d0               addps    xmm2, xmm0
0000000142ce976f  488b4c2450           mov      rcx, qword ptr [rsp + 0x50]
0000000142ce9774  41ffc5               inc      r13d
0000000142ce9777  66440f6f1df0754200   movdqa   xmm11, xmmword ptr [rip + 0x4275f0]
0000000142ce9780  4881c1b0010000       add      rcx, 0x1b0
0000000142ce9787  660f6f3d51c92900     movdqa   xmm7, xmmword ptr [rip + 0x29c951]
0000000142ce978f  4983c450             add      r12, 0x50
0000000142ce9793  0f119f00010000       movups   xmmword ptr [rdi + 0x100], xmm3
0000000142ce979a  48894c2450           mov      qword ptr [rsp + 0x50], rcx
0000000142ce979f  0f11a710010000       movups   xmmword ptr [rdi + 0x110], xmm4
0000000142ce97a6  0f11af20010000       movups   xmmword ptr [rdi + 0x120], xmm5
0000000142ce97ad  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142ce97b1  0f59cd               mulps    xmm1, xmm5
0000000142ce97b4  0f58d1               addps    xmm2, xmm1
0000000142ce97b7  0f5715e27f2900       xorps    xmm2, xmmword ptr [rip + 0x297fe2]
0000000142ce97be  0f119730010000       movups   xmmword ptr [rdi + 0x130], xmm2
0000000142ce97c5  453b6f50             cmp      r13d, dword ptr [r15 + 0x50]
0000000142ce97c9  0f8ca1fbffff         jl       0x142ce9370
0000000142ce97cf  4c8ba424d8010000     mov      r12, qword ptr [rsp + 0x1d8]
0000000142ce97d7  488d1d22122900       lea      rbx, [rip + 0x291222]
0000000142ce97de  66440f6f1549786a00   movdqa   xmm10, xmmword ptr [rip + 0x6a7849]
0000000142ce97e7  660f6f0d01132900     movdqa   xmm1, xmmword ptr [rip + 0x291301]
0000000142ce97ef  f3440f103dec122900   movss    xmm15, dword ptr [rip + 0x2912ec]
0000000142ce97f8  66440f6f255f754200   movdqa   xmm12, xmmword ptr [rip + 0x42755f]
0000000142ce9801  418b4760             mov      eax, dword ptr [r15 + 0x60]
0000000142ce9805  4c8bac24d0010000     mov      r13, qword ptr [rsp + 0x1d0]
0000000142ce980d  89865c020000         mov      dword ptr [rsi + 0x25c], eax
0000000142ce9813  398658020000         cmp      dword ptr [rsi + 0x258], eax
0000000142ce9819  7d4b                 jge      0x142ce9866
0000000142ce981b  488b8e50020000       mov      rcx, qword ptr [rsi + 0x250]
0000000142ce9822  898658020000         mov      dword ptr [rsi + 0x258], eax
0000000142ce9828  e8d346fcff           call     0x142cadf00
0000000142ce982d  8b8658020000         mov      eax, dword ptr [rsi + 0x258]
0000000142ce9833  4533c9               xor      r9d, r9d
0000000142ce9836  4c8bc3               mov      r8, rbx
0000000142ce9839  48895c2420           mov      qword ptr [rsp + 0x20], rbx
0000000142ce983e  ba10000000           mov      edx, 0x10
0000000142ce9843  8d0cc0               lea      ecx, [rax + rax*8]
0000000142ce9846  c1e104               shl      ecx, 4
0000000142ce9849  e89246fcff           call     0x142cadee0
0000000142ce984e  660f6f0d9a122900     movdqa   xmm1, xmmword ptr [rip + 0x29129a]
0000000142ce9856  66440f6f15d1776a00   movdqa   xmm10, xmmword ptr [rip + 0x6a77d1]
0000000142ce985f  48898650020000       mov      qword ptr [rsi + 0x250], rax
0000000142ce9866  458bce               mov      r9d, r14d
0000000142ce9869  66440f6f0d6ec82900   movdqa   xmm9, xmmword ptr [rip + 0x29c86e]
0000000142ce9872  45397760             cmp      dword ptr [r15 + 0x60], r14d
0000000142ce9876  0f8ea2020000         jle      0x142ce9b1e
0000000142ce987c  498bd6               mov      rdx, r14
0000000142ce987f  4d8bc6               mov      r8, r14
0000000142ce9882  498b4f58             mov      rcx, qword ptr [r15 + 0x58]
0000000142ce9886  0f57d2               xorps    xmm2, xmm2
0000000142ce9889  488b8650020000       mov      rax, qword ptr [rsi + 0x250]
0000000142ce9890  410f28e5             movaps   xmm4, xmm13
0000000142ce9894  0f280525137b00       movaps   xmm0, xmmword ptr [rip + 0x7b1325]
0000000142ce989b  0f281dae342a00       movaps   xmm3, xmmword ptr [rip + 0x2a34ae]
0000000142ce98a2  0f110402             movups   xmmword ptr [rdx + rax], xmm0
0000000142ce98a6  0f280d23137b00       movaps   xmm1, xmmword ptr [rip + 0x7b1323]
0000000142ce98ad  0f114c0210           movups   xmmword ptr [rdx + rax + 0x10], xmm1
0000000142ce98b2  0f280527137b00       movaps   xmm0, xmmword ptr [rip + 0x7b1327]
0000000142ce98b9  0f11440220           movups   xmmword ptr [rdx + rax + 0x20], xmm0
0000000142ce98be  0f280dfb127b00       movaps   xmm1, xmmword ptr [rip + 0x7b12fb]
0000000142ce98c5  0f114c0230           movups   xmmword ptr [rdx + rax + 0x30], xmm1
0000000142ce98ca  0f2805ff127b00       movaps   xmm0, xmmword ptr [rip + 0x7b12ff]
0000000142ce98d1  0f11440240           movups   xmmword ptr [rdx + rax + 0x40], xmm0
0000000142ce98d6  0f280d03137b00       movaps   xmm1, xmmword ptr [rip + 0x7b1303]
0000000142ce98dd  0f114c0250           movups   xmmword ptr [rdx + rax + 0x50], xmm1
0000000142ce98e2  c78402800000000000803f mov      dword ptr [rdx + rax + 0x80], 0x3f800000
0000000142ce98ed  0f11540260           movups   xmmword ptr [rdx + rax + 0x60], xmm2
0000000142ce98f2  c7840284000000cdcccc3d mov      dword ptr [rdx + rax + 0x84], 0x3dcccccd
0000000142ce98fd  0f115c0270           movups   xmmword ptr [rdx + rax + 0x70], xmm3
0000000142ce9902  66c7840288000000ffff mov      word ptr [rdx + rax + 0x88], 0xffff
0000000142ce990c  488b8650020000       mov      rax, qword ptr [rsi + 0x250]
0000000142ce9913  420f10440110         movups   xmm0, xmmword ptr [rcx + r8 + 0x10]
0000000142ce9919  0f11440210           movups   xmmword ptr [rdx + rax + 0x10], xmm0
0000000142ce991e  488b8650020000       mov      rax, qword ptr [rsi + 0x250]
0000000142ce9925  420f100401           movups   xmm0, xmmword ptr [rcx + r8]
0000000142ce992a  0f110402             movups   xmmword ptr [rdx + rax], xmm0
0000000142ce992e  488b8650020000       mov      rax, qword ptr [rsi + 0x250]
0000000142ce9935  0f5ea600020000       divps    xmm4, xmmword ptr [rsi + 0x200]
0000000142ce993c  0f106c0210           movups   xmm5, xmmword ptr [rdx + rax + 0x10]
0000000142ce9941  0f101c02             movups   xmm3, xmmword ptr [rdx + rax]
0000000142ce9945  0f28f4               movaps   xmm6, xmm4
0000000142ce9948  0f5c9ee0010000       subps    xmm3, xmmword ptr [rsi + 0x1e0]
0000000142ce994f  0f10bef0010000       movups   xmm7, xmmword ptr [rsi + 0x1f0]
0000000142ce9956  0f59740220           mulps    xmm6, xmmword ptr [rdx + rax + 0x20]
0000000142ce995b  410f57fe             xorps    xmm7, xmm14
0000000142ce995f  0f28d7               movaps   xmm2, xmm7
0000000142ce9962  0fc6d7c9             shufps   xmm2, xmm7, 0xc9
0000000142ce9966  0f28cb               movaps   xmm1, xmm3
0000000142ce9969  0fc6cbc9             shufps   xmm1, xmm3, 0xc9
0000000142ce996d  0f28c3               movaps   xmm0, xmm3
0000000142ce9970  0f59cf               mulps    xmm1, xmm7
0000000142ce9973  0f59c2               mulps    xmm0, xmm2
0000000142ce9976  0f5cc8               subps    xmm1, xmm0
0000000142ce9979  0f28c7               movaps   xmm0, xmm7
0000000142ce997c  0fc6c7ff             shufps   xmm0, xmm7, 0xff
0000000142ce9980  0f59c3               mulps    xmm0, xmm3
0000000142ce9983  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ce9987  0f58c1               addps    xmm0, xmm1
0000000142ce998a  0f28c8               movaps   xmm1, xmm0
0000000142ce998d  0fc6c8c9             shufps   xmm1, xmm0, 0xc9
0000000142ce9991  0f59cf               mulps    xmm1, xmm7
0000000142ce9994  0f59c2               mulps    xmm0, xmm2
0000000142ce9997  0f28d7               movaps   xmm2, xmm7
0000000142ce999a  0fc6d74e             shufps   xmm2, xmm7, 0x4e
0000000142ce999e  410f57d4             xorps    xmm2, xmm12
0000000142ce99a2  0f5cc8               subps    xmm1, xmm0
0000000142ce99a5  0f28c5               movaps   xmm0, xmm5
0000000142ce99a8  0fc6c500             shufps   xmm0, xmm5, 0
0000000142ce99ac  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ce99b0  0f58c9               addps    xmm1, xmm1
0000000142ce99b3  0f58cb               addps    xmm1, xmm3
0000000142ce99b6  0f28df               movaps   xmm3, xmm7
0000000142ce99b9  0fc6df1b             shufps   xmm3, xmm7, 0x1b
0000000142ce99bd  410f57db             xorps    xmm3, xmm11
0000000142ce99c1  0f59d8               mulps    xmm3, xmm0
0000000142ce99c4  0f28c5               movaps   xmm0, xmm5
0000000142ce99c7  0f59cc               mulps    xmm1, xmm4
0000000142ce99ca  0fc6c555             shufps   xmm0, xmm5, 0x55
0000000142ce99ce  0f59d0               mulps    xmm2, xmm0
0000000142ce99d1  0f110c02             movups   xmmword ptr [rdx + rax], xmm1
0000000142ce99d5  0f28cd               movaps   xmm1, xmm5
0000000142ce99d8  0fc6cdff             shufps   xmm1, xmm5, 0xff
0000000142ce99dc  0f59cf               mulps    xmm1, xmm7
0000000142ce99df  0fc6ffb1             shufps   xmm7, xmm7, 0xb1
0000000142ce99e3  410f57f9             xorps    xmm7, xmm9
0000000142ce99e7  0fc6edaa             shufps   xmm5, xmm5, 0xaa
0000000142ce99eb  0f59fd               mulps    xmm7, xmm5
0000000142ce99ee  0f58d9               addps    xmm3, xmm1
0000000142ce99f1  0f58da               addps    xmm3, xmm2
0000000142ce99f4  0f58df               addps    xmm3, xmm7
0000000142ce99f7  410f28e5             movaps   xmm4, xmm13
0000000142ce99fb  41ffc1               inc      r9d
0000000142ce99fe  0f115c0210           movups   xmmword ptr [rdx + rax + 0x10], xmm3
0000000142ce9a03  0f11740220           movups   xmmword ptr [rdx + rax + 0x20], xmm6
0000000142ce9a08  488b8650020000       mov      rax, qword ptr [rsi + 0x250]
0000000142ce9a0f  420f10440130         movups   xmm0, xmmword ptr [rcx + r8 + 0x30]
0000000142ce9a15  0f11440240           movups   xmmword ptr [rdx + rax + 0x40], xmm0
0000000142ce9a1a  420f10440120         movups   xmm0, xmmword ptr [rcx + r8 + 0x20]
0000000142ce9a20  4983c040             add      r8, 0x40
0000000142ce9a24  488b8650020000       mov      rax, qword ptr [rsi + 0x250]
0000000142ce9a2b  0f11440230           movups   xmmword ptr [rdx + rax + 0x30], xmm0
0000000142ce9a30  488b8650020000       mov      rax, qword ptr [rsi + 0x250]
0000000142ce9a37  0f5ea600020000       divps    xmm4, xmmword ptr [rsi + 0x200]
0000000142ce9a3e  0f106c0240           movups   xmm5, xmmword ptr [rdx + rax + 0x40]
0000000142ce9a43  0f105c0230           movups   xmm3, xmmword ptr [rdx + rax + 0x30]
0000000142ce9a48  0f28f4               movaps   xmm6, xmm4
0000000142ce9a4b  0f5c9ee0010000       subps    xmm3, xmmword ptr [rsi + 0x1e0]
0000000142ce9a52  0f10bef0010000       movups   xmm7, xmmword ptr [rsi + 0x1f0]
0000000142ce9a59  0f59740250           mulps    xmm6, xmmword ptr [rdx + rax + 0x50]
0000000142ce9a5e  410f57fe             xorps    xmm7, xmm14
0000000142ce9a62  0f28d7               movaps   xmm2, xmm7
0000000142ce9a65  0fc6d7c9             shufps   xmm2, xmm7, 0xc9
0000000142ce9a69  0f28cb               movaps   xmm1, xmm3
0000000142ce9a6c  0fc6cbc9             shufps   xmm1, xmm3, 0xc9
0000000142ce9a70  0f28c3               movaps   xmm0, xmm3
0000000142ce9a73  0f59cf               mulps    xmm1, xmm7
0000000142ce9a76  0f59c2               mulps    xmm0, xmm2
0000000142ce9a79  0f5cc8               subps    xmm1, xmm0
0000000142ce9a7c  0f28c7               movaps   xmm0, xmm7
0000000142ce9a7f  0fc6c7ff             shufps   xmm0, xmm7, 0xff
0000000142ce9a83  0f59c3               mulps    xmm0, xmm3
0000000142ce9a86  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ce9a8a  0f58c1               addps    xmm0, xmm1
0000000142ce9a8d  0f28c8               movaps   xmm1, xmm0
0000000142ce9a90  0fc6c8c9             shufps   xmm1, xmm0, 0xc9
0000000142ce9a94  0f59cf               mulps    xmm1, xmm7
0000000142ce9a97  0f59c2               mulps    xmm0, xmm2
0000000142ce9a9a  0f28d7               movaps   xmm2, xmm7
0000000142ce9a9d  0fc6d74e             shufps   xmm2, xmm7, 0x4e
0000000142ce9aa1  410f57d4             xorps    xmm2, xmm12
0000000142ce9aa5  0f5cc8               subps    xmm1, xmm0
0000000142ce9aa8  0f28c5               movaps   xmm0, xmm5
0000000142ce9aab  0fc6c500             shufps   xmm0, xmm5, 0
0000000142ce9aaf  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ce9ab3  0f58c9               addps    xmm1, xmm1
0000000142ce9ab6  0f58cb               addps    xmm1, xmm3
0000000142ce9ab9  0f28df               movaps   xmm3, xmm7
0000000142ce9abc  0fc6df1b             shufps   xmm3, xmm7, 0x1b
0000000142ce9ac0  410f57db             xorps    xmm3, xmm11
0000000142ce9ac4  0f59d8               mulps    xmm3, xmm0
0000000142ce9ac7  0f28c5               movaps   xmm0, xmm5
0000000142ce9aca  0f59cc               mulps    xmm1, xmm4
0000000142ce9acd  0fc6c555             shufps   xmm0, xmm5, 0x55
0000000142ce9ad1  0f59d0               mulps    xmm2, xmm0
0000000142ce9ad4  0f114c0230           movups   xmmword ptr [rdx + rax + 0x30], xmm1
0000000142ce9ad9  0f28cd               movaps   xmm1, xmm5
0000000142ce9adc  0fc6cdff             shufps   xmm1, xmm5, 0xff
0000000142ce9ae0  0f59cf               mulps    xmm1, xmm7
0000000142ce9ae3  0fc6ffb1             shufps   xmm7, xmm7, 0xb1
0000000142ce9ae7  410f57f9             xorps    xmm7, xmm9
0000000142ce9aeb  0fc6edaa             shufps   xmm5, xmm5, 0xaa
0000000142ce9aef  0f59fd               mulps    xmm7, xmm5
0000000142ce9af2  0f58d9               addps    xmm3, xmm1
0000000142ce9af5  0f58da               addps    xmm3, xmm2
0000000142ce9af8  0f58df               addps    xmm3, xmm7
0000000142ce9afb  0f115c0240           movups   xmmword ptr [rdx + rax + 0x40], xmm3
0000000142ce9b00  0f11740250           movups   xmmword ptr [rdx + rax + 0x50], xmm6
0000000142ce9b05  4881c290000000       add      rdx, 0x90
0000000142ce9b0c  453b4f60             cmp      r9d, dword ptr [r15 + 0x60]
0000000142ce9b10  0f8c6cfdffff         jl       0x142ce9882
0000000142ce9b16  660f6f0dd20f2900     movdqa   xmm1, xmmword ptr [rip + 0x290fd2]
0000000142ce9b1e  4c0fbf86ea000000     movsx    r8, word ptr [rsi + 0xea]
0000000142ce9b26  0fbf86e4000000       movsx    eax, word ptr [rsi + 0xe4]
0000000142ce9b2d  443bc0               cmp      r8d, eax
0000000142ce9b30  7d39                 jge      0x142ce9b6b
0000000142ce9b32  498bd0               mov      rdx, r8
0000000142ce9b35  48c1e204             shl      rdx, 4
0000000142ce9b39  0f1f8000000000       nop      dword ptr [rax]
0000000142ce9b40  488b8610010000       mov      rax, qword ptr [rsi + 0x110]
0000000142ce9b47  488d5210             lea      rdx, [rdx + 0x10]
0000000142ce9b4b  488b8e18010000       mov      rcx, qword ptr [rsi + 0x118]
0000000142ce9b52  41ffc0               inc      r8d
0000000142ce9b55  0f104402f0           movups   xmm0, xmmword ptr [rdx + rax - 0x10]
0000000142ce9b5a  0f11440af0           movups   xmmword ptr [rdx + rcx - 0x10], xmm0
0000000142ce9b5f  0fbf86e4000000       movsx    eax, word ptr [rsi + 0xe4]
0000000142ce9b66  443bc0               cmp      r8d, eax
0000000142ce9b69  7cd5                 jl       0x142ce9b40
0000000142ce9b6b  f30f10b640030000     movss    xmm6, dword ptr [rsi + 0x340]
0000000142ce9b73  488d4c2438           lea      rcx, [rsp + 0x38]
0000000142ce9b78  0fc6f600             shufps   xmm6, xmm6, 0
0000000142ce9b7c  440f5eee             divps    xmm13, xmm6
0000000142ce9b80  0f54ce               andps    xmm1, xmm6
0000000142ce9b83  440fc2d101           cmpltps  xmm10, xmm1
0000000142ce9b88  450f54ea             andps    xmm13, xmm10
0000000142ce9b8c  440f55156cae2900     andnps   xmm10, xmmword ptr [rip + 0x29ae6c]
0000000142ce9b94  450f56ea             orps     xmm13, xmm10
0000000142ce9b98  440f296d90           movaps   xmmword ptr [rbp - 0x70], xmm13
0000000142ce9b9d  e87e360100           call     0x142cfd220
0000000142ce9ba2  4032ff               xor      dil, dil
0000000142ce9ba5  f30f118600030000     movss    dword ptr [rsi + 0x300], xmm0
0000000142ce9bad  4038bef5020000       cmp      byte ptr [rsi + 0x2f5], dil
0000000142ce9bb4  7510                 jne      0x142ce9bc6
0000000142ce9bb6  498bd7               mov      rdx, r15
0000000142ce9bb9  488bce               mov      rcx, rsi
0000000142ce9bbc  e8ff1d0000           call     0x142ceb9c0
0000000142ce9bc1  0fb6f8               movzx    edi, al
0000000142ce9bc4  eb2a                 jmp      0x142ce9bf0
0000000142ce9bc6  0f1086e0010000       movups   xmm0, xmmword ptr [rsi + 0x1e0]
0000000142ce9bcd  0f108ef0010000       movups   xmm1, xmmword ptr [rsi + 0x1f0]
0000000142ce9bd4  0f118610020000       movups   xmmword ptr [rsi + 0x210], xmm0
0000000142ce9bdb  0f108600020000       movups   xmm0, xmmword ptr [rsi + 0x200]
0000000142ce9be2  0f118e20020000       movups   xmmword ptr [rsi + 0x220], xmm1
0000000142ce9be9  0f118630020000       movups   xmmword ptr [rsi + 0x230], xmm0
0000000142ce9bf0  488d4c2438           lea      rcx, [rsp + 0x38]
0000000142ce9bf5  e826360100           call     0x142cfd220
0000000142ce9bfa  f30f100dda0e2900     movss    xmm1, dword ptr [rip + 0x290eda]
0000000142ce9c02  f30f118604030000     movss    dword ptr [rsi + 0x304], xmm0
0000000142ce9c0a  410f2f4f04           comiss   xmm1, dword ptr [r15 + 4]
0000000142ce9c0f  765f                 jbe      0x142ce9c70
0000000142ce9c11  0f280de8ad2900       movaps   xmm1, xmmword ptr [rip + 0x29ade8]
0000000142ce9c18  488bce               mov      rcx, rsi
0000000142ce9c1b  f30f1086e8020000     movss    xmm0, dword ptr [rsi + 0x2e8]
0000000142ce9c23  0f28f1               movaps   xmm6, xmm1
0000000142ce9c26  0fc6c000             shufps   xmm0, xmm0, 0
0000000142ce9c2a  0f5d05ef103800       minps    xmm0, xmmword ptr [rip + 0x3810ef]
0000000142ce9c31  0f5ff0               maxps    xmm6, xmm0
0000000142ce9c34  0f28c1               movaps   xmm0, xmm1
0000000142ce9c37  0fc2c601             cmpltps  xmm0, xmm6
0000000142ce9c3b  0f50c0               movmskps eax, xmm0
0000000142ce9c3e  83f80f               cmp      eax, 0xf
0000000142ce9c41  750f                 jne      0x142ce9c52
0000000142ce9c43  e8f868ffff           call     0x142ce0540
0000000142ce9c48  488bce               mov      rcx, rsi
0000000142ce9c4b  0f29742450           movaps   xmmword ptr [rsp + 0x50], xmm6
0000000142ce9c50  eb05                 jmp      0x142ce9c57
0000000142ce9c52  0f294c2450           movaps   xmmword ptr [rsp + 0x50], xmm1
0000000142ce9c57  488d542450           lea      rdx, [rsp + 0x50]
0000000142ce9c5c  e83f0b0000           call     0x142cea7a0
0000000142ce9c61  488d4c2438           lea      rcx, [rsp + 0x38]
0000000142ce9c66  e875350100           call     0x142cfd1e0
0000000142ce9c6b  e9910a0000           jmp      0x142cea701
0000000142ce9c70  4084ff               test     dil, dil
0000000142ce9c73  0f85e1000000         jne      0x142ce9d5a
0000000142ce9c79  0f10ae80020000       movups   xmm5, xmmword ptr [rsi + 0x280]
0000000142ce9c80  0f10a670020000       movups   xmm4, xmmword ptr [rsi + 0x270]
0000000142ce9c87  0f28dd               movaps   xmm3, xmm5
0000000142ce9c8a  480fbf8690020000     movsx    rax, word ptr [rsi + 0x290]
0000000142ce9c92  0f28d4               movaps   xmm2, xmm4
0000000142ce9c95  0fc6d4c9             shufps   xmm2, xmm4, 0xc9
0000000142ce9c99  0f28cd               movaps   xmm1, xmm5
0000000142ce9c9c  0f59d5               mulps    xmm2, xmm5
0000000142ce9c9f  0fc6ddc9             shufps   xmm3, xmm5, 0xc9
0000000142ce9ca3  0fc6cdff             shufps   xmm1, xmm5, 0xff
0000000142ce9ca7  0f28c3               movaps   xmm0, xmm3
0000000142ce9caa  0f59c4               mulps    xmm0, xmm4
0000000142ce9cad  0f59cc               mulps    xmm1, xmm4
0000000142ce9cb0  0f5cd0               subps    xmm2, xmm0
0000000142ce9cb3  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000142ce9cb7  0f58d1               addps    xmm2, xmm1
0000000142ce9cba  0f59da               mulps    xmm3, xmm2
0000000142ce9cbd  6683f8ff             cmp      ax, -1
0000000142ce9cc1  7464                 je       0x142ce9d27
0000000142ce9cc3  0f28c2               movaps   xmm0, xmm2
0000000142ce9cc6  488d0c40             lea      rcx, [rax + rax*2]
0000000142ce9cca  498b4740             mov      rax, qword ptr [r15 + 0x40]
0000000142ce9cce  4803c9               add      rcx, rcx
0000000142ce9cd1  0fc6c2c9             shufps   xmm0, xmm2, 0xc9
0000000142ce9cd5  0f59c5               mulps    xmm0, xmm5
0000000142ce9cd8  0f1054c810           movups   xmm2, xmmword ptr [rax + rcx*8 + 0x10]
0000000142ce9cdd  0f5cc3               subps    xmm0, xmm3
0000000142ce9ce0  0f28da               movaps   xmm3, xmm2
0000000142ce9ce3  0fc6dac9             shufps   xmm3, xmm2, 0xc9
0000000142ce9ce7  0fc6c0c9             shufps   xmm0, xmm0, 0xc9
0000000142ce9ceb  0f58c0               addps    xmm0, xmm0
0000000142ce9cee  0f58e0               addps    xmm4, xmm0
0000000142ce9cf1  0f28c3               movaps   xmm0, xmm3
0000000142ce9cf4  0f59c4               mulps    xmm0, xmm4
0000000142ce9cf7  0f28cc               movaps   xmm1, xmm4
0000000142ce9cfa  0fc6ccc9             shufps   xmm1, xmm4, 0xc9
0000000142ce9cfe  0f59ca               mulps    xmm1, xmm2
0000000142ce9d01  0f5cc8               subps    xmm1, xmm0
0000000142ce9d04  0f28c2               movaps   xmm0, xmm2
0000000142ce9d07  0fc6c2ff             shufps   xmm0, xmm2, 0xff
0000000142ce9d0b  0f59c4               mulps    xmm0, xmm4
0000000142ce9d0e  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ce9d12  0f58c1               addps    xmm0, xmm1
0000000142ce9d15  0f28c8               movaps   xmm1, xmm0
0000000142ce9d18  0fc6c8c9             shufps   xmm1, xmm0, 0xc9
0000000142ce9d1c  0f59ca               mulps    xmm1, xmm2
0000000142ce9d1f  0f59c3               mulps    xmm0, xmm3
0000000142ce9d22  0f5cc8               subps    xmm1, xmm0
0000000142ce9d25  eb0d                 jmp      0x142ce9d34
0000000142ce9d27  0f28ca               movaps   xmm1, xmm2
0000000142ce9d2a  0fc6cac9             shufps   xmm1, xmm2, 0xc9
0000000142ce9d2e  0f59cd               mulps    xmm1, xmm5
0000000142ce9d31  0f5ccb               subps    xmm1, xmm3
0000000142ce9d34  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ce9d38  4c8d442450           lea      r8, [rsp + 0x50]
0000000142ce9d3d  0f58c9               addps    xmm1, xmm1
0000000142ce9d40  0f29742470           movaps   xmmword ptr [rsp + 0x70], xmm6
0000000142ce9d45  488d542470           lea      rdx, [rsp + 0x70]
0000000142ce9d4a  488bce               mov      rcx, rsi
0000000142ce9d4d  0f58cc               addps    xmm1, xmm4
0000000142ce9d50  0f294c2450           movaps   xmmword ptr [rsp + 0x50], xmm1
0000000142ce9d55  e84664ffff           call     0x142ce01a0
0000000142ce9d5a  488d4c2438           lea      rcx, [rsp + 0x38]
0000000142ce9d5f  e8bc340100           call     0x142cfd220
0000000142ce9d64  f30f118608030000     movss    dword ptr [rsi + 0x308], xmm0
0000000142ce9d6c  f30f1086c8020000     movss    xmm0, dword ptr [rsi + 0x2c8]
0000000142ce9d74  f30f598640030000     mulss    xmm0, dword ptr [rsi + 0x340]
0000000142ce9d7c  0f57051d7a2900       xorps    xmm0, xmmword ptr [rip + 0x297a1d]
0000000142ce9d83  e868399fff           call     0x1426dd6f0
0000000142ce9d88  440f57b6f0010000     xorps    xmm14, xmmword ptr [rsi + 0x1f0]
0000000142ce9d90  0f109620020000       movups   xmm2, xmmword ptr [rsi + 0x220]
0000000142ce9d97  410f28e6             movaps   xmm4, xmm14
0000000142ce9d9b  0fc6c000             shufps   xmm0, xmm0, 0
0000000142ce9d9f  0f28ea               movaps   xmm5, xmm2
0000000142ce9da2  0f29442470           movaps   xmmword ptr [rsp + 0x70], xmm0
0000000142ce9da7  0f28ca               movaps   xmm1, xmm2
0000000142ce9daa  0fc6ca55             shufps   xmm1, xmm2, 0x55
0000000142ce9dae  410f28c6             movaps   xmm0, xmm14
0000000142ce9db2  410fc6c61b           shufps   xmm0, xmm14, 0x1b
0000000142ce9db7  410f28de             movaps   xmm3, xmm14
0000000142ce9dbb  410f57c3             xorps    xmm0, xmm11
0000000142ce9dbf  0fc6ea00             shufps   xmm5, xmm2, 0
0000000142ce9dc3  0f59e8               mulps    xmm5, xmm0
0000000142ce9dc6  0f2945a0             movaps   xmmword ptr [rbp - 0x60], xmm0
0000000142ce9dca  0f28c2               movaps   xmm0, xmm2
0000000142ce9dcd  0fc6c2ff             shufps   xmm0, xmm2, 0xff
0000000142ce9dd1  410f59c6             mulps    xmm0, xmm14
0000000142ce9dd5  410fc6deb1           shufps   xmm3, xmm14, 0xb1
0000000142ce9dda  410f57d9             xorps    xmm3, xmm9
0000000142ce9dde  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000142ce9de2  0f59d3               mulps    xmm2, xmm3
0000000142ce9de5  0f58e8               addps    xmm5, xmm0
0000000142ce9de8  0f295dc0             movaps   xmmword ptr [rbp - 0x40], xmm3
0000000142ce9dec  410fc6e64e           shufps   xmm4, xmm14, 0x4e
0000000142ce9df1  410f57e4             xorps    xmm4, xmm12
0000000142ce9df5  0f59cc               mulps    xmm1, xmm4
0000000142ce9df8  0f2965b0             movaps   xmmword ptr [rbp - 0x50], xmm4
0000000142ce9dfc  660f6f25ecad3b00     movdqa   xmm4, xmmword ptr [rip + 0x3badec]
0000000142ce9e04  0f58e9               addps    xmm5, xmm1
0000000142ce9e07  0f58ea               addps    xmm5, xmm2
0000000142ce9e0a  0f28dd               movaps   xmm3, xmm5
0000000142ce9e0d  0f28d5               movaps   xmm2, xmm5
0000000142ce9e10  0f58dd               addps    xmm3, xmm5
0000000142ce9e13  0f59d3               mulps    xmm2, xmm3
0000000142ce9e16  0f28cb               movaps   xmm1, xmm3
0000000142ce9e19  0fc6cbe6             shufps   xmm1, xmm3, 0xe6
0000000142ce9e1d  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142ce9e21  0f28c2               movaps   xmm0, xmm2
0000000142ce9e24  0fc6c2c1             shufps   xmm0, xmm2, 0xc1
0000000142ce9e28  0f540511ad3b00       andps    xmm0, xmmword ptr [rip + 0x3bad11]
0000000142ce9e2f  0f5ce0               subps    xmm4, xmm0
0000000142ce9e32  0fc6d2da             shufps   xmm2, xmm2, 0xda
0000000142ce9e36  0f541503ad3b00       andps    xmm2, xmmword ptr [rip + 0x3bad03]
0000000142ce9e3d  0f28c5               movaps   xmm0, xmm5
0000000142ce9e40  0fc6c5d0             shufps   xmm0, xmm5, 0xd0
0000000142ce9e44  0f59c8               mulps    xmm1, xmm0
0000000142ce9e47  0f5ce2               subps    xmm4, xmm2
0000000142ce9e4a  0fc6edff             shufps   xmm5, xmm5, 0xff
0000000142ce9e4e  0f1096e0010000       movups   xmm2, xmmword ptr [rsi + 0x1e0]
0000000142ce9e55  0f5c9610020000       subps    xmm2, xmmword ptr [rsi + 0x210]
0000000142ce9e5c  0f59dd               mulps    xmm3, xmm5
0000000142ce9e5f  440f28d4             movaps   xmm10, xmm4
0000000142ce9e63  440f28dc             movaps   xmm11, xmm4
0000000142ce9e67  440f28c3             movaps   xmm8, xmm3
0000000142ce9e6b  440f58c1             addps    xmm8, xmm1
0000000142ce9e6f  0f5ccb               subps    xmm1, xmm3
0000000142ce9e72  410f28de             movaps   xmm3, xmm14
0000000142ce9e76  410fc6dec9           shufps   xmm3, xmm14, 0xc9
0000000142ce9e7b  0f295dd0             movaps   xmmword ptr [rbp - 0x30], xmm3
0000000142ce9e7f  410f28c0             movaps   xmm0, xmm8
0000000142ce9e83  0fc6c149             shufps   xmm0, xmm1, 0x49
0000000142ce9e87  440fc6c1a0           shufps   xmm8, xmm1, 0xa0
0000000142ce9e8c  0f28ca               movaps   xmm1, xmm2
0000000142ce9e8f  0fc6c078             shufps   xmm0, xmm0, 0x78
0000000142ce9e93  440fc6d04c           shufps   xmm10, xmm0, 0x4c
0000000142ce9e98  440fc6d8ed           shufps   xmm11, xmm0, 0xed
0000000142ce9e9d  0f28c3               movaps   xmm0, xmm3
0000000142ce9ea0  450fc6c088           shufps   xmm8, xmm8, 0x88
0000000142ce9ea5  0fc6cac9             shufps   xmm1, xmm2, 0xc9
0000000142ce9ea9  450fc6d278           shufps   xmm10, xmm10, 0x78
0000000142ce9eae  450fc6db72           shufps   xmm11, xmm11, 0x72
0000000142ce9eb3  440fc6c4e4           shufps   xmm8, xmm4, 0xe4
0000000142ce9eb8  410f59ce             mulps    xmm1, xmm14
0000000142ce9ebc  480fbf96ea000000     movsx    rdx, word ptr [rsi + 0xea]
0000000142ce9ec4  410f28e6             movaps   xmm4, xmm14
0000000142ce9ec8  0fbf86e4000000       movsx    eax, word ptr [rsi + 0xe4]
0000000142ce9ecf  0f57ff               xorps    xmm7, xmm7
0000000142ce9ed2  0f59c2               mulps    xmm0, xmm2
0000000142ce9ed5  410fc6e6ff           shufps   xmm4, xmm14, 0xff
0000000142ce9eda  0f296580             movaps   xmmword ptr [rbp - 0x80], xmm4
0000000142ce9ede  0f5cc8               subps    xmm1, xmm0
0000000142ce9ee1  0f28c4               movaps   xmm0, xmm4
0000000142ce9ee4  0f59c2               mulps    xmm0, xmm2
0000000142ce9ee7  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ce9eeb  0f58c8               addps    xmm1, xmm0
0000000142ce9eee  0f28c3               movaps   xmm0, xmm3
0000000142ce9ef1  0f59c1               mulps    xmm0, xmm1
0000000142ce9ef4  440f28c9             movaps   xmm9, xmm1
0000000142ce9ef8  440fc6c9c9           shufps   xmm9, xmm1, 0xc9
0000000142ce9efd  450f59ce             mulps    xmm9, xmm14
0000000142ce9f01  440f5cc8             subps    xmm9, xmm0
0000000142ce9f05  450fc6c9c9           shufps   xmm9, xmm9, 0xc9
0000000142ce9f0a  450f58c9             addps    xmm9, xmm9
0000000142ce9f0e  440f58ca             addps    xmm9, xmm2
0000000142ce9f12  0f109660020000       movups   xmm2, xmmword ptr [rsi + 0x260]
0000000142ce9f19  0f59d6               mulps    xmm2, xmm6
0000000142ce9f1c  0f28ca               movaps   xmm1, xmm2
0000000142ce9f1f  0f28c2               movaps   xmm0, xmm2
0000000142ce9f22  0f59c3               mulps    xmm0, xmm3
0000000142ce9f25  0fc6cac9             shufps   xmm1, xmm2, 0xc9
0000000142ce9f29  410f59ce             mulps    xmm1, xmm14
0000000142ce9f2d  0f5cc8               subps    xmm1, xmm0
0000000142ce9f30  0f28c2               movaps   xmm0, xmm2
0000000142ce9f33  0f59c4               mulps    xmm0, xmm4
0000000142ce9f36  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ce9f3a  0f58c8               addps    xmm1, xmm0
0000000142ce9f3d  0f28c3               movaps   xmm0, xmm3
0000000142ce9f40  0f59c1               mulps    xmm0, xmm1
0000000142ce9f43  0f28e1               movaps   xmm4, xmm1
0000000142ce9f46  0fc6e1c9             shufps   xmm4, xmm1, 0xc9
0000000142ce9f4a  410f59e6             mulps    xmm4, xmm14
0000000142ce9f4e  0f5ce0               subps    xmm4, xmm0
0000000142ce9f51  0fc6e4c9             shufps   xmm4, xmm4, 0xc9
0000000142ce9f55  0f58e4               addps    xmm4, xmm4
0000000142ce9f58  0f58e2               addps    xmm4, xmm2
0000000142ce9f5b  3bd0                 cmp      edx, eax
0000000142ce9f5d  0f8dd7000000         jge      0x142cea03a
0000000142ce9f63  0f286c2470           movaps   xmm5, xmmword ptr [rsp + 0x70]
0000000142ce9f68  4c8d049500000000     lea      r8, [rdx*4]
0000000142ce9f70  488bca               mov      rcx, rdx
0000000142ce9f73  48c1e104             shl      rcx, 4
0000000142ce9f77  660f1f840000000000   nop      word ptr [rax + rax]
0000000142ce9f80  488b4610             mov      rax, qword ptr [rsi + 0x10]
0000000142ce9f84  410f2e3c00           ucomiss  xmm7, dword ptr [r8 + rax]
0000000142ce9f89  0f8492000000         je       0x142cea021
0000000142ce9f8f  488b8610010000       mov      rax, qword ptr [rsi + 0x110]
0000000142ce9f96  0f101401             movups   xmm2, xmmword ptr [rcx + rax]
0000000142ce9f9a  488b8628010000       mov      rax, qword ptr [rsi + 0x128]
0000000142ce9fa1  0f100c01             movups   xmm1, xmmword ptr [rcx + rax]
0000000142ce9fa5  488b8620010000       mov      rax, qword ptr [rsi + 0x120]
0000000142ce9fac  0f59cd               mulps    xmm1, xmm5
0000000142ce9faf  0f111401             movups   xmmword ptr [rcx + rax], xmm2
0000000142ce9fb3  488b8610010000       mov      rax, qword ptr [rsi + 0x110]
0000000142ce9fba  0f28d9               movaps   xmm3, xmm1
0000000142ce9fbd  0f28c1               movaps   xmm0, xmm1
0000000142ce9fc0  0fc6c100             shufps   xmm0, xmm1, 0
0000000142ce9fc4  0fc6d955             shufps   xmm3, xmm1, 0x55
0000000142ce9fc8  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142ce9fcc  410f59c8             mulps    xmm1, xmm8
0000000142ce9fd0  410f59c2             mulps    xmm0, xmm10
0000000142ce9fd4  410f59db             mulps    xmm3, xmm11
0000000142ce9fd8  0f58d8               addps    xmm3, xmm0
0000000142ce9fdb  0f28c2               movaps   xmm0, xmm2
0000000142ce9fde  0fc6c200             shufps   xmm0, xmm2, 0
0000000142ce9fe2  410f59c2             mulps    xmm0, xmm10
0000000142ce9fe6  0f58d9               addps    xmm3, xmm1
0000000142ce9fe9  0f28ca               movaps   xmm1, xmm2
0000000142ce9fec  0fc6ca55             shufps   xmm1, xmm2, 0x55
0000000142ce9ff0  410f59cb             mulps    xmm1, xmm11
0000000142ce9ff4  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000142ce9ff8  0f58dc               addps    xmm3, xmm4
0000000142ce9ffb  410f59d0             mulps    xmm2, xmm8
0000000142ce9fff  0f58c8               addps    xmm1, xmm0
0000000142cea002  0f28c3               movaps   xmm0, xmm3
0000000142cea005  0f59c6               mulps    xmm0, xmm6
0000000142cea008  0f58ca               addps    xmm1, xmm2
0000000142cea00b  410f5cc9             subps    xmm1, xmm9
0000000142cea00f  0f58c8               addps    xmm1, xmm0
0000000142cea012  0f110c01             movups   xmmword ptr [rcx + rax], xmm1
0000000142cea016  488b8628010000       mov      rax, qword ptr [rsi + 0x128]
0000000142cea01d  0f111c01             movups   xmmword ptr [rcx + rax], xmm3
0000000142cea021  0fbf86e4000000       movsx    eax, word ptr [rsi + 0xe4]
0000000142cea028  ffc2                 inc      edx
0000000142cea02a  4983c004             add      r8, 4
0000000142cea02e  4883c110             add      rcx, 0x10
0000000142cea032  3bd0                 cmp      edx, eax
0000000142cea034  0f8c46ffffff         jl       0x142ce9f80
0000000142cea03a  488d4c2438           lea      rcx, [rsp + 0x38]
0000000142cea03f  e8dc310100           call     0x142cfd220
0000000142cea044  f30f11861c030000     movss    dword ptr [rsi + 0x31c], xmm0
0000000142cea04c  f3410f10776c         movss    xmm6, dword ptr [r15 + 0x6c]
0000000142cea052  0f2ff7               comiss   xmm6, xmm7
0000000142cea055  7308                 jae      0x142cea05f
0000000142cea057  f30f10b6e0020000     movss    xmm6, dword ptr [rsi + 0x2e0]
0000000142cea05f  f3410f104770         movss    xmm0, dword ptr [r15 + 0x70]
0000000142cea065  0f2fc7               comiss   xmm0, xmm7
0000000142cea068  7308                 jae      0x142cea072
0000000142cea06a  f30f1086e8020000     movss    xmm0, dword ptr [rsi + 0x2e8]
0000000142cea072  0f280d87a92900       movaps   xmm1, xmmword ptr [rip + 0x29a987]
0000000142cea079  0fc6c000             shufps   xmm0, xmm0, 0
0000000142cea07d  0f28d1               movaps   xmm2, xmm1
0000000142cea080  0f5d05990c3800       minps    xmm0, xmmword ptr [rip + 0x380c99]
0000000142cea087  0f5fd0               maxps    xmm2, xmm0
0000000142cea08a  f30f1005ee762900     movss    xmm0, dword ptr [rip + 0x2976ee]
0000000142cea092  0f2f86dc020000       comiss   xmm0, dword ptr [rsi + 0x2dc]
0000000142cea099  0f29542470           movaps   xmmword ptr [rsp + 0x70], xmm2
0000000142cea09e  7609                 jbe      0x142cea0a9
0000000142cea0a0  0f2ff0               comiss   xmm6, xmm0
0000000142cea0a3  7304                 jae      0x142cea0a9
0000000142cea0a5  32db                 xor      bl, bl
0000000142cea0a7  eb02                 jmp      0x142cea0ab
0000000142cea0a9  b301                 mov      bl, 1
0000000142cea0ab  0fc2ca01             cmpltps  xmm1, xmm2
0000000142cea0af  0f50c1               movmskps eax, xmm1
0000000142cea0b2  84db                 test     bl, bl
0000000142cea0b4  7505                 jne      0x142cea0bb
0000000142cea0b6  83f80f               cmp      eax, 0xf
0000000142cea0b9  7527                 jne      0x142cea0e2
0000000142cea0bb  488bce               mov      rcx, rsi
0000000142cea0be  e87d64ffff           call     0x142ce0540
0000000142cea0c3  84db                 test     bl, bl
0000000142cea0c5  741b                 je       0x142cea0e2
0000000142cea0c7  f30f109ee4020000     movss    xmm3, dword ptr [rsi + 0x2e4]
0000000142cea0cf  0f28d6               movaps   xmm2, xmm6
0000000142cea0d2  f30f108edc020000     movss    xmm1, dword ptr [rsi + 0x2dc]
0000000142cea0da  488bce               mov      rcx, rsi
0000000142cea0dd  e83e7effff           call     0x142ce1f20
0000000142cea0e2  488d4c2438           lea      rcx, [rsp + 0x38]
0000000142cea0e7  e834310100           call     0x142cfd220
0000000142cea0ec  488d8ea8020000       lea      rcx, [rsi + 0x2a8]
0000000142cea0f3  f30f118620030000     movss    dword ptr [rsi + 0x320], xmm0
0000000142cea0fb  f30f1001             movss    xmm0, dword ptr [rcx]
0000000142cea0ff  0f2fc7               comiss   xmm0, xmm7
0000000142cea102  c74424300000803f     mov      dword ptr [rsp + 0x30], 0x3f800000
0000000142cea10a  7305                 jae      0x142cea111
0000000142cea10c  0f28cf               movaps   xmm1, xmm7
0000000142cea10f  eb11                 jmp      0x142cea122
0000000142cea111  410f2fc7             comiss   xmm0, xmm15
0000000142cea115  488d442430           lea      rax, [rsp + 0x30]
0000000142cea11a  480f46c1             cmovbe   rax, rcx
0000000142cea11e  f30f1008             movss    xmm1, dword ptr [rax]
0000000142cea122  488d8eb0020000       lea      rcx, [rsi + 0x2b0]
0000000142cea129  c74424300000803f     mov      dword ptr [rsp + 0x30], 0x3f800000
0000000142cea131  f30f1001             movss    xmm0, dword ptr [rcx]
0000000142cea135  0f2fc7               comiss   xmm0, xmm7
0000000142cea138  7306                 jae      0x142cea140
0000000142cea13a  440f28e7             movaps   xmm12, xmm7
0000000142cea13e  eb12                 jmp      0x142cea152
0000000142cea140  410f2fc7             comiss   xmm0, xmm15
0000000142cea144  488d442430           lea      rax, [rsp + 0x30]
0000000142cea149  480f46c1             cmovbe   rax, rcx
0000000142cea14d  f3440f1020           movss    xmm12, dword ptr [rax]
0000000142cea152  488d8ea4020000       lea      rcx, [rsi + 0x2a4]
0000000142cea159  c74424300000803f     mov      dword ptr [rsp + 0x30], 0x3f800000
0000000142cea161  f30f1001             movss    xmm0, dword ptr [rcx]
0000000142cea165  0f2fc7               comiss   xmm0, xmm7
0000000142cea168  7308                 jae      0x142cea172
0000000142cea16a  f30f117c2440         movss    dword ptr [rsp + 0x40], xmm7
0000000142cea170  eb17                 jmp      0x142cea189
0000000142cea172  410f2fc7             comiss   xmm0, xmm15
0000000142cea176  488d442430           lea      rax, [rsp + 0x30]
0000000142cea17b  480f46c1             cmovbe   rax, rcx
0000000142cea17f  f30f1000             movss    xmm0, dword ptr [rax]
0000000142cea183  f30f11442440         movss    dword ptr [rsp + 0x40], xmm0
0000000142cea189  488d8ea0020000       lea      rcx, [rsi + 0x2a0]
0000000142cea190  c74424300000803f     mov      dword ptr [rsp + 0x30], 0x3f800000
0000000142cea198  f30f1001             movss    xmm0, dword ptr [rcx]
0000000142cea19c  0f2fc7               comiss   xmm0, xmm7
0000000142cea19f  7308                 jae      0x142cea1a9
0000000142cea1a1  f30f117c2444         movss    dword ptr [rsp + 0x44], xmm7
0000000142cea1a7  eb17                 jmp      0x142cea1c0
0000000142cea1a9  410f2fc7             comiss   xmm0, xmm15
0000000142cea1ad  488d442430           lea      rax, [rsp + 0x30]
0000000142cea1b2  480f46c1             cmovbe   rax, rcx
0000000142cea1b6  f30f1000             movss    xmm0, dword ptr [rax]
0000000142cea1ba  f30f11442444         movss    dword ptr [rsp + 0x44], xmm0
0000000142cea1c0  488d8ed8020000       lea      rcx, [rsi + 0x2d8]
0000000142cea1c7  c74424300000803f     mov      dword ptr [rsp + 0x30], 0x3f800000
0000000142cea1cf  f30f1001             movss    xmm0, dword ptr [rcx]
0000000142cea1d3  0f2fc7               comiss   xmm0, xmm7
0000000142cea1d6  7308                 jae      0x142cea1e0
0000000142cea1d8  f30f117c2430         movss    dword ptr [rsp + 0x30], xmm7
0000000142cea1de  eb17                 jmp      0x142cea1f7
0000000142cea1e0  410f2fc7             comiss   xmm0, xmm15
0000000142cea1e4  488d442430           lea      rax, [rsp + 0x30]
0000000142cea1e9  480f46c1             cmovbe   rax, rcx
0000000142cea1ed  f30f1000             movss    xmm0, dword ptr [rax]
0000000142cea1f1  f30f11442430         movss    dword ptr [rsp + 0x30], xmm0
0000000142cea1f7  f30f10b640030000     movss    xmm6, dword ptr [rsi + 0x340]
0000000142cea1ff  410f28c7             movaps   xmm0, xmm15
0000000142cea203  f30f5eb6f0020000     divss    xmm6, dword ptr [rsi + 0x2f0]
0000000142cea20b  f30f5cc1             subss    xmm0, xmm1
0000000142cea20f  0f28ce               movaps   xmm1, xmm6
0000000142cea212  e8e9479eff           call     0x1426cea00
0000000142cea217  410f28cf             movaps   xmm1, xmm15
0000000142cea21b  f30f5cc8             subss    xmm1, xmm0
0000000142cea21f  410f28c7             movaps   xmm0, xmm15
0000000142cea223  f3410f5cc4           subss    xmm0, xmm12
0000000142cea228  f30f114c2450         movss    dword ptr [rsp + 0x50], xmm1
0000000142cea22e  0f28ce               movaps   xmm1, xmm6
0000000142cea231  e8ca479eff           call     0x1426cea00
0000000142cea236  450f28e7             movaps   xmm12, xmm15
0000000142cea23a  0f28ce               movaps   xmm1, xmm6
0000000142cea23d  f3440f5ce0           subss    xmm12, xmm0
0000000142cea242  410f28c7             movaps   xmm0, xmm15
0000000142cea246  f30f5c442440         subss    xmm0, dword ptr [rsp + 0x40]
0000000142cea24c  e8af479eff           call     0x1426cea00
0000000142cea251  410f28cf             movaps   xmm1, xmm15
0000000142cea255  f30f5cc8             subss    xmm1, xmm0
0000000142cea259  410f28c7             movaps   xmm0, xmm15
0000000142cea25d  f30f5c442444         subss    xmm0, dword ptr [rsp + 0x44]
0000000142cea263  f30f114c2440         movss    dword ptr [rsp + 0x40], xmm1
0000000142cea269  0f28ce               movaps   xmm1, xmm6
0000000142cea26c  e88f479eff           call     0x1426cea00
0000000142cea271  410f28cf             movaps   xmm1, xmm15
0000000142cea275  f30f5cc8             subss    xmm1, xmm0
0000000142cea279  410f28c7             movaps   xmm0, xmm15
0000000142cea27d  f30f5c442430         subss    xmm0, dword ptr [rsp + 0x30]
0000000142cea283  f30f114c2444         movss    dword ptr [rsp + 0x44], xmm1
0000000142cea289  0f28ce               movaps   xmm1, xmm6
0000000142cea28c  e86f479eff           call     0x1426cea00
0000000142cea291  f3440f5cf8           subss    xmm15, xmm0
0000000142cea296  4439b694020000       cmp      dword ptr [rsi + 0x294], r14d
0000000142cea29d  0f8ebc000000         jle      0x142cea35f
0000000142cea2a3  f30f10742450         movss    xmm6, dword ptr [rsp + 0x50]
0000000142cea2a9  f30f107c2440         movss    xmm7, dword ptr [rsp + 0x40]
0000000142cea2af  f3440f106c2444       movss    xmm13, dword ptr [rsp + 0x44]
0000000142cea2b6  66660f1f840000000000 nop      word ptr [rax + rax]
0000000142cea2c0  440fb786ec000000     movzx    r8d, word ptr [rsi + 0xec]
0000000142cea2c8  0f28de               movaps   xmm3, xmm6
0000000142cea2cb  488b9698000000       mov      rdx, qword ptr [rsi + 0x98]
0000000142cea2d2  488bce               mov      rcx, rsi
0000000142cea2d5  e826c0ffff           call     0x142ce6300
0000000142cea2da  8b86ac020000         mov      eax, dword ptr [rsi + 0x2ac]
0000000142cea2e0  85c0                 test     eax, eax
0000000142cea2e2  751d                 jne      0x142cea301
0000000142cea2e4  440fb786ee000000     movzx    r8d, word ptr [rsi + 0xee]
0000000142cea2ec  410f28dc             movaps   xmm3, xmm12
0000000142cea2f0  488b96a0000000       mov      rdx, qword ptr [rsi + 0xa0]
0000000142cea2f7  488bce               mov      rcx, rsi
0000000142cea2fa  e801c0ffff           call     0x142ce6300
0000000142cea2ff  eb11                 jmp      0x142cea312
0000000142cea301  83f801               cmp      eax, 1
0000000142cea304  750c                 jne      0x142cea312
0000000142cea306  410f28cc             movaps   xmm1, xmm12
0000000142cea30a  488bce               mov      rcx, rsi
0000000142cea30d  e8cea7ffff           call     0x142ce4ae0
0000000142cea312  440fb786f0000000     movzx    r8d, word ptr [rsi + 0xf0]
0000000142cea31a  0f28df               movaps   xmm3, xmm7
0000000142cea31d  488b96a8000000       mov      rdx, qword ptr [rsi + 0xa8]
0000000142cea324  488bce               mov      rcx, rsi
0000000142cea327  e8d4bfffff           call     0x142ce6300
0000000142cea32c  440fb786f2000000     movzx    r8d, word ptr [rsi + 0xf2]
0000000142cea334  410f28dd             movaps   xmm3, xmm13
0000000142cea338  488b96b0000000       mov      rdx, qword ptr [rsi + 0xb0]
0000000142cea33f  488bce               mov      rcx, rsi
0000000142cea342  e8b9bfffff           call     0x142ce6300
0000000142cea347  41ffc6               inc      r14d
0000000142cea34a  443bb694020000       cmp      r14d, dword ptr [rsi + 0x294]
0000000142cea351  0f8c69ffffff         jl       0x142cea2c0
0000000142cea357  440f286d90           movaps   xmm13, xmmword ptr [rbp - 0x70]
0000000142cea35c  0f57ff               xorps    xmm7, xmm7
0000000142cea35f  488d4c2438           lea      rcx, [rsp + 0x38]
0000000142cea364  e8b72e0100           call     0x142cfd220
0000000142cea369  410f28cf             movaps   xmm1, xmm15
0000000142cea36d  f30f11860c030000     movss    dword ptr [rsi + 0x30c], xmm0
0000000142cea375  488bce               mov      rcx, rsi
0000000142cea378  e803a6ffff           call     0x142ce4980
0000000142cea37d  488d4c2438           lea      rcx, [rsp + 0x38]
0000000142cea382  e8992e0100           call     0x142cfd220
0000000142cea387  488bce               mov      rcx, rsi
0000000142cea38a  f30f118610030000     movss    dword ptr [rsi + 0x310], xmm0
0000000142cea392  e849dfffff           call     0x142ce82e0
0000000142cea397  488d4c2438           lea      rcx, [rsp + 0x38]
0000000142cea39c  e87f2e0100           call     0x142cfd220
0000000142cea3a1  400fb6d7             movzx    edx, dil
0000000142cea3a5  f30f118614030000     movss    dword ptr [rsi + 0x314], xmm0
0000000142cea3ad  488bce               mov      rcx, rsi
0000000142cea3b0  e8ebc3ffff           call     0x142ce67a0
0000000142cea3b5  488d4c2438           lea      rcx, [rsp + 0x38]
0000000142cea3ba  e8612e0100           call     0x142cfd220
0000000142cea3bf  0f1096c0010000       movups   xmm2, xmmword ptr [rsi + 0x1c0]
0000000142cea3c6  660f6f2d22a83b00     movdqa   xmm5, xmmword ptr [rip + 0x3ba822]
0000000142cea3ce  0f28e2               movaps   xmm4, xmm2
0000000142cea3d1  f30f118618030000     movss    dword ptr [rsi + 0x318], xmm0
0000000142cea3d9  0f28ca               movaps   xmm1, xmm2
0000000142cea3dc  0fc6ca55             shufps   xmm1, xmm2, 0x55
0000000142cea3e0  0f28c2               movaps   xmm0, xmm2
0000000142cea3e3  0f594db0             mulps    xmm1, xmmword ptr [rbp - 0x50]
0000000142cea3e7  0fc6c2ff             shufps   xmm0, xmm2, 0xff
0000000142cea3eb  0fc6e200             shufps   xmm4, xmm2, 0
0000000142cea3ef  0f5965a0             mulps    xmm4, xmmword ptr [rbp - 0x60]
0000000142cea3f3  410f59c6             mulps    xmm0, xmm14
0000000142cea3f7  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000142cea3fb  0f5955c0             mulps    xmm2, xmmword ptr [rbp - 0x40]
0000000142cea3ff  0f58e0               addps    xmm4, xmm0
0000000142cea402  0f58e1               addps    xmm4, xmm1
0000000142cea405  0f58e2               addps    xmm4, xmm2
0000000142cea408  0f28dc               movaps   xmm3, xmm4
0000000142cea40b  0f28d4               movaps   xmm2, xmm4
0000000142cea40e  0f58dc               addps    xmm3, xmm4
0000000142cea411  0f28cc               movaps   xmm1, xmm4
0000000142cea414  0fc6ccd0             shufps   xmm1, xmm4, 0xd0
0000000142cea418  0fc6e4ff             shufps   xmm4, xmm4, 0xff
0000000142cea41c  0f59d3               mulps    xmm2, xmm3
0000000142cea41f  0f28c2               movaps   xmm0, xmm2
0000000142cea422  0fc6c2c1             shufps   xmm0, xmm2, 0xc1
0000000142cea426  0f540513a73b00       andps    xmm0, xmmword ptr [rip + 0x3ba713]
0000000142cea42d  0f5ce8               subps    xmm5, xmm0
0000000142cea430  0fc6d2da             shufps   xmm2, xmm2, 0xda
0000000142cea434  0f541505a73b00       andps    xmm2, xmmword ptr [rip + 0x3ba705]
0000000142cea43b  0f28c3               movaps   xmm0, xmm3
0000000142cea43e  0fc6c3e6             shufps   xmm0, xmm3, 0xe6
0000000142cea442  0f59c8               mulps    xmm1, xmm0
0000000142cea445  0f5cea               subps    xmm5, xmm2
0000000142cea448  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142cea44c  0f1096e0010000       movups   xmm2, xmmword ptr [rsi + 0x1e0]
0000000142cea453  0f5c96b0010000       subps    xmm2, xmmword ptr [rsi + 0x1b0]
0000000142cea45a  0f59e3               mulps    xmm4, xmm3
0000000142cea45d  440f28fd             movaps   xmm15, xmm5
0000000142cea461  0f28dd               movaps   xmm3, xmm5
0000000142cea464  440f28e4             movaps   xmm12, xmm4
0000000142cea468  440f58e1             addps    xmm12, xmm1
0000000142cea46c  0f5ccc               subps    xmm1, xmm4
0000000142cea46f  0f2865d0             movaps   xmm4, xmmword ptr [rbp - 0x30]
0000000142cea473  410f28c4             movaps   xmm0, xmm12
0000000142cea477  0fc6c149             shufps   xmm0, xmm1, 0x49
0000000142cea47b  0fc6c078             shufps   xmm0, xmm0, 0x78
0000000142cea47f  440fc6e1a0           shufps   xmm12, xmm1, 0xa0
0000000142cea484  0f28ca               movaps   xmm1, xmm2
0000000142cea487  440fc6f84c           shufps   xmm15, xmm0, 0x4c
0000000142cea48c  0fc6d8ed             shufps   xmm3, xmm0, 0xed
0000000142cea490  0f28c2               movaps   xmm0, xmm2
0000000142cea493  0fc6cac9             shufps   xmm1, xmm2, 0xc9
0000000142cea497  0f59c4               mulps    xmm0, xmm4
0000000142cea49a  410f59ce             mulps    xmm1, xmm14
0000000142cea49e  0f5cc8               subps    xmm1, xmm0
0000000142cea4a1  0f28c2               movaps   xmm0, xmm2
0000000142cea4a4  0f594580             mulps    xmm0, xmmword ptr [rbp - 0x80]
0000000142cea4a8  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cea4ac  0f58c8               addps    xmm1, xmm0
0000000142cea4af  0f28f1               movaps   xmm6, xmm1
0000000142cea4b2  0fc6f1c9             shufps   xmm6, xmm1, 0xc9
0000000142cea4b6  410f59f6             mulps    xmm6, xmm14
0000000142cea4ba  0f59e1               mulps    xmm4, xmm1
0000000142cea4bd  0fc6db72             shufps   xmm3, xmm3, 0x72
0000000142cea4c1  450fc6e488           shufps   xmm12, xmm12, 0x88
0000000142cea4c6  450fc6ff78           shufps   xmm15, xmm15, 0x78
0000000142cea4cb  0f295c2450           movaps   xmmword ptr [rsp + 0x50], xmm3
0000000142cea4d0  0f5cf4               subps    xmm6, xmm4
0000000142cea4d3  440fc6e5e4           shufps   xmm12, xmm5, 0xe4
0000000142cea4d8  0fc6f6c9             shufps   xmm6, xmm6, 0xc9
0000000142cea4dc  0f58f6               addps    xmm6, xmm6
0000000142cea4df  0f58f2               addps    xmm6, xmm2
0000000142cea4e2  4084ff               test     dil, dil
0000000142cea4e5  7415                 je       0x142cea4fc
0000000142cea4e7  410f28db             movaps   xmm3, xmm11
0000000142cea4eb  450f28fa             movaps   xmm15, xmm10
0000000142cea4ef  0f295c2450           movaps   xmmword ptr [rsp + 0x50], xmm3
0000000142cea4f4  450f28e0             movaps   xmm12, xmm8
0000000142cea4f8  410f28f1             movaps   xmm6, xmm9
0000000142cea4fc  480fbf96ea000000     movsx    rdx, word ptr [rsi + 0xea]
0000000142cea504  0fbf86e4000000       movsx    eax, word ptr [rsi + 0xe4]
0000000142cea50b  f3450f107704         movss    xmm14, dword ptr [r15 + 4]
0000000142cea511  450fc6f600           shufps   xmm14, xmm14, 0
0000000142cea516  3bd0                 cmp      edx, eax
0000000142cea518  0f8daa010000         jge      0x142cea6c8
0000000142cea51e  488bca               mov      rcx, rdx
0000000142cea521  4c8d049500000000     lea      r8, [rdx*4]
0000000142cea529  48c1e104             shl      rcx, 4
0000000142cea52d  0f1f00               nop      dword ptr [rax]
0000000142cea530  488b4610             mov      rax, qword ptr [rsi + 0x10]
0000000142cea534  410f2e3c00           ucomiss  xmm7, dword ptr [r8 + rax]
0000000142cea539  0f8470010000         je       0x142cea6af
0000000142cea53f  4c8b8e10010000       mov      r9, qword ptr [rsi + 0x110]
0000000142cea546  420f102c09           movups   xmm5, xmmword ptr [rcx + r9]
0000000142cea54b  0f28cd               movaps   xmm1, xmm5
0000000142cea54e  0f540d3b8d3900       andps    xmm1, xmmword ptr [rip + 0x398d3b]
0000000142cea555  0fc20d338d390000     cmpeqps  xmm1, xmmword ptr [rip + 0x398d33]
0000000142cea55d  0f50c1               movmskps eax, xmm1
0000000142cea560  a807                 test     al, 7
0000000142cea562  7534                 jne      0x142cea598
0000000142cea564  0f28d5               movaps   xmm2, xmm5
0000000142cea567  0f59d5               mulps    xmm2, xmm5
0000000142cea56a  0f28ca               movaps   xmm1, xmm2
0000000142cea56d  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cea571  f30f58d1             addss    xmm2, xmm1
0000000142cea575  0f28c1               movaps   xmm0, xmm1
0000000142cea578  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cea57c  f30f58d0             addss    xmm2, xmm0
0000000142cea580  660f6f05582b9000     movdqa   xmm0, xmmword ptr [rip + 0x902b58]
0000000142cea588  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cea58c  0fc2c201             cmpltps  xmm0, xmm2
0000000142cea590  0f50c0               movmskps eax, xmm0
0000000142cea593  83f80f               cmp      eax, 0xf
0000000142cea596  756b                 jne      0x142cea603
0000000142cea598  0f1096f0010000       movups   xmm2, xmmword ptr [rsi + 0x1f0]
0000000142cea59f  488b06               mov      rax, qword ptr [rsi]
0000000142cea5a2  0f28da               movaps   xmm3, xmm2
0000000142cea5a5  0fc6dac9             shufps   xmm3, xmm2, 0xc9
0000000142cea5a9  0f28c3               movaps   xmm0, xmm3
0000000142cea5ac  0f102401             movups   xmm4, xmmword ptr [rcx + rax]
0000000142cea5b0  0f59a600020000       mulps    xmm4, xmmword ptr [rsi + 0x200]
0000000142cea5b7  0f59c4               mulps    xmm0, xmm4
0000000142cea5ba  0f28cc               movaps   xmm1, xmm4
0000000142cea5bd  0fc6ccc9             shufps   xmm1, xmm4, 0xc9
0000000142cea5c1  0f59ca               mulps    xmm1, xmm2
0000000142cea5c4  0f5cc8               subps    xmm1, xmm0
0000000142cea5c7  0f28c2               movaps   xmm0, xmm2
0000000142cea5ca  0fc6c2ff             shufps   xmm0, xmm2, 0xff
0000000142cea5ce  0f59c4               mulps    xmm0, xmm4
0000000142cea5d1  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cea5d5  0f58c1               addps    xmm0, xmm1
0000000142cea5d8  0f28e8               movaps   xmm5, xmm0
0000000142cea5db  0fc6e8c9             shufps   xmm5, xmm0, 0xc9
0000000142cea5df  0f59ea               mulps    xmm5, xmm2
0000000142cea5e2  0f59c3               mulps    xmm0, xmm3
0000000142cea5e5  0f285c2450           movaps   xmm3, xmmword ptr [rsp + 0x50]
0000000142cea5ea  0f5ce8               subps    xmm5, xmm0
0000000142cea5ed  0fc6edc9             shufps   xmm5, xmm5, 0xc9
0000000142cea5f1  0f58ed               addps    xmm5, xmm5
0000000142cea5f4  0f58ec               addps    xmm5, xmm4
0000000142cea5f7  0f58aee0010000       addps    xmm5, xmmword ptr [rsi + 0x1e0]
0000000142cea5fe  420f112c09           movups   xmmword ptr [rcx + r9], xmm5
0000000142cea603  488b8620010000       mov      rax, qword ptr [rsi + 0x120]
0000000142cea60a  0f100c01             movups   xmm1, xmmword ptr [rcx + rax]
0000000142cea60e  488b8628010000       mov      rax, qword ptr [rsi + 0x128]
0000000142cea615  0f28d1               movaps   xmm2, xmm1
0000000142cea618  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000142cea61c  0f28c1               movaps   xmm0, xmm1
0000000142cea61f  0fc6c100             shufps   xmm0, xmm1, 0
0000000142cea623  410f59c2             mulps    xmm0, xmm10
0000000142cea627  410f59d3             mulps    xmm2, xmm11
0000000142cea62b  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142cea62f  410f59c8             mulps    xmm1, xmm8
0000000142cea633  0f58d0               addps    xmm2, xmm0
0000000142cea636  0f28c5               movaps   xmm0, xmm5
0000000142cea639  410f58c1             addps    xmm0, xmm9
0000000142cea63d  0f58d1               addps    xmm2, xmm1
0000000142cea640  0f5cc2               subps    xmm0, xmm2
0000000142cea643  410f59c5             mulps    xmm0, xmm13
0000000142cea647  0f110401             movups   xmmword ptr [rcx + rax], xmm0
0000000142cea64b  488b8618010000       mov      rax, qword ptr [rsi + 0x118]
0000000142cea652  0f100c01             movups   xmm1, xmmword ptr [rcx + rax]
0000000142cea656  488b8630010000       mov      rax, qword ptr [rsi + 0x130]
0000000142cea65d  0f28d1               movaps   xmm2, xmm1
0000000142cea660  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000142cea664  0f28c1               movaps   xmm0, xmm1
0000000142cea667  0fc6c100             shufps   xmm0, xmm1, 0
0000000142cea66b  410f59c7             mulps    xmm0, xmm15
0000000142cea66f  0f59d3               mulps    xmm2, xmm3
0000000142cea672  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142cea676  410f59cc             mulps    xmm1, xmm12
0000000142cea67a  0f58d0               addps    xmm2, xmm0
0000000142cea67d  0f28c5               movaps   xmm0, xmm5
0000000142cea680  0f58c6               addps    xmm0, xmm6
0000000142cea683  0f58d1               addps    xmm2, xmm1
0000000142cea686  0f5cc2               subps    xmm0, xmm2
0000000142cea689  410f59c5             mulps    xmm0, xmm13
0000000142cea68d  0f110401             movups   xmmword ptr [rcx + rax], xmm0
0000000142cea691  488b8620010000       mov      rax, qword ptr [rsi + 0x120]
0000000142cea698  0f5c2c01             subps    xmm5, xmmword ptr [rcx + rax]
0000000142cea69c  410f59ee             mulps    xmm5, xmm14
0000000142cea6a0  0f582c01             addps    xmm5, xmmword ptr [rcx + rax]
0000000142cea6a4  488b8610010000       mov      rax, qword ptr [rsi + 0x110]
0000000142cea6ab  0f112c01             movups   xmmword ptr [rcx + rax], xmm5
0000000142cea6af  0fbf86e4000000       movsx    eax, word ptr [rsi + 0xe4]
0000000142cea6b6  ffc2                 inc      edx
0000000142cea6b8  4983c004             add      r8, 4
0000000142cea6bc  4883c110             add      rcx, 0x10
0000000142cea6c0  3bd0                 cmp      edx, eax
0000000142cea6c2  0f8c68feffff         jl       0x142cea530
0000000142cea6c8  488d4c2438           lea      rcx, [rsp + 0x38]
0000000142cea6cd  e84e2b0100           call     0x142cfd220
0000000142cea6d2  f30f58861c030000     addss    xmm0, dword ptr [rsi + 0x31c]
0000000142cea6da  0f284c2470           movaps   xmm1, xmmword ptr [rsp + 0x70]
0000000142cea6df  488d5580             lea      rdx, [rbp - 0x80]
0000000142cea6e3  488bce               mov      rcx, rsi
0000000142cea6e6  0f294d80             movaps   xmmword ptr [rbp - 0x80], xmm1
0000000142cea6ea  f30f11861c030000     movss    dword ptr [rsi + 0x31c], xmm0
0000000142cea6f2  e8a9000000           call     0x142cea7a0
0000000142cea6f7  488d4c2438           lea      rcx, [rsp + 0x38]
0000000142cea6fc  e81f2b0100           call     0x142cfd220
0000000142cea701  488d4c2460           lea      rcx, [rsp + 0x60]
0000000142cea706  f30f118624030000     movss    dword ptr [rsi + 0x324], xmm0
0000000142cea70e  e8cd2a0100           call     0x142cfd1e0
0000000142cea713  440f288c2490010000   movaps   xmm9, xmmword ptr [rsp + 0x190]
0000000142cea71c  440f288424a0010000   movaps   xmm8, xmmword ptr [rsp + 0x1a0]
0000000142cea725  440f28a42460010000   movaps   xmm12, xmmword ptr [rsp + 0x160]
0000000142cea72e  440f289c2470010000   movaps   xmm11, xmmword ptr [rsp + 0x170]
0000000142cea737  440f28942480010000   movaps   xmm10, xmmword ptr [rsp + 0x180]
0000000142cea740  440f28ac2450010000   movaps   xmm13, xmmword ptr [rsp + 0x150]
0000000142cea749  440f28b42440010000   movaps   xmm14, xmmword ptr [rsp + 0x140]
0000000142cea752  0f28bc24b0010000     movaps   xmm7, xmmword ptr [rsp + 0x1b0]
0000000142cea75a  0f28b424c0010000     movaps   xmm6, xmmword ptr [rsp + 0x1c0]
0000000142cea762  488bbc24e0010000     mov      rdi, qword ptr [rsp + 0x1e0]
0000000142cea76a  488b9c2420020000     mov      rbx, qword ptr [rsp + 0x220]
0000000142cea772  440f28bc2430010000   movaps   xmm15, xmmword ptr [rsp + 0x130]
0000000142cea77b  f30f118628030000     movss    dword ptr [rsi + 0x328], xmm0
0000000142cea783  4881c4e8010000       add      rsp, 0x1e8
0000000142cea78a  415f                 pop      r15
0000000142cea78c  415e                 pop      r14
0000000142cea78e  5e                   pop      rsi
0000000142cea78f  5d                   pop      rbp
0000000142cea790  c3                   ret      
