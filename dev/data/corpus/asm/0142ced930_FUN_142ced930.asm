; 0x142ced930..0x142ced988 linear .pdata disassembly
0000000142ced930  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142ced935  57                   push     rdi
0000000142ced936  4883ec20             sub      rsp, 0x20
0000000142ced93a  488bfa               mov      rdi, rdx
0000000142ced93d  488bd9               mov      rbx, rcx
0000000142ced940  488b5110             mov      rdx, qword ptr [rcx + 0x10]
0000000142ced944  4885ff               test     rdi, rdi
0000000142ced947  7512                 jne      0x142ced95b
0000000142ced949  488bca               mov      rcx, rdx
0000000142ced94c  e8af05fcff           call     0x142cadf00
0000000142ced951  488b0b               mov      rcx, qword ptr [rbx]
0000000142ced954  e8a705fcff           call     0x142cadf00
0000000142ced959  eb13                 jmp      0x142ced96e
0000000142ced95b  488bcf               mov      rcx, rdi
0000000142ced95e  e89d090000           call     0x142cee300
0000000142ced963  488b13               mov      rdx, qword ptr [rbx]
0000000142ced966  488bcf               mov      rcx, rdi
0000000142ced969  e892090000           call     0x142cee300
0000000142ced96e  33c0                 xor      eax, eax
0000000142ced970  488903               mov      qword ptr [rbx], rax
0000000142ced973  48894310             mov      qword ptr [rbx + 0x10], rax
0000000142ced977  894308               mov      dword ptr [rbx + 8], eax
0000000142ced97a  894318               mov      dword ptr [rbx + 0x18], eax
0000000142ced97d  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000142ced982  4883c420             add      rsp, 0x20
0000000142ced986  5f                   pop      rdi
0000000142ced987  c3                   ret      
