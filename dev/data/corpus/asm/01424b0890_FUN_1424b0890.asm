; 0x1424b0890..0x1424b08de linear .pdata disassembly
00000001424b0890  4883ec58             sub      rsp, 0x58
00000001424b0894  488b4908             mov      rcx, qword ptr [rcx + 8]
00000001424b0898  410fb6c1             movzx    eax, r9b
00000001424b089c  4881c1f8030000       add      rcx, 0x3f8
00000001424b08a3  4d8b4810             mov      r9, qword ptr [r8 + 0x10]
00000001424b08a7  89442440             mov      dword ptr [rsp + 0x40], eax
00000001424b08ab  418b400c             mov      eax, dword ptr [r8 + 0xc]
00000001424b08af  89442438             mov      dword ptr [rsp + 0x38], eax
00000001424b08b3  418b4008             mov      eax, dword ptr [r8 + 8]
00000001424b08b7  89442430             mov      dword ptr [rsp + 0x30], eax
00000001424b08bb  418b4004             mov      eax, dword ptr [r8 + 4]
00000001424b08bf  89442428             mov      dword ptr [rsp + 0x28], eax
00000001424b08c3  418b00               mov      eax, dword ptr [r8]
00000001424b08c6  4c8bc2               mov      r8, rdx
00000001424b08c9  488b158815fc00       mov      rdx, qword ptr [rip + 0xfc1588]
00000001424b08d0  89442420             mov      dword ptr [rsp + 0x20], eax
00000001424b08d4  e8f704feff           call     0x142490dd0
00000001424b08d9  4883c458             add      rsp, 0x58
00000001424b08dd  c3                   ret      
