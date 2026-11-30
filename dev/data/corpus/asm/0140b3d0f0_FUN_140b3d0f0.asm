; 0x140b3d0f0..0x140b3d11b linear .pdata disassembly
0000000140b3d0f0  4883ec28             sub      rsp, 0x28
0000000140b3d0f4  33d2                 xor      edx, edx
0000000140b3d0f6  b9d0010000           mov      ecx, 0x1d0
0000000140b3d0fb  e8302e0701           call     0x141baff30
0000000140b3d100  4885c0               test     rax, rax
0000000140b3d103  7411                 je       0x140b3d116
0000000140b3d105  ba01000000           mov      edx, 1
0000000140b3d10a  488bc8               mov      rcx, rax
0000000140b3d10d  4883c428             add      rsp, 0x28
0000000140b3d111  e95af9ffff           jmp      0x140b3ca70
0000000140b3d116  4883c428             add      rsp, 0x28
0000000140b3d11a  c3                   ret      
