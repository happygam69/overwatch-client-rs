; 0x140c124d0..0x140c1262a linear .pdata disassembly
0000000140c124d0  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140c124d5  48896c2410           mov      qword ptr [rsp + 0x10], rbp
0000000140c124da  4889742418           mov      qword ptr [rsp + 0x18], rsi
0000000140c124df  48897c2420           mov      qword ptr [rsp + 0x20], rdi
0000000140c124e4  4154                 push     r12
0000000140c124e6  4156                 push     r14
0000000140c124e8  4157                 push     r15
0000000140c124ea  4883ec20             sub      rsp, 0x20
0000000140c124ee  448b6210             mov      r12d, dword ptr [rdx + 0x10]
0000000140c124f2  4c8d7118             lea      r14, [rcx + 0x18]
0000000140c124f6  33f6                 xor      esi, esi
0000000140c124f8  488bea               mov      rbp, rdx
0000000140c124fb  8bde                 mov      ebx, esi
0000000140c124fd  4c8bf9               mov      r15, rcx
0000000140c12500  395920               cmp      dword ptr [rcx + 0x20], ebx
0000000140c12503  7e48                 jle      0x140c1254d
0000000140c12505  8bfe                 mov      edi, esi
0000000140c12507  660f1f840000000000   nop      word ptr [rax + rax]
0000000140c12510  498b16               mov      rdx, qword ptr [r14]
0000000140c12513  8b4510               mov      eax, dword ptr [rbp + 0x10]
0000000140c12516  39441710             cmp      dword ptr [rdi + rdx + 0x10], eax
0000000140c1251a  750a                 jne      0x140c12526
0000000140c1251c  4183fc03             cmp      r12d, 3
0000000140c12520  0f85e5000000         jne      0x140c1260b
0000000140c12526  4863c3               movsxd   rax, ebx
0000000140c12529  488d0c40             lea      rcx, [rax + rax*2]
0000000140c1252d  488d0cca             lea      rcx, [rdx + rcx*8]
0000000140c12531  488bd5               mov      rdx, rbp
0000000140c12534  e807df0702           call     0x142c90440
0000000140c12539  84c0                 test     al, al
0000000140c1253b  0f85ca000000         jne      0x140c1260b
0000000140c12541  ffc3                 inc      ebx
0000000140c12543  4883c718             add      rdi, 0x18
0000000140c12547  413b5f20             cmp      ebx, dword ptr [r15 + 0x20]
0000000140c1254b  7cc3                 jl       0x140c12510
0000000140c1254d  49634608             movsxd   rax, dword ptr [r14 + 8]
0000000140c12551  85c0                 test     eax, eax
0000000140c12553  0f84a5000000         je       0x140c125fe
0000000140c12559  498b1e               mov      rbx, qword ptr [r14]
0000000140c1255c  488d0c40             lea      rcx, [rax + rax*2]
0000000140c12560  488d0ccd00000000     lea      rcx, [rcx*8]
0000000140c12568  488d0419             lea      rax, [rcx + rbx]
0000000140c1256c  483bd8               cmp      rbx, rax
0000000140c1256f  0f8489000000         je       0x140c125fe
0000000140c12575  48b8abaaaaaaaaaaaa2a movabs   rax, 0x2aaaaaaaaaaaaaab
0000000140c1257f  448bce               mov      r9d, esi
0000000140c12582  48f7e9               imul     rcx
0000000140c12585  488bfa               mov      rdi, rdx
0000000140c12588  48c1ff02             sar      rdi, 2
0000000140c1258c  488bc7               mov      rax, rdi
0000000140c1258f  48c1e83f             shr      rax, 0x3f
0000000140c12593  4803f8               add      rdi, rax
0000000140c12596  448d5fff             lea      r11d, [rdi - 1]
0000000140c1259a  458bd3               mov      r10d, r11d
0000000140c1259d  4585db               test     r11d, r11d
0000000140c125a0  7e39                 jle      0x140c125db
0000000140c125a2  448b7d10             mov      r15d, dword ptr [rbp + 0x10]
0000000140c125a6  66660f1f840000000000 nop      word ptr [rax + rax]
0000000140c125b0  478d040a             lea      r8d, [r10 + r9]
0000000140c125b4  41d1f8               sar      r8d, 1
0000000140c125b7  4963c0               movsxd   rax, r8d
0000000140c125ba  488d0c40             lea      rcx, [rax + rax*2]
0000000140c125be  44397ccb10           cmp      dword ptr [rbx + rcx*8 + 0x10], r15d
0000000140c125c3  418d4001             lea      eax, [r8 + 1]
0000000140c125c7  410f4dc1             cmovge   eax, r9d
0000000140c125cb  450f4dd0             cmovge   r10d, r8d
0000000140c125cf  448bc8               mov      r9d, eax
0000000140c125d2  413bc2               cmp      eax, r10d
0000000140c125d5  7cd9                 jl       0x140c125b0
0000000140c125d7  85c0                 test     eax, eax
0000000140c125d9  7823                 js       0x140c125fe
0000000140c125db  418bc1               mov      eax, r9d
0000000140c125de  488d0c40             lea      rcx, [rax + rax*2]
0000000140c125e2  8b44cb10             mov      eax, dword ptr [rbx + rcx*8 + 0x10]
0000000140c125e6  8b4d10               mov      ecx, dword ptr [rbp + 0x10]
0000000140c125e9  453bcb               cmp      r9d, r11d
0000000140c125ec  7c0b                 jl       0x140c125f9
0000000140c125ee  3bc1                 cmp      eax, ecx
0000000140c125f0  440f4cdf             cmovl    r11d, edi
0000000140c125f4  418bf3               mov      esi, r11d
0000000140c125f7  eb05                 jmp      0x140c125fe
0000000140c125f9  3bc1                 cmp      eax, ecx
0000000140c125fb  418bf1               mov      esi, r9d
0000000140c125fe  4c8bc5               mov      r8, rbp
0000000140c12601  8bd6                 mov      edx, esi
0000000140c12603  498bce               mov      rcx, r14
0000000140c12606  e8c5faffff           call     0x140c120d0
0000000140c1260b  488b5c2440           mov      rbx, qword ptr [rsp + 0x40]
0000000140c12610  488b6c2448           mov      rbp, qword ptr [rsp + 0x48]
0000000140c12615  488b742450           mov      rsi, qword ptr [rsp + 0x50]
0000000140c1261a  488b7c2458           mov      rdi, qword ptr [rsp + 0x58]
0000000140c1261f  4883c420             add      rsp, 0x20
0000000140c12623  415f                 pop      r15
0000000140c12625  415e                 pop      r14
0000000140c12627  415c                 pop      r12
0000000140c12629  c3                   ret      
