; 0x142cc4230..0x142cc4316 linear .pdata disassembly
0000000142cc4230  4053                 push     rbx
0000000142cc4232  4883ec20             sub      rsp, 0x20
0000000142cc4236  488bc1               mov      rax, rcx
0000000142cc4239  488bd9               mov      rbx, rcx
0000000142cc423c  48c1e830             shr      rax, 0x30
0000000142cc4240  b9ff3f0000           mov      ecx, 0x3fff
0000000142cc4245  663bc8               cmp      cx, ax
0000000142cc4248  0f86c2000000         jbe      0x142cc4310
0000000142cc424e  488bc8               mov      rcx, rax
0000000142cc4251  488b0568c95d01       mov      rax, qword ptr [rip + 0x15dc968]
0000000142cc4258  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000142cc425c  48b8aac67ed91c7039c4 movabs   rax, 0xc439701cd97ec6aa
0000000142cc4266  483bd0               cmp      rdx, rax
0000000142cc4269  0f84a1000000         je       0x142cc4310
0000000142cc426f  48897c2438           mov      qword ptr [rsp + 0x38], rdi
0000000142cc4274  48b85c26ccada50b6077 movabs   rax, 0x77600ba5adcc265c
0000000142cc427e  48bfb25f4dd4889b26b3 movabs   rdi, 0xb3269b88d44d5fb2
0000000142cc4288  4803fa               add      rdi, rdx
0000000142cc428b  4833f8               xor      rdi, rax
0000000142cc428e  8b875c010000         mov      eax, dword ptr [rdi + 0x15c]
0000000142cc4294  90                   nop      
0000000142cc4295  85c0                 test     eax, eax
0000000142cc4297  7572                 jne      0x142cc430b
0000000142cc4299  85db                 test     ebx, ebx
0000000142cc429b  786e                 js       0x142cc430b
0000000142cc429d  3b9f9c030000         cmp      ebx, dword ptr [rdi + 0x39c]
0000000142cc42a3  7d66                 jge      0x142cc430b
0000000142cc42a5  488b8f90030000       mov      rcx, qword ptr [rdi + 0x390]
0000000142cc42ac  4863c3               movsxd   rax, ebx
0000000142cc42af  4889742430           mov      qword ptr [rsp + 0x30], rsi
0000000142cc42b4  4869f0e0000000       imul     rsi, rax, 0xe0
0000000142cc42bb  4803ce               add      rcx, rsi
0000000142cc42be  3999ac000000         cmp      dword ptr [rcx + 0xac], ebx
0000000142cc42c4  7540                 jne      0x142cc4306
0000000142cc42c6  488bc3               mov      rax, rbx
0000000142cc42c9  48c1e820             shr      rax, 0x20
0000000142cc42cd  663981d0000000       cmp      word ptr [rcx + 0xd0], ax
0000000142cc42d4  7530                 jne      0x142cc4306
0000000142cc42d6  83fbff               cmp      ebx, -1
0000000142cc42d9  742b                 je       0x142cc4306
0000000142cc42db  448bc3               mov      r8d, ebx
0000000142cc42de  488bd7               mov      rdx, rdi
0000000142cc42e1  e80a530100           call     0x142cd95f0
0000000142cc42e6  8b87a4030000         mov      eax, dword ptr [rdi + 0x3a4]
0000000142cc42ec  488b8f90030000       mov      rcx, qword ptr [rdi + 0x390]
0000000142cc42f3  898431ac000000       mov      dword ptr [rcx + rsi + 0xac], eax
0000000142cc42fa  ff8f98030000         dec      dword ptr [rdi + 0x398]
0000000142cc4300  899fa4030000         mov      dword ptr [rdi + 0x3a4], ebx
0000000142cc4306  488b742430           mov      rsi, qword ptr [rsp + 0x30]
0000000142cc430b  488b7c2438           mov      rdi, qword ptr [rsp + 0x38]
0000000142cc4310  4883c420             add      rsp, 0x20
0000000142cc4314  5b                   pop      rbx
0000000142cc4315  c3                   ret      
