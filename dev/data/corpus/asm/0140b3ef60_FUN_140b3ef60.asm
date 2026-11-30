; 0x140b3ef60..0x140b3ef9a linear .pdata disassembly
0000000140b3ef60  4883ec28             sub      rsp, 0x28
0000000140b3ef64  488b1575a70f03       mov      rdx, qword ptr [rip + 0x30fa775]
0000000140b3ef6b  498bc8               mov      rcx, r8
0000000140b3ef6e  e8dd966201           call     0x142168650
0000000140b3ef73  488b0d6ea70f03       mov      rcx, qword ptr [rip + 0x30fa76e]
0000000140b3ef7a  90                   nop      
0000000140b3ef7b  488b05dea70f03       mov      rax, qword ptr [rip + 0x30fa7de]
0000000140b3ef82  90                   nop      
0000000140b3ef83  4803c1               add      rax, rcx
0000000140b3ef86  488b4c2450           mov      rcx, qword ptr [rsp + 0x50]
0000000140b3ef8b  0f95c2               setne    dl
0000000140b3ef8e  e86d1ce000           call     0x141940c00
0000000140b3ef93  b001                 mov      al, 1
0000000140b3ef95  4883c428             add      rsp, 0x28
0000000140b3ef99  c3                   ret      
