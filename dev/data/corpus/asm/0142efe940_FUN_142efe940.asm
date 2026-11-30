; 0x142efe940..0x142efe950 linear .pdata disassembly
0000000142efe940  57                   push     rdi
0000000142efe941  8bc2                 mov      eax, edx
0000000142efe943  488bf9               mov      rdi, rcx
0000000142efe946  498bc8               mov      rcx, r8
0000000142efe949  f3aa                 rep stosb byte ptr [rdi], al
0000000142efe94b  498bc1               mov      rax, r9
0000000142efe94e  5f                   pop      rdi
0000000142efe94f  c3                   ret      
