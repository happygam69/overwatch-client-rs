; 0x142cc4320..0x142cc43fb linear .pdata disassembly
0000000142cc4320  4053                 push     rbx
0000000142cc4322  4883ec20             sub      rsp, 0x20
0000000142cc4326  488bc1               mov      rax, rcx
0000000142cc4329  488bd9               mov      rbx, rcx
0000000142cc432c  48c1e830             shr      rax, 0x30
0000000142cc4330  b9ff3f0000           mov      ecx, 0x3fff
0000000142cc4335  663bc8               cmp      cx, ax
0000000142cc4338  0f86b7000000         jbe      0x142cc43f5
0000000142cc433e  488bc8               mov      rcx, rax
0000000142cc4341  488b0578c85d01       mov      rax, qword ptr [rip + 0x15dc878]
0000000142cc4348  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000142cc434c  48b8aac67ed91c7039c4 movabs   rax, 0xc439701cd97ec6aa
0000000142cc4356  483bd0               cmp      rdx, rax
0000000142cc4359  0f8496000000         je       0x142cc43f5
0000000142cc435f  48897c2438           mov      qword ptr [rsp + 0x38], rdi
0000000142cc4364  48b85c26ccada50b6077 movabs   rax, 0x77600ba5adcc265c
0000000142cc436e  48bfb25f4dd4889b26b3 movabs   rdi, 0xb3269b88d44d5fb2
0000000142cc4378  4803fa               add      rdi, rdx
0000000142cc437b  4833f8               xor      rdi, rax
0000000142cc437e  8b875c010000         mov      eax, dword ptr [rdi + 0x15c]
0000000142cc4384  90                   nop      
0000000142cc4385  85c0                 test     eax, eax
0000000142cc4387  7567                 jne      0x142cc43f0
0000000142cc4389  85db                 test     ebx, ebx
0000000142cc438b  7863                 js       0x142cc43f0
0000000142cc438d  3b9fac020000         cmp      ebx, dword ptr [rdi + 0x2ac]
0000000142cc4393  7d5b                 jge      0x142cc43f0
0000000142cc4395  488b8fa0020000       mov      rcx, qword ptr [rdi + 0x2a0]
0000000142cc439c  4889742430           mov      qword ptr [rsp + 0x30], rsi
0000000142cc43a1  4863c3               movsxd   rax, ebx
0000000142cc43a4  488d3480             lea      rsi, [rax + rax*4]
0000000142cc43a8  48c1e604             shl      rsi, 4
0000000142cc43ac  4803ce               add      rcx, rsi
0000000142cc43af  395920               cmp      dword ptr [rcx + 0x20], ebx
0000000142cc43b2  7537                 jne      0x142cc43eb
0000000142cc43b4  488bc3               mov      rax, rbx
0000000142cc43b7  48c1e820             shr      rax, 0x20
0000000142cc43bb  66394134             cmp      word ptr [rcx + 0x34], ax
0000000142cc43bf  752a                 jne      0x142cc43eb
0000000142cc43c1  83fbff               cmp      ebx, -1
0000000142cc43c4  7425                 je       0x142cc43eb
0000000142cc43c6  488bd7               mov      rdx, rdi
0000000142cc43c9  e8f2000100           call     0x142cd44c0
0000000142cc43ce  8b87b4020000         mov      eax, dword ptr [rdi + 0x2b4]
0000000142cc43d4  488b8fa0020000       mov      rcx, qword ptr [rdi + 0x2a0]
0000000142cc43db  89443120             mov      dword ptr [rcx + rsi + 0x20], eax
0000000142cc43df  ff8fa8020000         dec      dword ptr [rdi + 0x2a8]
0000000142cc43e5  899fb4020000         mov      dword ptr [rdi + 0x2b4], ebx
0000000142cc43eb  488b742430           mov      rsi, qword ptr [rsp + 0x30]
0000000142cc43f0  488b7c2438           mov      rdi, qword ptr [rsp + 0x38]
0000000142cc43f5  4883c420             add      rsp, 0x20
0000000142cc43f9  5b                   pop      rbx
0000000142cc43fa  c3                   ret      
