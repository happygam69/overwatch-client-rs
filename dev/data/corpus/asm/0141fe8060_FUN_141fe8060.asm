; 0x141fe8060..0x141fe808b linear .pdata disassembly
0000000141fe8060  4053                 push     rbx
0000000141fe8062  4883ec20             sub      rsp, 0x20
0000000141fe8066  488d05b356f900       lea      rax, [rip + 0xf956b3]
0000000141fe806d  488bd9               mov      rbx, rcx
0000000141fe8070  488901               mov      qword ptr [rcx], rax
0000000141fe8073  f6c201               test     dl, 1
0000000141fe8076  740a                 je       0x141fe8082
0000000141fe8078  ba30000000           mov      edx, 0x30
0000000141fe807d  e80e7fbcff           call     0x141baff90
0000000141fe8082  488bc3               mov      rax, rbx
0000000141fe8085  4883c420             add      rsp, 0x20
0000000141fe8089  5b                   pop      rbx
0000000141fe808a  c3                   ret      
