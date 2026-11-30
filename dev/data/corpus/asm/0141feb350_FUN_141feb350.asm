; 0x141feb350..0x141feb9d2 linear .pdata disassembly
0000000141feb350  4053                 push     rbx
0000000141feb352  55                   push     rbp
0000000141feb353  57                   push     rdi
0000000141feb354  4157                 push     r15
0000000141feb356  4881ecb8000000       sub      rsp, 0xb8
0000000141feb35d  488b05dcabad01       mov      rax, qword ptr [rip + 0x1adabdc]
0000000141feb364  4833c4               xor      rax, rsp
0000000141feb367  4889842490000000     mov      qword ptr [rsp + 0x90], rax
0000000141feb36f  488b02               mov      rax, qword ptr [rdx]
0000000141feb372  4c8d4c2420           lea      r9, [rsp + 0x20]
0000000141feb377  4c8bfa               mov      r15, rdx
0000000141feb37a  488be9               mov      rbp, rcx
0000000141feb37d  33db                 xor      ebx, ebx
0000000141feb37f  488d542430           lea      rdx, [rsp + 0x30]
0000000141feb384  41b858000000         mov      r8d, 0x58
0000000141feb38a  48895c2420           mov      qword ptr [rsp + 0x20], rbx
0000000141feb38f  498bcf               mov      rcx, r15
0000000141feb392  ff5048               call     qword ptr [rax + 0x48]
0000000141feb395  8bd0                 mov      edx, eax
0000000141feb397  85c0                 test     eax, eax
0000000141feb399  796a                 jns      0x141feb405
0000000141feb39b  381da23ba901         cmp      byte ptr [rip + 0x1a93ba2], bl
0000000141feb3a1  744c                 je       0x141feb3ef
0000000141feb3a3  f705933ba901ffffff00 test     dword ptr [rip + 0x1a93b93], 0xffffff
0000000141feb3ad  7639                 jbe      0x141feb3e8
0000000141feb3af  488d3d4a4c01fe       lea      rdi, [rip - 0x1feb3b6]
0000000141feb3b6  66660f1f840000000000 nop      word ptr [rax + rax]
0000000141feb3c0  8bc3                 mov      eax, ebx
0000000141feb3c2  ffc3                 inc      ebx
0000000141feb3c4  488d8844efa703       lea      rcx, [rax + 0x3a7ef44]
0000000141feb3cb  83e007               and      eax, 7
0000000141feb3ce  0fb6843838efa703     movzx    eax, byte ptr [rax + rdi + 0x3a7ef38]
0000000141feb3d6  300439               xor      byte ptr [rcx + rdi], al
0000000141feb3d9  8b05613ba901         mov      eax, dword ptr [rip + 0x1a93b61]
0000000141feb3df  25ffffff00           and      eax, 0xffffff
0000000141feb3e4  3bd8                 cmp      ebx, eax
0000000141feb3e6  72d8                 jb       0x141feb3c0
0000000141feb3e8  c605543ba90100       mov      byte ptr [rip + 0x1a93b54], 0
0000000141feb3ef  488d0d4e3ba901       lea      rcx, [rip + 0x1a93b4e]
0000000141feb3f6  e8757affff           call     0x141fe2e70
0000000141feb3fb  b805000000           mov      eax, 5
0000000141feb400  e97c020000           jmp      0x141feb681
0000000141feb405  48837c242058         cmp      qword ptr [rsp + 0x20], 0x58
0000000141feb40b  746d                 je       0x141feb47a
0000000141feb40d  381d783ba901         cmp      byte ptr [rip + 0x1a93b78], bl
0000000141feb413  744a                 je       0x141feb45f
0000000141feb415  f705693ba901ffffff00 test     dword ptr [rip + 0x1a93b69], 0xffffff
0000000141feb41f  7637                 jbe      0x141feb458
0000000141feb421  488d3dd84b01fe       lea      rdi, [rip - 0x1feb428]
0000000141feb428  0f1f840000000000     nop      dword ptr [rax + rax]
0000000141feb430  8bc3                 mov      eax, ebx
0000000141feb432  ffc3                 inc      ebx
0000000141feb434  488d888cefa703       lea      rcx, [rax + 0x3a7ef8c]
0000000141feb43b  83e007               and      eax, 7
0000000141feb43e  0fb6843880efa703     movzx    eax, byte ptr [rax + rdi + 0x3a7ef80]
0000000141feb446  300439               xor      byte ptr [rcx + rdi], al
0000000141feb449  8b05393ba901         mov      eax, dword ptr [rip + 0x1a93b39]
0000000141feb44f  25ffffff00           and      eax, 0xffffff
0000000141feb454  3bd8                 cmp      ebx, eax
0000000141feb456  72d8                 jb       0x141feb430
0000000141feb458  c6052c3ba90100       mov      byte ptr [rip + 0x1a93b2c], 0
0000000141feb45f  ba58000000           mov      edx, 0x58
0000000141feb464  488d0d213ba901       lea      rcx, [rip + 0x1a93b21]
0000000141feb46b  e8007affff           call     0x141fe2e70
0000000141feb470  b805000000           mov      eax, 5
0000000141feb475  e907020000           jmp      0x141feb681
0000000141feb47a  488d542430           lea      rdx, [rsp + 0x30]
0000000141feb47f  488bcd               mov      rcx, rbp
0000000141feb482  e859050000           call     0x141feb9e0
0000000141feb487  85c0                 test     eax, eax
0000000141feb489  0f85f2010000         jne      0x141feb681
0000000141feb48f  488b442440           mov      rax, qword ptr [rsp + 0x40]
0000000141feb494  488d3d654b01fe       lea      rdi, [rip - 0x1feb49b]
0000000141feb49b  48898568020000       mov      qword ptr [rbp + 0x268], rax
0000000141feb4a2  381d2b3ba901         cmp      byte ptr [rip + 0x1a93b2b], bl
0000000141feb4a8  4889b424f0000000     mov      qword ptr [rsp + 0xf0], rsi
0000000141feb4b0  743c                 je       0x141feb4ee
0000000141feb4b2  f705143ba901ffffff00 test     dword ptr [rip + 0x1a93b14], 0xffffff
0000000141feb4bc  8bd3                 mov      edx, ebx
0000000141feb4be  7628                 jbe      0x141feb4e8
0000000141feb4c0  8bc2                 mov      eax, edx
0000000141feb4c2  ffc2                 inc      edx
0000000141feb4c4  488d88d4efa703       lea      rcx, [rax + 0x3a7efd4]
0000000141feb4cb  83e007               and      eax, 7
0000000141feb4ce  0fb68438c8efa703     movzx    eax, byte ptr [rax + rdi + 0x3a7efc8]
0000000141feb4d6  300439               xor      byte ptr [rcx + rdi], al
0000000141feb4d9  8b05f13aa901         mov      eax, dword ptr [rip + 0x1a93af1]
0000000141feb4df  25ffffff00           and      eax, 0xffffff
0000000141feb4e4  3bd0                 cmp      edx, eax
0000000141feb4e6  72d8                 jb       0x141feb4c0
0000000141feb4e8  881de53aa901         mov      byte ptr [rip + 0x1a93ae5], bl
0000000141feb4ee  448b44244c           mov      r8d, dword ptr [rsp + 0x4c]
0000000141feb4f3  4c8d0dda3aa901       lea      r9, [rip + 0x1a93ada]
0000000141feb4fa  4c89a424b0000000     mov      qword ptr [rsp + 0xb0], r12
0000000141feb502  498bd7               mov      rdx, r15
0000000141feb505  4c89ac24a8000000     mov      qword ptr [rsp + 0xa8], r13
0000000141feb50d  488bcd               mov      rcx, rbp
0000000141feb510  4c89b424a0000000     mov      qword ptr [rsp + 0xa0], r14
0000000141feb518  e873fcffff           call     0x141feb190
0000000141feb51d  48894560             mov      qword ptr [rbp + 0x60], rax
0000000141feb521  488bf0               mov      rsi, rax
0000000141feb524  4885c0               test     rax, rax
0000000141feb527  0f842f010000         je       0x141feb65c
0000000141feb52d  448b742448           mov      r14d, dword ptr [rsp + 0x48]
0000000141feb532  41bd02000000         mov      r13d, 2
0000000141feb538  4585f6               test     r14d, r14d
0000000141feb53b  0f84bb000000         je       0x141feb5fc
0000000141feb541  418bc6               mov      eax, r14d
0000000141feb544  899d8c000000         mov      dword ptr [rbp + 0x8c], ebx
0000000141feb54a  c1e803               shr      eax, 3
0000000141feb54d  41b801000000         mov      r8d, 1
0000000141feb553  413bc5               cmp      eax, r13d
0000000141feb556  66c785800000001000   mov      word ptr [rbp + 0x80], 0x10
0000000141feb55f  410f42c5             cmovb    eax, r13d
0000000141feb563  ffc8                 dec      eax
0000000141feb565  8bc8                 mov      ecx, eax
0000000141feb567  d1e9                 shr      ecx, 1
0000000141feb569  0bc8                 or       ecx, eax
0000000141feb56b  8bc1                 mov      eax, ecx
0000000141feb56d  c1e802               shr      eax, 2
0000000141feb570  0bc1                 or       eax, ecx
0000000141feb572  8bc8                 mov      ecx, eax
0000000141feb574  c1e904               shr      ecx, 4
0000000141feb577  0bc8                 or       ecx, eax
0000000141feb579  8bd1                 mov      edx, ecx
0000000141feb57b  c1ea08               shr      edx, 8
0000000141feb57e  0bd1                 or       edx, ecx
0000000141feb580  488d8d98000000       lea      rcx, [rbp + 0x98]
0000000141feb587  8bc2                 mov      eax, edx
0000000141feb589  c1e810               shr      eax, 0x10
0000000141feb58c  0bd0                 or       edx, eax
0000000141feb58e  ffc2                 inc      edx
0000000141feb590  899588000000         mov      dword ptr [rbp + 0x88], edx
0000000141feb596  488b01               mov      rax, qword ptr [rcx]
0000000141feb599  8d14d500000000       lea      edx, [rdx*8]
0000000141feb5a0  ff5030               call     qword ptr [rax + 0x30]
0000000141feb5a3  48898590000000       mov      qword ptr [rbp + 0x90], rax
0000000141feb5aa  4885c0               test     rax, rax
0000000141feb5ad  7431                 je       0x141feb5e0
0000000141feb5af  8bd3                 mov      edx, ebx
0000000141feb5b1  399d88000000         cmp      dword ptr [rbp + 0x88], ebx
0000000141feb5b7  7e27                 jle      0x141feb5e0
0000000141feb5b9  488bcb               mov      rcx, rbx
0000000141feb5bc  0f1f4000             nop      dword ptr [rax]
0000000141feb5c0  488b8590000000       mov      rax, qword ptr [rbp + 0x90]
0000000141feb5c7  488d4908             lea      rcx, [rcx + 8]
0000000141feb5cb  ffc2                 inc      edx
0000000141feb5cd  48895c01f8           mov      qword ptr [rcx + rax - 8], rbx
0000000141feb5d2  3b9588000000         cmp      edx, dword ptr [rbp + 0x88]
0000000141feb5d8  7ce6                 jl       0x141feb5c0
0000000141feb5da  660f1f440000         nop      word ptr [rax + rax]
0000000141feb5e0  4533c9               xor      r9d, r9d
0000000141feb5e3  488d4d78             lea      rcx, [rbp + 0x78]
0000000141feb5e7  4c8bc6               mov      r8, rsi
0000000141feb5ea  488bd6               mov      rdx, rsi
0000000141feb5ed  e8aec3ffff           call     0x141fe79a0
0000000141feb5f2  4883c61e             add      rsi, 0x1e
0000000141feb5f6  4183c6ff             add      r14d, -1
0000000141feb5fa  75e4                 jne      0x141feb5e0
0000000141feb5fc  482b7560             sub      rsi, qword ptr [rbp + 0x60]
0000000141feb600  8b44244c             mov      eax, dword ptr [rsp + 0x4c]
0000000141feb604  483bf0               cmp      rsi, rax
0000000141feb607  0f8491000000         je       0x141feb69e
0000000141feb60d  381dd839a901         cmp      byte ptr [rip + 0x1a939d8], bl
0000000141feb613  743b                 je       0x141feb650
0000000141feb615  f705c939a901ffffff00 test     dword ptr [rip + 0x1a939c9], 0xffffff
0000000141feb61f  7628                 jbe      0x141feb649
0000000141feb621  8bc3                 mov      eax, ebx
0000000141feb623  ffc3                 inc      ebx
0000000141feb625  488d88ecefa703       lea      rcx, [rax + 0x3a7efec]
0000000141feb62c  83e007               and      eax, 7
0000000141feb62f  0fb68438e0efa703     movzx    eax, byte ptr [rax + rdi + 0x3a7efe0]
0000000141feb637  300439               xor      byte ptr [rcx + rdi], al
0000000141feb63a  8b05a839a901         mov      eax, dword ptr [rip + 0x1a939a8]
0000000141feb640  25ffffff00           and      eax, 0xffffff
0000000141feb645  3bd8                 cmp      ebx, eax
0000000141feb647  72d8                 jb       0x141feb621
0000000141feb649  c6059b39a90100       mov      byte ptr [rip + 0x1a9399b], 0
0000000141feb650  488d0d9539a901       lea      rcx, [rip + 0x1a93995]
0000000141feb657  e81478ffff           call     0x141fe2e70
0000000141feb65c  b805000000           mov      eax, 5
0000000141feb661  4c8bac24a8000000     mov      r13, qword ptr [rsp + 0xa8]
0000000141feb669  4c8ba424b0000000     mov      r12, qword ptr [rsp + 0xb0]
0000000141feb671  4c8bb424a0000000     mov      r14, qword ptr [rsp + 0xa0]
0000000141feb679  488bb424f0000000     mov      rsi, qword ptr [rsp + 0xf0]
0000000141feb681  488b8c2490000000     mov      rcx, qword ptr [rsp + 0x90]
0000000141feb689  4833cc               xor      rcx, rsp
0000000141feb68c  e8af866d00           call     0x1426c3d40
0000000141feb691  4881c4b8000000       add      rsp, 0xb8
0000000141feb698  415f                 pop      r15
0000000141feb69a  5f                   pop      rdi
0000000141feb69b  5d                   pop      rbp
0000000141feb69c  5b                   pop      rbx
0000000141feb69d  c3                   ret      
0000000141feb69e  448b442454           mov      r8d, dword ptr [rsp + 0x54]
0000000141feb6a3  4585c0               test     r8d, r8d
0000000141feb6a6  0f845f010000         je       0x141feb80b
0000000141feb6ac  381d9139a901         cmp      byte ptr [rip + 0x1a93991], bl
0000000141feb6b2  743c                 je       0x141feb6f0
0000000141feb6b4  f7058239a901ffffff00 test     dword ptr [rip + 0x1a93982], 0xffffff
0000000141feb6be  8bd3                 mov      edx, ebx
0000000141feb6c0  7628                 jbe      0x141feb6ea
0000000141feb6c2  8bc2                 mov      eax, edx
0000000141feb6c4  ffc2                 inc      edx
0000000141feb6c6  488d8844f0a703       lea      rcx, [rax + 0x3a7f044]
0000000141feb6cd  83e007               and      eax, 7
0000000141feb6d0  0fb6843838f0a703     movzx    eax, byte ptr [rax + rdi + 0x3a7f038]
0000000141feb6d8  300439               xor      byte ptr [rcx + rdi], al
0000000141feb6db  8b055f39a901         mov      eax, dword ptr [rip + 0x1a9395f]
0000000141feb6e1  25ffffff00           and      eax, 0xffffff
0000000141feb6e6  3bd0                 cmp      edx, eax
0000000141feb6e8  72d8                 jb       0x141feb6c2
0000000141feb6ea  881d5339a901         mov      byte ptr [rip + 0x1a93953], bl
0000000141feb6f0  4c8d0d4d39a901       lea      r9, [rip + 0x1a9394d]
0000000141feb6f7  498bd7               mov      rdx, r15
0000000141feb6fa  488bcd               mov      rcx, rbp
0000000141feb6fd  e88efaffff           call     0x141feb190
0000000141feb702  48894568             mov      qword ptr [rbp + 0x68], rax
0000000141feb706  488bf0               mov      rsi, rax
0000000141feb709  4885c0               test     rax, rax
0000000141feb70c  0f844affffff         je       0x141feb65c
0000000141feb712  448b742450           mov      r14d, dword ptr [rsp + 0x50]
0000000141feb717  41b108               mov      r9b, 8
0000000141feb71a  418bc6               mov      eax, r14d
0000000141feb71d  41b801000000         mov      r8d, 1
0000000141feb723  c1e803               shr      eax, 3
0000000141feb726  413bc5               cmp      eax, r13d
0000000141feb729  410f42c5             cmovb    eax, r13d
0000000141feb72d  ffc8                 dec      eax
0000000141feb72f  8bc8                 mov      ecx, eax
0000000141feb731  d1e9                 shr      ecx, 1
0000000141feb733  0bc8                 or       ecx, eax
0000000141feb735  8bc1                 mov      eax, ecx
0000000141feb737  c1e802               shr      eax, 2
0000000141feb73a  0bc1                 or       eax, ecx
0000000141feb73c  8bc8                 mov      ecx, eax
0000000141feb73e  c1e904               shr      ecx, 4
0000000141feb741  0bc8                 or       ecx, eax
0000000141feb743  8bc1                 mov      eax, ecx
0000000141feb745  c1e808               shr      eax, 8
0000000141feb748  0bc1                 or       eax, ecx
0000000141feb74a  488d8d60010000       lea      rcx, [rbp + 0x160]
0000000141feb751  8bd0                 mov      edx, eax
0000000141feb753  c1ea10               shr      edx, 0x10
0000000141feb756  0bd0                 or       edx, eax
0000000141feb758  ffc2                 inc      edx
0000000141feb75a  e851cbffff           call     0x141fe82b0
0000000141feb75f  4585f6               test     r14d, r14d
0000000141feb762  7448                 je       0x141feb7ac
0000000141feb764  0f1f4000             nop      dword ptr [rax]
0000000141feb768  0f1f840000000000     nop      dword ptr [rax + rax]
0000000141feb770  488b06               mov      rax, qword ptr [rsi]
0000000141feb773  488d5608             lea      rdx, [rsi + 8]
0000000141feb777  4885c0               test     rax, rax
0000000141feb77a  4c8bc6               mov      r8, rsi
0000000141feb77d  488d0c30             lea      rcx, [rax + rsi]
0000000141feb781  480f44cb             cmove    rcx, rbx
0000000141feb785  4533c9               xor      r9d, r9d
0000000141feb788  48890e               mov      qword ptr [rsi], rcx
0000000141feb78b  488d8d60010000       lea      rcx, [rbp + 0x160]
0000000141feb792  e809c2ffff           call     0x141fe79a0
0000000141feb797  0fb74624             movzx    eax, word ptr [rsi + 0x24]
0000000141feb79b  4883c628             add      rsi, 0x28
0000000141feb79f  48c1e005             shl      rax, 5
0000000141feb7a3  4803f0               add      rsi, rax
0000000141feb7a6  4183c6ff             add      r14d, -1
0000000141feb7aa  75c4                 jne      0x141feb770
0000000141feb7ac  482b7568             sub      rsi, qword ptr [rbp + 0x68]
0000000141feb7b0  8b442454             mov      eax, dword ptr [rsp + 0x54]
0000000141feb7b4  483bf0               cmp      rsi, rax
0000000141feb7b7  746c                 je       0x141feb825
0000000141feb7b9  381d9c38a901         cmp      byte ptr [rip + 0x1a9389c], bl
0000000141feb7bf  743e                 je       0x141feb7ff
0000000141feb7c1  f7058d38a901ffffff00 test     dword ptr [rip + 0x1a9388d], 0xffffff
0000000141feb7cb  762b                 jbe      0x141feb7f8
0000000141feb7cd  0f1f00               nop      dword ptr [rax]
0000000141feb7d0  8bc3                 mov      eax, ebx
0000000141feb7d2  ffc3                 inc      ebx
0000000141feb7d4  488d885cf0a703       lea      rcx, [rax + 0x3a7f05c]
0000000141feb7db  83e007               and      eax, 7
0000000141feb7de  0fb6843850f0a703     movzx    eax, byte ptr [rax + rdi + 0x3a7f050]
0000000141feb7e6  300439               xor      byte ptr [rcx + rdi], al
0000000141feb7e9  8b056938a901         mov      eax, dword ptr [rip + 0x1a93869]
0000000141feb7ef  25ffffff00           and      eax, 0xffffff
0000000141feb7f4  3bd8                 cmp      ebx, eax
0000000141feb7f6  72d8                 jb       0x141feb7d0
0000000141feb7f8  c6055c38a90100       mov      byte ptr [rip + 0x1a9385c], 0
0000000141feb7ff  488d0d5638a901       lea      rcx, [rip + 0x1a93856]
0000000141feb806  e94cfeffff           jmp      0x141feb657
0000000141feb80b  488d8d60010000       lea      rcx, [rbp + 0x160]
0000000141feb812  41b108               mov      r9b, 8
0000000141feb815  ba08000000           mov      edx, 8
0000000141feb81a  41b801000000         mov      r8d, 1
0000000141feb820  e88bcaffff           call     0x141fe82b0
0000000141feb825  395c246c             cmp      dword ptr [rsp + 0x6c], ebx
0000000141feb829  7650                 jbe      0x141feb87b
0000000141feb82b  381d7a38a901         cmp      byte ptr [rip + 0x1a9387a], bl
0000000141feb831  743c                 je       0x141feb86f
0000000141feb833  f7056b38a901ffffff00 test     dword ptr [rip + 0x1a9386b], 0xffffff
0000000141feb83d  7629                 jbe      0x141feb868
0000000141feb83f  90                   nop      
0000000141feb840  8bc3                 mov      eax, ebx
0000000141feb842  ffc3                 inc      ebx
0000000141feb844  488d88acf0a703       lea      rcx, [rax + 0x3a7f0ac]
0000000141feb84b  83e007               and      eax, 7
0000000141feb84e  0fb68438a0f0a703     movzx    eax, byte ptr [rax + rdi + 0x3a7f0a0]
0000000141feb856  300439               xor      byte ptr [rcx + rdi], al
0000000141feb859  8b054938a901         mov      eax, dword ptr [rip + 0x1a93849]
0000000141feb85f  25ffffff00           and      eax, 0xffffff
0000000141feb864  3bd8                 cmp      ebx, eax
0000000141feb866  72d8                 jb       0x141feb840
0000000141feb868  c6053c38a90100       mov      byte ptr [rip + 0x1a9383c], 0
0000000141feb86f  488d0d3638a901       lea      rcx, [rip + 0x1a93836]
0000000141feb876  e9dcfdffff           jmp      0x141feb657
0000000141feb87b  448b442470           mov      r8d, dword ptr [rsp + 0x70]
0000000141feb880  44894550             mov      dword ptr [rbp + 0x50], r8d
0000000141feb884  381d7138a901         cmp      byte ptr [rip + 0x1a93871], bl
0000000141feb88a  7442                 je       0x141feb8ce
0000000141feb88c  f7056238a901ffffff00 test     dword ptr [rip + 0x1a93862], 0xffffff
0000000141feb896  8bd3                 mov      edx, ebx
0000000141feb898  762e                 jbe      0x141feb8c8
0000000141feb89a  660f1f440000         nop      word ptr [rax + rax]
0000000141feb8a0  8bc2                 mov      eax, edx
0000000141feb8a2  ffc2                 inc      edx
0000000141feb8a4  488d88fcf0a703       lea      rcx, [rax + 0x3a7f0fc]
0000000141feb8ab  83e007               and      eax, 7
0000000141feb8ae  0fb68438f0f0a703     movzx    eax, byte ptr [rax + rdi + 0x3a7f0f0]
0000000141feb8b6  300439               xor      byte ptr [rcx + rdi], al
0000000141feb8b9  8b053938a901         mov      eax, dword ptr [rip + 0x1a93839]
0000000141feb8bf  25ffffff00           and      eax, 0xffffff
0000000141feb8c4  3bd0                 cmp      edx, eax
0000000141feb8c6  72d8                 jb       0x141feb8a0
0000000141feb8c8  881d2d38a901         mov      byte ptr [rip + 0x1a9382d], bl
0000000141feb8ce  4c8d0d2738a901       lea      r9, [rip + 0x1a93827]
0000000141feb8d5  498bd7               mov      rdx, r15
0000000141feb8d8  488bcd               mov      rcx, rbp
0000000141feb8db  e8b0f8ffff           call     0x141feb190
0000000141feb8e0  48894558             mov      qword ptr [rbp + 0x58], rax
0000000141feb8e4  4885c0               test     rax, rax
0000000141feb8e7  0f846ffdffff         je       0x141feb65c
0000000141feb8ed  8b442458             mov      eax, dword ptr [rsp + 0x58]
0000000141feb8f1  898564020000         mov      dword ptr [rbp + 0x264], eax
0000000141feb8f7  381d1638a901         cmp      byte ptr [rip + 0x1a93816], bl
0000000141feb8fd  743f                 je       0x141feb93e
0000000141feb8ff  f7050738a901ffffff00 test     dword ptr [rip + 0x1a93807], 0xffffff
0000000141feb909  8bd3                 mov      edx, ebx
0000000141feb90b  762b                 jbe      0x141feb938
0000000141feb90d  0f1f00               nop      dword ptr [rax]
0000000141feb910  8bc2                 mov      eax, edx
0000000141feb912  ffc2                 inc      edx
0000000141feb914  488d8814f1a703       lea      rcx, [rax + 0x3a7f114]
0000000141feb91b  83e007               and      eax, 7
0000000141feb91e  0fb6843808f1a703     movzx    eax, byte ptr [rax + rdi + 0x3a7f108]
0000000141feb926  300439               xor      byte ptr [rcx + rdi], al
0000000141feb929  8b05e137a901         mov      eax, dword ptr [rip + 0x1a937e1]
0000000141feb92f  25ffffff00           and      eax, 0xffffff
0000000141feb934  3bd0                 cmp      edx, eax
0000000141feb936  72d8                 jb       0x141feb910
0000000141feb938  881dd537a901         mov      byte ptr [rip + 0x1a937d5], bl
0000000141feb93e  448b44245c           mov      r8d, dword ptr [rsp + 0x5c]
0000000141feb943  4c8d0dca37a901       lea      r9, [rip + 0x1a937ca]
0000000141feb94a  498bd7               mov      rdx, r15
0000000141feb94d  488bcd               mov      rcx, rbp
0000000141feb950  e83bf8ffff           call     0x141feb190
0000000141feb955  48894570             mov      qword ptr [rbp + 0x70], rax
0000000141feb959  4885c0               test     rax, rax
0000000141feb95c  0f84fafcffff         je       0x141feb65c
0000000141feb962  498b07               mov      rax, qword ptr [r15]
0000000141feb965  498bcf               mov      rcx, r15
0000000141feb968  ff5040               call     qword ptr [rax + 0x40]
0000000141feb96b  85c0                 test     eax, eax
0000000141feb96d  755c                 jne      0x141feb9cb
0000000141feb96f  381dc637a901         cmp      byte ptr [rip + 0x1a937c6], bl
0000000141feb975  7448                 je       0x141feb9bf
0000000141feb977  f705b737a901ffffff00 test     dword ptr [rip + 0x1a937b7], 0xffffff
0000000141feb981  7635                 jbe      0x141feb9b8
0000000141feb983  0f1f4000             nop      dword ptr [rax]
0000000141feb987  660f1f840000000000   nop      word ptr [rax + rax]
0000000141feb990  8bc3                 mov      eax, ebx
0000000141feb992  ffc3                 inc      ebx
0000000141feb994  488d883cf1a703       lea      rcx, [rax + 0x3a7f13c]
0000000141feb99b  83e007               and      eax, 7
0000000141feb99e  0fb6843830f1a703     movzx    eax, byte ptr [rax + rdi + 0x3a7f130]
0000000141feb9a6  300439               xor      byte ptr [rcx + rdi], al
0000000141feb9a9  8b058937a901         mov      eax, dword ptr [rip + 0x1a93789]
0000000141feb9af  25ffffff00           and      eax, 0xffffff
0000000141feb9b4  3bd8                 cmp      ebx, eax
0000000141feb9b6  72d8                 jb       0x141feb990
0000000141feb9b8  c6057c37a90100       mov      byte ptr [rip + 0x1a9377c], 0
0000000141feb9bf  488d0d7637a901       lea      rcx, [rip + 0x1a93776]
0000000141feb9c6  e98cfcffff           jmp      0x141feb657
0000000141feb9cb  33c0                 xor      eax, eax
0000000141feb9cd  e98ffcffff           jmp      0x141feb661
