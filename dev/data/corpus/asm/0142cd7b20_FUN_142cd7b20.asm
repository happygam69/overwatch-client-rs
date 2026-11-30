; 0x142cd7b20..0x142cd7b73 linear .pdata disassembly
0000000142cd7b20  4053                 push     rbx
0000000142cd7b22  4883ec20             sub      rsp, 0x20
0000000142cd7b26  488bd9               mov      rbx, rcx
0000000142cd7b29  488b09               mov      rcx, qword ptr [rcx]
0000000142cd7b2c  e8cf63fdff           call     0x142cadf00
0000000142cd7b31  488b4b08             mov      rcx, qword ptr [rbx + 8]
0000000142cd7b35  e8c663fdff           call     0x142cadf00
0000000142cd7b3a  488b4b10             mov      rcx, qword ptr [rbx + 0x10]
0000000142cd7b3e  e8bd63fdff           call     0x142cadf00
0000000142cd7b43  488b4b18             mov      rcx, qword ptr [rbx + 0x18]
0000000142cd7b47  e8b463fdff           call     0x142cadf00
0000000142cd7b4c  33c0                 xor      eax, eax
0000000142cd7b4e  48894320             mov      qword ptr [rbx + 0x20], rax
0000000142cd7b52  48894328             mov      qword ptr [rbx + 0x28], rax
0000000142cd7b56  488903               mov      qword ptr [rbx], rax
0000000142cd7b59  48894308             mov      qword ptr [rbx + 8], rax
0000000142cd7b5d  48894310             mov      qword ptr [rbx + 0x10], rax
0000000142cd7b61  48894318             mov      qword ptr [rbx + 0x18], rax
0000000142cd7b65  48894330             mov      qword ptr [rbx + 0x30], rax
0000000142cd7b69  48894338             mov      qword ptr [rbx + 0x38], rax
0000000142cd7b6d  4883c420             add      rsp, 0x20
0000000142cd7b71  5b                   pop      rbx
0000000142cd7b72  c3                   ret      
