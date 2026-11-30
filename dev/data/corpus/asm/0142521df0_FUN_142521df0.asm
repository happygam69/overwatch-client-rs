; 0x142521df0..0x142521e69 linear .pdata disassembly
0000000142521df0  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142521df5  57                   push     rdi
0000000142521df6  4883ec30             sub      rsp, 0x30
0000000142521dfa  488bda               mov      rbx, rdx
0000000142521dfd  4889542420           mov      qword ptr [rsp + 0x20], rdx
0000000142521e02  418bc1               mov      eax, r9d
0000000142521e05  c744244800000000     mov      dword ptr [rsp + 0x48], 0
0000000142521e0d  4d8bd0               mov      r10, r8
0000000142521e10  4c8d4c2448           lea      r9, [rsp + 0x48]
0000000142521e15  488bf9               mov      rdi, rcx
0000000142521e18  448bc0               mov      r8d, eax
0000000142521e1b  488b4b40             mov      rcx, qword ptr [rbx + 0x40]
0000000142521e1f  498bd2               mov      rdx, r10
0000000142521e22  ff1520baa000         call     qword ptr [rip + 0xa0ba20]
0000000142521e28  85c0                 test     eax, eax
0000000142521e2a  7532                 jne      0x142521e5e
0000000142521e2c  ff150eb8a000         call     qword ptr [rip + 0xa0b80e]
0000000142521e32  3de5030000           cmp      eax, 0x3e5
0000000142521e37  7425                 je       0x142521e5e
0000000142521e39  8bc8                 mov      ecx, eax
0000000142521e3b  e8e0130000           call     0x142523220
0000000142521e40  8b542448             mov      edx, dword ptr [rsp + 0x48]
0000000142521e44  4c8bcb               mov      r9, rbx
0000000142521e47  48895308             mov      qword ptr [rbx + 8], rdx
0000000142521e4b  41b802000000         mov      r8d, 2
0000000142521e51  884330               mov      byte ptr [rbx + 0x30], al
0000000142521e54  488b4f10             mov      rcx, qword ptr [rdi + 0x10]
0000000142521e58  ff1572b7a000         call     qword ptr [rip + 0xa0b772]
0000000142521e5e  488b5c2440           mov      rbx, qword ptr [rsp + 0x40]
0000000142521e63  4883c430             add      rsp, 0x30
0000000142521e67  5f                   pop      rdi
0000000142521e68  c3                   ret      
