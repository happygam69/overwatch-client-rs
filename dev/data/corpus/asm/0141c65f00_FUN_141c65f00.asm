; 0x141c65f00..0x141c65f5c linear .pdata disassembly
0000000141c65f00  4053                 push     rbx
0000000141c65f02  4883ec60             sub      rsp, 0x60
0000000141c65f06  0f1012               movups   xmm2, xmmword ptr [rdx]
0000000141c65f09  488bd9               mov      rbx, rcx
0000000141c65f0c  410f1020             movups   xmm4, xmmword ptr [r8]
0000000141c65f10  488d542420           lea      rdx, [rsp + 0x20]
0000000141c65f15  0f28c2               movaps   xmm0, xmm2
0000000141c65f18  0f29542440           movaps   xmmword ptr [rsp + 0x40], xmm2
0000000141c65f1d  0fc6c2d2             shufps   xmm0, xmm2, 0xd2
0000000141c65f21  0f28dc               movaps   xmm3, xmm4
0000000141c65f24  0fc6dcc9             shufps   xmm3, xmm4, 0xc9
0000000141c65f28  0f28cc               movaps   xmm1, xmm4
0000000141c65f2b  0f59d8               mulps    xmm3, xmm0
0000000141c65f2e  0f57c0               xorps    xmm0, xmm0
0000000141c65f31  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000141c65f35  0fc6ccd2             shufps   xmm1, xmm4, 0xd2
0000000141c65f39  0f59ca               mulps    xmm1, xmm2
0000000141c65f3c  0f29642430           movaps   xmmword ptr [rsp + 0x30], xmm4
0000000141c65f41  0f29442450           movaps   xmmword ptr [rsp + 0x50], xmm0
0000000141c65f46  0f5cd9               subps    xmm3, xmm1
0000000141c65f49  0f295c2420           movaps   xmmword ptr [rsp + 0x20], xmm3
0000000141c65f4e  e80d000000           call     0x141c65f60
0000000141c65f53  488bc3               mov      rax, rbx
0000000141c65f56  4883c460             add      rsp, 0x60
0000000141c65f5a  5b                   pop      rbx
0000000141c65f5b  c3                   ret      
