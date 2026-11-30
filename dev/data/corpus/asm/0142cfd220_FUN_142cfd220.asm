; 0x142cfd220..0x142cfd274 linear .pdata disassembly
0000000142cfd220  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142cfd225  4889742410           mov      qword ptr [rsp + 0x10], rsi
0000000142cfd22a  57                   push     rdi
0000000142cfd22b  4883ec20             sub      rsp, 0x20
0000000142cfd22f  488b19               mov      rbx, qword ptr [rcx]
0000000142cfd232  488bf1               mov      rsi, rcx
0000000142cfd235  e8661df5fe           call     0x141c4efa0
0000000142cfd23a  488bf8               mov      rdi, rax
0000000142cfd23d  482bfb               sub      rdi, rbx
0000000142cfd240  e85b1df5fe           call     0x141c4efa0
0000000142cfd245  488bcf               mov      rcx, rdi
0000000142cfd248  488906               mov      qword ptr [rsi], rax
0000000142cfd24b  e8907799ff           call     0x1426949e0
0000000142cfd250  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000142cfd255  0f57c0               xorps    xmm0, xmm0
0000000142cfd258  488b742438           mov      rsi, qword ptr [rsp + 0x38]
0000000142cfd25d  f2480f2ac0           cvtsi2sd xmm0, rax
0000000142cfd262  f20f5905beac2800     mulsd    xmm0, qword ptr [rip + 0x28acbe]
0000000142cfd26a  660f5ac0             cvtpd2ps xmm0, xmm0
0000000142cfd26e  4883c420             add      rsp, 0x20
0000000142cfd272  5f                   pop      rdi
0000000142cfd273  c3                   ret      
