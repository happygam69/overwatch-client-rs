; 0x142ccb060..0x142ccb1a1 linear .pdata disassembly
0000000142ccb060  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142ccb065  48896c2410           mov      qword ptr [rsp + 0x10], rbp
0000000142ccb06a  4889742418           mov      qword ptr [rsp + 0x18], rsi
0000000142ccb06f  57                   push     rdi
0000000142ccb070  4883ec30             sub      rsp, 0x30
0000000142ccb074  8d42ff               lea      eax, [rdx - 1]
0000000142ccb077  488bd9               mov      rbx, rcx
0000000142ccb07a  85c2                 test     edx, eax
0000000142ccb07c  7424                 je       0x142ccb0a2
0000000142ccb07e  8bc2                 mov      eax, edx
0000000142ccb080  d1f8                 sar      eax, 1
0000000142ccb082  0bc2                 or       eax, edx
0000000142ccb084  8bc8                 mov      ecx, eax
0000000142ccb086  c1f902               sar      ecx, 2
0000000142ccb089  0bc8                 or       ecx, eax
0000000142ccb08b  8bc1                 mov      eax, ecx
0000000142ccb08d  c1f804               sar      eax, 4
0000000142ccb090  0bc1                 or       eax, ecx
0000000142ccb092  8bc8                 mov      ecx, eax
0000000142ccb094  c1f908               sar      ecx, 8
0000000142ccb097  0bc8                 or       ecx, eax
0000000142ccb099  8bd1                 mov      edx, ecx
0000000142ccb09b  c1fa10               sar      edx, 0x10
0000000142ccb09e  0bd1                 or       edx, ecx
0000000142ccb0a0  ffc2                 inc      edx
0000000142ccb0a2  488d3d57f92a00       lea      rdi, [rip + 0x2af957]
0000000142ccb0a9  895320               mov      dword ptr [rbx + 0x20], edx
0000000142ccb0ac  8d0c9500000000       lea      ecx, [rdx*4]
0000000142ccb0b3  48897c2420           mov      qword ptr [rsp + 0x20], rdi
0000000142ccb0b8  4c8bc7               mov      r8, rdi
0000000142ccb0bb  4533c9               xor      r9d, r9d
0000000142ccb0be  ba10000000           mov      edx, 0x10
0000000142ccb0c3  e8182efeff           call     0x142cadee0
0000000142ccb0c8  8b6b20               mov      ebp, dword ptr [rbx + 0x20]
0000000142ccb0cb  33f6                 xor      esi, esi
0000000142ccb0cd  48894318             mov      qword ptr [rbx + 0x18], rax
0000000142ccb0d1  8bd6                 mov      edx, esi
0000000142ccb0d3  85ed                 test     ebp, ebp
0000000142ccb0d5  7e24                 jle      0x142ccb0fb
0000000142ccb0d7  8bce                 mov      ecx, esi
0000000142ccb0d9  0f1f8000000000       nop      dword ptr [rax]
0000000142ccb0e0  488b4318             mov      rax, qword ptr [rbx + 0x18]
0000000142ccb0e4  488d4904             lea      rcx, [rcx + 4]
0000000142ccb0e8  ffc2                 inc      edx
0000000142ccb0ea  c74401fcffffffff     mov      dword ptr [rcx + rax - 4], 0xffffffff
0000000142ccb0f2  8b6b20               mov      ebp, dword ptr [rbx + 0x20]
0000000142ccb0f5  3bd5                 cmp      edx, ebp
0000000142ccb0f7  7ce7                 jl       0x142ccb0e0
0000000142ccb0f9  85ed                 test     ebp, ebp
0000000142ccb0fb  7513                 jne      0x142ccb110
0000000142ccb0fd  488933               mov      qword ptr [rbx], rsi
0000000142ccb100  48897308             mov      qword ptr [rbx + 8], rsi
0000000142ccb104  897310               mov      dword ptr [rbx + 0x10], esi
0000000142ccb107  c74314ffffffff       mov      dword ptr [rbx + 0x14], 0xffffffff
0000000142ccb10e  eb7c                 jmp      0x142ccb18c
0000000142ccb110  8bcd                 mov      ecx, ebp
0000000142ccb112  48897c2420           mov      qword ptr [rsp + 0x20], rdi
0000000142ccb117  c1e105               shl      ecx, 5
0000000142ccb11a  4533c9               xor      r9d, r9d
0000000142ccb11d  4c8bc7               mov      r8, rdi
0000000142ccb120  ba10000000           mov      edx, 0x10
0000000142ccb125  e8b62dfeff           call     0x142cadee0
0000000142ccb12a  4c63c5               movsxd   r8, ebp
0000000142ccb12d  33d2                 xor      edx, edx
0000000142ccb12f  49c1e005             shl      r8, 5
0000000142ccb133  488bc8               mov      rcx, rax
0000000142ccb136  488bf8               mov      rdi, rax
0000000142ccb139  e812382300           call     0x142efe950
0000000142ccb13e  8d45ff               lea      eax, [rbp - 1]
0000000142ccb141  48893b               mov      qword ptr [rbx], rdi
0000000142ccb144  896b0c               mov      dword ptr [rbx + 0xc], ebp
0000000142ccb147  897308               mov      dword ptr [rbx + 8], esi
0000000142ccb14a  48897310             mov      qword ptr [rbx + 0x10], rsi
0000000142ccb14e  85c0                 test     eax, eax
0000000142ccb150  7e28                 jle      0x142ccb17a
0000000142ccb152  488bd6               mov      rdx, rsi
0000000142ccb155  6666660f1f840000000000 nop      word ptr [rax + rax]
0000000142ccb160  488b03               mov      rax, qword ptr [rbx]
0000000142ccb163  8d4e01               lea      ecx, [rsi + 1]
0000000142ccb166  8bf1                 mov      esi, ecx
0000000142ccb168  488d5220             lea      rdx, [rdx + 0x20]
0000000142ccb16c  894c02f0             mov      dword ptr [rdx + rax - 0x10], ecx
0000000142ccb170  8b6b0c               mov      ebp, dword ptr [rbx + 0xc]
0000000142ccb173  8d45ff               lea      eax, [rbp - 1]
0000000142ccb176  3bc8                 cmp      ecx, eax
0000000142ccb178  7ce6                 jl       0x142ccb160
0000000142ccb17a  488b03               mov      rax, qword ptr [rbx]
0000000142ccb17d  4863cd               movsxd   rcx, ebp
0000000142ccb180  48c1e105             shl      rcx, 5
0000000142ccb184  c74401f0ffffffff     mov      dword ptr [rcx + rax - 0x10], 0xffffffff
0000000142ccb18c  488b5c2440           mov      rbx, qword ptr [rsp + 0x40]
0000000142ccb191  488b6c2448           mov      rbp, qword ptr [rsp + 0x48]
0000000142ccb196  488b742450           mov      rsi, qword ptr [rsp + 0x50]
0000000142ccb19b  4883c430             add      rsp, 0x30
0000000142ccb19f  5f                   pop      rdi
0000000142ccb1a0  c3                   ret      
