; 0x142cf23c0..0x142cf2b00 linear .pdata disassembly
0000000142cf23c0  488bc4               mov      rax, rsp
0000000142cf23c3  55                   push     rbp
0000000142cf23c4  4157                 push     r15
0000000142cf23c6  488d68a1             lea      rbp, [rax - 0x5f]
0000000142cf23ca  4881ecb8000000       sub      rsp, 0xb8
0000000142cf23d1  4c8b0a               mov      r9, qword ptr [rdx]
0000000142cf23d4  0f57c0               xorps    xmm0, xmm0
0000000142cf23d7  4c8b7a08             mov      r15, qword ptr [rdx + 8]
0000000142cf23db  0f57c9               xorps    xmm1, xmm1
0000000142cf23de  48895810             mov      qword ptr [rax + 0x10], rbx
0000000142cf23e2  488bda               mov      rbx, rdx
0000000142cf23e5  f30f7f45d7           movdqu   xmmword ptr [rbp - 0x29], xmm0
0000000142cf23ea  f30f7f4de7           movdqu   xmmword ptr [rbp - 0x19], xmm1
0000000142cf23ef  f30f7f45f7           movdqu   xmmword ptr [rbp - 9], xmm0
0000000142cf23f4  c7452fffffffff       mov      dword ptr [rbp + 0x2f], 0xffffffff
0000000142cf23fb  4c8960e8             mov      qword ptr [rax - 0x18], r12
0000000142cf23ff  4c8be1               mov      r12, rcx
0000000142cf2402  4c8968e0             mov      qword ptr [rax - 0x20], r13
0000000142cf2406  4533ed               xor      r13d, r13d
0000000142cf2409  4c896d07             mov      qword ptr [rbp + 7], r13
0000000142cf240d  418bd5               mov      edx, r13d
0000000142cf2410  44896d33             mov      dword ptr [rbp + 0x33], r13d
0000000142cf2414  4c896d27             mov      qword ptr [rbp + 0x27], r13
0000000142cf2418  44896d23             mov      dword ptr [rbp + 0x23], r13d
0000000142cf241c  458b5114             mov      r10d, dword ptr [r9 + 0x14]
0000000142cf2420  44895507             mov      dword ptr [rbp + 7], r10d
0000000142cf2424  458b5914             mov      r11d, dword ptr [r9 + 0x14]
0000000142cf2428  44895d0b             mov      dword ptr [rbp + 0xb], r11d
0000000142cf242c  418b4114             mov      eax, dword ptr [r9 + 0x14]
0000000142cf2430  89451b               mov      dword ptr [rbp + 0x1b], eax
0000000142cf2433  44896d0f             mov      dword ptr [rbp + 0xf], r13d
0000000142cf2437  895533               mov      dword ptr [rbp + 0x33], edx
0000000142cf243a  49634118             movsxd   rax, dword ptr [r9 + 0x18]
0000000142cf243e  4c897d67             mov      qword ptr [rbp + 0x67], r15
0000000142cf2442  488d0c80             lea      rcx, [rax + rax*4]
0000000142cf2446  498b4108             mov      rax, qword ptr [r9 + 8]
0000000142cf244a  448b44c810           mov      r8d, dword ptr [rax + rcx*8 + 0x10]
0000000142cf244f  4183f8ff             cmp      r8d, -1
0000000142cf2453  7426                 je       0x142cf247b
0000000142cf2455  6666660f1f840000000000 nop      word ptr [rax + rax]
0000000142cf2460  4963c0               movsxd   rax, r8d
0000000142cf2463  ffc2                 inc      edx
0000000142cf2465  895533               mov      dword ptr [rbp + 0x33], edx
0000000142cf2468  488d0c80             lea      rcx, [rax + rax*4]
0000000142cf246c  498b4108             mov      rax, qword ptr [r9 + 8]
0000000142cf2470  448b44c810           mov      r8d, dword ptr [rax + rcx*8 + 0x10]
0000000142cf2475  4183f8ff             cmp      r8d, -1
0000000142cf2479  75e5                 jne      0x142cf2460
0000000142cf247b  418d4bfe             lea      ecx, [r11 - 2]
0000000142cf247f  4589542408           mov      dword ptr [r12 + 8], r10d
0000000142cf2484  8d0c51               lea      ecx, [rcx + rdx*2]
0000000142cf2487  41c1e204             shl      r10d, 4
0000000142cf248b  4889bc24e8000000     mov      qword ptr [rsp + 0xe8], rdi
0000000142cf2493  8d0449               lea      eax, [rcx + rcx*2]
0000000142cf2496  894517               mov      dword ptr [rbp + 0x17], eax
0000000142cf2499  894d1f               mov      dword ptr [rbp + 0x1f], ecx
0000000142cf249c  44896d13             mov      dword ptr [rbp + 0x13], r13d
0000000142cf24a0  41894c2418           mov      dword ptr [r12 + 0x18], ecx
0000000142cf24a5  4d85ff               test     r15, r15
0000000142cf24a8  7545                 jne      0x142cf24ef
0000000142cf24aa  488d3d4f852800       lea      rdi, [rip + 0x28854f]
0000000142cf24b1  4533c9               xor      r9d, r9d
0000000142cf24b4  4c8bc7               mov      r8, rdi
0000000142cf24b7  48897c2420           mov      qword ptr [rsp + 0x20], rdi
0000000142cf24bc  ba10000000           mov      edx, 0x10
0000000142cf24c1  418bca               mov      ecx, r10d
0000000142cf24c4  e817bafbff           call     0x142cadee0
0000000142cf24c9  49890424             mov      qword ptr [r12], rax
0000000142cf24cd  4533c9               xor      r9d, r9d
0000000142cf24d0  418b442418           mov      eax, dword ptr [r12 + 0x18]
0000000142cf24d5  4c8bc7               mov      r8, rdi
0000000142cf24d8  ba10000000           mov      edx, 0x10
0000000142cf24dd  48897c2420           mov      qword ptr [rsp + 0x20], rdi
0000000142cf24e2  8d0c40               lea      ecx, [rax + rax*2]
0000000142cf24e5  c1e103               shl      ecx, 3
0000000142cf24e8  e8f3b9fbff           call     0x142cadee0
0000000142cf24ed  eb22                 jmp      0x142cf2511
0000000142cf24ef  418bd2               mov      edx, r10d
0000000142cf24f2  498bcf               mov      rcx, r15
0000000142cf24f5  e8e6bbffff           call     0x142cee0e0
0000000142cf24fa  49890424             mov      qword ptr [r12], rax
0000000142cf24fe  498bcf               mov      rcx, r15
0000000142cf2501  418b442418           mov      eax, dword ptr [r12 + 0x18]
0000000142cf2506  8d1440               lea      edx, [rax + rax*2]
0000000142cf2509  c1e203               shl      edx, 3
0000000142cf250c  e8cfbbffff           call     0x142cee0e0
0000000142cf2511  488bd3               mov      rdx, rbx
0000000142cf2514  4989442410           mov      qword ptr [r12 + 0x10], rax
0000000142cf2519  488d4dd7             lea      rcx, [rbp - 0x29]
0000000142cf251d  e83edeffff           call     0x142cf0360
0000000142cf2522  4889b424e0000000     mov      qword ptr [rsp + 0xe0], rsi
0000000142cf252a  4c8d3dcfda30fd       lea      r15, [rip - 0x2cf2531]
0000000142cf2531  4c89b424a0000000     mov      qword ptr [rsp + 0xa0], r14
0000000142cf2539  0f1f8000000000       nop      dword ptr [rax]
0000000142cf2540  48634523             movsxd   rax, dword ptr [rbp + 0x23]
0000000142cf2544  3b4507               cmp      eax, dword ptr [rbp + 7]
0000000142cf2547  0f8d71030000         jge      0x142cf28be
0000000142cf254d  ff4523               inc      dword ptr [rbp + 0x23]
0000000142cf2550  488bc8               mov      rcx, rax
0000000142cf2553  488b45ef             mov      rax, qword ptr [rbp - 0x11]
0000000142cf2557  4c8b34c8             mov      r14, qword ptr [rax + rcx*8]
0000000142cf255b  49634628             movsxd   rax, dword ptr [r14 + 0x28]
0000000142cf255f  83f805               cmp      eax, 5
0000000142cf2562  77dc                 ja       0x142cf2540
0000000142cf2564  418b8c87e82acf02     mov      ecx, dword ptr [r15 + rax*4 + 0x2cf2ae8]
0000000142cf256c  4903cf               add      rcx, r15
0000000142cf256f  ffe1                 jmp      rcx
0000000142cf2571  498b5620             mov      rdx, qword ptr [r14 + 0x20]
0000000142cf2575  488d4d27             lea      rcx, [rbp + 0x27]
0000000142cf2579  e852e2ffff           call     0x142cf07d0
0000000142cf257e  498b4620             mov      rax, qword ptr [r14 + 0x20]
0000000142cf2582  48894040             mov      qword ptr [rax + 0x40], rax
0000000142cf2586  ebb8                 jmp      0x142cf2540
0000000142cf2588  498b4620             mov      rax, qword ptr [r14 + 0x20]
0000000142cf258c  488b5828             mov      rbx, qword ptr [rax + 0x28]
0000000142cf2590  4c8b5b40             mov      r11, qword ptr [rbx + 0x40]
0000000142cf2594  498b4338             mov      rax, qword ptr [r11 + 0x38]
0000000142cf2598  83782805             cmp      dword ptr [rax + 0x28], 5
0000000142cf259c  0f8595000000         jne      0x142cf2637
0000000142cf25a2  4863550b             movsxd   rdx, dword ptr [rbp + 0xb]
0000000142cf25a6  4c8d1452             lea      r10, [rdx + rdx*2]
0000000142cf25aa  49c1e205             shl      r10, 5
0000000142cf25ae  4c0355df             add      r10, qword ptr [rbp - 0x21]
0000000142cf25b2  ffc2                 inc      edx
0000000142cf25b4  4863c2               movsxd   rax, edx
0000000142cf25b7  4c8d0c40             lea      r9, [rax + rax*2]
0000000142cf25bb  8d4201               lea      eax, [rdx + 1]
0000000142cf25be  49c1e105             shl      r9, 5
0000000142cf25c2  4c034ddf             add      r9, qword ptr [rbp - 0x21]
0000000142cf25c6  89450b               mov      dword ptr [rbp + 0xb], eax
0000000142cf25c9  498b4338             mov      rax, qword ptr [r11 + 0x38]
0000000142cf25cd  4d892a               mov      qword ptr [r10], r13
0000000142cf25d0  4d896a08             mov      qword ptr [r10 + 8], r13
0000000142cf25d4  4d896a10             mov      qword ptr [r10 + 0x10], r13
0000000142cf25d8  45896a18             mov      dword ptr [r10 + 0x18], r13d
0000000142cf25dc  4d8929               mov      qword ptr [r9], r13
0000000142cf25df  4d896908             mov      qword ptr [r9 + 8], r13
0000000142cf25e3  4d896910             mov      qword ptr [r9 + 0x10], r13
0000000142cf25e7  45896918             mov      dword ptr [r9 + 0x18], r13d
0000000142cf25eb  4d896a40             mov      qword ptr [r10 + 0x40], r13
0000000142cf25ef  4d896940             mov      qword ptr [r9 + 0x40], r13
0000000142cf25f3  4d897238             mov      qword ptr [r10 + 0x38], r14
0000000142cf25f7  49894138             mov      qword ptr [r9 + 0x38], rax
0000000142cf25fb  4d896a48             mov      qword ptr [r10 + 0x48], r13
0000000142cf25ff  4d896948             mov      qword ptr [r9 + 0x48], r13
0000000142cf2603  4d894a20             mov      qword ptr [r10 + 0x20], r9
0000000142cf2607  4d895120             mov      qword ptr [r9 + 0x20], r10
0000000142cf260b  4d8b4620             mov      r8, qword ptr [r14 + 0x20]
0000000142cf260f  498b4b28             mov      rcx, qword ptr [r11 + 0x28]
0000000142cf2613  498b4028             mov      rax, qword ptr [r8 + 0x28]
0000000142cf2617  4d895a30             mov      qword ptr [r10 + 0x30], r11
0000000142cf261b  4d895328             mov      qword ptr [r11 + 0x28], r10
0000000142cf261f  49894228             mov      qword ptr [r10 + 0x28], rax
0000000142cf2623  4c895030             mov      qword ptr [rax + 0x30], r10
0000000142cf2627  4d894130             mov      qword ptr [r9 + 0x30], r8
0000000142cf262b  4d894828             mov      qword ptr [r8 + 0x28], r9
0000000142cf262f  49894928             mov      qword ptr [r9 + 0x28], rcx
0000000142cf2633  4c894930             mov      qword ptr [rcx + 0x30], r9
0000000142cf2637  488bd3               mov      rdx, rbx
0000000142cf263a  488d4d27             lea      rcx, [rbp + 0x27]
0000000142cf263e  e87de6ffff           call     0x142cf0cc0
0000000142cf2643  e9f8feffff           jmp      0x142cf2540
0000000142cf2648  498b7620             mov      rsi, qword ptr [r14 + 0x20]
0000000142cf264c  488d4dd7             lea      rcx, [rbp - 0x29]
0000000142cf2650  498bd6               mov      rdx, r14
0000000142cf2653  e818d7ffff           call     0x142cefd70
0000000142cf2658  4c63450b             movsxd   r8, dword ptr [rbp + 0xb]
0000000142cf265c  488bf8               mov      rdi, rax
0000000142cf265f  4c8b5840             mov      r11, qword ptr [rax + 0x40]
0000000142cf2663  4b8d1c40             lea      rbx, [r8 + r8*2]
0000000142cf2667  48c1e305             shl      rbx, 5
0000000142cf266b  48035ddf             add      rbx, qword ptr [rbp - 0x21]
0000000142cf266f  41ffc0               inc      r8d
0000000142cf2672  4963c8               movsxd   rcx, r8d
0000000142cf2675  4c8d1449             lea      r10, [rcx + rcx*2]
0000000142cf2679  418d4801             lea      ecx, [r8 + 1]
0000000142cf267d  49c1e205             shl      r10, 5
0000000142cf2681  4c0355df             add      r10, qword ptr [rbp - 0x21]
0000000142cf2685  894d0b               mov      dword ptr [rbp + 0xb], ecx
0000000142cf2688  498b4338             mov      rax, qword ptr [r11 + 0x38]
0000000142cf268c  4c892b               mov      qword ptr [rbx], r13
0000000142cf268f  4c896b08             mov      qword ptr [rbx + 8], r13
0000000142cf2693  4c896b10             mov      qword ptr [rbx + 0x10], r13
0000000142cf2697  44896b18             mov      dword ptr [rbx + 0x18], r13d
0000000142cf269b  4d892a               mov      qword ptr [r10], r13
0000000142cf269e  4d896a08             mov      qword ptr [r10 + 8], r13
0000000142cf26a2  4d896a10             mov      qword ptr [r10 + 0x10], r13
0000000142cf26a6  45896a18             mov      dword ptr [r10 + 0x18], r13d
0000000142cf26aa  4c896b40             mov      qword ptr [rbx + 0x40], r13
0000000142cf26ae  4d896a40             mov      qword ptr [r10 + 0x40], r13
0000000142cf26b2  4c897338             mov      qword ptr [rbx + 0x38], r14
0000000142cf26b6  49894238             mov      qword ptr [r10 + 0x38], rax
0000000142cf26ba  4c896b48             mov      qword ptr [rbx + 0x48], r13
0000000142cf26be  4d896a48             mov      qword ptr [r10 + 0x48], r13
0000000142cf26c2  4c895320             mov      qword ptr [rbx + 0x20], r10
0000000142cf26c6  49895a20             mov      qword ptr [r10 + 0x20], rbx
0000000142cf26ca  498b5620             mov      rdx, qword ptr [r14 + 0x20]
0000000142cf26ce  498b4b28             mov      rcx, qword ptr [r11 + 0x28]
0000000142cf26d2  488b4228             mov      rax, qword ptr [rdx + 0x28]
0000000142cf26d6  4c895b30             mov      qword ptr [rbx + 0x30], r11
0000000142cf26da  49895b28             mov      qword ptr [r11 + 0x28], rbx
0000000142cf26de  48894328             mov      qword ptr [rbx + 0x28], rax
0000000142cf26e2  48895830             mov      qword ptr [rax + 0x30], rbx
0000000142cf26e6  49895230             mov      qword ptr [r10 + 0x30], rdx
0000000142cf26ea  4c895228             mov      qword ptr [rdx + 0x28], r10
0000000142cf26ee  488bd6               mov      rdx, rsi
0000000142cf26f1  49894a28             mov      qword ptr [r10 + 0x28], rcx
0000000142cf26f5  4c895130             mov      qword ptr [rcx + 0x30], r10
0000000142cf26f9  488d4d27             lea      rcx, [rbp + 0x27]
0000000142cf26fd  48895f40             mov      qword ptr [rdi + 0x40], rbx
0000000142cf2701  e8cae0ffff           call     0x142cf07d0
0000000142cf2706  48897640             mov      qword ptr [rsi + 0x40], rsi
0000000142cf270a  e931feffff           jmp      0x142cf2540
0000000142cf270f  498bd6               mov      rdx, r14
0000000142cf2712  488d4dd7             lea      rcx, [rbp - 0x29]
0000000142cf2716  e895daffff           call     0x142cf01b0
0000000142cf271b  e920feffff           jmp      0x142cf2540
0000000142cf2720  498b5e20             mov      rbx, qword ptr [r14 + 0x20]
0000000142cf2724  488b7b28             mov      rdi, qword ptr [rbx + 0x28]
0000000142cf2728  4c8b5f40             mov      r11, qword ptr [rdi + 0x40]
0000000142cf272c  498b4338             mov      rax, qword ptr [r11 + 0x38]
0000000142cf2730  83782805             cmp      dword ptr [rax + 0x28], 5
0000000142cf2734  0f8595000000         jne      0x142cf27cf
0000000142cf273a  4863550b             movsxd   rdx, dword ptr [rbp + 0xb]
0000000142cf273e  4c8d1452             lea      r10, [rdx + rdx*2]
0000000142cf2742  49c1e205             shl      r10, 5
0000000142cf2746  4c0355df             add      r10, qword ptr [rbp - 0x21]
0000000142cf274a  ffc2                 inc      edx
0000000142cf274c  4863c2               movsxd   rax, edx
0000000142cf274f  4c8d0c40             lea      r9, [rax + rax*2]
0000000142cf2753  8d4201               lea      eax, [rdx + 1]
0000000142cf2756  49c1e105             shl      r9, 5
0000000142cf275a  4c034ddf             add      r9, qword ptr [rbp - 0x21]
0000000142cf275e  89450b               mov      dword ptr [rbp + 0xb], eax
0000000142cf2761  498b4338             mov      rax, qword ptr [r11 + 0x38]
0000000142cf2765  4d892a               mov      qword ptr [r10], r13
0000000142cf2768  4d896a08             mov      qword ptr [r10 + 8], r13
0000000142cf276c  4d896a10             mov      qword ptr [r10 + 0x10], r13
0000000142cf2770  45896a18             mov      dword ptr [r10 + 0x18], r13d
0000000142cf2774  4d8929               mov      qword ptr [r9], r13
0000000142cf2777  4d896908             mov      qword ptr [r9 + 8], r13
0000000142cf277b  4d896910             mov      qword ptr [r9 + 0x10], r13
0000000142cf277f  45896918             mov      dword ptr [r9 + 0x18], r13d
0000000142cf2783  4d896a40             mov      qword ptr [r10 + 0x40], r13
0000000142cf2787  4d896940             mov      qword ptr [r9 + 0x40], r13
0000000142cf278b  4d897238             mov      qword ptr [r10 + 0x38], r14
0000000142cf278f  49894138             mov      qword ptr [r9 + 0x38], rax
0000000142cf2793  4d896a48             mov      qword ptr [r10 + 0x48], r13
0000000142cf2797  4d896948             mov      qword ptr [r9 + 0x48], r13
0000000142cf279b  4d894a20             mov      qword ptr [r10 + 0x20], r9
0000000142cf279f  4d895120             mov      qword ptr [r9 + 0x20], r10
0000000142cf27a3  4d8b4620             mov      r8, qword ptr [r14 + 0x20]
0000000142cf27a7  498b4b28             mov      rcx, qword ptr [r11 + 0x28]
0000000142cf27ab  498b4028             mov      rax, qword ptr [r8 + 0x28]
0000000142cf27af  4d895a30             mov      qword ptr [r10 + 0x30], r11
0000000142cf27b3  4d895328             mov      qword ptr [r11 + 0x28], r10
0000000142cf27b7  49894228             mov      qword ptr [r10 + 0x28], rax
0000000142cf27bb  4c895030             mov      qword ptr [rax + 0x30], r10
0000000142cf27bf  4d894130             mov      qword ptr [r9 + 0x30], r8
0000000142cf27c3  4d894828             mov      qword ptr [r8 + 0x28], r9
0000000142cf27c7  49894928             mov      qword ptr [r9 + 0x28], rcx
0000000142cf27cb  4c894930             mov      qword ptr [rcx + 0x30], r9
0000000142cf27cf  488bd7               mov      rdx, rdi
0000000142cf27d2  488d4d27             lea      rcx, [rbp + 0x27]
0000000142cf27d6  e8e5e4ffff           call     0x142cf0cc0
0000000142cf27db  488bd3               mov      rdx, rbx
0000000142cf27de  488d4d27             lea      rcx, [rbp + 0x27]
0000000142cf27e2  e8e9dfffff           call     0x142cf07d0
0000000142cf27e7  48895b40             mov      qword ptr [rbx + 0x40], rbx
0000000142cf27eb  e950fdffff           jmp      0x142cf2540
0000000142cf27f0  498bd6               mov      rdx, r14
0000000142cf27f3  488d4dd7             lea      rcx, [rbp - 0x29]
0000000142cf27f7  e874d5ffff           call     0x142cefd70
0000000142cf27fc  488bd8               mov      rbx, rax
0000000142cf27ff  4c8b5840             mov      r11, qword ptr [rax + 0x40]
0000000142cf2803  498b4b38             mov      rcx, qword ptr [r11 + 0x38]
0000000142cf2807  83792805             cmp      dword ptr [rcx + 0x28], 5
0000000142cf280b  0f85a0000000         jne      0x142cf28b1
0000000142cf2811  4c63450b             movsxd   r8, dword ptr [rbp + 0xb]
0000000142cf2815  418d5001             lea      edx, [r8 + 1]
0000000142cf2819  4863c2               movsxd   rax, edx
0000000142cf281c  4f8d1440             lea      r10, [r8 + r8*2]
0000000142cf2820  49c1e205             shl      r10, 5
0000000142cf2824  4c0355df             add      r10, qword ptr [rbp - 0x21]
0000000142cf2828  4c8d0440             lea      r8, [rax + rax*2]
0000000142cf282c  8d4201               lea      eax, [rdx + 1]
0000000142cf282f  49c1e005             shl      r8, 5
0000000142cf2833  4c0345df             add      r8, qword ptr [rbp - 0x21]
0000000142cf2837  89450b               mov      dword ptr [rbp + 0xb], eax
0000000142cf283a  498b4338             mov      rax, qword ptr [r11 + 0x38]
0000000142cf283e  4d892a               mov      qword ptr [r10], r13
0000000142cf2841  4d896a08             mov      qword ptr [r10 + 8], r13
0000000142cf2845  4d896a10             mov      qword ptr [r10 + 0x10], r13
0000000142cf2849  45896a18             mov      dword ptr [r10 + 0x18], r13d
0000000142cf284d  4d8928               mov      qword ptr [r8], r13
0000000142cf2850  4d896808             mov      qword ptr [r8 + 8], r13
0000000142cf2854  4d896810             mov      qword ptr [r8 + 0x10], r13
0000000142cf2858  45896818             mov      dword ptr [r8 + 0x18], r13d
0000000142cf285c  4d896a40             mov      qword ptr [r10 + 0x40], r13
0000000142cf2860  4d896840             mov      qword ptr [r8 + 0x40], r13
0000000142cf2864  4d897238             mov      qword ptr [r10 + 0x38], r14
0000000142cf2868  49894038             mov      qword ptr [r8 + 0x38], rax
0000000142cf286c  4d896a48             mov      qword ptr [r10 + 0x48], r13
0000000142cf2870  4d896848             mov      qword ptr [r8 + 0x48], r13
0000000142cf2874  4d894220             mov      qword ptr [r10 + 0x20], r8
0000000142cf2878  4d895020             mov      qword ptr [r8 + 0x20], r10
0000000142cf287c  498b5620             mov      rdx, qword ptr [r14 + 0x20]
0000000142cf2880  498b4b28             mov      rcx, qword ptr [r11 + 0x28]
0000000142cf2884  488b4228             mov      rax, qword ptr [rdx + 0x28]
0000000142cf2888  4d895a30             mov      qword ptr [r10 + 0x30], r11
0000000142cf288c  4d895328             mov      qword ptr [r11 + 0x28], r10
0000000142cf2890  49894228             mov      qword ptr [r10 + 0x28], rax
0000000142cf2894  4c895030             mov      qword ptr [rax + 0x30], r10
0000000142cf2898  49895030             mov      qword ptr [r8 + 0x30], rdx
0000000142cf289c  4c894228             mov      qword ptr [rdx + 0x28], r8
0000000142cf28a0  49894828             mov      qword ptr [r8 + 0x28], rcx
0000000142cf28a4  4c894130             mov      qword ptr [rcx + 0x30], r8
0000000142cf28a8  4c895340             mov      qword ptr [rbx + 0x40], r10
0000000142cf28ac  e98ffcffff           jmp      0x142cf2540
0000000142cf28b1  498b4620             mov      rax, qword ptr [r14 + 0x20]
0000000142cf28b5  48894340             mov      qword ptr [rbx + 0x40], rax
0000000142cf28b9  e982fcffff           jmp      0x142cf2540
0000000142cf28be  8b450b               mov      eax, dword ptr [rbp + 0xb]
0000000142cf28c1  418bd5               mov      edx, r13d
0000000142cf28c4  4c8bb424a0000000     mov      r14, qword ptr [rsp + 0xa0]
0000000142cf28cc  488bb424e0000000     mov      rsi, qword ptr [rsp + 0xe0]
0000000142cf28d4  4c8b7d67             mov      r15, qword ptr [rbp + 0x67]
0000000142cf28d8  85c0                 test     eax, eax
0000000142cf28da  7e1a                 jle      0x142cf28f6
0000000142cf28dc  498bcd               mov      rcx, r13
0000000142cf28df  90                   nop      
0000000142cf28e0  488b45df             mov      rax, qword ptr [rbp - 0x21]
0000000142cf28e4  488d4960             lea      rcx, [rcx + 0x60]
0000000142cf28e8  ffc2                 inc      edx
0000000142cf28ea  4c896c01e0           mov      qword ptr [rcx + rax - 0x20], r13
0000000142cf28ef  8b450b               mov      eax, dword ptr [rbp + 0xb]
0000000142cf28f2  3bd0                 cmp      edx, eax
0000000142cf28f4  7cea                 jl       0x142cf28e0
0000000142cf28f6  458bcd               mov      r9d, r13d
0000000142cf28f9  85c0                 test     eax, eax
0000000142cf28fb  7e5b                 jle      0x142cf2958
0000000142cf28fd  488b55df             mov      rdx, qword ptr [rbp - 0x21]
0000000142cf2901  4d8bd5               mov      r10, r13
0000000142cf2904  4d396c1240           cmp      qword ptr [r10 + rdx + 0x40], r13
0000000142cf2909  7541                 jne      0x142cf294c
0000000142cf290b  48634d13             movsxd   rcx, dword ptr [rbp + 0x13]
0000000142cf290f  4963c1               movsxd   rax, r9d
0000000142cf2912  4c8d0440             lea      r8, [rax + rax*2]
0000000142cf2916  488b45ff             mov      rax, qword ptr [rbp - 1]
0000000142cf291a  49c1e005             shl      r8, 5
0000000142cf291e  4903d0               add      rdx, r8
0000000142cf2921  488914c8             mov      qword ptr [rax + rcx*8], rdx
0000000142cf2925  ff4513               inc      dword ptr [rbp + 0x13]
0000000142cf2928  488b45df             mov      rax, qword ptr [rbp - 0x21]
0000000142cf292c  4903c0               add      rax, r8
0000000142cf292f  90                   nop      
0000000142cf2930  488b4de7             mov      rcx, qword ptr [rbp - 0x19]
0000000142cf2934  48894840             mov      qword ptr [rax + 0x40], rcx
0000000142cf2938  488b55df             mov      rdx, qword ptr [rbp - 0x21]
0000000142cf293c  488b4030             mov      rax, qword ptr [rax + 0x30]
0000000142cf2940  498d0c10             lea      rcx, [r8 + rdx]
0000000142cf2944  483bc1               cmp      rax, rcx
0000000142cf2947  75e7                 jne      0x142cf2930
0000000142cf2949  8b450b               mov      eax, dword ptr [rbp + 0xb]
0000000142cf294c  41ffc1               inc      r9d
0000000142cf294f  4983c260             add      r10, 0x60
0000000142cf2953  443bc8               cmp      r9d, eax
0000000142cf2956  7cac                 jl       0x142cf2904
0000000142cf2958  418bdd               mov      ebx, r13d
0000000142cf295b  44396d07             cmp      dword ptr [rbp + 7], r13d
0000000142cf295f  7e3f                 jle      0x142cf29a0
0000000142cf2961  498bfd               mov      rdi, r13
0000000142cf2964  0f1f4000             nop      dword ptr [rax]
0000000142cf2968  0f1f840000000000     nop      dword ptr [rax + rax]
0000000142cf2970  4863c3               movsxd   rax, ebx
0000000142cf2973  488d4dc7             lea      rcx, [rbp - 0x39]
0000000142cf2977  488d1440             lea      rdx, [rax + rax*2]
0000000142cf297b  48c1e204             shl      rdx, 4
0000000142cf297f  480355d7             add      rdx, qword ptr [rbp - 0x29]
0000000142cf2983  e888abffff           call     0x142ced510
0000000142cf2988  488b45d7             mov      rax, qword ptr [rbp - 0x29]
0000000142cf298c  488d7f30             lea      rdi, [rdi + 0x30]
0000000142cf2990  0f2845c7             movaps   xmm0, xmmword ptr [rbp - 0x39]
0000000142cf2994  ffc3                 inc      ebx
0000000142cf2996  0f114407d0           movups   xmmword ptr [rdi + rax - 0x30], xmm0
0000000142cf299b  3b5d07               cmp      ebx, dword ptr [rbp + 7]
0000000142cf299e  7cd0                 jl       0x142cf2970
0000000142cf29a0  418bdd               mov      ebx, r13d
0000000142cf29a3  488bbc24e8000000     mov      rdi, qword ptr [rsp + 0xe8]
0000000142cf29ab  44396d2f             cmp      dword ptr [rbp + 0x2f], r13d
0000000142cf29af  7523                 jne      0x142cf29d4
0000000142cf29b1  44396d13             cmp      dword ptr [rbp + 0x13], r13d
0000000142cf29b5  7e3b                 jle      0x142cf29f2
0000000142cf29b7  660f1f840000000000   nop      word ptr [rax + rax]
0000000142cf29c0  8bd3                 mov      edx, ebx
0000000142cf29c2  488d4dd7             lea      rcx, [rbp - 0x29]
0000000142cf29c6  e825ceffff           call     0x142cef7f0
0000000142cf29cb  ffc3                 inc      ebx
0000000142cf29cd  3b5d13               cmp      ebx, dword ptr [rbp + 0x13]
0000000142cf29d0  7cee                 jl       0x142cf29c0
0000000142cf29d2  eb1e                 jmp      0x142cf29f2
0000000142cf29d4  44396d13             cmp      dword ptr [rbp + 0x13], r13d
0000000142cf29d8  7e18                 jle      0x142cf29f2
0000000142cf29da  660f1f440000         nop      word ptr [rax + rax]
0000000142cf29e0  8bd3                 mov      edx, ebx
0000000142cf29e2  488d4dd7             lea      rcx, [rbp - 0x29]
0000000142cf29e6  e8f5c4ffff           call     0x142ceeee0
0000000142cf29eb  ffc3                 inc      ebx
0000000142cf29ed  3b5d13               cmp      ebx, dword ptr [rbp + 0x13]
0000000142cf29f0  7cee                 jl       0x142cf29e0
0000000142cf29f2  498bd4               mov      rdx, r12
0000000142cf29f5  488d4dd7             lea      rcx, [rbp - 0x29]
0000000142cf29f9  e8e2e0ffff           call     0x142cf0ae0
0000000142cf29fe  488b5d27             mov      rbx, qword ptr [rbp + 0x27]
0000000142cf2a02  4c8ba424b0000000     mov      r12, qword ptr [rsp + 0xb0]
0000000142cf2a0a  4885db               test     rbx, rbx
0000000142cf2a0d  7429                 je       0x142cf2a38
0000000142cf2a0f  488b5308             mov      rdx, qword ptr [rbx + 8]
0000000142cf2a13  488d4d27             lea      rcx, [rbp + 0x27]
0000000142cf2a17  e814c4ffff           call     0x142ceee30
0000000142cf2a1c  488b5310             mov      rdx, qword ptr [rbx + 0x10]
0000000142cf2a20  488d4d27             lea      rcx, [rbp + 0x27]
0000000142cf2a24  e807c4ffff           call     0x142ceee30
0000000142cf2a29  4c892b               mov      qword ptr [rbx], r13
0000000142cf2a2c  4c896b08             mov      qword ptr [rbx + 8], r13
0000000142cf2a30  4c896b10             mov      qword ptr [rbx + 0x10], r13
0000000142cf2a34  44896b18             mov      dword ptr [rbx + 0x18], r13d
0000000142cf2a38  488b9c24d8000000     mov      rbx, qword ptr [rsp + 0xd8]
0000000142cf2a40  4c896d27             mov      qword ptr [rbp + 0x27], r13
0000000142cf2a44  4c8bac24a8000000     mov      r13, qword ptr [rsp + 0xa8]
0000000142cf2a4c  4d85ff               test     r15, r15
0000000142cf2a4f  7541                 jne      0x142cf2a92
0000000142cf2a51  488b4dd7             mov      rcx, qword ptr [rbp - 0x29]
0000000142cf2a55  e8a6b4fbff           call     0x142cadf00
0000000142cf2a5a  488b4ddf             mov      rcx, qword ptr [rbp - 0x21]
0000000142cf2a5e  e89db4fbff           call     0x142cadf00
0000000142cf2a63  488b4de7             mov      rcx, qword ptr [rbp - 0x19]
0000000142cf2a67  e894b4fbff           call     0x142cadf00
0000000142cf2a6c  488b4def             mov      rcx, qword ptr [rbp - 0x11]
0000000142cf2a70  e88bb4fbff           call     0x142cadf00
0000000142cf2a75  488b4df7             mov      rcx, qword ptr [rbp - 9]
0000000142cf2a79  e882b4fbff           call     0x142cadf00
0000000142cf2a7e  488b4dff             mov      rcx, qword ptr [rbp - 1]
0000000142cf2a82  e879b4fbff           call     0x142cadf00
0000000142cf2a87  4881c4b8000000       add      rsp, 0xb8
0000000142cf2a8e  415f                 pop      r15
0000000142cf2a90  5d                   pop      rbp
0000000142cf2a91  c3                   ret      
0000000142cf2a92  488b55ff             mov      rdx, qword ptr [rbp - 1]
0000000142cf2a96  498bcf               mov      rcx, r15
0000000142cf2a99  e862b8ffff           call     0x142cee300
0000000142cf2a9e  488b55f7             mov      rdx, qword ptr [rbp - 9]
0000000142cf2aa2  498bcf               mov      rcx, r15
0000000142cf2aa5  e856b8ffff           call     0x142cee300
0000000142cf2aaa  488b55ef             mov      rdx, qword ptr [rbp - 0x11]
0000000142cf2aae  498bcf               mov      rcx, r15
0000000142cf2ab1  e84ab8ffff           call     0x142cee300
0000000142cf2ab6  488b55e7             mov      rdx, qword ptr [rbp - 0x19]
0000000142cf2aba  498bcf               mov      rcx, r15
0000000142cf2abd  e83eb8ffff           call     0x142cee300
0000000142cf2ac2  488b55df             mov      rdx, qword ptr [rbp - 0x21]
0000000142cf2ac6  498bcf               mov      rcx, r15
0000000142cf2ac9  e832b8ffff           call     0x142cee300
0000000142cf2ace  488b55d7             mov      rdx, qword ptr [rbp - 0x29]
0000000142cf2ad2  498bcf               mov      rcx, r15
0000000142cf2ad5  e826b8ffff           call     0x142cee300
0000000142cf2ada  4881c4b8000000       add      rsp, 0xb8
0000000142cf2ae1  415f                 pop      r15
0000000142cf2ae3  5d                   pop      rbp
0000000142cf2ae4  c3                   ret      
0000000142cf2ae5  0f1f00               nop      dword ptr [rax]
0000000142cf2ae8  7125                 jno      0x142cf2b0f
0000000142cf2aea  cf                   iretd    
0000000142cf2aeb  028825cf0220         add      cl, byte ptr [rax + 0x2002cf25]
0000000142cf2af1  27                   .byte    0x27
0000000142cf2af2  cf                   iretd    
0000000142cf2af3  02f0                 add      dh, al
0000000142cf2af5  27                   .byte    0x27
0000000142cf2af6  cf                   iretd    
0000000142cf2af7  024826               add      cl, byte ptr [rax + 0x26]
0000000142cf2afa  cf                   iretd    
0000000142cf2afb  020f                 add      cl, byte ptr [rdi]
0000000142cf2afd  27                   .byte    0x27
0000000142cf2afe  cf                   iretd    
0000000142cf2aff  02                   .byte    0x02
