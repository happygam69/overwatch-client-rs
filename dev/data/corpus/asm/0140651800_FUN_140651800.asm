; 0x140651800..0x14065184e linear .pdata disassembly
0000000140651800  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140651805  4889742410           mov      qword ptr [rsp + 0x10], rsi
000000014065180a  57                   push     rdi
000000014065180b  4883ec30             sub      rsp, 0x30
000000014065180f  488b0dfadb5203       mov      rcx, qword ptr [rip + 0x352dbfa]
0000000140651816  498bd9               mov      rbx, r9
0000000140651819  498bf8               mov      rdi, r8
000000014065181c  488bf2               mov      rsi, rdx
000000014065181f  e86cc6f0ff           call     0x14055de90
0000000140651824  488b0de5db5203       mov      rcx, qword ptr [rip + 0x352dbe5]
000000014065182b  4c8bcf               mov      r9, rdi
000000014065182e  4c8bc6               mov      r8, rsi
0000000140651831  48895c2420           mov      qword ptr [rsp + 0x20], rbx
0000000140651836  488bd0               mov      rdx, rax
0000000140651839  e8622c5900           call     0x140be44a0
000000014065183e  488b5c2440           mov      rbx, qword ptr [rsp + 0x40]
0000000140651843  488b742448           mov      rsi, qword ptr [rsp + 0x48]
0000000140651848  4883c430             add      rsp, 0x30
000000014065184c  5f                   pop      rdi
000000014065184d  c3                   ret      
