; 0x140b3d000..0x140b3d02b linear .pdata disassembly
0000000140b3d000  4883ec28             sub      rsp, 0x28
0000000140b3d004  33d2                 xor      edx, edx
0000000140b3d006  b9d0010000           mov      ecx, 0x1d0
0000000140b3d00b  e8202f0701           call     0x141baff30
0000000140b3d010  4885c0               test     rax, rax
0000000140b3d013  7411                 je       0x140b3d026
0000000140b3d015  ba01000000           mov      edx, 1
0000000140b3d01a  488bc8               mov      rcx, rax
0000000140b3d01d  4883c428             add      rsp, 0x28
0000000140b3d021  e98af6ffff           jmp      0x140b3c6b0
0000000140b3d026  4883c428             add      rsp, 0x28
0000000140b3d02a  c3                   ret      
