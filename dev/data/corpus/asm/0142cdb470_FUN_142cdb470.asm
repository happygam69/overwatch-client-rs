; 0x142cdb470..0x142cdb498 linear .pdata disassembly
0000000142cdb470  4053                 push     rbx
0000000142cdb472  4883ec20             sub      rsp, 0x20
0000000142cdb476  488bd9               mov      rbx, rcx
0000000142cdb479  488b09               mov      rcx, qword ptr [rcx]
0000000142cdb47c  e87f2afdff           call     0x142cadf00
0000000142cdb481  33c0                 xor      eax, eax
0000000142cdb483  488903               mov      qword ptr [rbx], rax
0000000142cdb486  48894308             mov      qword ptr [rbx + 8], rax
0000000142cdb48a  48894310             mov      qword ptr [rbx + 0x10], rax
0000000142cdb48e  48894318             mov      qword ptr [rbx + 0x18], rax
0000000142cdb492  4883c420             add      rsp, 0x20
0000000142cdb496  5b                   pop      rbx
0000000142cdb497  c3                   ret      
