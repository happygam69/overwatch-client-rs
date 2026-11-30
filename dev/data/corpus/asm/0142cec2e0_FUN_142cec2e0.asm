; 0x142cec2e0..0x142cec35f linear .pdata disassembly
0000000142cec2e0  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142cec2e5  48896c2410           mov      qword ptr [rsp + 0x10], rbp
0000000142cec2ea  4889742418           mov      qword ptr [rsp + 0x18], rsi
0000000142cec2ef  57                   push     rdi
0000000142cec2f0  4883ec20             sub      rsp, 0x20
0000000142cec2f4  488bda               mov      rbx, rdx
0000000142cec2f7  488bf9               mov      rdi, rcx
0000000142cec2fa  488bd1               mov      rdx, rcx
0000000142cec2fd  498bf1               mov      rsi, r9
0000000142cec300  488bcb               mov      rcx, rbx
0000000142cec303  498be8               mov      rbp, r8
0000000142cec306  ffd6                 call     rsi
0000000142cec308  84c0                 test     al, al
0000000142cec30a  740c                 je       0x142cec318
0000000142cec30c  0f1007               movups   xmm0, xmmword ptr [rdi]
0000000142cec30f  0f100b               movups   xmm1, xmmword ptr [rbx]
0000000142cec312  0f1103               movups   xmmword ptr [rbx], xmm0
0000000142cec315  0f110f               movups   xmmword ptr [rdi], xmm1
0000000142cec318  488bd3               mov      rdx, rbx
0000000142cec31b  488bcd               mov      rcx, rbp
0000000142cec31e  ffd6                 call     rsi
0000000142cec320  84c0                 test     al, al
0000000142cec322  7426                 je       0x142cec34a
0000000142cec324  0f1003               movups   xmm0, xmmword ptr [rbx]
0000000142cec327  488bd7               mov      rdx, rdi
0000000142cec32a  488bcb               mov      rcx, rbx
0000000142cec32d  0f104d00             movups   xmm1, xmmword ptr [rbp]
0000000142cec331  0f114500             movups   xmmword ptr [rbp], xmm0
0000000142cec335  0f110b               movups   xmmword ptr [rbx], xmm1
0000000142cec338  ffd6                 call     rsi
0000000142cec33a  84c0                 test     al, al
0000000142cec33c  740c                 je       0x142cec34a
0000000142cec33e  0f1007               movups   xmm0, xmmword ptr [rdi]
0000000142cec341  0f100b               movups   xmm1, xmmword ptr [rbx]
0000000142cec344  0f1103               movups   xmmword ptr [rbx], xmm0
0000000142cec347  0f110f               movups   xmmword ptr [rdi], xmm1
0000000142cec34a  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000142cec34f  488b6c2438           mov      rbp, qword ptr [rsp + 0x38]
0000000142cec354  488b742440           mov      rsi, qword ptr [rsp + 0x40]
0000000142cec359  4883c420             add      rsp, 0x20
0000000142cec35d  5f                   pop      rdi
0000000142cec35e  c3                   ret      
