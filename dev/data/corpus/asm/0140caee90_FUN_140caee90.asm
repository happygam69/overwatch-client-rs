; 0x140caee90..0x140caeecd linear .pdata disassembly
0000000140caee90  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140caee95  4889742410           mov      qword ptr [rsp + 0x10], rsi
0000000140caee9a  57                   push     rdi
0000000140caee9b  4883ec20             sub      rsp, 0x20
0000000140caee9f  4881c1f0040000       add      rcx, 0x4f0
0000000140caeea6  418bf1               mov      esi, r9d
0000000140caeea9  418bd8               mov      ebx, r8d
0000000140caeeac  488bfa               mov      rdi, rdx
0000000140caeeaf  e86c478cff           call     0x140573620
0000000140caeeb4  895808               mov      dword ptr [rax + 8], ebx
0000000140caeeb7  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000140caeebc  89700c               mov      dword ptr [rax + 0xc], esi
0000000140caeebf  488b742438           mov      rsi, qword ptr [rsp + 0x38]
0000000140caeec4  488938               mov      qword ptr [rax], rdi
0000000140caeec7  4883c420             add      rsp, 0x20
0000000140caeecb  5f                   pop      rdi
0000000140caeecc  c3                   ret      
