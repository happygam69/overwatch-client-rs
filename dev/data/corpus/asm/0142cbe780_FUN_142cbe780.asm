; 0x142cbe780..0x142cbe9a0 linear .pdata disassembly
0000000142cbe780  4053                 push     rbx
0000000142cbe782  56                   push     rsi
0000000142cbe783  57                   push     rdi
0000000142cbe784  4154                 push     r12
0000000142cbe786  4883ec28             sub      rsp, 0x28
0000000142cbe78a  4863f2               movsxd   rsi, edx
0000000142cbe78d  498bf9               mov      rdi, r9
0000000142cbe790  4d63e0               movsxd   r12, r8d
0000000142cbe793  488bd9               mov      rbx, rcx
0000000142cbe796  493bf4               cmp      rsi, r12
0000000142cbe799  0f8df7010000         jge      0x142cbe996
0000000142cbe79f  48896c2450           mov      qword ptr [rsp + 0x50], rbp
0000000142cbe7a4  4c896c2458           mov      qword ptr [rsp + 0x58], r13
0000000142cbe7a9  4c8d2d90225e01       lea      r13, [rip + 0x15e2290]
0000000142cbe7b0  4c89742460           mov      qword ptr [rsp + 0x60], r14
0000000142cbe7b5  4c897c2420           mov      qword ptr [rsp + 0x20], r15
0000000142cbe7ba  660f1f440000         nop      word ptr [rax + rax]
0000000142cbe7c0  488b8390040000       mov      rax, qword ptr [rbx + 0x490]
0000000142cbe7c7  48632cb0             movsxd   rbp, dword ptr [rax + rsi*4]
0000000142cbe7cb  488d0cb0             lea      rcx, [rax + rsi*4]
0000000142cbe7cf  83fdff               cmp      ebp, -1
0000000142cbe7d2  0f849e010000         je       0x142cbe976
0000000142cbe7d8  4c8b9348030000       mov      r10, qword ptr [rbx + 0x348]
0000000142cbe7df  4c6bf558             imul     r14, rbp, 0x58
0000000142cbe7e3  4d03d6               add      r10, r14
0000000142cbe7e6  41396a0c             cmp      dword ptr [r10 + 0xc], ebp
0000000142cbe7ea  0f8586010000         jne      0x142cbe976
0000000142cbe7f0  c701ffffffff         mov      dword ptr [rcx], 0xffffffff
0000000142cbe7f6  49634214             movsxd   rax, dword ptr [r10 + 0x14]
0000000142cbe7fa  41c7424cffffffff     mov      dword ptr [r10 + 0x4c], 0xffffffff
0000000142cbe802  488b93b8020000       mov      rdx, qword ptr [rbx + 0x2b8]
0000000142cbe809  0f2805f0612c00       movaps   xmm0, xmmword ptr [rip + 0x2c61f0]
0000000142cbe810  4c8d1c40             lea      r11, [rax + rax*2]
0000000142cbe814  49634220             movsxd   rax, dword ptr [r10 + 0x20]
0000000142cbe818  49c1e306             shl      r11, 6
0000000142cbe81c  4c03da               add      r11, rdx
0000000142cbe81f  4c8d0c40             lea      r9, [rax + rax*2]
0000000142cbe823  49c1e106             shl      r9, 6
0000000142cbe827  418b83a4000000       mov      eax, dword ptr [r11 + 0xa4]
0000000142cbe82e  4c03ca               add      r9, rdx
0000000142cbe831  8bc8                 mov      ecx, eax
0000000142cbe833  83e003               and      eax, 3
0000000142cbe836  c1f902               sar      ecx, 2
0000000142cbe839  458bb9a4000000       mov      r15d, dword ptr [r9 + 0xa4]
0000000142cbe840  458bc7               mov      r8d, r15d
0000000142cbe843  41c1f802             sar      r8d, 2
0000000142cbe847  488d0480             lea      rax, [rax + rax*4]
0000000142cbe84b  4183e703             and      r15d, 3
0000000142cbe84f  85c9                 test     ecx, ecx
0000000142cbe851  781a                 js       0x142cbe86d
0000000142cbe853  398cc3e8010000       cmp      dword ptr [rbx + rax*8 + 0x1e8], ecx
0000000142cbe85a  7e11                 jle      0x142cbe86d
0000000142cbe85c  4863d1               movsxd   rdx, ecx
0000000142cbe85f  48c1e206             shl      rdx, 6
0000000142cbe863  480394c3e0010000     add      rdx, qword ptr [rbx + rax*8 + 0x1e0]
0000000142cbe86b  eb11                 jmp      0x142cbe87e
0000000142cbe86d  0f2905cc215e01       movaps   xmmword ptr [rip + 0x15e21cc], xmm0
0000000142cbe874  498bd5               mov      rdx, r13
0000000142cbe877  0f2905d2215e01       movaps   xmmword ptr [rip + 0x15e21d2], xmm0
0000000142cbe87e  4b8d0cbf             lea      rcx, [r15 + r15*4]
0000000142cbe882  488d04cb             lea      rax, [rbx + rcx*8]
0000000142cbe886  4585c0               test     r8d, r8d
0000000142cbe889  781d                 js       0x142cbe8a8
0000000142cbe88b  443980e8010000       cmp      dword ptr [rax + 0x1e8], r8d
0000000142cbe892  7e14                 jle      0x142cbe8a8
0000000142cbe894  4d63c0               movsxd   r8, r8d
0000000142cbe897  49c1e006             shl      r8, 6
0000000142cbe89b  4c0380e0010000       add      r8, qword ptr [rax + 0x1e0]
0000000142cbe8a2  410f1000             movups   xmm0, xmmword ptr [r8]
0000000142cbe8a6  eb11                 jmp      0x142cbe8b9
0000000142cbe8a8  0f290591215e01       movaps   xmmword ptr [rip + 0x15e2191], xmm0
0000000142cbe8af  4d8bc5               mov      r8, r13
0000000142cbe8b2  0f290597215e01       movaps   xmmword ptr [rip + 0x15e2197], xmm0
0000000142cbe8b9  0f104a10             movups   xmm1, xmmword ptr [rdx + 0x10]
0000000142cbe8bd  0f5cc8               subps    xmm1, xmm0
0000000142cbe8c0  410f104010           movups   xmm0, xmmword ptr [r8 + 0x10]
0000000142cbe8c5  0f5c02               subps    xmm0, xmmword ptr [rdx]
0000000142cbe8c8  0f56c8               orps     xmm1, xmm0
0000000142cbe8cb  0f50c1               movmskps eax, xmm1
0000000142cbe8ce  a807                 test     al, 7
0000000142cbe8d0  744c                 je       0x142cbe91e
0000000142cbe8d2  4885ff               test     rdi, rdi
0000000142cbe8d5  7408                 je       0x142cbe8df
0000000142cbe8d7  488bcf               mov      rcx, rdi
0000000142cbe8da  e841639dff           call     0x142694c20
0000000142cbe8df  488b8b48030000       mov      rcx, qword ptr [rbx + 0x348]
0000000142cbe8e6  488bd3               mov      rdx, rbx
0000000142cbe8e9  4903ce               add      rcx, r14
0000000142cbe8ec  e8af6a0000           call     0x142cc53a0
0000000142cbe8f1  8b835c030000         mov      eax, dword ptr [rbx + 0x35c]
0000000142cbe8f7  488b8b48030000       mov      rcx, qword ptr [rbx + 0x348]
0000000142cbe8fe  428944310c           mov      dword ptr [rcx + r14 + 0xc], eax
0000000142cbe903  ff8b50030000         dec      dword ptr [rbx + 0x350]
0000000142cbe909  89ab5c030000         mov      dword ptr [rbx + 0x35c], ebp
0000000142cbe90f  4885ff               test     rdi, rdi
0000000142cbe912  7462                 je       0x142cbe976
0000000142cbe914  488bcf               mov      rcx, rdi
0000000142cbe917  e834639dff           call     0x142694c50
0000000142cbe91c  eb58                 jmp      0x142cbe976
0000000142cbe91e  4180bbb000000002     cmp      byte ptr [r11 + 0xb0], 2
0000000142cbe926  744e                 je       0x142cbe976
0000000142cbe928  4180b9b000000002     cmp      byte ptr [r9 + 0xb0], 2
0000000142cbe930  7444                 je       0x142cbe976
0000000142cbe932  49634350             movsxd   rax, dword ptr [r11 + 0x50]
0000000142cbe936  4c8b8388020000       mov      r8, qword ptr [rbx + 0x288]
0000000142cbe93d  4869d0c0010000       imul     rdx, rax, 0x1c0
0000000142cbe944  4280bc02ae01000000   cmp      byte ptr [rdx + r8 + 0x1ae], 0
0000000142cbe94d  7516                 jne      0x142cbe965
0000000142cbe94f  49634150             movsxd   rax, dword ptr [r9 + 0x50]
0000000142cbe953  4869d0c0010000       imul     rdx, rax, 0x1c0
0000000142cbe95a  4280bc02ae01000000   cmp      byte ptr [rdx + r8 + 0x1ae], 0
0000000142cbe963  7411                 je       0x142cbe976
0000000142cbe965  4533c9               xor      r9d, r9d
0000000142cbe968  4c8bc7               mov      r8, rdi
0000000142cbe96b  488bd3               mov      rdx, rbx
0000000142cbe96e  498bca               mov      rcx, r10
0000000142cbe971  e83a6d0000           call     0x142cc56b0
0000000142cbe976  48ffc6               inc      rsi
0000000142cbe979  493bf4               cmp      rsi, r12
0000000142cbe97c  0f8c3efeffff         jl       0x142cbe7c0
0000000142cbe982  4c8b7c2420           mov      r15, qword ptr [rsp + 0x20]
0000000142cbe987  4c8b742460           mov      r14, qword ptr [rsp + 0x60]
0000000142cbe98c  4c8b6c2458           mov      r13, qword ptr [rsp + 0x58]
0000000142cbe991  488b6c2450           mov      rbp, qword ptr [rsp + 0x50]
0000000142cbe996  4883c428             add      rsp, 0x28
0000000142cbe99a  415c                 pop      r12
0000000142cbe99c  5f                   pop      rdi
0000000142cbe99d  5e                   pop      rsi
0000000142cbe99e  5b                   pop      rbx
0000000142cbe99f  c3                   ret      
