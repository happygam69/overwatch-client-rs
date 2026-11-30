; 0x140c123a0..0x140c12413 linear .pdata disassembly
0000000140c123a0  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140c123a5  57                   push     rdi
0000000140c123a6  4883ec20             sub      rsp, 0x20
0000000140c123aa  488d05ef1b4902       lea      rax, [rip + 0x2491bef]
0000000140c123b1  8bfa                 mov      edi, edx
0000000140c123b3  488901               mov      qword ptr [rcx], rax
0000000140c123b6  488bd9               mov      rbx, rcx
0000000140c123b9  488b5118             mov      rdx, qword ptr [rcx + 0x18]
0000000140c123bd  4885d2               test     rdx, rdx
0000000140c123c0  7421                 je       0x140c123e3
0000000140c123c2  83792400             cmp      dword ptr [rcx + 0x24], 0
0000000140c123c6  7c1b                 jl       0x140c123e3
0000000140c123c8  488d0d49f9de02       lea      rcx, [rip + 0x2def949]
0000000140c123cf  e8bc5d96ff           call     0x140578190
0000000140c123d4  81632400000080       and      dword ptr [rbx + 0x24], 0x80000000
0000000140c123db  48c7431800000000     mov      qword ptr [rbx + 0x18], 0
0000000140c123e3  488bcb               mov      rcx, rbx
0000000140c123e6  c7432000000000       mov      dword ptr [rbx + 0x20], 0
0000000140c123ed  e8ee6796ff           call     0x140578be0
0000000140c123f2  40f6c701             test     dil, 1
0000000140c123f6  740d                 je       0x140c12405
0000000140c123f8  ba28000000           mov      edx, 0x28
0000000140c123fd  488bcb               mov      rcx, rbx
0000000140c12400  e88bdbf900           call     0x141baff90
0000000140c12405  488bc3               mov      rax, rbx
0000000140c12408  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000140c1240d  4883c420             add      rsp, 0x20
0000000140c12411  5f                   pop      rdi
0000000140c12412  c3                   ret      
