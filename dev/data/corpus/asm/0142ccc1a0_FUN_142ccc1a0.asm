; 0x142ccc1a0..0x142ccc1d6 linear .pdata disassembly
0000000142ccc1a0  4053                 push     rbx
0000000142ccc1a2  4883ec20             sub      rsp, 0x20
0000000142ccc1a6  488bd9               mov      rbx, rcx
0000000142ccc1a9  488b09               mov      rcx, qword ptr [rcx]
0000000142ccc1ac  e84f1dfeff           call     0x142cadf00
0000000142ccc1b1  488b4b08             mov      rcx, qword ptr [rbx + 8]
0000000142ccc1b5  e8461dfeff           call     0x142cadf00
0000000142ccc1ba  488b4b10             mov      rcx, qword ptr [rbx + 0x10]
0000000142ccc1be  e83d1dfeff           call     0x142cadf00
0000000142ccc1c3  33c0                 xor      eax, eax
0000000142ccc1c5  488903               mov      qword ptr [rbx], rax
0000000142ccc1c8  48894308             mov      qword ptr [rbx + 8], rax
0000000142ccc1cc  48894310             mov      qword ptr [rbx + 0x10], rax
0000000142ccc1d0  4883c420             add      rsp, 0x20
0000000142ccc1d4  5b                   pop      rbx
0000000142ccc1d5  c3                   ret      
