; 0x142cd3c80..0x142cd4151 linear .pdata disassembly
0000000142cd3c80  4c8bdc               mov      r11, rsp
0000000142cd3c83  55                   push     rbp
0000000142cd3c84  53                   push     rbx
0000000142cd3c85  57                   push     rdi
0000000142cd3c86  4156                 push     r14
0000000142cd3c88  4157                 push     r15
0000000142cd3c8a  498dab48ffffff       lea      rbp, [r11 - 0xb8]
0000000142cd3c91  4881ec90010000       sub      rsp, 0x190
0000000142cd3c98  488b05a122df00       mov      rax, qword ptr [rip + 0xdf22a1]
0000000142cd3c9f  4833c4               xor      rax, rsp
0000000142cd3ca2  48894510             mov      qword ptr [rbp + 0x10], rax
0000000142cd3ca6  410f105850           movups   xmm3, xmmword ptr [r8 + 0x50]
0000000142cd3cab  4d8bf9               mov      r15, r9
0000000142cd3cae  0f28c3               movaps   xmm0, xmm3
0000000142cd3cb1  488bda               mov      rbx, rdx
0000000142cd3cb4  0fc2056492910002     cmpleps  xmm0, xmmword ptr [rip + 0x919264]
0000000142cd3cbc  0f50c0               movmskps eax, xmm0
0000000142cd3cbf  4c8bf1               mov      r14, rcx
0000000142cd3cc2  83f80f               cmp      eax, 0xf
0000000142cd3cc5  0f8580030000         jne      0x142cd404b
0000000142cd3ccb  4183783800           cmp      dword ptr [r8 + 0x38], 0
0000000142cd3cd0  0f8575030000         jne      0x142cd404b
0000000142cd3cd6  410f106110           movups   xmm4, xmmword ptr [r9 + 0x10]
0000000142cd3cdb  33ff                 xor      edi, edi
0000000142cd3cdd  48634134             movsxd   rax, dword ptr [rcx + 0x34]
0000000142cd3ce1  0f28ec               movaps   xmm5, xmm4
0000000142cd3ce4  410f2973c8           movaps   xmmword ptr [r11 - 0x38], xmm6
0000000142cd3ce9  0f28d4               movaps   xmm2, xmm4
0000000142cd3cec  410f107020           movups   xmm6, xmmword ptr [r8 + 0x20]
0000000142cd3cf1  41baffffffff         mov      r10d, 0xffffffff
0000000142cd3cf7  410f297bb8           movaps   xmmword ptr [r11 - 0x48], xmm7
0000000142cd3cfc  8bd7                 mov      edx, edi
0000000142cd3cfe  0f283dfb0c2b00       movaps   xmm7, xmmword ptr [rip + 0x2b0cfb]
0000000142cd3d05  450f2943a8           movaps   xmmword ptr [r11 - 0x58], xmm8
0000000142cd3d0a  450f104010           movups   xmm8, xmmword ptr [r8 + 0x10]
0000000142cd3d0f  450f294b98           movaps   xmmword ptr [r11 - 0x68], xmm9
0000000142cd3d14  450f295388           movaps   xmmword ptr [r11 - 0x78], xmm10
0000000142cd3d19  0fc6ecc9             shufps   xmm5, xmm4, 0xc9
0000000142cd3d1d  450f299b78ffffff     movaps   xmmword ptr [r11 - 0x88], xmm11
0000000142cd3d25  440f28d5             movaps   xmm10, xmm5
0000000142cd3d29  f3440f101de6ca4300   movss    xmm11, dword ptr [rip + 0x43cae6]
0000000142cd3d32  450f29a368ffffff     movaps   xmmword ptr [r11 - 0x98], xmm12
0000000142cd3d3a  450f1020             movups   xmm12, xmmword ptr [r8]
0000000142cd3d3e  0fc6d4ff             shufps   xmm2, xmm4, 0xff
0000000142cd3d42  410f28cc             movaps   xmm1, xmm12
0000000142cd3d46  49897308             mov      qword ptr [r11 + 8], rsi
0000000142cd3d4a  458bda               mov      r11d, r10d
0000000142cd3d4d  410f5c09             subps    xmm1, xmmword ptr [r9]
0000000142cd3d51  440f59d1             mulps    xmm10, xmm1
0000000142cd3d55  0f28c1               movaps   xmm0, xmm1
0000000142cd3d58  0fc6c1c9             shufps   xmm0, xmm1, 0xc9
0000000142cd3d5c  0f59c4               mulps    xmm0, xmm4
0000000142cd3d5f  440f5cd0             subps    xmm10, xmm0
0000000142cd3d63  0f28c2               movaps   xmm0, xmm2
0000000142cd3d66  0f59c1               mulps    xmm0, xmm1
0000000142cd3d69  450fc6d2c9           shufps   xmm10, xmm10, 0xc9
0000000142cd3d6e  440f58d0             addps    xmm10, xmm0
0000000142cd3d72  410f28c2             movaps   xmm0, xmm10
0000000142cd3d76  410fc6c2c9           shufps   xmm0, xmm10, 0xc9
0000000142cd3d7b  0f59c4               mulps    xmm0, xmm4
0000000142cd3d7e  440f59d5             mulps    xmm10, xmm5
0000000142cd3d82  440f5cd0             subps    xmm10, xmm0
0000000142cd3d86  450fc6d2c9           shufps   xmm10, xmm10, 0xc9
0000000142cd3d8b  450f58d2             addps    xmm10, xmm10
0000000142cd3d8f  440f58d1             addps    xmm10, xmm1
0000000142cd3d93  410f28c8             movaps   xmm1, xmm8
0000000142cd3d97  410f5c09             subps    xmm1, xmmword ptr [r9]
0000000142cd3d9b  0f28c1               movaps   xmm0, xmm1
0000000142cd3d9e  440f28c9             movaps   xmm9, xmm1
0000000142cd3da2  440f59cd             mulps    xmm9, xmm5
0000000142cd3da6  0fc6c1c9             shufps   xmm0, xmm1, 0xc9
0000000142cd3daa  0f59c4               mulps    xmm0, xmm4
0000000142cd3dad  440f5cc8             subps    xmm9, xmm0
0000000142cd3db1  0f28c1               movaps   xmm0, xmm1
0000000142cd3db4  0f59c2               mulps    xmm0, xmm2
0000000142cd3db7  450fc6c9c9           shufps   xmm9, xmm9, 0xc9
0000000142cd3dbc  440f58c8             addps    xmm9, xmm0
0000000142cd3dc0  410f28c1             movaps   xmm0, xmm9
0000000142cd3dc4  410fc6c1c9           shufps   xmm0, xmm9, 0xc9
0000000142cd3dc9  440f59cd             mulps    xmm9, xmm5
0000000142cd3dcd  0f28ef               movaps   xmm5, xmm7
0000000142cd3dd0  0f59c4               mulps    xmm0, xmm4
0000000142cd3dd3  440f5cc8             subps    xmm9, xmm0
0000000142cd3dd7  450fc6c9c9           shufps   xmm9, xmm9, 0xc9
0000000142cd3ddc  450f58c9             addps    xmm9, xmm9
0000000142cd3de0  440f58c9             addps    xmm9, xmm1
0000000142cd3de4  450f5cca             subps    xmm9, xmm10
0000000142cd3de8  85c0                 test     eax, eax
0000000142cd3dea  0f8ee6010000         jle      0x142cd3fd6
0000000142cd3df0  4d8b4e18             mov      r9, qword ptr [r14 + 0x18]
0000000142cd3df4  488bf0               mov      rsi, rax
0000000142cd3df7  8bcf                 mov      ecx, edi
0000000142cd3df9  0f1f8000000000       nop      dword ptr [rax]
0000000142cd3e00  410f1019             movups   xmm3, xmmword ptr [r9]
0000000142cd3e04  0f28d3               movaps   xmm2, xmm3
0000000142cd3e07  0f28e3               movaps   xmm4, xmm3
0000000142cd3e0a  410f59d2             mulps    xmm2, xmm10
0000000142cd3e0e  0fc6e3ff             shufps   xmm4, xmm3, 0xff
0000000142cd3e12  410f59d9             mulps    xmm3, xmm9
0000000142cd3e16  0f28ca               movaps   xmm1, xmm2
0000000142cd3e19  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cd3e1d  f30f58d1             addss    xmm2, xmm1
0000000142cd3e21  0f28c1               movaps   xmm0, xmm1
0000000142cd3e24  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cd3e28  0f28cb               movaps   xmm1, xmm3
0000000142cd3e2b  0fc6cb99             shufps   xmm1, xmm3, 0x99
0000000142cd3e2f  f30f58d9             addss    xmm3, xmm1
0000000142cd3e33  f30f58d0             addss    xmm2, xmm0
0000000142cd3e37  0f28c1               movaps   xmm0, xmm1
0000000142cd3e3a  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cd3e3e  f30f58d8             addss    xmm3, xmm0
0000000142cd3e42  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cd3e46  0f5ce2               subps    xmm4, xmm2
0000000142cd3e49  0fc6db00             shufps   xmm3, xmm3, 0
0000000142cd3e4d  0f28d3               movaps   xmm2, xmm3
0000000142cd3e50  0f59d3               mulps    xmm2, xmm3
0000000142cd3e53  0f28ca               movaps   xmm1, xmm2
0000000142cd3e56  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cd3e5a  f30f58d1             addss    xmm2, xmm1
0000000142cd3e5e  0f28c1               movaps   xmm0, xmm1
0000000142cd3e61  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cd3e65  f30f58d0             addss    xmm2, xmm0
0000000142cd3e69  410f2fd3             comiss   xmm2, xmm11
0000000142cd3e6d  7772                 ja       0x142cd3ee1
0000000142cd3e6f  0fc2e701             cmpltps  xmm4, xmm7
0000000142cd3e73  0f50c4               movmskps eax, xmm4
0000000142cd3e76  83f80f               cmp      eax, 0xf
0000000142cd3e79  0f85bb000000         jne      0x142cd3f3a
0000000142cd3e7f  32c0                 xor      al, al
0000000142cd3e81  488bb424c0010000     mov      rsi, qword ptr [rsp + 0x1c0]
0000000142cd3e89  440f28942440010000   movaps   xmm10, xmmword ptr [rsp + 0x140]
0000000142cd3e92  440f288c2450010000   movaps   xmm9, xmmword ptr [rsp + 0x150]
0000000142cd3e9b  440f28842460010000   movaps   xmm8, xmmword ptr [rsp + 0x160]
0000000142cd3ea4  0f28bc2470010000     movaps   xmm7, xmmword ptr [rsp + 0x170]
0000000142cd3eac  0f28b42480010000     movaps   xmm6, xmmword ptr [rsp + 0x180]
0000000142cd3eb4  440f289c2430010000   movaps   xmm11, xmmword ptr [rsp + 0x130]
0000000142cd3ebd  440f28a42420010000   movaps   xmm12, xmmword ptr [rsp + 0x120]
0000000142cd3ec6  488b4d10             mov      rcx, qword ptr [rbp + 0x10]
0000000142cd3eca  4833cc               xor      rcx, rsp
0000000142cd3ecd  e86efe9eff           call     0x1426c3d40
0000000142cd3ed2  4881c490010000       add      rsp, 0x190
0000000142cd3ed9  415f                 pop      r15
0000000142cd3edb  415e                 pop      r14
0000000142cd3edd  5f                   pop      rdi
0000000142cd3ede  5b                   pop      rbx
0000000142cd3edf  5d                   pop      rbp
0000000142cd3ee0  c3                   ret      
0000000142cd3ee1  0f28c3               movaps   xmm0, xmm3
0000000142cd3ee4  0fc2c701             cmpltps  xmm0, xmm7
0000000142cd3ee8  0f50c0               movmskps eax, xmm0
0000000142cd3eeb  83f80f               cmp      eax, 0xf
0000000142cd3eee  7520                 jne      0x142cd3f10
0000000142cd3ef0  0f28cb               movaps   xmm1, xmm3
0000000142cd3ef3  0f28c4               movaps   xmm0, xmm4
0000000142cd3ef6  0f59cd               mulps    xmm1, xmm5
0000000142cd3ef9  0fc2c101             cmpltps  xmm0, xmm1
0000000142cd3efd  0f50c0               movmskps eax, xmm0
0000000142cd3f00  83f80f               cmp      eax, 0xf
0000000142cd3f03  750b                 jne      0x142cd3f10
0000000142cd3f05  0f28ec               movaps   xmm5, xmm4
0000000142cd3f08  448bda               mov      r11d, edx
0000000142cd3f0b  0f5eeb               divps    xmm5, xmm3
0000000142cd3f0e  eb2a                 jmp      0x142cd3f3a
0000000142cd3f10  0f28c7               movaps   xmm0, xmm7
0000000142cd3f13  0fc2c301             cmpltps  xmm0, xmm3
0000000142cd3f17  0f50c0               movmskps eax, xmm0
0000000142cd3f1a  83f80f               cmp      eax, 0xf
0000000142cd3f1d  751b                 jne      0x142cd3f3a
0000000142cd3f1f  0f28cb               movaps   xmm1, xmm3
0000000142cd3f22  0f28c4               movaps   xmm0, xmm4
0000000142cd3f25  0f59ce               mulps    xmm1, xmm6
0000000142cd3f28  0fc2c101             cmpltps  xmm0, xmm1
0000000142cd3f2c  0f50c0               movmskps eax, xmm0
0000000142cd3f2f  83f80f               cmp      eax, 0xf
0000000142cd3f32  7506                 jne      0x142cd3f3a
0000000142cd3f34  0f28f4               movaps   xmm6, xmm4
0000000142cd3f37  0f5ef3               divps    xmm6, xmm3
0000000142cd3f3a  0f28c6               movaps   xmm0, xmm6
0000000142cd3f3d  0fc2c501             cmpltps  xmm0, xmm5
0000000142cd3f41  0f50c0               movmskps eax, xmm0
0000000142cd3f44  83f80f               cmp      eax, 0xf
0000000142cd3f47  0f8432ffffff         je       0x142cd3e7f
0000000142cd3f4d  ffc2                 inc      edx
0000000142cd3f4f  48ffc1               inc      rcx
0000000142cd3f52  4983c110             add      r9, 0x10
0000000142cd3f56  483bce               cmp      rcx, rsi
0000000142cd3f59  0f8ca1feffff         jl       0x142cd3e00
0000000142cd3f5f  4585db               test     r11d, r11d
0000000142cd3f62  7872                 js       0x142cd3fd6
0000000142cd3f64  0f116b20             movups   xmmword ptr [rbx + 0x20], xmm5
0000000142cd3f68  450f5cc4             subps    xmm8, xmm12
0000000142cd3f6c  4963cb               movsxd   rcx, r11d
0000000142cd3f6f  4803c9               add      rcx, rcx
0000000142cd3f72  440f59c5             mulps    xmm8, xmm5
0000000142cd3f76  450f58c4             addps    xmm8, xmm12
0000000142cd3f7a  440f1103             movups   xmmword ptr [rbx], xmm8
0000000142cd3f7e  410f105710           movups   xmm2, xmmword ptr [r15 + 0x10]
0000000142cd3f83  498b4618             mov      rax, qword ptr [r14 + 0x18]
0000000142cd3f87  0f28da               movaps   xmm3, xmm2
0000000142cd3f8a  0fc6dac9             shufps   xmm3, xmm2, 0xc9
0000000142cd3f8e  0f28c3               movaps   xmm0, xmm3
0000000142cd3f91  0f1024c8             movups   xmm4, xmmword ptr [rax + rcx*8]
0000000142cd3f95  0f59c4               mulps    xmm0, xmm4
0000000142cd3f98  0f28cc               movaps   xmm1, xmm4
0000000142cd3f9b  0fc6ccc9             shufps   xmm1, xmm4, 0xc9
0000000142cd3f9f  0f59ca               mulps    xmm1, xmm2
0000000142cd3fa2  0f5cc8               subps    xmm1, xmm0
0000000142cd3fa5  0f28c2               movaps   xmm0, xmm2
0000000142cd3fa8  0fc6c2ff             shufps   xmm0, xmm2, 0xff
0000000142cd3fac  0f59c4               mulps    xmm0, xmm4
0000000142cd3faf  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cd3fb3  0f58c1               addps    xmm0, xmm1
0000000142cd3fb6  0f28c8               movaps   xmm1, xmm0
0000000142cd3fb9  0fc6c8c9             shufps   xmm1, xmm0, 0xc9
0000000142cd3fbd  0f59ca               mulps    xmm1, xmm2
0000000142cd3fc0  0f59c3               mulps    xmm0, xmm3
0000000142cd3fc3  0f5cc8               subps    xmm1, xmm0
0000000142cd3fc6  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cd3fca  0f58c9               addps    xmm1, xmm1
0000000142cd3fcd  0f58cc               addps    xmm1, xmm4
0000000142cd3fd0  0f114b10             movups   xmmword ptr [rbx + 0x10], xmm1
0000000142cd3fd4  eb5e                 jmp      0x142cd4034
0000000142cd3fd6  41387872             cmp      byte ptr [r8 + 0x72], dil
0000000142cd3fda  0f849ffeffff         je       0x142cd3e7f
0000000142cd3fe0  410f28dc             movaps   xmm3, xmm12
0000000142cd3fe4  410f5cd8             subps    xmm3, xmm8
0000000142cd3fe8  0f28d3               movaps   xmm2, xmm3
0000000142cd3feb  0f59d3               mulps    xmm2, xmm3
0000000142cd3fee  0f28ca               movaps   xmm1, xmm2
0000000142cd3ff1  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cd3ff5  f30f58d1             addss    xmm2, xmm1
0000000142cd3ff9  0f28c1               movaps   xmm0, xmm1
0000000142cd3ffc  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cd4000  f30f58d0             addss    xmm2, xmm0
0000000142cd4004  410f2fd3             comiss   xmm2, xmm11
0000000142cd4008  7617                 jbe      0x142cd4021
0000000142cd400a  f30f100dd26a2a00     movss    xmm1, dword ptr [rip + 0x2a6ad2]
0000000142cd4012  f30f51d2             sqrtss   xmm2, xmm2
0000000142cd4016  f30f5eca             divss    xmm1, xmm2
0000000142cd401a  0fc6c900             shufps   xmm1, xmm1, 0
0000000142cd401e  0f59d9               mulps    xmm3, xmm1
0000000142cd4021  440f1123             movups   xmmword ptr [rbx], xmm12
0000000142cd4025  0f115b10             movups   xmmword ptr [rbx + 0x10], xmm3
0000000142cd4029  0f2805d0092b00       movaps   xmm0, xmmword ptr [rip + 0x2b09d0]
0000000142cd4030  0f114320             movups   xmmword ptr [rbx + 0x20], xmm0
0000000142cd4034  897b34               mov      dword ptr [rbx + 0x34], edi
0000000142cd4037  b001                 mov      al, 1
0000000142cd4039  44895330             mov      dword ptr [rbx + 0x30], r10d
0000000142cd403d  6644895338           mov      word ptr [rbx + 0x38], r10w
0000000142cd4042  48897b3c             mov      qword ptr [rbx + 0x3c], rdi
0000000142cd4046  e936feffff           jmp      0x142cd3e81
0000000142cd404b  660f6f156da04400     movdqa   xmm2, xmmword ptr [rip + 0x44a06d]
0000000142cd4053  488b4110             mov      rax, qword ptr [rcx + 0x10]
0000000142cd4057  410f1001             movups   xmm0, xmmword ptr [r9]
0000000142cd405b  410f104910           movups   xmm1, xmmword ptr [r9 + 0x10]
0000000142cd4060  418b5038             mov      edx, dword ptr [r8 + 0x38]
0000000142cd4064  0f29542470           movaps   xmmword ptr [rsp + 0x70], xmm2
0000000142cd4069  4889442460           mov      qword ptr [rsp + 0x60], rax
0000000142cd406e  8b4130               mov      eax, dword ptr [rcx + 0x30]
0000000142cd4071  c6450100             mov      byte ptr [rbp + 1], 0
0000000142cd4075  89442468             mov      dword ptr [rsp + 0x68], eax
0000000142cd4079  0f2945a0             movaps   xmmword ptr [rbp - 0x60], xmm0
0000000142cd407d  0f294db0             movaps   xmmword ptr [rbp - 0x50], xmm1
0000000142cd4081  0f5fd3               maxps    xmm2, xmm3
0000000142cd4084  0f295590             movaps   xmmword ptr [rbp - 0x70], xmm2
0000000142cd4088  85d2                 test     edx, edx
0000000142cd408a  751b                 jne      0x142cd40a7
0000000142cd408c  0f28050d6b7c00       movaps   xmm0, xmmword ptr [rip + 0x7c6b0d]
0000000142cd4093  0f280d166b7c00       movaps   xmm1, xmmword ptr [rip + 0x7c6b16]
0000000142cd409a  4c894580             mov      qword ptr [rbp - 0x80], r8
0000000142cd409e  c7458801000000       mov      dword ptr [rbp - 0x78], 1
0000000142cd40a5  eb14                 jmp      0x142cd40bb
0000000142cd40a7  498b4030             mov      rax, qword ptr [r8 + 0x30]
0000000142cd40ab  410f1000             movups   xmm0, xmmword ptr [r8]
0000000142cd40af  410f104840           movups   xmm1, xmmword ptr [r8 + 0x40]
0000000142cd40b4  48894580             mov      qword ptr [rbp - 0x80], rax
0000000142cd40b8  895588               mov      dword ptr [rbp - 0x78], edx
0000000142cd40bb  410fb64072           movzx    eax, byte ptr [r8 + 0x72]
0000000142cd40c0  488d542460           lea      rdx, [rsp + 0x60]
0000000142cd40c5  0f2945c0             movaps   xmmword ptr [rbp - 0x40], xmm0
0000000142cd40c9  488d4c2420           lea      rcx, [rsp + 0x20]
0000000142cd40ce  410f104010           movups   xmm0, xmmword ptr [r8 + 0x10]
0000000142cd40d3  33ff                 xor      edi, edi
0000000142cd40d5  410f5c00             subps    xmm0, xmmword ptr [r8]
0000000142cd40d9  0f294dd0             movaps   xmmword ptr [rbp - 0x30], xmm1
0000000142cd40dd  884500               mov      byte ptr [rbp], al
0000000142cd40e0  48897c2450           mov      qword ptr [rsp + 0x50], rdi
0000000142cd40e5  0f2945e0             movaps   xmmword ptr [rbp - 0x20], xmm0
0000000142cd40e9  410f104020           movups   xmm0, xmmword ptr [r8 + 0x20]
0000000142cd40ee  0f2945f0             movaps   xmmword ptr [rbp - 0x10], xmm0
0000000142cd40f2  0f280507092b00       movaps   xmm0, xmmword ptr [rip + 0x2b0907]
0000000142cd40f9  0f29442420           movaps   xmmword ptr [rsp + 0x20], xmm0
0000000142cd40fe  0f29442430           movaps   xmmword ptr [rsp + 0x30], xmm0
0000000142cd4103  0f2805166c3900       movaps   xmm0, xmmword ptr [rip + 0x396c16]
0000000142cd410a  0f29442440           movaps   xmmword ptr [rsp + 0x40], xmm0
0000000142cd410f  e84c53ffff           call     0x142cc9460
0000000142cd4114  84c0                 test     al, al
0000000142cd4116  0f84aafdffff         je       0x142cd3ec6
0000000142cd411c  0f28442420           movaps   xmm0, xmmword ptr [rsp + 0x20]
0000000142cd4121  41baffffffff         mov      r10d, 0xffffffff
0000000142cd4127  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000142cd412c  0f1103               movups   xmmword ptr [rbx], xmm0
0000000142cd412f  0f28442440           movaps   xmm0, xmmword ptr [rsp + 0x40]
0000000142cd4134  0f114320             movups   xmmword ptr [rbx + 0x20], xmm0
0000000142cd4138  0f114b10             movups   xmmword ptr [rbx + 0x10], xmm1
0000000142cd413c  897b34               mov      dword ptr [rbx + 0x34], edi
0000000142cd413f  44895330             mov      dword ptr [rbx + 0x30], r10d
0000000142cd4143  6644895338           mov      word ptr [rbx + 0x38], r10w
0000000142cd4148  48897b3c             mov      qword ptr [rbx + 0x3c], rdi
0000000142cd414c  e975fdffff           jmp      0x142cd3ec6
