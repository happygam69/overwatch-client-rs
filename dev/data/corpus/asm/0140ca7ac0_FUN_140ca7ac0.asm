; 0x140ca7ac0..0x140ca7b6f linear .pdata disassembly
0000000140ca7ac0  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140ca7ac5  57                   push     rdi
0000000140ca7ac6  4883ec30             sub      rsp, 0x30
0000000140ca7aca  410f1000             movups   xmm0, xmmword ptr [r8]
0000000140ca7ace  488bfa               mov      rdi, rdx
0000000140ca7ad1  0f1102               movups   xmmword ptr [rdx], xmm0
0000000140ca7ad4  488bd9               mov      rbx, rcx
0000000140ca7ad7  80b9771a000000       cmp      byte ptr [rcx + 0x1a77], 0
0000000140ca7ade  7409                 je       0x140ca7ae9
0000000140ca7ae0  488b81b0190000       mov      rax, qword ptr [rcx + 0x19b0]
0000000140ca7ae7  eb0c                 jmp      0x140ca7af5
0000000140ca7ae9  4881c1d0100000       add      rcx, 0x10d0
0000000140ca7af0  e80b75ffff           call     0x140c9f000
0000000140ca7af5  4c8b4b08             mov      r9, qword ptr [rbx + 8]
0000000140ca7af9  488d9320150000       lea      rdx, [rbx + 0x1520]
0000000140ca7b00  448b8324150000       mov      r8d, dword ptr [rbx + 0x1524]
0000000140ca7b07  48b928a398471a42e201 movabs   rcx, 0x1e2421a4798a328
0000000140ca7b11  4c03c9               add      r9, rcx
0000000140ca7b14  4889442420           mov      qword ptr [rsp + 0x20], rax
0000000140ca7b19  49c1c922             ror      r9, 0x22
0000000140ca7b1d  48b90d1708b33c9e37e1 movabs   rcx, 0xe1379e3cb308170d
0000000140ca7b27  4c33c9               xor      r9, rcx
0000000140ca7b2a  48b921782cdd67461872 movabs   rcx, 0x72184667dd2c7821
0000000140ca7b34  49c1c92b             ror      r9, 0x2b
0000000140ca7b38  4d8b4928             mov      r9, qword ptr [r9 + 0x28]
0000000140ca7b3c  4c2bc9               sub      r9, rcx
0000000140ca7b3f  48b99937f5229b26f38e movabs   rcx, 0x8ef3269b22f53799
0000000140ca7b49  4c33c9               xor      r9, rcx
0000000140ca7b4c  48b9f7bc6eda03141746 movabs   rcx, 0x46171403da6ebcf7
0000000140ca7b56  4c2bc9               sub      r9, rcx
0000000140ca7b59  488bcf               mov      rcx, rdi
0000000140ca7b5c  e89fdb0000           call     0x140cb5700
0000000140ca7b61  488b5c2440           mov      rbx, qword ptr [rsp + 0x40]
0000000140ca7b66  488bc7               mov      rax, rdi
0000000140ca7b69  4883c430             add      rsp, 0x30
0000000140ca7b6d  5f                   pop      rdi
0000000140ca7b6e  c3                   ret      
