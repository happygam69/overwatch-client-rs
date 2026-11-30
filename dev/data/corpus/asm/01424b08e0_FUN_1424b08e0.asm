; 0x1424b08e0..0x1424b0901 linear .pdata disassembly
00000001424b08e0  89542410             mov      dword ptr [rsp + 0x10], edx
00000001424b08e4  4883ec28             sub      rsp, 0x28
00000001424b08e8  488b4910             mov      rcx, qword ptr [rcx + 0x10]
00000001424b08ec  4885c9               test     rcx, rcx
00000001424b08ef  740b                 je       0x1424b08fc
00000001424b08f1  488b01               mov      rax, qword ptr [rcx]
00000001424b08f4  488d542438           lea      rdx, [rsp + 0x38]
00000001424b08f9  ff5010               call     qword ptr [rax + 0x10]
00000001424b08fc  4883c428             add      rsp, 0x28
00000001424b0900  c3                   ret      
