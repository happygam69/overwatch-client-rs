; 0x141febba0..0x141febc16 linear .pdata disassembly
0000000141febba0  48895c2410           mov      qword ptr [rsp + 0x10], rbx
0000000141febba5  57                   push     rdi
0000000141febba6  4883ec50             sub      rsp, 0x50
0000000141febbaa  488b058fa3ad01       mov      rax, qword ptr [rip + 0x1ada38f]
0000000141febbb1  4833c4               xor      rax, rsp
0000000141febbb4  4889442440           mov      qword ptr [rsp + 0x40], rax
0000000141febbb9  488bd1               mov      rdx, rcx
0000000141febbbc  4c8d442420           lea      r8, [rsp + 0x20]
0000000141febbc1  33ff                 xor      edi, edi
0000000141febbc3  488d0d16c61c02       lea      rcx, [rip + 0x21cc616]
0000000141febbca  48897c2438           mov      qword ptr [rsp + 0x38], rdi
0000000141febbcf  e83c3a0000           call     0x141fef610
0000000141febbd4  8b5c2420             mov      ebx, dword ptr [rsp + 0x20]
0000000141febbd8  84c0                 test     al, al
0000000141febbda  488b4c2438           mov      rcx, qword ptr [rsp + 0x38]
0000000141febbdf  0f44df               cmove    ebx, edi
0000000141febbe2  4885c9               test     rcx, rcx
0000000141febbe5  7415                 je       0x141febbfc
0000000141febbe7  baffffffff           mov      edx, 0xffffffff
0000000141febbec  f00fc15108           lock xadd dword ptr [rcx + 8], edx
0000000141febbf1  83ea01               sub      edx, 1
0000000141febbf4  7f06                 jg       0x141febbfc
0000000141febbf6  488b11               mov      rdx, qword ptr [rcx]
0000000141febbf9  ff5208               call     qword ptr [rdx + 8]
0000000141febbfc  8bc3                 mov      eax, ebx
0000000141febbfe  488b4c2440           mov      rcx, qword ptr [rsp + 0x40]
0000000141febc03  4833cc               xor      rcx, rsp
0000000141febc06  e835816d00           call     0x1426c3d40
0000000141febc0b  488b5c2468           mov      rbx, qword ptr [rsp + 0x68]
0000000141febc10  4883c450             add      rsp, 0x50
0000000141febc14  5f                   pop      rdi
0000000141febc15  c3                   ret      
