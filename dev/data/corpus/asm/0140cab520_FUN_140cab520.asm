; 0x140cab520..0x140cab5ad linear .pdata disassembly
0000000140cab520  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140cab525  4889742410           mov      qword ptr [rsp + 0x10], rsi
0000000140cab52a  57                   push     rdi
0000000140cab52b  4883ec20             sub      rsp, 0x20
0000000140cab52f  0fb7442450           movzx    eax, word ptr [rsp + 0x50]
0000000140cab534  498bf0               mov      rsi, r8
0000000140cab537  2d00800000           sub      eax, 0x8000
0000000140cab53c  488bfa               mov      rdi, rdx
0000000140cab53f  488bd9               mov      rbx, rcx
0000000140cab542  660f6ec8             movd     xmm1, eax
0000000140cab546  0f5bc9               cvtdq2ps xmm1, xmm1
0000000140cab549  410fb7c1             movzx    eax, r9w
0000000140cab54d  2d00800000           sub      eax, 0x8000
0000000140cab552  f30f590d96d82d02     mulss    xmm1, dword ptr [rip + 0x22dd896]
0000000140cab55a  660f6ed0             movd     xmm2, eax
0000000140cab55e  0f5bd2               cvtdq2ps xmm2, xmm2
0000000140cab561  0f28c1               movaps   xmm0, xmm1
0000000140cab564  f30f5915a09b2d02     mulss    xmm2, dword ptr [rip + 0x22d9ba0]
0000000140cab56c  0f28ca               movaps   xmm1, xmm2
0000000140cab56f  e8bf8ba101           call     0x1426c4133
0000000140cab574  0f28d8               movaps   xmm3, xmm0
0000000140cab577  0f28d0               movaps   xmm2, xmm0
0000000140cab57a  0fc6d80e             shufps   xmm3, xmm0, 0xe
0000000140cab57e  0f28cb               movaps   xmm1, xmm3
0000000140cab581  0fc6d001             shufps   xmm2, xmm0, 1
0000000140cab585  f30f59ca             mulss    xmm1, xmm2
0000000140cab589  0fc6db01             shufps   xmm3, xmm3, 1
0000000140cab58d  f30f59da             mulss    xmm3, xmm2
0000000140cab591  f30f110b             movss    dword ptr [rbx], xmm1
0000000140cab595  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000140cab59a  f30f1107             movss    dword ptr [rdi], xmm0
0000000140cab59e  f30f111e             movss    dword ptr [rsi], xmm3
0000000140cab5a2  488b742438           mov      rsi, qword ptr [rsp + 0x38]
0000000140cab5a7  4883c420             add      rsp, 0x20
0000000140cab5ab  5f                   pop      rdi
0000000140cab5ac  c3                   ret      
