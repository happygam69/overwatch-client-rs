; 0x140cb2220..0x140cb2afd linear .pdata disassembly
0000000140cb2220  48895c2418           mov      qword ptr [rsp + 0x18], rbx
0000000140cb2225  55                   push     rbp
0000000140cb2226  56                   push     rsi
0000000140cb2227  57                   push     rdi
0000000140cb2228  488d6c24b9           lea      rbp, [rsp - 0x47]
0000000140cb222d  4881ecd0000000       sub      rsp, 0xd0
0000000140cb2234  8b9978080000         mov      ebx, dword ptr [rcx + 0x878]
0000000140cb223a  488bf1               mov      rsi, rcx
0000000140cb223d  8bb968090000         mov      edi, dword ptr [rcx + 0x968]
0000000140cb2243  85db                 test     ebx, ebx
0000000140cb2245  7508                 jne      0x140cb224f
0000000140cb2247  85ff                 test     edi, edi
0000000140cb2249  0f8440040000         je       0x140cb268f
0000000140cb224f  4c89b424f8000000     mov      qword ptr [rsp + 0xf8], r14
0000000140cb2257  488d55b7             lea      rdx, [rbp - 0x49]
0000000140cb225b  0f29b424c0000000     movaps   xmmword ptr [rsp + 0xc0], xmm6
0000000140cb2263  4c8db1d0100000       lea      r14, [rcx + 0x10d0]
0000000140cb226a  410f10b680000000     movups   xmm6, xmmword ptr [r14 + 0x80]
0000000140cb2272  498bce               mov      rcx, r14
0000000140cb2275  0f29bc24b0000000     movaps   xmmword ptr [rsp + 0xb0], xmm7
0000000140cb227d  440f298424a0000000   movaps   xmmword ptr [rsp + 0xa0], xmm8
0000000140cb2286  440f298c2490000000   movaps   xmmword ptr [rsp + 0x90], xmm9
0000000140cb228f  440f29942480000000   movaps   xmmword ptr [rsp + 0x80], xmm10
0000000140cb2298  440f29642470         movaps   xmmword ptr [rsp + 0x70], xmm12
0000000140cb229e  440f296c2460         movaps   xmmword ptr [rsp + 0x60], xmm13
0000000140cb22a4  440f29742450         movaps   xmmword ptr [rsp + 0x50], xmm14
0000000140cb22aa  e851d0feff           call     0x140c9f300
0000000140cb22af  0f108ec0000000       movups   xmm1, xmmword ptr [rsi + 0xc0]
0000000140cb22b6  450f57e4             xorps    xmm12, xmm12
0000000140cb22ba  f3440f102d0d882c02   movss    xmm13, dword ptr [rip + 0x22c880d]
0000000140cb22c3  0f2975a7             movaps   xmmword ptr [rbp - 0x59], xmm6
0000000140cb22c7  0f5908               mulps    xmm1, xmmword ptr [rax]
0000000140cb22ca  440f28f1             movaps   xmm14, xmm1
0000000140cb22ce  0f28c1               movaps   xmm0, xmm1
0000000140cb22d1  440fc6f155           shufps   xmm14, xmm1, 0x55
0000000140cb22d6  0fc6c100             shufps   xmm0, xmm1, 0
0000000140cb22da  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000140cb22de  440f58f0             addps    xmm14, xmm0
0000000140cb22e2  440f58f1             addps    xmm14, xmm1
0000000140cb22e6  85db                 test     ebx, ebx
0000000140cb22e8  0f8e0d020000         jle      0x140cb24fb
0000000140cb22ee  440f280deae44502     movaps   xmm9, xmmword ptr [rip + 0x245e4ea]
0000000140cb22f6  0f28ce               movaps   xmm1, xmm6
0000000140cb22f9  f3440f1015d2872c02   movss    xmm10, dword ptr [rip + 0x22c87d2]
0000000140cb2302  0f59ce               mulps    xmm1, xmm6
0000000140cb2305  0f28d1               movaps   xmm2, xmm1
0000000140cb2308  0f28c1               movaps   xmm0, xmm1
0000000140cb230b  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000140cb230f  0fc6c100             shufps   xmm0, xmm1, 0
0000000140cb2313  0f58d0               addps    xmm2, xmm0
0000000140cb2316  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000140cb231a  0f58d1               addps    xmm2, xmm1
0000000140cb231d  410f2fd5             comiss   xmm2, xmm13
0000000140cb2321  7665                 jbe      0x140cb2388
0000000140cb2323  0f57ff               xorps    xmm7, xmm7
0000000140cb2326  f30f10fa             movss    xmm7, xmm2
0000000140cb232a  410f28d1             movaps   xmm2, xmm9
0000000140cb232e  0f28df               movaps   xmm3, xmm7
0000000140cb2331  0f28cf               movaps   xmm1, xmm7
0000000140cb2334  f30f52df             rsqrtss  xmm3, xmm7
0000000140cb2338  0f28c3               movaps   xmm0, xmm3
0000000140cb233b  f30f59c3             mulss    xmm0, xmm3
0000000140cb233f  f30f591db9e44502     mulss    xmm3, dword ptr [rip + 0x245e4b9]
0000000140cb2347  f30f59c8             mulss    xmm1, xmm0
0000000140cb234b  f30f5cd1             subss    xmm2, xmm1
0000000140cb234f  f30f59d3             mulss    xmm2, xmm3
0000000140cb2353  f30f59fa             mulss    xmm7, xmm2
0000000140cb2357  410f2ffa             comiss   xmm7, xmm10
0000000140cb235b  762b                 jbe      0x140cb2388
0000000140cb235d  41b822000000         mov      r8d, 0x22
0000000140cb2363  f30f117d67           movss    dword ptr [rbp + 0x67], xmm7
0000000140cb2368  488d5567             lea      rdx, [rbp + 0x67]
0000000140cb236c  488bce               mov      rcx, rsi
0000000140cb236f  e81c160000           call     0x140cb3990
0000000140cb2374  f30f104d67           movss    xmm1, dword ptr [rbp + 0x67]
0000000140cb2379  f30f5ecf             divss    xmm1, xmm7
0000000140cb237d  0fc6c900             shufps   xmm1, xmm1, 0
0000000140cb2381  0f59f1               mulps    xmm6, xmm1
0000000140cb2384  0f2975a7             movaps   xmmword ptr [rbp - 0x59], xmm6
0000000140cb2388  c745bb00000000       mov      dword ptr [rbp - 0x45], 0
0000000140cb238f  0f28de               movaps   xmm3, xmm6
0000000140cb2392  0f287db7             movaps   xmm7, xmmword ptr [rbp - 0x49]
0000000140cb2396  0f28d6               movaps   xmm2, xmm6
0000000140cb2399  f30f10fe             movss    xmm7, xmm6
0000000140cb239d  0fc6d6ff             shufps   xmm2, xmm6, 0xff
0000000140cb23a1  0fc6ffd2             shufps   xmm7, xmm7, 0xd2
0000000140cb23a5  0fc6deaa             shufps   xmm3, xmm6, 0xaa
0000000140cb23a9  f30f10fb             movss    xmm7, xmm3
0000000140cb23ad  0fc6ff27             shufps   xmm7, xmm7, 0x27
0000000140cb23b1  f30f10fa             movss    xmm7, xmm2
0000000140cb23b5  0fc6ff39             shufps   xmm7, xmm7, 0x39
0000000140cb23b9  0f28cf               movaps   xmm1, xmm7
0000000140cb23bc  0f297db7             movaps   xmmword ptr [rbp - 0x49], xmm7
0000000140cb23c0  0f59cf               mulps    xmm1, xmm7
0000000140cb23c3  0f28d1               movaps   xmm2, xmm1
0000000140cb23c6  0f28c1               movaps   xmm0, xmm1
0000000140cb23c9  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000140cb23cd  0fc6c100             shufps   xmm0, xmm1, 0
0000000140cb23d1  0f58d0               addps    xmm2, xmm0
0000000140cb23d4  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000140cb23d8  0f58d1               addps    xmm2, xmm1
0000000140cb23db  410f2fd5             comiss   xmm2, xmm13
0000000140cb23df  7670                 jbe      0x140cb2451
0000000140cb23e1  450f57c0             xorps    xmm8, xmm8
0000000140cb23e5  f3440f10c2           movss    xmm8, xmm2
0000000140cb23ea  410f28d0             movaps   xmm2, xmm8
0000000140cb23ee  410f28c8             movaps   xmm1, xmm8
0000000140cb23f2  f30f52d2             rsqrtss  xmm2, xmm2
0000000140cb23f6  0f28c2               movaps   xmm0, xmm2
0000000140cb23f9  f30f59c2             mulss    xmm0, xmm2
0000000140cb23fd  f30f5915fbe34502     mulss    xmm2, dword ptr [rip + 0x245e3fb]
0000000140cb2405  f30f59c8             mulss    xmm1, xmm0
0000000140cb2409  f3440f5cc9           subss    xmm9, xmm1
0000000140cb240e  f3440f59ca           mulss    xmm9, xmm2
0000000140cb2413  f3450f59c1           mulss    xmm8, xmm9
0000000140cb2418  450f2fc2             comiss   xmm8, xmm10
0000000140cb241c  7633                 jbe      0x140cb2451
0000000140cb241e  41b823000000         mov      r8d, 0x23
0000000140cb2424  f3440f114567         movss    dword ptr [rbp + 0x67], xmm8
0000000140cb242a  488d5567             lea      rdx, [rbp + 0x67]
0000000140cb242e  488bce               mov      rcx, rsi
0000000140cb2431  e85a150000           call     0x140cb3990
0000000140cb2436  f30f104d67           movss    xmm1, dword ptr [rbp + 0x67]
0000000140cb243b  f3410f5ec8           divss    xmm1, xmm8
0000000140cb2440  0fc6c900             shufps   xmm1, xmm1, 0
0000000140cb2444  0f59f9               mulps    xmm7, xmm1
0000000140cb2447  0f28df               movaps   xmm3, xmm7
0000000140cb244a  0f28f7               movaps   xmm6, xmm7
0000000140cb244d  0fc6dfaa             shufps   xmm3, xmm7, 0xaa
0000000140cb2451  41b824000000         mov      r8d, 0x24
0000000140cb2457  f30f1175a7           movss    dword ptr [rbp - 0x59], xmm6
0000000140cb245c  488d55ab             lea      rdx, [rbp - 0x55]
0000000140cb2460  f30f115daf           movss    dword ptr [rbp - 0x51], xmm3
0000000140cb2465  488bce               mov      rcx, rsi
0000000140cb2468  e823150000           call     0x140cb3990
0000000140cb246d  f30f10be0c060000     movss    xmm7, dword ptr [rsi + 0x60c]
0000000140cb2475  410f2ffa             comiss   xmm7, xmm10
0000000140cb2479  767c                 jbe      0x140cb24f7
0000000140cb247b  f30f104daf           movss    xmm1, dword ptr [rbp - 0x51]
0000000140cb2480  488d55bb             lea      rdx, [rbp - 0x45]
0000000140cb2484  f30f1045a7           movss    xmm0, dword ptr [rbp - 0x59]
0000000140cb2489  41b825000000         mov      r8d, 0x25
0000000140cb248f  f30f114dbf           movss    dword ptr [rbp - 0x41], xmm1
0000000140cb2494  488bce               mov      rcx, rsi
0000000140cb2497  f30f104dab           movss    xmm1, dword ptr [rbp - 0x55]
0000000140cb249c  f30f5ecf             divss    xmm1, xmm7
0000000140cb24a0  f30f1145b7           movss    dword ptr [rbp - 0x49], xmm0
0000000140cb24a5  f30f1045b3           movss    xmm0, dword ptr [rbp - 0x4d]
0000000140cb24aa  f30f114dbb           movss    dword ptr [rbp - 0x45], xmm1
0000000140cb24af  f30f1145c3           movss    dword ptr [rbp - 0x3d], xmm0
0000000140cb24b4  e8d7140000           call     0x140cb3990
0000000140cb24b9  84c0                 test     al, al
0000000140cb24bb  743a                 je       0x140cb24f7
0000000140cb24bd  f30f1045bb           movss    xmm0, dword ptr [rbp - 0x45]
0000000140cb24c2  f30f1075b7           movss    xmm6, dword ptr [rbp - 0x49]
0000000140cb24c7  f30f104dbf           movss    xmm1, dword ptr [rbp - 0x41]
0000000140cb24cc  f30f1055c3           movss    xmm2, dword ptr [rbp - 0x3d]
0000000140cb24d1  0fc6f6e1             shufps   xmm6, xmm6, 0xe1
0000000140cb24d5  f30f59c7             mulss    xmm0, xmm7
0000000140cb24d9  f30f10f0             movss    xmm6, xmm0
0000000140cb24dd  0fc6f6c6             shufps   xmm6, xmm6, 0xc6
0000000140cb24e1  f30f10f1             movss    xmm6, xmm1
0000000140cb24e5  0fc6f627             shufps   xmm6, xmm6, 0x27
0000000140cb24e9  f30f10f2             movss    xmm6, xmm2
0000000140cb24ed  0fc6f639             shufps   xmm6, xmm6, 0x39
0000000140cb24f1  0f2975a7             movaps   xmmword ptr [rbp - 0x59], xmm6
0000000140cb24f5  eb04                 jmp      0x140cb24fb
0000000140cb24f7  0f2875a7             movaps   xmm6, xmmword ptr [rbp - 0x59]
0000000140cb24fb  0f11b650110000       movups   xmmword ptr [rsi + 0x1150], xmm6
0000000140cb2502  85ff                 test     edi, edi
0000000140cb2504  0f8e87000000         jle      0x140cb2591
0000000140cb250a  488b06               mov      rax, qword ptr [rsi]
0000000140cb250d  488bce               mov      rcx, rsi
0000000140cb2510  ff90a8000000         call     qword ptr [rax + 0xa8]
0000000140cb2516  83f802               cmp      eax, 2
0000000140cb2519  7476                 je       0x140cb2591
0000000140cb251b  488d55b7             lea      rdx, [rbp - 0x49]
0000000140cb251f  498bce               mov      rcx, r14
0000000140cb2522  e8d9cdfeff           call     0x140c9f300
0000000140cb2527  418b1e               mov      ebx, dword ptr [r14]
0000000140cb252a  81e300000001         and      ebx, 0x1000000
0000000140cb2530  751c                 jne      0x140cb254e
0000000140cb2532  488d55a7             lea      rdx, [rbp - 0x59]
0000000140cb2536  498bce               mov      rcx, r14
0000000140cb2539  e8d2cbfeff           call     0x140c9f110
0000000140cb253e  0f2845b7             movaps   xmm0, xmmword ptr [rbp - 0x49]
0000000140cb2542  0f1030               movups   xmm6, xmmword ptr [rax]
0000000140cb2545  0f5cc6               subps    xmm0, xmm6
0000000140cb2548  0f2945b7             movaps   xmmword ptr [rbp - 0x49], xmm0
0000000140cb254c  eb04                 jmp      0x140cb2552
0000000140cb254e  0f2875b7             movaps   xmm6, xmmword ptr [rbp - 0x49]
0000000140cb2552  41b801000000         mov      r8d, 1
0000000140cb2558  488d55b7             lea      rdx, [rbp - 0x49]
0000000140cb255c  488bce               mov      rcx, rsi
0000000140cb255f  e8ac150000           call     0x140cb3b10
0000000140cb2564  84c0                 test     al, al
0000000140cb2566  7429                 je       0x140cb2591
0000000140cb2568  85db                 test     ebx, ebx
0000000140cb256a  750b                 jne      0x140cb2577
0000000140cb256c  0f2845b7             movaps   xmm0, xmmword ptr [rbp - 0x49]
0000000140cb2570  0f58c6               addps    xmm0, xmm6
0000000140cb2573  0f2945b7             movaps   xmmword ptr [rbp - 0x49], xmm0
0000000140cb2577  488d55b7             lea      rdx, [rbp - 0x49]
0000000140cb257b  498bce               mov      rcx, r14
0000000140cb257e  e8bd01ffff           call     0x140ca2740
0000000140cb2583  488d5597             lea      rdx, [rbp - 0x69]
0000000140cb2587  498bce               mov      rcx, r14
0000000140cb258a  e871cdfeff           call     0x140c9f300
0000000140cb258f  eb10                 jmp      0x140cb25a1
0000000140cb2591  488d5597             lea      rdx, [rbp - 0x69]
0000000140cb2595  498bce               mov      rcx, r14
0000000140cb2598  e863cdfeff           call     0x140c9f300
0000000140cb259d  85ff                 test     edi, edi
0000000140cb259f  7e6d                 jle      0x140cb260e
0000000140cb25a1  488b06               mov      rax, qword ptr [rsi]
0000000140cb25a4  488bce               mov      rcx, rsi
0000000140cb25a7  ff90a8000000         call     qword ptr [rax + 0xa8]
0000000140cb25ad  83f802               cmp      eax, 2
0000000140cb25b0  745c                 je       0x140cb260e
0000000140cb25b2  4533c0               xor      r8d, r8d
0000000140cb25b5  488d5597             lea      rdx, [rbp - 0x69]
0000000140cb25b9  488bce               mov      rcx, rsi
0000000140cb25bc  e84f150000           call     0x140cb3b10
0000000140cb25c1  84c0                 test     al, al
0000000140cb25c3  740c                 je       0x140cb25d1
0000000140cb25c5  488d5597             lea      rdx, [rbp - 0x69]
0000000140cb25c9  498bce               mov      rcx, r14
0000000140cb25cc  e86f01ffff           call     0x140ca2740
0000000140cb25d1  8b9668090000         mov      edx, dword ptr [rsi + 0x968]
0000000140cb25d7  33db                 xor      ebx, ebx
0000000140cb25d9  8bbee4000000         mov      edi, dword ptr [rsi + 0xe4]
0000000140cb25df  85d2                 test     edx, edx
0000000140cb25e1  7e2b                 jle      0x140cb260e
0000000140cb25e3  4c8b8660090000       mov      r8, qword ptr [rsi + 0x960]
0000000140cb25ea  660f1f440000         nop      word ptr [rax + rax]
0000000140cb25f0  4863cb               movsxd   rcx, ebx
0000000140cb25f3  48c1e106             shl      rcx, 6
0000000140cb25f7  4903c8               add      rcx, r8
0000000140cb25fa  3b791c               cmp      edi, dword ptr [rcx + 0x1c]
0000000140cb25fd  7209                 jb       0x140cb2608
0000000140cb25ff  3b7920               cmp      edi, dword ptr [rcx + 0x20]
0000000140cb2602  0f829a000000         jb       0x140cb26a2
0000000140cb2608  ffc3                 inc      ebx
0000000140cb260a  3bda                 cmp      ebx, edx
0000000140cb260c  7ce2                 jl       0x140cb25f0
0000000140cb260e  0f286d97             movaps   xmm5, xmmword ptr [rbp - 0x69]
0000000140cb2612  0f108ec0000000       movups   xmm1, xmmword ptr [rsi + 0xc0]
0000000140cb2619  440f286c2460         movaps   xmm13, xmmword ptr [rsp + 0x60]
0000000140cb261f  440f28642470         movaps   xmm12, xmmword ptr [rsp + 0x70]
0000000140cb2625  440f28942480000000   movaps   xmm10, xmmword ptr [rsp + 0x80]
0000000140cb262e  440f288c2490000000   movaps   xmm9, xmmword ptr [rsp + 0x90]
0000000140cb2637  440f288424a0000000   movaps   xmm8, xmmword ptr [rsp + 0xa0]
0000000140cb2640  0f28bc24b0000000     movaps   xmm7, xmmword ptr [rsp + 0xb0]
0000000140cb2648  0f28b424c0000000     movaps   xmm6, xmmword ptr [rsp + 0xc0]
0000000140cb2650  4c8bb424f8000000     mov      r14, qword ptr [rsp + 0xf8]
0000000140cb2658  0f59cd               mulps    xmm1, xmm5
0000000140cb265b  0f28d1               movaps   xmm2, xmm1
0000000140cb265e  0f28c1               movaps   xmm0, xmm1
0000000140cb2661  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000140cb2665  0fc6c100             shufps   xmm0, xmm1, 0
0000000140cb2669  0f58d0               addps    xmm2, xmm0
0000000140cb266c  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000140cb2670  0f58d1               addps    xmm2, xmm1
0000000140cb2673  f3410f5cd6           subss    xmm2, xmm14
0000000140cb2678  440f28742450         movaps   xmm14, xmmword ptr [rsp + 0x50]
0000000140cb267e  0f2f1593242d02       comiss   xmm2, dword ptr [rip + 0x22d2493]
0000000140cb2685  7608                 jbe      0x140cb268f
0000000140cb2687  488bce               mov      rcx, rsi
0000000140cb268a  e8916affff           call     0x140ca9120
0000000140cb268f  488b9c2400010000     mov      rbx, qword ptr [rsp + 0x100]
0000000140cb2697  4881c4d0000000       add      rsp, 0xd0
0000000140cb269e  5f                   pop      rdi
0000000140cb269f  5e                   pop      rsi
0000000140cb26a0  5d                   pop      rbp
0000000140cb26a1  c3                   ret      
0000000140cb26a2  4885c9               test     rcx, rcx
0000000140cb26a5  0f8463ffffff         je       0x140cb260e
0000000140cb26ab  f3440f1015842a2d02   movss    xmm10, dword ptr [rip + 0x22d2a84]
0000000140cb26b4  440f280524e14502     movaps   xmm8, xmmword ptr [rip + 0x245e124]
0000000140cb26bc  440f280d3ce14502     movaps   xmm9, xmmword ptr [rip + 0x245e13c]
0000000140cb26c4  0f286d97             movaps   xmm5, xmmword ptr [rbp - 0x69]
0000000140cb26c8  0f1f840000000000     nop      dword ptr [rax + rax]
0000000140cb26d0  8b4128               mov      eax, dword ptr [rcx + 0x28]
0000000140cb26d3  0f57e4               xorps    xmm4, xmm4
0000000140cb26d6  0f2965a7             movaps   xmmword ptr [rbp - 0x59], xmm4
0000000140cb26da  83f803               cmp      eax, 3
0000000140cb26dd  0f853a020000         jne      0x140cb291d
0000000140cb26e3  8b512c               mov      edx, dword ptr [rcx + 0x2c]
0000000140cb26e6  85d2                 test     edx, edx
0000000140cb26e8  0f84c8000000         je       0x140cb27b6
0000000140cb26ee  83ea01               sub      edx, 1
0000000140cb26f1  0f84b9000000         je       0x140cb27b0
0000000140cb26f7  83ea01               sub      edx, 1
0000000140cb26fa  0f84aa000000         je       0x140cb27aa
0000000140cb2700  83ea01               sub      edx, 1
0000000140cb2703  7457                 je       0x140cb275c
0000000140cb2705  83fa01               cmp      edx, 1
0000000140cb2708  0f85b0000000         jne      0x140cb27be
0000000140cb270e  0f107130             movups   xmm6, xmmword ptr [rcx + 0x30]
0000000140cb2712  0f57c9               xorps    xmm1, xmm1
0000000140cb2715  0f59cc               mulps    xmm1, xmm4
0000000140cb2718  0f57d2               xorps    xmm2, xmm2
0000000140cb271b  0f57c0               xorps    xmm0, xmm0
0000000140cb271e  0f28de               movaps   xmm3, xmm6
0000000140cb2721  0f59de               mulps    xmm3, xmm6
0000000140cb2724  0fc6c100             shufps   xmm0, xmm1, 0
0000000140cb2728  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000140cb272c  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000140cb2730  0f58d0               addps    xmm2, xmm0
0000000140cb2733  0f28c3               movaps   xmm0, xmm3
0000000140cb2736  0fc6c300             shufps   xmm0, xmm3, 0
0000000140cb273a  0f58d1               addps    xmm2, xmm1
0000000140cb273d  0f28cb               movaps   xmm1, xmm3
0000000140cb2740  0fc6cb55             shufps   xmm1, xmm3, 0x55
0000000140cb2744  0f58c8               addps    xmm1, xmm0
0000000140cb2747  0fc6dbaa             shufps   xmm3, xmm3, 0xaa
0000000140cb274b  0f58cb               addps    xmm1, xmm3
0000000140cb274e  0f2fd1               comiss   xmm2, xmm1
0000000140cb2751  736b                 jae      0x140cb27be
0000000140cb2753  0f28e6               movaps   xmm4, xmm6
0000000140cb2756  0f2975a7             movaps   xmmword ptr [rbp - 0x59], xmm6
0000000140cb275a  eb62                 jmp      0x140cb27be
0000000140cb275c  0f107130             movups   xmm6, xmmword ptr [rcx + 0x30]
0000000140cb2760  0f57c9               xorps    xmm1, xmm1
0000000140cb2763  0f59cc               mulps    xmm1, xmm4
0000000140cb2766  0f57d2               xorps    xmm2, xmm2
0000000140cb2769  0f57c0               xorps    xmm0, xmm0
0000000140cb276c  0f28de               movaps   xmm3, xmm6
0000000140cb276f  0f59de               mulps    xmm3, xmm6
0000000140cb2772  0fc6c100             shufps   xmm0, xmm1, 0
0000000140cb2776  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000140cb277a  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000140cb277e  0f58d0               addps    xmm2, xmm0
0000000140cb2781  0f28c3               movaps   xmm0, xmm3
0000000140cb2784  0fc6c300             shufps   xmm0, xmm3, 0
0000000140cb2788  0f58d1               addps    xmm2, xmm1
0000000140cb278b  0f28cb               movaps   xmm1, xmm3
0000000140cb278e  0fc6cb55             shufps   xmm1, xmm3, 0x55
0000000140cb2792  0f58c8               addps    xmm1, xmm0
0000000140cb2795  0fc6dbaa             shufps   xmm3, xmm3, 0xaa
0000000140cb2799  0f58cb               addps    xmm1, xmm3
0000000140cb279c  0f2fd1               comiss   xmm2, xmm1
0000000140cb279f  761d                 jbe      0x140cb27be
0000000140cb27a1  0f28e6               movaps   xmm4, xmm6
0000000140cb27a4  0f2975a7             movaps   xmmword ptr [rbp - 0x59], xmm6
0000000140cb27a8  eb14                 jmp      0x140cb27be
0000000140cb27aa  0f106130             movups   xmm4, xmmword ptr [rcx + 0x30]
0000000140cb27ae  eb0a                 jmp      0x140cb27ba
0000000140cb27b0  0f596130             mulps    xmm4, xmmword ptr [rcx + 0x30]
0000000140cb27b4  eb04                 jmp      0x140cb27ba
0000000140cb27b6  0f106130             movups   xmm4, xmmword ptr [rcx + 0x30]
0000000140cb27ba  0f2965a7             movaps   xmmword ptr [rbp - 0x59], xmm4
0000000140cb27be  0f28cc               movaps   xmm1, xmm4
0000000140cb27c1  f30f1165b7           movss    dword ptr [rbp - 0x49], xmm4
0000000140cb27c6  0fc6ccaa             shufps   xmm1, xmm4, 0xaa
0000000140cb27ca  0f28c4               movaps   xmm0, xmm4
0000000140cb27cd  f30f114dbf           movss    dword ptr [rbp - 0x41], xmm1
0000000140cb27d2  0fc6c4ff             shufps   xmm0, xmm4, 0xff
0000000140cb27d6  f30f59c9             mulss    xmm1, xmm1
0000000140cb27da  c745bb00000000       mov      dword ptr [rbp - 0x45], 0
0000000140cb27e1  f30f59e4             mulss    xmm4, xmm4
0000000140cb27e5  f30f1145c3           movss    dword ptr [rbp - 0x3d], xmm0
0000000140cb27ea  0f287db7             movaps   xmm7, xmmword ptr [rbp - 0x49]
0000000140cb27ee  f30f58cc             addss    xmm1, xmm4
0000000140cb27f2  410f2fcd             comiss   xmm1, xmm13
0000000140cb27f6  7306                 jae      0x140cb27fe
0000000140cb27f8  410f28f2             movaps   xmm6, xmm10
0000000140cb27fc  eb2b                 jmp      0x140cb2829
0000000140cb27fe  0f28d1               movaps   xmm2, xmm1
0000000140cb2801  410f28f0             movaps   xmm6, xmm8
0000000140cb2805  0fc6d200             shufps   xmm2, xmm2, 0
0000000140cb2809  0f52ca               rsqrtps  xmm1, xmm2
0000000140cb280c  0f28c1               movaps   xmm0, xmm1
0000000140cb280f  0f59c1               mulps    xmm0, xmm1
0000000140cb2812  410f59c9             mulps    xmm1, xmm9
0000000140cb2816  0f59c2               mulps    xmm0, xmm2
0000000140cb2819  0f5cf0               subps    xmm6, xmm0
0000000140cb281c  0f59f1               mulps    xmm6, xmm1
0000000140cb281f  0f59fe               mulps    xmm7, xmm6
0000000140cb2822  0f59f2               mulps    xmm6, xmm2
0000000140cb2825  0f297db7             movaps   xmmword ptr [rbp - 0x49], xmm7
0000000140cb2829  f30f1045ab           movss    xmm0, dword ptr [rbp - 0x55]
0000000140cb282e  f30f59c0             mulss    xmm0, xmm0
0000000140cb2832  c745a700000000       mov      dword ptr [rbp - 0x59], 0
0000000140cb2839  c745af00000000       mov      dword ptr [rbp - 0x51], 0
0000000140cb2840  410f2fc5             comiss   xmm0, xmm13
0000000140cb2844  0f828e000000         jb       0x140cb28d8
0000000140cb284a  0f28d0               movaps   xmm2, xmm0
0000000140cb284d  410f28d8             movaps   xmm3, xmm8
0000000140cb2851  0fc6d200             shufps   xmm2, xmm2, 0
0000000140cb2855  0f52ca               rsqrtps  xmm1, xmm2
0000000140cb2858  0f28c1               movaps   xmm0, xmm1
0000000140cb285b  0f59c1               mulps    xmm0, xmm1
0000000140cb285e  410f59c9             mulps    xmm1, xmm9
0000000140cb2862  0f59c2               mulps    xmm0, xmm2
0000000140cb2865  0f5cd8               subps    xmm3, xmm0
0000000140cb2868  0f59d9               mulps    xmm3, xmm1
0000000140cb286b  0f28e3               movaps   xmm4, xmm3
0000000140cb286e  0f59da               mulps    xmm3, xmm2
0000000140cb2871  0f5965a7             mulps    xmm4, xmmword ptr [rbp - 0x59]
0000000140cb2875  410f2fdc             comiss   xmm3, xmm12
0000000140cb2879  0f2965a7             movaps   xmmword ptr [rbp - 0x59], xmm4
0000000140cb287d  7659                 jbe      0x140cb28d8
0000000140cb287f  0f28cd               movaps   xmm1, xmm5
0000000140cb2882  0f59cc               mulps    xmm1, xmm4
0000000140cb2885  0f28d1               movaps   xmm2, xmm1
0000000140cb2888  0f28c1               movaps   xmm0, xmm1
0000000140cb288b  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000140cb288f  0fc6c100             shufps   xmm0, xmm1, 0
0000000140cb2893  0f58d0               addps    xmm2, xmm0
0000000140cb2896  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000140cb289a  0f58d1               addps    xmm2, xmm1
0000000140cb289d  f30f5cda             subss    xmm3, xmm2
0000000140cb28a1  410f2fdc             comiss   xmm3, xmm12
0000000140cb28a5  7631                 jbe      0x140cb28d8
0000000140cb28a7  0f28c3               movaps   xmm0, xmm3
0000000140cb28aa  488d5597             lea      rdx, [rbp - 0x69]
0000000140cb28ae  0fc6c000             shufps   xmm0, xmm0, 0
0000000140cb28b2  498bce               mov      rcx, r14
0000000140cb28b5  0f59c4               mulps    xmm0, xmm4
0000000140cb28b8  0f58e8               addps    xmm5, xmm0
0000000140cb28bb  0f296d97             movaps   xmmword ptr [rbp - 0x69], xmm5
0000000140cb28bf  e87cfefeff           call     0x140ca2740
0000000140cb28c4  0f286d97             movaps   xmm5, xmmword ptr [rbp - 0x69]
0000000140cb28c8  440f280510df4502     movaps   xmm8, xmmword ptr [rip + 0x245df10]
0000000140cb28d0  440f280d28df4502     movaps   xmm9, xmmword ptr [rip + 0x245df28]
0000000140cb28d8  410f2ff4             comiss   xmm6, xmm12
0000000140cb28dc  0f86c9010000         jbe      0x140cb2aab
0000000140cb28e2  0f28cd               movaps   xmm1, xmm5
0000000140cb28e5  0f59cf               mulps    xmm1, xmm7
0000000140cb28e8  0f28d1               movaps   xmm2, xmm1
0000000140cb28eb  0f28c1               movaps   xmm0, xmm1
0000000140cb28ee  0fc6d100             shufps   xmm2, xmm1, 0
0000000140cb28f2  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000140cb28f6  0f58d0               addps    xmm2, xmm0
0000000140cb28f9  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000140cb28fd  0f58d1               addps    xmm2, xmm1
0000000140cb2900  f30f5cf2             subss    xmm6, xmm2
0000000140cb2904  410f2ff4             comiss   xmm6, xmm12
0000000140cb2908  0f869d010000         jbe      0x140cb2aab
0000000140cb290e  0f28c6               movaps   xmm0, xmm6
0000000140cb2911  0fc6c000             shufps   xmm0, xmm0, 0
0000000140cb2915  0f59c7               mulps    xmm0, xmm7
0000000140cb2918  e967010000           jmp      0x140cb2a84
0000000140cb291d  83f804               cmp      eax, 4
0000000140cb2920  0f8585010000         jne      0x140cb2aab
0000000140cb2926  8b512c               mov      edx, dword ptr [rcx + 0x2c]
0000000140cb2929  85d2                 test     edx, edx
0000000140cb292b  0f84c0000000         je       0x140cb29f1
0000000140cb2931  83ea01               sub      edx, 1
0000000140cb2934  0f84b1000000         je       0x140cb29eb
0000000140cb293a  83ea01               sub      edx, 1
0000000140cb293d  0f84a2000000         je       0x140cb29e5
0000000140cb2943  83ea01               sub      edx, 1
0000000140cb2946  7453                 je       0x140cb299b
0000000140cb2948  83fa01               cmp      edx, 1
0000000140cb294b  0f85a4000000         jne      0x140cb29f5
0000000140cb2951  0f107130             movups   xmm6, xmmword ptr [rcx + 0x30]
0000000140cb2955  0f57c9               xorps    xmm1, xmm1
0000000140cb2958  0f59cc               mulps    xmm1, xmm4
0000000140cb295b  0f57d2               xorps    xmm2, xmm2
0000000140cb295e  0f57c0               xorps    xmm0, xmm0
0000000140cb2961  0f28de               movaps   xmm3, xmm6
0000000140cb2964  0f59de               mulps    xmm3, xmm6
0000000140cb2967  0fc6c100             shufps   xmm0, xmm1, 0
0000000140cb296b  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000140cb296f  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000140cb2973  0f58d0               addps    xmm2, xmm0
0000000140cb2976  0f28c3               movaps   xmm0, xmm3
0000000140cb2979  0fc6c300             shufps   xmm0, xmm3, 0
0000000140cb297d  0f58d1               addps    xmm2, xmm1
0000000140cb2980  0f28cb               movaps   xmm1, xmm3
0000000140cb2983  0fc6cb55             shufps   xmm1, xmm3, 0x55
0000000140cb2987  0f58c8               addps    xmm1, xmm0
0000000140cb298a  0fc6dbaa             shufps   xmm3, xmm3, 0xaa
0000000140cb298e  0f58cb               addps    xmm1, xmm3
0000000140cb2991  0f2fd1               comiss   xmm2, xmm1
0000000140cb2994  735f                 jae      0x140cb29f5
0000000140cb2996  0f28e6               movaps   xmm4, xmm6
0000000140cb2999  eb5a                 jmp      0x140cb29f5
0000000140cb299b  0f107130             movups   xmm6, xmmword ptr [rcx + 0x30]
0000000140cb299f  0f57c9               xorps    xmm1, xmm1
0000000140cb29a2  0f59cc               mulps    xmm1, xmm4
0000000140cb29a5  0f57d2               xorps    xmm2, xmm2
0000000140cb29a8  0f57c0               xorps    xmm0, xmm0
0000000140cb29ab  0f28de               movaps   xmm3, xmm6
0000000140cb29ae  0f59de               mulps    xmm3, xmm6
0000000140cb29b1  0fc6c100             shufps   xmm0, xmm1, 0
0000000140cb29b5  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000140cb29b9  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000140cb29bd  0f58d0               addps    xmm2, xmm0
0000000140cb29c0  0f28c3               movaps   xmm0, xmm3
0000000140cb29c3  0fc6c300             shufps   xmm0, xmm3, 0
0000000140cb29c7  0f58d1               addps    xmm2, xmm1
0000000140cb29ca  0f28cb               movaps   xmm1, xmm3
0000000140cb29cd  0fc6cb55             shufps   xmm1, xmm3, 0x55
0000000140cb29d1  0f58c8               addps    xmm1, xmm0
0000000140cb29d4  0fc6dbaa             shufps   xmm3, xmm3, 0xaa
0000000140cb29d8  0f58cb               addps    xmm1, xmm3
0000000140cb29db  0f2fd1               comiss   xmm2, xmm1
0000000140cb29de  7615                 jbe      0x140cb29f5
0000000140cb29e0  0f28e6               movaps   xmm4, xmm6
0000000140cb29e3  eb10                 jmp      0x140cb29f5
0000000140cb29e5  0f106130             movups   xmm4, xmmword ptr [rcx + 0x30]
0000000140cb29e9  eb0a                 jmp      0x140cb29f5
0000000140cb29eb  0f596130             mulps    xmm4, xmmword ptr [rcx + 0x30]
0000000140cb29ef  eb04                 jmp      0x140cb29f5
0000000140cb29f1  0f106130             movups   xmm4, xmmword ptr [rcx + 0x30]
0000000140cb29f5  0f28c4               movaps   xmm0, xmm4
0000000140cb29f8  0f28d4               movaps   xmm2, xmm4
0000000140cb29fb  f30f59d4             mulss    xmm2, xmm4
0000000140cb29ff  0f28cc               movaps   xmm1, xmm4
0000000140cb2a02  0fc6c455             shufps   xmm0, xmm4, 0x55
0000000140cb2a06  f30f59c0             mulss    xmm0, xmm0
0000000140cb2a0a  0fc6ccaa             shufps   xmm1, xmm4, 0xaa
0000000140cb2a0e  f30f59c9             mulss    xmm1, xmm1
0000000140cb2a12  f30f58d0             addss    xmm2, xmm0
0000000140cb2a16  f30f58d1             addss    xmm2, xmm1
0000000140cb2a1a  410f2fd5             comiss   xmm2, xmm13
0000000140cb2a1e  0f8287000000         jb       0x140cb2aab
0000000140cb2a24  0fc6d200             shufps   xmm2, xmm2, 0
0000000140cb2a28  410f28d8             movaps   xmm3, xmm8
0000000140cb2a2c  0f52ca               rsqrtps  xmm1, xmm2
0000000140cb2a2f  0f28c1               movaps   xmm0, xmm1
0000000140cb2a32  0f59c1               mulps    xmm0, xmm1
0000000140cb2a35  410f59c9             mulps    xmm1, xmm9
0000000140cb2a39  0f59c2               mulps    xmm0, xmm2
0000000140cb2a3c  0f5cd8               subps    xmm3, xmm0
0000000140cb2a3f  0f59d9               mulps    xmm3, xmm1
0000000140cb2a42  0f59e3               mulps    xmm4, xmm3
0000000140cb2a45  0f59da               mulps    xmm3, xmm2
0000000140cb2a48  0f2965a7             movaps   xmmword ptr [rbp - 0x59], xmm4
0000000140cb2a4c  410f2fdc             comiss   xmm3, xmm12
0000000140cb2a50  7659                 jbe      0x140cb2aab
0000000140cb2a52  0f28cd               movaps   xmm1, xmm5
0000000140cb2a55  0f59cc               mulps    xmm1, xmm4
0000000140cb2a58  0f28d1               movaps   xmm2, xmm1
0000000140cb2a5b  0f28c1               movaps   xmm0, xmm1
0000000140cb2a5e  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000140cb2a62  0fc6c100             shufps   xmm0, xmm1, 0
0000000140cb2a66  0f58d0               addps    xmm2, xmm0
0000000140cb2a69  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000140cb2a6d  0f58d1               addps    xmm2, xmm1
0000000140cb2a70  f30f5cda             subss    xmm3, xmm2
0000000140cb2a74  410f2fdc             comiss   xmm3, xmm12
0000000140cb2a78  7631                 jbe      0x140cb2aab
0000000140cb2a7a  0f28c3               movaps   xmm0, xmm3
0000000140cb2a7d  0fc6c000             shufps   xmm0, xmm0, 0
0000000140cb2a81  0f59c4               mulps    xmm0, xmm4
0000000140cb2a84  0f58e8               addps    xmm5, xmm0
0000000140cb2a87  498bce               mov      rcx, r14
0000000140cb2a8a  488d5597             lea      rdx, [rbp - 0x69]
0000000140cb2a8e  0f296d97             movaps   xmmword ptr [rbp - 0x69], xmm5
0000000140cb2a92  e8a9fcfeff           call     0x140ca2740
0000000140cb2a97  0f286d97             movaps   xmm5, xmmword ptr [rbp - 0x69]
0000000140cb2a9b  440f280d5ddd4502     movaps   xmm9, xmmword ptr [rip + 0x245dd5d]
0000000140cb2aa3  440f280535dd4502     movaps   xmm8, xmmword ptr [rip + 0x245dd35]
0000000140cb2aab  8b9668090000         mov      edx, dword ptr [rsi + 0x968]
0000000140cb2ab1  ffc3                 inc      ebx
0000000140cb2ab3  3bda                 cmp      ebx, edx
0000000140cb2ab5  0f8d57fbffff         jge      0x140cb2612
0000000140cb2abb  4c8b8660090000       mov      r8, qword ptr [rsi + 0x960]
0000000140cb2ac2  0f1f4000             nop      dword ptr [rax]
0000000140cb2ac6  66660f1f840000000000 nop      word ptr [rax + rax]
0000000140cb2ad0  4863cb               movsxd   rcx, ebx
0000000140cb2ad3  48c1e106             shl      rcx, 6
0000000140cb2ad7  4903c8               add      rcx, r8
0000000140cb2ada  3b791c               cmp      edi, dword ptr [rcx + 0x1c]
0000000140cb2add  7205                 jb       0x140cb2ae4
0000000140cb2adf  3b7920               cmp      edi, dword ptr [rcx + 0x20]
0000000140cb2ae2  720b                 jb       0x140cb2aef
0000000140cb2ae4  ffc3                 inc      ebx
0000000140cb2ae6  3bda                 cmp      ebx, edx
0000000140cb2ae8  7ce6                 jl       0x140cb2ad0
0000000140cb2aea  e923fbffff           jmp      0x140cb2612
0000000140cb2aef  4885c9               test     rcx, rcx
0000000140cb2af2  0f85d8fbffff         jne      0x140cb26d0
0000000140cb2af8  e915fbffff           jmp      0x140cb2612
