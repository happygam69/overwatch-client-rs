; 0x1424f9f40..0x1424f9f8b linear .pdata disassembly
00000001424f9f40  48895c2408           mov      qword ptr [rsp + 8], rbx
00000001424f9f45  57                   push     rdi
00000001424f9f46  4883ec20             sub      rsp, 0x20
00000001424f9f4a  488bd9               mov      rbx, rcx
00000001424f9f4d  4883c138             add      rcx, 0x38
00000001424f9f51  e8caac1900           call     0x142694c20
00000001424f9f56  837b6c00             cmp      dword ptr [rbx + 0x6c], 0
00000001424f9f5a  488d4b38             lea      rcx, [rbx + 0x38]
00000001424f9f5e  750f                 jne      0x1424f9f6f
00000001424f9f60  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
00000001424f9f65  4883c420             add      rsp, 0x20
00000001424f9f69  5f                   pop      rdi
00000001424f9f6a  e9e1ac1900           jmp      0x142694c50
00000001424f9f6f  c6431201             mov      byte ptr [rbx + 0x12], 1
00000001424f9f73  e8d8ac1900           call     0x142694c50
00000001424f9f78  488d4b40             lea      rcx, [rbx + 0x40]
00000001424f9f7c  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
00000001424f9f81  4883c420             add      rsp, 0x20
00000001424f9f85  5f                   pop      rdi
00000001424f9f86  e9b53b1a00           jmp      0x14269db40
