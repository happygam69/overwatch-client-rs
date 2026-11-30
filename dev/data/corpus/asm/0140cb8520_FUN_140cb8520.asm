; 0x140cb8520..0x140cb8599 linear .pdata disassembly
0000000140cb8520  4053                 push     rbx
0000000140cb8522  4883ec70             sub      rsp, 0x70
0000000140cb8526  0f1002               movups   xmm0, xmmword ptr [rdx]
0000000140cb8529  458bd1               mov      r10d, r9d
0000000140cb852c  488b8424a8000000     mov      rax, qword ptr [rsp + 0xa8]
0000000140cb8534  4d8bd8               mov      r11, r8
0000000140cb8537  4c8b8c24a0000000     mov      r9, qword ptr [rsp + 0xa0]
0000000140cb853f  488bd9               mov      rbx, rcx
0000000140cb8542  0f1101               movups   xmmword ptr [rcx], xmm0
0000000140cb8545  458bc2               mov      r8d, r10d
0000000140cb8548  488d4c2430           lea      rcx, [rsp + 0x30]
0000000140cb854d  4889442420           mov      qword ptr [rsp + 0x20], rax
0000000140cb8552  498bd3               mov      rdx, r11
0000000140cb8555  e856feffff           call     0x140cb83b0
0000000140cb855a  84c0                 test     al, al
0000000140cb855c  488bc3               mov      rax, rbx
0000000140cb855f  7432                 je       0x140cb8593
0000000140cb8561  0f100b               movups   xmm1, xmmword ptr [rbx]
0000000140cb8564  0f28d1               movaps   xmm2, xmm1
0000000140cb8567  0f28c1               movaps   xmm0, xmm1
0000000140cb856a  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000140cb856e  0f59542440           mulps    xmm2, xmmword ptr [rsp + 0x40]
0000000140cb8573  0fc6c100             shufps   xmm0, xmm1, 0
0000000140cb8577  0f59442430           mulps    xmm0, xmmword ptr [rsp + 0x30]
0000000140cb857c  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000140cb8580  0f594c2450           mulps    xmm1, xmmword ptr [rsp + 0x50]
0000000140cb8585  0f58d0               addps    xmm2, xmm0
0000000140cb8588  0f58d1               addps    xmm2, xmm1
0000000140cb858b  0f58542460           addps    xmm2, xmmword ptr [rsp + 0x60]
0000000140cb8590  0f1113               movups   xmmword ptr [rbx], xmm2
0000000140cb8593  4883c470             add      rsp, 0x70
0000000140cb8597  5b                   pop      rbx
0000000140cb8598  c3                   ret      
