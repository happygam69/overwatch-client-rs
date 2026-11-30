; 0x140b3d030..0x140b3d05b linear .pdata disassembly
0000000140b3d030  4883ec28             sub      rsp, 0x28
0000000140b3d034  33d2                 xor      edx, edx
0000000140b3d036  b9f8010000           mov      ecx, 0x1f8
0000000140b3d03b  e8f02e0701           call     0x141baff30
0000000140b3d040  4885c0               test     rax, rax
0000000140b3d043  7411                 je       0x140b3d056
0000000140b3d045  ba01000000           mov      edx, 1
0000000140b3d04a  488bc8               mov      rcx, rax
0000000140b3d04d  4883c428             add      rsp, 0x28
0000000140b3d051  e91af7ffff           jmp      0x140b3c770
0000000140b3d056  4883c428             add      rsp, 0x28
0000000140b3d05a  c3                   ret      
