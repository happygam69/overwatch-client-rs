; 0x140cb69d0..0x140cb6a0a linear .pdata disassembly
0000000140cb69d0  4885c9               test     rcx, rcx
0000000140cb69d3  7434                 je       0x140cb6a09
0000000140cb69d5  53                   push     rbx
0000000140cb69d6  4883ec20             sub      rsp, 0x20
0000000140cb69da  4883b9d81a000000     cmp      qword ptr [rcx + 0x1ad8], 0
0000000140cb69e2  488bd9               mov      rbx, rcx
0000000140cb69e5  741d                 je       0x140cb6a04
0000000140cb69e7  e86428ffff           call     0x140ca9250
0000000140cb69ec  83bba800000000       cmp      dword ptr [rbx + 0xa8], 0
0000000140cb69f3  c6837c1a000000       mov      byte ptr [rbx + 0x1a7c], 0
0000000140cb69fa  7e08                 jle      0x140cb6a04
0000000140cb69fc  488bcb               mov      rcx, rbx
0000000140cb69ff  e83cc20000           call     0x140cc2c40
0000000140cb6a04  4883c420             add      rsp, 0x20
0000000140cb6a08  5b                   pop      rbx
0000000140cb6a09  c3                   ret      
