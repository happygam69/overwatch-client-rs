; 0x141ceade0..0x141ceae1b linear .pdata disassembly
0000000141ceade0  4053                 push     rbx
0000000141ceade2  4883ec20             sub      rsp, 0x20
0000000141ceade6  488bda               mov      rbx, rdx
0000000141ceade9  4183f809             cmp      r8d, 9
0000000141ceaded  7418                 je       0x141ceae07
0000000141ceadef  4183f84a             cmp      r8d, 0x4a
0000000141ceadf3  751e                 jne      0x141ceae13
0000000141ceadf5  0f108140010000       movups   xmm0, xmmword ptr [rcx + 0x140]
0000000141ceadfc  b001                 mov      al, 1
0000000141ceadfe  0f1102               movups   xmmword ptr [rdx], xmm0
0000000141ceae01  4883c420             add      rsp, 0x20
0000000141ceae05  5b                   pop      rbx
0000000141ceae06  c3                   ret      
0000000141ceae07  e814873c00           call     0x1420b3520
0000000141ceae0c  0fc6c000             shufps   xmm0, xmm0, 0
0000000141ceae10  0f1103               movups   xmmword ptr [rbx], xmm0
0000000141ceae13  32c0                 xor      al, al
0000000141ceae15  4883c420             add      rsp, 0x20
0000000141ceae19  5b                   pop      rbx
0000000141ceae1a  c3                   ret      
