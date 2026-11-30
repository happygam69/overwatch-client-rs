; 0x142cd4bc0..0x142cd4d90 linear .pdata disassembly
0000000142cd4bc0  4056                 push     rsi
0000000142cd4bc2  4883ec70             sub      rsp, 0x70
0000000142cd4bc6  488b057313df00       mov      rax, qword ptr [rip + 0xdf1373]
0000000142cd4bcd  4833c4               xor      rax, rsp
0000000142cd4bd0  4889442460           mov      qword ptr [rsp + 0x60], rax
0000000142cd4bd5  410f105810           movups   xmm3, xmmword ptr [r8 + 0x10]
0000000142cd4bda  488bf2               mov      rsi, rdx
0000000142cd4bdd  0f28c3               movaps   xmm0, xmm3
0000000142cd4be0  0f59c3               mulps    xmm0, xmm3
0000000142cd4be3  0f28c8               movaps   xmm1, xmm0
0000000142cd4be6  0fc6c8b1             shufps   xmm1, xmm0, 0xb1
0000000142cd4bea  0f58c8               addps    xmm1, xmm0
0000000142cd4bed  410f1000             movups   xmm0, xmmword ptr [r8]
0000000142cd4bf1  0fc2411000           cmpeqps  xmm0, xmmword ptr [rcx + 0x10]
0000000142cd4bf6  0f50c0               movmskps eax, xmm0
0000000142cd4bf9  0f28d1               movaps   xmm2, xmm1
0000000142cd4bfc  83e007               and      eax, 7
0000000142cd4bff  0fc6d14e             shufps   xmm2, xmm1, 0x4e
0000000142cd4c03  0f58d1               addps    xmm2, xmm1
0000000142cd4c06  f30f100dd65e2a00     movss    xmm1, dword ptr [rip + 0x2a5ed6]
0000000142cd4c0e  f30f51d2             sqrtss   xmm2, xmm2
0000000142cd4c12  f30f5eca             divss    xmm1, xmm2
0000000142cd4c16  0fc6c900             shufps   xmm1, xmm1, 0
0000000142cd4c1a  0f59cb               mulps    xmm1, xmm3
0000000142cd4c1d  3c07                 cmp      al, 7
0000000142cd4c1f  7526                 jne      0x142cd4c47
0000000142cd4c21  0f1011               movups   xmm2, xmmword ptr [rcx]
0000000142cd4c24  0f28c2               movaps   xmm0, xmm2
0000000142cd4c27  0fc2c300             cmpeqps  xmm0, xmm3
0000000142cd4c2b  0f50c0               movmskps eax, xmm0
0000000142cd4c2e  83f80f               cmp      eax, 0xf
0000000142cd4c31  0f8446010000         je       0x142cd4d7d
0000000142cd4c37  0fc2d100             cmpeqps  xmm2, xmm1
0000000142cd4c3b  0f50c2               movmskps eax, xmm2
0000000142cd4c3e  83f80f               cmp      eax, 0xf
0000000142cd4c41  0f8436010000         je       0x142cd4d7d
0000000142cd4c47  660f6f2da1ff3c00     movdqa   xmm5, xmmword ptr [rip + 0x3cffa1]
0000000142cd4c4f  8b4124               mov      eax, dword ptr [rcx + 0x24]
0000000142cd4c52  0f1109               movups   xmmword ptr [rcx], xmm1
0000000142cd4c55  410f1000             movups   xmm0, xmmword ptr [r8]
0000000142cd4c59  0f114110             movups   xmmword ptr [rcx + 0x10], xmm0
0000000142cd4c5d  410f105810           movups   xmm3, xmmword ptr [r8 + 0x10]
0000000142cd4c62  0f28e3               movaps   xmm4, xmm3
0000000142cd4c65  0f58e3               addps    xmm4, xmm3
0000000142cd4c68  0f28d4               movaps   xmm2, xmm4
0000000142cd4c6b  0f28cc               movaps   xmm1, xmm4
0000000142cd4c6e  0f59d3               mulps    xmm2, xmm3
0000000142cd4c71  0fc6cce6             shufps   xmm1, xmm4, 0xe6
0000000142cd4c75  0fc6e4c9             shufps   xmm4, xmm4, 0xc9
0000000142cd4c79  0f28c2               movaps   xmm0, xmm2
0000000142cd4c7c  0fc6c2c1             shufps   xmm0, xmm2, 0xc1
0000000142cd4c80  0f5405b9fe3c00       andps    xmm0, xmmword ptr [rip + 0x3cfeb9]
0000000142cd4c87  0fc6d2da             shufps   xmm2, xmm2, 0xda
0000000142cd4c8b  0f5ce8               subps    xmm5, xmm0
0000000142cd4c8e  0f5415abfe3c00       andps    xmm2, xmmword ptr [rip + 0x3cfeab]
0000000142cd4c95  0f28c3               movaps   xmm0, xmm3
0000000142cd4c98  0fc6c3d0             shufps   xmm0, xmm3, 0xd0
0000000142cd4c9c  0f59c8               mulps    xmm1, xmm0
0000000142cd4c9f  0fc6dbff             shufps   xmm3, xmm3, 0xff
0000000142cd4ca3  0f5cea               subps    xmm5, xmm2
0000000142cd4ca6  0f59e3               mulps    xmm4, xmm3
0000000142cd4ca9  0f28c5               movaps   xmm0, xmm5
0000000142cd4cac  0f28dc               movaps   xmm3, xmm4
0000000142cd4caf  0f58d9               addps    xmm3, xmm1
0000000142cd4cb2  0f5ccc               subps    xmm1, xmm4
0000000142cd4cb5  0f28d3               movaps   xmm2, xmm3
0000000142cd4cb8  0fc6d9a0             shufps   xmm3, xmm1, 0xa0
0000000142cd4cbc  0fc6d149             shufps   xmm2, xmm1, 0x49
0000000142cd4cc0  0f28cd               movaps   xmm1, xmm5
0000000142cd4cc3  0fc6d278             shufps   xmm2, xmm2, 0x78
0000000142cd4cc7  0fc6c24c             shufps   xmm0, xmm2, 0x4c
0000000142cd4ccb  0fc6c078             shufps   xmm0, xmm0, 0x78
0000000142cd4ccf  0fc6caed             shufps   xmm1, xmm2, 0xed
0000000142cd4cd3  0fc6db88             shufps   xmm3, xmm3, 0x88
0000000142cd4cd7  0f29442420           movaps   xmmword ptr [rsp + 0x20], xmm0
0000000142cd4cdc  410f1000             movups   xmm0, xmmword ptr [r8]
0000000142cd4ce0  0fc6c972             shufps   xmm1, xmm1, 0x72
0000000142cd4ce4  0fc6dde4             shufps   xmm3, xmm5, 0xe4
0000000142cd4ce8  0f29442450           movaps   xmmword ptr [rsp + 0x50], xmm0
0000000142cd4ced  0f294c2430           movaps   xmmword ptr [rsp + 0x30], xmm1
0000000142cd4cf2  0f295c2440           movaps   xmmword ptr [rsp + 0x40], xmm3
0000000142cd4cf7  83f8ff               cmp      eax, -1
0000000142cd4cfa  0f8476000000         je       0x142cd4d76
0000000142cd4d00  48899c2490000000     mov      qword ptr [rsp + 0x90], rbx
0000000142cd4d08  4889bc2498000000     mov      qword ptr [rsp + 0x98], rdi
0000000142cd4d10  488b9eb8020000       mov      rbx, qword ptr [rsi + 0x2b8]
0000000142cd4d17  4c8d442420           lea      r8, [rsp + 0x20]
0000000142cd4d1c  4898                 cdqe     
0000000142cd4d1e  488bd6               mov      rdx, rsi
0000000142cd4d21  488d3c40             lea      rdi, [rax + rax*2]
0000000142cd4d25  48c1e706             shl      rdi, 6
0000000142cd4d29  4803df               add      rbx, rdi
0000000142cd4d2c  488bcb               mov      rcx, rbx
0000000142cd4d2f  e8fc42feff           call     0x142cb9030
0000000142cd4d34  8b93a4000000         mov      edx, dword ptr [rbx + 0xa4]
0000000142cd4d3a  83faff               cmp      edx, -1
0000000142cd4d3d  7417                 je       0x142cd4d56
0000000142cd4d3f  f30f109b88000000     movss    xmm3, dword ptr [rbx + 0x88]
0000000142cd4d47  488d8eb0010000       lea      rcx, [rsi + 0x1b0]
0000000142cd4d4e  4c8bc3               mov      r8, rbx
0000000142cd4d51  e87ae50100           call     0x142cf32d0
0000000142cd4d56  488b86b8020000       mov      rax, qword ptr [rsi + 0x2b8]
0000000142cd4d5d  8b443854             mov      eax, dword ptr [rax + rdi + 0x54]
0000000142cd4d61  83f8ff               cmp      eax, -1
0000000142cd4d64  75aa                 jne      0x142cd4d10
0000000142cd4d66  488bbc2498000000     mov      rdi, qword ptr [rsp + 0x98]
0000000142cd4d6e  488b9c2490000000     mov      rbx, qword ptr [rsp + 0x90]
0000000142cd4d76  c6869001000001       mov      byte ptr [rsi + 0x190], 1
0000000142cd4d7d  488b4c2460           mov      rcx, qword ptr [rsp + 0x60]
0000000142cd4d82  4833cc               xor      rcx, rsp
0000000142cd4d85  e8b6ef9eff           call     0x1426c3d40
0000000142cd4d8a  4883c470             add      rsp, 0x70
0000000142cd4d8e  5e                   pop      rsi
0000000142cd4d8f  c3                   ret      
