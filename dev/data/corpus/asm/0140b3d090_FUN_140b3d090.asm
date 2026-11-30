; 0x140b3d090..0x140b3d0bb linear .pdata disassembly
0000000140b3d090  4883ec28             sub      rsp, 0x28
0000000140b3d094  33d2                 xor      edx, edx
0000000140b3d096  b9d0010000           mov      ecx, 0x1d0
0000000140b3d09b  e8902e0701           call     0x141baff30
0000000140b3d0a0  4885c0               test     rax, rax
0000000140b3d0a3  7411                 je       0x140b3d0b6
0000000140b3d0a5  ba01000000           mov      edx, 1
0000000140b3d0aa  488bc8               mov      rcx, rax
0000000140b3d0ad  4883c428             add      rsp, 0x28
0000000140b3d0b1  e93af8ffff           jmp      0x140b3c8f0
0000000140b3d0b6  4883c428             add      rsp, 0x28
0000000140b3d0ba  c3                   ret      
