; 0x140cb74a0..0x140cb760d linear .pdata disassembly
0000000140cb74a0  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140cb74a5  48896c2410           mov      qword ptr [rsp + 0x10], rbp
0000000140cb74aa  4889742418           mov      qword ptr [rsp + 0x18], rsi
0000000140cb74af  57                   push     rdi
0000000140cb74b0  4156                 push     r14
0000000140cb74b2  4157                 push     r15
0000000140cb74b4  4883ec20             sub      rsp, 0x20
0000000140cb74b8  80b97b1a000000       cmp      byte ptr [rcx + 0x1a7b], 0
0000000140cb74bf  488bfa               mov      rdi, rdx
0000000140cb74c2  488bd9               mov      rbx, rcx
0000000140cb74c5  bd10000000           mov      ebp, 0x10
0000000140cb74ca  41bf08000000         mov      r15d, 8
0000000140cb74d0  7407                 je       0x140cb74d9
0000000140cb74d2  be18000000           mov      esi, 0x18
0000000140cb74d7  eb3a                 jmp      0x140cb7513
0000000140cb74d9  80b9751a000000       cmp      byte ptr [rcx + 0x1a75], 0
0000000140cb74e0  7407                 je       0x140cb74e9
0000000140cb74e2  be02000000           mov      esi, 2
0000000140cb74e7  eb2a                 jmp      0x140cb7513
0000000140cb74e9  8b89601a0000         mov      ecx, dword ptr [rcx + 0x1a60]
0000000140cb74ef  85c9                 test     ecx, ecx
0000000140cb74f1  7419                 je       0x140cb750c
0000000140cb74f3  83f901               cmp      ecx, 1
0000000140cb74f6  b8751a0000           mov      eax, 0x1a75
0000000140cb74fb  488bcb               mov      rcx, rbx
0000000140cb74fe  7407                 je       0x140cb7507
0000000140cb7500  be18000000           mov      esi, 0x18
0000000140cb7505  eb11                 jmp      0x140cb7518
0000000140cb7507  0fb7f5               movzx    esi, bp
0000000140cb750a  eb0c                 jmp      0x140cb7518
0000000140cb750c  410fb7f7             movzx    esi, r15w
0000000140cb7510  488bcb               mov      rcx, rbx
0000000140cb7513  b8751a0000           mov      eax, 0x1a75
0000000140cb7518  4c8d3401             lea      r14, [rcx + rax]
0000000140cb751c  488bcb               mov      rcx, rbx
0000000140cb751f  e85c08ffff           call     0x140ca7d80
0000000140cb7524  84c0                 test     al, al
0000000140cb7526  7509                 jne      0x140cb7531
0000000140cb7528  33c0                 xor      eax, eax
0000000140cb752a  8907                 mov      dword ptr [rdi], eax
0000000140cb752c  e9b8000000           jmp      0x140cb75e9
0000000140cb7531  0fb683791a0000       movzx    eax, byte ptr [rbx + 0x1a79]
0000000140cb7538  0459                 add      al, 0x59
0000000140cb753a  3471                 xor      al, 0x71
0000000140cb753c  0414                 add      al, 0x14
0000000140cb753e  d0c8                 ror      al, 1
0000000140cb7540  84c0                 test     al, al
0000000140cb7542  0f8498000000         je       0x140cb75e0
0000000140cb7548  80bb5206000000       cmp      byte ptr [rbx + 0x652], 0
0000000140cb754f  0f848b000000         je       0x140cb75e0
0000000140cb7555  41b8a1140000         mov      r8d, 0x14a1
0000000140cb755b  668937               mov      word ptr [rdi], si
0000000140cb755e  6644894702           mov      word ptr [rdi + 2], r8w
0000000140cb7563  488d93601a0000       lea      rdx, [rbx + 0x1a60]
0000000140cb756a  41803e00             cmp      byte ptr [r14], 0
0000000140cb756e  7405                 je       0x140cb7575
0000000140cb7570  833a04               cmp      dword ptr [rdx], 4
0000000140cb7573  750b                 jne      0x140cb7580
0000000140cb7575  41b8b9140000         mov      r8d, 0x14b9
0000000140cb757b  6644894702           mov      word ptr [rdi + 2], r8w
0000000140cb7580  0fb6837a1a0000       movzx    eax, byte ptr [rbx + 0x1a7a]
0000000140cb7587  410fb7c8             movzx    ecx, r8w
0000000140cb758b  d0c8                 ror      al, 1
0000000140cb758d  044d                 add      al, 0x4d
0000000140cb758f  c0c807               ror      al, 7
0000000140cb7592  34b3                 xor      al, 0xb3
0000000140cb7594  3c76                 cmp      al, 0x76
0000000140cb7596  7521                 jne      0x140cb75b9
0000000140cb7598  448b0a               mov      r9d, dword ptr [rdx]
0000000140cb759b  4585c9               test     r9d, r9d
0000000140cb759e  740d                 je       0x140cb75ad
0000000140cb75a0  4183f901             cmp      r9d, 1
0000000140cb75a4  7513                 jne      0x140cb75b9
0000000140cb75a6  b8efff0000           mov      eax, 0xffef
0000000140cb75ab  eb05                 jmp      0x140cb75b2
0000000140cb75ad  b8f7ff0000           mov      eax, 0xfff7
0000000140cb75b2  6623c8               and      cx, ax
0000000140cb75b5  66894f02             mov      word ptr [rdi + 2], cx
0000000140cb75b9  80bb7f1a000000       cmp      byte ptr [rbx + 0x1a7f], 0
0000000140cb75c0  7527                 jne      0x140cb75e9
0000000140cb75c2  8b02                 mov      eax, dword ptr [rdx]
0000000140cb75c4  85c0                 test     eax, eax
0000000140cb75c6  7407                 je       0x140cb75cf
0000000140cb75c8  83f801               cmp      eax, 1
0000000140cb75cb  751c                 jne      0x140cb75e9
0000000140cb75cd  85c0                 test     eax, eax
0000000140cb75cf  66410f44ef           cmove    bp, r15w
0000000140cb75d4  66f7d5               not      bp
0000000140cb75d7  6623e9               and      bp, cx
0000000140cb75da  66896f02             mov      word ptr [rdi + 2], bp
0000000140cb75de  eb09                 jmp      0x140cb75e9
0000000140cb75e0  668937               mov      word ptr [rdi], si
0000000140cb75e3  66c74702a110         mov      word ptr [rdi + 2], 0x10a1
0000000140cb75e9  0fb7833c020000       movzx    eax, word ptr [rbx + 0x23c]
0000000140cb75f0  488b5c2440           mov      rbx, qword ptr [rsp + 0x40]
0000000140cb75f5  488b6c2448           mov      rbp, qword ptr [rsp + 0x48]
0000000140cb75fa  488b742450           mov      rsi, qword ptr [rsp + 0x50]
0000000140cb75ff  66894704             mov      word ptr [rdi + 4], ax
0000000140cb7603  4883c420             add      rsp, 0x20
0000000140cb7607  415f                 pop      r15
0000000140cb7609  415e                 pop      r14
0000000140cb760b  5f                   pop      rdi
0000000140cb760c  c3                   ret      
