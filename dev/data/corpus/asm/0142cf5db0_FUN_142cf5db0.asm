; 0x142cf5db0..0x142cf602b linear .pdata disassembly
0000000142cf5db0  4055                 push     rbp
0000000142cf5db2  53                   push     rbx
0000000142cf5db3  56                   push     rsi
0000000142cf5db4  488dac24e0fdffff     lea      rbp, [rsp - 0x220]
0000000142cf5dbc  4881ec20030000       sub      rsp, 0x320
0000000142cf5dc3  0f29b42410030000     movaps   xmmword ptr [rsp + 0x310], xmm6
0000000142cf5dcb  488b056e01dd00       mov      rax, qword ptr [rip + 0xdd016e]
0000000142cf5dd2  4833c4               xor      rax, rsp
0000000142cf5dd5  488985f0010000       mov      qword ptr [rbp + 0x1f0], rax
0000000142cf5ddc  0f1031               movups   xmm6, xmmword ptr [rcx]
0000000142cf5ddf  488bda               mov      rbx, rdx
0000000142cf5de2  4963f0               movsxd   rsi, r8d
0000000142cf5de5  4585c0               test     r8d, r8d
0000000142cf5de8  7e32                 jle      0x142cf5e1c
0000000142cf5dea  83fe01               cmp      esi, 1
0000000142cf5ded  7535                 jne      0x142cf5e24
0000000142cf5def  0f101a               movups   xmm3, xmmword ptr [rdx]
0000000142cf5df2  0f59de               mulps    xmm3, xmm6
0000000142cf5df5  0f28cb               movaps   xmm1, xmm3
0000000142cf5df8  0fc6cb99             shufps   xmm1, xmm3, 0x99
0000000142cf5dfc  f30f58d9             addss    xmm3, xmm1
0000000142cf5e00  0f28c1               movaps   xmm0, xmm1
0000000142cf5e03  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cf5e07  f30f58d8             addss    xmm3, xmm0
0000000142cf5e0b  0fc6db00             shufps   xmm3, xmm3, 0
0000000142cf5e0f  0f5d1deaeb2800       minps    xmm3, xmmword ptr [rip + 0x28ebea]
0000000142cf5e16  0f591a               mulps    xmm3, xmmword ptr [rdx]
0000000142cf5e19  0f5cf3               subps    xmm6, xmm3
0000000142cf5e1c  0f28c6               movaps   xmm0, xmm6
0000000142cf5e1f  e9e5010000           jmp      0x142cf6009
0000000142cf5e24  4889bc2458030000     mov      qword ptr [rsp + 0x358], rdi
0000000142cf5e2c  488d4c2430           lea      rcx, [rsp + 0x30]
0000000142cf5e31  83fe08               cmp      esi, 8
0000000142cf5e34  0f8f8c000000         jg       0x142cf5ec6
0000000142cf5e3a  448bc6               mov      r8d, esi
0000000142cf5e3d  0f29742430           movaps   xmmword ptr [rsp + 0x30], xmm6
0000000142cf5e42  e809faffff           call     0x142cf5850
0000000142cf5e47  0f280db2eb2800       movaps   xmm1, xmmword ptr [rip + 0x28ebb2]
0000000142cf5e4e  0f29442430           movaps   xmmword ptr [rsp + 0x30], xmm0
0000000142cf5e53  0fc2c100             cmpeqps  xmm0, xmm1
0000000142cf5e57  0f50c0               movmskps eax, xmm0
0000000142cf5e5a  83f80f               cmp      eax, 0xf
0000000142cf5e5d  755d                 jne      0x142cf5ebc
0000000142cf5e5f  0f28c6               movaps   xmm0, xmm6
0000000142cf5e62  0fc2c100             cmpeqps  xmm0, xmm1
0000000142cf5e66  0f50c0               movmskps eax, xmm0
0000000142cf5e69  83f80f               cmp      eax, 0xf
0000000142cf5e6c  744e                 je       0x142cf5ebc
0000000142cf5e6e  488d4560             lea      rax, [rbp + 0x60]
0000000142cf5e72  48c7856801000010000000 mov      qword ptr [rbp + 0x168], 0x10
0000000142cf5e7d  48898560010000       mov      qword ptr [rbp + 0x160], rax
0000000142cf5e84  488d542440           lea      rdx, [rsp + 0x40]
0000000142cf5e89  488d4560             lea      rax, [rbp + 0x60]
0000000142cf5e8d  0f29742440           movaps   xmmword ptr [rsp + 0x40], xmm6
0000000142cf5e92  448bce               mov      r9d, esi
0000000142cf5e95  4889442420           mov      qword ptr [rsp + 0x20], rax
0000000142cf5e9a  4c8bc3               mov      r8, rbx
0000000142cf5e9d  488d4c2430           lea      rcx, [rsp + 0x30]
0000000142cf5ea2  e859fdffff           call     0x142cf5c00
0000000142cf5ea7  488b8d60010000       mov      rcx, qword ptr [rbp + 0x160]
0000000142cf5eae  488d4560             lea      rax, [rbp + 0x60]
0000000142cf5eb2  483bc8               cmp      rcx, rax
0000000142cf5eb5  7405                 je       0x142cf5ebc
0000000142cf5eb7  e84480fbff           call     0x142cadf00
0000000142cf5ebc  0f28442430           movaps   xmm0, xmmword ptr [rsp + 0x30]
0000000142cf5ec1  e93b010000           jmp      0x142cf6001
0000000142cf5ec6  488d442450           lea      rax, [rsp + 0x50]
0000000142cf5ecb  0f29bc2400030000     movaps   xmmword ptr [rsp + 0x300], xmm7
0000000142cf5ed3  48894550             mov      qword ptr [rbp + 0x50], rax
0000000142cf5ed7  488d542440           lea      rdx, [rsp + 0x40]
0000000142cf5edc  488d442450           lea      rax, [rsp + 0x50]
0000000142cf5ee1  48c7455810000000     mov      qword ptr [rbp + 0x58], 0x10
0000000142cf5ee9  448bce               mov      r9d, esi
0000000142cf5eec  4889442420           mov      qword ptr [rsp + 0x20], rax
0000000142cf5ef1  4c8bc3               mov      r8, rbx
0000000142cf5ef4  0f29742440           movaps   xmmword ptr [rsp + 0x40], xmm6
0000000142cf5ef9  33ff                 xor      edi, edi
0000000142cf5efb  e800fdffff           call     0x142cf5c00
0000000142cf5f00  84c0                 test     al, al
0000000142cf5f02  0f85d5000000         jne      0x142cf5fdd
0000000142cf5f08  4c8b4d50             mov      r9, qword ptr [rbp + 0x50]
0000000142cf5f0c  4c8d8570010000       lea      r8, [rbp + 0x170]
0000000142cf5f13  0f283de6ea2800       movaps   xmm7, xmmword ptr [rip + 0x28eae6]
0000000142cf5f1a  4c2bcb               sub      r9, rbx
0000000142cf5f1d  8bd7                 mov      edx, edi
0000000142cf5f1f  8bcf                 mov      ecx, edi
0000000142cf5f21  420f10040b           movups   xmm0, xmmword ptr [rbx + r9]
0000000142cf5f26  0fc2c700             cmpeqps  xmm0, xmm7
0000000142cf5f2a  0f50c0               movmskps eax, xmm0
0000000142cf5f2d  83f80f               cmp      eax, 0xf
0000000142cf5f30  741a                 je       0x142cf5f4c
0000000142cf5f32  4883f908             cmp      rcx, 8
0000000142cf5f36  0f8da1000000         jge      0x142cf5fdd
0000000142cf5f3c  0f1003               movups   xmm0, xmmword ptr [rbx]
0000000142cf5f3f  ffc7                 inc      edi
0000000142cf5f41  48ffc1               inc      rcx
0000000142cf5f44  410f1100             movups   xmmword ptr [r8], xmm0
0000000142cf5f48  4983c010             add      r8, 0x10
0000000142cf5f4c  48ffc2               inc      rdx
0000000142cf5f4f  4883c310             add      rbx, 0x10
0000000142cf5f53  483bd6               cmp      rdx, rsi
0000000142cf5f56  7cc9                 jl       0x142cf5f21
0000000142cf5f58  448bc7               mov      r8d, edi
0000000142cf5f5b  0f29742440           movaps   xmmword ptr [rsp + 0x40], xmm6
0000000142cf5f60  488d9570010000       lea      rdx, [rbp + 0x170]
0000000142cf5f67  488d4c2440           lea      rcx, [rsp + 0x40]
0000000142cf5f6c  e8dff8ffff           call     0x142cf5850
0000000142cf5f71  0f28642430           movaps   xmm4, xmmword ptr [rsp + 0x30]
0000000142cf5f76  0f28f0               movaps   xmm6, xmm0
0000000142cf5f79  0fc2c700             cmpeqps  xmm0, xmm7
0000000142cf5f7d  0f50c0               movmskps eax, xmm0
0000000142cf5f80  83f80f               cmp      eax, 0xf
0000000142cf5f83  7453                 je       0x142cf5fd8
0000000142cf5f85  0f281dc4728f00       movaps   xmm3, xmmword ptr [rip + 0x8f72c4]
0000000142cf5f8c  0f28d4               movaps   xmm2, xmm4
0000000142cf5f8f  0f59d4               mulps    xmm2, xmm4
0000000142cf5f92  0f59de               mulps    xmm3, xmm6
0000000142cf5f95  0f59db               mulps    xmm3, xmm3
0000000142cf5f98  0f28cb               movaps   xmm1, xmm3
0000000142cf5f9b  0fc6cb99             shufps   xmm1, xmm3, 0x99
0000000142cf5f9f  f30f58d9             addss    xmm3, xmm1
0000000142cf5fa3  0f28c1               movaps   xmm0, xmm1
0000000142cf5fa6  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cf5faa  0f28ca               movaps   xmm1, xmm2
0000000142cf5fad  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cf5fb1  f30f58d1             addss    xmm2, xmm1
0000000142cf5fb5  f30f58d8             addss    xmm3, xmm0
0000000142cf5fb9  0f28c1               movaps   xmm0, xmm1
0000000142cf5fbc  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cf5fc0  f30f58d0             addss    xmm2, xmm0
0000000142cf5fc4  0fc6db00             shufps   xmm3, xmm3, 0
0000000142cf5fc8  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cf5fcc  0fc2d301             cmpltps  xmm2, xmm3
0000000142cf5fd0  0f50c2               movmskps eax, xmm2
0000000142cf5fd3  83f80f               cmp      eax, 0xf
0000000142cf5fd6  750a                 jne      0x142cf5fe2
0000000142cf5fd8  0f28f4               movaps   xmm6, xmm4
0000000142cf5fdb  eb05                 jmp      0x142cf5fe2
0000000142cf5fdd  0f28742430           movaps   xmm6, xmmword ptr [rsp + 0x30]
0000000142cf5fe2  0f28bc2400030000     movaps   xmm7, xmmword ptr [rsp + 0x300]
0000000142cf5fea  488d442450           lea      rax, [rsp + 0x50]
0000000142cf5fef  48394550             cmp      qword ptr [rbp + 0x50], rax
0000000142cf5ff3  7409                 je       0x142cf5ffe
0000000142cf5ff5  488b4d50             mov      rcx, qword ptr [rbp + 0x50]
0000000142cf5ff9  e8027ffbff           call     0x142cadf00
0000000142cf5ffe  0f28c6               movaps   xmm0, xmm6
0000000142cf6001  488bbc2458030000     mov      rdi, qword ptr [rsp + 0x358]
0000000142cf6009  488b8df0010000       mov      rcx, qword ptr [rbp + 0x1f0]
0000000142cf6010  4833cc               xor      rcx, rsp
0000000142cf6013  e828dd9cff           call     0x1426c3d40
0000000142cf6018  0f28b42410030000     movaps   xmm6, xmmword ptr [rsp + 0x310]
0000000142cf6020  4881c420030000       add      rsp, 0x320
0000000142cf6027  5e                   pop      rsi
0000000142cf6028  5b                   pop      rbx
0000000142cf6029  5d                   pop      rbp
0000000142cf602a  c3                   ret      
