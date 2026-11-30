; 0x140cb5510..0x140cb556c linear .pdata disassembly
0000000140cb5510  4053                 push     rbx
0000000140cb5512  4883ec70             sub      rsp, 0x70
0000000140cb5516  488b8424a0000000     mov      rax, qword ptr [rsp + 0xa0]
0000000140cb551e  488bd9               mov      rbx, rcx
0000000140cb5521  488d4c2430           lea      rcx, [rsp + 0x30]
0000000140cb5526  4889442420           mov      qword ptr [rsp + 0x20], rax
0000000140cb552b  e8802e0000           call     0x140cb83b0
0000000140cb5530  84c0                 test     al, al
0000000140cb5532  7432                 je       0x140cb5566
0000000140cb5534  0f100b               movups   xmm1, xmmword ptr [rbx]
0000000140cb5537  0f28d1               movaps   xmm2, xmm1
0000000140cb553a  0f28c1               movaps   xmm0, xmm1
0000000140cb553d  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000140cb5541  0f59542440           mulps    xmm2, xmmword ptr [rsp + 0x40]
0000000140cb5546  0fc6c100             shufps   xmm0, xmm1, 0
0000000140cb554a  0f59442430           mulps    xmm0, xmmword ptr [rsp + 0x30]
0000000140cb554f  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000140cb5553  0f594c2450           mulps    xmm1, xmmword ptr [rsp + 0x50]
0000000140cb5558  0f58d0               addps    xmm2, xmm0
0000000140cb555b  0f58d1               addps    xmm2, xmm1
0000000140cb555e  0f58542460           addps    xmm2, xmmword ptr [rsp + 0x60]
0000000140cb5563  0f1113               movups   xmmword ptr [rbx], xmm2
0000000140cb5566  4883c470             add      rsp, 0x70
0000000140cb556a  5b                   pop      rbx
0000000140cb556b  c3                   ret      
