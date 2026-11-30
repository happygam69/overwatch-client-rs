; 0x142ccb1b0..0x142ccbd59 linear .pdata disassembly
0000000142ccb1b0  4489442418           mov      dword ptr [rsp + 0x18], r8d
0000000142ccb1b5  48894c2408           mov      qword ptr [rsp + 8], rcx
0000000142ccb1ba  53                   push     rbx
0000000142ccb1bb  55                   push     rbp
0000000142ccb1bc  4154                 push     r12
0000000142ccb1be  4155                 push     r13
0000000142ccb1c0  4156                 push     r14
0000000142ccb1c2  4157                 push     r15
0000000142ccb1c4  4881ec98000000       sub      rsp, 0x98
0000000142ccb1cb  4c8ba424f0000000     mov      r12, qword ptr [rsp + 0xf0]
0000000142ccb1d3  4d8bf1               mov      r14, r9
0000000142ccb1d6  4d63c8               movsxd   r9, r8d
0000000142ccb1d9  4c8bea               mov      r13, rdx
0000000142ccb1dc  488be9               mov      rbp, rcx
0000000142ccb1df  4d8bd9               mov      r11, r9
0000000142ccb1e2  4183f904             cmp      r9d, 4
0000000142ccb1e6  0f8fb6000000         jg       0x142ccb2a2
0000000142ccb1ec  48635938             movsxd   rbx, dword ptr [rcx + 0x38]
0000000142ccb1f0  4533c0               xor      r8d, r8d
0000000142ccb1f3  488b5530             mov      rdx, qword ptr [rbp + 0x30]
0000000142ccb1f7  41bfffffffff         mov      r15d, 0xffffffff
0000000142ccb1fd  8d4301               lea      eax, [rbx + 1]
0000000142ccb200  894138               mov      dword ptr [rcx + 0x38], eax
0000000142ccb203  488d0c9b             lea      rcx, [rbx + rbx*4]
0000000142ccb207  4803c9               add      rcx, rcx
0000000142ccb20a  4c8944ca20           mov      qword ptr [rdx + rcx*8 + 0x20], r8
0000000142ccb20f  48c744ca34ffffffff   mov      qword ptr [rdx + rcx*8 + 0x34], 0xffffffffffffffff
0000000142ccb218  4c896cca28           mov      qword ptr [rdx + rcx*8 + 0x28], r13
0000000142ccb21d  44894cca3c           mov      dword ptr [rdx + rcx*8 + 0x3c], r9d
0000000142ccb222  410f104500           movups   xmm0, xmmword ptr [r13]
0000000142ccb227  0f1104ca             movups   xmmword ptr [rdx + rcx*8], xmm0
0000000142ccb22b  410f104d10           movups   xmm1, xmmword ptr [r13 + 0x10]
0000000142ccb230  0f114cca10           movups   xmmword ptr [rdx + rcx*8 + 0x10], xmm1
0000000142ccb235  450fb74554           movzx    r8d, word ptr [r13 + 0x54]
0000000142ccb23a  66448944ca44         mov      word ptr [rdx + rcx*8 + 0x44], r8w
0000000142ccb240  4983f901             cmp      r9, 1
0000000142ccb244  7e3b                 jle      0x142ccb281
0000000142ccb246  4d8d8db4000000       lea      r9, [r13 + 0xb4]
0000000142ccb24d  49ffcb               dec      r11
0000000142ccb250  0f1004ca             movups   xmm0, xmmword ptr [rdx + rcx*8]
0000000142ccb254  0f104cca10           movups   xmm1, xmmword ptr [rdx + rcx*8 + 0x10]
0000000142ccb259  410f5d41ac           minps    xmm0, xmmword ptr [r9 - 0x54]
0000000142ccb25e  410f5f49bc           maxps    xmm1, xmmword ptr [r9 - 0x44]
0000000142ccb263  4d8d4960             lea      r9, [r9 + 0x60]
0000000142ccb267  0f1104ca             movups   xmmword ptr [rdx + rcx*8], xmm0
0000000142ccb26b  0f114cca10           movups   xmmword ptr [rdx + rcx*8 + 0x10], xmm1
0000000142ccb270  66450b41a0           or       r8w, word ptr [r9 - 0x60]
0000000142ccb275  66448944ca44         mov      word ptr [rdx + rcx*8 + 0x44], r8w
0000000142ccb27b  4983eb01             sub      r11, 1
0000000142ccb27f  75cf                 jne      0x142ccb250
0000000142ccb281  c744ca4001000000     mov      dword ptr [rdx + rcx*8 + 0x40], 1
0000000142ccb289  8bc3                 mov      eax, ebx
0000000142ccb28b  44897cca30           mov      dword ptr [rdx + rcx*8 + 0x30], r15d
0000000142ccb290  4881c498000000       add      rsp, 0x98
0000000142ccb297  415f                 pop      r15
0000000142ccb299  415e                 pop      r14
0000000142ccb29b  415d                 pop      r13
0000000142ccb29d  415c                 pop      r12
0000000142ccb29f  5d                   pop      rbp
0000000142ccb2a0  5b                   pop      rbx
0000000142ccb2a1  c3                   ret      
0000000142ccb2a2  0f105a20             movups   xmm3, xmmword ptr [rdx + 0x20]
0000000142ccb2a6  498d49ff             lea      rcx, [r9 - 1]
0000000142ccb2aa  0f28cb               movaps   xmm1, xmm3
0000000142ccb2ad  4983fb01             cmp      r11, 1
0000000142ccb2b1  7e1d                 jle      0x142ccb2d0
0000000142ccb2b3  488d8280000000       lea      rax, [rdx + 0x80]
0000000142ccb2ba  488bd1               mov      rdx, rcx
0000000142ccb2bd  0f1f00               nop      dword ptr [rax]
0000000142ccb2c0  0f5d18               minps    xmm3, xmmword ptr [rax]
0000000142ccb2c3  0f5f08               maxps    xmm1, xmmword ptr [rax]
0000000142ccb2c6  488d4060             lea      rax, [rax + 0x60]
0000000142ccb2ca  4883ea01             sub      rdx, 1
0000000142ccb2ce  75f0                 jne      0x142ccb2c0
0000000142ccb2d0  f30f1015ece42b00     movss    xmm2, dword ptr [rip + 0x2be4ec]
0000000142ccb2d8  0f5ccb               subps    xmm1, xmm3
0000000142ccb2db  4889b424d8000000     mov      qword ptr [rsp + 0xd8], rsi
0000000142ccb2e3  4889bc2490000000     mov      qword ptr [rsp + 0x90], rdi
0000000142ccb2eb  0f2fca               comiss   xmm1, xmm2
0000000142ccb2ee  0f836e010000         jae      0x142ccb462
0000000142ccb2f4  0f28c1               movaps   xmm0, xmm1
0000000142ccb2f7  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142ccb2fb  0f2fc2               comiss   xmm0, xmm2
0000000142ccb2fe  0f835e010000         jae      0x142ccb462
0000000142ccb304  0f28c1               movaps   xmm0, xmm1
0000000142ccb307  0fc6c1aa             shufps   xmm0, xmm1, 0xaa
0000000142ccb30b  0f2fc2               comiss   xmm0, xmm2
0000000142ccb30e  0f834e010000         jae      0x142ccb462
0000000142ccb314  410f105500           movups   xmm2, xmmword ptr [r13]
0000000142ccb319  410f104d10           movups   xmm1, xmmword ptr [r13 + 0x10]
0000000142ccb31e  4983fb01             cmp      r11, 1
0000000142ccb322  7e1d                 jle      0x142ccb341
0000000142ccb324  498d4560             lea      rax, [r13 + 0x60]
0000000142ccb328  0f1f840000000000     nop      dword ptr [rax + rax]
0000000142ccb330  0f5d10               minps    xmm2, xmmword ptr [rax]
0000000142ccb333  0f5f4810             maxps    xmm1, xmmword ptr [rax + 0x10]
0000000142ccb337  488d4060             lea      rax, [rax + 0x60]
0000000142ccb33b  4883e901             sub      rcx, 1
0000000142ccb33f  75ef                 jne      0x142ccb330
0000000142ccb341  0f28d9               movaps   xmm3, xmm1
0000000142ccb344  4533c0               xor      r8d, r8d
0000000142ccb347  0f5cda               subps    xmm3, xmm2
0000000142ccb34a  ba02000000           mov      edx, 2
0000000142ccb34f  0f28e3               movaps   xmm4, xmm3
0000000142ccb352  0fc6e355             shufps   xmm4, xmm3, 0x55
0000000142ccb356  0f2fdc               comiss   xmm3, xmm4
0000000142ccb359  7611                 jbe      0x142ccb36c
0000000142ccb35b  0f28c3               movaps   xmm0, xmm3
0000000142ccb35e  0fc6c3aa             shufps   xmm0, xmm3, 0xaa
0000000142ccb362  0f2fd8               comiss   xmm3, xmm0
0000000142ccb365  7605                 jbe      0x142ccb36c
0000000142ccb367  418bd0               mov      edx, r8d
0000000142ccb36a  eb11                 jmp      0x142ccb37d
0000000142ccb36c  0fc6dbaa             shufps   xmm3, xmm3, 0xaa
0000000142ccb370  41ba01000000         mov      r10d, 1
0000000142ccb376  0f2fe3               comiss   xmm4, xmm3
0000000142ccb379  410f47d2             cmova    edx, r10d
0000000142ccb37d  48636d38             movsxd   rbp, dword ptr [rbp + 0x38]
0000000142ccb381  418bd9               mov      ebx, r9d
0000000142ccb384  488b8c24d0000000     mov      rcx, qword ptr [rsp + 0xd0]
0000000142ccb38c  4d8bce               mov      r9, r14
0000000142ccb38f  d1eb                 shr      ebx, 1
0000000142ccb391  4c89642420           mov      qword ptr [rsp + 0x20], r12
0000000142ccb396  8d4501               lea      eax, [rbp + 1]
0000000142ccb399  488b7930             mov      rdi, qword ptr [rcx + 0x30]
0000000142ccb39d  488d34ad00000000     lea      rsi, [rbp*4]
0000000142ccb3a5  894138               mov      dword ptr [rcx + 0x38], eax
0000000142ccb3a8  4803f5               add      rsi, rbp
0000000142ccb3ab  4803f6               add      rsi, rsi
0000000142ccb3ae  4c8944f720           mov      qword ptr [rdi + rsi*8 + 0x20], r8
0000000142ccb3b3  4c8944f728           mov      qword ptr [rdi + rsi*8 + 0x28], r8
0000000142ccb3b8  4c8944f73c           mov      qword ptr [rdi + rsi*8 + 0x3c], r8
0000000142ccb3bd  8954f730             mov      dword ptr [rdi + rsi*8 + 0x30], edx
0000000142ccb3c1  498bd5               mov      rdx, r13
0000000142ccb3c4  66448944f744         mov      word ptr [rdi + rsi*8 + 0x44], r8w
0000000142ccb3ca  448bc3               mov      r8d, ebx
0000000142ccb3cd  0f1114f7             movups   xmmword ptr [rdi + rsi*8], xmm2
0000000142ccb3d1  48c744f734ffffffff   mov      qword ptr [rdi + rsi*8 + 0x34], 0xffffffffffffffff
0000000142ccb3da  0f114cf710           movups   xmmword ptr [rdi + rsi*8 + 0x10], xmm1
0000000142ccb3df  e8ccfdffff           call     0x142ccb1b0
0000000142ccb3e4  448b8424e0000000     mov      r8d, dword ptr [rsp + 0xe0]
0000000142ccb3ec  488d145b             lea      rdx, [rbx + rbx*2]
0000000142ccb3f0  442bc3               sub      r8d, ebx
0000000142ccb3f3  48c1e205             shl      rdx, 5
0000000142ccb3f7  488b9c24d0000000     mov      rbx, qword ptr [rsp + 0xd0]
0000000142ccb3ff  4903d5               add      rdx, r13
0000000142ccb402  488bcb               mov      rcx, rbx
0000000142ccb405  8944f734             mov      dword ptr [rdi + rsi*8 + 0x34], eax
0000000142ccb409  4d8bce               mov      r9, r14
0000000142ccb40c  4c89642420           mov      qword ptr [rsp + 0x20], r12
0000000142ccb411  e89afdffff           call     0x142ccb1b0
0000000142ccb416  48634cf734           movsxd   rcx, dword ptr [rdi + rsi*8 + 0x34]
0000000142ccb41b  8944f738             mov      dword ptr [rdi + rsi*8 + 0x38], eax
0000000142ccb41f  4c8b5330             mov      r10, qword ptr [rbx + 0x30]
0000000142ccb423  4898                 cdqe     
0000000142ccb425  4c8d0c89             lea      r9, [rcx + rcx*4]
0000000142ccb429  49c1e104             shl      r9, 4
0000000142ccb42d  4c8d0480             lea      r8, [rax + rax*4]
0000000142ccb431  8bc5                 mov      eax, ebp
0000000142ccb433  4d03c0               add      r8, r8
0000000142ccb436  438b54c240           mov      edx, dword ptr [r10 + r8*8 + 0x40]
0000000142ccb43b  4339541140           cmp      dword ptr [r9 + r10 + 0x40], edx
0000000142ccb440  430f4f541140         cmovg    edx, dword ptr [r9 + r10 + 0x40]
0000000142ccb446  ffc2                 inc      edx
0000000142ccb448  8954f740             mov      dword ptr [rdi + rsi*8 + 0x40], edx
0000000142ccb44c  430fb74cc244         movzx    ecx, word ptr [r10 + r8*8 + 0x44]
0000000142ccb452  66430b4c1144         or       cx, word ptr [r9 + r10 + 0x44]
0000000142ccb458  66894cf744           mov      word ptr [rdi + rsi*8 + 0x44], cx
0000000142ccb45d  e9d5080000           jmp      0x142ccbd37
0000000142ccb462  0f29b42480000000     movaps   xmmword ptr [rsp + 0x80], xmm6
0000000142ccb46a  0f28d1               movaps   xmm2, xmm1
0000000142ccb46d  0f297c2470           movaps   xmmword ptr [rsp + 0x70], xmm7
0000000142ccb472  4533c0               xor      r8d, r8d
0000000142ccb475  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000142ccb479  b802000000           mov      eax, 2
0000000142ccb47e  0f2fca               comiss   xmm1, xmm2
0000000142ccb481  440f29442460         movaps   xmmword ptr [rsp + 0x60], xmm8
0000000142ccb487  440f294c2450         movaps   xmmword ptr [rsp + 0x50], xmm9
0000000142ccb48d  7611                 jbe      0x142ccb4a0
0000000142ccb48f  0f28c1               movaps   xmm0, xmm1
0000000142ccb492  0fc6c1aa             shufps   xmm0, xmm1, 0xaa
0000000142ccb496  0f2fc8               comiss   xmm1, xmm0
0000000142ccb499  7605                 jbe      0x142ccb4a0
0000000142ccb49b  418bc0               mov      eax, r8d
0000000142ccb49e  eb14                 jmp      0x142ccb4b4
0000000142ccb4a0  0f28c1               movaps   xmm0, xmm1
0000000142ccb4a3  41ba01000000         mov      r10d, 1
0000000142ccb4a9  0fc6c1aa             shufps   xmm0, xmm1, 0xaa
0000000142ccb4ad  0f2fd0               comiss   xmm2, xmm0
0000000142ccb4b0  410f47c2             cmova    eax, r10d
0000000142ccb4b4  f30f101528f62a00     movss    xmm2, dword ptr [rip + 0x2af628]
0000000142ccb4bc  b904000000           mov      ecx, 4
0000000142ccb4c1  660f6f05d7622b00     movdqa   xmm0, xmmword ptr [rip + 0x2b62d7]
0000000142ccb4c9  448bc8               mov      r9d, eax
0000000142ccb4cc  0f294c2440           movaps   xmmword ptr [rsp + 0x40], xmm1
0000000142ccb4d1  0f280d28189200       movaps   xmm1, xmmword ptr [rip + 0x921828]
0000000142ccb4d8  89442430             mov      dword ptr [rsp + 0x30], eax
0000000142ccb4dc  0f57c1               xorps    xmm0, xmm1
0000000142ccb4df  f3420f5e548c40       divss    xmm2, dword ptr [rsp + r9*4 + 0x40]
0000000142ccb4e6  498d4620             lea      rax, [r14 + 0x20]
0000000142ccb4ea  660f1f440000         nop      word ptr [rax + rax]
0000000142ccb4f0  0f1148e0             movups   xmmword ptr [rax - 0x20], xmm1
0000000142ccb4f4  0f1140f0             movups   xmmword ptr [rax - 0x10], xmm0
0000000142ccb4f8  448900               mov      dword ptr [rax], r8d
0000000142ccb4fb  0f114810             movups   xmmword ptr [rax + 0x10], xmm1
0000000142ccb4ff  0f114020             movups   xmmword ptr [rax + 0x20], xmm0
0000000142ccb503  44894030             mov      dword ptr [rax + 0x30], r8d
0000000142ccb507  0f114840             movups   xmmword ptr [rax + 0x40], xmm1
0000000142ccb50b  0f114050             movups   xmmword ptr [rax + 0x50], xmm0
0000000142ccb50f  44894060             mov      dword ptr [rax + 0x60], r8d
0000000142ccb513  0f114870             movups   xmmword ptr [rax + 0x70], xmm1
0000000142ccb517  0f118080000000       movups   xmmword ptr [rax + 0x80], xmm0
0000000142ccb51e  44898090000000       mov      dword ptr [rax + 0x90], r8d
0000000142ccb525  0f1188a0000000       movups   xmmword ptr [rax + 0xa0], xmm1
0000000142ccb52c  0f1180b0000000       movups   xmmword ptr [rax + 0xb0], xmm0
0000000142ccb533  448980c0000000       mov      dword ptr [rax + 0xc0], r8d
0000000142ccb53a  0f1188d0000000       movups   xmmword ptr [rax + 0xd0], xmm1
0000000142ccb541  0f1180e0000000       movups   xmmword ptr [rax + 0xe0], xmm0
0000000142ccb548  448980f0000000       mov      dword ptr [rax + 0xf0], r8d
0000000142ccb54f  0f118800010000       movups   xmmword ptr [rax + 0x100], xmm1
0000000142ccb556  0f118010010000       movups   xmmword ptr [rax + 0x110], xmm0
0000000142ccb55d  44898020010000       mov      dword ptr [rax + 0x120], r8d
0000000142ccb564  0f118830010000       movups   xmmword ptr [rax + 0x130], xmm1
0000000142ccb56b  0f118040010000       movups   xmmword ptr [rax + 0x140], xmm0
0000000142ccb572  44898050010000       mov      dword ptr [rax + 0x150], r8d
0000000142ccb579  0f118860010000       movups   xmmword ptr [rax + 0x160], xmm1
0000000142ccb580  0f118070010000       movups   xmmword ptr [rax + 0x170], xmm0
0000000142ccb587  44898080010000       mov      dword ptr [rax + 0x180], r8d
0000000142ccb58e  0f118890010000       movups   xmmword ptr [rax + 0x190], xmm1
0000000142ccb595  0f1180a0010000       movups   xmmword ptr [rax + 0x1a0], xmm0
0000000142ccb59c  448980b0010000       mov      dword ptr [rax + 0x1b0], r8d
0000000142ccb5a3  0f1188c0010000       movups   xmmword ptr [rax + 0x1c0], xmm1
0000000142ccb5aa  0f1180d0010000       movups   xmmword ptr [rax + 0x1d0], xmm0
0000000142ccb5b1  448980e0010000       mov      dword ptr [rax + 0x1e0], r8d
0000000142ccb5b8  0f1188f0010000       movups   xmmword ptr [rax + 0x1f0], xmm1
0000000142ccb5bf  0f118000020000       movups   xmmword ptr [rax + 0x200], xmm0
0000000142ccb5c6  44898010020000       mov      dword ptr [rax + 0x210], r8d
0000000142ccb5cd  0f118820020000       movups   xmmword ptr [rax + 0x220], xmm1
0000000142ccb5d4  0f118030020000       movups   xmmword ptr [rax + 0x230], xmm0
0000000142ccb5db  44898040020000       mov      dword ptr [rax + 0x240], r8d
0000000142ccb5e2  0f118850020000       movups   xmmword ptr [rax + 0x250], xmm1
0000000142ccb5e9  0f118060020000       movups   xmmword ptr [rax + 0x260], xmm0
0000000142ccb5f0  44898070020000       mov      dword ptr [rax + 0x270], r8d
0000000142ccb5f7  0f118880020000       movups   xmmword ptr [rax + 0x280], xmm1
0000000142ccb5fe  0f118090020000       movups   xmmword ptr [rax + 0x290], xmm0
0000000142ccb605  448980a0020000       mov      dword ptr [rax + 0x2a0], r8d
0000000142ccb60c  0f1188b0020000       movups   xmmword ptr [rax + 0x2b0], xmm1
0000000142ccb613  0f1180c0020000       movups   xmmword ptr [rax + 0x2c0], xmm0
0000000142ccb61a  448980d0020000       mov      dword ptr [rax + 0x2d0], r8d
0000000142ccb621  488d8000030000       lea      rax, [rax + 0x300]
0000000142ccb628  4883e901             sub      rcx, 1
0000000142ccb62c  0f85befeffff         jne      0x142ccb4f0
0000000142ccb632  0f295c2440           movaps   xmmword ptr [rsp + 0x40], xmm3
0000000142ccb637  498bd8               mov      rbx, r8
0000000142ccb63a  f3420f10648c40       movss    xmm4, dword ptr [rsp + r9*4 + 0x40]
0000000142ccb641  bf3f000000           mov      edi, 0x3f
0000000142ccb646  f30f101dbef83800     movss    xmm3, dword ptr [rip + 0x38f8be]
0000000142ccb64e  4983fb04             cmp      r11, 4
0000000142ccb652  0f8cb8010000         jl       0x142ccb810
0000000142ccb658  4d8d53fc             lea      r10, [r11 - 4]
0000000142ccb65c  49c1ea02             shr      r10, 2
0000000142ccb660  498d5530             lea      rdx, [r13 + 0x30]
0000000142ccb664  49ffc2               inc      r10
0000000142ccb667  4a8d1c9500000000     lea      rbx, [r10*4]
0000000142ccb66f  90                   nop      
0000000142ccb670  0f1042f0             movups   xmm0, xmmword ptr [rdx - 0x10]
0000000142ccb674  0f29442440           movaps   xmmword ptr [rsp + 0x40], xmm0
0000000142ccb679  f3420f104c8c40       movss    xmm1, dword ptr [rsp + r9*4 + 0x40]
0000000142ccb680  f30f5ccc             subss    xmm1, xmm4
0000000142ccb684  f30f59cb             mulss    xmm1, xmm3
0000000142ccb688  f30f59ca             mulss    xmm1, xmm2
0000000142ccb68c  f30f2cc1             cvttss2si eax, xmm1
0000000142ccb690  85c0                 test     eax, eax
0000000142ccb692  7905                 jns      0x142ccb699
0000000142ccb694  418bc0               mov      eax, r8d
0000000142ccb697  eb05                 jmp      0x142ccb69e
0000000142ccb699  3bc7                 cmp      eax, edi
0000000142ccb69b  0f4fc7               cmovg    eax, edi
0000000142ccb69e  8902                 mov      dword ptr [rdx], eax
0000000142ccb6a0  4898                 cdqe     
0000000142ccb6a2  488d0c40             lea      rcx, [rax + rax*2]
0000000142ccb6a6  48c1e104             shl      rcx, 4
0000000142ccb6aa  42ff443120           inc      dword ptr [rcx + r14 + 0x20]
0000000142ccb6af  420f100431           movups   xmm0, xmmword ptr [rcx + r14]
0000000142ccb6b4  420f104c3110         movups   xmm1, xmmword ptr [rcx + r14 + 0x10]
0000000142ccb6ba  0f5f4ae0             maxps    xmm1, xmmword ptr [rdx - 0x20]
0000000142ccb6be  0f5d42d0             minps    xmm0, xmmword ptr [rdx - 0x30]
0000000142ccb6c2  420f110431           movups   xmmword ptr [rcx + r14], xmm0
0000000142ccb6c7  420f114c3110         movups   xmmword ptr [rcx + r14 + 0x10], xmm1
0000000142ccb6cd  0f104250             movups   xmm0, xmmword ptr [rdx + 0x50]
0000000142ccb6d1  0f29442440           movaps   xmmword ptr [rsp + 0x40], xmm0
0000000142ccb6d6  f3420f104c8c40       movss    xmm1, dword ptr [rsp + r9*4 + 0x40]
0000000142ccb6dd  f30f5ccc             subss    xmm1, xmm4
0000000142ccb6e1  f30f59cb             mulss    xmm1, xmm3
0000000142ccb6e5  f30f59ca             mulss    xmm1, xmm2
0000000142ccb6e9  f30f2cc1             cvttss2si eax, xmm1
0000000142ccb6ed  85c0                 test     eax, eax
0000000142ccb6ef  7905                 jns      0x142ccb6f6
0000000142ccb6f1  418bc0               mov      eax, r8d
0000000142ccb6f4  eb05                 jmp      0x142ccb6fb
0000000142ccb6f6  3bc7                 cmp      eax, edi
0000000142ccb6f8  0f4fc7               cmovg    eax, edi
0000000142ccb6fb  894260               mov      dword ptr [rdx + 0x60], eax
0000000142ccb6fe  4898                 cdqe     
0000000142ccb700  488d0c40             lea      rcx, [rax + rax*2]
0000000142ccb704  48c1e104             shl      rcx, 4
0000000142ccb708  42ff443120           inc      dword ptr [rcx + r14 + 0x20]
0000000142ccb70d  420f100431           movups   xmm0, xmmword ptr [rcx + r14]
0000000142ccb712  420f104c3110         movups   xmm1, xmmword ptr [rcx + r14 + 0x10]
0000000142ccb718  0f5f4a40             maxps    xmm1, xmmword ptr [rdx + 0x40]
0000000142ccb71c  0f5d4230             minps    xmm0, xmmword ptr [rdx + 0x30]
0000000142ccb720  420f110431           movups   xmmword ptr [rcx + r14], xmm0
0000000142ccb725  420f114c3110         movups   xmmword ptr [rcx + r14 + 0x10], xmm1
0000000142ccb72b  0f1082b0000000       movups   xmm0, xmmword ptr [rdx + 0xb0]
0000000142ccb732  0f29442440           movaps   xmmword ptr [rsp + 0x40], xmm0
0000000142ccb737  f3420f104c8c40       movss    xmm1, dword ptr [rsp + r9*4 + 0x40]
0000000142ccb73e  f30f5ccc             subss    xmm1, xmm4
0000000142ccb742  f30f59cb             mulss    xmm1, xmm3
0000000142ccb746  f30f59ca             mulss    xmm1, xmm2
0000000142ccb74a  f30f2cc1             cvttss2si eax, xmm1
0000000142ccb74e  85c0                 test     eax, eax
0000000142ccb750  7905                 jns      0x142ccb757
0000000142ccb752  418bc0               mov      eax, r8d
0000000142ccb755  eb05                 jmp      0x142ccb75c
0000000142ccb757  3bc7                 cmp      eax, edi
0000000142ccb759  0f4fc7               cmovg    eax, edi
0000000142ccb75c  8982c0000000         mov      dword ptr [rdx + 0xc0], eax
0000000142ccb762  4898                 cdqe     
0000000142ccb764  488d0c40             lea      rcx, [rax + rax*2]
0000000142ccb768  48c1e104             shl      rcx, 4
0000000142ccb76c  42ff443120           inc      dword ptr [rcx + r14 + 0x20]
0000000142ccb771  420f100431           movups   xmm0, xmmword ptr [rcx + r14]
0000000142ccb776  420f104c3110         movups   xmm1, xmmword ptr [rcx + r14 + 0x10]
0000000142ccb77c  0f5f8aa0000000       maxps    xmm1, xmmword ptr [rdx + 0xa0]
0000000142ccb783  0f5d8290000000       minps    xmm0, xmmword ptr [rdx + 0x90]
0000000142ccb78a  420f110431           movups   xmmword ptr [rcx + r14], xmm0
0000000142ccb78f  420f114c3110         movups   xmmword ptr [rcx + r14 + 0x10], xmm1
0000000142ccb795  0f108210010000       movups   xmm0, xmmword ptr [rdx + 0x110]
0000000142ccb79c  0f29442440           movaps   xmmword ptr [rsp + 0x40], xmm0
0000000142ccb7a1  f3420f104c8c40       movss    xmm1, dword ptr [rsp + r9*4 + 0x40]
0000000142ccb7a8  f30f5ccc             subss    xmm1, xmm4
0000000142ccb7ac  f30f59cb             mulss    xmm1, xmm3
0000000142ccb7b0  f30f59ca             mulss    xmm1, xmm2
0000000142ccb7b4  f30f2cc1             cvttss2si eax, xmm1
0000000142ccb7b8  85c0                 test     eax, eax
0000000142ccb7ba  7905                 jns      0x142ccb7c1
0000000142ccb7bc  418bc0               mov      eax, r8d
0000000142ccb7bf  eb05                 jmp      0x142ccb7c6
0000000142ccb7c1  3bc7                 cmp      eax, edi
0000000142ccb7c3  0f4fc7               cmovg    eax, edi
0000000142ccb7c6  898220010000         mov      dword ptr [rdx + 0x120], eax
0000000142ccb7cc  4898                 cdqe     
0000000142ccb7ce  488d0c40             lea      rcx, [rax + rax*2]
0000000142ccb7d2  48c1e104             shl      rcx, 4
0000000142ccb7d6  42ff443120           inc      dword ptr [rcx + r14 + 0x20]
0000000142ccb7db  420f100431           movups   xmm0, xmmword ptr [rcx + r14]
0000000142ccb7e0  420f104c3110         movups   xmm1, xmmword ptr [rcx + r14 + 0x10]
0000000142ccb7e6  0f5d82f0000000       minps    xmm0, xmmword ptr [rdx + 0xf0]
0000000142ccb7ed  0f5f8a00010000       maxps    xmm1, xmmword ptr [rdx + 0x100]
0000000142ccb7f4  4881c280010000       add      rdx, 0x180
0000000142ccb7fb  420f110431           movups   xmmword ptr [rcx + r14], xmm0
0000000142ccb800  420f114c3110         movups   xmmword ptr [rcx + r14 + 0x10], xmm1
0000000142ccb806  4983ea01             sub      r10, 1
0000000142ccb80a  0f8560feffff         jne      0x142ccb670
0000000142ccb810  493bdb               cmp      rbx, r11
0000000142ccb813  7d7c                 jge      0x142ccb891
0000000142ccb815  488d145b             lea      rdx, [rbx + rbx*2]
0000000142ccb819  4d8bd3               mov      r10, r11
0000000142ccb81c  48c1e205             shl      rdx, 5
0000000142ccb820  4883c230             add      rdx, 0x30
0000000142ccb824  4903d5               add      rdx, r13
0000000142ccb827  4c2bd3               sub      r10, rbx
0000000142ccb82a  0f1042f0             movups   xmm0, xmmword ptr [rdx - 0x10]
0000000142ccb82e  0f29442440           movaps   xmmword ptr [rsp + 0x40], xmm0
0000000142ccb833  f3420f104c8c40       movss    xmm1, dword ptr [rsp + r9*4 + 0x40]
0000000142ccb83a  f30f5ccc             subss    xmm1, xmm4
0000000142ccb83e  f30f59cb             mulss    xmm1, xmm3
0000000142ccb842  f30f59ca             mulss    xmm1, xmm2
0000000142ccb846  f30f2cc1             cvttss2si eax, xmm1
0000000142ccb84a  85c0                 test     eax, eax
0000000142ccb84c  7905                 jns      0x142ccb853
0000000142ccb84e  418bc0               mov      eax, r8d
0000000142ccb851  eb05                 jmp      0x142ccb858
0000000142ccb853  3bc7                 cmp      eax, edi
0000000142ccb855  0f4fc7               cmovg    eax, edi
0000000142ccb858  8902                 mov      dword ptr [rdx], eax
0000000142ccb85a  4898                 cdqe     
0000000142ccb85c  488d0c40             lea      rcx, [rax + rax*2]
0000000142ccb860  48c1e104             shl      rcx, 4
0000000142ccb864  42ff443120           inc      dword ptr [rcx + r14 + 0x20]
0000000142ccb869  420f100431           movups   xmm0, xmmword ptr [rcx + r14]
0000000142ccb86e  420f104c3110         movups   xmm1, xmmword ptr [rcx + r14 + 0x10]
0000000142ccb874  0f5d42d0             minps    xmm0, xmmword ptr [rdx - 0x30]
0000000142ccb878  0f5f4ae0             maxps    xmm1, xmmword ptr [rdx - 0x20]
0000000142ccb87c  4883c260             add      rdx, 0x60
0000000142ccb880  420f110431           movups   xmmword ptr [rcx + r14], xmm0
0000000142ccb885  420f114c3110         movups   xmmword ptr [rcx + r14 + 0x10], xmm1
0000000142ccb88b  4983ea01             sub      r10, 1
0000000142ccb88f  7599                 jne      0x142ccb82a
0000000142ccb891  418b4620             mov      eax, dword ptr [r14 + 0x20]
0000000142ccb895  4d8d5640             lea      r10, [r14 + 0x40]
0000000142ccb899  4189442440           mov      dword ptr [r12 + 0x40], eax
0000000142ccb89e  bb1f000000           mov      ebx, 0x1f
0000000142ccb8a3  410f1006             movups   xmm0, xmmword ptr [r14]
0000000142ccb8a7  4d8bcc               mov      r9, r12
0000000142ccb8aa  8bfb                 mov      edi, ebx
0000000142ccb8ac  410f110424           movups   xmmword ptr [r12], xmm0
0000000142ccb8b1  410f104e10           movups   xmm1, xmmword ptr [r14 + 0x10]
0000000142ccb8b6  410f114c2410         movups   xmmword ptr [r12 + 0x10], xmm1
0000000142ccb8bc  410f100c24           movups   xmm1, xmmword ptr [r12]
0000000142ccb8c1  418b5140             mov      edx, dword ptr [r9 + 0x40]
0000000142ccb8c5  4d8d89a0000000       lea      r9, [r9 + 0xa0]
0000000142ccb8cc  41035210             add      edx, dword ptr [r10 + 0x10]
0000000142ccb8d0  4d8d5260             lea      r10, [r10 + 0x60]
0000000142ccb8d4  418951f0             mov      dword ptr [r9 - 0x10], edx
0000000142ccb8d8  410f108170ffffff     movups   xmm0, xmmword ptr [r9 - 0x90]
0000000142ccb8e0  410f5d4a90           minps    xmm1, xmmword ptr [r10 - 0x70]
0000000142ccb8e5  410f5f42a0           maxps    xmm0, xmmword ptr [r10 - 0x60]
0000000142ccb8ea  410f1149b0           movups   xmmword ptr [r9 - 0x50], xmm1
0000000142ccb8ef  410f1141c0           movups   xmmword ptr [r9 - 0x40], xmm0
0000000142ccb8f4  418b4ae0             mov      ecx, dword ptr [r10 - 0x20]
0000000142ccb8f8  03ca                 add      ecx, edx
0000000142ccb8fa  41894940             mov      dword ptr [r9 + 0x40], ecx
0000000142ccb8fe  410f5d4ac0           minps    xmm1, xmmword ptr [r10 - 0x40]
0000000142ccb903  410f5f42d0           maxps    xmm0, xmmword ptr [r10 - 0x30]
0000000142ccb908  410f1109             movups   xmmword ptr [r9], xmm1
0000000142ccb90c  410f114110           movups   xmmword ptr [r9 + 0x10], xmm0
0000000142ccb911  4883ef01             sub      rdi, 1
0000000142ccb915  75aa                 jne      0x142ccb8c1
0000000142ccb917  418b86f00b0000       mov      eax, dword ptr [r14 + 0xbf0]
0000000142ccb91e  4d8d96a00b0000       lea      r10, [r14 + 0xba0]
0000000142ccb925  41898424a4130000     mov      dword ptr [r12 + 0x13a4], eax
0000000142ccb92d  4d8d8c2440130000     lea      r9, [r12 + 0x1340]
0000000142ccb935  410f1086d00b0000     movups   xmm0, xmmword ptr [r14 + 0xbd0]
0000000142ccb93d  410f11842480130000   movups   xmmword ptr [r12 + 0x1380], xmm0
0000000142ccb946  410f108ee00b0000     movups   xmm1, xmmword ptr [r14 + 0xbe0]
0000000142ccb94e  410f118c2490130000   movups   xmmword ptr [r12 + 0x1390], xmm1
0000000142ccb957  660f1f840000000000   nop      word ptr [rax + rax]
0000000142ccb960  418b5164             mov      edx, dword ptr [r9 + 0x64]
0000000142ccb964  4d8d8960ffffff       lea      r9, [r9 - 0xa0]
0000000142ccb96b  41035220             add      edx, dword ptr [r10 + 0x20]
0000000142ccb96f  4d8d52a0             lea      r10, [r10 - 0x60]
0000000142ccb973  418991b4000000       mov      dword ptr [r9 + 0xb4], edx
0000000142ccb97a  410f1089e0000000     movups   xmm1, xmmword ptr [r9 + 0xe0]
0000000142ccb982  410f1081f0000000     movups   xmm0, xmmword ptr [r9 + 0xf0]
0000000142ccb98a  410f5d4a60           minps    xmm1, xmmword ptr [r10 + 0x60]
0000000142ccb98f  410f5f4270           maxps    xmm0, xmmword ptr [r10 + 0x70]
0000000142ccb994  410f118990000000     movups   xmmword ptr [r9 + 0x90], xmm1
0000000142ccb99c  410f1181a0000000     movups   xmmword ptr [r9 + 0xa0], xmm0
0000000142ccb9a4  418b4a50             mov      ecx, dword ptr [r10 + 0x50]
0000000142ccb9a8  03ca                 add      ecx, edx
0000000142ccb9aa  41894964             mov      dword ptr [r9 + 0x64], ecx
0000000142ccb9ae  410f5d4a30           minps    xmm1, xmmword ptr [r10 + 0x30]
0000000142ccb9b3  410f5f4240           maxps    xmm0, xmmword ptr [r10 + 0x40]
0000000142ccb9b8  410f114940           movups   xmmword ptr [r9 + 0x40], xmm1
0000000142ccb9bd  410f114150           movups   xmmword ptr [r9 + 0x50], xmm0
0000000142ccb9c2  4883eb01             sub      rbx, 1
0000000142ccb9c6  7598                 jne      0x142ccb960
0000000142ccb9c8  f3440f100d078b2b00   movss    xmm9, dword ptr [rip + 0x2b8b07]
0000000142ccb9d1  498d542430           lea      rdx, [r12 + 0x30]
0000000142ccb9d6  458bc8               mov      r9d, r8d
0000000142ccb9d9  458bd0               mov      r10d, r8d
0000000142ccb9dc  0f1f4000             nop      dword ptr [rax]
0000000142ccb9e0  0f1062e0             movups   xmm4, xmmword ptr [rdx - 0x20]
0000000142ccb9e4  450f57c0             xorps    xmm8, xmm8
0000000142ccb9e8  0f5c62d0             subps    xmm4, xmmword ptr [rdx - 0x30]
0000000142ccb9ec  f3440f2a4214         cvtsi2ss xmm8, dword ptr [rdx + 0x14]
0000000142ccb9f2  0f101a               movups   xmm3, xmmword ptr [rdx]
0000000142ccb9f5  0f57ed               xorps    xmm5, xmm5
0000000142ccb9f8  0f5c5af0             subps    xmm3, xmmword ptr [rdx - 0x10]
0000000142ccb9fc  f30f2a6a64           cvtsi2ss xmm5, dword ptr [rdx + 0x64]
0000000142ccba01  0f28cc               movaps   xmm1, xmm4
0000000142ccba04  0f28d4               movaps   xmm2, xmm4
0000000142ccba07  0fc6ccaa             shufps   xmm1, xmm4, 0xaa
0000000142ccba0b  0fc6d455             shufps   xmm2, xmm4, 0x55
0000000142ccba0f  0f28c1               movaps   xmm0, xmm1
0000000142ccba12  0f58c2               addps    xmm0, xmm2
0000000142ccba15  0f59ca               mulps    xmm1, xmm2
0000000142ccba18  0fc6e400             shufps   xmm4, xmm4, 0
0000000142ccba1c  0f28d3               movaps   xmm2, xmm3
0000000142ccba1f  0fc6d355             shufps   xmm2, xmm3, 0x55
0000000142ccba23  0f59e0               mulps    xmm4, xmm0
0000000142ccba26  0f58e1               addps    xmm4, xmm1
0000000142ccba29  0f28cb               movaps   xmm1, xmm3
0000000142ccba2c  0fc6cbaa             shufps   xmm1, xmm3, 0xaa
0000000142ccba30  0f28c1               movaps   xmm0, xmm1
0000000142ccba33  0fc6db00             shufps   xmm3, xmm3, 0
0000000142ccba37  0f58c2               addps    xmm0, xmm2
0000000142ccba3a  0f59ca               mulps    xmm1, xmm2
0000000142ccba3d  0f58e4               addps    xmm4, xmm4
0000000142ccba40  0f59d8               mulps    xmm3, xmm0
0000000142ccba43  0f57c0               xorps    xmm0, xmm0
0000000142ccba46  f30f2a4210           cvtsi2ss xmm0, dword ptr [rdx + 0x10]
0000000142ccba4b  0f58d9               addps    xmm3, xmm1
0000000142ccba4e  f30f59c4             mulss    xmm0, xmm4
0000000142ccba52  0f106230             movups   xmm4, xmmword ptr [rdx + 0x30]
0000000142ccba56  0f5c6220             subps    xmm4, xmmword ptr [rdx + 0x20]
0000000142ccba5a  0f58db               addps    xmm3, xmm3
0000000142ccba5d  0f28cc               movaps   xmm1, xmm4
0000000142ccba60  0f28d4               movaps   xmm2, xmm4
0000000142ccba63  0fc6ccaa             shufps   xmm1, xmm4, 0xaa
0000000142ccba67  0fc6d455             shufps   xmm2, xmm4, 0x55
0000000142ccba6b  f3440f59c3           mulss    xmm8, xmm3
0000000142ccba70  0f105a50             movups   xmm3, xmmword ptr [rdx + 0x50]
0000000142ccba74  0f5c5a40             subps    xmm3, xmmword ptr [rdx + 0x40]
0000000142ccba78  f3440f58c0           addss    xmm8, xmm0
0000000142ccba7d  0fc6e400             shufps   xmm4, xmm4, 0
0000000142ccba81  0f28c1               movaps   xmm0, xmm1
0000000142ccba84  0f59ca               mulps    xmm1, xmm2
0000000142ccba87  0f58c2               addps    xmm0, xmm2
0000000142ccba8a  0f28d3               movaps   xmm2, xmm3
0000000142ccba8d  0fc6d355             shufps   xmm2, xmm3, 0x55
0000000142ccba91  410f28f8             movaps   xmm7, xmm8
0000000142ccba95  f3410f5df9           minss    xmm7, xmm9
0000000142ccba9a  0f59e0               mulps    xmm4, xmm0
0000000142ccba9d  0f58e1               addps    xmm4, xmm1
0000000142ccbaa0  0f28cb               movaps   xmm1, xmm3
0000000142ccbaa3  0fc6cbaa             shufps   xmm1, xmm3, 0xaa
0000000142ccbaa7  0f28c1               movaps   xmm0, xmm1
0000000142ccbaaa  0fc6db00             shufps   xmm3, xmm3, 0
0000000142ccbaae  0f58c2               addps    xmm0, xmm2
0000000142ccbab1  0f59ca               mulps    xmm1, xmm2
0000000142ccbab4  0f58e4               addps    xmm4, xmm4
0000000142ccbab7  0f59d8               mulps    xmm3, xmm0
0000000142ccbaba  0f57c0               xorps    xmm0, xmm0
0000000142ccbabd  f30f2a4260           cvtsi2ss xmm0, dword ptr [rdx + 0x60]
0000000142ccbac2  0f58d9               addps    xmm3, xmm1
0000000142ccbac5  f30f59c4             mulss    xmm0, xmm4
0000000142ccbac9  0f10a280000000       movups   xmm4, xmmword ptr [rdx + 0x80]
0000000142ccbad0  0f5c6270             subps    xmm4, xmmword ptr [rdx + 0x70]
0000000142ccbad4  0f58db               addps    xmm3, xmm3
0000000142ccbad7  0f28cc               movaps   xmm1, xmm4
0000000142ccbada  0f28d4               movaps   xmm2, xmm4
0000000142ccbadd  0fc6ccaa             shufps   xmm1, xmm4, 0xaa
0000000142ccbae1  0fc6d455             shufps   xmm2, xmm4, 0x55
0000000142ccbae5  f30f59eb             mulss    xmm5, xmm3
0000000142ccbae9  0fc6e400             shufps   xmm4, xmm4, 0
0000000142ccbaed  f30f58e8             addss    xmm5, xmm0
0000000142ccbaf1  0f28c1               movaps   xmm0, xmm1
0000000142ccbaf4  0f58c2               addps    xmm0, xmm2
0000000142ccbaf7  0f59ca               mulps    xmm1, xmm2
0000000142ccbafa  0f28f5               movaps   xmm6, xmm5
0000000142ccbafd  0f59e0               mulps    xmm4, xmm0
0000000142ccbb00  f30f5df7             minss    xmm6, xmm7
0000000142ccbb04  0f109aa0000000       movups   xmm3, xmmword ptr [rdx + 0xa0]
0000000142ccbb0b  0f58e1               addps    xmm4, xmm1
0000000142ccbb0e  0f5c9a90000000       subps    xmm3, xmmword ptr [rdx + 0x90]
0000000142ccbb15  450f2fc8             comiss   xmm9, xmm8
0000000142ccbb19  418bca               mov      ecx, r10d
0000000142ccbb1c  418d4201             lea      eax, [r10 + 1]
0000000142ccbb20  0f28cb               movaps   xmm1, xmm3
0000000142ccbb23  0f58e4               addps    xmm4, xmm4
0000000142ccbb26  0fc6cbaa             shufps   xmm1, xmm3, 0xaa
0000000142ccbb2a  0f28d3               movaps   xmm2, xmm3
0000000142ccbb2d  410f46c9             cmovbe   ecx, r9d
0000000142ccbb31  0fc6d355             shufps   xmm2, xmm3, 0x55
0000000142ccbb35  0f28c1               movaps   xmm0, xmm1
0000000142ccbb38  0fc6db00             shufps   xmm3, xmm3, 0
0000000142ccbb3c  0f59ca               mulps    xmm1, xmm2
0000000142ccbb3f  0f58c2               addps    xmm0, xmm2
0000000142ccbb42  458d4a02             lea      r9d, [r10 + 2]
0000000142ccbb46  0f2ffd               comiss   xmm7, xmm5
0000000142ccbb49  0f59d8               mulps    xmm3, xmm0
0000000142ccbb4c  0f57c0               xorps    xmm0, xmm0
0000000142ccbb4f  f30f2a82b0000000     cvtsi2ss xmm0, dword ptr [rdx + 0xb0]
0000000142ccbb57  0f46c1               cmovbe   eax, ecx
0000000142ccbb5a  0f58d9               addps    xmm3, xmm1
0000000142ccbb5d  0f57c9               xorps    xmm1, xmm1
0000000142ccbb60  f30f2a8ab4000000     cvtsi2ss xmm1, dword ptr [rdx + 0xb4]
0000000142ccbb68  0f58db               addps    xmm3, xmm3
0000000142ccbb6b  f30f59c4             mulss    xmm0, xmm4
0000000142ccbb6f  f30f59cb             mulss    xmm1, xmm3
0000000142ccbb73  f30f58c8             addss    xmm1, xmm0
0000000142ccbb77  0f2ff1               comiss   xmm6, xmm1
0000000142ccbb7a  440f28c9             movaps   xmm9, xmm1
0000000142ccbb7e  f3440f5dce           minss    xmm9, xmm6
0000000142ccbb83  440f46c8             cmovbe   r9d, eax
0000000142ccbb87  4183c203             add      r10d, 3
0000000142ccbb8b  4881c2f0000000       add      rdx, 0xf0
0000000142ccbb92  4183fa3f             cmp      r10d, 0x3f
0000000142ccbb96  0f8c44feffff         jl       0x142ccb9e0
0000000142ccbb9c  48634d38             movsxd   rcx, dword ptr [rbp + 0x38]
0000000142ccbba0  41bfffffffff         mov      r15d, 0xffffffff
0000000142ccbba6  488b7530             mov      rsi, qword ptr [rbp + 0x30]
0000000142ccbbaa  440f284c2450         movaps   xmm9, xmmword ptr [rsp + 0x50]
0000000142ccbbb0  440f28442460         movaps   xmm8, xmmword ptr [rsp + 0x60]
0000000142ccbbb6  8b542430             mov      edx, dword ptr [rsp + 0x30]
0000000142ccbbba  8d4101               lea      eax, [rcx + 1]
0000000142ccbbbd  894538               mov      dword ptr [rbp + 0x38], eax
0000000142ccbbc0  488d3c89             lea      rdi, [rcx + rcx*4]
0000000142ccbbc4  4803ff               add      rdi, rdi
0000000142ccbbc7  894c2434             mov      dword ptr [rsp + 0x34], ecx
0000000142ccbbcb  4963c1               movsxd   rax, r9d
0000000142ccbbce  488d0c80             lea      rcx, [rax + rax*4]
0000000142ccbbd2  4803c9               add      rcx, rcx
0000000142ccbbd5  410f100ccc           movups   xmm1, xmmword ptr [r12 + rcx*8]
0000000142ccbbda  410f1044cc10         movups   xmm0, xmmword ptr [r12 + rcx*8 + 0x10]
0000000142ccbbe0  410f5d4ccc20         minps    xmm1, xmmword ptr [r12 + rcx*8 + 0x20]
0000000142ccbbe6  410f5f44cc30         maxps    xmm0, xmmword ptr [r12 + rcx*8 + 0x30]
0000000142ccbbec  4c8944fe20           mov      qword ptr [rsi + rdi*8 + 0x20], r8
0000000142ccbbf1  48c744fe34ffffffff   mov      qword ptr [rsi + rdi*8 + 0x34], 0xffffffffffffffff
0000000142ccbbfa  4c8944fe28           mov      qword ptr [rsi + rdi*8 + 0x28], r8
0000000142ccbbff  4c8944fe3c           mov      qword ptr [rsi + rdi*8 + 0x3c], r8
0000000142ccbc04  0f110cfe             movups   xmmword ptr [rsi + rdi*8], xmm1
0000000142ccbc08  0f1144fe10           movups   xmmword ptr [rsi + rdi*8 + 0x10], xmm0
0000000142ccbc0d  8954fe30             mov      dword ptr [rsi + rdi*8 + 0x30], edx
0000000142ccbc11  66448944fe44         mov      word ptr [rsi + rdi*8 + 0x44], r8w
0000000142ccbc17  4d85db               test     r11, r11
0000000142ccbc1a  7e7b                 jle      0x142ccbc97
0000000142ccbc1c  498d4da0             lea      rcx, [r13 - 0x60]
0000000142ccbc20  498bc5               mov      rax, r13
0000000142ccbc23  44394830             cmp      dword ptr [rax + 0x30], r9d
0000000142ccbc27  7f64                 jg       0x142ccbc8d
0000000142ccbc29  0f1000               movups   xmm0, xmmword ptr [rax]
0000000142ccbc2c  41ffc7               inc      r15d
0000000142ccbc2f  0f105160             movups   xmm2, xmmword ptr [rcx + 0x60]
0000000142ccbc33  4883c160             add      rcx, 0x60
0000000142ccbc37  0f105910             movups   xmm3, xmmword ptr [rcx + 0x10]
0000000142ccbc3b  0f106120             movups   xmm4, xmmword ptr [rcx + 0x20]
0000000142ccbc3f  0f106930             movups   xmm5, xmmword ptr [rcx + 0x30]
0000000142ccbc43  0f107140             movups   xmm6, xmmword ptr [rcx + 0x40]
0000000142ccbc47  0f107950             movups   xmm7, xmmword ptr [rcx + 0x50]
0000000142ccbc4b  0f1101               movups   xmmword ptr [rcx], xmm0
0000000142ccbc4e  0f104810             movups   xmm1, xmmword ptr [rax + 0x10]
0000000142ccbc52  0f114910             movups   xmmword ptr [rcx + 0x10], xmm1
0000000142ccbc56  0f104020             movups   xmm0, xmmword ptr [rax + 0x20]
0000000142ccbc5a  0f114120             movups   xmmword ptr [rcx + 0x20], xmm0
0000000142ccbc5e  0f104830             movups   xmm1, xmmword ptr [rax + 0x30]
0000000142ccbc62  0f114930             movups   xmmword ptr [rcx + 0x30], xmm1
0000000142ccbc66  0f104040             movups   xmm0, xmmword ptr [rax + 0x40]
0000000142ccbc6a  0f114140             movups   xmmword ptr [rcx + 0x40], xmm0
0000000142ccbc6e  0f104850             movups   xmm1, xmmword ptr [rax + 0x50]
0000000142ccbc72  0f114950             movups   xmmword ptr [rcx + 0x50], xmm1
0000000142ccbc76  0f1110               movups   xmmword ptr [rax], xmm2
0000000142ccbc79  0f115810             movups   xmmword ptr [rax + 0x10], xmm3
0000000142ccbc7d  0f116020             movups   xmmword ptr [rax + 0x20], xmm4
0000000142ccbc81  0f116830             movups   xmmword ptr [rax + 0x30], xmm5
0000000142ccbc85  0f117040             movups   xmmword ptr [rax + 0x40], xmm6
0000000142ccbc89  0f117850             movups   xmmword ptr [rax + 0x50], xmm7
0000000142ccbc8d  4883c060             add      rax, 0x60
0000000142ccbc91  4983eb01             sub      r11, 1
0000000142ccbc95  758c                 jne      0x142ccbc23
0000000142ccbc97  418d5f01             lea      ebx, [r15 + 1]
0000000142ccbc9b  4c89642420           mov      qword ptr [rsp + 0x20], r12
0000000142ccbca0  448bc3               mov      r8d, ebx
0000000142ccbca3  4d8bce               mov      r9, r14
0000000142ccbca6  498bd5               mov      rdx, r13
0000000142ccbca9  488bcd               mov      rcx, rbp
0000000142ccbcac  e8fff4ffff           call     0x142ccb1b0
0000000142ccbcb1  448b8424e0000000     mov      r8d, dword ptr [rsp + 0xe0]
0000000142ccbcb9  4d8bce               mov      r9, r14
0000000142ccbcbc  8944fe34             mov      dword ptr [rsi + rdi*8 + 0x34], eax
0000000142ccbcc0  442bc3               sub      r8d, ebx
0000000142ccbcc3  4963c7               movsxd   rax, r15d
0000000142ccbcc6  488bcd               mov      rcx, rbp
0000000142ccbcc9  48ffc0               inc      rax
0000000142ccbccc  4c89642420           mov      qword ptr [rsp + 0x20], r12
0000000142ccbcd1  488d1440             lea      rdx, [rax + rax*2]
0000000142ccbcd5  48c1e205             shl      rdx, 5
0000000142ccbcd9  4903d5               add      rdx, r13
0000000142ccbcdc  e8cff4ffff           call     0x142ccb1b0
0000000142ccbce1  48634cfe34           movsxd   rcx, dword ptr [rsi + rdi*8 + 0x34]
0000000142ccbce6  0f287c2470           movaps   xmm7, xmmword ptr [rsp + 0x70]
0000000142ccbceb  0f28b42480000000     movaps   xmm6, xmmword ptr [rsp + 0x80]
0000000142ccbcf3  8944fe38             mov      dword ptr [rsi + rdi*8 + 0x38], eax
0000000142ccbcf7  4c8b5530             mov      r10, qword ptr [rbp + 0x30]
0000000142ccbcfb  4c8d0c89             lea      r9, [rcx + rcx*4]
0000000142ccbcff  49c1e104             shl      r9, 4
0000000142ccbd03  4898                 cdqe     
0000000142ccbd05  4c8d0480             lea      r8, [rax + rax*4]
0000000142ccbd09  8b442434             mov      eax, dword ptr [rsp + 0x34]
0000000142ccbd0d  4d03c0               add      r8, r8
0000000142ccbd10  438b54c240           mov      edx, dword ptr [r10 + r8*8 + 0x40]
0000000142ccbd15  4339541140           cmp      dword ptr [r9 + r10 + 0x40], edx
0000000142ccbd1a  430f4f541140         cmovg    edx, dword ptr [r9 + r10 + 0x40]
0000000142ccbd20  ffc2                 inc      edx
0000000142ccbd22  8954fe40             mov      dword ptr [rsi + rdi*8 + 0x40], edx
0000000142ccbd26  430fb74cc244         movzx    ecx, word ptr [r10 + r8*8 + 0x44]
0000000142ccbd2c  66430b4c1144         or       cx, word ptr [r9 + r10 + 0x44]
0000000142ccbd32  66894cfe44           mov      word ptr [rsi + rdi*8 + 0x44], cx
0000000142ccbd37  488bb424d8000000     mov      rsi, qword ptr [rsp + 0xd8]
0000000142ccbd3f  488bbc2490000000     mov      rdi, qword ptr [rsp + 0x90]
0000000142ccbd47  4881c498000000       add      rsp, 0x98
0000000142ccbd4e  415f                 pop      r15
0000000142ccbd50  415e                 pop      r14
0000000142ccbd52  415d                 pop      r13
0000000142ccbd54  415c                 pop      r12
0000000142ccbd56  5d                   pop      rbp
0000000142ccbd57  5b                   pop      rbx
0000000142ccbd58  c3                   ret      
