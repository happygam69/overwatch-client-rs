; 0x1424da910..0x1424daba4 linear .pdata disassembly
00000001424da910  48895c2408           mov      qword ptr [rsp + 8], rbx
00000001424da915  48896c2418           mov      qword ptr [rsp + 0x18], rbp
00000001424da91a  4889742420           mov      qword ptr [rsp + 0x20], rsi
00000001424da91f  4889542410           mov      qword ptr [rsp + 0x10], rdx
00000001424da924  57                   push     rdi
00000001424da925  4154                 push     r12
00000001424da927  4155                 push     r13
00000001424da929  4156                 push     r14
00000001424da92b  4157                 push     r15
00000001424da92d  4883ec30             sub      rsp, 0x30
00000001424da931  458be9               mov      r13d, r9d
00000001424da934  4c8bf1               mov      r14, rcx
00000001424da937  4585c9               test     r9d, r9d
00000001424da93a  0f8424020000         je       0x1424dab64
00000001424da940  0fb6795e             movzx    edi, byte ptr [rcx + 0x5e]
00000001424da944  33db                 xor      ebx, ebx
00000001424da946  410fb6c0             movzx    eax, r8b
00000001424da94a  3bf8                 cmp      edi, eax
00000001424da94c  0f42c7               cmovb    eax, edi
00000001424da94f  4533e4               xor      r12d, r12d
00000001424da952  395978               cmp      dword ptr [rcx + 0x78], ebx
00000001424da955  0f864c010000         jbe      0x1424daaa7
00000001424da95b  8bc8                 mov      ecx, eax
00000001424da95d  48894c2420           mov      qword ptr [rsp + 0x20], rcx
00000001424da962  488b34da             mov      rsi, qword ptr [rdx + rbx*8]
00000001424da966  4c8bc1               mov      r8, rcx
00000001424da969  400fb6c7             movzx    eax, dil
00000001424da96d  488bce               mov      rcx, rsi
00000001424da970  410fafc4             imul     eax, r12d
00000001424da974  49038688000000       add      rax, qword ptr [r14 + 0x88]
00000001424da97b  488bd0               mov      rdx, rax
00000001424da97e  4889442428           mov      qword ptr [rsp + 0x28], rax
00000001424da983  e86843a200           call     0x142efecf0
00000001424da988  85c0                 test     eax, eax
00000001424da98a  0f8ff8010000         jg       0x1424dab88
00000001424da990  418bd4               mov      edx, r12d
00000001424da993  498bce               mov      rcx, r14
00000001424da996  e8f5fbffff           call     0x1424da590
00000001424da99b  84c0                 test     al, al
00000001424da99d  0f85c3010000         jne      0x1424dab66
00000001424da9a3  418b4e74             mov      ecx, dword ptr [r14 + 0x74]
00000001424da9a7  8bc1                 mov      eax, ecx
00000001424da9a9  458b7e60             mov      r15d, dword ptr [r14 + 0x60]
00000001424da9ad  410fafc4             imul     eax, r12d
00000001424da9b1  442bf8               sub      r15d, eax
00000001424da9b4  413bcf               cmp      ecx, r15d
00000001424da9b7  440f42f9             cmovb    r15d, ecx
00000001424da9bb  33ff                 xor      edi, edi
00000001424da9bd  4585ff               test     r15d, r15d
00000001424da9c0  0f84e1000000         je       0x1424daaa7
00000001424da9c6  66660f1f840000000000 nop      word ptr [rax + rax]
00000001424da9d0  4c8b442420           mov      r8, qword ptr [rsp + 0x20]
00000001424da9d5  8bef                 mov      ebp, edi
00000001424da9d7  410faf6e70           imul     ebp, dword ptr [r14 + 0x70]
00000001424da9dc  488bd6               mov      rdx, rsi
00000001424da9df  4903ae98000000       add      rbp, qword ptr [r14 + 0x98]
00000001424da9e6  488bcd               mov      rcx, rbp
00000001424da9e9  e80243a200           call     0x142efecf0
00000001424da9ee  85c0                 test     eax, eax
00000001424da9f0  7907                 jns      0x1424da9f9
00000001424da9f2  ffc7                 inc      edi
00000001424da9f4  e9a5000000           jmp      0x1424daa9e
00000001424da9f9  488b942488000000     mov      rdx, qword ptr [rsp + 0x88]
00000001424daa01  488b8c2480000000     mov      rcx, qword ptr [rsp + 0x80]
00000001424daa09  4c8d14da             lea      r10, [rdx + rbx*8]
00000001424daa0d  85c0                 test     eax, eax
00000001424daa0f  7e0d                 jle      0x1424daa1e
00000001424daa11  49c70200000000       mov      qword ptr [r10], 0
00000001424daa18  c6040b00             mov      byte ptr [rbx + rcx], 0
00000001424daa1c  eb52                 jmp      0x1424daa70
00000001424daa1e  c6040b01             mov      byte ptr [rbx + rcx], 1
00000001424daa22  450fb6465e           movzx    r8d, byte ptr [r14 + 0x5e]
00000001424daa27  410fb64e5d           movzx    ecx, byte ptr [r14 + 0x5d]
00000001424daa2c  4c03c5               add      r8, rbp
00000001424daa2f  49c70200000000       mov      qword ptr [r10], 0
00000001424daa36  4c03c1               add      r8, rcx
00000001424daa39  410fb6465c           movzx    eax, byte ptr [r14 + 0x5c]
00000001424daa3e  2c01                 sub      al, 1
00000001424daa40  782c                 js       0x1424daa6e
00000001424daa42  4533c9               xor      r9d, r9d
00000001424daa45  6666660f1f840000000000 nop      word ptr [rax + rax]
00000001424daa50  410fb610             movzx    edx, byte ptr [r8]
00000001424daa54  4d8d4001             lea      r8, [r8 + 1]
00000001424daa58  0fb6c8               movzx    ecx, al
00000001424daa5b  c1e103               shl      ecx, 3
00000001424daa5e  48d3e2               shl      rdx, cl
00000001424daa61  490bd1               or       rdx, r9
00000001424daa64  2c01                 sub      al, 1
00000001424daa66  498912               mov      qword ptr [r10], rdx
00000001424daa69  4c8bca               mov      r9, rdx
00000001424daa6c  79e2                 jns      0x1424daa50
00000001424daa6e  ffc7                 inc      edi
00000001424daa70  ffc3                 inc      ebx
00000001424daa72  413bdd               cmp      ebx, r13d
00000001424daa75  0f84e9000000         je       0x1424dab64
00000001424daa7b  488b4c2468           mov      rcx, qword ptr [rsp + 0x68]
00000001424daa80  4c8b442420           mov      r8, qword ptr [rsp + 0x20]
00000001424daa85  488b542428           mov      rdx, qword ptr [rsp + 0x28]
00000001424daa8a  488b34d9             mov      rsi, qword ptr [rcx + rbx*8]
00000001424daa8e  488bce               mov      rcx, rsi
00000001424daa91  e85a42a200           call     0x142efecf0
00000001424daa96  85c0                 test     eax, eax
00000001424daa98  0f8fe5000000         jg       0x1424dab83
00000001424daa9e  413bff               cmp      edi, r15d
00000001424daaa1  0f8229ffffff         jb       0x1424da9d0
00000001424daaa7  458bc5               mov      r8d, r13d
00000001424daaaa  442bc3               sub      r8d, ebx
00000001424daaad  413bdd               cmp      ebx, r13d
00000001424daab0  0f83ae000000         jae      0x1424dab64
00000001424daab6  488bac2480000000     mov      rbp, qword ptr [rsp + 0x80]
00000001424daabe  4c8bb42488000000     mov      r14, qword ptr [rsp + 0x88]
00000001424daac6  4183f802             cmp      r8d, 2
00000001424daaca  7266                 jb       0x1424dab32
00000001424daacc  418d45ff             lea      eax, [r13 - 1]
00000001424daad0  498d0cc6             lea      rcx, [r14 + rax*8]
00000001424daad4  4c8d0c28             lea      r9, [rax + rbp]
00000001424daad8  488d042b             lea      rax, [rbx + rbp]
00000001424daadc  4d8d14de             lea      r10, [r14 + rbx*8]
00000001424daae0  483bc1               cmp      rax, rcx
00000001424daae3  7705                 ja       0x1424daaea
00000001424daae5  4d3bca               cmp      r9, r10
00000001424daae8  7348                 jae      0x1424dab32
00000001424daaea  4183e001             and      r8d, 1
00000001424daaee  8bcb                 mov      ecx, ebx
00000001424daaf0  418bc5               mov      eax, r13d
00000001424daaf3  412bc0               sub      eax, r8d
00000001424daaf6  83c302               add      ebx, 2
00000001424daaf9  8bf3                 mov      esi, ebx
00000001424daafb  3bd8                 cmp      ebx, eax
00000001424daafd  72f7                 jb       0x1424daaf6
00000001424daaff  2bc1                 sub      eax, ecx
00000001424dab01  488bd9               mov      rbx, rcx
00000001424dab04  498d0cce             lea      rcx, [r14 + rcx*8]
00000001424dab08  33d2                 xor      edx, edx
00000001424dab0a  8d7801               lea      edi, [rax + 1]
00000001424dab0d  4883e7fe             and      rdi, 0xfffffffffffffffe
00000001424dab11  4c8bc7               mov      r8, rdi
00000001424dab14  49c1e003             shl      r8, 3
00000001424dab18  e8333ea200           call     0x142efe950
00000001424dab1d  4c8bc7               mov      r8, rdi
00000001424dab20  488d0c2b             lea      rcx, [rbx + rbp]
00000001424dab24  33d2                 xor      edx, edx
00000001424dab26  e8253ea200           call     0x142efe950
00000001424dab2b  8bde                 mov      ebx, esi
00000001424dab2d  413bf5               cmp      esi, r13d
00000001424dab30  7332                 jae      0x1424dab64
00000001424dab32  8bc3                 mov      eax, ebx
00000001424dab34  442beb               sub      r13d, ebx
00000001424dab37  4533c0               xor      r8d, r8d
00000001424dab3a  488d0c28             lea      rcx, [rax + rbp]
00000001424dab3e  498d14c6             lea      rdx, [r14 + rax*8]
00000001424dab42  418bc5               mov      eax, r13d
00000001424dab45  6666660f1f840000000000 nop      word ptr [rax + rax]
00000001424dab50  4c8902               mov      qword ptr [rdx], r8
00000001424dab53  488d5208             lea      rdx, [rdx + 8]
00000001424dab57  448801               mov      byte ptr [rcx], r8b
00000001424dab5a  488d4901             lea      rcx, [rcx + 1]
00000001424dab5e  4883e801             sub      rax, 1
00000001424dab62  75ec                 jne      0x1424dab50
00000001424dab64  32c0                 xor      al, al
00000001424dab66  488b5c2460           mov      rbx, qword ptr [rsp + 0x60]
00000001424dab6b  488b6c2470           mov      rbp, qword ptr [rsp + 0x70]
00000001424dab70  488b742478           mov      rsi, qword ptr [rsp + 0x78]
00000001424dab75  4883c430             add      rsp, 0x30
00000001424dab79  415f                 pop      r15
00000001424dab7b  415e                 pop      r14
00000001424dab7d  415d                 pop      r13
00000001424dab7f  415c                 pop      r12
00000001424dab81  5f                   pop      rdi
00000001424dab82  c3                   ret      
00000001424dab83  410fb67e5e           movzx    edi, byte ptr [r14 + 0x5e]
00000001424dab88  41ffc4               inc      r12d
00000001424dab8b  453b6678             cmp      r12d, dword ptr [r14 + 0x78]
00000001424dab8f  0f8312ffffff         jae      0x1424daaa7
00000001424dab95  488b4c2420           mov      rcx, qword ptr [rsp + 0x20]
00000001424dab9a  488b542468           mov      rdx, qword ptr [rsp + 0x68]
00000001424dab9f  e9befdffff           jmp      0x1424da962
