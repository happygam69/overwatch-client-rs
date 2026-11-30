; 0x142cfdf50..0x142cfe36a linear .pdata disassembly
0000000142cfdf50  4055                 push     rbp
0000000142cfdf52  53                   push     rbx
0000000142cfdf53  56                   push     rsi
0000000142cfdf54  57                   push     rdi
0000000142cfdf55  4154                 push     r12
0000000142cfdf57  4155                 push     r13
0000000142cfdf59  4156                 push     r14
0000000142cfdf5b  4157                 push     r15
0000000142cfdf5d  488dac2438feffff     lea      rbp, [rsp - 0x1c8]
0000000142cfdf65  4881ecc8020000       sub      rsp, 0x2c8
0000000142cfdf6c  488b05cd7fdc00       mov      rax, qword ptr [rip + 0xdc7fcd]
0000000142cfdf73  4833c4               xor      rax, rsp
0000000142cfdf76  488985b0010000       mov      qword ptr [rbp + 0x1b0], rax
0000000142cfdf7d  49634014             movsxd   rax, dword ptr [r8 + 0x14]
0000000142cfdf81  4d8bf8               mov      r15, r8
0000000142cfdf84  0f2815756a2800       movaps   xmm2, xmmword ptr [rip + 0x286a75]
0000000142cfdf8b  4c8bea               mov      r13, rdx
0000000142cfdf8e  488b92b8020000       mov      rdx, qword ptr [rdx + 0x2b8]
0000000142cfdf95  498bd9               mov      rbx, r9
0000000142cfdf98  48894c2460           mov      qword ptr [rsp + 0x60], rcx
0000000142cfdf9d  41b901000000         mov      r9d, 1
0000000142cfdfa3  33c9                 xor      ecx, ecx
0000000142cfdfa5  0f295540             movaps   xmmword ptr [rbp + 0x40], xmm2
0000000142cfdfa9  4c8d2440             lea      r12, [rax + rax*2]
0000000142cfdfad  0f295550             movaps   xmmword ptr [rbp + 0x50], xmm2
0000000142cfdfb1  49634020             movsxd   rax, dword ptr [r8 + 0x20]
0000000142cfdfb5  41be02000000         mov      r14d, 2
0000000142cfdfbb  49c1e406             shl      r12, 6
0000000142cfdfbf  4c03e2               add      r12, rdx
0000000142cfdfc2  48c7456000000000     mov      qword ptr [rbp + 0x60], 0
0000000142cfdfca  4c89642468           mov      qword ptr [rsp + 0x68], r12
0000000142cfdfcf  4c8d0440             lea      r8, [rax + rax*2]
0000000142cfdfd3  894d8c               mov      dword ptr [rbp - 0x74], ecx
0000000142cfdfd6  49c1e006             shl      r8, 6
0000000142cfdfda  4c03c2               add      r8, rdx
0000000142cfdfdd  48894d80             mov      qword ptr [rbp - 0x80], rcx
0000000142cfdfe1  4c89442458           mov      qword ptr [rsp + 0x58], r8
0000000142cfdfe6  c7459000000100       mov      dword ptr [rbp - 0x70], 0x10000
0000000142cfdfed  894dbc               mov      dword ptr [rbp - 0x44], ecx
0000000142cfdff0  48894db0             mov      qword ptr [rbp - 0x50], rcx
0000000142cfdff4  c745c000000100       mov      dword ptr [rbp - 0x40], 0x10000
0000000142cfdffb  894dec               mov      dword ptr [rbp - 0x14], ecx
0000000142cfdffe  48894de0             mov      qword ptr [rbp - 0x20], rcx
0000000142cfe002  c745f000000100       mov      dword ptr [rbp - 0x10], 0x10000
0000000142cfe009  894d1c               mov      dword ptr [rbp + 0x1c], ecx
0000000142cfe00c  48894d10             mov      qword ptr [rbp + 0x10], rcx
0000000142cfe010  c7452000000100       mov      dword ptr [rbp + 0x20], 0x10000
0000000142cfe017  45394f38             cmp      dword ptr [r15 + 0x38], r9d
0000000142cfe01b  7577                 jne      0x142cfe094
0000000142cfe01d  498b4730             mov      rax, qword ptr [r15 + 0x30]
0000000142cfe021  488d4c2470           lea      rcx, [rsp + 0x70]
0000000142cfe026  418bd6               mov      edx, r14d
0000000142cfe029  0f1f8000000000       nop      dword ptr [rax]
0000000142cfe030  488d8980000000       lea      rcx, [rcx + 0x80]
0000000142cfe037  0f1000               movups   xmm0, xmmword ptr [rax]
0000000142cfe03a  0f104810             movups   xmm1, xmmword ptr [rax + 0x10]
0000000142cfe03e  488d8080000000       lea      rax, [rax + 0x80]
0000000142cfe045  0f114180             movups   xmmword ptr [rcx - 0x80], xmm0
0000000142cfe049  0f1040a0             movups   xmm0, xmmword ptr [rax - 0x60]
0000000142cfe04d  0f114990             movups   xmmword ptr [rcx - 0x70], xmm1
0000000142cfe051  0f1048b0             movups   xmm1, xmmword ptr [rax - 0x50]
0000000142cfe055  0f1141a0             movups   xmmword ptr [rcx - 0x60], xmm0
0000000142cfe059  0f1040c0             movups   xmm0, xmmword ptr [rax - 0x40]
0000000142cfe05d  0f1149b0             movups   xmmword ptr [rcx - 0x50], xmm1
0000000142cfe061  0f1048d0             movups   xmm1, xmmword ptr [rax - 0x30]
0000000142cfe065  0f1141c0             movups   xmmword ptr [rcx - 0x40], xmm0
0000000142cfe069  0f1040e0             movups   xmm0, xmmword ptr [rax - 0x20]
0000000142cfe06d  0f1149d0             movups   xmmword ptr [rcx - 0x30], xmm1
0000000142cfe071  0f1048f0             movups   xmm1, xmmword ptr [rax - 0x10]
0000000142cfe075  0f1141e0             movups   xmmword ptr [rcx - 0x20], xmm0
0000000142cfe079  0f1149f0             movups   xmmword ptr [rcx - 0x10], xmm1
0000000142cfe07d  492bd1               sub      rdx, r9
0000000142cfe080  75ae                 jne      0x142cfe030
0000000142cfe082  33c9                 xor      ecx, ecx
0000000142cfe084  66894d92             mov      word ptr [rbp - 0x6e], cx
0000000142cfe088  66894dc2             mov      word ptr [rbp - 0x3e], cx
0000000142cfe08c  66894df2             mov      word ptr [rbp - 0xe], cx
0000000142cfe090  66894d22             mov      word ptr [rbp + 0x22], cx
0000000142cfe094  410f104810           movups   xmm1, xmmword ptr [r8 + 0x10]
0000000142cfe099  bf30000000           mov      edi, 0x30
0000000142cfe09e  410f10442410         movups   xmm0, xmmword ptr [r12 + 0x10]
0000000142cfe0a4  498bf7               mov      rsi, r15
0000000142cfe0a7  410f5c0c24           subps    xmm1, xmmword ptr [r12]
0000000142cfe0ac  410f5c00             subps    xmm0, xmmword ptr [r8]
0000000142cfe0b0  0f56c8               orps     xmm1, xmm0
0000000142cfe0b3  0f50c1               movmskps eax, xmm1
0000000142cfe0b6  a807                 test     al, 7
0000000142cfe0b8  7454                 je       0x142cfe10e
0000000142cfe0ba  49833c3f00           cmp      qword ptr [r15 + rdi], 0
0000000142cfe0bf  0f8479020000         je       0x142cfe33e
0000000142cfe0c5  4885db               test     rbx, rbx
0000000142cfe0c8  740e                 je       0x142cfe0d8
0000000142cfe0ca  488bcb               mov      rcx, rbx
0000000142cfe0cd  e84e6b99ff           call     0x142694c20
0000000142cfe0d2  41b901000000         mov      r9d, 1
0000000142cfe0d8  488b143e             mov      rdx, qword ptr [rsi + rdi]
0000000142cfe0dc  4885d2               test     rdx, rdx
0000000142cfe0df  7414                 je       0x142cfe0f5
0000000142cfe0e1  458bc1               mov      r8d, r9d
0000000142cfe0e4  498bcd               mov      rcx, r13
0000000142cfe0e7  e85429fcff           call     0x142cc0a40
0000000142cfe0ec  4533f6               xor      r14d, r14d
0000000142cfe0ef  4c89343e             mov      qword ptr [rsi + rdi], r14
0000000142cfe0f3  eb03                 jmp      0x142cfe0f8
0000000142cfe0f5  4533f6               xor      r14d, r14d
0000000142cfe0f8  4885db               test     rbx, rbx
0000000142cfe0fb  0f8440020000         je       0x142cfe341
0000000142cfe101  488bcb               mov      rcx, rbx
0000000142cfe104  e8476b99ff           call     0x142694c50
0000000142cfe109  e933020000           jmp      0x142cfe341
0000000142cfe10e  48898d80000000       mov      qword ptr [rbp + 0x80], rcx
0000000142cfe115  488d9590010000       lea      rdx, [rbp + 0x190]
0000000142cfe11c  48898db0000000       mov      qword ptr [rbp + 0xb0], rcx
0000000142cfe123  4d8bc5               mov      r8, r13
0000000142cfe126  48898de0000000       mov      qword ptr [rbp + 0xe0], rcx
0000000142cfe12d  48898d10010000       mov      qword ptr [rbp + 0x110], rcx
0000000142cfe134  498bcc               mov      rcx, r12
0000000142cfe137  0f299540010000       movaps   xmmword ptr [rbp + 0x140], xmm2
0000000142cfe13e  0f299550010000       movaps   xmmword ptr [rbp + 0x150], xmm2
0000000142cfe145  48c7856001000000000000 mov      qword ptr [rbp + 0x160], 0
0000000142cfe150  c7858c00000000000000 mov      dword ptr [rbp + 0x8c], 0
0000000142cfe15a  c7859000000000000100 mov      dword ptr [rbp + 0x90], 0x10000
0000000142cfe164  c785bc00000000000000 mov      dword ptr [rbp + 0xbc], 0
0000000142cfe16e  c785c000000000000100 mov      dword ptr [rbp + 0xc0], 0x10000
0000000142cfe178  c785ec00000000000000 mov      dword ptr [rbp + 0xec], 0
0000000142cfe182  c785f000000000000100 mov      dword ptr [rbp + 0xf0], 0x10000
0000000142cfe18c  c7851c01000000000000 mov      dword ptr [rbp + 0x11c], 0
0000000142cfe196  c7852001000000000100 mov      dword ptr [rbp + 0x120], 0x10000
0000000142cfe1a0  e8dba9fbff           call     0x142cb8b80
0000000142cfe1a5  488b4c2458           mov      rcx, qword ptr [rsp + 0x58]
0000000142cfe1aa  488d9570010000       lea      rdx, [rbp + 0x170]
0000000142cfe1b1  4d8bc5               mov      r8, r13
0000000142cfe1b4  e8c7a9fbff           call     0x142cb8b80
0000000142cfe1b9  488b542458           mov      rdx, qword ptr [rsp + 0x58]
0000000142cfe1be  4c8d4570             lea      r8, [rbp + 0x70]
0000000142cfe1c2  450fb7a424aa000000   movzx    r12d, word ptr [r12 + 0xaa]
0000000142cfe1cb  0fb782aa000000       movzx    eax, word ptr [rdx + 0xaa]
0000000142cfe1d2  6689442450           mov      word ptr [rsp + 0x50], ax
0000000142cfe1d7  488b442460           mov      rax, qword ptr [rsp + 0x60]
0000000142cfe1dc  488d4810             lea      rcx, [rax + 0x10]
0000000142cfe1e0  4c8d4804             lea      r9, [rax + 4]
0000000142cfe1e4  0fb68530020000       movzx    eax, byte ptr [rbp + 0x230]
0000000142cfe1eb  88442448             mov      byte ptr [rsp + 0x48], al
0000000142cfe1ef  488d8570010000       lea      rax, [rbp + 0x170]
0000000142cfe1f6  4889442440           mov      qword ptr [rsp + 0x40], rax
0000000142cfe1fb  488d8590010000       lea      rax, [rbp + 0x190]
0000000142cfe202  4889442438           mov      qword ptr [rsp + 0x38], rax
0000000142cfe207  488b442468           mov      rax, qword ptr [rsp + 0x68]
0000000142cfe20c  4889542430           mov      qword ptr [rsp + 0x30], rdx
0000000142cfe211  488d542470           lea      rdx, [rsp + 0x70]
0000000142cfe216  4889442428           mov      qword ptr [rsp + 0x28], rax
0000000142cfe21b  48894c2420           mov      qword ptr [rsp + 0x20], rcx
0000000142cfe220  498bcd               mov      rcx, r13
0000000142cfe223  e858f0ffff           call     0x142cfd280
0000000142cfe228  488b0c3e             mov      rcx, qword ptr [rsi + rdi]
0000000142cfe22c  84c0                 test     al, al
0000000142cfe22e  0f84d1000000         je       0x142cfe305
0000000142cfe234  4885c9               test     rcx, rcx
0000000142cfe237  7539                 jne      0x142cfe272
0000000142cfe239  4885db               test     rbx, rbx
0000000142cfe23c  7423                 je       0x142cfe261
0000000142cfe23e  488bcb               mov      rcx, rbx
0000000142cfe241  e8da6999ff           call     0x142694c20
0000000142cfe246  ba01000000           mov      edx, 1
0000000142cfe24b  498bcd               mov      rcx, r13
0000000142cfe24e  e8ed04fcff           call     0x142cbe740
0000000142cfe253  488bcb               mov      rcx, rbx
0000000142cfe256  4889043e             mov      qword ptr [rsi + rdi], rax
0000000142cfe25a  e8f16999ff           call     0x142694c50
0000000142cfe25f  eb11                 jmp      0x142cfe272
0000000142cfe261  ba01000000           mov      edx, 1
0000000142cfe266  498bcd               mov      rcx, r13
0000000142cfe269  e8d204fcff           call     0x142cbe740
0000000142cfe26e  4889043e             mov      qword ptr [rsi + rdi], rax
0000000142cfe272  0fb7442450           movzx    eax, word ptr [rsp + 0x50]
0000000142cfe277  488d4d70             lea      rcx, [rbp + 0x70]
0000000142cfe27b  66898564010000       mov      word ptr [rbp + 0x164], ax
0000000142cfe282  498b4730             mov      rax, qword ptr [r15 + 0x30]
0000000142cfe286  664489a590000000     mov      word ptr [rbp + 0x90], r12w
0000000142cfe28e  664489a5c0000000     mov      word ptr [rbp + 0xc0], r12w
0000000142cfe296  664489a5f0000000     mov      word ptr [rbp + 0xf0], r12w
0000000142cfe29e  664489a520010000     mov      word ptr [rbp + 0x120], r12w
0000000142cfe2a6  488d8080000000       lea      rax, [rax + 0x80]
0000000142cfe2ad  0f1001               movups   xmm0, xmmword ptr [rcx]
0000000142cfe2b0  488d8980000000       lea      rcx, [rcx + 0x80]
0000000142cfe2b7  0f114080             movups   xmmword ptr [rax - 0x80], xmm0
0000000142cfe2bb  0f104990             movups   xmm1, xmmword ptr [rcx - 0x70]
0000000142cfe2bf  0f114890             movups   xmmword ptr [rax - 0x70], xmm1
0000000142cfe2c3  0f1041a0             movups   xmm0, xmmword ptr [rcx - 0x60]
0000000142cfe2c7  0f1140a0             movups   xmmword ptr [rax - 0x60], xmm0
0000000142cfe2cb  0f1049b0             movups   xmm1, xmmword ptr [rcx - 0x50]
0000000142cfe2cf  0f1148b0             movups   xmmword ptr [rax - 0x50], xmm1
0000000142cfe2d3  0f1041c0             movups   xmm0, xmmword ptr [rcx - 0x40]
0000000142cfe2d7  0f1140c0             movups   xmmword ptr [rax - 0x40], xmm0
0000000142cfe2db  0f1049d0             movups   xmm1, xmmword ptr [rcx - 0x30]
0000000142cfe2df  0f1148d0             movups   xmmword ptr [rax - 0x30], xmm1
0000000142cfe2e3  0f1041e0             movups   xmm0, xmmword ptr [rcx - 0x20]
0000000142cfe2e7  0f1140e0             movups   xmmword ptr [rax - 0x20], xmm0
0000000142cfe2eb  0f1049f0             movups   xmm1, xmmword ptr [rcx - 0x10]
0000000142cfe2ef  0f1148f0             movups   xmmword ptr [rax - 0x10], xmm1
0000000142cfe2f3  4983ee01             sub      r14, 1
0000000142cfe2f7  75ad                 jne      0x142cfe2a6
0000000142cfe2f9  41c7473801000000     mov      dword ptr [r15 + 0x38], 1
0000000142cfe301  b001                 mov      al, 1
0000000142cfe303  eb42                 jmp      0x142cfe347
0000000142cfe305  4885c9               test     rcx, rcx
0000000142cfe308  7434                 je       0x142cfe33e
0000000142cfe30a  4885db               test     rbx, rbx
0000000142cfe30d  7408                 je       0x142cfe317
0000000142cfe30f  488bcb               mov      rcx, rbx
0000000142cfe312  e8096999ff           call     0x142694c20
0000000142cfe317  488b143e             mov      rdx, qword ptr [rsi + rdi]
0000000142cfe31b  4885d2               test     rdx, rdx
0000000142cfe31e  0f84d1fdffff         je       0x142cfe0f5
0000000142cfe324  41b801000000         mov      r8d, 1
0000000142cfe32a  498bcd               mov      rcx, r13
0000000142cfe32d  e80e27fcff           call     0x142cc0a40
0000000142cfe332  4533f6               xor      r14d, r14d
0000000142cfe335  4c89343e             mov      qword ptr [rsi + rdi], r14
0000000142cfe339  e9bafdffff           jmp      0x142cfe0f8
0000000142cfe33e  4533f6               xor      r14d, r14d
0000000142cfe341  45897738             mov      dword ptr [r15 + 0x38], r14d
0000000142cfe345  32c0                 xor      al, al
0000000142cfe347  488b8db0010000       mov      rcx, qword ptr [rbp + 0x1b0]
0000000142cfe34e  4833cc               xor      rcx, rsp
0000000142cfe351  e8ea599cff           call     0x1426c3d40
0000000142cfe356  4881c4c8020000       add      rsp, 0x2c8
0000000142cfe35d  415f                 pop      r15
0000000142cfe35f  415e                 pop      r14
0000000142cfe361  415d                 pop      r13
0000000142cfe363  415c                 pop      r12
0000000142cfe365  5f                   pop      rdi
0000000142cfe366  5e                   pop      rsi
0000000142cfe367  5b                   pop      rbx
0000000142cfe368  5d                   pop      rbp
0000000142cfe369  c3                   ret      
