; 0x140ca7650..0x140ca76ff linear .pdata disassembly
0000000140ca7650  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140ca7655  57                   push     rdi
0000000140ca7656  4883ec30             sub      rsp, 0x30
0000000140ca765a  410f1000             movups   xmm0, xmmword ptr [r8]
0000000140ca765e  488bfa               mov      rdi, rdx
0000000140ca7661  0f1102               movups   xmmword ptr [rdx], xmm0
0000000140ca7664  488bd9               mov      rbx, rcx
0000000140ca7667  80b9771a000000       cmp      byte ptr [rcx + 0x1a77], 0
0000000140ca766e  7409                 je       0x140ca7679
0000000140ca7670  488b81b0190000       mov      rax, qword ptr [rcx + 0x19b0]
0000000140ca7677  eb0c                 jmp      0x140ca7685
0000000140ca7679  4881c1d0100000       add      rcx, 0x10d0
0000000140ca7680  e87b79ffff           call     0x140c9f000
0000000140ca7685  4c8b4b08             mov      r9, qword ptr [rbx + 8]
0000000140ca7689  488d9320150000       lea      rdx, [rbx + 0x1520]
0000000140ca7690  448b8324150000       mov      r8d, dword ptr [rbx + 0x1524]
0000000140ca7697  48b928a398471a42e201 movabs   rcx, 0x1e2421a4798a328
0000000140ca76a1  4c03c9               add      r9, rcx
0000000140ca76a4  4889442420           mov      qword ptr [rsp + 0x20], rax
0000000140ca76a9  49c1c922             ror      r9, 0x22
0000000140ca76ad  48b90d1708b33c9e37e1 movabs   rcx, 0xe1379e3cb308170d
0000000140ca76b7  4c33c9               xor      r9, rcx
0000000140ca76ba  48b921782cdd67461872 movabs   rcx, 0x72184667dd2c7821
0000000140ca76c4  49c1c92b             ror      r9, 0x2b
0000000140ca76c8  4d8b4928             mov      r9, qword ptr [r9 + 0x28]
0000000140ca76cc  4c2bc9               sub      r9, rcx
0000000140ca76cf  48b99937f5229b26f38e movabs   rcx, 0x8ef3269b22f53799
0000000140ca76d9  4c33c9               xor      r9, rcx
0000000140ca76dc  48b9f7bc6eda03141746 movabs   rcx, 0x46171403da6ebcf7
0000000140ca76e6  4c2bc9               sub      r9, rcx
0000000140ca76e9  488bcf               mov      rcx, rdi
0000000140ca76ec  e85fdc0000           call     0x140cb5350
0000000140ca76f1  488b5c2440           mov      rbx, qword ptr [rsp + 0x40]
0000000140ca76f6  488bc7               mov      rax, rdi
0000000140ca76f9  4883c430             add      rsp, 0x30
0000000140ca76fd  5f                   pop      rdi
0000000140ca76fe  c3                   ret      
