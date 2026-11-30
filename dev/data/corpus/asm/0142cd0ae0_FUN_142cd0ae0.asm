; 0x142cd0ae0..0x142cd16e0 linear .pdata disassembly
0000000142cd0ae0  488bc4               mov      rax, rsp
0000000142cd0ae3  55                   push     rbp
0000000142cd0ae4  53                   push     rbx
0000000142cd0ae5  56                   push     rsi
0000000142cd0ae6  57                   push     rdi
0000000142cd0ae7  4154                 push     r12
0000000142cd0ae9  4155                 push     r13
0000000142cd0aeb  4156                 push     r14
0000000142cd0aed  4157                 push     r15
0000000142cd0aef  488da848faffff       lea      rbp, [rax - 0x5b8]
0000000142cd0af6  4881ec78060000       sub      rsp, 0x678
0000000142cd0afd  0f2970a8             movaps   xmmword ptr [rax - 0x58], xmm6
0000000142cd0b01  0f297898             movaps   xmmword ptr [rax - 0x68], xmm7
0000000142cd0b05  440f294088           movaps   xmmword ptr [rax - 0x78], xmm8
0000000142cd0b0a  440f298878ffffff     movaps   xmmword ptr [rax - 0x88], xmm9
0000000142cd0b12  440f299068ffffff     movaps   xmmword ptr [rax - 0x98], xmm10
0000000142cd0b1a  440f299858ffffff     movaps   xmmword ptr [rax - 0xa8], xmm11
0000000142cd0b22  440f29a048ffffff     movaps   xmmword ptr [rax - 0xb8], xmm12
0000000142cd0b2a  440f29a838ffffff     movaps   xmmword ptr [rax - 0xc8], xmm13
0000000142cd0b32  440f29b028ffffff     movaps   xmmword ptr [rax - 0xd8], xmm14
0000000142cd0b3a  440f29b818ffffff     movaps   xmmword ptr [rax - 0xe8], xmm15
0000000142cd0b42  488b05f753df00       mov      rax, qword ptr [rip + 0xdf53f7]
0000000142cd0b49  4833c4               xor      rax, rsp
0000000142cd0b4c  488985c0040000       mov      qword ptr [rbp + 0x4c0], rax
0000000142cd0b53  410f106910           movups   xmm5, xmmword ptr [r9 + 0x10]
0000000142cd0b58  498bf8               mov      rdi, r8
0000000142cd0b5b  450f1028             movups   xmm13, xmmword ptr [r8]
0000000142cd0b5f  440f28cd             movaps   xmm9, xmm5
0000000142cd0b63  450f5c29             subps    xmm13, xmmword ptr [r9]
0000000142cd0b67  410f105010           movups   xmm2, xmmword ptr [r8 + 0x10]
0000000142cd0b6c  0f28c5               movaps   xmm0, xmm5
0000000142cd0b6f  410f5c11             subps    xmm2, xmmword ptr [r9]
0000000142cd0b73  450f107850           movups   xmm15, xmmword ptr [r8 + 0x50]
0000000142cd0b78  0f28dd               movaps   xmm3, xmm5
0000000142cd0b7b  66440f6f353cb79100   movdqa   xmm14, xmmword ptr [rip + 0x91b73c]
0000000142cd0b84  4c8bfa               mov      r15, rdx
0000000142cd0b87  440fc6cdc9           shufps   xmm9, xmm5, 0xc9
0000000142cd0b8c  410f28f5             movaps   xmm6, xmm13
0000000142cd0b90  410f28c9             movaps   xmm1, xmm9
0000000142cd0b94  0fc6ddff             shufps   xmm3, xmm5, 0xff
0000000142cd0b98  410f59cd             mulps    xmm1, xmm13
0000000142cd0b9c  410f28f9             movaps   xmm7, xmm9
0000000142cd0ba0  488bf1               mov      rsi, rcx
0000000142cd0ba3  4c894d80             mov      qword ptr [rbp - 0x80], r9
0000000142cd0ba7  410fc6f5c9           shufps   xmm6, xmm13, 0xc9
0000000142cd0bac  450f28c7             movaps   xmm8, xmm15
0000000142cd0bb0  0f59c6               mulps    xmm0, xmm6
0000000142cd0bb3  0f5cc8               subps    xmm1, xmm0
0000000142cd0bb6  0f28c3               movaps   xmm0, xmm3
0000000142cd0bb9  410f59c5             mulps    xmm0, xmm13
0000000142cd0bbd  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cd0bc1  0f58c8               addps    xmm1, xmm0
0000000142cd0bc4  0f59f9               mulps    xmm7, xmm1
0000000142cd0bc7  0f28c1               movaps   xmm0, xmm1
0000000142cd0bca  0fc6c1c9             shufps   xmm0, xmm1, 0xc9
0000000142cd0bce  0f28ca               movaps   xmm1, xmm2
0000000142cd0bd1  0f59c5               mulps    xmm0, xmm5
0000000142cd0bd4  410f59c9             mulps    xmm1, xmm9
0000000142cd0bd8  0f5cf8               subps    xmm7, xmm0
0000000142cd0bdb  0f28c2               movaps   xmm0, xmm2
0000000142cd0bde  0fc6c2c9             shufps   xmm0, xmm2, 0xc9
0000000142cd0be2  0f59c5               mulps    xmm0, xmm5
0000000142cd0be5  0fc6ffc9             shufps   xmm7, xmm7, 0xc9
0000000142cd0be9  0f58ff               addps    xmm7, xmm7
0000000142cd0bec  0f5cc8               subps    xmm1, xmm0
0000000142cd0bef  0f28c2               movaps   xmm0, xmm2
0000000142cd0bf2  0f59c3               mulps    xmm0, xmm3
0000000142cd0bf5  0f281d043e2b00       movaps   xmm3, xmmword ptr [rip + 0x2b3e04]
0000000142cd0bfc  410f58fd             addps    xmm7, xmm13
0000000142cd0c00  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cd0c04  0f58c8               addps    xmm1, xmm0
0000000142cd0c07  440f59c9             mulps    xmm9, xmm1
0000000142cd0c0b  0f28c1               movaps   xmm0, xmm1
0000000142cd0c0e  0fc6c1c9             shufps   xmm0, xmm1, 0xc9
0000000142cd0c12  0f59c5               mulps    xmm0, xmm5
0000000142cd0c15  440f5cc8             subps    xmm9, xmm0
0000000142cd0c19  0f28c3               movaps   xmm0, xmm3
0000000142cd0c1c  410fc2c701           cmpltps  xmm0, xmm15
0000000142cd0c21  0f50c0               movmskps eax, xmm0
0000000142cd0c24  450fc6c9c9           shufps   xmm9, xmm9, 0xc9
0000000142cd0c29  450f58c9             addps    xmm9, xmm9
0000000142cd0c2d  440f58ca             addps    xmm9, xmm2
0000000142cd0c31  83f80f               cmp      eax, 0xf
0000000142cd0c34  7508                 jne      0x142cd0c3e
0000000142cd0c36  450f28c6             movaps   xmm8, xmm14
0000000142cd0c3a  450f58c7             addps    xmm8, xmm15
0000000142cd0c3e  4d637038             movsxd   r14, dword ptr [r8 + 0x38]
0000000142cd0c42  4c8d8db0000000       lea      r9, [rbp + 0xb0]
0000000142cd0c49  4533ed               xor      r13d, r13d
0000000142cd0c4c  4c898db0040000       mov      qword ptr [rbp + 0x4b0], r9
0000000142cd0c53  48c785b804000040000000 mov      qword ptr [rbp + 0x4b8], 0x40
0000000142cd0c5e  4585f6               test     r14d, r14d
0000000142cd0c61  0f8e85020000         jle      0x142cd0eec
0000000142cd0c67  410f105840           movups   xmm3, xmmword ptr [r8 + 0x40]
0000000142cd0c6c  660f6f25dc004400     movdqa   xmm4, xmmword ptr [rip + 0x4400dc]
0000000142cd0c74  0f28c3               movaps   xmm0, xmm3
0000000142cd0c77  0fc6c300             shufps   xmm0, xmm3, 0
0000000142cd0c7b  0f57e5               xorps    xmm4, xmm5
0000000142cd0c7e  0f28cb               movaps   xmm1, xmm3
0000000142cd0c81  0f28ec               movaps   xmm5, xmm4
0000000142cd0c84  0fc6cbff             shufps   xmm1, xmm3, 0xff
0000000142cd0c88  0f28d4               movaps   xmm2, xmm4
0000000142cd0c8b  0f59cc               mulps    xmm1, xmm4
0000000142cd0c8e  0fc6d44e             shufps   xmm2, xmm4, 0x4e
0000000142cd0c92  0f5715c7004400       xorps    xmm2, xmmword ptr [rip + 0x4400c7]
0000000142cd0c99  0fc6ec1b             shufps   xmm5, xmm4, 0x1b
0000000142cd0c9d  0f572dcc004400       xorps    xmm5, xmmword ptr [rip + 0x4400cc]
0000000142cd0ca4  0f59e8               mulps    xmm5, xmm0
0000000142cd0ca7  0f28c3               movaps   xmm0, xmm3
0000000142cd0caa  0fc6c355             shufps   xmm0, xmm3, 0x55
0000000142cd0cae  0f59d0               mulps    xmm2, xmm0
0000000142cd0cb1  0f28c4               movaps   xmm0, xmm4
0000000142cd0cb4  0fc6c4b1             shufps   xmm0, xmm4, 0xb1
0000000142cd0cb8  0f58e9               addps    xmm5, xmm1
0000000142cd0cbb  0f57051e542b00       xorps    xmm0, xmmword ptr [rip + 0x2b541e]
0000000142cd0cc2  0f28cc               movaps   xmm1, xmm4
0000000142cd0cc5  0f59ce               mulps    xmm1, xmm6
0000000142cd0cc8  0fc6dbaa             shufps   xmm3, xmm3, 0xaa
0000000142cd0ccc  0f59c3               mulps    xmm0, xmm3
0000000142cd0ccf  0f58ea               addps    xmm5, xmm2
0000000142cd0cd2  0f28d4               movaps   xmm2, xmm4
0000000142cd0cd5  0fc6d4c9             shufps   xmm2, xmm4, 0xc9
0000000142cd0cd9  0f58e8               addps    xmm5, xmm0
0000000142cd0cdc  0f28c2               movaps   xmm0, xmm2
0000000142cd0cdf  410f59c5             mulps    xmm0, xmm13
0000000142cd0ce3  0f28dd               movaps   xmm3, xmm5
0000000142cd0ce6  0f5cc8               subps    xmm1, xmm0
0000000142cd0ce9  0f28c4               movaps   xmm0, xmm4
0000000142cd0cec  0fc6c4ff             shufps   xmm0, xmm4, 0xff
0000000142cd0cf0  0f58dd               addps    xmm3, xmm5
0000000142cd0cf3  410f59c5             mulps    xmm0, xmm13
0000000142cd0cf7  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cd0cfb  0f58c1               addps    xmm0, xmm1
0000000142cd0cfe  0f28cb               movaps   xmm1, xmm3
0000000142cd0d01  0fc6cbe6             shufps   xmm1, xmm3, 0xe6
0000000142cd0d05  0f59d0               mulps    xmm2, xmm0
0000000142cd0d08  0f28f0               movaps   xmm6, xmm0
0000000142cd0d0b  0fc6f0c9             shufps   xmm6, xmm0, 0xc9
0000000142cd0d0f  0f59f4               mulps    xmm6, xmm4
0000000142cd0d12  660f6f25d63e3d00     movdqa   xmm4, xmmword ptr [rip + 0x3d3ed6]
0000000142cd0d1a  0f5cf2               subps    xmm6, xmm2
0000000142cd0d1d  0f28d3               movaps   xmm2, xmm3
0000000142cd0d20  0f59d5               mulps    xmm2, xmm5
0000000142cd0d23  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142cd0d27  0fc6f6c9             shufps   xmm6, xmm6, 0xc9
0000000142cd0d2b  0f28c2               movaps   xmm0, xmm2
0000000142cd0d2e  0f58f6               addps    xmm6, xmm6
0000000142cd0d31  0fc6c2c1             shufps   xmm0, xmm2, 0xc1
0000000142cd0d35  0f5405043e3d00       andps    xmm0, xmmword ptr [rip + 0x3d3e04]
0000000142cd0d3c  0f5ce0               subps    xmm4, xmm0
0000000142cd0d3f  0fc6d2da             shufps   xmm2, xmm2, 0xda
0000000142cd0d43  0f5415f63d3d00       andps    xmm2, xmmword ptr [rip + 0x3d3df6]
0000000142cd0d4a  0f28c5               movaps   xmm0, xmm5
0000000142cd0d4d  0fc6c5d0             shufps   xmm0, xmm5, 0xd0
0000000142cd0d51  410f58f5             addps    xmm6, xmm13
0000000142cd0d55  0f59c8               mulps    xmm1, xmm0
0000000142cd0d58  0f5ce2               subps    xmm4, xmm2
0000000142cd0d5b  0fc6edff             shufps   xmm5, xmm5, 0xff
0000000142cd0d5f  0f59dd               mulps    xmm3, xmm5
0000000142cd0d62  440f28dc             movaps   xmm11, xmm4
0000000142cd0d66  440f28e4             movaps   xmm12, xmm4
0000000142cd0d6a  440f28d3             movaps   xmm10, xmm3
0000000142cd0d6e  440f58d1             addps    xmm10, xmm1
0000000142cd0d72  0f5ccb               subps    xmm1, xmm3
0000000142cd0d75  410f28c2             movaps   xmm0, xmm10
0000000142cd0d79  440fc6d1a0           shufps   xmm10, xmm1, 0xa0
0000000142cd0d7e  0fc6c149             shufps   xmm0, xmm1, 0x49
0000000142cd0d82  0fc6c078             shufps   xmm0, xmm0, 0x78
0000000142cd0d86  440fc6d84c           shufps   xmm11, xmm0, 0x4c
0000000142cd0d8b  440fc6e0ed           shufps   xmm12, xmm0, 0xed
0000000142cd0d90  450fc6d288           shufps   xmm10, xmm10, 0x88
0000000142cd0d95  450fc6db78           shufps   xmm11, xmm11, 0x78
0000000142cd0d9a  450fc6e472           shufps   xmm12, xmm12, 0x72
0000000142cd0d9f  440fc6d4e4           shufps   xmm10, xmm4, 0xe4
0000000142cd0da4  4489b5bc040000       mov      dword ptr [rbp + 0x4bc], r14d
0000000142cd0dab  bb10000000           mov      ebx, 0x10
0000000142cd0db0  4183fe40             cmp      r14d, 0x40
0000000142cd0db4  7e36                 jle      0x142cd0dec
0000000142cd0db6  418bce               mov      ecx, r14d
0000000142cd0db9  4489b5b8040000       mov      dword ptr [rbp + 0x4b8], r14d
0000000142cd0dc0  4c8d05399c2a00       lea      r8, [rip + 0x2a9c39]
0000000142cd0dc7  c1e104               shl      ecx, 4
0000000142cd0dca  4533c9               xor      r9d, r9d
0000000142cd0dcd  4c89442420           mov      qword ptr [rsp + 0x20], r8
0000000142cd0dd2  8bd3                 mov      edx, ebx
0000000142cd0dd4  e807d1fdff           call     0x142cadee0
0000000142cd0dd9  66440f6f35deb49100   movdqa   xmm14, xmmword ptr [rip + 0x91b4de]
0000000142cd0de2  4c8bc8               mov      r9, rax
0000000142cd0de5  488985b0040000       mov      qword ptr [rbp + 0x4b0], rax
0000000142cd0dec  488b4f30             mov      rcx, qword ptr [rdi + 0x30]
0000000142cd0df0  498bd6               mov      rdx, r14
0000000142cd0df3  0f1009               movups   xmm1, xmmword ptr [rcx]
0000000142cd0df6  440f28c1             movaps   xmm8, xmm1
0000000142cd0dfa  0f28c1               movaps   xmm0, xmm1
0000000142cd0dfd  440fc6c100           shufps   xmm8, xmm1, 0
0000000142cd0e02  450f59c3             mulps    xmm8, xmm11
0000000142cd0e06  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cd0e0a  410f59c4             mulps    xmm0, xmm12
0000000142cd0e0e  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142cd0e12  440f58c6             addps    xmm8, xmm6
0000000142cd0e16  410f59ca             mulps    xmm1, xmm10
0000000142cd0e1a  440f58c0             addps    xmm8, xmm0
0000000142cd0e1e  440f58c1             addps    xmm8, xmm1
0000000142cd0e22  450f1101             movups   xmmword ptr [r9], xmm8
0000000142cd0e26  410f28d8             movaps   xmm3, xmm8
0000000142cd0e2a  4983fe01             cmp      r14, 1
0000000142cd0e2e  7e5b                 jle      0x142cd0e8b
0000000142cd0e30  498d4eff             lea      rcx, [r14 - 1]
0000000142cd0e34  0f1f4000             nop      dword ptr [rax]
0000000142cd0e38  0f1f840000000000     nop      dword ptr [rax + rax]
0000000142cd0e40  488b4730             mov      rax, qword ptr [rdi + 0x30]
0000000142cd0e44  0f100c03             movups   xmm1, xmmword ptr [rbx + rax]
0000000142cd0e48  488b85b0040000       mov      rax, qword ptr [rbp + 0x4b0]
0000000142cd0e4f  0f28d1               movaps   xmm2, xmm1
0000000142cd0e52  0fc6d100             shufps   xmm2, xmm1, 0
0000000142cd0e56  0f28c1               movaps   xmm0, xmm1
0000000142cd0e59  410f59d3             mulps    xmm2, xmm11
0000000142cd0e5d  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cd0e61  410f59c4             mulps    xmm0, xmm12
0000000142cd0e65  0f58d6               addps    xmm2, xmm6
0000000142cd0e68  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142cd0e6c  410f59ca             mulps    xmm1, xmm10
0000000142cd0e70  0f58d0               addps    xmm2, xmm0
0000000142cd0e73  0f58d1               addps    xmm2, xmm1
0000000142cd0e76  0f111418             movups   xmmword ptr [rax + rbx], xmm2
0000000142cd0e7a  4883c310             add      rbx, 0x10
0000000142cd0e7e  0f5dda               minps    xmm3, xmm2
0000000142cd0e81  440f5fc2             maxps    xmm8, xmm2
0000000142cd0e85  4883e901             sub      rcx, 1
0000000142cd0e89  75b5                 jne      0x142cd0e40
0000000142cd0e8b  660f6f154d362b00     movdqa   xmm2, xmmword ptr [rip + 0x2b364d]
0000000142cd0e93  410f28c8             movaps   xmm1, xmm8
0000000142cd0e97  0f58cb               addps    xmm1, xmm3
0000000142cd0e9a  0f59ca               mulps    xmm1, xmm2
0000000142cd0e9d  0f28c1               movaps   xmm0, xmm1
0000000142cd0ea0  0f5cc7               subps    xmm0, xmm7
0000000142cd0ea3  0f28f9               movaps   xmm7, xmm1
0000000142cd0ea6  440f58c8             addps    xmm9, xmm0
0000000142cd0eaa  4585f6               test     r14d, r14d
0000000142cd0ead  7e1f                 jle      0x142cd0ece
0000000142cd0eaf  498bcd               mov      rcx, r13
0000000142cd0eb2  488b85b0040000       mov      rax, qword ptr [rbp + 0x4b0]
0000000142cd0eb9  0f100408             movups   xmm0, xmmword ptr [rax + rcx]
0000000142cd0ebd  0f5cc1               subps    xmm0, xmm1
0000000142cd0ec0  0f110408             movups   xmmword ptr [rax + rcx], xmm0
0000000142cd0ec4  4883c110             add      rcx, 0x10
0000000142cd0ec8  4883ea01             sub      rdx, 1
0000000142cd0ecc  75e4                 jne      0x142cd0eb2
0000000142cd0ece  4c8b8db0040000       mov      r9, qword ptr [rbp + 0x4b0]
0000000142cd0ed5  440f5cc3             subps    xmm8, xmm3
0000000142cd0ed9  0f281d203b2b00       movaps   xmm3, xmmword ptr [rip + 0x2b3b20]
0000000142cd0ee0  440f59c2             mulps    xmm8, xmm2
0000000142cd0ee4  450f58c7             addps    xmm8, xmm15
0000000142cd0ee8  450f58c6             addps    xmm8, xmm14
0000000142cd0eec  0f107720             movups   xmm6, xmmword ptr [rdi + 0x20]
0000000142cd0ef0  450f28e9             movaps   xmm13, xmm9
0000000142cd0ef4  66440f6f15f39b2a00   movdqa   xmm10, xmmword ptr [rip + 0x2a9bf3]
0000000142cd0efd  440f5cef             subps    xmm13, xmm7
0000000142cd0f01  0f28d6               movaps   xmm2, xmm6
0000000142cd0f04  440f294520           movaps   xmmword ptr [rbp + 0x20], xmm8
0000000142cd0f09  410f28c2             movaps   xmm0, xmm10
0000000142cd0f0d  0f28cf               movaps   xmm1, xmm7
0000000142cd0f10  450f57e4             xorps    xmm12, xmm12
0000000142cd0f14  450f28f0             movaps   xmm14, xmm8
0000000142cd0f18  440f28df             movaps   xmm11, xmm7
0000000142cd0f1c  450fc6f055           shufps   xmm14, xmm8, 0x55
0000000142cd0f21  410f54c5             andps    xmm0, xmm13
0000000142cd0f25  410f59d5             mulps    xmm2, xmm13
0000000142cd0f29  0f294510             movaps   xmmword ptr [rbp + 0x10], xmm0
0000000142cd0f2d  410f28e1             movaps   xmm4, xmm9
0000000142cd0f31  0f28c7               movaps   xmm0, xmm7
0000000142cd0f34  440f296d00           movaps   xmmword ptr [rbp], xmm13
0000000142cd0f39  440fc6df55           shufps   xmm11, xmm7, 0x55
0000000142cd0f3e  410f28e9             movaps   xmm5, xmm9
0000000142cd0f42  0f58d7               addps    xmm2, xmm7
0000000142cd0f45  410fc6e155           shufps   xmm4, xmm9, 0x55
0000000142cd0f4a  0f5dc2               minps    xmm0, xmm2
0000000142cd0f4d  0f5fca               maxps    xmm1, xmm2
0000000142cd0f50  0f2945e0             movaps   xmmword ptr [rbp - 0x20], xmm0
0000000142cd0f54  0f28d7               movaps   xmm2, xmm7
0000000142cd0f57  410f28c1             movaps   xmm0, xmm9
0000000142cd0f5b  0f294df0             movaps   xmmword ptr [rbp - 0x10], xmm1
0000000142cd0f5f  f30f100d71803800     movss    xmm1, dword ptr [rip + 0x388071]
0000000142cd0f67  f30f5cc7             subss    xmm0, xmm7
0000000142cd0f6b  410f2fc4             comiss   xmm0, xmm12
0000000142cd0f6f  7215                 jb       0x142cd0f86
0000000142cd0f71  410f28e8             movaps   xmm5, xmm8
0000000142cd0f75  f3410f58d0           addss    xmm2, xmm8
0000000142cd0f7a  f3410f58e9           addss    xmm5, xmm9
0000000142cd0f7f  f3450f58c0           addss    xmm8, xmm8
0000000142cd0f84  eb0f                 jmp      0x142cd0f95
0000000142cd0f86  f3410f5cd0           subss    xmm2, xmm8
0000000142cd0f8b  f3410f5ce8           subss    xmm5, xmm8
0000000142cd0f90  f3440f59c1           mulss    xmm8, xmm1
0000000142cd0f95  0f28c4               movaps   xmm0, xmm4
0000000142cd0f98  f30f116c243c         movss    dword ptr [rsp + 0x3c], xmm5
0000000142cd0f9e  f3410f5cc3           subss    xmm0, xmm11
0000000142cd0fa3  f30f11542438         movss    dword ptr [rsp + 0x38], xmm2
0000000142cd0fa9  410f2fc4             comiss   xmm0, xmm12
0000000142cd0fad  7227                 jb       0x142cd0fd6
0000000142cd0faf  410f28c6             movaps   xmm0, xmm14
0000000142cd0fb3  410f28ce             movaps   xmm1, xmm14
0000000142cd0fb7  f3410f58c3           addss    xmm0, xmm11
0000000142cd0fbc  f30f58cc             addss    xmm1, xmm4
0000000142cd0fc0  f3450f58f6           addss    xmm14, xmm14
0000000142cd0fc5  440f28d8             movaps   xmm11, xmm0
0000000142cd0fc9  0f29442460           movaps   xmmword ptr [rsp + 0x60], xmm0
0000000142cd0fce  f30f114c2470         movss    dword ptr [rsp + 0x70], xmm1
0000000142cd0fd4  eb1a                 jmp      0x142cd0ff0
0000000142cd0fd6  f3450f5cde           subss    xmm11, xmm14
0000000142cd0fdb  f3410f5ce6           subss    xmm4, xmm14
0000000142cd0fe0  f3440f59f1           mulss    xmm14, xmm1
0000000142cd0fe5  440f295c2460         movaps   xmmword ptr [rsp + 0x60], xmm11
0000000142cd0feb  0f29642470           movaps   xmmword ptr [rsp + 0x70], xmm4
0000000142cd0ff0  f3440f106608         movss    xmm12, dword ptr [rsi + 8]
0000000142cd0ff6  0f28ca               movaps   xmm1, xmm2
0000000142cd0ff9  f30f1025e39a2a00     movss    xmm4, dword ptr [rip + 0x2a9ae3]
0000000142cd1001  0f28ec               movaps   xmm5, xmm4
0000000142cd1004  f3440f11642434       movss    dword ptr [rsp + 0x34], xmm12
0000000142cd100b  f3410f5eec           divss    xmm5, xmm12
0000000142cd1010  f30f59cd             mulss    xmm1, xmm5
0000000142cd1014  f30f2cc9             cvttss2si ecx, xmm1
0000000142cd1018  81f900000080         cmp      ecx, 0x80000000
0000000142cd101e  741e                 je       0x142cd103e
0000000142cd1020  660f6ec1             movd     xmm0, ecx
0000000142cd1024  0f5bc0               cvtdq2ps xmm0, xmm0
0000000142cd1027  0f2ec1               ucomiss  xmm0, xmm1
0000000142cd102a  7412                 je       0x142cd103e
0000000142cd102c  0f14c9               unpcklps xmm1, xmm1
0000000142cd102f  0f50c1               movmskps eax, xmm1
0000000142cd1032  83e001               and      eax, 1
0000000142cd1035  2bc8                 sub      ecx, eax
0000000142cd1037  660f6ec9             movd     xmm1, ecx
0000000142cd103b  0f5bc9               cvtdq2ps xmm1, xmm1
0000000142cd103e  410f28d3             movaps   xmm2, xmm11
0000000142cd1042  f30f59d5             mulss    xmm2, xmm5
0000000142cd1046  f3440f2cc1           cvttss2si r8d, xmm1
0000000142cd104b  f30f2cca             cvttss2si ecx, xmm2
0000000142cd104f  4489442450           mov      dword ptr [rsp + 0x50], r8d
0000000142cd1054  81f900000080         cmp      ecx, 0x80000000
0000000142cd105a  741e                 je       0x142cd107a
0000000142cd105c  660f6ec1             movd     xmm0, ecx
0000000142cd1060  0f5bc0               cvtdq2ps xmm0, xmm0
0000000142cd1063  0f2ec2               ucomiss  xmm0, xmm2
0000000142cd1066  7412                 je       0x142cd107a
0000000142cd1068  0f14d2               unpcklps xmm2, xmm2
0000000142cd106b  0f50c2               movmskps eax, xmm2
0000000142cd106e  83e001               and      eax, 1
0000000142cd1071  2bc8                 sub      ecx, eax
0000000142cd1073  660f6ed1             movd     xmm2, ecx
0000000142cd1077  0f5bd2               cvtdq2ps xmm2, xmm2
0000000142cd107a  f30f104c243c         movss    xmm1, dword ptr [rsp + 0x3c]
0000000142cd1080  f30f59cd             mulss    xmm1, xmm5
0000000142cd1084  f30f2cd2             cvttss2si edx, xmm2
0000000142cd1088  f30f2cc9             cvttss2si ecx, xmm1
0000000142cd108c  8954244c             mov      dword ptr [rsp + 0x4c], edx
0000000142cd1090  81f900000080         cmp      ecx, 0x80000000
0000000142cd1096  741e                 je       0x142cd10b6
0000000142cd1098  660f6ec1             movd     xmm0, ecx
0000000142cd109c  0f5bc0               cvtdq2ps xmm0, xmm0
0000000142cd109f  0f2ec1               ucomiss  xmm0, xmm1
0000000142cd10a2  7412                 je       0x142cd10b6
0000000142cd10a4  0f14c9               unpcklps xmm1, xmm1
0000000142cd10a7  0f50c1               movmskps eax, xmm1
0000000142cd10aa  83e001               and      eax, 1
0000000142cd10ad  2bc8                 sub      ecx, eax
0000000142cd10af  660f6ec9             movd     xmm1, ecx
0000000142cd10b3  0f5bc9               cvtdq2ps xmm1, xmm1
0000000142cd10b6  f30f10542470         movss    xmm2, dword ptr [rsp + 0x70]
0000000142cd10bc  f30f59d5             mulss    xmm2, xmm5
0000000142cd10c0  f30f2cd9             cvttss2si ebx, xmm1
0000000142cd10c4  f30f2cca             cvttss2si ecx, xmm2
0000000142cd10c8  895c2458             mov      dword ptr [rsp + 0x58], ebx
0000000142cd10cc  81f900000080         cmp      ecx, 0x80000000
0000000142cd10d2  741e                 je       0x142cd10f2
0000000142cd10d4  660f6ec1             movd     xmm0, ecx
0000000142cd10d8  0f5bc0               cvtdq2ps xmm0, xmm0
0000000142cd10db  0f2ec2               ucomiss  xmm0, xmm2
0000000142cd10de  7412                 je       0x142cd10f2
0000000142cd10e0  0f14d2               unpcklps xmm2, xmm2
0000000142cd10e3  0f50c2               movmskps eax, xmm2
0000000142cd10e6  83e001               and      eax, 1
0000000142cd10e9  2bc8                 sub      ecx, eax
0000000142cd10eb  660f6ed1             movd     xmm2, ecx
0000000142cd10ef  0f5bd2               cvtdq2ps xmm2, xmm2
0000000142cd10f2  f3440f101ddd332b00   movss    xmm11, dword ptr [rip + 0x2b33dd]
0000000142cd10fb  41ba01000000         mov      r10d, 1
0000000142cd1101  4489542448           mov      dword ptr [rsp + 0x48], r10d
0000000142cd1106  b9ffffffff           mov      ecx, 0xffffffff
0000000142cd110b  f3440f2cda           cvttss2si r11d, xmm2
0000000142cd1110  f30f10542438         movss    xmm2, dword ptr [rsp + 0x38]
0000000142cd1116  44895c2454           mov      dword ptr [rsp + 0x54], r11d
0000000142cd111b  443bc3               cmp      r8d, ebx
0000000142cd111e  7d42                 jge      0x142cd1162
0000000142cd1120  f30f1044243c         movss    xmm0, dword ptr [rsp + 0x3c]
0000000142cd1126  418d4001             lea      eax, [r8 + 1]
0000000142cd112a  f30f5cc2             subss    xmm0, xmm2
0000000142cd112e  66440f6ee0           movd     xmm12, eax
0000000142cd1133  450f5be4             cvtdq2ps xmm12, xmm12
0000000142cd1137  4489542444           mov      dword ptr [rsp + 0x44], r10d
0000000142cd113c  410f54c2             andps    xmm0, xmm10
0000000142cd1140  0f28cc               movaps   xmm1, xmm4
0000000142cd1143  f30f5ec8             divss    xmm1, xmm0
0000000142cd1147  f30f10442434         movss    xmm0, dword ptr [rsp + 0x34]
0000000142cd114d  f3440f59e0           mulss    xmm12, xmm0
0000000142cd1152  f30f59c1             mulss    xmm0, xmm1
0000000142cd1156  f3440f5ce2           subss    xmm12, xmm2
0000000142cd115b  f3440f59e1           mulss    xmm12, xmm1
0000000142cd1160  eb4e                 jmp      0x142cd11b0
0000000142cd1162  7e40                 jle      0x142cd11a4
0000000142cd1164  f30f1044243c         movss    xmm0, dword ptr [rsp + 0x3c]
0000000142cd116a  0f28cc               movaps   xmm1, xmm4
0000000142cd116d  f30f5cc2             subss    xmm0, xmm2
0000000142cd1171  894c2444             mov      dword ptr [rsp + 0x44], ecx
0000000142cd1175  410f54c2             andps    xmm0, xmm10
0000000142cd1179  f30f5ec8             divss    xmm1, xmm0
0000000142cd117d  66410f6ec0           movd     xmm0, r8d
0000000142cd1182  0f5bc0               cvtdq2ps xmm0, xmm0
0000000142cd1185  f3410f59c4           mulss    xmm0, xmm12
0000000142cd118a  440f28e2             movaps   xmm12, xmm2
0000000142cd118e  f3440f5ce0           subss    xmm12, xmm0
0000000142cd1193  f30f10442434         movss    xmm0, dword ptr [rsp + 0x34]
0000000142cd1199  f30f59c1             mulss    xmm0, xmm1
0000000142cd119d  f3440f59e1           mulss    xmm12, xmm1
0000000142cd11a2  eb0c                 jmp      0x142cd11b0
0000000142cd11a4  44896c2444           mov      dword ptr [rsp + 0x44], r13d
0000000142cd11a9  450f28e3             movaps   xmm12, xmm11
0000000142cd11ad  0f57c0               xorps    xmm0, xmm0
0000000142cd11b0  0f284c2460           movaps   xmm1, xmmword ptr [rsp + 0x60]
0000000142cd11b5  f30f11442440         movss    dword ptr [rsp + 0x40], xmm0
0000000142cd11bb  0f28442470           movaps   xmm0, xmmword ptr [rsp + 0x70]
0000000142cd11c0  f30f5cc1             subss    xmm0, xmm1
0000000142cd11c4  0f29442470           movaps   xmmword ptr [rsp + 0x70], xmm0
0000000142cd11c9  413bd3               cmp      edx, r11d
0000000142cd11cc  7d31                 jge      0x142cd11ff
0000000142cd11ce  410f54c2             andps    xmm0, xmm10
0000000142cd11d2  8d4201               lea      eax, [rdx + 1]
0000000142cd11d5  f3440f10542434       movss    xmm10, dword ptr [rsp + 0x34]
0000000142cd11dc  f30f5ee0             divss    xmm4, xmm0
0000000142cd11e0  66440f6ed8           movd     xmm11, eax
0000000142cd11e5  450f5bdb             cvtdq2ps xmm11, xmm11
0000000142cd11e9  f3450f59da           mulss    xmm11, xmm10
0000000142cd11ee  f3440f59d4           mulss    xmm10, xmm4
0000000142cd11f3  f3440f5cd9           subss    xmm11, xmm1
0000000142cd11f8  f3440f59dc           mulss    xmm11, xmm4
0000000142cd11fd  eb42                 jmp      0x142cd1241
0000000142cd11ff  7e37                 jle      0x142cd1238
0000000142cd1201  f3440f105c2460       movss    xmm11, dword ptr [rsp + 0x60]
0000000142cd1208  410f54c2             andps    xmm0, xmm10
0000000142cd120c  f3440f10542434       movss    xmm10, dword ptr [rsp + 0x34]
0000000142cd1213  f30f5ee0             divss    xmm4, xmm0
0000000142cd1217  894c2448             mov      dword ptr [rsp + 0x48], ecx
0000000142cd121b  660f6eca             movd     xmm1, edx
0000000142cd121f  0f5bc9               cvtdq2ps xmm1, xmm1
0000000142cd1222  f3410f59ca           mulss    xmm1, xmm10
0000000142cd1227  f3440f59d4           mulss    xmm10, xmm4
0000000142cd122c  f3440f5cd9           subss    xmm11, xmm1
0000000142cd1231  f3440f59dc           mulss    xmm11, xmm4
0000000142cd1236  eb09                 jmp      0x142cd1241
0000000142cd1238  44896c2448           mov      dword ptr [rsp + 0x48], r13d
0000000142cd123d  450f57d2             xorps    xmm10, xmm10
0000000142cd1241  0f280d08bb2b00       movaps   xmm1, xmmword ptr [rip + 0x2bbb08]
0000000142cd1248  b8ffff0000           mov      eax, 0xffff
0000000142cd124d  0f2805cc9a3900       movaps   xmm0, xmmword ptr [rip + 0x399acc]
0000000142cd1254  0f294d70             movaps   xmmword ptr [rbp + 0x70], xmm1
0000000142cd1258  0f28ca               movaps   xmm1, xmm2
0000000142cd125b  668985a0000000       mov      word ptr [rbp + 0xa0], ax
0000000142cd1262  f3410f5cc8           subss    xmm1, xmm8
0000000142cd1267  0fb64772             movzx    eax, byte ptr [rdi + 0x72]
0000000142cd126b  8885a2000000         mov      byte ptr [rbp + 0xa2], al
0000000142cd1271  32c0                 xor      al, al
0000000142cd1273  0f294550             movaps   xmmword ptr [rbp + 0x50], xmm0
0000000142cd1277  0f104760             movups   xmm0, xmmword ptr [rdi + 0x60]
0000000142cd127b  f30f59cd             mulss    xmm1, xmm5
0000000142cd127f  4c894d60             mov      qword ptr [rbp + 0x60], r9
0000000142cd1283  0f297d30             movaps   xmmword ptr [rbp + 0x30], xmm7
0000000142cd1287  440f294d40           movaps   xmmword ptr [rbp + 0x40], xmm9
0000000142cd128c  f30f2cc9             cvttss2si ecx, xmm1
0000000142cd1290  44897568             mov      dword ptr [rbp + 0x68], r14d
0000000142cd1294  88442430             mov      byte ptr [rsp + 0x30], al
0000000142cd1298  440f29bd80000000     movaps   xmmword ptr [rbp + 0x80], xmm15
0000000142cd12a0  0f298590000000       movaps   xmmword ptr [rbp + 0x90], xmm0
0000000142cd12a7  81f900000080         cmp      ecx, 0x80000000
0000000142cd12ad  741e                 je       0x142cd12cd
0000000142cd12af  660f6ec1             movd     xmm0, ecx
0000000142cd12b3  0f5bc0               cvtdq2ps xmm0, xmm0
0000000142cd12b6  0f2ec1               ucomiss  xmm0, xmm1
0000000142cd12b9  7412                 je       0x142cd12cd
0000000142cd12bb  0f14c9               unpcklps xmm1, xmm1
0000000142cd12be  0f50c1               movmskps eax, xmm1
0000000142cd12c1  4123c2               and      eax, r10d
0000000142cd12c4  2bc8                 sub      ecx, eax
0000000142cd12c6  660f6ec9             movd     xmm1, ecx
0000000142cd12ca  0f5bc9               cvtdq2ps xmm1, xmm1
0000000142cd12cd  0f28642460           movaps   xmm4, xmmword ptr [rsp + 0x60]
0000000142cd12d2  f30f2cc9             cvttss2si ecx, xmm1
0000000142cd12d6  0f28cc               movaps   xmm1, xmm4
0000000142cd12d9  f3410f5cce           subss    xmm1, xmm14
0000000142cd12de  f30f59cd             mulss    xmm1, xmm5
0000000142cd12e2  f3440f2cc9           cvttss2si r9d, xmm1
0000000142cd12e7  4181f900000080       cmp      r9d, 0x80000000
0000000142cd12ee  7421                 je       0x142cd1311
0000000142cd12f0  66410f6ec1           movd     xmm0, r9d
0000000142cd12f5  0f5bc0               cvtdq2ps xmm0, xmm0
0000000142cd12f8  0f2ec1               ucomiss  xmm0, xmm1
0000000142cd12fb  7414                 je       0x142cd1311
0000000142cd12fd  0f14c9               unpcklps xmm1, xmm1
0000000142cd1300  0f50c1               movmskps eax, xmm1
0000000142cd1303  4123c2               and      eax, r10d
0000000142cd1306  442bc8               sub      r9d, eax
0000000142cd1309  66410f6ec9           movd     xmm1, r9d
0000000142cd130e  0f5bc9               cvtdq2ps xmm1, xmm1
0000000142cd1311  f3440f107c2440       movss    xmm15, dword ptr [rsp + 0x40]
0000000142cd1318  4533f6               xor      r14d, r14d
0000000142cd131b  450f57c9             xorps    xmm9, xmm9
0000000142cd131f  f3440f2ce1           cvttss2si r12d, xmm1
0000000142cd1324  0f1f4000             nop      dword ptr [rax]
0000000142cd1328  0f1f840000000000     nop      dword ptr [rax + rax]
0000000142cd1330  443bc1               cmp      r8d, ecx
0000000142cd1333  448bc9               mov      r9d, ecx
0000000142cd1336  8bc2                 mov      eax, edx
0000000142cd1338  418bf8               mov      edi, r8d
0000000142cd133b  450f4fc8             cmovg    r9d, r8d
0000000142cd133f  443be2               cmp      r12d, edx
0000000142cd1342  44894c2434           mov      dword ptr [rsp + 0x34], r9d
0000000142cd1347  410f4cc4             cmovl    eax, r12d
0000000142cd134b  440f4ce2             cmovl    r12d, edx
0000000142cd134f  413bc8               cmp      ecx, r8d
0000000142cd1352  89442440             mov      dword ptr [rsp + 0x40], eax
0000000142cd1356  0f4cf9               cmovl    edi, ecx
0000000142cd1359  413bf9               cmp      edi, r9d
0000000142cd135c  0f8fe7010000         jg       0x142cd1549
0000000142cd1362  8bd8                 mov      ebx, eax
0000000142cd1364  413bc4               cmp      eax, r12d
0000000142cd1367  0f8fac010000         jg       0x142cd1519
0000000142cd136d  0f1f00               nop      dword ptr [rax]
0000000142cd1370  85ff                 test     edi, edi
0000000142cd1372  0f8885010000         js       0x142cd14fd
0000000142cd1378  8b06                 mov      eax, dword ptr [rsi]
0000000142cd137a  ffc8                 dec      eax
0000000142cd137c  3bf8                 cmp      edi, eax
0000000142cd137e  0f8d79010000         jge      0x142cd14fd
0000000142cd1384  85db                 test     ebx, ebx
0000000142cd1386  0f8871010000         js       0x142cd14fd
0000000142cd138c  8b4604               mov      eax, dword ptr [rsi + 4]
0000000142cd138f  ffc8                 dec      eax
0000000142cd1391  3bd8                 cmp      ebx, eax
0000000142cd1393  0f8d64010000         jge      0x142cd14fd
0000000142cd1399  b9ffffffff           mov      ecx, 0xffffffff
0000000142cd139e  895c2428             mov      dword ptr [rsp + 0x28], ebx
0000000142cd13a2  33c0                 xor      eax, eax
0000000142cd13a4  894dc0               mov      dword ptr [rbp - 0x40], ecx
0000000142cd13a7  66894dc8             mov      word ptr [rbp - 0x38], cx
0000000142cd13ab  4c8d4de0             lea      r9, [rbp - 0x20]
0000000142cd13af  488bce               mov      rcx, rsi
0000000142cd13b2  0f297550             movaps   xmmword ptr [rbp + 0x50], xmm6
0000000142cd13b6  4c8d4530             lea      r8, [rbp + 0x30]
0000000142cd13ba  0f295d90             movaps   xmmword ptr [rbp - 0x70], xmm3
0000000142cd13be  488d5590             lea      rdx, [rbp - 0x70]
0000000142cd13c2  0f295da0             movaps   xmmword ptr [rbp - 0x60], xmm3
0000000142cd13c6  41ffc6               inc      r14d
0000000142cd13c9  0f295db0             movaps   xmmword ptr [rbp - 0x50], xmm3
0000000142cd13cd  8945c4               mov      dword ptr [rbp - 0x3c], eax
0000000142cd13d0  488945cc             mov      qword ptr [rbp - 0x34], rax
0000000142cd13d4  897c2420             mov      dword ptr [rsp + 0x20], edi
0000000142cd13d8  e863f1ffff           call     0x142cd0540
0000000142cd13dd  84c0                 test     al, al
0000000142cd13df  0f8411010000         je       0x142cd14f6
0000000142cd13e5  0f286590             movaps   xmm4, xmmword ptr [rbp - 0x70]
0000000142cd13e9  41b201               mov      r10b, 1
0000000142cd13ec  4c8b4d80             mov      r9, qword ptr [rbp - 0x80]
0000000142cd13f0  0f28cc               movaps   xmm1, xmm4
0000000142cd13f3  0f2875b0             movaps   xmm6, xmmword ptr [rbp - 0x50]
0000000142cd13f7  0f28c4               movaps   xmm0, xmm4
0000000142cd13fa  8b45c0               mov      eax, dword ptr [rbp - 0x40]
0000000142cd13fd  44036dd0             add      r13d, dword ptr [rbp - 0x30]
0000000142cd1401  410f105110           movups   xmm2, xmmword ptr [r9 + 0x10]
0000000142cd1406  0fc6ccc9             shufps   xmm1, xmm4, 0xc9
0000000142cd140a  0f28da               movaps   xmm3, xmm2
0000000142cd140d  0f59ca               mulps    xmm1, xmm2
0000000142cd1410  4488542430           mov      byte ptr [rsp + 0x30], r10b
0000000142cd1415  0fc6dac9             shufps   xmm3, xmm2, 0xc9
0000000142cd1419  0f59c3               mulps    xmm0, xmm3
0000000142cd141c  0f5cc8               subps    xmm1, xmm0
0000000142cd141f  0f28c2               movaps   xmm0, xmm2
0000000142cd1422  0fc6c2ff             shufps   xmm0, xmm2, 0xff
0000000142cd1426  0f59c4               mulps    xmm0, xmm4
0000000142cd1429  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cd142d  0f58c1               addps    xmm0, xmm1
0000000142cd1430  0f28c8               movaps   xmm1, xmm0
0000000142cd1433  0fc6c8c9             shufps   xmm1, xmm0, 0xc9
0000000142cd1437  0f59ca               mulps    xmm1, xmm2
0000000142cd143a  0f59c3               mulps    xmm0, xmm3
0000000142cd143d  0f5cc8               subps    xmm1, xmm0
0000000142cd1440  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cd1444  0f58c9               addps    xmm1, xmm1
0000000142cd1447  0f58cc               addps    xmm1, xmm4
0000000142cd144a  0f2865a0             movaps   xmm4, xmmword ptr [rbp - 0x60]
0000000142cd144e  0f28c4               movaps   xmm0, xmm4
0000000142cd1451  410f5809             addps    xmm1, xmmword ptr [r9]
0000000142cd1455  410f110f             movups   xmmword ptr [r15], xmm1
0000000142cd1459  0f28cc               movaps   xmm1, xmm4
0000000142cd145c  410f105110           movups   xmm2, xmmword ptr [r9 + 0x10]
0000000142cd1461  0fc6ccc9             shufps   xmm1, xmm4, 0xc9
0000000142cd1465  0f28da               movaps   xmm3, xmm2
0000000142cd1468  0f59ca               mulps    xmm1, xmm2
0000000142cd146b  41894730             mov      dword ptr [r15 + 0x30], eax
0000000142cd146f  0fb745c4             movzx    eax, word ptr [rbp - 0x3c]
0000000142cd1473  0fc6dac9             shufps   xmm3, xmm2, 0xc9
0000000142cd1477  0f59c3               mulps    xmm0, xmm3
0000000142cd147a  6641894734           mov      word ptr [r15 + 0x34], ax
0000000142cd147f  0fb745c6             movzx    eax, word ptr [rbp - 0x3a]
0000000142cd1483  6641894736           mov      word ptr [r15 + 0x36], ax
0000000142cd1488  6641c74738ffff       mov      word ptr [r15 + 0x38], 0xffff
0000000142cd148f  0f5cc8               subps    xmm1, xmm0
0000000142cd1492  45896f40             mov      dword ptr [r15 + 0x40], r13d
0000000142cd1496  0f28c2               movaps   xmm0, xmm2
0000000142cd1499  4589773c             mov      dword ptr [r15 + 0x3c], r14d
0000000142cd149d  0fc6c2ff             shufps   xmm0, xmm2, 0xff
0000000142cd14a1  0f59c4               mulps    xmm0, xmm4
0000000142cd14a4  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cd14a8  410f117720           movups   xmmword ptr [r15 + 0x20], xmm6
0000000142cd14ad  0f58c1               addps    xmm0, xmm1
0000000142cd14b0  0f28c8               movaps   xmm1, xmm0
0000000142cd14b3  0fc6c8c9             shufps   xmm1, xmm0, 0xc9
0000000142cd14b7  0f59ca               mulps    xmm1, xmm2
0000000142cd14ba  0f28d6               movaps   xmm2, xmm6
0000000142cd14bd  0f59c3               mulps    xmm0, xmm3
0000000142cd14c0  410f59d5             mulps    xmm2, xmm13
0000000142cd14c4  0f5cc8               subps    xmm1, xmm0
0000000142cd14c7  0f28c7               movaps   xmm0, xmm7
0000000142cd14ca  0f58d7               addps    xmm2, xmm7
0000000142cd14cd  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cd14d1  0f58c9               addps    xmm1, xmm1
0000000142cd14d4  0f5dc2               minps    xmm0, xmm2
0000000142cd14d7  0f58cc               addps    xmm1, xmm4
0000000142cd14da  0f2945e0             movaps   xmmword ptr [rbp - 0x20], xmm0
0000000142cd14de  410f114f10           movups   xmmword ptr [r15 + 0x10], xmm1
0000000142cd14e3  0f28cf               movaps   xmm1, xmm7
0000000142cd14e6  0f281d13352b00       movaps   xmm3, xmmword ptr [rip + 0x2b3513]
0000000142cd14ed  0f5fca               maxps    xmm1, xmm2
0000000142cd14f0  0f294df0             movaps   xmmword ptr [rbp - 0x10], xmm1
0000000142cd14f4  eb0d                 jmp      0x142cd1503
0000000142cd14f6  0f281d03352b00       movaps   xmm3, xmmword ptr [rip + 0x2b3503]
0000000142cd14fd  440fb6542430         movzx    r10d, byte ptr [rsp + 0x30]
0000000142cd1503  ffc3                 inc      ebx
0000000142cd1505  413bdc               cmp      ebx, r12d
0000000142cd1508  0f8e62feffff         jle      0x142cd1370
0000000142cd150e  8b442440             mov      eax, dword ptr [rsp + 0x40]
0000000142cd1512  448b4c2434           mov      r9d, dword ptr [rsp + 0x34]
0000000142cd1517  eb06                 jmp      0x142cd151f
0000000142cd1519  440fb6542430         movzx    r10d, byte ptr [rsp + 0x30]
0000000142cd151f  ffc7                 inc      edi
0000000142cd1521  413bf9               cmp      edi, r9d
0000000142cd1524  0f8e38feffff         jle      0x142cd1362
0000000142cd152a  f30f10542438         movss    xmm2, dword ptr [rsp + 0x38]
0000000142cd1530  0f28642460           movaps   xmm4, xmmword ptr [rsp + 0x60]
0000000142cd1535  8b54244c             mov      edx, dword ptr [rsp + 0x4c]
0000000142cd1539  448b442450           mov      r8d, dword ptr [rsp + 0x50]
0000000142cd153e  448b5c2454           mov      r11d, dword ptr [rsp + 0x54]
0000000142cd1543  8b5c2458             mov      ebx, dword ptr [rsp + 0x58]
0000000142cd1547  eb06                 jmp      0x142cd154f
0000000142cd1549  440fb6542430         movzx    r10d, byte ptr [rsp + 0x30]
0000000142cd154f  0f28c6               movaps   xmm0, xmm6
0000000142cd1552  f30f5805ba3b2b00     addss    xmm0, dword ptr [rip + 0x2b3bba]
0000000142cd155a  440f2fe0             comiss   xmm12, xmm0
0000000142cd155e  760a                 jbe      0x142cd156a
0000000142cd1560  440f2fd8             comiss   xmm11, xmm0
0000000142cd1564  0f87f1000000         ja       0x142cd165b
0000000142cd156a  450f2fe3             comiss   xmm12, xmm11
0000000142cd156e  7775                 ja       0x142cd15e5
0000000142cd1570  443bc3               cmp      r8d, ebx
0000000142cd1573  0f84e2000000         je       0x142cd165b
0000000142cd1579  4403442444           add      r8d, dword ptr [rsp + 0x44]
0000000142cd157e  450f2ef1             ucomiss  xmm14, xmm9
0000000142cd1582  418bc8               mov      ecx, r8d
0000000142cd1585  4489442450           mov      dword ptr [rsp + 0x50], r8d
0000000142cd158a  f30f104c2470         movss    xmm1, dword ptr [rsp + 0x70]
0000000142cd1590  f3410f59cc           mulss    xmm1, xmm12
0000000142cd1595  f3450f58e7           addss    xmm12, xmm15
0000000142cd159a  f30f58cc             addss    xmm1, xmm4
0000000142cd159e  7508                 jne      0x142cd15a8
0000000142cd15a0  448be2               mov      r12d, edx
0000000142cd15a3  e988fdffff           jmp      0x142cd1330
0000000142cd15a8  f3410f5cce           subss    xmm1, xmm14
0000000142cd15ad  f30f5e4e08           divss    xmm1, dword ptr [rsi + 8]
0000000142cd15b2  f30f2cd1             cvttss2si edx, xmm1
0000000142cd15b6  81fa00000080         cmp      edx, 0x80000000
0000000142cd15bc  741e                 je       0x142cd15dc
0000000142cd15be  660f6ec2             movd     xmm0, edx
0000000142cd15c2  0f5bc0               cvtdq2ps xmm0, xmm0
0000000142cd15c5  0f2ec1               ucomiss  xmm0, xmm1
0000000142cd15c8  7412                 je       0x142cd15dc
0000000142cd15ca  0f14c9               unpcklps xmm1, xmm1
0000000142cd15cd  0f50c1               movmskps eax, xmm1
0000000142cd15d0  83e001               and      eax, 1
0000000142cd15d3  2bd0                 sub      edx, eax
0000000142cd15d5  660f6eca             movd     xmm1, edx
0000000142cd15d9  0f5bc9               cvtdq2ps xmm1, xmm1
0000000142cd15dc  8b54244c             mov      edx, dword ptr [rsp + 0x4c]
0000000142cd15e0  e93afdffff           jmp      0x142cd131f
0000000142cd15e5  413bd3               cmp      edx, r11d
0000000142cd15e8  7471                 je       0x142cd165b
0000000142cd15ea  03542448             add      edx, dword ptr [rsp + 0x48]
0000000142cd15ee  450f2ec1             ucomiss  xmm8, xmm9
0000000142cd15f2  8954244c             mov      dword ptr [rsp + 0x4c], edx
0000000142cd15f6  f30f104c243c         movss    xmm1, dword ptr [rsp + 0x3c]
0000000142cd15fc  f30f5cca             subss    xmm1, xmm2
0000000142cd1600  f3410f59cb           mulss    xmm1, xmm11
0000000142cd1605  f3450f58da           addss    xmm11, xmm10
0000000142cd160a  f30f58ca             addss    xmm1, xmm2
0000000142cd160e  750b                 jne      0x142cd161b
0000000142cd1610  418bc8               mov      ecx, r8d
0000000142cd1613  448be2               mov      r12d, edx
0000000142cd1616  e915fdffff           jmp      0x142cd1330
0000000142cd161b  f3410f5cc8           subss    xmm1, xmm8
0000000142cd1620  f30f5e4e08           divss    xmm1, dword ptr [rsi + 8]
0000000142cd1625  f30f2cc9             cvttss2si ecx, xmm1
0000000142cd1629  81f900000080         cmp      ecx, 0x80000000
0000000142cd162f  741e                 je       0x142cd164f
0000000142cd1631  660f6ec1             movd     xmm0, ecx
0000000142cd1635  0f5bc0               cvtdq2ps xmm0, xmm0
0000000142cd1638  0f2ec1               ucomiss  xmm0, xmm1
0000000142cd163b  7412                 je       0x142cd164f
0000000142cd163d  0f14c9               unpcklps xmm1, xmm1
0000000142cd1640  0f50c1               movmskps eax, xmm1
0000000142cd1643  83e001               and      eax, 1
0000000142cd1646  2bc8                 sub      ecx, eax
0000000142cd1648  660f6ec9             movd     xmm1, ecx
0000000142cd164c  0f5bc9               cvtdq2ps xmm1, xmm1
0000000142cd164f  f30f2cc9             cvttss2si ecx, xmm1
0000000142cd1653  448be2               mov      r12d, edx
0000000142cd1656  e9d5fcffff           jmp      0x142cd1330
0000000142cd165b  488b8db0040000       mov      rcx, qword ptr [rbp + 0x4b0]
0000000142cd1662  488d85b0000000       lea      rax, [rbp + 0xb0]
0000000142cd1669  483bc8               cmp      rcx, rax
0000000142cd166c  740c                 je       0x142cd167a
0000000142cd166e  e88dc8fdff           call     0x142cadf00
0000000142cd1673  0fb6442430           movzx    eax, byte ptr [rsp + 0x30]
0000000142cd1678  eb04                 jmp      0x142cd167e
0000000142cd167a  410fb6c2             movzx    eax, r10b
0000000142cd167e  488b8dc0040000       mov      rcx, qword ptr [rbp + 0x4c0]
0000000142cd1685  4833cc               xor      rcx, rsp
0000000142cd1688  e8b3269fff           call     0x1426c3d40
0000000142cd168d  4c8d9c2478060000     lea      r11, [rsp + 0x678]
0000000142cd1695  410f2873e8           movaps   xmm6, xmmword ptr [r11 - 0x18]
0000000142cd169a  410f287bd8           movaps   xmm7, xmmword ptr [r11 - 0x28]
0000000142cd169f  450f2843c8           movaps   xmm8, xmmword ptr [r11 - 0x38]
0000000142cd16a4  450f284bb8           movaps   xmm9, xmmword ptr [r11 - 0x48]
0000000142cd16a9  450f2853a8           movaps   xmm10, xmmword ptr [r11 - 0x58]
0000000142cd16ae  450f285b98           movaps   xmm11, xmmword ptr [r11 - 0x68]
0000000142cd16b3  450f286388           movaps   xmm12, xmmword ptr [r11 - 0x78]
0000000142cd16b8  450f28ab78ffffff     movaps   xmm13, xmmword ptr [r11 - 0x88]
0000000142cd16c0  450f28b368ffffff     movaps   xmm14, xmmword ptr [r11 - 0x98]
0000000142cd16c8  450f28bb58ffffff     movaps   xmm15, xmmword ptr [r11 - 0xa8]
0000000142cd16d0  498be3               mov      rsp, r11
0000000142cd16d3  415f                 pop      r15
0000000142cd16d5  415e                 pop      r14
0000000142cd16d7  415d                 pop      r13
0000000142cd16d9  415c                 pop      r12
0000000142cd16db  5f                   pop      rdi
0000000142cd16dc  5e                   pop      rsi
0000000142cd16dd  5b                   pop      rbx
0000000142cd16de  5d                   pop      rbp
0000000142cd16df  c3                   ret      
