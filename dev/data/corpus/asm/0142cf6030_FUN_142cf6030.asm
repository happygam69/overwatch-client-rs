; 0x142cf6030..0x142cf6128 linear .pdata disassembly
0000000142cf6030  4883ec28             sub      rsp, 0x28
0000000142cf6034  0f105150             movups   xmm2, xmmword ptr [rcx + 0x50]
0000000142cf6038  0f293c24             movaps   xmmword ptr [rsp], xmm7
0000000142cf603c  0f28c2               movaps   xmm0, xmm2
0000000142cf603f  0f103a               movups   xmm7, xmmword ptr [rdx]
0000000142cf6042  0fc2c701             cmpltps  xmm0, xmm7
0000000142cf6046  0f50c0               movmskps eax, xmm0
0000000142cf6049  83f80f               cmp      eax, 0xf
0000000142cf604c  0f85cd000000         jne      0x142cf611f
0000000142cf6052  0f280dc74c3700       movaps   xmm1, xmmword ptr [rip + 0x374cc7]
0000000142cf6059  660f6f059fae5800     movdqa   xmm0, xmmword ptr [rip + 0x58ae9f]
0000000142cf6061  0f5cca               subps    xmm1, xmm2
0000000142cf6064  0fc2c101             cmpltps  xmm0, xmm1
0000000142cf6068  0f50c0               movmskps eax, xmm0
0000000142cf606b  83f80f               cmp      eax, 0xf
0000000142cf606e  0f85ab000000         jne      0x142cf611f
0000000142cf6074  0f106140             movups   xmm4, xmmword ptr [rcx + 0x40]
0000000142cf6078  0f105910             movups   xmm3, xmmword ptr [rcx + 0x10]
0000000142cf607c  0f28c4               movaps   xmm0, xmm4
0000000142cf607f  0f59c3               mulps    xmm0, xmm3
0000000142cf6082  0f29742410           movaps   xmmword ptr [rsp + 0x10], xmm6
0000000142cf6087  0f28f7               movaps   xmm6, xmm7
0000000142cf608a  0f5cf2               subps    xmm6, xmm2
0000000142cf608d  0f5ef1               divps    xmm6, xmm1
0000000142cf6090  0f1009               movups   xmm1, xmmword ptr [rcx]
0000000142cf6093  0f5c4930             subps    xmm1, xmmword ptr [rcx + 0x30]
0000000142cf6097  0f59ce               mulps    xmm1, xmm6
0000000142cf609a  0f584930             addps    xmm1, xmmword ptr [rcx + 0x30]
0000000142cf609e  0f114930             movups   xmmword ptr [rcx + 0x30], xmm1
0000000142cf60a2  0f28c8               movaps   xmm1, xmm0
0000000142cf60a5  0f281554e92800       movaps   xmm2, xmmword ptr [rip + 0x28e954]
0000000142cf60ac  0fc6c8b1             shufps   xmm1, xmm0, 0xb1
0000000142cf60b0  0f58c8               addps    xmm1, xmm0
0000000142cf60b3  0f117950             movups   xmmword ptr [rcx + 0x50], xmm7
0000000142cf60b7  0f28c1               movaps   xmm0, xmm1
0000000142cf60ba  0fc6c14e             shufps   xmm0, xmm1, 0x4e
0000000142cf60be  0f58c1               addps    xmm0, xmm1
0000000142cf60c1  0fc2d001             cmpltps  xmm2, xmm0
0000000142cf60c5  660f6f05d3b62800     movdqa   xmm0, xmmword ptr [rip + 0x28b6d3]
0000000142cf60cd  0f28ea               movaps   xmm5, xmm2
0000000142cf60d0  0f54d3               andps    xmm2, xmm3
0000000142cf60d3  0f57c3               xorps    xmm0, xmm3
0000000142cf60d6  0f55e8               andnps   xmm5, xmm0
0000000142cf60d9  0f56ea               orps     xmm5, xmm2
0000000142cf60dc  0f5cec               subps    xmm5, xmm4
0000000142cf60df  0f59ee               mulps    xmm5, xmm6
0000000142cf60e2  0f28742410           movaps   xmm6, xmmword ptr [rsp + 0x10]
0000000142cf60e7  0f58ec               addps    xmm5, xmm4
0000000142cf60ea  0f28c5               movaps   xmm0, xmm5
0000000142cf60ed  0f59c5               mulps    xmm0, xmm5
0000000142cf60f0  0f28c8               movaps   xmm1, xmm0
0000000142cf60f3  0fc6c8b1             shufps   xmm1, xmm0, 0xb1
0000000142cf60f7  0f58c8               addps    xmm1, xmm0
0000000142cf60fa  0f28d1               movaps   xmm2, xmm1
0000000142cf60fd  0fc6d14e             shufps   xmm2, xmm1, 0x4e
0000000142cf6101  0f58d1               addps    xmm2, xmm1
0000000142cf6104  f30f100dd8492800     movss    xmm1, dword ptr [rip + 0x2849d8]
0000000142cf610c  f30f51d2             sqrtss   xmm2, xmm2
0000000142cf6110  f30f5eca             divss    xmm1, xmm2
0000000142cf6114  0fc6c900             shufps   xmm1, xmm1, 0
0000000142cf6118  0f59cd               mulps    xmm1, xmm5
0000000142cf611b  0f114940             movups   xmmword ptr [rcx + 0x40], xmm1
0000000142cf611f  0f283c24             movaps   xmm7, xmmword ptr [rsp]
0000000142cf6123  4883c428             add      rsp, 0x28
0000000142cf6127  c3                   ret      
