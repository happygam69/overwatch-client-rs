; 0x1424e9210..0x1424e9258 linear .pdata disassembly
00000001424e9210  48895c2408           mov      qword ptr [rsp + 8], rbx
00000001424e9215  57                   push     rdi
00000001424e9216  4883ec20             sub      rsp, 0x20
00000001424e921a  488bd9               mov      rbx, rcx
00000001424e921d  0fb6fa               movzx    edi, dl
00000001424e9220  488b89a8000000       mov      rcx, qword ptr [rcx + 0xa8]
00000001424e9227  4885c9               test     rcx, rcx
00000001424e922a  7409                 je       0x1424e9235
00000001424e922c  84d2                 test     dl, dl
00000001424e922e  7405                 je       0x1424e9235
00000001424e9230  e8ab11ffff           call     0x1424da3e0
00000001424e9235  ba01000000           mov      edx, 1
00000001424e923a  488bcb               mov      rcx, rbx
00000001424e923d  e83eb3fdff           call     0x1424c4580
00000001424e9242  400fb6d7             movzx    edx, dil
00000001424e9246  488bcb               mov      rcx, rbx
00000001424e9249  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
00000001424e924e  4883c420             add      rsp, 0x20
00000001424e9252  5f                   pop      rdi
00000001424e9253  e9386ffaff           jmp      0x142490190
