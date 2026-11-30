; 0x140cb85a0..0x140cb8614 linear .pdata disassembly
0000000140cb85a0  4053                 push     rbx
0000000140cb85a2  4883ec70             sub      rsp, 0x70
0000000140cb85a6  0f1002               movups   xmm0, xmmword ptr [rdx]
0000000140cb85a9  458bd1               mov      r10d, r9d
0000000140cb85ac  488b8424a8000000     mov      rax, qword ptr [rsp + 0xa8]
0000000140cb85b4  4d8bd8               mov      r11, r8
0000000140cb85b7  4c8b8c24a0000000     mov      r9, qword ptr [rsp + 0xa0]
0000000140cb85bf  488bd9               mov      rbx, rcx
0000000140cb85c2  0f1101               movups   xmmword ptr [rcx], xmm0
0000000140cb85c5  458bc2               mov      r8d, r10d
0000000140cb85c8  488d4c2430           lea      rcx, [rsp + 0x30]
0000000140cb85cd  4889442420           mov      qword ptr [rsp + 0x20], rax
0000000140cb85d2  498bd3               mov      rdx, r11
0000000140cb85d5  e8d6fdffff           call     0x140cb83b0
0000000140cb85da  84c0                 test     al, al
0000000140cb85dc  488bc3               mov      rax, rbx
0000000140cb85df  742d                 je       0x140cb860e
0000000140cb85e1  0f100b               movups   xmm1, xmmword ptr [rbx]
0000000140cb85e4  0f28d1               movaps   xmm2, xmm1
0000000140cb85e7  0f28c1               movaps   xmm0, xmm1
0000000140cb85ea  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000140cb85ee  0f59542440           mulps    xmm2, xmmword ptr [rsp + 0x40]
0000000140cb85f3  0fc6c100             shufps   xmm0, xmm1, 0
0000000140cb85f7  0f59442430           mulps    xmm0, xmmword ptr [rsp + 0x30]
0000000140cb85fc  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000140cb8600  0f594c2450           mulps    xmm1, xmmword ptr [rsp + 0x50]
0000000140cb8605  0f58d0               addps    xmm2, xmm0
0000000140cb8608  0f58d1               addps    xmm2, xmm1
0000000140cb860b  0f1113               movups   xmmword ptr [rbx], xmm2
0000000140cb860e  4883c470             add      rsp, 0x70
0000000140cb8612  5b                   pop      rbx
0000000140cb8613  c3                   ret      
