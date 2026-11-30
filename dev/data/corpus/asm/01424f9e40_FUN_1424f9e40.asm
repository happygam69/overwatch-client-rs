; 0x1424f9e40..0x1424f9ea6 linear .pdata disassembly
00000001424f9e40  48895c2408           mov      qword ptr [rsp + 8], rbx
00000001424f9e45  4889742410           mov      qword ptr [rsp + 0x10], rsi
00000001424f9e4a  57                   push     rdi
00000001424f9e4b  4883ec20             sub      rsp, 0x20
00000001424f9e4f  488bf1               mov      rsi, rcx
00000001424f9e52  488bfa               mov      rdi, rdx
00000001424f9e55  488b4a10             mov      rcx, qword ptr [rdx + 0x10]
00000001424f9e59  4885c9               test     rcx, rcx
00000001424f9e5c  7416                 je       0x1424f9e74
00000001424f9e5e  b8ffffffff           mov      eax, 0xffffffff
00000001424f9e63  f00fc14108           lock xadd dword ptr [rcx + 8], eax
00000001424f9e68  83f801               cmp      eax, 1
00000001424f9e6b  7507                 jne      0x1424f9e74
00000001424f9e6d  90                   nop      
00000001424f9e6e  488b01               mov      rax, qword ptr [rcx]
00000001424f9e71  ff5008               call     qword ptr [rax + 8]
00000001424f9e74  488d8e98000000       lea      rcx, [rsi + 0x98]
00000001424f9e7b  e8a0ad1900           call     0x142694c20
00000001424f9e80  488bd7               mov      rdx, rdi
00000001424f9e83  488bce               mov      rcx, rsi
00000001424f9e86  e8d5a91900           call     0x142694860
00000001424f9e8b  488d8e98000000       lea      rcx, [rsi + 0x98]
00000001424f9e92  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
00000001424f9e97  488b742438           mov      rsi, qword ptr [rsp + 0x38]
00000001424f9e9c  4883c420             add      rsp, 0x20
00000001424f9ea0  5f                   pop      rdi
00000001424f9ea1  e9aaad1900           jmp      0x142694c50
