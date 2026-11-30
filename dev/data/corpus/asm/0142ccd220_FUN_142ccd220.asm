; 0x142ccd220..0x142ccd322 linear .pdata disassembly
0000000142ccd220  4883ec18             sub      rsp, 0x18
0000000142ccd224  410f105010           movups   xmm2, xmmword ptr [r8 + 0x10]
0000000142ccd229  0f1021               movups   xmm4, xmmword ptr [rcx]
0000000142ccd22c  0f28da               movaps   xmm3, xmm2
0000000142ccd22f  0f28cc               movaps   xmm1, xmm4
0000000142ccd232  0fc6dac9             shufps   xmm3, xmm2, 0xc9
0000000142ccd236  0fc6ccc9             shufps   xmm1, xmm4, 0xc9
0000000142ccd23a  0f28c3               movaps   xmm0, xmm3
0000000142ccd23d  0f59c4               mulps    xmm0, xmm4
0000000142ccd240  0f59ca               mulps    xmm1, xmm2
0000000142ccd243  0f293424             movaps   xmmword ptr [rsp], xmm6
0000000142ccd247  410f1031             movups   xmm6, xmmword ptr [r9]
0000000142ccd24b  0f5cc8               subps    xmm1, xmm0
0000000142ccd24e  0f28c2               movaps   xmm0, xmm2
0000000142ccd251  0fc6c2ff             shufps   xmm0, xmm2, 0xff
0000000142ccd255  0f59c4               mulps    xmm0, xmm4
0000000142ccd258  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ccd25c  0f58c1               addps    xmm0, xmm1
0000000142ccd25f  0f28ce               movaps   xmm1, xmm6
0000000142ccd262  0f28e8               movaps   xmm5, xmm0
0000000142ccd265  0fc6e8c9             shufps   xmm5, xmm0, 0xc9
0000000142ccd269  0f59ea               mulps    xmm5, xmm2
0000000142ccd26c  0f59c3               mulps    xmm0, xmm3
0000000142ccd26f  f30f105910           movss    xmm3, dword ptr [rcx + 0x10]
0000000142ccd274  0f5ce8               subps    xmm5, xmm0
0000000142ccd277  0fc6edc9             shufps   xmm5, xmm5, 0xc9
0000000142ccd27b  0f58ed               addps    xmm5, xmm5
0000000142ccd27e  0f58ec               addps    xmm5, xmm4
0000000142ccd281  410f5828             addps    xmm5, xmmword ptr [r8]
0000000142ccd285  0f59cd               mulps    xmm1, xmm5
0000000142ccd288  0f28e1               movaps   xmm4, xmm1
0000000142ccd28b  0f28c1               movaps   xmm0, xmm1
0000000142ccd28e  0fc6e155             shufps   xmm4, xmm1, 0x55
0000000142ccd292  0fc6c100             shufps   xmm0, xmm1, 0
0000000142ccd296  0f58e0               addps    xmm4, xmm0
0000000142ccd299  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142ccd29d  0f58e1               addps    xmm4, xmm1
0000000142ccd2a0  f30f5c642440         subss    xmm4, dword ptr [rsp + 0x40]
0000000142ccd2a6  0f2fe3               comiss   xmm4, xmm3
0000000142ccd2a9  7361                 jae      0x142ccd30c
0000000142ccd2ab  0f28cb               movaps   xmm1, xmm3
0000000142ccd2ae  0f28d3               movaps   xmm2, xmm3
0000000142ccd2b1  f30f58cb             addss    xmm1, xmm3
0000000142ccd2b5  f30f591d433d2b00     mulss    xmm3, dword ptr [rip + 0x2b3d43]
0000000142ccd2bd  f30f5cd4             subss    xmm2, xmm4
0000000142ccd2c1  f30f5dd1             minss    xmm2, xmm1
0000000142ccd2c5  f30f5cca             subss    xmm1, xmm2
0000000142ccd2c9  f30f5cda             subss    xmm3, xmm2
0000000142ccd2cd  0f28c1               movaps   xmm0, xmm1
0000000142ccd2d0  f30f590548782b00     mulss    xmm0, dword ptr [rip + 0x2b7848]
0000000142ccd2d8  f30f59c1             mulss    xmm0, xmm1
0000000142ccd2dc  f30f5ec3             divss    xmm0, xmm3
0000000142ccd2e0  f30f59da             mulss    xmm3, xmm2
0000000142ccd2e4  f30f5915340d4500     mulss    xmm2, dword ptr [rip + 0x450d34]
0000000142ccd2ec  0f28c8               movaps   xmm1, xmm0
0000000142ccd2ef  0fc6c900             shufps   xmm1, xmm1, 0
0000000142ccd2f3  0f59ce               mulps    xmm1, xmm6
0000000142ccd2f6  f30f59da             mulss    xmm3, xmm2
0000000142ccd2fa  0f5ce9               subps    xmm5, xmm1
0000000142ccd2fd  0f28c3               movaps   xmm0, xmm3
0000000142ccd300  0f112a               movups   xmmword ptr [rdx], xmm5
0000000142ccd303  0f283424             movaps   xmm6, xmmword ptr [rsp]
0000000142ccd307  4883c418             add      rsp, 0x18
0000000142ccd30b  c3                   ret      
0000000142ccd30c  0f2805ed762b00       movaps   xmm0, xmmword ptr [rip + 0x2b76ed]
0000000142ccd313  0f283424             movaps   xmm6, xmmword ptr [rsp]
0000000142ccd317  0f1102               movups   xmmword ptr [rdx], xmm0
0000000142ccd31a  0f57c0               xorps    xmm0, xmm0
0000000142ccd31d  4883c418             add      rsp, 0x18
0000000142ccd321  c3                   ret      
