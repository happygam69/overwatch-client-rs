; 0x142ced460..0x142ced50a linear .pdata disassembly
0000000142ced460  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142ced465  48897c2410           mov      qword ptr [rsp + 0x10], rdi
0000000142ced46a  488b5a10             mov      rbx, qword ptr [rdx + 0x10]
0000000142ced46e  4c8bd2               mov      r10, rdx
0000000142ced471  4c8b4110             mov      r8, qword ptr [rcx + 0x10]
0000000142ced475  488bf9               mov      rdi, rcx
0000000142ced478  488b4210             mov      rax, qword ptr [rdx + 0x10]
0000000142ced47c  49c1e83f             shr      r8, 0x3f
0000000142ced480  48c1eb3f             shr      rbx, 0x3f
0000000142ced484  443bc3               cmp      r8d, ebx
0000000142ced487  410f95c3             setne    r11b
0000000142ced48b  48f729               imul     qword ptr [rcx]
0000000142ced48e  488bc8               mov      rcx, rax
0000000142ced491  4c8bca               mov      r9, rdx
0000000142ced494  488b4710             mov      rax, qword ptr [rdi + 0x10]
0000000142ced498  49f72a               imul     qword ptr [r10]
0000000142ced49b  4c3bca               cmp      r9, rdx
0000000142ced49e  7c54                 jl       0x142ced4f4
0000000142ced4a0  7f43                 jg       0x142ced4e5
0000000142ced4a2  483bc8               cmp      rcx, rax
0000000142ced4a5  724d                 jb       0x142ced4f4
0000000142ced4a7  773c                 ja       0x142ced4e5
0000000142ced4a9  498b4210             mov      rax, qword ptr [r10 + 0x10]
0000000142ced4ad  48f76f08             imul     qword ptr [rdi + 8]
0000000142ced4b1  4c8bc8               mov      r9, rax
0000000142ced4b4  488bca               mov      rcx, rdx
0000000142ced4b7  488b4710             mov      rax, qword ptr [rdi + 0x10]
0000000142ced4bb  49f76a08             imul     qword ptr [r10 + 8]
0000000142ced4bf  4c8bd0               mov      r10, rax
0000000142ced4c2  483bca               cmp      rcx, rdx
0000000142ced4c5  7c2d                 jl       0x142ced4f4
0000000142ced4c7  7f1c                 jg       0x142ced4e5
0000000142ced4c9  4c3bc8               cmp      r9, rax
0000000142ced4cc  7226                 jb       0x142ced4f4
0000000142ced4ce  33c0                 xor      eax, eax
0000000142ced4d0  410fb6cb             movzx    ecx, r11b
0000000142ced4d4  4d3bca               cmp      r9, r10
0000000142ced4d7  0f47c1               cmova    eax, ecx
0000000142ced4da  488b5c2408           mov      rbx, qword ptr [rsp + 8]
0000000142ced4df  488b7c2410           mov      rdi, qword ptr [rsp + 0x10]
0000000142ced4e4  c3                   ret      
0000000142ced4e5  410fb6c3             movzx    eax, r11b
0000000142ced4e9  488b5c2408           mov      rbx, qword ptr [rsp + 8]
0000000142ced4ee  488b7c2410           mov      rdi, qword ptr [rsp + 0x10]
0000000142ced4f3  c3                   ret      
0000000142ced4f4  488b7c2410           mov      rdi, qword ptr [rsp + 0x10]
0000000142ced4f9  4432c3               xor      r8b, bl
0000000142ced4fc  488b5c2408           mov      rbx, qword ptr [rsp + 8]
0000000142ced501  4180f001             xor      r8b, 1
0000000142ced505  410fb6c0             movzx    eax, r8b
0000000142ced509  c3                   ret      
