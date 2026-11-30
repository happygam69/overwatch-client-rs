; 0x140cb5700..0x140cb5757 linear .pdata disassembly
0000000140cb5700  4053                 push     rbx
0000000140cb5702  4883ec70             sub      rsp, 0x70
0000000140cb5706  488b8424a0000000     mov      rax, qword ptr [rsp + 0xa0]
0000000140cb570e  488bd9               mov      rbx, rcx
0000000140cb5711  488d4c2430           lea      rcx, [rsp + 0x30]
0000000140cb5716  4889442420           mov      qword ptr [rsp + 0x20], rax
0000000140cb571b  e8902c0000           call     0x140cb83b0
0000000140cb5720  84c0                 test     al, al
0000000140cb5722  742d                 je       0x140cb5751
0000000140cb5724  0f100b               movups   xmm1, xmmword ptr [rbx]
0000000140cb5727  0f28d1               movaps   xmm2, xmm1
0000000140cb572a  0f28c1               movaps   xmm0, xmm1
0000000140cb572d  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000140cb5731  0f59542440           mulps    xmm2, xmmword ptr [rsp + 0x40]
0000000140cb5736  0fc6c100             shufps   xmm0, xmm1, 0
0000000140cb573a  0f59442430           mulps    xmm0, xmmword ptr [rsp + 0x30]
0000000140cb573f  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000140cb5743  0f594c2450           mulps    xmm1, xmmword ptr [rsp + 0x50]
0000000140cb5748  0f58d0               addps    xmm2, xmm0
0000000140cb574b  0f58d1               addps    xmm2, xmm1
0000000140cb574e  0f1113               movups   xmmword ptr [rbx], xmm2
0000000140cb5751  4883c470             add      rsp, 0x70
0000000140cb5755  5b                   pop      rbx
0000000140cb5756  c3                   ret      
