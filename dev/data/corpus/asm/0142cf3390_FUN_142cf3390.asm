; 0x142cf3390..0x142cf33ac linear .pdata disassembly
0000000142cf3390  83faff               cmp      edx, -1
0000000142cf3393  7416                 je       0x142cf33ab
0000000142cf3395  89542410             mov      dword ptr [rsp + 0x10], edx
0000000142cf3399  4883ec28             sub      rsp, 0x28
0000000142cf339d  488d542438           lea      rdx, [rsp + 0x38]
0000000142cf33a2  e8998b44ff           call     0x14213bf40
0000000142cf33a7  4883c428             add      rsp, 0x28
0000000142cf33ab  c3                   ret      
