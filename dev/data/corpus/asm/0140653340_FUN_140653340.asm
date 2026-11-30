; 0x140653340..0x14065336b linear .pdata disassembly
0000000140653340  4053                 push     rbx
0000000140653342  4883ec20             sub      rsp, 0x20
0000000140653346  488d052ba49202       lea      rax, [rip + 0x292a42b]
000000014065334d  488bd9               mov      rbx, rcx
0000000140653350  488901               mov      qword ptr [rcx], rax
0000000140653353  f6c201               test     dl, 1
0000000140653356  740a                 je       0x140653362
0000000140653358  ba78000000           mov      edx, 0x78
000000014065335d  e82ecc5501           call     0x141baff90
0000000140653362  488bc3               mov      rax, rbx
0000000140653365  4883c420             add      rsp, 0x20
0000000140653369  5b                   pop      rbx
000000014065336a  c3                   ret      
