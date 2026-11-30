; 0x140ca7700..0x140ca77af linear .pdata disassembly
0000000140ca7700  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140ca7705  57                   push     rdi
0000000140ca7706  4883ec30             sub      rsp, 0x30
0000000140ca770a  410f1000             movups   xmm0, xmmword ptr [r8]
0000000140ca770e  488bfa               mov      rdi, rdx
0000000140ca7711  0f1102               movups   xmmword ptr [rdx], xmm0
0000000140ca7714  488bd9               mov      rbx, rcx
0000000140ca7717  80b9771a000000       cmp      byte ptr [rcx + 0x1a77], 0
0000000140ca771e  7409                 je       0x140ca7729
0000000140ca7720  488b81b0190000       mov      rax, qword ptr [rcx + 0x19b0]
0000000140ca7727  eb0c                 jmp      0x140ca7735
0000000140ca7729  4881c1d0100000       add      rcx, 0x10d0
0000000140ca7730  e8cb78ffff           call     0x140c9f000
0000000140ca7735  4c8b4b08             mov      r9, qword ptr [rbx + 8]
0000000140ca7739  488d9320150000       lea      rdx, [rbx + 0x1520]
0000000140ca7740  448b8324150000       mov      r8d, dword ptr [rbx + 0x1524]
0000000140ca7747  48b928a398471a42e201 movabs   rcx, 0x1e2421a4798a328
0000000140ca7751  4c03c9               add      r9, rcx
0000000140ca7754  4889442420           mov      qword ptr [rsp + 0x20], rax
0000000140ca7759  49c1c922             ror      r9, 0x22
0000000140ca775d  48b90d1708b33c9e37e1 movabs   rcx, 0xe1379e3cb308170d
0000000140ca7767  4c33c9               xor      r9, rcx
0000000140ca776a  48b921782cdd67461872 movabs   rcx, 0x72184667dd2c7821
0000000140ca7774  49c1c92b             ror      r9, 0x2b
0000000140ca7778  4d8b4928             mov      r9, qword ptr [r9 + 0x28]
0000000140ca777c  4c2bc9               sub      r9, rcx
0000000140ca777f  48b99937f5229b26f38e movabs   rcx, 0x8ef3269b22f53799
0000000140ca7789  4c33c9               xor      r9, rcx
0000000140ca778c  48b9f7bc6eda03141746 movabs   rcx, 0x46171403da6ebcf7
0000000140ca7796  4c2bc9               sub      r9, rcx
0000000140ca7799  488bcf               mov      rcx, rdi
0000000140ca779c  e86fdd0000           call     0x140cb5510
0000000140ca77a1  488b5c2440           mov      rbx, qword ptr [rsp + 0x40]
0000000140ca77a6  488bc7               mov      rax, rdi
0000000140ca77a9  4883c430             add      rsp, 0x30
0000000140ca77ad  5f                   pop      rdi
0000000140ca77ae  c3                   ret      
