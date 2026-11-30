; 0x142040a90..0x142040b3f linear .pdata disassembly
0000000142040a90  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142040a95  48896c2410           mov      qword ptr [rsp + 0x10], rbp
0000000142040a9a  4889742418           mov      qword ptr [rsp + 0x18], rsi
0000000142040a9f  57                   push     rdi
0000000142040aa0  4883ec20             sub      rsp, 0x20
0000000142040aa4  488bd9               mov      rbx, rcx
0000000142040aa7  48bf2c1d87cfd15a48b2 movabs   rdi, 0xb2485ad1cf871d2c
0000000142040ab1  488b0d38e59601       mov      rcx, qword ptr [rip + 0x196e538]
0000000142040ab8  48bebf4a99c0b8e0d389 movabs   rsi, 0x89d3e0b8c0994abf
0000000142040ac2  4803cf               add      rcx, rdi
0000000142040ac5  48bdb06eab40e3880b82 movabs   rbp, 0x820b88e340ab6eb0
0000000142040acf  4833ce               xor      rcx, rsi
0000000142040ad2  4803cd               add      rcx, rbp
0000000142040ad5  7453                 je       0x142040b2a
0000000142040ad7  488b01               mov      rax, qword ptr [rcx]
0000000142040ada  ff5068               call     qword ptr [rax + 0x68]
0000000142040add  84c0                 test     al, al
0000000142040adf  7549                 jne      0x142040b2a
0000000142040ae1  b101                 mov      cl, 1
0000000142040ae3  e888c350fe           call     0x14054ce70
0000000142040ae8  48895820             mov      qword ptr [rax + 0x20], rbx
0000000142040aec  488b0dfde49601       mov      rcx, qword ptr [rip + 0x196e4fd]
0000000142040af3  4c8b8b88070000       mov      r9, qword ptr [rbx + 0x788]
0000000142040afa  4803cf               add      rcx, rdi
0000000142040afd  f30f1093ec060000     movss    xmm2, dword ptr [rbx + 0x6ec]
0000000142040b05  4833ce               xor      rcx, rsi
0000000142040b08  488b9320080000       mov      rdx, qword ptr [rbx + 0x820]
0000000142040b0f  4803cd               add      rcx, rbp
0000000142040b12  488b01               mov      rax, qword ptr [rcx]
0000000142040b15  ff90e0020000         call     qword ptr [rax + 0x2e0]
0000000142040b1b  b101                 mov      cl, 1
0000000142040b1d  e84ec350fe           call     0x14054ce70
0000000142040b22  48c7402000000000     mov      qword ptr [rax + 0x20], 0
0000000142040b2a  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000142040b2f  488b6c2438           mov      rbp, qword ptr [rsp + 0x38]
0000000142040b34  488b742440           mov      rsi, qword ptr [rsp + 0x40]
0000000142040b39  4883c420             add      rsp, 0x20
0000000142040b3d  5f                   pop      rdi
0000000142040b3e  c3                   ret      
