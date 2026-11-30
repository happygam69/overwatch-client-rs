; 0x1424f9fa0..0x1424f9fdf linear .pdata disassembly
00000001424f9fa0  4889542410           mov      qword ptr [rsp + 0x10], rdx
00000001424f9fa5  53                   push     rbx
00000001424f9fa6  4883ec20             sub      rsp, 0x20
00000001424f9faa  488bd9               mov      rbx, rcx
00000001424f9fad  488d542438           lea      rdx, [rsp + 0x38]
00000001424f9fb2  4883c148             add      rcx, 0x48
00000001424f9fb6  e83572ffff           call     0x1424f11f0
00000001424f9fbb  807b1200             cmp      byte ptr [rbx + 0x12], 0
00000001424f9fbf  7418                 je       0x1424f9fd9
00000001424f9fc1  837b6c00             cmp      dword ptr [rbx + 0x6c], 0
00000001424f9fc5  7512                 jne      0x1424f9fd9
00000001424f9fc7  488d4b40             lea      rcx, [rbx + 0x40]
00000001424f9fcb  c6431200             mov      byte ptr [rbx + 0x12], 0
00000001424f9fcf  4883c420             add      rsp, 0x20
00000001424f9fd3  5b                   pop      rbx
00000001424f9fd4  e9f73a1a00           jmp      0x14269dad0
00000001424f9fd9  4883c420             add      rsp, 0x20
00000001424f9fdd  5b                   pop      rbx
00000001424f9fde  c3                   ret      
