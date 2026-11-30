; 0x140ca7c30..0x140ca7cf2 linear .pdata disassembly
0000000140ca7c30  4053                 push     rbx
0000000140ca7c32  4883ec20             sub      rsp, 0x20
0000000140ca7c36  488bd9               mov      rbx, rcx
0000000140ca7c39  e842caffff           call     0x140ca4680
0000000140ca7c3e  f30f10437c           movss    xmm0, dword ptr [rbx + 0x7c]
0000000140ca7c43  f30f590579864602     mulss    xmm0, dword ptr [rip + 0x2468679]
0000000140ca7c4b  66c783300100000101   mov      word ptr [rbx + 0x130], 0x101
0000000140ca7c54  c783340100000000803f mov      dword ptr [rbx + 0x134], 0x3f800000
0000000140ca7c5e  c783380100000000803f mov      dword ptr [rbx + 0x138], 0x3f800000
0000000140ca7c68  f30f588380000000     addss    xmm0, dword ptr [rbx + 0x80]
0000000140ca7c70  c7833c0100000000803f mov      dword ptr [rbx + 0x13c], 0x3f800000
0000000140ca7c7a  c783400100000000803f mov      dword ptr [rbx + 0x140], 0x3f800000
0000000140ca7c84  c7834801000000401cc6 mov      dword ptr [rbx + 0x148], 0xc61c4000
0000000140ca7c8e  c7834c01000000401c46 mov      dword ptr [rbx + 0x14c], 0x461c4000
0000000140ca7c98  0f28d0               movaps   xmm2, xmm0
0000000140ca7c9b  c7835401000000401cc6 mov      dword ptr [rbx + 0x154], 0xc61c4000
0000000140ca7ca5  f30f104378           movss    xmm0, dword ptr [rbx + 0x78]
0000000140ca7caa  f30f5fc2             maxss    xmm0, xmm2
0000000140ca7cae  c7835801000000401c46 mov      dword ptr [rbx + 0x158], 0x461c4000
0000000140ca7cb8  f30f114378           movss    dword ptr [rbx + 0x78], xmm0
0000000140ca7cbd  f30f108388000000     movss    xmm0, dword ptr [rbx + 0x88]
0000000140ca7cc5  f30f5905f7854602     mulss    xmm0, dword ptr [rip + 0x24685f7]
0000000140ca7ccd  f30f58838c000000     addss    xmm0, dword ptr [rbx + 0x8c]
0000000140ca7cd5  0f28d0               movaps   xmm2, xmm0
0000000140ca7cd8  f30f108384000000     movss    xmm0, dword ptr [rbx + 0x84]
0000000140ca7ce0  f30f5fc2             maxss    xmm0, xmm2
0000000140ca7ce4  f30f118384000000     movss    dword ptr [rbx + 0x84], xmm0
0000000140ca7cec  4883c420             add      rsp, 0x20
0000000140ca7cf0  5b                   pop      rbx
0000000140ca7cf1  c3                   ret      
