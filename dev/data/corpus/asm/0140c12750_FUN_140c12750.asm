; 0x140c12750..0x140c127ae linear .pdata disassembly
0000000140c12750  4053                 push     rbx
0000000140c12752  4883ec20             sub      rsp, 0x20
0000000140c12756  488d0563184902       lea      rax, [rip + 0x2491863]
0000000140c1275d  488bd9               mov      rbx, rcx
0000000140c12760  488901               mov      qword ptr [rcx], rax
0000000140c12763  488b4918             mov      rcx, qword ptr [rcx + 0x18]
0000000140c12767  4885c9               test     rcx, rcx
0000000140c1276a  742e                 je       0x140c1279a
0000000140c1276c  48635320             movsxd   rdx, dword ptr [rbx + 0x20]
0000000140c12770  e84bfa98ff           call     0x1405a21c0
0000000140c12775  837b2400             cmp      dword ptr [rbx + 0x24], 0
0000000140c12779  7c1f                 jl       0x140c1279a
0000000140c1277b  488b5318             mov      rdx, qword ptr [rbx + 0x18]
0000000140c1277f  488d0d92f5de02       lea      rcx, [rip + 0x2def592]
0000000140c12786  e8055a96ff           call     0x140578190
0000000140c1278b  81632400000080       and      dword ptr [rbx + 0x24], 0x80000000
0000000140c12792  48c7431800000000     mov      qword ptr [rbx + 0x18], 0
0000000140c1279a  488bcb               mov      rcx, rbx
0000000140c1279d  c7432000000000       mov      dword ptr [rbx + 0x20], 0
0000000140c127a4  4883c420             add      rsp, 0x20
0000000140c127a8  5b                   pop      rbx
0000000140c127a9  e9326496ff           jmp      0x140578be0
