; 0x141fe8730..0x141fe899b linear .pdata disassembly
0000000141fe8730  4053                 push     rbx
0000000141fe8732  56                   push     rsi
0000000141fe8733  4154                 push     r12
0000000141fe8735  4883ec30             sub      rsp, 0x30
0000000141fe8739  488bf1               mov      rsi, rcx
0000000141fe873c  48896c2450           mov      qword ptr [rsp + 0x50], rbp
0000000141fe8741  488b4958             mov      rcx, qword ptr [rcx + 0x58]
0000000141fe8745  4533e4               xor      r12d, r12d
0000000141fe8748  4885c9               test     rcx, rcx
0000000141fe874b  7409                 je       0x141fe8756
0000000141fe874d  e83e78bcff           call     0x141baff90
0000000141fe8752  4c896658             mov      qword ptr [rsi + 0x58], r12
0000000141fe8756  488b4e60             mov      rcx, qword ptr [rsi + 0x60]
0000000141fe875a  4885c9               test     rcx, rcx
0000000141fe875d  7409                 je       0x141fe8768
0000000141fe875f  e82c78bcff           call     0x141baff90
0000000141fe8764  4c896660             mov      qword ptr [rsi + 0x60], r12
0000000141fe8768  488b4e68             mov      rcx, qword ptr [rsi + 0x68]
0000000141fe876c  4885c9               test     rcx, rcx
0000000141fe876f  7409                 je       0x141fe877a
0000000141fe8771  e81a78bcff           call     0x141baff90
0000000141fe8776  4c896668             mov      qword ptr [rsi + 0x68], r12
0000000141fe877a  488b4e70             mov      rcx, qword ptr [rsi + 0x70]
0000000141fe877e  4885c9               test     rcx, rcx
0000000141fe8781  7409                 je       0x141fe878c
0000000141fe8783  e80878bcff           call     0x141baff90
0000000141fe8788  4c896670             mov      qword ptr [rsi + 0x70], r12
0000000141fe878c  418bec               mov      ebp, r12d
0000000141fe878f  4439a658020000       cmp      dword ptr [rsi + 0x258], r12d
0000000141fe8796  0f8e4d010000         jle      0x141fe88e9
0000000141fe879c  4c896c2460           mov      qword ptr [rsp + 0x60], r13
0000000141fe87a1  4c8d2d784ff900       lea      r13, [rip + 0xf94f78]
0000000141fe87a8  4c897c2420           mov      qword ptr [rsp + 0x20], r15
0000000141fe87ad  4d8bfc               mov      r15, r12
0000000141fe87b0  48897c2458           mov      qword ptr [rsp + 0x58], rdi
0000000141fe87b5  4c89742428           mov      qword ptr [rsp + 0x28], r14
0000000141fe87ba  660f1f440000         nop      word ptr [rax + rax]
0000000141fe87c0  488b9e50020000       mov      rbx, qword ptr [rsi + 0x250]
0000000141fe87c7  498b1c1f             mov      rbx, qword ptr [r15 + rbx]
0000000141fe87cb  4885db               test     rbx, rbx
0000000141fe87ce  0f84ef000000         je       0x141fe88c3
0000000141fe87d4  4c396378             cmp      qword ptr [rbx + 0x78], r12
0000000141fe87d8  740f                 je       0x141fe87e9
0000000141fe87da  488b4360             mov      rax, qword ptr [rbx + 0x60]
0000000141fe87de  488d4b60             lea      rcx, [rbx + 0x60]
0000000141fe87e2  ff5008               call     qword ptr [rax + 8]
0000000141fe87e5  4c896378             mov      qword ptr [rbx + 0x78], r12
0000000141fe87e9  44896370             mov      dword ptr [rbx + 0x70], r12d
0000000141fe87ed  488b5340             mov      rdx, qword ptr [rbx + 0x40]
0000000141fe87f1  4885d2               test     rdx, rdx
0000000141fe87f4  741d                 je       0x141fe8813
0000000141fe87f6  4439634c             cmp      dword ptr [rbx + 0x4c], r12d
0000000141fe87fa  7c17                 jl       0x141fe8813
0000000141fe87fc  488d0d1595a101       lea      rcx, [rip + 0x1a19515]
0000000141fe8803  e888f958fe           call     0x140578190
0000000141fe8808  81634c00000080       and      dword ptr [rbx + 0x4c], 0x80000000
0000000141fe880f  4c896340             mov      qword ptr [rbx + 0x40], r12
0000000141fe8813  44896348             mov      dword ptr [rbx + 0x48], r12d
0000000141fe8817  488d8b90000000       lea      rcx, [rbx + 0x90]
0000000141fe881e  488b8390000000       mov      rax, qword ptr [rbx + 0x90]
0000000141fe8825  ff5010               call     qword ptr [rax + 0x10]
0000000141fe8828  488d8b90000000       lea      rcx, [rbx + 0x90]
0000000141fe882f  e86c6bc9ff           call     0x141c7f3a0
0000000141fe8834  4c896b60             mov      qword ptr [rbx + 0x60], r13
0000000141fe8838  488b5350             mov      rdx, qword ptr [rbx + 0x50]
0000000141fe883c  4885d2               test     rdx, rdx
0000000141fe883f  741d                 je       0x141fe885e
0000000141fe8841  4439635c             cmp      dword ptr [rbx + 0x5c], r12d
0000000141fe8845  7c17                 jl       0x141fe885e
0000000141fe8847  488d0dca94a101       lea      rcx, [rip + 0x1a194ca]
0000000141fe884e  e83df958fe           call     0x140578190
0000000141fe8853  81635c00000080       and      dword ptr [rbx + 0x5c], 0x80000000
0000000141fe885a  4c896350             mov      qword ptr [rbx + 0x50], r12
0000000141fe885e  44896358             mov      dword ptr [rbx + 0x58], r12d
0000000141fe8862  488b5340             mov      rdx, qword ptr [rbx + 0x40]
0000000141fe8866  4885d2               test     rdx, rdx
0000000141fe8869  741d                 je       0x141fe8888
0000000141fe886b  4439634c             cmp      dword ptr [rbx + 0x4c], r12d
0000000141fe886f  7c17                 jl       0x141fe8888
0000000141fe8871  488d0da094a101       lea      rcx, [rip + 0x1a194a0]
0000000141fe8878  e813f958fe           call     0x140578190
0000000141fe887d  81634c00000080       and      dword ptr [rbx + 0x4c], 0x80000000
0000000141fe8884  4c896340             mov      qword ptr [rbx + 0x40], r12
0000000141fe8888  44896348             mov      dword ptr [rbx + 0x48], r12d
0000000141fe888c  488b5310             mov      rdx, qword ptr [rbx + 0x10]
0000000141fe8890  4885d2               test     rdx, rdx
0000000141fe8893  741d                 je       0x141fe88b2
0000000141fe8895  4439631c             cmp      dword ptr [rbx + 0x1c], r12d
0000000141fe8899  7c17                 jl       0x141fe88b2
0000000141fe889b  488d0d7694a101       lea      rcx, [rip + 0x1a19476]
0000000141fe88a2  e8e9f858fe           call     0x140578190
0000000141fe88a7  81631c00000080       and      dword ptr [rbx + 0x1c], 0x80000000
0000000141fe88ae  4c896310             mov      qword ptr [rbx + 0x10], r12
0000000141fe88b2  ba70020000           mov      edx, 0x270
0000000141fe88b7  44896318             mov      dword ptr [rbx + 0x18], r12d
0000000141fe88bb  488bcb               mov      rcx, rbx
0000000141fe88be  e8cd76bcff           call     0x141baff90
0000000141fe88c3  ffc5                 inc      ebp
0000000141fe88c5  4983c708             add      r15, 8
0000000141fe88c9  3bae58020000         cmp      ebp, dword ptr [rsi + 0x258]
0000000141fe88cf  0f8cebfeffff         jl       0x141fe87c0
0000000141fe88d5  4c8b7c2420           mov      r15, qword ptr [rsp + 0x20]
0000000141fe88da  4c8b742428           mov      r14, qword ptr [rsp + 0x28]
0000000141fe88df  4c8b6c2460           mov      r13, qword ptr [rsp + 0x60]
0000000141fe88e4  488b7c2458           mov      rdi, qword ptr [rsp + 0x58]
0000000141fe88e9  488b9650020000       mov      rdx, qword ptr [rsi + 0x250]
0000000141fe88f0  488b6c2450           mov      rbp, qword ptr [rsp + 0x50]
0000000141fe88f5  4885d2               test     rdx, rdx
0000000141fe88f8  7426                 je       0x141fe8920
0000000141fe88fa  4439a65c020000       cmp      dword ptr [rsi + 0x25c], r12d
0000000141fe8901  7c1d                 jl       0x141fe8920
0000000141fe8903  488d0d0e94a101       lea      rcx, [rip + 0x1a1940e]
0000000141fe890a  e881f858fe           call     0x140578190
0000000141fe890f  81a65c02000000000080 and      dword ptr [rsi + 0x25c], 0x80000000
0000000141fe8919  4c89a650020000       mov      qword ptr [rsi + 0x250], r12
0000000141fe8920  4489a658020000       mov      dword ptr [rsi + 0x258], r12d
0000000141fe8927  4c39a690000000       cmp      qword ptr [rsi + 0x90], r12
0000000141fe892e  7426                 je       0x141fe8956
0000000141fe8930  488b4678             mov      rax, qword ptr [rsi + 0x78]
0000000141fe8934  488d4e78             lea      rcx, [rsi + 0x78]
0000000141fe8938  ff5008               call     qword ptr [rax + 8]
0000000141fe893b  488b9690000000       mov      rdx, qword ptr [rsi + 0x90]
0000000141fe8942  488d8e98000000       lea      rcx, [rsi + 0x98]
0000000141fe8949  488b01               mov      rax, qword ptr [rcx]
0000000141fe894c  ff5040               call     qword ptr [rax + 0x40]
0000000141fe894f  4c89a690000000       mov      qword ptr [rsi + 0x90], r12
0000000141fe8956  488d9e60010000       lea      rbx, [rsi + 0x160]
0000000141fe895d  4489a688000000       mov      dword ptr [rsi + 0x88], r12d
0000000141fe8964  4c396318             cmp      qword ptr [rbx + 0x18], r12
0000000141fe8968  741c                 je       0x141fe8986
0000000141fe896a  488b03               mov      rax, qword ptr [rbx]
0000000141fe896d  488bcb               mov      rcx, rbx
0000000141fe8970  ff5008               call     qword ptr [rax + 8]
0000000141fe8973  488b4320             mov      rax, qword ptr [rbx + 0x20]
0000000141fe8977  488d4b20             lea      rcx, [rbx + 0x20]
0000000141fe897b  488b5318             mov      rdx, qword ptr [rbx + 0x18]
0000000141fe897f  ff5040               call     qword ptr [rax + 0x40]
0000000141fe8982  4c896318             mov      qword ptr [rbx + 0x18], r12
0000000141fe8986  488d4e10             lea      rcx, [rsi + 0x10]
0000000141fe898a  44896310             mov      dword ptr [rbx + 0x10], r12d
0000000141fe898e  4883c430             add      rsp, 0x30
0000000141fe8992  415c                 pop      r12
0000000141fe8994  5e                   pop      rsi
0000000141fe8995  5b                   pop      rbx
0000000141fe8996  e945edffff           jmp      0x141fe76e0
