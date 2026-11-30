; 0x140b3d120..0x140b3d14b linear .pdata disassembly
0000000140b3d120  4883ec28             sub      rsp, 0x28
0000000140b3d124  33d2                 xor      edx, edx
0000000140b3d126  b910020000           mov      ecx, 0x210
0000000140b3d12b  e8002e0701           call     0x141baff30
0000000140b3d130  4885c0               test     rax, rax
0000000140b3d133  7411                 je       0x140b3d146
0000000140b3d135  ba01000000           mov      edx, 1
0000000140b3d13a  488bc8               mov      rcx, rax
0000000140b3d13d  4883c428             add      rsp, 0x28
0000000140b3d141  e9eaf9ffff           jmp      0x140b3cb30
0000000140b3d146  4883c428             add      rsp, 0x28
0000000140b3d14a  c3                   ret      
