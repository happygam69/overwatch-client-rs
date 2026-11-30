; 0x140c12340..0x140c12391 linear .pdata disassembly
0000000140c12340  4053                 push     rbx
0000000140c12342  4883ec20             sub      rsp, 0x20
0000000140c12346  488d05531c4902       lea      rax, [rip + 0x2491c53]
0000000140c1234d  488bd9               mov      rbx, rcx
0000000140c12350  488901               mov      qword ptr [rcx], rax
0000000140c12353  488b5118             mov      rdx, qword ptr [rcx + 0x18]
0000000140c12357  4885d2               test     rdx, rdx
0000000140c1235a  7421                 je       0x140c1237d
0000000140c1235c  83792400             cmp      dword ptr [rcx + 0x24], 0
0000000140c12360  7c1b                 jl       0x140c1237d
0000000140c12362  488d0daff9de02       lea      rcx, [rip + 0x2def9af]
0000000140c12369  e8225e96ff           call     0x140578190
0000000140c1236e  81632400000080       and      dword ptr [rbx + 0x24], 0x80000000
0000000140c12375  48c7431800000000     mov      qword ptr [rbx + 0x18], 0
0000000140c1237d  488bcb               mov      rcx, rbx
0000000140c12380  c7432000000000       mov      dword ptr [rbx + 0x20], 0
0000000140c12387  4883c420             add      rsp, 0x20
0000000140c1238b  5b                   pop      rbx
0000000140c1238c  e94f6896ff           jmp      0x140578be0
