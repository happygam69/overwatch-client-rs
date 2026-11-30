; 0x140b3d060..0x140b3d08b linear .pdata disassembly
0000000140b3d060  4883ec28             sub      rsp, 0x28
0000000140b3d064  33d2                 xor      edx, edx
0000000140b3d066  b9d0010000           mov      ecx, 0x1d0
0000000140b3d06b  e8c02e0701           call     0x141baff30
0000000140b3d070  4885c0               test     rax, rax
0000000140b3d073  7411                 je       0x140b3d086
0000000140b3d075  ba01000000           mov      edx, 1
0000000140b3d07a  488bc8               mov      rcx, rax
0000000140b3d07d  4883c428             add      rsp, 0x28
0000000140b3d081  e9aaf7ffff           jmp      0x140b3c830
0000000140b3d086  4883c428             add      rsp, 0x28
0000000140b3d08a  c3                   ret      
