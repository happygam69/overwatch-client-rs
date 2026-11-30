; 0x1420416a0..0x142041705 linear .pdata disassembly
00000001420416a0  48895c2408           mov      qword ptr [rsp + 8], rbx
00000001420416a5  57                   push     rdi
00000001420416a6  4883ec20             sub      rsp, 0x20
00000001420416aa  488bfa               mov      rdi, rdx
00000001420416ad  66c781b10500000101   mov      word ptr [rcx + 0x5b1], 0x101
00000001420416b6  488b5118             mov      rdx, qword ptr [rcx + 0x18]
00000001420416ba  488bd9               mov      rbx, rcx
00000001420416bd  488b8a50020000       mov      rcx, qword ptr [rdx + 0x250]
00000001420416c4  4885c9               test     rcx, rcx
00000001420416c7  7408                 je       0x1420416d1
00000001420416c9  4c8bc3               mov      r8, rbx
00000001420416cc  e83f1cffff           call     0x142033310
00000001420416d1  4885ff               test     rdi, rdi
00000001420416d4  741c                 je       0x1420416f2
00000001420416d6  488b4b18             mov      rcx, qword ptr [rbx + 0x18]
00000001420416da  ba08000000           mov      edx, 8
00000001420416df  48897b48             mov      qword ptr [rbx + 0x48], rdi
00000001420416e3  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
00000001420416e8  4883c420             add      rsp, 0x20
00000001420416ec  5f                   pop      rdi
00000001420416ed  e9bee6fbff           jmp      0x141fffdb0
00000001420416f2  48c7434800000000     mov      qword ptr [rbx + 0x48], 0
00000001420416fa  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
00000001420416ff  4883c420             add      rsp, 0x20
0000000142041703  5f                   pop      rdi
0000000142041704  c3                   ret      
