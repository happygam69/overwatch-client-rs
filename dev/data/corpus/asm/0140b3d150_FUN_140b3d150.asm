; 0x140b3d150..0x140b3d17b linear .pdata disassembly
0000000140b3d150  4883ec28             sub      rsp, 0x28
0000000140b3d154  33d2                 xor      edx, edx
0000000140b3d156  b9d0010000           mov      ecx, 0x1d0
0000000140b3d15b  e8d02d0701           call     0x141baff30
0000000140b3d160  4885c0               test     rax, rax
0000000140b3d163  7411                 je       0x140b3d176
0000000140b3d165  ba01000000           mov      edx, 1
0000000140b3d16a  488bc8               mov      rcx, rax
0000000140b3d16d  4883c428             add      rsp, 0x28
0000000140b3d171  e9dafaffff           jmp      0x140b3cc50
0000000140b3d176  4883c428             add      rsp, 0x28
0000000140b3d17a  c3                   ret      
