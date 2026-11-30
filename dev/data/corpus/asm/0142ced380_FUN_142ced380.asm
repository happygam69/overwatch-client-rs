; 0x142ced380..0x142ced42a linear .pdata disassembly
0000000142ced380  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142ced385  48897c2410           mov      qword ptr [rsp + 0x10], rdi
0000000142ced38a  488b5a10             mov      rbx, qword ptr [rdx + 0x10]
0000000142ced38e  4c8bd2               mov      r10, rdx
0000000142ced391  4c8b4110             mov      r8, qword ptr [rcx + 0x10]
0000000142ced395  488bf9               mov      rdi, rcx
0000000142ced398  488b4210             mov      rax, qword ptr [rdx + 0x10]
0000000142ced39c  49c1e83f             shr      r8, 0x3f
0000000142ced3a0  48c1eb3f             shr      rbx, 0x3f
0000000142ced3a4  443bc3               cmp      r8d, ebx
0000000142ced3a7  410f95c3             setne    r11b
0000000142ced3ab  48f76908             imul     qword ptr [rcx + 8]
0000000142ced3af  488bc8               mov      rcx, rax
0000000142ced3b2  4c8bca               mov      r9, rdx
0000000142ced3b5  488b4710             mov      rax, qword ptr [rdi + 0x10]
0000000142ced3b9  49f76a08             imul     qword ptr [r10 + 8]
0000000142ced3bd  4c3bca               cmp      r9, rdx
0000000142ced3c0  7f52                 jg       0x142ced414
0000000142ced3c2  7c41                 jl       0x142ced405
0000000142ced3c4  483bc8               cmp      rcx, rax
0000000142ced3c7  774b                 ja       0x142ced414
0000000142ced3c9  723a                 jb       0x142ced405
0000000142ced3cb  498b4210             mov      rax, qword ptr [r10 + 0x10]
0000000142ced3cf  48f72f               imul     qword ptr [rdi]
0000000142ced3d2  4c8bc8               mov      r9, rax
0000000142ced3d5  488bca               mov      rcx, rdx
0000000142ced3d8  488b4710             mov      rax, qword ptr [rdi + 0x10]
0000000142ced3dc  49f72a               imul     qword ptr [r10]
0000000142ced3df  4c8bd0               mov      r10, rax
0000000142ced3e2  483bca               cmp      rcx, rdx
0000000142ced3e5  7c2d                 jl       0x142ced414
0000000142ced3e7  7f1c                 jg       0x142ced405
0000000142ced3e9  4c3bc8               cmp      r9, rax
0000000142ced3ec  7226                 jb       0x142ced414
0000000142ced3ee  33c0                 xor      eax, eax
0000000142ced3f0  410fb6cb             movzx    ecx, r11b
0000000142ced3f4  4d3bca               cmp      r9, r10
0000000142ced3f7  0f47c1               cmova    eax, ecx
0000000142ced3fa  488b5c2408           mov      rbx, qword ptr [rsp + 8]
0000000142ced3ff  488b7c2410           mov      rdi, qword ptr [rsp + 0x10]
0000000142ced404  c3                   ret      
0000000142ced405  410fb6c3             movzx    eax, r11b
0000000142ced409  488b5c2408           mov      rbx, qword ptr [rsp + 8]
0000000142ced40e  488b7c2410           mov      rdi, qword ptr [rsp + 0x10]
0000000142ced413  c3                   ret      
0000000142ced414  488b7c2410           mov      rdi, qword ptr [rsp + 0x10]
0000000142ced419  4432c3               xor      r8b, bl
0000000142ced41c  488b5c2408           mov      rbx, qword ptr [rsp + 8]
0000000142ced421  4180f001             xor      r8b, 1
0000000142ced425  410fb6c0             movzx    eax, r8b
0000000142ced429  c3                   ret      
