; 0x142cd56e0..0x142cd589a linear .pdata disassembly
0000000142cd56e0  4883ec28             sub      rsp, 0x28
0000000142cd56e4  0f280da5db3a00       movaps   xmm1, xmmword ptr [rip + 0x3adba5]
0000000142cd56eb  0f29742410           movaps   xmmword ptr [rsp + 0x10], xmm6
0000000142cd56f0  0f1031               movups   xmm6, xmmword ptr [rcx]
0000000142cd56f3  0f28c6               movaps   xmm0, xmm6
0000000142cd56f6  440f290424           movaps   xmmword ptr [rsp], xmm8
0000000142cd56fb  0f54c1               andps    xmm0, xmm1
0000000142cd56fe  0fc2c100             cmpeqps  xmm0, xmm1
0000000142cd5702  0f50c0               movmskps eax, xmm0
0000000142cd5705  a807                 test     al, 7
0000000142cd5707  0f857c010000         jne      0x142cd5889
0000000142cd570d  0f1012               movups   xmm2, xmmword ptr [rdx]
0000000142cd5710  0f28c2               movaps   xmm0, xmm2
0000000142cd5713  0f54c1               andps    xmm0, xmm1
0000000142cd5716  0fc2c100             cmpeqps  xmm0, xmm1
0000000142cd571a  0f50c0               movmskps eax, xmm0
0000000142cd571d  a807                 test     al, 7
0000000142cd571f  0f8564010000         jne      0x142cd5889
0000000142cd5725  410f1028             movups   xmm5, xmmword ptr [r8]
0000000142cd5729  0f28c5               movaps   xmm0, xmm5
0000000142cd572c  0f54c1               andps    xmm0, xmm1
0000000142cd572f  0fc2c100             cmpeqps  xmm0, xmm1
0000000142cd5733  0f50c0               movmskps eax, xmm0
0000000142cd5736  a807                 test     al, 7
0000000142cd5738  0f854b010000         jne      0x142cd5889
0000000142cd573e  f30f101da2ea2a00     movss    xmm3, dword ptr [rip + 0x2aeaa2]
0000000142cd5746  0f28ce               movaps   xmm1, xmm6
0000000142cd5749  0f5fca               maxps    xmm1, xmm2
0000000142cd574c  0f28c6               movaps   xmm0, xmm6
0000000142cd574f  0f5dc2               minps    xmm0, xmm2
0000000142cd5752  0f5fcd               maxps    xmm1, xmm5
0000000142cd5755  0f5dc5               minps    xmm0, xmm5
0000000142cd5758  0f5cc8               subps    xmm1, xmm0
0000000142cd575b  0f2fcb               comiss   xmm1, xmm3
0000000142cd575e  0f8725010000         ja       0x142cd5889
0000000142cd5764  0f28c1               movaps   xmm0, xmm1
0000000142cd5767  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cd576b  0f2fc3               comiss   xmm0, xmm3
0000000142cd576e  0f8715010000         ja       0x142cd5889
0000000142cd5774  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142cd5778  0f2fcb               comiss   xmm1, xmm3
0000000142cd577b  0f8708010000         ja       0x142cd5889
0000000142cd5781  440f28c2             movaps   xmm8, xmm2
0000000142cd5785  0f28e5               movaps   xmm4, xmm5
0000000142cd5788  0f5ce2               subps    xmm4, xmm2
0000000142cd578b  0f28de               movaps   xmm3, xmm6
0000000142cd578e  440f5cc6             subps    xmm8, xmm6
0000000142cd5792  0f5cdd               subps    xmm3, xmm5
0000000142cd5795  410f28d0             movaps   xmm2, xmm8
0000000142cd5799  410f59d0             mulps    xmm2, xmm8
0000000142cd579d  0f28ca               movaps   xmm1, xmm2
0000000142cd57a0  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cd57a4  f30f58d1             addss    xmm2, xmm1
0000000142cd57a8  0f28c1               movaps   xmm0, xmm1
0000000142cd57ab  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cd57af  f30f58d0             addss    xmm2, xmm0
0000000142cd57b3  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cd57b7  0fc2152178910001     cmpltps  xmm2, xmmword ptr [rip + 0x917821]
0000000142cd57bf  0f50c2               movmskps eax, xmm2
0000000142cd57c2  83f80f               cmp      eax, 0xf
0000000142cd57c5  0f84be000000         je       0x142cd5889
0000000142cd57cb  0f59e4               mulps    xmm4, xmm4
0000000142cd57ce  0f28cc               movaps   xmm1, xmm4
0000000142cd57d1  0fc6cc99             shufps   xmm1, xmm4, 0x99
0000000142cd57d5  f30f58e1             addss    xmm4, xmm1
0000000142cd57d9  0f28c1               movaps   xmm0, xmm1
0000000142cd57dc  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cd57e0  f30f58e0             addss    xmm4, xmm0
0000000142cd57e4  0fc6e400             shufps   xmm4, xmm4, 0
0000000142cd57e8  0fc225f077910001     cmpltps  xmm4, xmmword ptr [rip + 0x9177f0]
0000000142cd57f0  0f50c4               movmskps eax, xmm4
0000000142cd57f3  83f80f               cmp      eax, 0xf
0000000142cd57f6  0f848d000000         je       0x142cd5889
0000000142cd57fc  0f59db               mulps    xmm3, xmm3
0000000142cd57ff  0f28cb               movaps   xmm1, xmm3
0000000142cd5802  0fc6cb99             shufps   xmm1, xmm3, 0x99
0000000142cd5806  f30f58d9             addss    xmm3, xmm1
0000000142cd580a  0f28c1               movaps   xmm0, xmm1
0000000142cd580d  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cd5811  f30f58d8             addss    xmm3, xmm0
0000000142cd5815  0fc6db00             shufps   xmm3, xmm3, 0
0000000142cd5819  0fc21dbf77910001     cmpltps  xmm3, xmmword ptr [rip + 0x9177bf]
0000000142cd5821  0f50c3               movmskps eax, xmm3
0000000142cd5824  83f80f               cmp      eax, 0xf
0000000142cd5827  7460                 je       0x142cd5889
0000000142cd5829  0f5cee               subps    xmm5, xmm6
0000000142cd582c  410f28c0             movaps   xmm0, xmm8
0000000142cd5830  410fc6c0c9           shufps   xmm0, xmm8, 0xc9
0000000142cd5835  0f59c5               mulps    xmm0, xmm5
0000000142cd5838  0fc6edc9             shufps   xmm5, xmm5, 0xc9
0000000142cd583c  410f59e8             mulps    xmm5, xmm8
0000000142cd5840  0f5ce8               subps    xmm5, xmm0
0000000142cd5843  0fc6edc9             shufps   xmm5, xmm5, 0xc9
0000000142cd5847  0f59ed               mulps    xmm5, xmm5
0000000142cd584a  0f28cd               movaps   xmm1, xmm5
0000000142cd584d  0fc6cd99             shufps   xmm1, xmm5, 0x99
0000000142cd5851  f30f58e9             addss    xmm5, xmm1
0000000142cd5855  0f28c1               movaps   xmm0, xmm1
0000000142cd5858  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cd585c  f30f58e8             addss    xmm5, xmm0
0000000142cd5860  f30f51ed             sqrtss   xmm5, xmm5
0000000142cd5864  0fc6ed00             shufps   xmm5, xmm5, 0
0000000142cd5868  0fc22d8077910001     cmpltps  xmm5, xmmword ptr [rip + 0x917780]
0000000142cd5870  0f50c5               movmskps eax, xmm5
0000000142cd5873  83f80f               cmp      eax, 0xf
0000000142cd5876  7411                 je       0x142cd5889
0000000142cd5878  32c0                 xor      al, al
0000000142cd587a  0f28742410           movaps   xmm6, xmmword ptr [rsp + 0x10]
0000000142cd587f  440f280424           movaps   xmm8, xmmword ptr [rsp]
0000000142cd5884  4883c428             add      rsp, 0x28
0000000142cd5888  c3                   ret      
0000000142cd5889  0f28742410           movaps   xmm6, xmmword ptr [rsp + 0x10]
0000000142cd588e  b001                 mov      al, 1
0000000142cd5890  440f280424           movaps   xmm8, xmmword ptr [rsp]
0000000142cd5895  4883c428             add      rsp, 0x28
0000000142cd5899  c3                   ret      
