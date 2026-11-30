; 0x142cd44c0..0x142cd4530 linear .pdata disassembly
0000000142cd44c0  4889742410           mov      qword ptr [rsp + 0x10], rsi
0000000142cd44c5  57                   push     rdi
0000000142cd44c6  4883ec20             sub      rsp, 0x20
0000000142cd44ca  448b4124             mov      r8d, dword ptr [rcx + 0x24]
0000000142cd44ce  488bf2               mov      rsi, rdx
0000000142cd44d1  488bf9               mov      rdi, rcx
0000000142cd44d4  4183f8ff             cmp      r8d, -1
0000000142cd44d8  7444                 je       0x142cd451e
0000000142cd44da  48895c2430           mov      qword ptr [rsp + 0x30], rbx
0000000142cd44df  90                   nop      
0000000142cd44e0  4963c0               movsxd   rax, r8d
0000000142cd44e3  488bd6               mov      rdx, rsi
0000000142cd44e6  488bcf               mov      rcx, rdi
0000000142cd44e9  4c8d0c40             lea      r9, [rax + rax*2]
0000000142cd44ed  488b86b8020000       mov      rax, qword ptr [rsi + 0x2b8]
0000000142cd44f4  49c1e106             shl      r9, 6
0000000142cd44f8  418b5c0154           mov      ebx, dword ptr [r9 + rax + 0x54]
0000000142cd44fd  e82e000000           call     0x142cd4530
0000000142cd4502  448bc3               mov      r8d, ebx
0000000142cd4505  83fbff               cmp      ebx, -1
0000000142cd4508  75d6                 jne      0x142cd44e0
0000000142cd450a  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000142cd450f  44894724             mov      dword ptr [rdi + 0x24], r8d
0000000142cd4513  488b742438           mov      rsi, qword ptr [rsp + 0x38]
0000000142cd4518  4883c420             add      rsp, 0x20
0000000142cd451c  5f                   pop      rdi
0000000142cd451d  c3                   ret      
0000000142cd451e  488b742438           mov      rsi, qword ptr [rsp + 0x38]
0000000142cd4523  c74124ffffffff       mov      dword ptr [rcx + 0x24], 0xffffffff
0000000142cd452a  4883c420             add      rsp, 0x20
0000000142cd452e  5f                   pop      rdi
0000000142cd452f  c3                   ret      
