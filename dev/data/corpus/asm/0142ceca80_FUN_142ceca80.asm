; 0x142ceca80..0x142cecb0f linear .pdata disassembly
0000000142ceca80  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142ceca85  4c8b4210             mov      r8, qword ptr [rdx + 0x10]
0000000142ceca89  4c8bda               mov      r11, rdx
0000000142ceca8c  488b4210             mov      rax, qword ptr [rdx + 0x10]
0000000142ceca90  488bd9               mov      rbx, rcx
0000000142ceca93  48f76908             imul     qword ptr [rcx + 8]
0000000142ceca97  4c8b4910             mov      r9, qword ptr [rcx + 0x10]
0000000142ceca9b  488bc8               mov      rcx, rax
0000000142ceca9e  49c1e93f             shr      r9, 0x3f
0000000142cecaa2  488b4310             mov      rax, qword ptr [rbx + 0x10]
0000000142cecaa6  4c8bd2               mov      r10, rdx
0000000142cecaa9  49f76b08             imul     qword ptr [r11 + 8]
0000000142cecaad  49c1e83f             shr      r8, 0x3f
0000000142cecab1  4c3bd2               cmp      r10, rdx
0000000142cecab4  7f44                 jg       0x142cecafa
0000000142cecab6  7c31                 jl       0x142cecae9
0000000142cecab8  483bc8               cmp      rcx, rax
0000000142cecabb  773d                 ja       0x142cecafa
0000000142cecabd  722a                 jb       0x142cecae9
0000000142cecabf  498b4310             mov      rax, qword ptr [r11 + 0x10]
0000000142cecac3  48f72b               imul     qword ptr [rbx]
0000000142cecac6  488bc8               mov      rcx, rax
0000000142cecac9  4c8bd2               mov      r10, rdx
0000000142cecacc  488b4310             mov      rax, qword ptr [rbx + 0x10]
0000000142cecad0  49f72b               imul     qword ptr [r11]
0000000142cecad3  4c3bd2               cmp      r10, rdx
0000000142cecad6  7c22                 jl       0x142cecafa
0000000142cecad8  7f0f                 jg       0x142cecae9
0000000142cecada  483bc8               cmp      rcx, rax
0000000142cecadd  721b                 jb       0x142cecafa
0000000142cecadf  7708                 ja       0x142cecae9
0000000142cecae1  33c0                 xor      eax, eax
0000000142cecae3  488b5c2408           mov      rbx, qword ptr [rsp + 8]
0000000142cecae8  c3                   ret      
0000000142cecae9  4533c1               xor      r8d, r9d
0000000142cecaec  428d0445ffffffff     lea      eax, [r8*2 - 1]
0000000142cecaf4  488b5c2408           mov      rbx, qword ptr [rsp + 8]
0000000142cecaf9  c3                   ret      
0000000142cecafa  488b5c2408           mov      rbx, qword ptr [rsp + 8]
0000000142cecaff  4533c1               xor      r8d, r9d
0000000142cecb02  4183f001             xor      r8d, 1
0000000142cecb06  428d0445ffffffff     lea      eax, [r8*2 - 1]
0000000142cecb0e  c3                   ret      
