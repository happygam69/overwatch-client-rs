; 0x142ce6300..0x142ce6791 linear .pdata disassembly
0000000142ce6300  4c8bdc               mov      r11, rsp
0000000142ce6303  49895310             mov      qword ptr [r11 + 0x10], rdx
0000000142ce6307  49894b08             mov      qword ptr [r11 + 8], rcx
0000000142ce630b  4881eca8010000       sub      rsp, 0x1a8
0000000142ce6312  490fbfc0             movsx    rax, r8w
0000000142ce6316  0f28c3               movaps   xmm0, xmm3
0000000142ce6319  0fc6c000             shufps   xmm0, xmm0, 0
0000000142ce631d  4c8bca               mov      r9, rdx
0000000142ce6320  0f29442460           movaps   xmmword ptr [rsp + 0x60], xmm0
0000000142ce6325  4c8bd1               mov      r10, rcx
0000000142ce6328  4889442438           mov      qword ptr [rsp + 0x38], rax
0000000142ce632d  4885c0               test     rax, rax
0000000142ce6330  0f8e53040000         jle      0x142ce6789
0000000142ce6336  49895b18             mov      qword ptr [r11 + 0x18], rbx
0000000142ce633a  33c0                 xor      eax, eax
0000000142ce633c  49896bf8             mov      qword ptr [r11 - 8], rbp
0000000142ce6340  498973f0             mov      qword ptr [r11 - 0x10], rsi
0000000142ce6344  49897be8             mov      qword ptr [r11 - 0x18], rdi
0000000142ce6348  4d8963e0             mov      qword ptr [r11 - 0x20], r12
0000000142ce634c  4d896bd8             mov      qword ptr [r11 - 0x28], r13
0000000142ce6350  4d8973d0             mov      qword ptr [r11 - 0x30], r14
0000000142ce6354  4d897bc8             mov      qword ptr [r11 - 0x38], r15
0000000142ce6358  410f2973b8           movaps   xmmword ptr [r11 - 0x48], xmm6
0000000142ce635d  410f297ba8           movaps   xmmword ptr [r11 - 0x58], xmm7
0000000142ce6362  450f294398           movaps   xmmword ptr [r11 - 0x68], xmm8
0000000142ce6367  450f294b88           movaps   xmmword ptr [r11 - 0x78], xmm9
0000000142ce636c  450f299378ffffff     movaps   xmmword ptr [r11 - 0x88], xmm10
0000000142ce6374  450f299b68ffffff     movaps   xmmword ptr [r11 - 0x98], xmm11
0000000142ce637c  450f29a358ffffff     movaps   xmmword ptr [r11 - 0xa8], xmm12
0000000142ce6384  450f29ab48ffffff     movaps   xmmword ptr [r11 - 0xb8], xmm13
0000000142ce638c  450f29b338ffffff     movaps   xmmword ptr [r11 - 0xc8], xmm14
0000000142ce6394  450f29bb28ffffff     movaps   xmmword ptr [r11 - 0xd8], xmm15
0000000142ce639c  4889442410           mov      qword ptr [rsp + 0x10], rax
0000000142ce63a1  410fb71481           movzx    edx, word ptr [r9 + rax*4]
0000000142ce63a6  410fb74c8102         movzx    ecx, word ptr [r9 + rax*4 + 2]
0000000142ce63ac  48891424             mov      qword ptr [rsp], rdx
0000000142ce63b0  48894c2430           mov      qword ptr [rsp + 0x30], rcx
0000000142ce63b5  483bd1               cmp      rdx, rcx
0000000142ce63b8  0f8320030000         jae      0x142ce66de
0000000142ce63be  6690                 nop      
0000000142ce63c0  498b4278             mov      rax, qword ptr [r10 + 0x78]
0000000142ce63c4  498baa10010000       mov      rbp, qword ptr [r10 + 0x110]
0000000142ce63cb  4c0fbf44900a         movsx    r8, word ptr [rax + rdx*4 + 0xa]
0000000142ce63d1  480fbf3c90           movsx    rdi, word ptr [rax + rdx*4]
0000000142ce63d6  498bc8               mov      rcx, r8
0000000142ce63d9  480fbf5c9002         movsx    rbx, word ptr [rax + rdx*4 + 2]
0000000142ce63df  488bf7               mov      rsi, rdi
0000000142ce63e2  4c0fbf5c9004         movsx    r11, word ptr [rax + rdx*4 + 4]
0000000142ce63e8  4803f6               add      rsi, rsi
0000000142ce63eb  4c0fbf549006         movsx    r10, word ptr [rax + rdx*4 + 6]
0000000142ce63f1  4c8bf3               mov      r14, rbx
0000000142ce63f4  4c0fbf4c9008         movsx    r9, word ptr [rax + rdx*4 + 8]
0000000142ce63fa  4d03f6               add      r14, r14
0000000142ce63fd  480fbf54900c         movsx    rdx, word ptr [rax + rdx*4 + 0xc]
0000000142ce6403  4d8bfb               mov      r15, r11
0000000142ce6406  48c1e104             shl      rcx, 4
0000000142ce640a  4d03ff               add      r15, r15
0000000142ce640d  48894c2418           mov      qword ptr [rsp + 0x18], rcx
0000000142ce6412  4d8be2               mov      r12, r10
0000000142ce6415  460f107cf500         movups   xmm15, xmmword ptr [rbp + r14*8]
0000000142ce641b  4d03e4               add      r12, r12
0000000142ce641e  4d8be9               mov      r13, r9
0000000142ce6421  450f28df             movaps   xmm11, xmm15
0000000142ce6425  440f102c29           movups   xmm13, xmmword ptr [rcx + rbp]
0000000142ce642a  4d03ed               add      r13, r13
0000000142ce642d  420f1044fd00         movups   xmm0, xmmword ptr [rbp + r15*8]
0000000142ce6433  488bca               mov      rcx, rdx
0000000142ce6436  420f104ce500         movups   xmm1, xmmword ptr [rbp + r12*8]
0000000142ce643c  440f5c5cf500         subps    xmm11, xmmword ptr [rbp + rsi*8]
0000000142ce6442  420f1054ed00         movups   xmm2, xmmword ptr [rbp + r13*8]
0000000142ce6448  440f28e1             movaps   xmm12, xmm1
0000000142ce644c  0f298c2490000000     movaps   xmmword ptr [rsp + 0x90], xmm1
0000000142ce6454  440f5ce0             subps    xmm12, xmm0
0000000142ce6458  48c1e104             shl      rcx, 4
0000000142ce645c  0f29842480000000     movaps   xmmword ptr [rsp + 0x80], xmm0
0000000142ce6464  0f299424a0000000     movaps   xmmword ptr [rsp + 0xa0], xmm2
0000000142ce646c  48894c2420           mov      qword ptr [rsp + 0x20], rcx
0000000142ce6471  0f101c29             movups   xmm3, xmmword ptr [rcx + rbp]
0000000142ce6475  410f28c4             movaps   xmm0, xmm12
0000000142ce6479  488b0c24             mov      rcx, qword ptr [rsp]
0000000142ce647d  0f299c24c0000000     movaps   xmmword ptr [rsp + 0xc0], xmm3
0000000142ce6485  440f29ac24b0000000   movaps   xmmword ptr [rsp + 0xb0], xmm13
0000000142ce648e  440f5cea             subps    xmm13, xmm2
0000000142ce6492  480fbf4c880e         movsx    rcx, word ptr [rax + rcx*4 + 0xe]
0000000142ce6498  488bc1               mov      rax, rcx
0000000142ce649b  48c1e004             shl      rax, 4
0000000142ce649f  4889442428           mov      qword ptr [rsp + 0x28], rax
0000000142ce64a4  0f102428             movups   xmm4, xmmword ptr [rax + rbp]
0000000142ce64a8  488b8424b0010000     mov      rax, qword ptr [rsp + 0x1b0]
0000000142ce64b0  0f29642450           movaps   xmmword ptr [rsp + 0x50], xmm4
0000000142ce64b5  0f284c2450           movaps   xmm1, xmmword ptr [rsp + 0x50]
0000000142ce64ba  0f5ccb               subps    xmm1, xmm3
0000000142ce64bd  410f28db             movaps   xmm3, xmm11
0000000142ce64c1  488b4010             mov      rax, qword ptr [rax + 0x10]
0000000142ce64c5  410f14dd             unpcklps xmm3, xmm13
0000000142ce64c9  0f28d3               movaps   xmm2, xmm3
0000000142ce64cc  f30f102498           movss    xmm4, dword ptr [rax + rbx*4]
0000000142ce64d1  f3440f1014b8         movss    xmm10, dword ptr [rax + rdi*4]
0000000142ce64d7  f3420f103c98         movss    xmm7, dword ptr [rax + r11*4]
0000000142ce64dd  f3460f100488         movss    xmm8, dword ptr [rax + r9*4]
0000000142ce64e3  f3440f100c90         movss    xmm9, dword ptr [rax + rdx*4]
0000000142ce64e9  f3420f102c80         movss    xmm5, dword ptr [rax + r8*4]
0000000142ce64ef  f30f103488           movss    xmm6, dword ptr [rax + rcx*4]
0000000142ce64f4  0f14c1               unpcklps xmm0, xmm1
0000000142ce64f7  0f15d8               unpckhps xmm3, xmm0
0000000142ce64fa  0f294c2440           movaps   xmmword ptr [rsp + 0x40], xmm1
0000000142ce64ff  410f28cb             movaps   xmm1, xmm11
0000000142ce6503  0f14d0               unpcklps xmm2, xmm0
0000000142ce6506  410f28c4             movaps   xmm0, xmm12
0000000142ce650a  0f15442440           unpckhps xmm0, xmmword ptr [rsp + 0x40]
0000000142ce650f  0f59db               mulps    xmm3, xmm3
0000000142ce6512  410f15cd             unpckhps xmm1, xmm13
0000000142ce6516  0f14c8               unpcklps xmm1, xmm0
0000000142ce6519  0f59c9               mulps    xmm1, xmm1
0000000142ce651c  0f59d2               mulps    xmm2, xmm2
0000000142ce651f  0f29642470           movaps   xmmword ptr [rsp + 0x70], xmm4
0000000142ce6524  f3420f102490         movss    xmm4, dword ptr [rax + r10*4]
0000000142ce652a  0f58da               addps    xmm3, xmm2
0000000142ce652d  0f58d9               addps    xmm3, xmm1
0000000142ce6530  0f581dc9a95900       addps    xmm3, xmmword ptr [rip + 0x59a9c9]
0000000142ce6537  0f52cb               rsqrtps  xmm1, xmm3
0000000142ce653a  4c8b9424b0010000     mov      r10, qword ptr [rsp + 0x1b0]
0000000142ce6542  488b1424             mov      rdx, qword ptr [rsp]
0000000142ce6546  0f28542460           movaps   xmm2, xmmword ptr [rsp + 0x60]
0000000142ce654b  0f285c2470           movaps   xmm3, xmmword ptr [rsp + 0x70]
0000000142ce6550  0f28c2               movaps   xmm0, xmm2
0000000142ce6553  498b8280000000       mov      rax, qword ptr [r10 + 0x80]
0000000142ce655a  488b4c2418           mov      rcx, qword ptr [rsp + 0x18]
0000000142ce655f  0fc6dbe1             shufps   xmm3, xmm3, 0xe1
0000000142ce6563  f30f10dc             movss    xmm3, xmm4
0000000142ce6567  450fc6d2e1           shufps   xmm10, xmm10, 0xe1
0000000142ce656c  0f590490             mulps    xmm0, xmmword ptr [rax + rdx*4]
0000000142ce6570  f3440f10d7           movss    xmm10, xmm7
0000000142ce6575  0fc6dbc6             shufps   xmm3, xmm3, 0xc6
0000000142ce6579  f30f10dd             movss    xmm3, xmm5
0000000142ce657d  450fc6d2c6           shufps   xmm10, xmm10, 0xc6
0000000142ce6582  0fc6db27             shufps   xmm3, xmm3, 0x27
0000000142ce6586  f3450f10d0           movss    xmm10, xmm8
0000000142ce658b  0f59c8               mulps    xmm1, xmm0
0000000142ce658e  f30f10de             movss    xmm3, xmm6
0000000142ce6592  0fc6db39             shufps   xmm3, xmm3, 0x39
0000000142ce6596  0f28c3               movaps   xmm0, xmm3
0000000142ce6599  0f291c24             movaps   xmmword ptr [rsp], xmm3
0000000142ce659d  450fc6d227           shufps   xmm10, xmm10, 0x27
0000000142ce65a2  0f5cd1               subps    xmm2, xmm1
0000000142ce65a5  f3450f10d1           movss    xmm10, xmm9
0000000142ce65aa  450fc6d239           shufps   xmm10, xmm10, 0x39
0000000142ce65af  410f58c2             addps    xmm0, xmm10
0000000142ce65b3  440f291424           movaps   xmmword ptr [rsp], xmm10
0000000142ce65b8  0f59da               mulps    xmm3, xmm2
0000000142ce65bb  0f28ca               movaps   xmm1, xmm2
0000000142ce65be  0f28942490000000     movaps   xmm2, xmmword ptr [rsp + 0x90]
0000000142ce65c6  0f53c0               rcpps    xmm0, xmm0
0000000142ce65c9  410f59ca             mulps    xmm1, xmm10
0000000142ce65cd  0f59d8               mulps    xmm3, xmm0
0000000142ce65d0  0f59c8               mulps    xmm1, xmm0
0000000142ce65d3  0f28c1               movaps   xmm0, xmm1
0000000142ce65d6  0fc6c100             shufps   xmm0, xmm1, 0
0000000142ce65da  410f59c3             mulps    xmm0, xmm11
0000000142ce65de  0f5844f500           addps    xmm0, xmmword ptr [rbp + rsi*8]
0000000142ce65e3  0f1144f500           movups   xmmword ptr [rbp + rsi*8], xmm0
0000000142ce65e8  0f28c3               movaps   xmm0, xmm3
0000000142ce65eb  498b8210010000       mov      rax, qword ptr [r10 + 0x110]
0000000142ce65f2  0fc6c300             shufps   xmm0, xmm3, 0
0000000142ce65f6  410f59c3             mulps    xmm0, xmm11
0000000142ce65fa  440f5cf8             subps    xmm15, xmm0
0000000142ce65fe  0f28c1               movaps   xmm0, xmm1
0000000142ce6601  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142ce6605  410f59c4             mulps    xmm0, xmm12
0000000142ce6609  460f113cf0           movups   xmmword ptr [rax + r14*8], xmm15
0000000142ce660e  498b8210010000       mov      rax, qword ptr [r10 + 0x110]
0000000142ce6615  0f58842480000000     addps    xmm0, xmmword ptr [rsp + 0x80]
0000000142ce661d  420f1104f8           movups   xmmword ptr [rax + r15*8], xmm0
0000000142ce6622  0f28c3               movaps   xmm0, xmm3
0000000142ce6625  498b8210010000       mov      rax, qword ptr [r10 + 0x110]
0000000142ce662c  0fc6c355             shufps   xmm0, xmm3, 0x55
0000000142ce6630  410f59c4             mulps    xmm0, xmm12
0000000142ce6634  0f5cd0               subps    xmm2, xmm0
0000000142ce6637  0f28c1               movaps   xmm0, xmm1
0000000142ce663a  0fc6c1aa             shufps   xmm0, xmm1, 0xaa
0000000142ce663e  410f59c5             mulps    xmm0, xmm13
0000000142ce6642  0fc6c9ff             shufps   xmm1, xmm1, 0xff
0000000142ce6646  0f594c2440           mulps    xmm1, xmmword ptr [rsp + 0x40]
0000000142ce664b  0f588424a0000000     addps    xmm0, xmmword ptr [rsp + 0xa0]
0000000142ce6653  420f1114e0           movups   xmmword ptr [rax + r12*8], xmm2
0000000142ce6658  498b8210010000       mov      rax, qword ptr [r10 + 0x110]
0000000142ce665f  0f289424b0000000     movaps   xmm2, xmmword ptr [rsp + 0xb0]
0000000142ce6667  0f588c24c0000000     addps    xmm1, xmmword ptr [rsp + 0xc0]
0000000142ce666f  420f1104e8           movups   xmmword ptr [rax + r13*8], xmm0
0000000142ce6674  0f28c3               movaps   xmm0, xmm3
0000000142ce6677  498b8210010000       mov      rax, qword ptr [r10 + 0x110]
0000000142ce667e  0fc6c3aa             shufps   xmm0, xmm3, 0xaa
0000000142ce6682  410f59c5             mulps    xmm0, xmm13
0000000142ce6686  0fc6dbff             shufps   xmm3, xmm3, 0xff
0000000142ce668a  0f595c2440           mulps    xmm3, xmmword ptr [rsp + 0x40]
0000000142ce668f  0f5cd0               subps    xmm2, xmm0
0000000142ce6692  0f28442450           movaps   xmm0, xmmword ptr [rsp + 0x50]
0000000142ce6697  0f5cc3               subps    xmm0, xmm3
0000000142ce669a  0f111401             movups   xmmword ptr [rcx + rax], xmm2
0000000142ce669e  498b8210010000       mov      rax, qword ptr [r10 + 0x110]
0000000142ce66a5  488b4c2420           mov      rcx, qword ptr [rsp + 0x20]
0000000142ce66aa  0f110c01             movups   xmmword ptr [rcx + rax], xmm1
0000000142ce66ae  498b8210010000       mov      rax, qword ptr [r10 + 0x110]
0000000142ce66b5  4883c204             add      rdx, 4
0000000142ce66b9  488b4c2428           mov      rcx, qword ptr [rsp + 0x28]
0000000142ce66be  48891424             mov      qword ptr [rsp], rdx
0000000142ce66c2  0f110401             movups   xmmword ptr [rcx + rax], xmm0
0000000142ce66c6  483b542430           cmp      rdx, qword ptr [rsp + 0x30]
0000000142ce66cb  0f8ceffcffff         jl       0x142ce63c0
0000000142ce66d1  488b442410           mov      rax, qword ptr [rsp + 0x10]
0000000142ce66d6  4c8b8c24b8010000     mov      r9, qword ptr [rsp + 0x1b8]
0000000142ce66de  48ffc0               inc      rax
0000000142ce66e1  4889442410           mov      qword ptr [rsp + 0x10], rax
0000000142ce66e6  483b442438           cmp      rax, qword ptr [rsp + 0x38]
0000000142ce66eb  0f8cb0fcffff         jl       0x142ce63a1
0000000142ce66f1  440f28bc24d0000000   movaps   xmm15, xmmword ptr [rsp + 0xd0]
0000000142ce66fa  440f28b424e0000000   movaps   xmm14, xmmword ptr [rsp + 0xe0]
0000000142ce6703  440f28ac24f0000000   movaps   xmm13, xmmword ptr [rsp + 0xf0]
0000000142ce670c  440f28a42400010000   movaps   xmm12, xmmword ptr [rsp + 0x100]
0000000142ce6715  440f289c2410010000   movaps   xmm11, xmmword ptr [rsp + 0x110]
0000000142ce671e  440f28942420010000   movaps   xmm10, xmmword ptr [rsp + 0x120]
0000000142ce6727  440f288c2430010000   movaps   xmm9, xmmword ptr [rsp + 0x130]
0000000142ce6730  440f28842440010000   movaps   xmm8, xmmword ptr [rsp + 0x140]
0000000142ce6739  0f28bc2450010000     movaps   xmm7, xmmword ptr [rsp + 0x150]
0000000142ce6741  0f28b42460010000     movaps   xmm6, xmmword ptr [rsp + 0x160]
0000000142ce6749  4c8bbc2470010000     mov      r15, qword ptr [rsp + 0x170]
0000000142ce6751  4c8bb42478010000     mov      r14, qword ptr [rsp + 0x178]
0000000142ce6759  4c8bac2480010000     mov      r13, qword ptr [rsp + 0x180]
0000000142ce6761  4c8ba42488010000     mov      r12, qword ptr [rsp + 0x188]
0000000142ce6769  488bbc2490010000     mov      rdi, qword ptr [rsp + 0x190]
0000000142ce6771  488bb42498010000     mov      rsi, qword ptr [rsp + 0x198]
0000000142ce6779  488bac24a0010000     mov      rbp, qword ptr [rsp + 0x1a0]
0000000142ce6781  488b9c24c0010000     mov      rbx, qword ptr [rsp + 0x1c0]
0000000142ce6789  4881c4a8010000       add      rsp, 0x1a8
0000000142ce6790  c3                   ret      
