; 0x141b46f70..0x141b46fde linear .pdata disassembly
0000000141b46f70  4053                 push     rbx
0000000141b46f72  4883ec20             sub      rsp, 0x20
0000000141b46f76  448b8170020000       mov      r8d, dword ptr [rcx + 0x270]
0000000141b46f7d  488bd9               mov      rbx, rcx
0000000141b46f80  488b8968020000       mov      rcx, qword ptr [rcx + 0x268]
0000000141b46f87  4183c007             add      r8d, 7
0000000141b46f8b  41c1f803             sar      r8d, 3
0000000141b46f8f  baff000000           mov      edx, 0xff
0000000141b46f94  e827c40d00           call     0x141c233c0
0000000141b46f99  448b83a8020000       mov      r8d, dword ptr [rbx + 0x2a8]
0000000141b46fa0  baff000000           mov      edx, 0xff
0000000141b46fa5  488b8ba0020000       mov      rcx, qword ptr [rbx + 0x2a0]
0000000141b46fac  4183c007             add      r8d, 7
0000000141b46fb0  41c1f803             sar      r8d, 3
0000000141b46fb4  e807c40d00           call     0x141c233c0
0000000141b46fb9  448b83e0020000       mov      r8d, dword ptr [rbx + 0x2e0]
0000000141b46fc0  baff000000           mov      edx, 0xff
0000000141b46fc5  488b8bd8020000       mov      rcx, qword ptr [rbx + 0x2d8]
0000000141b46fcc  4183c007             add      r8d, 7
0000000141b46fd0  41c1f803             sar      r8d, 3
0000000141b46fd4  4883c420             add      rsp, 0x20
0000000141b46fd8  5b                   pop      rbx
0000000141b46fd9  e9e2c30d00           jmp      0x141c233c0
