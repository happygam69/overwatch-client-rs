; 0x142cd5e90..0x142cd68ad linear .pdata disassembly
0000000142cd5e90  488bc4               mov      rax, rsp
0000000142cd5e93  48897020             mov      qword ptr [rax + 0x20], rsi
0000000142cd5e97  55                   push     rbp
0000000142cd5e98  57                   push     rdi
0000000142cd5e99  4156                 push     r14
0000000142cd5e9b  488da838faffff       lea      rbp, [rax - 0x5c8]
0000000142cd5ea2  4881ecb0060000       sub      rsp, 0x6b0
0000000142cd5ea9  0f2970d8             movaps   xmmword ptr [rax - 0x28], xmm6
0000000142cd5ead  0f2978c8             movaps   xmmword ptr [rax - 0x38], xmm7
0000000142cd5eb1  440f2940b8           movaps   xmmword ptr [rax - 0x48], xmm8
0000000142cd5eb6  440f2948a8           movaps   xmmword ptr [rax - 0x58], xmm9
0000000142cd5ebb  440f295098           movaps   xmmword ptr [rax - 0x68], xmm10
0000000142cd5ec0  440f295888           movaps   xmmword ptr [rax - 0x78], xmm11
0000000142cd5ec5  440f29a078ffffff     movaps   xmmword ptr [rax - 0x88], xmm12
0000000142cd5ecd  440f29a868ffffff     movaps   xmmword ptr [rax - 0x98], xmm13
0000000142cd5ed5  440f29b058ffffff     movaps   xmmword ptr [rax - 0xa8], xmm14
0000000142cd5edd  488b055c00df00       mov      rax, qword ptr [rip + 0xdf005c]
0000000142cd5ee4  4833c4               xor      rax, rsp
0000000142cd5ee7  48898500050000       mov      qword ptr [rbp + 0x500], rax
0000000142cd5eee  498bf0               mov      rsi, r8
0000000142cd5ef1  4c8bda               mov      r11, rdx
0000000142cd5ef4  4c634110             movsxd   r8, dword ptr [rcx + 0x10]
0000000142cd5ef8  488bf9               mov      rdi, rcx
0000000142cd5efb  4183f802             cmp      r8d, 2
0000000142cd5eff  0f8c4f090000         jl       0x142cd6854
0000000142cd5f05  440f1026             movups   xmm12, xmmword ptr [rsi]
0000000142cd5f09  458d70ff             lea      r14d, [r8 - 1]
0000000142cd5f0d  440f1011             movups   xmm10, xmmword ptr [rcx]
0000000142cd5f11  4533c9               xor      r9d, r9d
0000000142cd5f14  0f283d054e3900       movaps   xmm7, xmmword ptr [rip + 0x394e05]
0000000142cd5f1b  450f5cd4             subps    xmm10, xmm12
0000000142cd5f1f  f3440f101df0a84300   movss    xmm11, dword ptr [rip + 0x43a8f0]
0000000142cd5f28  418bc1               mov      eax, r9d
0000000142cd5f2b  418bc9               mov      ecx, r9d
0000000142cd5f2e  410f28d4             movaps   xmm2, xmm12
0000000142cd5f32  488bd6               mov      rdx, rsi
0000000142cd5f35  6666660f1f840000000000 nop      word ptr [rax + rax]
0000000142cd5f40  0f11bc0d00010000     movups   xmmword ptr [rbp + rcx + 0x100], xmm7
0000000142cd5f48  410f5cd4             subps    xmm2, xmm12
0000000142cd5f4c  0f11140c             movups   xmmword ptr [rsp + rcx], xmm2
0000000142cd5f50  85c0                 test     eax, eax
0000000142cd5f52  7e23                 jle      0x142cd5f77
0000000142cd5f54  0f59d2               mulps    xmm2, xmm2
0000000142cd5f57  0f28ca               movaps   xmm1, xmm2
0000000142cd5f5a  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cd5f5e  f30f58d1             addss    xmm2, xmm1
0000000142cd5f62  0f28c1               movaps   xmm0, xmm1
0000000142cd5f65  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cd5f69  f30f58d0             addss    xmm2, xmm0
0000000142cd5f6d  410f2fd3             comiss   xmm2, xmm11
0000000142cd5f71  0f8632090000         jbe      0x142cd68a9
0000000142cd5f77  ffc0                 inc      eax
0000000142cd5f79  4883c220             add      rdx, 0x20
0000000142cd5f7d  4883c110             add      rcx, 0x10
0000000142cd5f81  413bc0               cmp      eax, r8d
0000000142cd5f84  7d05                 jge      0x142cd5f8b
0000000142cd5f86  0f1012               movups   xmm2, xmmword ptr [rdx]
0000000142cd5f89  ebb5                 jmp      0x142cd5f40
0000000142cd5f8b  0f282d6eea2a00       movaps   xmm5, xmmword ptr [rip + 0x2aea6e]
0000000142cd5f92  49ffc8               dec      r8
0000000142cd5f95  66440f6f2d524b2a00   movdqa   xmm13, xmmword ptr [rip + 0x2a4b52]
0000000142cd5f9e  4d8bd0               mov      r10, r8
0000000142cd5fa1  4d03d2               add      r10, r10
0000000142cd5fa4  0f29ad00010000       movaps   xmmword ptr [rbp + 0x100], xmm5
0000000142cd5fab  420f11acd500010000   movups   xmmword ptr [rbp + r10*8 + 0x100], xmm5
0000000142cd5fb4  4d85c0               test     r8, r8
0000000142cd5fb7  0f8eb9000000         jle      0x142cd6076
0000000142cd5fbd  660f6f352b032d00     movdqa   xmm6, xmmword ptr [rip + 0x2d032b]
0000000142cd5fc5  488d8d10030000       lea      rcx, [rbp + 0x310]
0000000142cd5fcc  66440f6f055bb06b00   movdqa   xmm8, xmmword ptr [rip + 0x6bb05b]
0000000142cd5fd5  498bd1               mov      rdx, r9
0000000142cd5fd8  498bc1               mov      rax, r9
0000000142cd5fdb  0f1f440000           nop      dword ptr [rax + rax]
0000000142cd5fe0  0f10540410           movups   xmm2, xmmword ptr [rsp + rax + 0x10]
0000000142cd5fe5  0f5c1404             subps    xmm2, xmmword ptr [rsp + rax]
0000000142cd5fe9  0f11940500020000     movups   xmmword ptr [rbp + rax + 0x200], xmm2
0000000142cd5ff1  0f59d2               mulps    xmm2, xmm2
0000000142cd5ff4  0f28ca               movaps   xmm1, xmm2
0000000142cd5ff7  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cd5ffb  f30f58d1             addss    xmm2, xmm1
0000000142cd5fff  0f28c1               movaps   xmm0, xmm1
0000000142cd6002  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cd6006  f30f58d0             addss    xmm2, xmm0
0000000142cd600a  410f2fd3             comiss   xmm2, xmm11
0000000142cd600e  0f8695080000         jbe      0x142cd68a9
0000000142cd6014  0f109c0500010000     movups   xmm3, xmmword ptr [rbp + rax + 0x100]
0000000142cd601c  410f28c5             movaps   xmm0, xmm13
0000000142cd6020  0f10a40510010000     movups   xmm4, xmmword ptr [rbp + rax + 0x110]
0000000142cd6028  0f28cb               movaps   xmm1, xmm3
0000000142cd602b  f30f51d2             sqrtss   xmm2, xmm2
0000000142cd602f  0f58cc               addps    xmm1, xmm4
0000000142cd6032  48ffc2               inc      rdx
0000000142cd6035  0f54c1               andps    xmm0, xmm1
0000000142cd6038  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cd603c  0f11540500           movups   xmmword ptr [rbp + rax], xmm2
0000000142cd6041  410f28d0             movaps   xmm2, xmm8
0000000142cd6045  0fc2d001             cmpltps  xmm2, xmm0
0000000142cd6049  0f28c6               movaps   xmm0, xmm6
0000000142cd604c  4883c010             add      rax, 0x10
0000000142cd6050  0f5ec1               divps    xmm0, xmm1
0000000142cd6053  0f54c2               andps    xmm0, xmm2
0000000142cd6056  0f55d5               andnps   xmm2, xmm5
0000000142cd6059  0f56c2               orps     xmm0, xmm2
0000000142cd605c  0f59d8               mulps    xmm3, xmm0
0000000142cd605f  0f59e0               mulps    xmm4, xmm0
0000000142cd6062  0f1159f0             movups   xmmword ptr [rcx - 0x10], xmm3
0000000142cd6066  0f1121               movups   xmmword ptr [rcx], xmm4
0000000142cd6069  4883c120             add      rcx, 0x20
0000000142cd606d  493bd0               cmp      rdx, r8
0000000142cd6070  0f8c6affffff         jl       0x142cd5fe0
0000000142cd6076  420f101cd4           movups   xmm3, xmmword ptr [rsp + r10*8]
0000000142cd607b  0f28e3               movaps   xmm4, xmm3
0000000142cd607e  0f59e3               mulps    xmm4, xmm3
0000000142cd6081  0f28cc               movaps   xmm1, xmm4
0000000142cd6084  0fc6cc99             shufps   xmm1, xmm4, 0x99
0000000142cd6088  f30f58e1             addss    xmm4, xmm1
0000000142cd608c  0f28c1               movaps   xmm0, xmm1
0000000142cd608f  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cd6093  f30f58e0             addss    xmm4, xmm0
0000000142cd6097  410f2fe3             comiss   xmm4, xmm11
0000000142cd609b  0f8608080000         jbe      0x142cd68a9
0000000142cd60a1  410f28d2             movaps   xmm2, xmm10
0000000142cd60a5  410f59d2             mulps    xmm2, xmm10
0000000142cd60a9  0f28ca               movaps   xmm1, xmm2
0000000142cd60ac  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cd60b0  f30f58d1             addss    xmm2, xmm1
0000000142cd60b4  0f28c1               movaps   xmm0, xmm1
0000000142cd60b7  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cd60bb  f30f58d0             addss    xmm2, xmm0
0000000142cd60bf  410f2fd3             comiss   xmm2, xmm11
0000000142cd60c3  0f86e0070000         jbe      0x142cd68a9
0000000142cd60c9  f3440f100d124a2a00   movss    xmm9, dword ptr [rip + 0x2a4a12]
0000000142cd60d2  66440f6f3505e42a00   movdqa   xmm14, xmmword ptr [rip + 0x2ae405]
0000000142cd60db  410f28e9             movaps   xmm5, xmm9
0000000142cd60df  66440f6f05b8b62a00   movdqa   xmm8, xmmword ptr [rip + 0x2ab6b8]
0000000142cd60e8  410f28c9             movaps   xmm1, xmm9
0000000142cd60ec  f30f51d2             sqrtss   xmm2, xmm2
0000000142cd60f0  f30f51e4             sqrtss   xmm4, xmm4
0000000142cd60f4  f30f5eca             divss    xmm1, xmm2
0000000142cd60f8  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cd60fc  0fc6c900             shufps   xmm1, xmm1, 0
0000000142cd6100  410f59ca             mulps    xmm1, xmm10
0000000142cd6104  f30f5eec             divss    xmm5, xmm4
0000000142cd6108  0fc6e400             shufps   xmm4, xmm4, 0
0000000142cd610c  0f5ee2               divps    xmm4, xmm2
0000000142cd610f  0fc6ed00             shufps   xmm5, xmm5, 0
0000000142cd6113  0f59eb               mulps    xmm5, xmm3
0000000142cd6116  0f58cd               addps    xmm1, xmm5
0000000142cd6119  0f28d5               movaps   xmm2, xmm5
0000000142cd611c  0f28c5               movaps   xmm0, xmm5
0000000142cd611f  0fc6c5c9             shufps   xmm0, xmm5, 0xc9
0000000142cd6123  410f59ce             mulps    xmm1, xmm14
0000000142cd6127  0f59c1               mulps    xmm0, xmm1
0000000142cd612a  0f28d9               movaps   xmm3, xmm1
0000000142cd612d  0f59d1               mulps    xmm2, xmm1
0000000142cd6130  0fc6d9c9             shufps   xmm3, xmm1, 0xc9
0000000142cd6134  0f59dd               mulps    xmm3, xmm5
0000000142cd6137  0f28ca               movaps   xmm1, xmm2
0000000142cd613a  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cd613e  f30f58d1             addss    xmm2, xmm1
0000000142cd6142  0f5cd8               subps    xmm3, xmm0
0000000142cd6145  0f28c1               movaps   xmm0, xmm1
0000000142cd6148  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cd614c  0f57c9               xorps    xmm1, xmm1
0000000142cd614f  f30f58d0             addss    xmm2, xmm0
0000000142cd6153  0fc6db4b             shufps   xmm3, xmm3, 0x4b
0000000142cd6157  f30f10ca             movss    xmm1, xmm2
0000000142cd615b  f30f10d9             movss    xmm3, xmm1
0000000142cd615f  0fc6db27             shufps   xmm3, xmm3, 0x27
0000000142cd6163  0f28c3               movaps   xmm0, xmm3
0000000142cd6166  0f59c3               mulps    xmm0, xmm3
0000000142cd6169  0f28c8               movaps   xmm1, xmm0
0000000142cd616c  0fc6c8b1             shufps   xmm1, xmm0, 0xb1
0000000142cd6170  0f58c8               addps    xmm1, xmm0
0000000142cd6173  660f6f05b5699100     movdqa   xmm0, xmmword ptr [rip + 0x9169b5]
0000000142cd617b  0f28d1               movaps   xmm2, xmm1
0000000142cd617e  0fc6d14e             shufps   xmm2, xmm1, 0x4e
0000000142cd6182  0f58d1               addps    xmm2, xmm1
0000000142cd6185  0fc2c201             cmpltps  xmm0, xmm2
0000000142cd6189  0f50c0               movmskps eax, xmm0
0000000142cd618c  83f80f               cmp      eax, 0xf
0000000142cd618f  750e                 jne      0x142cd619f
0000000142cd6191  f30f51d2             sqrtss   xmm2, xmm2
0000000142cd6195  410f28c9             movaps   xmm1, xmm9
0000000142cd6199  f30f5eca             divss    xmm1, xmm2
0000000142cd619d  eb7e                 jmp      0x142cd621d
0000000142cd619f  0f28dd               movaps   xmm3, xmm5
0000000142cd61a2  410f28cd             movaps   xmm1, xmm13
0000000142cd61a6  0fc6dd00             shufps   xmm3, xmm5, 0
0000000142cd61aa  410f28c6             movaps   xmm0, xmm14
0000000142cd61ae  0f54cb               andps    xmm1, xmm3
0000000142cd61b1  0f28d5               movaps   xmm2, xmm5
0000000142cd61b4  0fc2c101             cmpltps  xmm0, xmm1
0000000142cd61b8  0f50c0               movmskps eax, xmm0
0000000142cd61bb  0fc6d555             shufps   xmm2, xmm5, 0x55
0000000142cd61bf  83f80f               cmp      eax, 0xf
0000000142cd61c2  7514                 jne      0x142cd61d8
0000000142cd61c4  0f5915d5669100       mulps    xmm2, xmmword ptr [rip + 0x9166d5]
0000000142cd61cb  410f57d8             xorps    xmm3, xmm8
0000000142cd61cf  0f591dcaae6b00       mulps    xmm3, xmmword ptr [rip + 0x6baeca]
0000000142cd61d6  eb1c                 jmp      0x142cd61f4
0000000142cd61d8  410f28d8             movaps   xmm3, xmm8
0000000142cd61dc  0f57da               xorps    xmm3, xmm2
0000000142cd61df  0f28d5               movaps   xmm2, xmm5
0000000142cd61e2  0f591db7689100       mulps    xmm3, xmmword ptr [rip + 0x9168b7]
0000000142cd61e9  0fc6d5aa             shufps   xmm2, xmm5, 0xaa
0000000142cd61ed  0f5915acae6b00       mulps    xmm2, xmmword ptr [rip + 0x6baeac]
0000000142cd61f4  0f58da               addps    xmm3, xmm2
0000000142cd61f7  0f28c3               movaps   xmm0, xmm3
0000000142cd61fa  0f59c3               mulps    xmm0, xmm3
0000000142cd61fd  0f28c8               movaps   xmm1, xmm0
0000000142cd6200  0fc6c8b1             shufps   xmm1, xmm0, 0xb1
0000000142cd6204  0f58c8               addps    xmm1, xmm0
0000000142cd6207  0f28c1               movaps   xmm0, xmm1
0000000142cd620a  0fc6c14e             shufps   xmm0, xmm1, 0x4e
0000000142cd620e  0f58c1               addps    xmm0, xmm1
0000000142cd6211  410f28c9             movaps   xmm1, xmm9
0000000142cd6215  f30f51c0             sqrtss   xmm0, xmm0
0000000142cd6219  f30f5ec8             divss    xmm1, xmm0
0000000142cd621d  0fc6c900             shufps   xmm1, xmm1, 0
0000000142cd6221  0f59d9               mulps    xmm3, xmm1
0000000142cd6224  4983f801             cmp      r8, 1
0000000142cd6228  7e73                 jle      0x142cd629d
0000000142cd622a  0f28eb               movaps   xmm5, xmm3
0000000142cd622d  488d442410           lea      rax, [rsp + 0x10]
0000000142cd6232  0f28f3               movaps   xmm6, xmm3
0000000142cd6235  0fc6ebc9             shufps   xmm5, xmm3, 0xc9
0000000142cd6239  0fc6f3ff             shufps   xmm6, xmm3, 0xff
0000000142cd623d  498d48ff             lea      rcx, [r8 - 1]
0000000142cd6241  0f1f4000             nop      dword ptr [rax]
0000000142cd6245  6666660f1f840000000000 nop      word ptr [rax + rax]
0000000142cd6250  0f1010               movups   xmm2, xmmword ptr [rax]
0000000142cd6253  0f28ca               movaps   xmm1, xmm2
0000000142cd6256  0f28c2               movaps   xmm0, xmm2
0000000142cd6259  0f59c5               mulps    xmm0, xmm5
0000000142cd625c  0fc6cac9             shufps   xmm1, xmm2, 0xc9
0000000142cd6260  0f59cb               mulps    xmm1, xmm3
0000000142cd6263  0f5cc8               subps    xmm1, xmm0
0000000142cd6266  0f28c2               movaps   xmm0, xmm2
0000000142cd6269  0f59c6               mulps    xmm0, xmm6
0000000142cd626c  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cd6270  0f58c8               addps    xmm1, xmm0
0000000142cd6273  0f28c1               movaps   xmm0, xmm1
0000000142cd6276  0fc6c1c9             shufps   xmm0, xmm1, 0xc9
0000000142cd627a  0f59c3               mulps    xmm0, xmm3
0000000142cd627d  0f59cd               mulps    xmm1, xmm5
0000000142cd6280  0f5cc1               subps    xmm0, xmm1
0000000142cd6283  0fc6c0c9             shufps   xmm0, xmm0, 0xc9
0000000142cd6287  0f58c0               addps    xmm0, xmm0
0000000142cd628a  0f58c2               addps    xmm0, xmm2
0000000142cd628d  0f59c4               mulps    xmm0, xmm4
0000000142cd6290  0f1100               movups   xmmword ptr [rax], xmm0
0000000142cd6293  4883c010             add      rax, 0x10
0000000142cd6297  4883e901             sub      rcx, 1
0000000142cd629b  75b3                 jne      0x142cd6250
0000000142cd629d  8b4714               mov      eax, dword ptr [rdi + 0x14]
0000000142cd62a0  460f1114d4           movups   xmmword ptr [rsp + r10*8], xmm10
0000000142cd62a5  440f105720           movups   xmm10, xmmword ptr [rdi + 0x20]
0000000142cd62aa  85c0                 test     eax, eax
0000000142cd62ac  0f8ea0020000         jle      0x142cd6552
0000000142cd62b2  48899c24e0060000     mov      qword ptr [rsp + 0x6e0], rbx
0000000142cd62ba  8bd8                 mov      ebx, eax
0000000142cd62bc  0f1f4000             nop      dword ptr [rax]
0000000142cd62c0  4d8bd1               mov      r10, r9
0000000142cd62c3  4983f804             cmp      r8, 4
0000000142cd62c7  0f8cd1010000         jl       0x142cd649e
0000000142cd62cd  498d40fc             lea      rax, [r8 - 4]
0000000142cd62d1  498bc9               mov      rcx, r9
0000000142cd62d4  48c1e802             shr      rax, 2
0000000142cd62d8  488d9510030000       lea      rdx, [rbp + 0x310]
0000000142cd62df  48ffc0               inc      rax
0000000142cd62e2  4c8d148500000000     lea      r10, [rax*4]
0000000142cd62ea  660f1f440000         nop      word ptr [rax + rax]
0000000142cd62f0  0f106c0c10           movups   xmm5, xmmword ptr [rsp + rcx + 0x10]
0000000142cd62f5  0f28f7               movaps   xmm6, xmm7
0000000142cd62f8  0f10240c             movups   xmm4, xmmword ptr [rsp + rcx]
0000000142cd62fc  0f28dd               movaps   xmm3, xmm5
0000000142cd62ff  0f5cdc               subps    xmm3, xmm4
0000000142cd6302  0f28d3               movaps   xmm2, xmm3
0000000142cd6305  0f59d3               mulps    xmm2, xmm3
0000000142cd6308  0f28ca               movaps   xmm1, xmm2
0000000142cd630b  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cd630f  f30f58d1             addss    xmm2, xmm1
0000000142cd6313  0f28c1               movaps   xmm0, xmm1
0000000142cd6316  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cd631a  f30f58d0             addss    xmm2, xmm0
0000000142cd631e  0f10440d00           movups   xmm0, xmmword ptr [rbp + rcx]
0000000142cd6323  0f59c0               mulps    xmm0, xmm0
0000000142cd6326  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cd632a  0f58d0               addps    xmm2, xmm0
0000000142cd632d  0f58c0               addps    xmm0, xmm0
0000000142cd6330  0f5ec2               divps    xmm0, xmm2
0000000142cd6333  0f5cf0               subps    xmm6, xmm0
0000000142cd6336  0f1042f0             movups   xmm0, xmmword ptr [rdx - 0x10]
0000000142cd633a  410f59f2             mulps    xmm6, xmm10
0000000142cd633e  410f57f0             xorps    xmm6, xmm8
0000000142cd6342  0f59f3               mulps    xmm6, xmm3
0000000142cd6345  0f59c6               mulps    xmm0, xmm6
0000000142cd6348  0f5932               mulps    xmm6, xmmword ptr [rdx]
0000000142cd634b  0f5ce0               subps    xmm4, xmm0
0000000142cd634e  0f58f5               addps    xmm6, xmm5
0000000142cd6351  0f106a20             movups   xmm5, xmmword ptr [rdx + 0x20]
0000000142cd6355  0f11240c             movups   xmmword ptr [rsp + rcx], xmm4
0000000142cd6359  0f10640c20           movups   xmm4, xmmword ptr [rsp + rcx + 0x20]
0000000142cd635e  0f28dc               movaps   xmm3, xmm4
0000000142cd6361  0f5cde               subps    xmm3, xmm6
0000000142cd6364  0f28d3               movaps   xmm2, xmm3
0000000142cd6367  0f59d3               mulps    xmm2, xmm3
0000000142cd636a  0f28ca               movaps   xmm1, xmm2
0000000142cd636d  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cd6371  f30f58d1             addss    xmm2, xmm1
0000000142cd6375  0f28c1               movaps   xmm0, xmm1
0000000142cd6378  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cd637c  0f28cf               movaps   xmm1, xmm7
0000000142cd637f  f30f58d0             addss    xmm2, xmm0
0000000142cd6383  0f10440d10           movups   xmm0, xmmword ptr [rbp + rcx + 0x10]
0000000142cd6388  0f59c0               mulps    xmm0, xmm0
0000000142cd638b  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cd638f  0f58d0               addps    xmm2, xmm0
0000000142cd6392  0f58c0               addps    xmm0, xmm0
0000000142cd6395  0f5ec2               divps    xmm0, xmm2
0000000142cd6398  0f5cc8               subps    xmm1, xmm0
0000000142cd639b  0f104210             movups   xmm0, xmmword ptr [rdx + 0x10]
0000000142cd639f  410f59ca             mulps    xmm1, xmm10
0000000142cd63a3  410f57c8             xorps    xmm1, xmm8
0000000142cd63a7  0f59cb               mulps    xmm1, xmm3
0000000142cd63aa  0f59c1               mulps    xmm0, xmm1
0000000142cd63ad  0f59e9               mulps    xmm5, xmm1
0000000142cd63b0  0f5cf0               subps    xmm6, xmm0
0000000142cd63b3  0f58ec               addps    xmm5, xmm4
0000000142cd63b6  0f10640c30           movups   xmm4, xmmword ptr [rsp + rcx + 0x30]
0000000142cd63bb  0f28dc               movaps   xmm3, xmm4
0000000142cd63be  0f11740c10           movups   xmmword ptr [rsp + rcx + 0x10], xmm6
0000000142cd63c3  0f5cdd               subps    xmm3, xmm5
0000000142cd63c6  0f28d3               movaps   xmm2, xmm3
0000000142cd63c9  0f59d3               mulps    xmm2, xmm3
0000000142cd63cc  0f28ca               movaps   xmm1, xmm2
0000000142cd63cf  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cd63d3  f30f58d1             addss    xmm2, xmm1
0000000142cd63d7  0f28c1               movaps   xmm0, xmm1
0000000142cd63da  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cd63de  0f28cf               movaps   xmm1, xmm7
0000000142cd63e1  f30f58d0             addss    xmm2, xmm0
0000000142cd63e5  0f10440d20           movups   xmm0, xmmword ptr [rbp + rcx + 0x20]
0000000142cd63ea  0f59c0               mulps    xmm0, xmm0
0000000142cd63ed  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cd63f1  0f58d0               addps    xmm2, xmm0
0000000142cd63f4  0f58c0               addps    xmm0, xmm0
0000000142cd63f7  0f5ec2               divps    xmm0, xmm2
0000000142cd63fa  0f5cc8               subps    xmm1, xmm0
0000000142cd63fd  0f104230             movups   xmm0, xmmword ptr [rdx + 0x30]
0000000142cd6401  410f59ca             mulps    xmm1, xmm10
0000000142cd6405  410f57c8             xorps    xmm1, xmm8
0000000142cd6409  0f59cb               mulps    xmm1, xmm3
0000000142cd640c  0f59c1               mulps    xmm0, xmm1
0000000142cd640f  0f5ce8               subps    xmm5, xmm0
0000000142cd6412  0f116c0c20           movups   xmmword ptr [rsp + rcx + 0x20], xmm5
0000000142cd6417  0f106a40             movups   xmm5, xmmword ptr [rdx + 0x40]
0000000142cd641b  0f59e9               mulps    xmm5, xmm1
0000000142cd641e  0f58ec               addps    xmm5, xmm4
0000000142cd6421  0f10640c40           movups   xmm4, xmmword ptr [rsp + rcx + 0x40]
0000000142cd6426  0f28dc               movaps   xmm3, xmm4
0000000142cd6429  0f5cdd               subps    xmm3, xmm5
0000000142cd642c  0f28d3               movaps   xmm2, xmm3
0000000142cd642f  0f59d3               mulps    xmm2, xmm3
0000000142cd6432  0f28ca               movaps   xmm1, xmm2
0000000142cd6435  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cd6439  f30f58d1             addss    xmm2, xmm1
0000000142cd643d  0f28c1               movaps   xmm0, xmm1
0000000142cd6440  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cd6444  0f28cf               movaps   xmm1, xmm7
0000000142cd6447  f30f58d0             addss    xmm2, xmm0
0000000142cd644b  0f10440d30           movups   xmm0, xmmword ptr [rbp + rcx + 0x30]
0000000142cd6450  0f59c0               mulps    xmm0, xmm0
0000000142cd6453  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cd6457  0f58d0               addps    xmm2, xmm0
0000000142cd645a  0f58c0               addps    xmm0, xmm0
0000000142cd645d  0f5ec2               divps    xmm0, xmm2
0000000142cd6460  0f5cc8               subps    xmm1, xmm0
0000000142cd6463  0f104250             movups   xmm0, xmmword ptr [rdx + 0x50]
0000000142cd6467  410f59ca             mulps    xmm1, xmm10
0000000142cd646b  410f57c8             xorps    xmm1, xmm8
0000000142cd646f  0f59cb               mulps    xmm1, xmm3
0000000142cd6472  0f59c1               mulps    xmm0, xmm1
0000000142cd6475  0f5ce8               subps    xmm5, xmm0
0000000142cd6478  0f104260             movups   xmm0, xmmword ptr [rdx + 0x60]
0000000142cd647c  0f59c1               mulps    xmm0, xmm1
0000000142cd647f  4883ea80             sub      rdx, -0x80
0000000142cd6483  0f116c0c30           movups   xmmword ptr [rsp + rcx + 0x30], xmm5
0000000142cd6488  0f58c4               addps    xmm0, xmm4
0000000142cd648b  0f11440c40           movups   xmmword ptr [rsp + rcx + 0x40], xmm0
0000000142cd6490  4883c140             add      rcx, 0x40
0000000142cd6494  4883e801             sub      rax, 1
0000000142cd6498  0f8552feffff         jne      0x142cd62f0
0000000142cd649e  4d3bd0               cmp      r10, r8
0000000142cd64a1  0f8d99000000         jge      0x142cd6540
0000000142cd64a7  498bc2               mov      rax, r10
0000000142cd64aa  488d8d10030000       lea      rcx, [rbp + 0x310]
0000000142cd64b1  48c1e005             shl      rax, 5
0000000142cd64b5  498bd0               mov      rdx, r8
0000000142cd64b8  4803c8               add      rcx, rax
0000000142cd64bb  498bc2               mov      rax, r10
0000000142cd64be  48c1e004             shl      rax, 4
0000000142cd64c2  492bd2               sub      rdx, r10
0000000142cd64c5  0f106c0410           movups   xmm5, xmmword ptr [rsp + rax + 0x10]
0000000142cd64ca  0f102404             movups   xmm4, xmmword ptr [rsp + rax]
0000000142cd64ce  0f28dd               movaps   xmm3, xmm5
0000000142cd64d1  0f5cdc               subps    xmm3, xmm4
0000000142cd64d4  0f28d3               movaps   xmm2, xmm3
0000000142cd64d7  0f59d3               mulps    xmm2, xmm3
0000000142cd64da  0f28ca               movaps   xmm1, xmm2
0000000142cd64dd  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cd64e1  f30f58d1             addss    xmm2, xmm1
0000000142cd64e5  0f28c1               movaps   xmm0, xmm1
0000000142cd64e8  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cd64ec  0f28cf               movaps   xmm1, xmm7
0000000142cd64ef  f30f58d0             addss    xmm2, xmm0
0000000142cd64f3  0f10440500           movups   xmm0, xmmword ptr [rbp + rax]
0000000142cd64f8  0f59c0               mulps    xmm0, xmm0
0000000142cd64fb  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cd64ff  0f58d0               addps    xmm2, xmm0
0000000142cd6502  0f58c0               addps    xmm0, xmm0
0000000142cd6505  0f5ec2               divps    xmm0, xmm2
0000000142cd6508  0f5cc8               subps    xmm1, xmm0
0000000142cd650b  0f1041f0             movups   xmm0, xmmword ptr [rcx - 0x10]
0000000142cd650f  410f59ca             mulps    xmm1, xmm10
0000000142cd6513  410f57c8             xorps    xmm1, xmm8
0000000142cd6517  0f59cb               mulps    xmm1, xmm3
0000000142cd651a  0f59c1               mulps    xmm0, xmm1
0000000142cd651d  0f5ce0               subps    xmm4, xmm0
0000000142cd6520  0f1001               movups   xmm0, xmmword ptr [rcx]
0000000142cd6523  0f59c1               mulps    xmm0, xmm1
0000000142cd6526  4883c120             add      rcx, 0x20
0000000142cd652a  0f112404             movups   xmmword ptr [rsp + rax], xmm4
0000000142cd652e  0f58c5               addps    xmm0, xmm5
0000000142cd6531  0f11440410           movups   xmmword ptr [rsp + rax + 0x10], xmm0
0000000142cd6536  4883c010             add      rax, 0x10
0000000142cd653a  4883ea01             sub      rdx, 1
0000000142cd653e  7585                 jne      0x142cd64c5
0000000142cd6540  4883eb01             sub      rbx, 1
0000000142cd6544  0f8576fdffff         jne      0x142cd62c0
0000000142cd654a  488b9c24e0060000     mov      rbx, qword ptr [rsp + 0x6e0]
0000000142cd6552  4585f6               test     r14d, r14d
0000000142cd6555  0f8ea8000000         jle      0x142cd6603
0000000142cd655b  498bd1               mov      rdx, r9
0000000142cd655e  498bc9               mov      rcx, r9
0000000142cd6561  0f102c0c             movups   xmm5, xmmword ptr [rsp + rcx]
0000000142cd6565  0f10540c10           movups   xmm2, xmmword ptr [rsp + rcx + 0x10]
0000000142cd656a  0f5cd5               subps    xmm2, xmm5
0000000142cd656d  0f28da               movaps   xmm3, xmm2
0000000142cd6570  0f59da               mulps    xmm3, xmm2
0000000142cd6573  0f28cb               movaps   xmm1, xmm3
0000000142cd6576  0fc6cb99             shufps   xmm1, xmm3, 0x99
0000000142cd657a  f30f58d9             addss    xmm3, xmm1
0000000142cd657e  0f28c1               movaps   xmm0, xmm1
0000000142cd6581  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cd6585  f30f58d8             addss    xmm3, xmm0
0000000142cd6589  410f2fdb             comiss   xmm3, xmm11
0000000142cd658d  0f8616030000         jbe      0x142cd68a9
0000000142cd6593  0f104f30             movups   xmm1, xmmword ptr [rdi + 0x30]
0000000142cd6597  410f28c1             movaps   xmm0, xmm9
0000000142cd659b  0f10740d00           movups   xmm6, xmmword ptr [rbp + rcx]
0000000142cd65a0  f30f51db             sqrtss   xmm3, xmm3
0000000142cd65a4  f30f5ec3             divss    xmm0, xmm3
0000000142cd65a8  0f28e3               movaps   xmm4, xmm3
0000000142cd65ab  0fc6e300             shufps   xmm4, xmm3, 0
0000000142cd65af  0f28df               movaps   xmm3, xmm7
0000000142cd65b2  0fc6c000             shufps   xmm0, xmm0, 0
0000000142cd65b6  0f5cd9               subps    xmm3, xmm1
0000000142cd65b9  0f59d0               mulps    xmm2, xmm0
0000000142cd65bc  0f28c4               movaps   xmm0, xmm4
0000000142cd65bf  0f59de               mulps    xmm3, xmm6
0000000142cd65c2  0fc2c301             cmpltps  xmm0, xmm3
0000000142cd65c6  0f50c0               movmskps eax, xmm0
0000000142cd65c9  83f80f               cmp      eax, 0xf
0000000142cd65cc  7505                 jne      0x142cd65d3
0000000142cd65ce  0f59d3               mulps    xmm2, xmm3
0000000142cd65d1  eb18                 jmp      0x142cd65eb
0000000142cd65d3  0f58cf               addps    xmm1, xmm7
0000000142cd65d6  0f59ce               mulps    xmm1, xmm6
0000000142cd65d9  0f28c1               movaps   xmm0, xmm1
0000000142cd65dc  0fc2c401             cmpltps  xmm0, xmm4
0000000142cd65e0  0f50c0               movmskps eax, xmm0
0000000142cd65e3  83f80f               cmp      eax, 0xf
0000000142cd65e6  750b                 jne      0x142cd65f3
0000000142cd65e8  0f59d1               mulps    xmm2, xmm1
0000000142cd65eb  0f58d5               addps    xmm2, xmm5
0000000142cd65ee  0f11540c10           movups   xmmword ptr [rsp + rcx + 0x10], xmm2
0000000142cd65f3  48ffc2               inc      rdx
0000000142cd65f6  4883c110             add      rcx, 0x10
0000000142cd65fa  493bd0               cmp      rdx, r8
0000000142cd65fd  0f8c5effffff         jl       0x142cd6561
0000000142cd6603  450f1123             movups   xmmword ptr [r11], xmm12
0000000142cd6607  48634710             movsxd   rax, dword ptr [rdi + 0x10]
0000000142cd660b  48c1e005             shl      rax, 5
0000000142cd660f  0f104430f0           movups   xmm0, xmmword ptr [rax + rsi - 0x10]
0000000142cd6614  420f114418f0         movups   xmmword ptr [rax + r11 - 0x10], xmm0
0000000142cd661a  4d85c0               test     r8, r8
0000000142cd661d  0f8e31020000         jle      0x142cd6854
0000000142cd6623  660f6f3db5fa2a00     movdqa   xmm7, xmmword ptr [rip + 0x2afab5]
0000000142cd662b  488d4e10             lea      rcx, [rsi + 0x10]
0000000142cd662f  66440f6f1528a74300   movdqa   xmm10, xmmword ptr [rip + 0x43a728]
0000000142cd6638  4c2bde               sub      r11, rsi
0000000142cd663b  440f29bc2410060000   movaps   xmmword ptr [rsp + 0x610], xmm15
0000000142cd6644  498bd1               mov      rdx, r9
0000000142cd6647  66440f6f3d20a74300   movdqa   xmm15, xmmword ptr [rip + 0x43a720]
0000000142cd6650  0f10741410           movups   xmm6, xmmword ptr [rsp + rdx + 0x10]
0000000142cd6655  0f28c6               movaps   xmm0, xmm6
0000000142cd6658  0f5c3414             subps    xmm6, xmmword ptr [rsp + rdx]
0000000142cd665c  410f58c4             addps    xmm0, xmm12
0000000142cd6660  0f28ee               movaps   xmm5, xmm6
0000000142cd6663  0f59ee               mulps    xmm5, xmm6
0000000142cd6666  420f11441910         movups   xmmword ptr [rcx + r11 + 0x10], xmm0
0000000142cd666c  0f28cd               movaps   xmm1, xmm5
0000000142cd666f  0fc6cd99             shufps   xmm1, xmm5, 0x99
0000000142cd6673  f30f58e9             addss    xmm5, xmm1
0000000142cd6677  0f28c1               movaps   xmm0, xmm1
0000000142cd667a  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cd667e  f30f58e8             addss    xmm5, xmm0
0000000142cd6682  410f2feb             comiss   xmm5, xmm11
0000000142cd6686  0f86ab010000         jbe      0x142cd6837
0000000142cd668c  0f109c1500020000     movups   xmm3, xmmword ptr [rbp + rdx + 0x200]
0000000142cd6694  410f28e1             movaps   xmm4, xmm9
0000000142cd6698  f30f51ed             sqrtss   xmm5, xmm5
0000000142cd669c  0f28d3               movaps   xmm2, xmm3
0000000142cd669f  0f59d3               mulps    xmm2, xmm3
0000000142cd66a2  0f28ca               movaps   xmm1, xmm2
0000000142cd66a5  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cd66a9  f30f58d1             addss    xmm2, xmm1
0000000142cd66ad  0f28c1               movaps   xmm0, xmm1
0000000142cd66b0  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cd66b4  f30f58d0             addss    xmm2, xmm0
0000000142cd66b8  f30f51d2             sqrtss   xmm2, xmm2
0000000142cd66bc  f30f5ee2             divss    xmm4, xmm2
0000000142cd66c0  410f28d1             movaps   xmm2, xmm9
0000000142cd66c4  f30f5ed5             divss    xmm2, xmm5
0000000142cd66c8  0fc6e400             shufps   xmm4, xmm4, 0
0000000142cd66cc  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cd66d0  0f59d6               mulps    xmm2, xmm6
0000000142cd66d3  0f59e3               mulps    xmm4, xmm3
0000000142cd66d6  0f58d4               addps    xmm2, xmm4
0000000142cd66d9  0f28c4               movaps   xmm0, xmm4
0000000142cd66dc  0fc6c4c9             shufps   xmm0, xmm4, 0xc9
0000000142cd66e0  410f59d6             mulps    xmm2, xmm14
0000000142cd66e4  0f59c2               mulps    xmm0, xmm2
0000000142cd66e7  0f28ea               movaps   xmm5, xmm2
0000000142cd66ea  0fc6eac9             shufps   xmm5, xmm2, 0xc9
0000000142cd66ee  0f59d4               mulps    xmm2, xmm4
0000000142cd66f1  0f59ec               mulps    xmm5, xmm4
0000000142cd66f4  0f28ca               movaps   xmm1, xmm2
0000000142cd66f7  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cd66fb  f30f58d1             addss    xmm2, xmm1
0000000142cd66ff  0f5ce8               subps    xmm5, xmm0
0000000142cd6702  0f28c1               movaps   xmm0, xmm1
0000000142cd6705  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cd6709  0f57c9               xorps    xmm1, xmm1
0000000142cd670c  f30f58d0             addss    xmm2, xmm0
0000000142cd6710  0fc6ed4b             shufps   xmm5, xmm5, 0x4b
0000000142cd6714  f30f10ca             movss    xmm1, xmm2
0000000142cd6718  f30f10e9             movss    xmm5, xmm1
0000000142cd671c  0fc6ed27             shufps   xmm5, xmm5, 0x27
0000000142cd6720  0f28c5               movaps   xmm0, xmm5
0000000142cd6723  0f59c5               mulps    xmm0, xmm5
0000000142cd6726  0f28c8               movaps   xmm1, xmm0
0000000142cd6729  0fc6c8b1             shufps   xmm1, xmm0, 0xb1
0000000142cd672d  0f58c8               addps    xmm1, xmm0
0000000142cd6730  660f6f05f8639100     movdqa   xmm0, xmmword ptr [rip + 0x9163f8]
0000000142cd6738  0f28d1               movaps   xmm2, xmm1
0000000142cd673b  0fc6d14e             shufps   xmm2, xmm1, 0x4e
0000000142cd673f  0f58d1               addps    xmm2, xmm1
0000000142cd6742  0fc2c201             cmpltps  xmm0, xmm2
0000000142cd6746  0f50c0               movmskps eax, xmm0
0000000142cd6749  83f80f               cmp      eax, 0xf
0000000142cd674c  7511                 jne      0x142cd675f
0000000142cd674e  f30f51d2             sqrtss   xmm2, xmm2
0000000142cd6752  410f28c9             movaps   xmm1, xmm9
0000000142cd6756  f30f5eca             divss    xmm1, xmm2
0000000142cd675a  e97e000000           jmp      0x142cd67dd
0000000142cd675f  0f28d4               movaps   xmm2, xmm4
0000000142cd6762  410f28cd             movaps   xmm1, xmm13
0000000142cd6766  0fc6d400             shufps   xmm2, xmm4, 0
0000000142cd676a  410f28c6             movaps   xmm0, xmm14
0000000142cd676e  0f54ca               andps    xmm1, xmm2
0000000142cd6771  0f28ec               movaps   xmm5, xmm4
0000000142cd6774  0fc2c101             cmpltps  xmm0, xmm1
0000000142cd6778  0f50c0               movmskps eax, xmm0
0000000142cd677b  0fc6ec55             shufps   xmm5, xmm4, 0x55
0000000142cd677f  83f80f               cmp      eax, 0xf
0000000142cd6782  7514                 jne      0x142cd6798
0000000142cd6784  0f592d15619100       mulps    xmm5, xmmword ptr [rip + 0x916115]
0000000142cd678b  410f57d0             xorps    xmm2, xmm8
0000000142cd678f  0f59150aa96b00       mulps    xmm2, xmmword ptr [rip + 0x6ba90a]
0000000142cd6796  eb1c                 jmp      0x142cd67b4
0000000142cd6798  0f28d5               movaps   xmm2, xmm5
0000000142cd679b  0f28ec               movaps   xmm5, xmm4
0000000142cd679e  0fc6ecaa             shufps   xmm5, xmm4, 0xaa
0000000142cd67a2  410f57d0             xorps    xmm2, xmm8
0000000142cd67a6  0f592df3a86b00       mulps    xmm5, xmmword ptr [rip + 0x6ba8f3]
0000000142cd67ad  0f5915ec629100       mulps    xmm2, xmmword ptr [rip + 0x9162ec]
0000000142cd67b4  0f58ea               addps    xmm5, xmm2
0000000142cd67b7  0f28c5               movaps   xmm0, xmm5
0000000142cd67ba  0f59c5               mulps    xmm0, xmm5
0000000142cd67bd  0f28c8               movaps   xmm1, xmm0
0000000142cd67c0  0fc6c8b1             shufps   xmm1, xmm0, 0xb1
0000000142cd67c4  0f58c8               addps    xmm1, xmm0
0000000142cd67c7  0f28c1               movaps   xmm0, xmm1
0000000142cd67ca  0fc6c14e             shufps   xmm0, xmm1, 0x4e
0000000142cd67ce  0f58c1               addps    xmm0, xmm1
0000000142cd67d1  410f28c9             movaps   xmm1, xmm9
0000000142cd67d5  f30f51c0             sqrtss   xmm0, xmm0
0000000142cd67d9  f30f5ec8             divss    xmm1, xmm0
0000000142cd67dd  0f1019               movups   xmm3, xmmword ptr [rcx]
0000000142cd67e0  0fc6c900             shufps   xmm1, xmm1, 0
0000000142cd67e4  0f28c3               movaps   xmm0, xmm3
0000000142cd67e7  0f59e9               mulps    xmm5, xmm1
0000000142cd67ea  0f28cb               movaps   xmm1, xmm3
0000000142cd67ed  0fc6c300             shufps   xmm0, xmm3, 0
0000000142cd67f1  0fc6cbff             shufps   xmm1, xmm3, 0xff
0000000142cd67f5  0f28e5               movaps   xmm4, xmm5
0000000142cd67f8  0f59cd               mulps    xmm1, xmm5
0000000142cd67fb  0fc6e51b             shufps   xmm4, xmm5, 0x1b
0000000142cd67ff  0f28d5               movaps   xmm2, xmm5
0000000142cd6802  0fc6d54e             shufps   xmm2, xmm5, 0x4e
0000000142cd6806  410f57e7             xorps    xmm4, xmm15
0000000142cd680a  0f59e0               mulps    xmm4, xmm0
0000000142cd680d  410f57d2             xorps    xmm2, xmm10
0000000142cd6811  0f28c3               movaps   xmm0, xmm3
0000000142cd6814  0fc6edb1             shufps   xmm5, xmm5, 0xb1
0000000142cd6818  0fc6c355             shufps   xmm0, xmm3, 0x55
0000000142cd681c  0f57ef               xorps    xmm5, xmm7
0000000142cd681f  0f59d0               mulps    xmm2, xmm0
0000000142cd6822  0f58e1               addps    xmm4, xmm1
0000000142cd6825  0fc6dbaa             shufps   xmm3, xmm3, 0xaa
0000000142cd6829  0f59eb               mulps    xmm5, xmm3
0000000142cd682c  0f58e2               addps    xmm4, xmm2
0000000142cd682f  0f58e5               addps    xmm4, xmm5
0000000142cd6832  420f112419           movups   xmmword ptr [rcx + r11], xmm4
0000000142cd6837  49ffc1               inc      r9
0000000142cd683a  4883c210             add      rdx, 0x10
0000000142cd683e  4883c120             add      rcx, 0x20
0000000142cd6842  4d3bc8               cmp      r9, r8
0000000142cd6845  0f8c05feffff         jl       0x142cd6650
0000000142cd684b  440f28bc2410060000   movaps   xmm15, xmmword ptr [rsp + 0x610]
0000000142cd6854  b001                 mov      al, 1
0000000142cd6856  488b8d00050000       mov      rcx, qword ptr [rbp + 0x500]
0000000142cd685d  4833cc               xor      rcx, rsp
0000000142cd6860  e8dbd49eff           call     0x1426c3d40
0000000142cd6865  4c8d9c24b0060000     lea      r11, [rsp + 0x6b0]
0000000142cd686d  498b7338             mov      rsi, qword ptr [r11 + 0x38]
0000000142cd6871  410f2873f0           movaps   xmm6, xmmword ptr [r11 - 0x10]
0000000142cd6876  410f287be0           movaps   xmm7, xmmword ptr [r11 - 0x20]
0000000142cd687b  450f2843d0           movaps   xmm8, xmmword ptr [r11 - 0x30]
0000000142cd6880  450f284bc0           movaps   xmm9, xmmword ptr [r11 - 0x40]
0000000142cd6885  450f2853b0           movaps   xmm10, xmmword ptr [r11 - 0x50]
0000000142cd688a  450f285ba0           movaps   xmm11, xmmword ptr [r11 - 0x60]
0000000142cd688f  450f286390           movaps   xmm12, xmmword ptr [r11 - 0x70]
0000000142cd6894  450f286b80           movaps   xmm13, xmmword ptr [r11 - 0x80]
0000000142cd6899  450f28b370ffffff     movaps   xmm14, xmmword ptr [r11 - 0x90]
0000000142cd68a1  498be3               mov      rsp, r11
0000000142cd68a4  415e                 pop      r14
0000000142cd68a6  5f                   pop      rdi
0000000142cd68a7  5d                   pop      rbp
0000000142cd68a8  c3                   ret      
0000000142cd68a9  32c0                 xor      al, al
0000000142cd68ab  eba9                 jmp      0x142cd6856
