; 0x1424cef70..0x1424cefd1 linear .pdata disassembly
00000001424cef70  48895c2408           mov      qword ptr [rsp + 8], rbx
00000001424cef75  4889742410           mov      qword ptr [rsp + 0x10], rsi
00000001424cef7a  57                   push     rdi
00000001424cef7b  4883ec20             sub      rsp, 0x20
00000001424cef7f  498bf8               mov      rdi, r8
00000001424cef82  488bf2               mov      rsi, rdx
00000001424cef85  488bd7               mov      rdx, rdi
00000001424cef88  4d8d4110             lea      r8, [r9 + 0x10]
00000001424cef8c  488bce               mov      rcx, rsi
00000001424cef8f  498bd9               mov      rbx, r9
00000001424cef92  e879d5ffff           call     0x1424cc510
00000001424cef97  84c0                 test     al, al
00000001424cef99  7424                 je       0x1424cefbf
00000001424cef9b  4c8d4324             lea      r8, [rbx + 0x24]
00000001424cef9f  488bd7               mov      rdx, rdi
00000001424cefa2  488bce               mov      rcx, rsi
00000001424cefa5  e866d5ffff           call     0x1424cc510
00000001424cefaa  84c0                 test     al, al
00000001424cefac  0f95c0               setne    al
00000001424cefaf  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
00000001424cefb4  488b742438           mov      rsi, qword ptr [rsp + 0x38]
00000001424cefb9  4883c420             add      rsp, 0x20
00000001424cefbd  5f                   pop      rdi
00000001424cefbe  c3                   ret      
00000001424cefbf  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
00000001424cefc4  32c0                 xor      al, al
00000001424cefc6  488b742438           mov      rsi, qword ptr [rsp + 0x38]
00000001424cefcb  4883c420             add      rsp, 0x20
00000001424cefcf  5f                   pop      rdi
00000001424cefd0  c3                   ret      
