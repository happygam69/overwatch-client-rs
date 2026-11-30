; 0x140cc1240..0x140cc143e linear .pdata disassembly
0000000140cc1240  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140cc1245  57                   push     rdi
0000000140cc1246  4883ec70             sub      rsp, 0x70
0000000140cc124a  0f108100150000       movups   xmm0, xmmword ptr [rcx + 0x1500]
0000000140cc1251  488d99d0100000       lea      rbx, [rcx + 0x10d0]
0000000140cc1258  488bf9               mov      rdi, rcx
0000000140cc125b  0f29742460           movaps   xmmword ptr [rsp + 0x60], xmm6
0000000140cc1260  488d542430           lea      rdx, [rsp + 0x30]
0000000140cc1265  0f29442420           movaps   xmmword ptr [rsp + 0x20], xmm0
0000000140cc126a  488bcb               mov      rcx, rbx
0000000140cc126d  0f297c2450           movaps   xmmword ptr [rsp + 0x50], xmm7
0000000140cc1272  e889e0fdff           call     0x140c9f300
0000000140cc1277  0f286c2420           movaps   xmm5, xmmword ptr [rsp + 0x20]
0000000140cc127c  0f57ff               xorps    xmm7, xmm7
0000000140cc127f  0f28355af54402       movaps   xmm6, xmmword ptr [rip + 0x244f55a]
0000000140cc1286  0f28cd               movaps   xmm1, xmm5
0000000140cc1289  0f59cd               mulps    xmm1, xmm5
0000000140cc128c  0f57e4               xorps    xmm4, xmm4
0000000140cc128f  0f28d1               movaps   xmm2, xmm1
0000000140cc1292  0f28c1               movaps   xmm0, xmm1
0000000140cc1295  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000140cc1299  0fc6c100             shufps   xmm0, xmm1, 0
0000000140cc129d  0f58d0               addps    xmm2, xmm0
0000000140cc12a0  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000140cc12a4  0f58d1               addps    xmm2, xmm1
0000000140cc12a7  0f2f1522982b02       comiss   xmm2, dword ptr [rip + 0x22b9822]
0000000140cc12ae  7630                 jbe      0x140cc12e0
0000000140cc12b0  f30f10e2             movss    xmm4, xmm2
0000000140cc12b4  0f28d6               movaps   xmm2, xmm6
0000000140cc12b7  0f28dc               movaps   xmm3, xmm4
0000000140cc12ba  0f28cc               movaps   xmm1, xmm4
0000000140cc12bd  f30f52dc             rsqrtss  xmm3, xmm4
0000000140cc12c1  0f28c3               movaps   xmm0, xmm3
0000000140cc12c4  f30f59c3             mulss    xmm0, xmm3
0000000140cc12c8  f30f591d30f54402     mulss    xmm3, dword ptr [rip + 0x244f530]
0000000140cc12d0  f30f59c8             mulss    xmm1, xmm0
0000000140cc12d4  f30f5cd1             subss    xmm2, xmm1
0000000140cc12d8  f30f59d3             mulss    xmm2, xmm3
0000000140cc12dc  f30f59e2             mulss    xmm4, xmm2
0000000140cc12e0  0f542509982b02       andps    xmm4, xmmword ptr [rip + 0x22b9809]
0000000140cc12e7  0f2f2592042c02       comiss   xmm4, dword ptr [rip + 0x22c0492]
0000000140cc12ee  0f8632010000         jbe      0x140cc1426
0000000140cc12f4  f7030c008000         test     dword ptr [rbx], 0x80000c
0000000140cc12fa  0f84f8000000         je       0x140cc13f8
0000000140cc1300  80bf7d1a000000       cmp      byte ptr [rdi + 0x1a7d], 0
0000000140cc1307  0f85f4000000         jne      0x140cc1401
0000000140cc130d  0f28d5               movaps   xmm2, xmm5
0000000140cc1310  0f28c5               movaps   xmm0, xmm5
0000000140cc1313  0fc6d555             shufps   xmm2, xmm5, 0x55
0000000140cc1317  0f28cd               movaps   xmm1, xmm5
0000000140cc131a  f30f59d2             mulss    xmm2, xmm2
0000000140cc131e  f30f59c5             mulss    xmm0, xmm5
0000000140cc1322  0fc6cdaa             shufps   xmm1, xmm5, 0xaa
0000000140cc1326  f30f59c9             mulss    xmm1, xmm1
0000000140cc132a  f30f58d0             addss    xmm2, xmm0
0000000140cc132e  f30f58d1             addss    xmm2, xmm1
0000000140cc1332  0f2f1597972b02       comiss   xmm2, dword ptr [rip + 0x22b9797]
0000000140cc1339  730a                 jae      0x140cc1345
0000000140cc133b  f30f1035f53d2c02     movss    xmm6, dword ptr [rip + 0x22c3df5]
0000000140cc1343  eb28                 jmp      0x140cc136d
0000000140cc1345  0fc6d200             shufps   xmm2, xmm2, 0
0000000140cc1349  0f52ca               rsqrtps  xmm1, xmm2
0000000140cc134c  0f28c1               movaps   xmm0, xmm1
0000000140cc134f  0f59c1               mulps    xmm0, xmm1
0000000140cc1352  0f590da7f44402       mulps    xmm1, xmmword ptr [rip + 0x244f4a7]
0000000140cc1359  0f59c2               mulps    xmm0, xmm2
0000000140cc135c  0f5cf0               subps    xmm6, xmm0
0000000140cc135f  0f59f1               mulps    xmm6, xmm1
0000000140cc1362  0f59ee               mulps    xmm5, xmm6
0000000140cc1365  0f59f2               mulps    xmm6, xmm2
0000000140cc1368  0f296c2420           movaps   xmmword ptr [rsp + 0x20], xmm5
0000000140cc136d  488d542440           lea      rdx, [rsp + 0x40]
0000000140cc1372  488bcf               mov      rcx, rdi
0000000140cc1375  e8565ffeff           call     0x140ca72d0
0000000140cc137a  0f285c2430           movaps   xmm3, xmmword ptr [rsp + 0x30]
0000000140cc137f  0f1010               movups   xmm2, xmmword ptr [rax]
0000000140cc1382  0f59d3               mulps    xmm2, xmm3
0000000140cc1385  0f28ca               movaps   xmm1, xmm2
0000000140cc1388  0f28c2               movaps   xmm0, xmm2
0000000140cc138b  0fc6ca55             shufps   xmm1, xmm2, 0x55
0000000140cc138f  0fc6c200             shufps   xmm0, xmm2, 0
0000000140cc1393  0f58c8               addps    xmm1, xmm0
0000000140cc1396  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000140cc139a  0f58ca               addps    xmm1, xmm2
0000000140cc139d  0f2fcf               comiss   xmm1, xmm7
0000000140cc13a0  7315                 jae      0x140cc13b7
0000000140cc13a2  0f280597b95c02       movaps   xmm0, xmmword ptr [rip + 0x25cb997]
0000000140cc13a9  0f29442420           movaps   xmmword ptr [rsp + 0x20], xmm0
0000000140cc13ae  0f118330040000       movups   xmmword ptr [rbx + 0x430], xmm0
0000000140cc13b5  eb3b                 jmp      0x140cc13f2
0000000140cc13b7  0f28542420           movaps   xmm2, xmmword ptr [rsp + 0x20]
0000000140cc13bc  0f59da               mulps    xmm3, xmm2
0000000140cc13bf  0f28cb               movaps   xmm1, xmm3
0000000140cc13c2  0f28c3               movaps   xmm0, xmm3
0000000140cc13c5  0fc6cb55             shufps   xmm1, xmm3, 0x55
0000000140cc13c9  0fc6c300             shufps   xmm0, xmm3, 0
0000000140cc13cd  0f58c8               addps    xmm1, xmm0
0000000140cc13d0  0fc6dbaa             shufps   xmm3, xmm3, 0xaa
0000000140cc13d4  0f58cb               addps    xmm1, xmm3
0000000140cc13d7  0f2fce               comiss   xmm1, xmm6
0000000140cc13da  731c                 jae      0x140cc13f8
0000000140cc13dc  0f28c1               movaps   xmm0, xmm1
0000000140cc13df  0fc6c000             shufps   xmm0, xmm0, 0
0000000140cc13e3  0f59d0               mulps    xmm2, xmm0
0000000140cc13e6  0f29542420           movaps   xmmword ptr [rsp + 0x20], xmm2
0000000140cc13eb  0f119330040000       movups   xmmword ptr [rbx + 0x430], xmm2
0000000140cc13f2  810b00000008         or       dword ptr [rbx], 0x8000000
0000000140cc13f8  80bf7d1a000000       cmp      byte ptr [rdi + 0x1a7d], 0
0000000140cc13ff  7425                 je       0x140cc1426
0000000140cc1401  488b07               mov      rax, qword ptr [rdi]
0000000140cc1404  488d542420           lea      rdx, [rsp + 0x20]
0000000140cc1409  488bcf               mov      rcx, rdi
0000000140cc140c  ff9088000000         call     qword ptr [rax + 0x88]
0000000140cc1412  810b00000008         or       dword ptr [rbx], 0x8000000
0000000140cc1418  0f280521b95c02       movaps   xmm0, xmmword ptr [rip + 0x25cb921]
0000000140cc141f  0f118330040000       movups   xmmword ptr [rbx + 0x430], xmm0
0000000140cc1426  488b9c2480000000     mov      rbx, qword ptr [rsp + 0x80]
0000000140cc142e  0f28742460           movaps   xmm6, xmmword ptr [rsp + 0x60]
0000000140cc1433  0f287c2450           movaps   xmm7, xmmword ptr [rsp + 0x50]
0000000140cc1438  4883c470             add      rsp, 0x70
0000000140cc143c  5f                   pop      rdi
0000000140cc143d  c3                   ret      
