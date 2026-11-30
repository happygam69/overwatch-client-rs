; 0x141febc50..0x141febc75 linear .pdata disassembly
0000000141febc50  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000141febc55  57                   push     rdi
0000000141febc56  4883ec20             sub      rsp, 0x20
0000000141febc5a  4863da               movsxd   rbx, edx
0000000141febc5d  488bf9               mov      rdi, rcx
0000000141febc60  e83b33c6ff           call     0x141c4efa0
0000000141febc65  488944df28           mov      qword ptr [rdi + rbx*8 + 0x28], rax
0000000141febc6a  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000141febc6f  4883c420             add      rsp, 0x20
0000000141febc73  5f                   pop      rdi
0000000141febc74  c3                   ret      
