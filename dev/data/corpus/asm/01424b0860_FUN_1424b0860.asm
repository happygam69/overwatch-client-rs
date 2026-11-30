; 0x1424b0860..0x1424b0881 linear .pdata disassembly
00000001424b0860  89542410             mov      dword ptr [rsp + 0x10], edx
00000001424b0864  4883ec28             sub      rsp, 0x28
00000001424b0868  488b4910             mov      rcx, qword ptr [rcx + 0x10]
00000001424b086c  4885c9               test     rcx, rcx
00000001424b086f  740b                 je       0x1424b087c
00000001424b0871  488b01               mov      rax, qword ptr [rcx]
00000001424b0874  488d542438           lea      rdx, [rsp + 0x38]
00000001424b0879  ff5008               call     qword ptr [rax + 8]
00000001424b087c  4883c428             add      rsp, 0x28
00000001424b0880  c3                   ret      
