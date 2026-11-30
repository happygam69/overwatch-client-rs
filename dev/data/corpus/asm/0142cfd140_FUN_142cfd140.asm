; 0x142cfd140..0x142cfd1a5 linear .pdata disassembly
0000000142cfd140  48895c2410           mov      qword ptr [rsp + 0x10], rbx
0000000142cfd145  48896c2418           mov      qword ptr [rsp + 0x18], rbp
0000000142cfd14a  56                   push     rsi
0000000142cfd14b  4883ec20             sub      rsp, 0x20
0000000142cfd14f  33ed                 xor      ebp, ebp
0000000142cfd151  488bd9               mov      rbx, rcx
0000000142cfd154  8bf5                 mov      esi, ebp
0000000142cfd156  396908               cmp      dword ptr [rcx + 8], ebp
0000000142cfd159  7e23                 jle      0x142cfd17e
0000000142cfd15b  48897c2430           mov      qword ptr [rsp + 0x30], rdi
0000000142cfd160  8bfd                 mov      edi, ebp
0000000142cfd162  488b0b               mov      rcx, qword ptr [rbx]
0000000142cfd165  488b0c0f             mov      rcx, qword ptr [rdi + rcx]
0000000142cfd169  e8920dfbff           call     0x142cadf00
0000000142cfd16e  ffc6                 inc      esi
0000000142cfd170  488d7f08             lea      rdi, [rdi + 8]
0000000142cfd174  3b7308               cmp      esi, dword ptr [rbx + 8]
0000000142cfd177  7ce9                 jl       0x142cfd162
0000000142cfd179  488b7c2430           mov      rdi, qword ptr [rsp + 0x30]
0000000142cfd17e  488b0b               mov      rcx, qword ptr [rbx]
0000000142cfd181  e87a0dfbff           call     0x142cadf00
0000000142cfd186  48892b               mov      qword ptr [rbx], rbp
0000000142cfd189  48896b08             mov      qword ptr [rbx + 8], rbp
0000000142cfd18d  48896b10             mov      qword ptr [rbx + 0x10], rbp
0000000142cfd191  48896b18             mov      qword ptr [rbx + 0x18], rbp
0000000142cfd195  488b5c2438           mov      rbx, qword ptr [rsp + 0x38]
0000000142cfd19a  488b6c2440           mov      rbp, qword ptr [rsp + 0x40]
0000000142cfd19f  4883c420             add      rsp, 0x20
0000000142cfd1a3  5e                   pop      rsi
0000000142cfd1a4  c3                   ret      
