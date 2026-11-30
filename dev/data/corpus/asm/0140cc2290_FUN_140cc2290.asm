; 0x140cc2290..0x140cc2c3e linear .pdata disassembly
0000000140cc2290  4055                 push     rbp
0000000140cc2292  56                   push     rsi
0000000140cc2293  4155                 push     r13
0000000140cc2295  4157                 push     r15
0000000140cc2297  488dac2438fcffff     lea      rbp, [rsp - 0x3c8]
0000000140cc229f  4881ecc8040000       sub      rsp, 0x4c8
0000000140cc22a6  440f29842470040000   movaps   xmmword ptr [rsp + 0x470], xmm8
0000000140cc22af  488b058a3ce002       mov      rax, qword ptr [rip + 0x2e03c8a]
0000000140cc22b6  4833c4               xor      rax, rsp
0000000140cc22b9  488985f0020000       mov      qword ptr [rbp + 0x2f0], rax
0000000140cc22c0  488bf1               mov      rsi, rcx
0000000140cc22c3  48895580             mov      qword ptr [rbp - 0x80], rdx
0000000140cc22c7  488b4a28             mov      rcx, qword ptr [rdx + 0x28]
0000000140cc22cb  4c8bea               mov      r13, rdx
0000000140cc22ce  488bc1               mov      rax, rcx
0000000140cc22d1  baffff0000           mov      edx, 0xffff
0000000140cc22d6  48c1e830             shr      rax, 0x30
0000000140cc22da  450fb7f9             movzx    r15d, r9w
0000000140cc22de  440f28c2             movaps   xmm8, xmm2
0000000140cc22e2  3bc2                 cmp      eax, edx
0000000140cc22e4  7512                 jne      0x140cc22f8
0000000140cc22e6  83f9ff               cmp      ecx, -1
0000000140cc22e9  750d                 jne      0x140cc22f8
0000000140cc22eb  48c1e920             shr      rcx, 0x20
0000000140cc22ef  6685c9               test     cx, cx
0000000140cc22f2  0f841e090000         je       0x140cc2c16
0000000140cc22f8  498b4d28             mov      rcx, qword ptr [r13 + 0x28]
0000000140cc22fc  e81f84ff01           call     0x142cba720
0000000140cc2301  3c03                 cmp      al, 3
0000000140cc2303  0f850d090000         jne      0x140cc2c16
0000000140cc2309  498b4d28             mov      rcx, qword ptr [r13 + 0x28]
0000000140cc230d  48899c24c0040000     mov      qword ptr [rsp + 0x4c0], rbx
0000000140cc2315  4889bc24b8040000     mov      qword ptr [rsp + 0x4b8], rdi
0000000140cc231d  4c89b424a8040000     mov      qword ptr [rsp + 0x4a8], r14
0000000140cc2325  0f29b42490040000     movaps   xmmword ptr [rsp + 0x490], xmm6
0000000140cc232d  440f29942450040000   movaps   xmmword ptr [rsp + 0x450], xmm10
0000000140cc2336  440f29b42410040000   movaps   xmmword ptr [rsp + 0x410], xmm14
0000000140cc233f  4c89a424b0040000     mov      qword ptr [rsp + 0x4b0], r12
0000000140cc2347  e8547fff01           call     0x142cba2a0
0000000140cc234c  488bc8               mov      rcx, rax
0000000140cc234f  488bd8               mov      rbx, rax
0000000140cc2352  e84926ff01           call     0x142cb49a0
0000000140cc2357  488b38               mov      rdi, qword ptr [rax]
0000000140cc235a  4885ff               test     rdi, rdi
0000000140cc235d  0f848f010000         je       0x140cc24f2
0000000140cc2363  488b7f08             mov      rdi, qword ptr [rdi + 8]
0000000140cc2367  4c8d4c2440           lea      r9, [rsp + 0x40]
0000000140cc236c  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
0000000140cc2376  4c8d442444           lea      r8, [rsp + 0x44]
0000000140cc237b  4803f8               add      rdi, rax
0000000140cc237e  488d542450           lea      rdx, [rsp + 0x50]
0000000140cc2383  48c1cf22             ror      rdi, 0x22
0000000140cc2387  488d4c2448           lea      rcx, [rsp + 0x48]
0000000140cc238c  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
0000000140cc2396  4833f8               xor      rdi, rax
0000000140cc2399  48c1cf2b             ror      rdi, 0x2b
0000000140cc239d  e8ee653501           call     0x142018990
0000000140cc23a2  448b442440           mov      r8d, dword ptr [rsp + 0x40]
0000000140cc23a7  8b4c2444             mov      ecx, dword ptr [rsp + 0x44]
0000000140cc23ab  4a8b94c710010000     mov      rdx, qword ptr [rdi + r8*8 + 0x110]
0000000140cc23b3  4c8bf2               mov      r14, rdx
0000000140cc23b6  4823542450           and      rdx, qword ptr [rsp + 0x50]
0000000140cc23bb  4c23742448           and      r14, qword ptr [rsp + 0x48]
0000000140cc23c0  488bc2               mov      rax, rdx
0000000140cc23c3  48d1e8               shr      rax, 1
0000000140cc23c6  49d3ee               shr      r14, cl
0000000140cc23c9  48b95555555555555555 movabs   rcx, 0x5555555555555555
0000000140cc23d3  4823c1               and      rax, rcx
0000000140cc23d6  48b93333333333333333 movabs   rcx, 0x3333333333333333
0000000140cc23e0  482bd0               sub      rdx, rax
0000000140cc23e3  488bc2               mov      rax, rdx
0000000140cc23e6  4823d1               and      rdx, rcx
0000000140cc23e9  48c1e802             shr      rax, 2
0000000140cc23ed  4823c1               and      rax, rcx
0000000140cc23f0  4803c2               add      rax, rdx
0000000140cc23f3  488bc8               mov      rcx, rax
0000000140cc23f6  48c1e904             shr      rcx, 4
0000000140cc23fa  4803c8               add      rcx, rax
0000000140cc23fd  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
0000000140cc2407  4823c8               and      rcx, rax
0000000140cc240a  48b80101010101010101 movabs   rax, 0x101010101010101
0000000140cc2414  480fafc8             imul     rcx, rax
0000000140cc2418  410fb6843830010000   movzx    eax, byte ptr [r8 + rdi + 0x130]
0000000140cc2421  48c1e938             shr      rcx, 0x38
0000000140cc2425  4803c8               add      rcx, rax
0000000140cc2428  488b8780000000       mov      rax, qword ptr [rdi + 0x80]
0000000140cc242f  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000140cc2433  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
0000000140cc243d  48c1ca38             ror      rdx, 0x38
0000000140cc2441  488d4c2460           lea      rcx, [rsp + 0x60]
0000000140cc2446  4803d0               add      rdx, rax
0000000140cc2449  488b054871eb02       mov      rax, qword ptr [rip + 0x2eb7148]
0000000140cc2450  48339098010000       xor      rdx, qword ptr [rax + 0x198]
0000000140cc2457  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
0000000140cc2461  4833d0               xor      rdx, rax
0000000140cc2464  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
0000000140cc246e  482bd0               sub      rdx, rax
0000000140cc2471  0fb6057b5cb802       movzx    eax, byte ptr [rip + 0x2b85c7b]
0000000140cc2478  4833d0               xor      rdx, rax
0000000140cc247b  4889542460           mov      qword ptr [rsp + 0x60], rdx
0000000140cc2480  e8bb0f88ff           call     0x140543440
0000000140cc2485  6666660f1f840000000000 nop      word ptr [rax + rax]
0000000140cc2490  f8                   clc      
0000000140cc2491  86c9                 xchg     cl, cl
0000000140cc2493  730c                 jae      0x140cc24a1
0000000140cc2495  6af8                 push     -8
0000000140cc2497  6a42                 push     0x42
0000000140cc2499  80c0bc               add      al, 0xbc
0000000140cc249c  c6c14d               mov      cl, 0x4d
0000000140cc249f  59                   pop      rcx
0000000140cc24a0  e873280000           call     0x140cc4d18
0000000140cc24a5  80ebda               sub      bl, 0xda
0000000140cc24a8  6a4e                 push     0x4e
0000000140cc24aa  7ad9                 jp       0x140cc2485
0000000140cc24ac  0f854a370000         jne      0x140cc5bfc
0000000140cc24b2  5e                   pop      rsi
0000000140cc24b3  80e94a               sub      cl, 0x4a
0000000140cc24b6  0f82d1de0100         jb       0x140ce038d
0000000140cc24bc  50                   push     rax
0000000140cc24bd  81c5cf07fa00         add      ebp, 0xfa07cf
0000000140cc24c3  e89cad0100           call     0x140cdd264
0000000140cc24c8  4e10af488b4424       adc      byte ptr [rdi + 0x24448b48], r13b
0000000140cc24cf  60                   .byte    0x60
0000000140cc24d0  41f7de               neg      r14d
0000000140cc24d3  488bc8               mov      rcx, rax
0000000140cc24d6  48c1e815             shr      rax, 0x15
0000000140cc24da  48c1e12b             shl      rcx, 0x2b
0000000140cc24de  480bc8               or       rcx, rax
0000000140cc24e1  4963c6               movsxd   rax, r14d
0000000140cc24e4  4823c8               and      rcx, rax
0000000140cc24e7  7409                 je       0x140cc24f2
0000000140cc24e9  4c8ba150020000       mov      r12, qword ptr [rcx + 0x250]
0000000140cc24f0  eb03                 jmp      0x140cc24f5
0000000140cc24f2  4533e4               xor      r12d, r12d
0000000140cc24f5  488bcb               mov      rcx, rbx
0000000140cc24f8  e8a323ff01           call     0x142cb48a0
0000000140cc24fd  0f281dcca85c02       movaps   xmm3, xmmword ptr [rip + 0x25ca8cc]
0000000140cc2504  488d542430           lea      rdx, [rsp + 0x30]
0000000140cc2509  0f28e8               movaps   xmm5, xmm0
0000000140cc250c  0f2945e0             movaps   xmmword ptr [rbp - 0x20], xmm0
0000000140cc2510  0fc6e8c9             shufps   xmm5, xmm0, 0xc9
0000000140cc2514  0f28e0               movaps   xmm4, xmm0
0000000140cc2517  0f28cb               movaps   xmm1, xmm3
0000000140cc251a  0f296df0             movaps   xmmword ptr [rbp - 0x10], xmm5
0000000140cc251e  0fc6cbc9             shufps   xmm1, xmm3, 0xc9
0000000140cc2522  0f28d5               movaps   xmm2, xmm5
0000000140cc2525  0f59c8               mulps    xmm1, xmm0
0000000140cc2528  440f28d5             movaps   xmm10, xmm5
0000000140cc252c  488bcb               mov      rcx, rbx
0000000140cc252f  0fc6c0ff             shufps   xmm0, xmm0, 0xff
0000000140cc2533  410f28f0             movaps   xmm6, xmm8
0000000140cc2537  0f294500             movaps   xmmword ptr [rbp], xmm0
0000000140cc253b  0f59c3               mulps    xmm0, xmm3
0000000140cc253e  0f59d3               mulps    xmm2, xmm3
0000000140cc2541  0fc6f600             shufps   xmm6, xmm6, 0
0000000140cc2545  0f5cd1               subps    xmm2, xmm1
0000000140cc2548  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000140cc254c  0f58d0               addps    xmm2, xmm0
0000000140cc254f  440f59d2             mulps    xmm10, xmm2
0000000140cc2553  0f28c2               movaps   xmm0, xmm2
0000000140cc2556  0fc6c2c9             shufps   xmm0, xmm2, 0xc9
0000000140cc255a  0f59c4               mulps    xmm0, xmm4
0000000140cc255d  440f5cd0             subps    xmm10, xmm0
0000000140cc2561  410f104500           movups   xmm0, xmmword ptr [r13]
0000000140cc2566  0f29442430           movaps   xmmword ptr [rsp + 0x30], xmm0
0000000140cc256b  450fc6d2c9           shufps   xmm10, xmm10, 0xc9
0000000140cc2570  450f58d2             addps    xmm10, xmm10
0000000140cc2574  440f58d3             addps    xmm10, xmm3
0000000140cc2578  e8431fff01           call     0x142cb44c0
0000000140cc257d  803db914f40200       cmp      byte ptr [rip + 0x2f414b9], 0
0000000140cc2584  0f28ce               movaps   xmm1, xmm6
0000000140cc2587  0f28d0               movaps   xmm2, xmm0
0000000140cc258a  f3450f59c0           mulss    xmm8, xmm8
0000000140cc258f  0f58c8               addps    xmm1, xmm0
0000000140cc2592  440f28f0             movaps   xmm14, xmm0
0000000140cc2596  0f5cd6               subps    xmm2, xmm6
0000000140cc2599  f3440f59055eea2b02   mulss    xmm8, dword ptr [rip + 0x22bea5e]
0000000140cc25a2  0f298dc0000000       movaps   xmmword ptr [rbp + 0xc0], xmm1
0000000140cc25a9  0f2995b0000000       movaps   xmmword ptr [rbp + 0xb0], xmm2
0000000140cc25b0  7479                 je       0x140cc262b
0000000140cc25b2  488b06               mov      rax, qword ptr [rsi]
0000000140cc25b5  488bce               mov      rcx, rsi
0000000140cc25b8  ff90b0000000         call     qword ptr [rax + 0xb0]
0000000140cc25be  4885c0               test     rax, rax
0000000140cc25c1  7468                 je       0x140cc262b
0000000140cc25c3  488b06               mov      rax, qword ptr [rsi]
0000000140cc25c6  488bce               mov      rcx, rsi
0000000140cc25c9  ff90b0000000         call     qword ptr [rax + 0xb0]
0000000140cc25cf  660f6f05b9e24402     movdqa   xmm0, xmmword ptr [rip + 0x244e2b9]
0000000140cc25d7  488d542430           lea      rdx, [rsp + 0x30]
0000000140cc25dc  488b08               mov      rcx, qword ptr [rax]
0000000140cc25df  0f11442430           movups   xmmword ptr [rsp + 0x30], xmm0
0000000140cc25e4  4c8b01               mov      r8, qword ptr [rcx]
0000000140cc25e7  488bc8               mov      rcx, rax
0000000140cc25ea  41ffd0               call     r8
0000000140cc25ed  488b06               mov      rax, qword ptr [rsi]
0000000140cc25f0  488bce               mov      rcx, rsi
0000000140cc25f3  ff90b0000000         call     qword ptr [rax + 0xb0]
0000000140cc25f9  0f2885c0000000       movaps   xmm0, xmmword ptr [rbp + 0xc0]
0000000140cc2600  4c8d442430           lea      r8, [rsp + 0x30]
0000000140cc2605  0f288db0000000       movaps   xmm1, xmmword ptr [rbp + 0xb0]
0000000140cc260c  488d542470           lea      rdx, [rsp + 0x70]
0000000140cc2611  0f57db               xorps    xmm3, xmm3
0000000140cc2614  488b08               mov      rcx, qword ptr [rax]
0000000140cc2617  0f29442430           movaps   xmmword ptr [rsp + 0x30], xmm0
0000000140cc261c  0f294c2470           movaps   xmmword ptr [rsp + 0x70], xmm1
0000000140cc2621  4c8b5158             mov      r10, qword ptr [rcx + 0x58]
0000000140cc2625  488bc8               mov      rcx, rax
0000000140cc2628  41ffd2               call     r10
0000000140cc262b  498b4d28             mov      rcx, qword ptr [r13 + 0x28]
0000000140cc262f  e84c80ff01           call     0x142cba680
0000000140cc2634  488bf8               mov      rdi, rax
0000000140cc2637  4889442448           mov      qword ptr [rsp + 0x48], rax
0000000140cc263c  488d85e0000000       lea      rax, [rbp + 0xe0]
0000000140cc2643  48c785e802000080000000 mov      qword ptr [rbp + 0x2e8], 0x80
0000000140cc264e  488bcf               mov      rcx, rdi
0000000140cc2651  488985e0020000       mov      qword ptr [rbp + 0x2e0], rax
0000000140cc2658  450fb7cf             movzx    r9d, r15w
0000000140cc265c  4c8d85b0000000       lea      r8, [rbp + 0xb0]
0000000140cc2663  488d95e0000000       lea      rdx, [rbp + 0xe0]
0000000140cc266a  e801c4fe01           call     0x142caea70
0000000140cc266f  48638dec020000       movsxd   rcx, dword ptr [rbp + 0x2ec]
0000000140cc2676  4532f6               xor      r14b, r14b
0000000140cc2679  85c9                 test     ecx, ecx
0000000140cc267b  0f843d050000         je       0x140cc2bbe
0000000140cc2681  33d2                 xor      edx, edx
0000000140cc2683  440f29ac2420040000   movaps   xmmword ptr [rsp + 0x420], xmm13
0000000140cc268c  440f282daca65c02     movaps   xmm13, xmmword ptr [rip + 0x25ca6ac]
0000000140cc2694  440fb7ea             movzx    r13d, dx
0000000140cc2698  48894c2450           mov      qword ptr [rsp + 0x50], rcx
0000000140cc269d  85c9                 test     ecx, ecx
0000000140cc269f  0f8e10050000         jle      0x140cc2bb5
0000000140cc26a5  440f298c2460040000   movaps   xmmword ptr [rsp + 0x460], xmm9
0000000140cc26ae  448bfa               mov      r15d, edx
0000000140cc26b1  f3440f100d1a842b02   movss    xmm9, dword ptr [rip + 0x22b841a]
0000000140cc26ba  440f299c2440040000   movaps   xmmword ptr [rsp + 0x440], xmm11
0000000140cc26c3  66440f6f1d94e14402   movdqa   xmm11, xmmword ptr [rip + 0x244e194]
0000000140cc26cc  440f29a42430040000   movaps   xmmword ptr [rsp + 0x430], xmm12
0000000140cc26d5  66440f6f2592e14402   movdqa   xmm12, xmmword ptr [rip + 0x244e192]
0000000140cc26de  440f29bc2400040000   movaps   xmmword ptr [rsp + 0x400], xmm15
0000000140cc26e7  f3440f10bd10040000   movss    xmm15, dword ptr [rbp + 0x410]
0000000140cc26f0  0f29bc2480040000     movaps   xmmword ptr [rsp + 0x480], xmm7
0000000140cc26f8  0f1f840000000000     nop      dword ptr [rax + rax]
0000000140cc2700  0f2805f9222c02       movaps   xmm0, xmmword ptr [rip + 0x22c22f9]
0000000140cc2707  488d5520             lea      rdx, [rbp + 0x20]
0000000140cc270b  4c8b85e0020000       mov      r8, qword ptr [rbp + 0x2e0]
0000000140cc2712  b8ffff0000           mov      eax, 0xffff
0000000140cc2717  0f294520             movaps   xmmword ptr [rbp + 0x20], xmm0
0000000140cc271b  488bcf               mov      rcx, rdi
0000000140cc271e  0f294530             movaps   xmmword ptr [rbp + 0x30], xmm0
0000000140cc2722  0f294540             movaps   xmmword ptr [rbp + 0x40], xmm0
0000000140cc2726  c7859c000000ffffffff mov      dword ptr [rbp + 0x9c], 0xffffffff
0000000140cc2730  48c78580000000ffffffff mov      qword ptr [rbp + 0x80], 0xffffffffffffffff
0000000140cc273b  48c78588000000ffffffff mov      qword ptr [rbp + 0x88], 0xffffffffffffffff
0000000140cc2746  0f294550             movaps   xmmword ptr [rbp + 0x50], xmm0
0000000140cc274a  0f294560             movaps   xmmword ptr [rbp + 0x60], xmm0
0000000140cc274e  0f294570             movaps   xmmword ptr [rbp + 0x70], xmm0
0000000140cc2752  48c78590000000ffffffff mov      qword ptr [rbp + 0x90], 0xffffffffffffffff
0000000140cc275d  66c785980000000000   mov      word ptr [rbp + 0x98], 0
0000000140cc2766  c6859a00000000       mov      byte ptr [rbp + 0x9a], 0
0000000140cc276d  c785a000000000000000 mov      dword ptr [rbp + 0xa0], 0
0000000140cc2777  668985a4000000       mov      word ptr [rbp + 0xa4], ax
0000000140cc277e  478b04b8             mov      r8d, dword ptr [r8 + r15*4]
0000000140cc2782  e8d9bffe01           call     0x142cae760
0000000140cc2787  0fb7bda2000000       movzx    edi, word ptr [rbp + 0xa2]
0000000140cc278e  b800800000           mov      eax, 0x8000
0000000140cc2793  668585a0000000       test     word ptr [rbp + 0xa0], ax
0000000140cc279a  7429                 je       0x140cc27c5
0000000140cc279c  4d85e4               test     r12, r12
0000000140cc279f  7424                 je       0x140cc27c5
0000000140cc27a1  448b85a0000000       mov      r8d, dword ptr [rbp + 0xa0]
0000000140cc27a8  488d95d0000000       lea      rdx, [rbp + 0xd0]
0000000140cc27af  4181e0ff7f0000       and      r8d, 0x7fff
0000000140cc27b6  498bcc               mov      rcx, r12
0000000140cc27b9  e8d2a0e700           call     0x141b3c890
0000000140cc27be  0fb7bdd8000000       movzx    edi, word ptr [rbp + 0xd8]
0000000140cc27c5  803d7112f40200       cmp      byte ptr [rip + 0x2f41271], 0
0000000140cc27cc  0f8485020000         je       0x140cc2a57
0000000140cc27d2  488b06               mov      rax, qword ptr [rsi]
0000000140cc27d5  488bce               mov      rcx, rsi
0000000140cc27d8  ff90b0000000         call     qword ptr [rax + 0xb0]
0000000140cc27de  4885c0               test     rax, rax
0000000140cc27e1  0f8470020000         je       0x140cc2a57
0000000140cc27e7  0f285520             movaps   xmm2, xmmword ptr [rbp + 0x20]
0000000140cc27eb  488d542420           lea      rdx, [rsp + 0x20]
0000000140cc27f0  0f284540             movaps   xmm0, xmmword ptr [rbp + 0x40]
0000000140cc27f4  488bcb               mov      rcx, rbx
0000000140cc27f7  0f284d30             movaps   xmm1, xmmword ptr [rbp + 0x30]
0000000140cc27fb  0f5cc2               subps    xmm0, xmm2
0000000140cc27fe  0f5cca               subps    xmm1, xmm2
0000000140cc2801  0f29542420           movaps   xmmword ptr [rsp + 0x20], xmm2
0000000140cc2806  0f28f8               movaps   xmm7, xmm0
0000000140cc2809  0fc6f8c9             shufps   xmm7, xmm0, 0xc9
0000000140cc280d  0f59f9               mulps    xmm7, xmm1
0000000140cc2810  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000140cc2814  0f59c8               mulps    xmm1, xmm0
0000000140cc2817  0f5cf9               subps    xmm7, xmm1
0000000140cc281a  0fc6ffc9             shufps   xmm7, xmm7, 0xc9
0000000140cc281e  e80d22ff01           call     0x142cb4a30
0000000140cc2823  0f284d30             movaps   xmm1, xmmword ptr [rbp + 0x30]
0000000140cc2827  488d542420           lea      rdx, [rsp + 0x20]
0000000140cc282c  488bcb               mov      rcx, rbx
0000000140cc282f  0f294c2420           movaps   xmmword ptr [rsp + 0x20], xmm1
0000000140cc2834  0f294590             movaps   xmmword ptr [rbp - 0x70], xmm0
0000000140cc2838  e8f321ff01           call     0x142cb4a30
0000000140cc283d  0f284d40             movaps   xmm1, xmmword ptr [rbp + 0x40]
0000000140cc2841  488d542420           lea      rdx, [rsp + 0x20]
0000000140cc2846  488bcb               mov      rcx, rbx
0000000140cc2849  0f294c2420           movaps   xmmword ptr [rsp + 0x20], xmm1
0000000140cc284e  0f29442460           movaps   xmmword ptr [rsp + 0x60], xmm0
0000000140cc2853  e8d821ff01           call     0x142cb4a30
0000000140cc2858  0f29442470           movaps   xmmword ptr [rsp + 0x70], xmm0
0000000140cc285d  40f6c701             test     dil, 1
0000000140cc2861  7523                 jne      0x140cc2886
0000000140cc2863  f685a400000018       test     byte ptr [rbp + 0xa4], 0x18
0000000140cc286a  741a                 je       0x140cc2886
0000000140cc286c  488b06               mov      rax, qword ptr [rsi]
0000000140cc286f  488bce               mov      rcx, rsi
0000000140cc2872  ff90b0000000         call     qword ptr [rax + 0xb0]
0000000140cc2878  488d55a0             lea      rdx, [rbp - 0x60]
0000000140cc287c  488b08               mov      rcx, qword ptr [rax]
0000000140cc287f  440f1165a0           movups   xmmword ptr [rbp - 0x60], xmm12
0000000140cc2884  eb18                 jmp      0x140cc289e
0000000140cc2886  488b06               mov      rax, qword ptr [rsi]
0000000140cc2889  488bce               mov      rcx, rsi
0000000140cc288c  ff90b0000000         call     qword ptr [rax + 0xb0]
0000000140cc2892  488d55b0             lea      rdx, [rbp - 0x50]
0000000140cc2896  488b08               mov      rcx, qword ptr [rax]
0000000140cc2899  440f115db0           movups   xmmword ptr [rbp - 0x50], xmm11
0000000140cc289e  4c8b01               mov      r8, qword ptr [rcx]
0000000140cc28a1  488bc8               mov      rcx, rax
0000000140cc28a4  41ffd0               call     r8
0000000140cc28a7  488b06               mov      rax, qword ptr [rsi]
0000000140cc28aa  488bce               mov      rcx, rsi
0000000140cc28ad  ff90b0000000         call     qword ptr [rax + 0xb0]
0000000140cc28b3  0f57db               xorps    xmm3, xmm3
0000000140cc28b6  4c8d442460           lea      r8, [rsp + 0x60]
0000000140cc28bb  488d5590             lea      rdx, [rbp - 0x70]
0000000140cc28bf  488b08               mov      rcx, qword ptr [rax]
0000000140cc28c2  4c8b4928             mov      r9, qword ptr [rcx + 0x28]
0000000140cc28c6  488bc8               mov      rcx, rax
0000000140cc28c9  41ffd1               call     r9
0000000140cc28cc  488b06               mov      rax, qword ptr [rsi]
0000000140cc28cf  488bce               mov      rcx, rsi
0000000140cc28d2  ff90b0000000         call     qword ptr [rax + 0xb0]
0000000140cc28d8  0f57db               xorps    xmm3, xmm3
0000000140cc28db  4c8d442470           lea      r8, [rsp + 0x70]
0000000140cc28e0  488d542460           lea      rdx, [rsp + 0x60]
0000000140cc28e5  488b08               mov      rcx, qword ptr [rax]
0000000140cc28e8  4c8b4928             mov      r9, qword ptr [rcx + 0x28]
0000000140cc28ec  488bc8               mov      rcx, rax
0000000140cc28ef  41ffd1               call     r9
0000000140cc28f2  488b06               mov      rax, qword ptr [rsi]
0000000140cc28f5  488bce               mov      rcx, rsi
0000000140cc28f8  ff90b0000000         call     qword ptr [rax + 0xb0]
0000000140cc28fe  0f57db               xorps    xmm3, xmm3
0000000140cc2901  4c8d4590             lea      r8, [rbp - 0x70]
0000000140cc2905  488d542470           lea      rdx, [rsp + 0x70]
0000000140cc290a  488b08               mov      rcx, qword ptr [rax]
0000000140cc290d  4c8b4928             mov      r9, qword ptr [rcx + 0x28]
0000000140cc2911  488bc8               mov      rcx, rax
0000000140cc2914  41ffd1               call     r9
0000000140cc2917  0f287530             movaps   xmm6, xmmword ptr [rbp + 0x30]
0000000140cc291b  0f28d7               movaps   xmm2, xmm7
0000000140cc291e  0f587520             addps    xmm6, xmmword ptr [rbp + 0x20]
0000000140cc2922  0f59d7               mulps    xmm2, xmm7
0000000140cc2925  0f587540             addps    xmm6, xmmword ptr [rbp + 0x40]
0000000140cc2929  0f28ca               movaps   xmm1, xmm2
0000000140cc292c  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000140cc2930  f30f58d1             addss    xmm2, xmm1
0000000140cc2934  0f28c1               movaps   xmm0, xmm1
0000000140cc2937  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000140cc293b  0f59353edf4402       mulps    xmm6, xmmword ptr [rip + 0x244df3e]
0000000140cc2942  f30f58d0             addss    xmm2, xmm0
0000000140cc2946  0f2f15cbde4402       comiss   xmm2, dword ptr [rip + 0x244decb]
0000000140cc294d  7659                 jbe      0x140cc29a8
0000000140cc294f  f30f100d8d812b02     movss    xmm1, dword ptr [rip + 0x22b818d]
0000000140cc2957  f30f51d2             sqrtss   xmm2, xmm2
0000000140cc295b  f30f5eca             divss    xmm1, xmm2
0000000140cc295f  0fc6c900             shufps   xmm1, xmm1, 0
0000000140cc2963  0f59cf               mulps    xmm1, xmm7
0000000140cc2966  0f28d1               movaps   xmm2, xmm1
0000000140cc2969  0f28f9               movaps   xmm7, xmm1
0000000140cc296c  410f59d2             mulps    xmm2, xmm10
0000000140cc2970  0f28ca               movaps   xmm1, xmm2
0000000140cc2973  0f28c2               movaps   xmm0, xmm2
0000000140cc2976  0fc6ca55             shufps   xmm1, xmm2, 0x55
0000000140cc297a  0fc6c200             shufps   xmm0, xmm2, 0
0000000140cc297e  0f58c8               addps    xmm1, xmm0
0000000140cc2981  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000140cc2985  0f58ca               addps    xmm1, xmm2
0000000140cc2988  410f2fcf             comiss   xmm1, xmm15
0000000140cc298c  763b                 jbe      0x140cc29c9
0000000140cc298e  488b06               mov      rax, qword ptr [rsi]
0000000140cc2991  488bce               mov      rcx, rsi
0000000140cc2994  ff90b0000000         call     qword ptr [rax + 0xb0]
0000000140cc299a  488d55c0             lea      rdx, [rbp - 0x40]
0000000140cc299e  488b08               mov      rcx, qword ptr [rax]
0000000140cc29a1  440f1165c0           movups   xmmword ptr [rbp - 0x40], xmm12
0000000140cc29a6  eb18                 jmp      0x140cc29c0
0000000140cc29a8  488b06               mov      rax, qword ptr [rsi]
0000000140cc29ab  488bce               mov      rcx, rsi
0000000140cc29ae  ff90b0000000         call     qword ptr [rax + 0xb0]
0000000140cc29b4  488d55d0             lea      rdx, [rbp - 0x30]
0000000140cc29b8  488b08               mov      rcx, qword ptr [rax]
0000000140cc29bb  440f115dd0           movups   xmmword ptr [rbp - 0x30], xmm11
0000000140cc29c0  4c8b01               mov      r8, qword ptr [rcx]
0000000140cc29c3  488bc8               mov      rcx, rax
0000000140cc29c6  41ffd0               call     r8
0000000140cc29c9  488d542420           lea      rdx, [rsp + 0x20]
0000000140cc29ce  0f29742420           movaps   xmmword ptr [rsp + 0x20], xmm6
0000000140cc29d3  488bcb               mov      rcx, rbx
0000000140cc29d6  e85520ff01           call     0x142cb4a30
0000000140cc29db  488b06               mov      rax, qword ptr [rsi]
0000000140cc29de  0f28cf               movaps   xmm1, xmm7
0000000140cc29e1  0f29442430           movaps   xmmword ptr [rsp + 0x30], xmm0
0000000140cc29e6  488bce               mov      rcx, rsi
0000000140cc29e9  0f2845f0             movaps   xmm0, xmmword ptr [rbp - 0x10]
0000000140cc29ed  0f59c7               mulps    xmm0, xmm7
0000000140cc29f0  0fc6cfc9             shufps   xmm1, xmm7, 0xc9
0000000140cc29f4  0f594de0             mulps    xmm1, xmmword ptr [rbp - 0x20]
0000000140cc29f8  0f5cc8               subps    xmm1, xmm0
0000000140cc29fb  0f284500             movaps   xmm0, xmmword ptr [rbp]
0000000140cc29ff  0f59c7               mulps    xmm0, xmm7
0000000140cc2a02  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000140cc2a06  0f58c8               addps    xmm1, xmm0
0000000140cc2a09  0f2845f0             movaps   xmm0, xmmword ptr [rbp - 0x10]
0000000140cc2a0d  0f28f1               movaps   xmm6, xmm1
0000000140cc2a10  0f59c1               mulps    xmm0, xmm1
0000000140cc2a13  0fc6f1c9             shufps   xmm6, xmm1, 0xc9
0000000140cc2a17  0f5975e0             mulps    xmm6, xmmword ptr [rbp - 0x20]
0000000140cc2a1b  0f5cf0               subps    xmm6, xmm0
0000000140cc2a1e  0fc6f6c9             shufps   xmm6, xmm6, 0xc9
0000000140cc2a22  ff90b0000000         call     qword ptr [rax + 0xb0]
0000000140cc2a28  0f58f6               addps    xmm6, xmm6
0000000140cc2a2b  0f57db               xorps    xmm3, xmm3
0000000140cc2a2e  4c8d4510             lea      r8, [rbp + 0x10]
0000000140cc2a32  488d542430           lea      rdx, [rsp + 0x30]
0000000140cc2a37  488b08               mov      rcx, qword ptr [rax]
0000000140cc2a3a  0f58f7               addps    xmm6, xmm7
0000000140cc2a3d  4c8b4928             mov      r9, qword ptr [rcx + 0x28]
0000000140cc2a41  488bc8               mov      rcx, rax
0000000140cc2a44  0f593575c63a02       mulps    xmm6, xmmword ptr [rip + 0x23ac675]
0000000140cc2a4b  0f58742430           addps    xmm6, xmmword ptr [rsp + 0x30]
0000000140cc2a50  0f297510             movaps   xmmword ptr [rbp + 0x10], xmm6
0000000140cc2a54  41ffd1               call     r9
0000000140cc2a57  f685a400000018       test     byte ptr [rbp + 0xa4], 0x18
0000000140cc2a5e  0f84ff000000         je       0x140cc2b63
0000000140cc2a64  488d542420           lea      rdx, [rsp + 0x20]
0000000140cc2a69  440f29742420         movaps   xmmword ptr [rsp + 0x20], xmm14
0000000140cc2a6f  488d4d20             lea      rcx, [rbp + 0x20]
0000000140cc2a73  e848310002           call     0x142cc5bc0
0000000140cc2a78  0f28d8               movaps   xmm3, xmm0
0000000140cc2a7b  410f28c0             movaps   xmm0, xmm8
0000000140cc2a7f  410f5cde             subps    xmm3, xmm14
0000000140cc2a83  0f59db               mulps    xmm3, xmm3
0000000140cc2a86  0f28d3               movaps   xmm2, xmm3
0000000140cc2a89  0fc6d399             shufps   xmm2, xmm3, 0x99
0000000140cc2a8d  f30f58da             addss    xmm3, xmm2
0000000140cc2a91  0f28ca               movaps   xmm1, xmm2
0000000140cc2a94  0fc6ca55             shufps   xmm1, xmm2, 0x55
0000000140cc2a98  f30f58d9             addss    xmm3, xmm1
0000000140cc2a9c  4584f6               test     r14b, r14b
0000000140cc2a9f  7507                 jne      0x140cc2aa8
0000000140cc2aa1  f3410f58c1           addss    xmm0, xmm9
0000000140cc2aa6  eb05                 jmp      0x140cc2aad
0000000140cc2aa8  f3410f5cc1           subss    xmm0, xmm9
0000000140cc2aad  0f2fd8               comiss   xmm3, xmm0
0000000140cc2ab0  0f87ad000000         ja       0x140cc2b63
0000000140cc2ab6  4532f6               xor      r14b, r14b
0000000140cc2ab9  40f6c701             test     dil, 1
0000000140cc2abd  0f8590000000         jne      0x140cc2b53
0000000140cc2ac3  0f284d40             movaps   xmm1, xmmword ptr [rbp + 0x40]
0000000140cc2ac7  0f5c4d20             subps    xmm1, xmmword ptr [rbp + 0x20]
0000000140cc2acb  0f285530             movaps   xmm2, xmmword ptr [rbp + 0x30]
0000000140cc2acf  0f5c5520             subps    xmm2, xmmword ptr [rbp + 0x20]
0000000140cc2ad3  0f28e9               movaps   xmm5, xmm1
0000000140cc2ad6  0fc6e9c9             shufps   xmm5, xmm1, 0xc9
0000000140cc2ada  0f59ea               mulps    xmm5, xmm2
0000000140cc2add  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000140cc2ae1  0f59d1               mulps    xmm2, xmm1
0000000140cc2ae4  0f5cea               subps    xmm5, xmm2
0000000140cc2ae7  0fc6edc9             shufps   xmm5, xmm5, 0xc9
0000000140cc2aeb  0f28d5               movaps   xmm2, xmm5
0000000140cc2aee  0f59d5               mulps    xmm2, xmm5
0000000140cc2af1  0f28ca               movaps   xmm1, xmm2
0000000140cc2af4  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000140cc2af8  f30f58d1             addss    xmm2, xmm1
0000000140cc2afc  0f28c1               movaps   xmm0, xmm1
0000000140cc2aff  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000140cc2b03  f30f58d0             addss    xmm2, xmm0
0000000140cc2b07  0f2f150add4402       comiss   xmm2, dword ptr [rip + 0x244dd0a]
0000000140cc2b0e  7643                 jbe      0x140cc2b53
0000000140cc2b10  f30f1025cc7f2b02     movss    xmm4, dword ptr [rip + 0x22b7fcc]
0000000140cc2b18  f30f51d2             sqrtss   xmm2, xmm2
0000000140cc2b1c  f30f5ee2             divss    xmm4, xmm2
0000000140cc2b20  0fc6e400             shufps   xmm4, xmm4, 0
0000000140cc2b24  0f59e5               mulps    xmm4, xmm5
0000000140cc2b27  0f28d4               movaps   xmm2, xmm4
0000000140cc2b2a  410f59d2             mulps    xmm2, xmm10
0000000140cc2b2e  0f28ca               movaps   xmm1, xmm2
0000000140cc2b31  0f28c2               movaps   xmm0, xmm2
0000000140cc2b34  0fc6ca55             shufps   xmm1, xmm2, 0x55
0000000140cc2b38  0fc6c200             shufps   xmm0, xmm2, 0
0000000140cc2b3c  0f58c8               addps    xmm1, xmm0
0000000140cc2b3f  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000140cc2b43  0f58ca               addps    xmm1, xmm2
0000000140cc2b46  410f2fcf             comiss   xmm1, xmm15
0000000140cc2b4a  7607                 jbe      0x140cc2b53
0000000140cc2b4c  41b601               mov      r14b, 1
0000000140cc2b4f  440f28ec             movaps   xmm13, xmm4
0000000140cc2b53  4584f6               test     r14b, r14b
0000000140cc2b56  440f28c3             movaps   xmm8, xmm3
0000000140cc2b5a  66410f44fd           cmove    di, r13w
0000000140cc2b5f  440fb7ef             movzx    r13d, di
0000000140cc2b63  488b7c2448           mov      rdi, qword ptr [rsp + 0x48]
0000000140cc2b68  49ffc7               inc      r15
0000000140cc2b6b  4c3b7c2450           cmp      r15, qword ptr [rsp + 0x50]
0000000140cc2b70  0f8c8afbffff         jl       0x140cc2700
0000000140cc2b76  440f28bc2400040000   movaps   xmm15, xmmword ptr [rsp + 0x400]
0000000140cc2b7f  440f28a42430040000   movaps   xmm12, xmmword ptr [rsp + 0x430]
0000000140cc2b88  440f289c2440040000   movaps   xmm11, xmmword ptr [rsp + 0x440]
0000000140cc2b91  440f288c2460040000   movaps   xmm9, xmmword ptr [rsp + 0x460]
0000000140cc2b9a  0f28bc2480040000     movaps   xmm7, xmmword ptr [rsp + 0x480]
0000000140cc2ba2  4584f6               test     r14b, r14b
0000000140cc2ba5  740e                 je       0x140cc2bb5
0000000140cc2ba7  488b4580             mov      rax, qword ptr [rbp - 0x80]
0000000140cc2bab  440f116810           movups   xmmword ptr [rax + 0x10], xmm13
0000000140cc2bb0  664489683e           mov      word ptr [rax + 0x3e], r13w
0000000140cc2bb5  440f28ac2420040000   movaps   xmm13, xmmword ptr [rsp + 0x420]
0000000140cc2bbe  488b8de0020000       mov      rcx, qword ptr [rbp + 0x2e0]
0000000140cc2bc5  488d85e0000000       lea      rax, [rbp + 0xe0]
0000000140cc2bcc  440f28b42410040000   movaps   xmm14, xmmword ptr [rsp + 0x410]
0000000140cc2bd5  440f28942450040000   movaps   xmm10, xmmword ptr [rsp + 0x450]
0000000140cc2bde  0f28b42490040000     movaps   xmm6, xmmword ptr [rsp + 0x490]
0000000140cc2be6  4c8ba424b0040000     mov      r12, qword ptr [rsp + 0x4b0]
0000000140cc2bee  488bbc24b8040000     mov      rdi, qword ptr [rsp + 0x4b8]
0000000140cc2bf6  488b9c24c0040000     mov      rbx, qword ptr [rsp + 0x4c0]
0000000140cc2bfe  483bc8               cmp      rcx, rax
0000000140cc2c01  7405                 je       0x140cc2c08
0000000140cc2c03  e8f8b2fe01           call     0x142cadf00
0000000140cc2c08  410fb6c6             movzx    eax, r14b
0000000140cc2c0c  4c8bb424a8040000     mov      r14, qword ptr [rsp + 0x4a8]
0000000140cc2c14  eb02                 jmp      0x140cc2c18
0000000140cc2c16  32c0                 xor      al, al
0000000140cc2c18  488b8df0020000       mov      rcx, qword ptr [rbp + 0x2f0]
0000000140cc2c1f  4833cc               xor      rcx, rsp
0000000140cc2c22  e81911a001           call     0x1426c3d40
0000000140cc2c27  440f28842470040000   movaps   xmm8, xmmword ptr [rsp + 0x470]
0000000140cc2c30  4881c4c8040000       add      rsp, 0x4c8
0000000140cc2c37  415f                 pop      r15
0000000140cc2c39  415d                 pop      r13
0000000140cc2c3b  5e                   pop      rsi
0000000140cc2c3c  5d                   pop      rbp
0000000140cc2c3d  c3                   ret      
