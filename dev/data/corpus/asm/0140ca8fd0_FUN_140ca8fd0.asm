; 0x140ca8fd0..0x140ca903f linear .pdata disassembly
0000000140ca8fd0  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140ca8fd5  57                   push     rdi
0000000140ca8fd6  4883ec20             sub      rsp, 0x20
0000000140ca8fda  4883b9b81a000000     cmp      qword ptr [rcx + 0x1ab8], 0
0000000140ca8fe2  488bd9               mov      rbx, rcx
0000000140ca8fe5  754d                 jne      0x140ca9034
0000000140ca8fe7  4533c9               xor      r9d, r9d
0000000140ca8fea  0f57d2               xorps    xmm2, xmm2
0000000140ca8fed  4883c1e0             add      rcx, -0x20
0000000140ca8ff1  e8bacdffff           call     0x140ca5db0
0000000140ca8ff6  80bb3306000000       cmp      byte ptr [rbx + 0x633], 0
0000000140ca8ffd  7435                 je       0x140ca9034
0000000140ca8fff  80bb641a000000       cmp      byte ptr [rbx + 0x1a64], 0
0000000140ca9006  742c                 je       0x140ca9034
0000000140ca9008  f30f100d10042e02     movss    xmm1, dword ptr [rip + 0x22e0410]
0000000140ca9010  488d4be0             lea      rcx, [rbx - 0x20]
0000000140ca9014  f30f5f8b84050000     maxss    xmm1, dword ptr [rbx + 0x584]
0000000140ca901c  f30f109380050000     movss    xmm2, dword ptr [rbx + 0x580]
0000000140ca9024  0f28c1               movaps   xmm0, xmm1
0000000140ca9027  f30f58c1             addss    xmm0, xmm1
0000000140ca902b  f30f5cd0             subss    xmm2, xmm0
0000000140ca902f  e86cd1ffff           call     0x140ca61a0
0000000140ca9034  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000140ca9039  4883c420             add      rsp, 0x20
0000000140ca903d  5f                   pop      rdi
0000000140ca903e  c3                   ret      
