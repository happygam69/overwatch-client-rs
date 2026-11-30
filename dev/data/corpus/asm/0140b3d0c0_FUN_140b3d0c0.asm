; 0x140b3d0c0..0x140b3d0eb linear .pdata disassembly
0000000140b3d0c0  4883ec28             sub      rsp, 0x28
0000000140b3d0c4  33d2                 xor      edx, edx
0000000140b3d0c6  b9d0010000           mov      ecx, 0x1d0
0000000140b3d0cb  e8602e0701           call     0x141baff30
0000000140b3d0d0  4885c0               test     rax, rax
0000000140b3d0d3  7411                 je       0x140b3d0e6
0000000140b3d0d5  ba01000000           mov      edx, 1
0000000140b3d0da  488bc8               mov      rcx, rax
0000000140b3d0dd  4883c428             add      rsp, 0x28
0000000140b3d0e1  e9caf8ffff           jmp      0x140b3c9b0
0000000140b3d0e6  4883c428             add      rsp, 0x28
0000000140b3d0ea  c3                   ret      
