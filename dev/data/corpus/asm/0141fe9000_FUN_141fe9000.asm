; 0x141fe9000..0x141fe9025 linear .pdata disassembly
0000000141fe9000  4889542410           mov      qword ptr [rsp + 0x10], rdx
0000000141fe9005  4883ec28             sub      rsp, 0x28
0000000141fe9009  4881c160010000       add      rcx, 0x160
0000000141fe9010  488d542438           lea      rdx, [rsp + 0x38]
0000000141fe9015  e866fb61fe           call     0x140608b80
0000000141fe901a  4885c0               test     rax, rax
0000000141fe901d  0f95c0               setne    al
0000000141fe9020  4883c428             add      rsp, 0x28
0000000141fe9024  c3                   ret      
