; 0x142ce2510..0x142ce3e7e linear .pdata disassembly
0000000142ce2510  4055                 push     rbp
0000000142ce2512  53                   push     rbx
0000000142ce2513  4157                 push     r15
0000000142ce2515  488dac2410ffffff     lea      rbp, [rsp - 0xf0]
0000000142ce251d  4881ecf0010000       sub      rsp, 0x1f0
0000000142ce2524  8b4208               mov      eax, dword ptr [rdx + 8]
0000000142ce2527  4c8bfa               mov      r15, rdx
0000000142ce252a  488bd9               mov      rbx, rcx
0000000142ce252d  85c0                 test     eax, eax
0000000142ce252f  750c                 jne      0x142ce253d
0000000142ce2531  4881c4f0010000       add      rsp, 0x1f0
0000000142ce2538  415f                 pop      r15
0000000142ce253a  5b                   pop      rbx
0000000142ce253b  5d                   pop      rbp
0000000142ce253c  c3                   ret      
0000000142ce253d  f30f1005f32b2a00     movss    xmm0, dword ptr [rip + 0x2a2bf3]
0000000142ce2545  0f280df4ec5b01       movaps   xmm1, xmmword ptr [rip + 0x15becf4]
0000000142ce254c  8b4a48               mov      ecx, dword ptr [rdx + 0x48]
0000000142ce254f  4889b42420020000     mov      qword ptr [rsp + 0x220], rsi
0000000142ce2557  4889bc24e8010000     mov      qword ptr [rsp + 0x1e8], rdi
0000000142ce255f  488b7a40             mov      rdi, qword ptr [rdx + 0x40]
0000000142ce2563  4c89a424e0010000     mov      qword ptr [rsp + 0x1e0], r12
0000000142ce256b  4c89b424d0010000     mov      qword ptr [rsp + 0x1d0], r14
0000000142ce2573  4533f6               xor      r14d, r14d
0000000142ce2576  0f29b424c0010000     movaps   xmmword ptr [rsp + 0x1c0], xmm6
0000000142ce257e  0f29bc24b0010000     movaps   xmmword ptr [rsp + 0x1b0], xmm7
0000000142ce2586  f30f103d36722a00     movss    xmm7, dword ptr [rip + 0x2a7236]
0000000142ce258e  440f298424a0010000   movaps   xmmword ptr [rsp + 0x1a0], xmm8
0000000142ce2597  440f104230           movups   xmm8, xmmword ptr [rdx + 0x30]
0000000142ce259c  c745b40000803f       mov      dword ptr [rbp - 0x4c], 0x3f800000
0000000142ce25a3  440f298c2490010000   movaps   xmmword ptr [rsp + 0x190], xmm9
0000000142ce25ac  440f29942480010000   movaps   xmmword ptr [rsp + 0x180], xmm10
0000000142ce25b5  440f299c2470010000   movaps   xmmword ptr [rsp + 0x170], xmm11
0000000142ce25be  440f29a42460010000   movaps   xmmword ptr [rsp + 0x160], xmm12
0000000142ce25c7  440f106210           movups   xmm12, xmmword ptr [rdx + 0x10]
0000000142ce25cc  4c8975f8             mov      qword ptr [rbp - 8], r14
0000000142ce25d0  440f29ac2450010000   movaps   xmmword ptr [rsp + 0x150], xmm13
0000000142ce25d9  440f106a20           movups   xmm13, xmmword ptr [rdx + 0x20]
0000000142ce25de  44897500             mov      dword ptr [rbp], r14d
0000000142ce25e2  f30f1144243c         movss    dword ptr [rsp + 0x3c], xmm0
0000000142ce25e8  f30f11451c           movss    dword ptr [rbp + 0x1c], xmm0
0000000142ce25ed  f30f114520           movss    dword ptr [rbp + 0x20], xmm0
0000000142ce25f2  f30f1002             movss    xmm0, dword ptr [rdx]
0000000142ce25f6  99                   cdq      
0000000142ce25f7  2bc2                 sub      eax, edx
0000000142ce25f9  440f29b42440010000   movaps   xmmword ptr [rsp + 0x140], xmm14
0000000142ce2602  d1f8                 sar      eax, 1
0000000142ce2604  0f2fc7               comiss   xmm0, xmm7
0000000142ce2607  4c897508             mov      qword ptr [rbp + 8], r14
0000000142ce260b  448be0               mov      r12d, eax
0000000142ce260e  44897510             mov      dword ptr [rbp + 0x10], r14d
0000000142ce2612  44887518             mov      byte ptr [rbp + 0x18], r14b
0000000142ce2616  44887524             mov      byte ptr [rbp + 0x24], r14b
0000000142ce261a  48897c2450           mov      qword ptr [rsp + 0x50], rdi
0000000142ce261f  48897df0             mov      qword ptr [rbp - 0x10], rdi
0000000142ce2623  894d14               mov      dword ptr [rbp + 0x14], ecx
0000000142ce2626  440f5fc1             maxps    xmm8, xmm1
0000000142ce262a  440f29bc2430010000   movaps   xmmword ptr [rsp + 0x130], xmm15
0000000142ce2633  f3440f103da8842900   movss    xmm15, dword ptr [rip + 0x2984a8]
0000000142ce263c  f30f1145b0           movss    dword ptr [rbp - 0x50], xmm0
0000000142ce2641  440f2965c0           movaps   xmmword ptr [rbp - 0x40], xmm12
0000000142ce2646  440f296dd0           movaps   xmmword ptr [rbp - 0x30], xmm13
0000000142ce264b  0f294c2470           movaps   xmmword ptr [rsp + 0x70], xmm1
0000000142ce2650  440f2945e0           movaps   xmmword ptr [rbp - 0x20], xmm8
0000000142ce2655  720b                 jb       0x142ce2662
0000000142ce2657  0f28f8               movaps   xmm7, xmm0
0000000142ce265a  f30f5d3db2dd5900     minss    xmm7, dword ptr [rip + 0x59ddb2]
0000000142ce2662  450f28cf             movaps   xmm9, xmm15
0000000142ce2666  f30f11bb40030000     movss    dword ptr [rbx + 0x340], xmm7
0000000142ce266e  f3440f5ecf           divss    xmm9, xmm7
0000000142ce2673  488d8ba8020000       lea      rcx, [rbx + 0x2a8]
0000000142ce267a  c74424300000803f     mov      dword ptr [rsp + 0x30], 0x3f800000
0000000142ce2682  450f57d2             xorps    xmm10, xmm10
0000000142ce2686  f3440f118b44030000   movss    dword ptr [rbx + 0x344], xmm9
0000000142ce268f  f30f1001             movss    xmm0, dword ptr [rcx]
0000000142ce2693  410f2fc2             comiss   xmm0, xmm10
0000000142ce2697  7305                 jae      0x142ce269e
0000000142ce2699  0f57c9               xorps    xmm1, xmm1
0000000142ce269c  eb11                 jmp      0x142ce26af
0000000142ce269e  410f2fc7             comiss   xmm0, xmm15
0000000142ce26a2  488d442430           lea      rax, [rsp + 0x30]
0000000142ce26a7  480f46c1             cmovbe   rax, rcx
0000000142ce26ab  f30f1008             movss    xmm1, dword ptr [rax]
0000000142ce26af  488d8bb0020000       lea      rcx, [rbx + 0x2b0]
0000000142ce26b6  c74424300000803f     mov      dword ptr [rsp + 0x30], 0x3f800000
0000000142ce26be  f30f1001             movss    xmm0, dword ptr [rcx]
0000000142ce26c2  410f2fc2             comiss   xmm0, xmm10
0000000142ce26c6  7306                 jae      0x142ce26ce
0000000142ce26c8  450f57db             xorps    xmm11, xmm11
0000000142ce26cc  eb12                 jmp      0x142ce26e0
0000000142ce26ce  410f2fc7             comiss   xmm0, xmm15
0000000142ce26d2  488d442430           lea      rax, [rsp + 0x30]
0000000142ce26d7  480f46c1             cmovbe   rax, rcx
0000000142ce26db  f3440f1018           movss    xmm11, dword ptr [rax]
0000000142ce26e0  488d8ba4020000       lea      rcx, [rbx + 0x2a4]
0000000142ce26e7  c74424300000803f     mov      dword ptr [rsp + 0x30], 0x3f800000
0000000142ce26ef  f30f1001             movss    xmm0, dword ptr [rcx]
0000000142ce26f3  410f2fc2             comiss   xmm0, xmm10
0000000142ce26f7  7309                 jae      0x142ce2702
0000000142ce26f9  f3440f11542438       movss    dword ptr [rsp + 0x38], xmm10
0000000142ce2700  eb17                 jmp      0x142ce2719
0000000142ce2702  410f2fc7             comiss   xmm0, xmm15
0000000142ce2706  488d442430           lea      rax, [rsp + 0x30]
0000000142ce270b  480f46c1             cmovbe   rax, rcx
0000000142ce270f  f30f1000             movss    xmm0, dword ptr [rax]
0000000142ce2713  f30f11442438         movss    dword ptr [rsp + 0x38], xmm0
0000000142ce2719  488d8ba0020000       lea      rcx, [rbx + 0x2a0]
0000000142ce2720  c74424300000803f     mov      dword ptr [rsp + 0x30], 0x3f800000
0000000142ce2728  f30f1001             movss    xmm0, dword ptr [rcx]
0000000142ce272c  410f2fc2             comiss   xmm0, xmm10
0000000142ce2730  7309                 jae      0x142ce273b
0000000142ce2732  f3440f11542430       movss    dword ptr [rsp + 0x30], xmm10
0000000142ce2739  eb17                 jmp      0x142ce2752
0000000142ce273b  410f2fc7             comiss   xmm0, xmm15
0000000142ce273f  488d442430           lea      rax, [rsp + 0x30]
0000000142ce2744  480f46c1             cmovbe   rax, rcx
0000000142ce2748  f30f1000             movss    xmm0, dword ptr [rax]
0000000142ce274c  f30f11442430         movss    dword ptr [rsp + 0x30], xmm0
0000000142ce2752  488d8bd8020000       lea      rcx, [rbx + 0x2d8]
0000000142ce2759  c74424340000803f     mov      dword ptr [rsp + 0x34], 0x3f800000
0000000142ce2761  f30f1001             movss    xmm0, dword ptr [rcx]
0000000142ce2765  410f2fc2             comiss   xmm0, xmm10
0000000142ce2769  7306                 jae      0x142ce2771
0000000142ce276b  450f57f6             xorps    xmm14, xmm14
0000000142ce276f  eb12                 jmp      0x142ce2783
0000000142ce2771  410f2fc7             comiss   xmm0, xmm15
0000000142ce2775  488d442434           lea      rax, [rsp + 0x34]
0000000142ce277a  480f46c1             cmovbe   rax, rcx
0000000142ce277e  f3440f1030           movss    xmm14, dword ptr [rax]
0000000142ce2783  0f28f7               movaps   xmm6, xmm7
0000000142ce2786  410f28c7             movaps   xmm0, xmm15
0000000142ce278a  f30f5eb3f0020000     divss    xmm6, dword ptr [rbx + 0x2f0]
0000000142ce2792  f30f5cc1             subss    xmm0, xmm1
0000000142ce2796  0f28ce               movaps   xmm1, xmm6
0000000142ce2799  e862c29eff           call     0x1426cea00
0000000142ce279e  410f28cf             movaps   xmm1, xmm15
0000000142ce27a2  f30f5cc8             subss    xmm1, xmm0
0000000142ce27a6  410f28c7             movaps   xmm0, xmm15
0000000142ce27aa  f3410f5cc3           subss    xmm0, xmm11
0000000142ce27af  f30f114c2440         movss    dword ptr [rsp + 0x40], xmm1
0000000142ce27b5  0f28ce               movaps   xmm1, xmm6
0000000142ce27b8  e843c29eff           call     0x1426cea00
0000000142ce27bd  450f28df             movaps   xmm11, xmm15
0000000142ce27c1  0f28ce               movaps   xmm1, xmm6
0000000142ce27c4  f3440f5cd8           subss    xmm11, xmm0
0000000142ce27c9  410f28c7             movaps   xmm0, xmm15
0000000142ce27cd  f30f5c442438         subss    xmm0, dword ptr [rsp + 0x38]
0000000142ce27d3  f3440f115c2434       movss    dword ptr [rsp + 0x34], xmm11
0000000142ce27da  e821c29eff           call     0x1426cea00
0000000142ce27df  410f28cf             movaps   xmm1, xmm15
0000000142ce27e3  f30f5cc8             subss    xmm1, xmm0
0000000142ce27e7  410f28c7             movaps   xmm0, xmm15
0000000142ce27eb  f30f5c442430         subss    xmm0, dword ptr [rsp + 0x30]
0000000142ce27f1  f30f114c2444         movss    dword ptr [rsp + 0x44], xmm1
0000000142ce27f7  0f28ce               movaps   xmm1, xmm6
0000000142ce27fa  e801c29eff           call     0x1426cea00
0000000142ce27ff  410f28cf             movaps   xmm1, xmm15
0000000142ce2803  f30f5cc8             subss    xmm1, xmm0
0000000142ce2807  410f28c7             movaps   xmm0, xmm15
0000000142ce280b  f3410f5cc6           subss    xmm0, xmm14
0000000142ce2810  f30f114c2448         movss    dword ptr [rsp + 0x48], xmm1
0000000142ce2816  0f28ce               movaps   xmm1, xmm6
0000000142ce2819  e8e2c19eff           call     0x1426cea00
0000000142ce281e  0f28f7               movaps   xmm6, xmm7
0000000142ce2821  410f28cf             movaps   xmm1, xmm15
0000000142ce2825  f3410f597f04         mulss    xmm7, dword ptr [r15 + 4]
0000000142ce282b  f30f5cc8             subss    xmm1, xmm0
0000000142ce282f  410f28c1             movaps   xmm0, xmm9
0000000142ce2833  0fc6f600             shufps   xmm6, xmm6, 0
0000000142ce2837  0fc6c000             shufps   xmm0, xmm0, 0
0000000142ce283b  0f573d5eef2900       xorps    xmm7, xmmword ptr [rip + 0x29ef5e]
0000000142ce2842  0f294580             movaps   xmmword ptr [rbp - 0x80], xmm0
0000000142ce2846  0f28c7               movaps   xmm0, xmm7
0000000142ce2849  f30f114c244c         movss    dword ptr [rsp + 0x4c], xmm1
0000000142ce284f  0f297590             movaps   xmmword ptr [rbp - 0x70], xmm6
0000000142ce2853  e898ae9fff           call     0x1426dd6f0
0000000142ce2858  0f10a360020000       movups   xmm4, xmmword ptr [rbx + 0x260]
0000000142ce285f  0fc6c000             shufps   xmm0, xmm0, 0
0000000142ce2863  0f2945a0             movaps   xmmword ptr [rbp - 0x60], xmm0
0000000142ce2867  0f59e6               mulps    xmm4, xmm6
0000000142ce286a  440f11a3e0010000     movups   xmmword ptr [rbx + 0x1e0], xmm12
0000000142ce2872  440f11abf0010000     movups   xmmword ptr [rbx + 0x1f0], xmm13
0000000142ce287a  440f118300020000     movups   xmmword ptr [rbx + 0x200], xmm8
0000000142ce2882  0f109bf0010000       movups   xmm3, xmmword ptr [rbx + 0x1f0]
0000000142ce2889  0f28cc               movaps   xmm1, xmm4
0000000142ce288c  0f571dbde44200       xorps    xmm3, xmmword ptr [rip + 0x42e4bd]
0000000142ce2893  0fc6ccc9             shufps   xmm1, xmm4, 0xc9
0000000142ce2897  0f28d3               movaps   xmm2, xmm3
0000000142ce289a  0fc6d3c9             shufps   xmm2, xmm3, 0xc9
0000000142ce289e  0f59cb               mulps    xmm1, xmm3
0000000142ce28a1  0f28c2               movaps   xmm0, xmm2
0000000142ce28a4  0f59c4               mulps    xmm0, xmm4
0000000142ce28a7  440f11a3b0010000     movups   xmmword ptr [rbx + 0x1b0], xmm12
0000000142ce28af  440f11abc0010000     movups   xmmword ptr [rbx + 0x1c0], xmm13
0000000142ce28b7  0f5cc8               subps    xmm1, xmm0
0000000142ce28ba  0f28c3               movaps   xmm0, xmm3
0000000142ce28bd  0fc6c3ff             shufps   xmm0, xmm3, 0xff
0000000142ce28c1  0f59c4               mulps    xmm0, xmm4
0000000142ce28c4  440f1183d0010000     movups   xmmword ptr [rbx + 0x1d0], xmm8
0000000142ce28cc  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ce28d0  0f58c1               addps    xmm0, xmm1
0000000142ce28d3  440f28f0             movaps   xmm14, xmm0
0000000142ce28d7  440fc6f0c9           shufps   xmm14, xmm0, 0xc9
0000000142ce28dc  440f59f3             mulps    xmm14, xmm3
0000000142ce28e0  0f59c2               mulps    xmm0, xmm2
0000000142ce28e3  440f5cf0             subps    xmm14, xmm0
0000000142ce28e7  450fc6f6c9           shufps   xmm14, xmm14, 0xc9
0000000142ce28ec  450f58f6             addps    xmm14, xmm14
0000000142ce28f0  440f58f4             addps    xmm14, xmm4
0000000142ce28f4  440f29742460         movaps   xmmword ptr [rsp + 0x60], xmm14
0000000142ce28fa  458bc6               mov      r8d, r14d
0000000142ce28fd  66443bb3e4000000     cmp      r14w, word ptr [rbx + 0xe4]
0000000142ce2905  7d56                 jge      0x142ce295d
0000000142ce2907  498bd6               mov      rdx, r14
0000000142ce290a  660f1f440000         nop      word ptr [rax + rax]
0000000142ce2910  488b03               mov      rax, qword ptr [rbx]
0000000142ce2913  488d5210             lea      rdx, [rdx + 0x10]
0000000142ce2917  488b8b10010000       mov      rcx, qword ptr [rbx + 0x110]
0000000142ce291e  41ffc0               inc      r8d
0000000142ce2921  0f104402f0           movups   xmm0, xmmword ptr [rdx + rax - 0x10]
0000000142ce2926  0f11440af0           movups   xmmword ptr [rdx + rcx - 0x10], xmm0
0000000142ce292b  488b8328010000       mov      rax, qword ptr [rbx + 0x128]
0000000142ce2932  0f2805c7202a00       movaps   xmm0, xmmword ptr [rip + 0x2a20c7]
0000000142ce2939  0f114402f0           movups   xmmword ptr [rdx + rax - 0x10], xmm0
0000000142ce293e  488b8330010000       mov      rax, qword ptr [rbx + 0x130]
0000000142ce2945  0f2805b4202a00       movaps   xmm0, xmmword ptr [rip + 0x2a20b4]
0000000142ce294c  0f114402f0           movups   xmmword ptr [rdx + rax - 0x10], xmm0
0000000142ce2951  0fbf83e4000000       movsx    eax, word ptr [rbx + 0xe4]
0000000142ce2958  443bc0               cmp      r8d, eax
0000000142ce295b  7cb3                 jl       0x142ce2910
0000000142ce295d  458bce               mov      r9d, r14d
0000000142ce2960  66443bb3fc000000     cmp      r14w, word ptr [rbx + 0xfc]
0000000142ce2968  0f8def000000         jge      0x142ce2a5d
0000000142ce296e  4d8bc6               mov      r8, r14
0000000142ce2971  498bd6               mov      rdx, r14
0000000142ce2974  488b83c8000000       mov      rax, qword ptr [rbx + 0xc8]
0000000142ce297b  488d5230             lea      rdx, [rdx + 0x30]
0000000142ce297f  488b8b60010000       mov      rcx, qword ptr [rbx + 0x160]
0000000142ce2986  4d8d4040             lea      r8, [r8 + 0x40]
0000000142ce298a  41ffc1               inc      r9d
0000000142ce298d  0f104402d0           movups   xmm0, xmmword ptr [rdx + rax - 0x30]
0000000142ce2992  0f114411d0           movups   xmmword ptr [rcx + rdx - 0x30], xmm0
0000000142ce2997  0f104c02e0           movups   xmm1, xmmword ptr [rdx + rax - 0x20]
0000000142ce299c  0f114c11e0           movups   xmmword ptr [rcx + rdx - 0x20], xmm1
0000000142ce29a1  0f104402f0           movups   xmm0, xmmword ptr [rdx + rax - 0x10]
0000000142ce29a6  0f114411f0           movups   xmmword ptr [rcx + rdx - 0x10], xmm0
0000000142ce29ab  488b8360010000       mov      rax, qword ptr [rbx + 0x160]
0000000142ce29b2  488b8b68010000       mov      rcx, qword ptr [rbx + 0x168]
0000000142ce29b9  0f104410d0           movups   xmm0, xmmword ptr [rax + rdx - 0x30]
0000000142ce29be  0f11440ad0           movups   xmmword ptr [rdx + rcx - 0x30], xmm0
0000000142ce29c3  0f104c10e0           movups   xmm1, xmmword ptr [rax + rdx - 0x20]
0000000142ce29c8  0f114c0ae0           movups   xmmword ptr [rdx + rcx - 0x20], xmm1
0000000142ce29cd  0f104410f0           movups   xmm0, xmmword ptr [rax + rdx - 0x10]
0000000142ce29d2  0f11440af0           movups   xmmword ptr [rdx + rcx - 0x10], xmm0
0000000142ce29d7  488b8370010000       mov      rax, qword ptr [rbx + 0x170]
0000000142ce29de  0f28054b827b00       movaps   xmm0, xmmword ptr [rip + 0x7b824b]
0000000142ce29e5  420f114400c0         movups   xmmword ptr [rax + r8 - 0x40], xmm0
0000000142ce29eb  0f280d4e827b00       movaps   xmm1, xmmword ptr [rip + 0x7b824e]
0000000142ce29f2  420f114c00d0         movups   xmmword ptr [rax + r8 - 0x30], xmm1
0000000142ce29f8  0f280551827b00       movaps   xmm0, xmmword ptr [rip + 0x7b8251]
0000000142ce29ff  420f114400e0         movups   xmmword ptr [rax + r8 - 0x20], xmm0
0000000142ce2a05  0f280d54827b00       movaps   xmm1, xmmword ptr [rip + 0x7b8254]
0000000142ce2a0c  420f114c00f0         movups   xmmword ptr [rax + r8 - 0x10], xmm1
0000000142ce2a12  488b8378010000       mov      rax, qword ptr [rbx + 0x178]
0000000142ce2a19  0f280510827b00       movaps   xmm0, xmmword ptr [rip + 0x7b8210]
0000000142ce2a20  410f114400c0         movups   xmmword ptr [r8 + rax - 0x40], xmm0
0000000142ce2a26  0f280d13827b00       movaps   xmm1, xmmword ptr [rip + 0x7b8213]
0000000142ce2a2d  410f114c00d0         movups   xmmword ptr [r8 + rax - 0x30], xmm1
0000000142ce2a33  0f280516827b00       movaps   xmm0, xmmword ptr [rip + 0x7b8216]
0000000142ce2a3a  410f114400e0         movups   xmmword ptr [r8 + rax - 0x20], xmm0
0000000142ce2a40  0f280d19827b00       movaps   xmm1, xmmword ptr [rip + 0x7b8219]
0000000142ce2a47  410f114c00f0         movups   xmmword ptr [r8 + rax - 0x10], xmm1
0000000142ce2a4d  0fbf83fc000000       movsx    eax, word ptr [rbx + 0xfc]
0000000142ce2a54  443bc8               cmp      r9d, eax
0000000142ce2a57  0f8c17ffffff         jl       0x142ce2974
0000000142ce2a5d  418bf6               mov      esi, r14d
0000000142ce2a60  66440f6f0d77362a00   movdqa   xmm9, xmmword ptr [rip + 0x2a3677]
0000000142ce2a69  66440f6f25eee24200   movdqa   xmm12, xmmword ptr [rip + 0x42e2ee]
0000000142ce2a72  66440f6f2df5e24200   movdqa   xmm13, xmmword ptr [rip + 0x42e2f5]
0000000142ce2a7b  660f6f3d1ded2900     movdqa   xmm7, xmmword ptr [rip + 0x29ed1d]
0000000142ce2a83  66443bb3fe000000     cmp      r14w, word ptr [rbx + 0xfe]
0000000142ce2a8b  0f8d74030000         jge      0x142ce2e05
0000000142ce2a91  66440f6f1d56382c00   movdqa   xmm11, xmmword ptr [rip + 0x2c3856]
0000000142ce2a9a  4d8bce               mov      r9, r14
0000000142ce2a9d  66440f6f154a213c00   movdqa   xmm10, xmmword ptr [rip + 0x3c214a]
0000000142ce2aa6  66440f6f3d81e56a00   movdqa   xmm15, xmmword ptr [rip + 0x6ae581]
0000000142ce2aaf  66440f6f3538802900   movdqa   xmm14, xmmword ptr [rip + 0x298038]
0000000142ce2ab8  0f1f840000000000     nop      dword ptr [rax + rax]
0000000142ce2ac0  4c8b8380010000       mov      r8, qword ptr [rbx + 0x180]
0000000142ce2ac7  430f106c0110         movups   xmm5, xmmword ptr [r9 + r8 + 0x10]
0000000142ce2acd  4b8d1401             lea      rdx, [r9 + r8]
0000000142ce2ad1  480fbf82a0010000     movsx    rax, word ptr [rdx + 0x1a0]
0000000142ce2ad9  0f1032               movups   xmm6, xmmword ptr [rdx]
0000000142ce2adc  0f283d3d823800       movaps   xmm7, xmmword ptr [rip + 0x38823d]
0000000142ce2ae3  6683f8ff             cmp      ax, -1
0000000142ce2ae7  0f84bb000000         je       0x142ce2ba8
0000000142ce2aed  488d0c40             lea      rcx, [rax + rax*2]
0000000142ce2af1  488b83c8000000       mov      rax, qword ptr [rbx + 0xc8]
0000000142ce2af8  4803c9               add      rcx, rcx
0000000142ce2afb  0f105cc810           movups   xmm3, xmmword ptr [rax + rcx*8 + 0x10]
0000000142ce2b00  440f1044c820         movups   xmm8, xmmword ptr [rax + rcx*8 + 0x20]
0000000142ce2b06  0f28d3               movaps   xmm2, xmm3
0000000142ce2b09  0fc6d3c9             shufps   xmm2, xmm3, 0xc9
0000000142ce2b0d  410f28e0             movaps   xmm4, xmm8
0000000142ce2b11  0f59e6               mulps    xmm4, xmm6
0000000142ce2b14  0f28c2               movaps   xmm0, xmm2
0000000142ce2b17  440f59c7             mulps    xmm8, xmm7
0000000142ce2b1b  0f28fb               movaps   xmm7, xmm3
0000000142ce2b1e  0fc6fb1b             shufps   xmm7, xmm3, 0x1b
0000000142ce2b22  0f59c4               mulps    xmm0, xmm4
0000000142ce2b25  410f57fd             xorps    xmm7, xmm13
0000000142ce2b29  0f28cc               movaps   xmm1, xmm4
0000000142ce2b2c  0fc6ccc9             shufps   xmm1, xmm4, 0xc9
0000000142ce2b30  0f59cb               mulps    xmm1, xmm3
0000000142ce2b33  0f5cc8               subps    xmm1, xmm0
0000000142ce2b36  0f28c3               movaps   xmm0, xmm3
0000000142ce2b39  0fc6c3ff             shufps   xmm0, xmm3, 0xff
0000000142ce2b3d  0f59c4               mulps    xmm0, xmm4
0000000142ce2b40  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ce2b44  0f58c1               addps    xmm0, xmm1
0000000142ce2b47  0f28cd               movaps   xmm1, xmm5
0000000142ce2b4a  0fc6cdff             shufps   xmm1, xmm5, 0xff
0000000142ce2b4e  0f59cb               mulps    xmm1, xmm3
0000000142ce2b51  0f28f0               movaps   xmm6, xmm0
0000000142ce2b54  0fc6f0c9             shufps   xmm6, xmm0, 0xc9
0000000142ce2b58  0f59c2               mulps    xmm0, xmm2
0000000142ce2b5b  0f28d3               movaps   xmm2, xmm3
0000000142ce2b5e  0f59f3               mulps    xmm6, xmm3
0000000142ce2b61  0fc6d34e             shufps   xmm2, xmm3, 0x4e
0000000142ce2b65  0fc6dbb1             shufps   xmm3, xmm3, 0xb1
0000000142ce2b69  410f57d4             xorps    xmm2, xmm12
0000000142ce2b6d  410f57d9             xorps    xmm3, xmm9
0000000142ce2b71  0f5cf0               subps    xmm6, xmm0
0000000142ce2b74  0f28c5               movaps   xmm0, xmm5
0000000142ce2b77  0fc6c500             shufps   xmm0, xmm5, 0
0000000142ce2b7b  0f59f8               mulps    xmm7, xmm0
0000000142ce2b7e  0f28c5               movaps   xmm0, xmm5
0000000142ce2b81  0fc6c555             shufps   xmm0, xmm5, 0x55
0000000142ce2b85  0fc6f6c9             shufps   xmm6, xmm6, 0xc9
0000000142ce2b89  0f58f6               addps    xmm6, xmm6
0000000142ce2b8c  0f59d0               mulps    xmm2, xmm0
0000000142ce2b8f  0f58f9               addps    xmm7, xmm1
0000000142ce2b92  0fc6edaa             shufps   xmm5, xmm5, 0xaa
0000000142ce2b96  0f59dd               mulps    xmm3, xmm5
0000000142ce2b99  0f58f4               addps    xmm6, xmm4
0000000142ce2b9c  0f58fa               addps    xmm7, xmm2
0000000142ce2b9f  0f5834c8             addps    xmm6, xmmword ptr [rax + rcx*8]
0000000142ce2ba3  0f58fb               addps    xmm7, xmm3
0000000142ce2ba6  eb07                 jmp      0x142ce2baf
0000000142ce2ba8  440f28c7             movaps   xmm8, xmm7
0000000142ce2bac  0f28fd               movaps   xmm7, xmm5
0000000142ce2baf  0f28df               movaps   xmm3, xmm7
0000000142ce2bb2  0f28d7               movaps   xmm2, xmm7
0000000142ce2bb5  0f58df               addps    xmm3, xmm7
0000000142ce2bb8  498bc1               mov      rax, r9
0000000142ce2bbb  498bc8               mov      rcx, r8
0000000142ce2bbe  410f28ea             movaps   xmm5, xmm10
0000000142ce2bc2  498bf9               mov      rdi, r9
0000000142ce2bc5  4d8bd8               mov      r11, r8
0000000142ce2bc8  4d8bd1               mov      r10, r9
0000000142ce2bcb  420f11740020         movups   xmmword ptr [rax + r8 + 0x20], xmm6
0000000142ce2bd1  430f117c0130         movups   xmmword ptr [r9 + r8 + 0x30], xmm7
0000000142ce2bd7  460f11440940         movups   xmmword ptr [rcx + r9 + 0x40], xmm8
0000000142ce2bdd  0f59d3               mulps    xmm2, xmm3
0000000142ce2be0  0f28cb               movaps   xmm1, xmm3
0000000142ce2be3  0fc6cbe6             shufps   xmm1, xmm3, 0xe6
0000000142ce2be7  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142ce2beb  0f28c2               movaps   xmm0, xmm2
0000000142ce2bee  0fc6c2c1             shufps   xmm0, xmm2, 0xc1
0000000142ce2bf2  0f5405471f3c00       andps    xmm0, xmmword ptr [rip + 0x3c1f47]
0000000142ce2bf9  0f5ce8               subps    xmm5, xmm0
0000000142ce2bfc  0fc6d2da             shufps   xmm2, xmm2, 0xda
0000000142ce2c00  0f5415391f3c00       andps    xmm2, xmmword ptr [rip + 0x3c1f39]
0000000142ce2c07  0f28c7               movaps   xmm0, xmm7
0000000142ce2c0a  0fc6c7d0             shufps   xmm0, xmm7, 0xd0
0000000142ce2c0e  0f59c8               mulps    xmm1, xmm0
0000000142ce2c11  0f5cea               subps    xmm5, xmm2
0000000142ce2c14  0fc6ffff             shufps   xmm7, xmm7, 0xff
0000000142ce2c18  0f59df               mulps    xmm3, xmm7
0000000142ce2c1b  0f28d5               movaps   xmm2, xmm5
0000000142ce2c1e  0f28e3               movaps   xmm4, xmm3
0000000142ce2c21  0f58e1               addps    xmm4, xmm1
0000000142ce2c24  0f5ccb               subps    xmm1, xmm3
0000000142ce2c27  0f28dd               movaps   xmm3, xmm5
0000000142ce2c2a  0f28c4               movaps   xmm0, xmm4
0000000142ce2c2d  0fc6c149             shufps   xmm0, xmm1, 0x49
0000000142ce2c31  0fc6e1a0             shufps   xmm4, xmm1, 0xa0
0000000142ce2c35  420f104c0030         movups   xmm1, xmmword ptr [rax + r8 + 0x30]
0000000142ce2c3b  0fc6c078             shufps   xmm0, xmm0, 0x78
0000000142ce2c3f  0fc6d0ed             shufps   xmm2, xmm0, 0xed
0000000142ce2c43  0fc6d84c             shufps   xmm3, xmm0, 0x4c
0000000142ce2c47  420f10440020         movups   xmm0, xmmword ptr [rax + r8 + 0x20]
0000000142ce2c4d  0fc6d272             shufps   xmm2, xmm2, 0x72
0000000142ce2c51  0f114250             movups   xmmword ptr [rdx + 0x50], xmm0
0000000142ce2c55  420f10440040         movups   xmm0, xmmword ptr [rax + r8 + 0x40]
0000000142ce2c5b  0f114a60             movups   xmmword ptr [rdx + 0x60], xmm1
0000000142ce2c5f  410f59d0             mulps    xmm2, xmm8
0000000142ce2c63  0f114270             movups   xmmword ptr [rdx + 0x70], xmm0
0000000142ce2c67  0fc6e488             shufps   xmm4, xmm4, 0x88
0000000142ce2c6b  0fc6e5e4             shufps   xmm4, xmm5, 0xe4
0000000142ce2c6f  410f59e0             mulps    xmm4, xmm8
0000000142ce2c73  0fc6db78             shufps   xmm3, xmm3, 0x78
0000000142ce2c77  410f59d8             mulps    xmm3, xmm8
0000000142ce2c7b  0f119a80000000       movups   xmmword ptr [rdx + 0x80], xmm3
0000000142ce2c82  0f119290000000       movups   xmmword ptr [rdx + 0x90], xmm2
0000000142ce2c89  0f119ac0000000       movups   xmmword ptr [rdx + 0xc0], xmm3
0000000142ce2c90  0f1192d0000000       movups   xmmword ptr [rdx + 0xd0], xmm2
0000000142ce2c97  0f11a2a0000000       movups   xmmword ptr [rdx + 0xa0], xmm4
0000000142ce2c9e  0f11b2b0000000       movups   xmmword ptr [rdx + 0xb0], xmm6
0000000142ce2ca5  0f11a2e0000000       movups   xmmword ptr [rdx + 0xe0], xmm4
0000000142ce2cac  0f11b2f0000000       movups   xmmword ptr [rdx + 0xf0], xmm6
0000000142ce2cb3  0f109ad0000000       movups   xmm3, xmmword ptr [rdx + 0xd0]
0000000142ce2cba  0f10a2c0000000       movups   xmm4, xmmword ptr [rdx + 0xc0]
0000000142ce2cc1  0f28d3               movaps   xmm2, xmm3
0000000142ce2cc4  0fc6d3c9             shufps   xmm2, xmm3, 0xc9
0000000142ce2cc8  0f28fc               movaps   xmm7, xmm4
0000000142ce2ccb  0fc6fcc9             shufps   xmm7, xmm4, 0xc9
0000000142ce2ccf  0f28f2               movaps   xmm6, xmm2
0000000142ce2cd2  0f28c7               movaps   xmm0, xmm7
0000000142ce2cd5  0f59f4               mulps    xmm6, xmm4
0000000142ce2cd8  0f59c3               mulps    xmm0, xmm3
0000000142ce2cdb  0f5cf0               subps    xmm6, xmm0
0000000142ce2cde  0f1082e0000000       movups   xmm0, xmmword ptr [rdx + 0xe0]
0000000142ce2ce5  0f28c8               movaps   xmm1, xmm0
0000000142ce2ce8  0f59d0               mulps    xmm2, xmm0
0000000142ce2ceb  0fc6c8c9             shufps   xmm1, xmm0, 0xc9
0000000142ce2cef  0f28e9               movaps   xmm5, xmm1
0000000142ce2cf2  0f59f8               mulps    xmm7, xmm0
0000000142ce2cf5  0f59eb               mulps    xmm5, xmm3
0000000142ce2cf8  0f59cc               mulps    xmm1, xmm4
0000000142ce2cfb  0f5cea               subps    xmm5, xmm2
0000000142ce2cfe  0fc6edc9             shufps   xmm5, xmm5, 0xc9
0000000142ce2d02  0f5cf9               subps    xmm7, xmm1
0000000142ce2d05  0fc6f6c9             shufps   xmm6, xmm6, 0xc9
0000000142ce2d09  0f28d5               movaps   xmm2, xmm5
0000000142ce2d0c  ffc6                 inc      esi
0000000142ce2d0e  0f59d4               mulps    xmm2, xmm4
0000000142ce2d11  4981c1b0010000       add      r9, 0x1b0
0000000142ce2d18  0fc6ffc9             shufps   xmm7, xmm7, 0xc9
0000000142ce2d1c  0f28ca               movaps   xmm1, xmm2
0000000142ce2d1f  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142ce2d23  f30f58d1             addss    xmm2, xmm1
0000000142ce2d27  0f28c1               movaps   xmm0, xmm1
0000000142ce2d2a  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142ce2d2e  410f28cf             movaps   xmm1, xmm15
0000000142ce2d32  f30f58d0             addss    xmm2, xmm0
0000000142ce2d36  410f28c6             movaps   xmm0, xmm14
0000000142ce2d3a  0fc6d200             shufps   xmm2, xmm2, 0
0000000142ce2d3e  0f54c2               andps    xmm0, xmm2
0000000142ce2d41  0fc2c801             cmpltps  xmm1, xmm0
0000000142ce2d45  410f28c3             movaps   xmm0, xmm11
0000000142ce2d49  0f5ec2               divps    xmm0, xmm2
0000000142ce2d4c  0f54c1               andps    xmm0, xmm1
0000000142ce2d4f  0f550daa1c2a00       andnps   xmm1, xmmword ptr [rip + 0x2a1caa]
0000000142ce2d56  0f56c1               orps     xmm0, xmm1
0000000142ce2d59  0f59f8               mulps    xmm7, xmm0
0000000142ce2d5c  0f28c8               movaps   xmm1, xmm0
0000000142ce2d5f  0f59cd               mulps    xmm1, xmm5
0000000142ce2d62  0f59f0               mulps    xmm6, xmm0
0000000142ce2d65  0f28e1               movaps   xmm4, xmm1
0000000142ce2d68  0f16e7               movlhps  xmm4, xmm7
0000000142ce2d6b  0f5435ce1d3c00       andps    xmm6, xmmword ptr [rip + 0x3c1dce]
0000000142ce2d72  0f28dc               movaps   xmm3, xmm4
0000000142ce2d75  0f12f9               movhlps  xmm7, xmm1
0000000142ce2d78  0f108af0000000       movups   xmm1, xmmword ptr [rdx + 0xf0]
0000000142ce2d7f  0f28d1               movaps   xmm2, xmm1
0000000142ce2d82  0fc6dec8             shufps   xmm3, xmm6, 0xc8
0000000142ce2d86  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000142ce2d8a  0f28c1               movaps   xmm0, xmm1
0000000142ce2d8d  0f119a00010000       movups   xmmword ptr [rdx + 0x100], xmm3
0000000142ce2d94  0fc6c100             shufps   xmm0, xmm1, 0
0000000142ce2d98  0fc6e6dd             shufps   xmm4, xmm6, 0xdd
0000000142ce2d9c  0f59d4               mulps    xmm2, xmm4
0000000142ce2d9f  0f11a210010000       movups   xmmword ptr [rdx + 0x110], xmm4
0000000142ce2da6  0fc6fee8             shufps   xmm7, xmm6, 0xe8
0000000142ce2daa  0f11ba20010000       movups   xmmword ptr [rdx + 0x120], xmm7
0000000142ce2db1  0f59c3               mulps    xmm0, xmm3
0000000142ce2db4  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142ce2db8  0f59cf               mulps    xmm1, xmm7
0000000142ce2dbb  0f58d0               addps    xmm2, xmm0
0000000142ce2dbe  0f58d1               addps    xmm2, xmm1
0000000142ce2dc1  0f5715d8e92900       xorps    xmm2, xmmword ptr [rip + 0x29e9d8]
0000000142ce2dc8  0f119230010000       movups   xmmword ptr [rdx + 0x130], xmm2
0000000142ce2dcf  0fbf83fe000000       movsx    eax, word ptr [rbx + 0xfe]
0000000142ce2dd6  3bf0                 cmp      esi, eax
0000000142ce2dd8  0f8ce2fcffff         jl       0x142ce2ac0
0000000142ce2dde  f3440f105c2434       movss    xmm11, dword ptr [rsp + 0x34]
0000000142ce2de5  450f57d2             xorps    xmm10, xmm10
0000000142ce2de9  440f28742460         movaps   xmm14, xmmword ptr [rsp + 0x60]
0000000142ce2def  f3440f103dec7c2900   movss    xmm15, dword ptr [rip + 0x297cec]
0000000142ce2df8  660f6f3da0e92900     movdqa   xmm7, xmmword ptr [rip + 0x29e9a0]
0000000142ce2e00  488b7c2450           mov      rdi, qword ptr [rsp + 0x50]
0000000142ce2e05  458bce               mov      r9d, r14d
0000000142ce2e08  66443bb300010000     cmp      r14w, word ptr [rbx + 0x100]
0000000142ce2e10  0f8dab000000         jge      0x142ce2ec1
0000000142ce2e16  498bd6               mov      rdx, r14
0000000142ce2e19  0f1f8000000000       nop      dword ptr [rax]
0000000142ce2e20  4c8b8388010000       mov      r8, qword ptr [rbx + 0x188]
0000000142ce2e27  490fbf841088000000   movsx    rax, word ptr [r8 + rdx + 0x88]
0000000142ce2e30  83f8ff               cmp      eax, -1
0000000142ce2e33  7429                 je       0x142ce2e5e
0000000142ce2e35  488d0c40             lea      rcx, [rax + rax*2]
0000000142ce2e39  488b83c8000000       mov      rax, qword ptr [rbx + 0xc8]
0000000142ce2e40  4803c9               add      rcx, rcx
0000000142ce2e43  0f1004c8             movups   xmm0, xmmword ptr [rax + rcx*8]
0000000142ce2e47  410f110410           movups   xmmword ptr [r8 + rdx], xmm0
0000000142ce2e4c  0f104cc810           movups   xmm1, xmmword ptr [rax + rcx*8 + 0x10]
0000000142ce2e51  410f114c1010         movups   xmmword ptr [r8 + rdx + 0x10], xmm1
0000000142ce2e57  0f1044c820           movups   xmm0, xmmword ptr [rax + rcx*8 + 0x20]
0000000142ce2e5c  eb20                 jmp      0x142ce2e7e
0000000142ce2e5e  0f28055b7d7b00       movaps   xmm0, xmmword ptr [rip + 0x7b7d5b]
0000000142ce2e65  410f110410           movups   xmmword ptr [r8 + rdx], xmm0
0000000142ce2e6a  0f280d5f7d7b00       movaps   xmm1, xmmword ptr [rip + 0x7b7d5f]
0000000142ce2e71  410f114c1010         movups   xmmword ptr [r8 + rdx + 0x10], xmm1
0000000142ce2e77  0f2805627d7b00       movaps   xmm0, xmmword ptr [rip + 0x7b7d62]
0000000142ce2e7e  410f11441020         movups   xmmword ptr [r8 + rdx + 0x20], xmm0
0000000142ce2e84  41ffc1               inc      r9d
0000000142ce2e87  410f100410           movups   xmm0, xmmword ptr [r8 + rdx]
0000000142ce2e8c  410f104c1010         movups   xmm1, xmmword ptr [r8 + rdx + 0x10]
0000000142ce2e92  410f11441030         movups   xmmword ptr [r8 + rdx + 0x30], xmm0
0000000142ce2e98  410f10441020         movups   xmm0, xmmword ptr [r8 + rdx + 0x20]
0000000142ce2e9e  410f114c1040         movups   xmmword ptr [r8 + rdx + 0x40], xmm1
0000000142ce2ea4  410f11441050         movups   xmmword ptr [r8 + rdx + 0x50], xmm0
0000000142ce2eaa  0fbf8300010000       movsx    eax, word ptr [rbx + 0x100]
0000000142ce2eb1  4881c290000000       add      rdx, 0x90
0000000142ce2eb8  443bc8               cmp      r9d, eax
0000000142ce2ebb  0f8c5fffffff         jl       0x142ce2e20
0000000142ce2ec1  488d35387b2900       lea      rsi, [rip + 0x297b38]
0000000142ce2ec8  4489b34c020000       mov      dword ptr [rbx + 0x24c], r14d
0000000142ce2ecf  4439b348020000       cmp      dword ptr [rbx + 0x248], r14d
0000000142ce2ed6  7d49                 jge      0x142ce2f21
0000000142ce2ed8  488b8b40020000       mov      rcx, qword ptr [rbx + 0x240]
0000000142ce2edf  4489b348020000       mov      dword ptr [rbx + 0x248], r14d
0000000142ce2ee6  e815b0fcff           call     0x142cadf00
0000000142ce2eeb  698b48020000b0010000 imul     ecx, dword ptr [rbx + 0x248], 0x1b0
0000000142ce2ef5  4533c9               xor      r9d, r9d
0000000142ce2ef8  4c8bc6               mov      r8, rsi
0000000142ce2efb  4889742420           mov      qword ptr [rsp + 0x20], rsi
0000000142ce2f00  ba10000000           mov      edx, 0x10
0000000142ce2f05  e8d6affcff           call     0x142cadee0
0000000142ce2f0a  440f28052ee35b01     movaps   xmm8, xmmword ptr [rip + 0x15be32e]
0000000142ce2f12  440f29442470         movaps   xmmword ptr [rsp + 0x70], xmm8
0000000142ce2f18  48898340020000       mov      qword ptr [rbx + 0x240], rax
0000000142ce2f1f  eb06                 jmp      0x142ce2f27
0000000142ce2f21  440f28442470         movaps   xmm8, xmmword ptr [rsp + 0x70]
0000000142ce2f27  4489b35c020000       mov      dword ptr [rbx + 0x25c], r14d
0000000142ce2f2e  4439b358020000       cmp      dword ptr [rbx + 0x258], r14d
0000000142ce2f35  7d49                 jge      0x142ce2f80
0000000142ce2f37  488b8b50020000       mov      rcx, qword ptr [rbx + 0x250]
0000000142ce2f3e  4489b358020000       mov      dword ptr [rbx + 0x258], r14d
0000000142ce2f45  e8b6affcff           call     0x142cadf00
0000000142ce2f4a  8b8358020000         mov      eax, dword ptr [rbx + 0x258]
0000000142ce2f50  4533c9               xor      r9d, r9d
0000000142ce2f53  4c8bc6               mov      r8, rsi
0000000142ce2f56  4889742420           mov      qword ptr [rsp + 0x20], rsi
0000000142ce2f5b  ba10000000           mov      edx, 0x10
0000000142ce2f60  8d0cc0               lea      ecx, [rax + rax*8]
0000000142ce2f63  c1e104               shl      ecx, 4
0000000142ce2f66  e875affcff           call     0x142cadee0
0000000142ce2f6b  440f2805cde25b01     movaps   xmm8, xmmword ptr [rip + 0x15be2cd]
0000000142ce2f73  440f29442470         movaps   xmmword ptr [rsp + 0x70], xmm8
0000000142ce2f79  48898350020000       mov      qword ptr [rbx + 0x250], rax
0000000142ce2f80  f30f104c243c         movss    xmm1, dword ptr [rsp + 0x3c]
0000000142ce2f86  450f28ea             movaps   xmm13, xmm10
0000000142ce2f8a  410f2fca             comiss   xmm1, xmm10
0000000142ce2f8e  4489b350030000       mov      dword ptr [rbx + 0x350], r14d
0000000142ce2f95  f3440f11542438       movss    dword ptr [rsp + 0x38], xmm10
0000000142ce2f9c  7205                 jb       0x142ce2fa3
0000000142ce2f9e  0f28d1               movaps   xmm2, xmm1
0000000142ce2fa1  eb08                 jmp      0x142ce2fab
0000000142ce2fa3  f30f1093e0020000     movss    xmm2, dword ptr [rbx + 0x2e0]
0000000142ce2fab  f30f1005cde72900     movss    xmm0, dword ptr [rip + 0x29e7cd]
0000000142ce2fb3  0f2f83dc020000       comiss   xmm0, dword ptr [rbx + 0x2dc]
0000000142ce2fba  4c89ac24d8010000     mov      qword ptr [rsp + 0x1d8], r13
0000000142ce2fc2  f30f11542430         movss    dword ptr [rsp + 0x30], xmm2
0000000142ce2fc8  760a                 jbe      0x142ce2fd4
0000000142ce2fca  0f2fd0               comiss   xmm2, xmm0
0000000142ce2fcd  7305                 jae      0x142ce2fd4
0000000142ce2fcf  4532ed               xor      r13b, r13b
0000000142ce2fd2  eb03                 jmp      0x142ce2fd7
0000000142ce2fd4  41b501               mov      r13b, 1
0000000142ce2fd7  418bf6               mov      esi, r14d
0000000142ce2fda  45397708             cmp      dword ptr [r15 + 8], r14d
0000000142ce2fde  0f8eb50d0000         jle      0x142ce3d99
0000000142ce2fe4  4585e4               test     r12d, r12d
0000000142ce2fe7  7e26                 jle      0x142ce300f
0000000142ce2fe9  660f6ece             movd     xmm1, esi
0000000142ce2fed  440f5be1             cvtdq2ps xmm12, xmm1
0000000142ce2ff1  66410f6ec4           movd     xmm0, r12d
0000000142ce2ff6  f3450f58e7           addss    xmm12, xmm15
0000000142ce2ffb  0f5bc0               cvtdq2ps xmm0, xmm0
0000000142ce2ffe  f3440f5ee0           divss    xmm12, xmm0
0000000142ce3003  f3450f5de7           minss    xmm12, xmm15
0000000142ce3008  450fc6e400           shufps   xmm12, xmm12, 0
0000000142ce300d  eb08                 jmp      0x142ce3017
0000000142ce300f  440f2825097d3800     movaps   xmm12, xmmword ptr [rip + 0x387d09]
0000000142ce3017  458bd6               mov      r10d, r14d
0000000142ce301a  66443bb3fa000000     cmp      r14w, word ptr [rbx + 0xfa]
0000000142ce3022  0f8dc3040000         jge      0x142ce34eb
0000000142ce3028  66440f6f1daf302a00   movdqa   xmm11, xmmword ptr [rip + 0x2a30af]
0000000142ce3031  4d8bde               mov      r11, r14
0000000142ce3034  66440f6f3523dd4200   movdqa   xmm14, xmmword ptr [rip + 0x42dd23]
0000000142ce303d  4d8bce               mov      r9, r14
0000000142ce3040  66440f6f1527dd4200   movdqa   xmm10, xmmword ptr [rip + 0x42dd27]
0000000142ce3049  66440f6f2d9e322c00   movdqa   xmm13, xmmword ptr [rip + 0x2c329e]
0000000142ce3052  0f1f4000             nop      dword ptr [rax]
0000000142ce3056  66660f1f840000000000 nop      word ptr [rax + rax]
0000000142ce3060  488b83d0000000       mov      rax, qword ptr [rbx + 0xd0]
0000000142ce3067  490fbf0c01           movsx    rcx, word ptr [r9 + rax]
0000000142ce306c  83f9ff               cmp      ecx, -1
0000000142ce306f  0f843b040000         je       0x142ce34b0
0000000142ce3075  488b8368010000       mov      rax, qword ptr [rbx + 0x168]
0000000142ce307c  488d1449             lea      rdx, [rcx + rcx*2]
0000000142ce3080  4803d2               add      rdx, rdx
0000000142ce3083  4c8bc1               mov      r8, rcx
0000000142ce3086  488b8b60010000       mov      rcx, qword ptr [rbx + 0x160]
0000000142ce308d  450f28cd             movaps   xmm9, xmm13
0000000142ce3091  0f1004d0             movups   xmm0, xmmword ptr [rax + rdx*8]
0000000142ce3095  0f1104d1             movups   xmmword ptr [rcx + rdx*8], xmm0
0000000142ce3099  0f104cd010           movups   xmm1, xmmword ptr [rax + rdx*8 + 0x10]
0000000142ce309e  0f114cd110           movups   xmmword ptr [rcx + rdx*8 + 0x10], xmm1
0000000142ce30a3  0f1044d020           movups   xmm0, xmmword ptr [rax + rdx*8 + 0x20]
0000000142ce30a8  0f1144d120           movups   xmmword ptr [rcx + rdx*8 + 0x20], xmm0
0000000142ce30ad  488b83c8000000       mov      rax, qword ptr [rbx + 0xc8]
0000000142ce30b4  410f105c3b10         movups   xmm3, xmmword ptr [r11 + rdi + 0x10]
0000000142ce30ba  0f28153f192a00       movaps   xmm2, xmmword ptr [rip + 0x2a193f]
0000000142ce30c1  0f57fb               xorps    xmm7, xmm3
0000000142ce30c4  0f1064d010           movups   xmm4, xmmword ptr [rax + rdx*8 + 0x10]
0000000142ce30c9  0f1034d0             movups   xmm6, xmmword ptr [rax + rdx*8]
0000000142ce30cd  0f28c4               movaps   xmm0, xmm4
0000000142ce30d0  0f59c3               mulps    xmm0, xmm3
0000000142ce30d3  0f28c8               movaps   xmm1, xmm0
0000000142ce30d6  0fc6c8b1             shufps   xmm1, xmm0, 0xb1
0000000142ce30da  0f58c8               addps    xmm1, xmm0
0000000142ce30dd  0f28c1               movaps   xmm0, xmm1
0000000142ce30e0  0fc6c14e             shufps   xmm0, xmm1, 0x4e
0000000142ce30e4  0f58c1               addps    xmm0, xmm1
0000000142ce30e7  0fc2d001             cmpltps  xmm2, xmm0
0000000142ce30eb  0f54da               andps    xmm3, xmm2
0000000142ce30ee  0f28ea               movaps   xmm5, xmm2
0000000142ce30f1  0f55ef               andnps   xmm5, xmm7
0000000142ce30f4  0f56eb               orps     xmm5, xmm3
0000000142ce30f7  0f57db               xorps    xmm3, xmm3
0000000142ce30fa  0f5cec               subps    xmm5, xmm4
0000000142ce30fd  f3410f10df           movss    xmm3, xmm15
0000000142ce3102  410f59ec             mulps    xmm5, xmm12
0000000142ce3106  0f58ec               addps    xmm5, xmm4
0000000142ce3109  0f28c5               movaps   xmm0, xmm5
0000000142ce310c  0f59c5               mulps    xmm0, xmm5
0000000142ce310f  0f28c8               movaps   xmm1, xmm0
0000000142ce3112  0fc6c8b1             shufps   xmm1, xmm0, 0xb1
0000000142ce3116  0f58c8               addps    xmm1, xmm0
0000000142ce3119  410f10043b           movups   xmm0, xmmword ptr [r11 + rdi]
0000000142ce311e  0f5cc6               subps    xmm0, xmm6
0000000142ce3121  0f28d1               movaps   xmm2, xmm1
0000000142ce3124  0fc6d14e             shufps   xmm2, xmm1, 0x4e
0000000142ce3128  0f58d1               addps    xmm2, xmm1
0000000142ce312b  410f59c4             mulps    xmm0, xmm12
0000000142ce312f  410f104c3b20         movups   xmm1, xmmword ptr [r11 + rdi + 0x20]
0000000142ce3135  0f5c4cd020           subps    xmm1, xmmword ptr [rax + rdx*8 + 0x20]
0000000142ce313a  0f58c6               addps    xmm0, xmm6
0000000142ce313d  f30f51d2             sqrtss   xmm2, xmm2
0000000142ce3141  410f59cc             mulps    xmm1, xmm12
0000000142ce3145  f30f5eda             divss    xmm3, xmm2
0000000142ce3149  0f584cd020           addps    xmm1, xmmword ptr [rax + rdx*8 + 0x20]
0000000142ce314e  488b8368010000       mov      rax, qword ptr [rbx + 0x168]
0000000142ce3155  0fc6db00             shufps   xmm3, xmm3, 0
0000000142ce3159  0f59dd               mulps    xmm3, xmm5
0000000142ce315c  0f1104d0             movups   xmmword ptr [rax + rdx*8], xmm0
0000000142ce3160  0f115cd010           movups   xmmword ptr [rax + rdx*8 + 0x10], xmm3
0000000142ce3165  0f114cd020           movups   xmmword ptr [rax + rdx*8 + 0x20], xmm1
0000000142ce316a  488b8360010000       mov      rax, qword ptr [rbx + 0x160]
0000000142ce3171  0f1044d020           movups   xmm0, xmmword ptr [rax + rdx*8 + 0x20]
0000000142ce3176  410f5fc0             maxps    xmm0, xmm8
0000000142ce317a  0f1144d020           movups   xmmword ptr [rax + rdx*8 + 0x20], xmm0
0000000142ce317f  488b8368010000       mov      rax, qword ptr [rbx + 0x168]
0000000142ce3186  0f1044d020           movups   xmm0, xmmword ptr [rax + rdx*8 + 0x20]
0000000142ce318b  410f5fc0             maxps    xmm0, xmm8
0000000142ce318f  0f1144d020           movups   xmmword ptr [rax + rdx*8 + 0x20], xmm0
0000000142ce3194  488b8360010000       mov      rax, qword ptr [rbx + 0x160]
0000000142ce319b  488b8b68010000       mov      rcx, qword ptr [rbx + 0x168]
0000000142ce31a2  440f5e4cd020         divps    xmm9, xmmword ptr [rax + rdx*8 + 0x20]
0000000142ce31a8  0f105cd110           movups   xmm3, xmmword ptr [rcx + rdx*8 + 0x10]
0000000142ce31ad  0f1064d010           movups   xmm4, xmmword ptr [rax + rdx*8 + 0x10]
0000000142ce31b2  440f28c3             movaps   xmm8, xmm3
0000000142ce31b6  0f572593db4200       xorps    xmm4, xmmword ptr [rip + 0x42db93]
0000000142ce31bd  440f594cd120         mulps    xmm9, xmmword ptr [rcx + rdx*8 + 0x20]
0000000142ce31c3  0f28c4               movaps   xmm0, xmm4
0000000142ce31c6  440fc6c31b           shufps   xmm8, xmm3, 0x1b
0000000142ce31cb  450f57c2             xorps    xmm8, xmm10
0000000142ce31cf  0fc6c400             shufps   xmm0, xmm4, 0
0000000142ce31d3  440f59c0             mulps    xmm8, xmm0
0000000142ce31d7  0f103cd0             movups   xmm7, xmmword ptr [rax + rdx*8]
0000000142ce31db  0f28cc               movaps   xmm1, xmm4
0000000142ce31de  660f6f2d0a1a3c00     movdqa   xmm5, xmmword ptr [rip + 0x3c1a0a]
0000000142ce31e6  0f28c4               movaps   xmm0, xmm4
0000000142ce31e9  488b8370010000       mov      rax, qword ptr [rbx + 0x170]
0000000142ce31f0  0f28d3               movaps   xmm2, xmm3
0000000142ce31f3  0fc6ccff             shufps   xmm1, xmm4, 0xff
0000000142ce31f7  0f59cb               mulps    xmm1, xmm3
0000000142ce31fa  49c1e006             shl      r8, 6
0000000142ce31fe  0fc6c455             shufps   xmm0, xmm4, 0x55
0000000142ce3202  0fc6d34e             shufps   xmm2, xmm3, 0x4e
0000000142ce3206  410f57d6             xorps    xmm2, xmm14
0000000142ce320a  0fc6e4aa             shufps   xmm4, xmm4, 0xaa
0000000142ce320e  0f59d0               mulps    xmm2, xmm0
0000000142ce3211  440f58c1             addps    xmm8, xmm1
0000000142ce3215  0fc6dbb1             shufps   xmm3, xmm3, 0xb1
0000000142ce3219  0f28cf               movaps   xmm1, xmm7
0000000142ce321c  0fc6cfc9             shufps   xmm1, xmm7, 0xc9
0000000142ce3220  410f57db             xorps    xmm3, xmm11
0000000142ce3224  0f59dc               mulps    xmm3, xmm4
0000000142ce3227  440f58c2             addps    xmm8, xmm2
0000000142ce322b  440f58c3             addps    xmm8, xmm3
0000000142ce322f  410f59c8             mulps    xmm1, xmm8
0000000142ce3233  410f28d0             movaps   xmm2, xmm8
0000000142ce3237  410fc6d0c9           shufps   xmm2, xmm8, 0xc9
0000000142ce323c  410f28e0             movaps   xmm4, xmm8
0000000142ce3240  0f28c2               movaps   xmm0, xmm2
0000000142ce3243  410fc6e0ff           shufps   xmm4, xmm8, 0xff
0000000142ce3248  0f59c7               mulps    xmm0, xmm7
0000000142ce324b  410f28d8             movaps   xmm3, xmm8
0000000142ce324f  410f58d8             addps    xmm3, xmm8
0000000142ce3253  0f5cc8               subps    xmm1, xmm0
0000000142ce3256  0f28c4               movaps   xmm0, xmm4
0000000142ce3259  0f59c7               mulps    xmm0, xmm7
0000000142ce325c  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ce3260  0f58c8               addps    xmm1, xmm0
0000000142ce3263  0f28f1               movaps   xmm6, xmm1
0000000142ce3266  0fc6f1c9             shufps   xmm6, xmm1, 0xc9
0000000142ce326a  0f59ca               mulps    xmm1, xmm2
0000000142ce326d  0f28d3               movaps   xmm2, xmm3
0000000142ce3270  410f59d0             mulps    xmm2, xmm8
0000000142ce3274  410f59f0             mulps    xmm6, xmm8
0000000142ce3278  450fc6c0d0           shufps   xmm8, xmm8, 0xd0
0000000142ce327d  0f28c2               movaps   xmm0, xmm2
0000000142ce3280  0fc6c2c1             shufps   xmm0, xmm2, 0xc1
0000000142ce3284  0f5405b5183c00       andps    xmm0, xmmword ptr [rip + 0x3c18b5]
0000000142ce328b  0f5cf1               subps    xmm6, xmm1
0000000142ce328e  0f5ce8               subps    xmm5, xmm0
0000000142ce3291  0fc6d2da             shufps   xmm2, xmm2, 0xda
0000000142ce3295  0f5415a4183c00       andps    xmm2, xmmword ptr [rip + 0x3c18a4]
0000000142ce329c  0f28cb               movaps   xmm1, xmm3
0000000142ce329f  0fc6cbe6             shufps   xmm1, xmm3, 0xe6
0000000142ce32a3  410f59c8             mulps    xmm1, xmm8
0000000142ce32a7  0f5cea               subps    xmm5, xmm2
0000000142ce32aa  0fc6f6c9             shufps   xmm6, xmm6, 0xc9
0000000142ce32ae  0f58f6               addps    xmm6, xmm6
0000000142ce32b1  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142ce32b5  0f59dc               mulps    xmm3, xmm4
0000000142ce32b8  0f28d5               movaps   xmm2, xmm5
0000000142ce32bb  0f58f7               addps    xmm6, xmm7
0000000142ce32be  0f28e3               movaps   xmm4, xmm3
0000000142ce32c1  0f58e1               addps    xmm4, xmm1
0000000142ce32c4  0f5ccb               subps    xmm1, xmm3
0000000142ce32c7  410f59f1             mulps    xmm6, xmm9
0000000142ce32cb  0f28c4               movaps   xmm0, xmm4
0000000142ce32ce  0fc6c149             shufps   xmm0, xmm1, 0x49
0000000142ce32d2  0fc6e1a0             shufps   xmm4, xmm1, 0xa0
0000000142ce32d6  0f28cd               movaps   xmm1, xmm5
0000000142ce32d9  0fc6c078             shufps   xmm0, xmm0, 0x78
0000000142ce32dd  0fc6d04c             shufps   xmm2, xmm0, 0x4c
0000000142ce32e1  0fc6c8ed             shufps   xmm1, xmm0, 0xed
0000000142ce32e5  0f1004d1             movups   xmm0, xmmword ptr [rcx + rdx*8]
0000000142ce32e9  0fc6e488             shufps   xmm4, xmm4, 0x88
0000000142ce32ed  0f5cc6               subps    xmm0, xmm6
0000000142ce32f0  0fc6d278             shufps   xmm2, xmm2, 0x78
0000000142ce32f4  410f59d1             mulps    xmm2, xmm9
0000000142ce32f8  0fc6c972             shufps   xmm1, xmm1, 0x72
0000000142ce32fc  0fc6e5e4             shufps   xmm4, xmm5, 0xe4
0000000142ce3300  410f59c9             mulps    xmm1, xmm9
0000000142ce3304  420f111400           movups   xmmword ptr [rax + r8], xmm2
0000000142ce3309  410f59e1             mulps    xmm4, xmm9
0000000142ce330d  660f6f2ddb183c00     movdqa   xmm5, xmmword ptr [rip + 0x3c18db]
0000000142ce3315  450f28cd             movaps   xmm9, xmm13
0000000142ce3319  420f114c0010         movups   xmmword ptr [rax + r8 + 0x10], xmm1
0000000142ce331f  420f11640020         movups   xmmword ptr [rax + r8 + 0x20], xmm4
0000000142ce3325  420f11440030         movups   xmmword ptr [rax + r8 + 0x30], xmm0
0000000142ce332b  488b83c8000000       mov      rax, qword ptr [rbx + 0xc8]
0000000142ce3332  488b8b68010000       mov      rcx, qword ptr [rbx + 0x168]
0000000142ce3339  0f103cd0             movups   xmm7, xmmword ptr [rax + rdx*8]
0000000142ce333d  0f105cd110           movups   xmm3, xmmword ptr [rcx + rdx*8 + 0x10]
0000000142ce3342  0f1064d010           movups   xmm4, xmmword ptr [rax + rdx*8 + 0x10]
0000000142ce3347  440f28c3             movaps   xmm8, xmm3
0000000142ce334b  0f5725fed94200       xorps    xmm4, xmmword ptr [rip + 0x42d9fe]
0000000142ce3352  0f28d3               movaps   xmm2, xmm3
0000000142ce3355  440f5e4cd020         divps    xmm9, xmmword ptr [rax + rdx*8 + 0x20]
0000000142ce335b  0fc6d34e             shufps   xmm2, xmm3, 0x4e
0000000142ce335f  0f28c4               movaps   xmm0, xmm4
0000000142ce3362  440f594cd120         mulps    xmm9, xmmword ptr [rcx + rdx*8 + 0x20]
0000000142ce3368  410f57d6             xorps    xmm2, xmm14
0000000142ce336c  0fc6c400             shufps   xmm0, xmm4, 0
0000000142ce3370  0f28cc               movaps   xmm1, xmm4
0000000142ce3373  0fc6ccff             shufps   xmm1, xmm4, 0xff
0000000142ce3377  0f59cb               mulps    xmm1, xmm3
0000000142ce337a  440fc6c31b           shufps   xmm8, xmm3, 0x1b
0000000142ce337f  0fc6dbb1             shufps   xmm3, xmm3, 0xb1
0000000142ce3383  450f57c2             xorps    xmm8, xmm10
0000000142ce3387  440f59c0             mulps    xmm8, xmm0
0000000142ce338b  410f57db             xorps    xmm3, xmm11
0000000142ce338f  0f28c4               movaps   xmm0, xmm4
0000000142ce3392  0fc6c455             shufps   xmm0, xmm4, 0x55
0000000142ce3396  0f59d0               mulps    xmm2, xmm0
0000000142ce3399  0f28c7               movaps   xmm0, xmm7
0000000142ce339c  440f58c1             addps    xmm8, xmm1
0000000142ce33a0  0fc6e4aa             shufps   xmm4, xmm4, 0xaa
0000000142ce33a4  0f59dc               mulps    xmm3, xmm4
0000000142ce33a7  0f28cf               movaps   xmm1, xmm7
0000000142ce33aa  0fc6cfc9             shufps   xmm1, xmm7, 0xc9
0000000142ce33ae  440f58c2             addps    xmm8, xmm2
0000000142ce33b2  440f58c3             addps    xmm8, xmm3
0000000142ce33b6  410f59c8             mulps    xmm1, xmm8
0000000142ce33ba  410f28d0             movaps   xmm2, xmm8
0000000142ce33be  410fc6d0c9           shufps   xmm2, xmm8, 0xc9
0000000142ce33c3  410f28e0             movaps   xmm4, xmm8
0000000142ce33c7  0f59c2               mulps    xmm0, xmm2
0000000142ce33ca  410f28d8             movaps   xmm3, xmm8
0000000142ce33ce  410fc6e0ff           shufps   xmm4, xmm8, 0xff
0000000142ce33d3  410f58d8             addps    xmm3, xmm8
0000000142ce33d7  0f5cc8               subps    xmm1, xmm0
0000000142ce33da  0f28c7               movaps   xmm0, xmm7
0000000142ce33dd  0f59c4               mulps    xmm0, xmm4
0000000142ce33e0  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ce33e4  0f58c8               addps    xmm1, xmm0
0000000142ce33e7  0f28f1               movaps   xmm6, xmm1
0000000142ce33ea  0fc6f1c9             shufps   xmm6, xmm1, 0xc9
0000000142ce33ee  0f59ca               mulps    xmm1, xmm2
0000000142ce33f1  0f28d3               movaps   xmm2, xmm3
0000000142ce33f4  410f59d0             mulps    xmm2, xmm8
0000000142ce33f8  410f59f0             mulps    xmm6, xmm8
0000000142ce33fc  450fc6c0d0           shufps   xmm8, xmm8, 0xd0
0000000142ce3401  0f28c2               movaps   xmm0, xmm2
0000000142ce3404  0fc6c2c1             shufps   xmm0, xmm2, 0xc1
0000000142ce3408  0f540531173c00       andps    xmm0, xmmword ptr [rip + 0x3c1731]
0000000142ce340f  0f5cf1               subps    xmm6, xmm1
0000000142ce3412  0f5ce8               subps    xmm5, xmm0
0000000142ce3415  0fc6d2da             shufps   xmm2, xmm2, 0xda
0000000142ce3419  0f541520173c00       andps    xmm2, xmmword ptr [rip + 0x3c1720]
0000000142ce3420  0f28cb               movaps   xmm1, xmm3
0000000142ce3423  0fc6cbe6             shufps   xmm1, xmm3, 0xe6
0000000142ce3427  410f59c8             mulps    xmm1, xmm8
0000000142ce342b  0f5cea               subps    xmm5, xmm2
0000000142ce342e  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142ce3432  0f59dc               mulps    xmm3, xmm4
0000000142ce3435  0fc6f6c9             shufps   xmm6, xmm6, 0xc9
0000000142ce3439  0f28d5               movaps   xmm2, xmm5
0000000142ce343c  0f28e3               movaps   xmm4, xmm3
0000000142ce343f  0f58e1               addps    xmm4, xmm1
0000000142ce3442  0f5ccb               subps    xmm1, xmm3
0000000142ce3445  0f28c4               movaps   xmm0, xmm4
0000000142ce3448  0fc6c149             shufps   xmm0, xmm1, 0x49
0000000142ce344c  0fc6c078             shufps   xmm0, xmm0, 0x78
0000000142ce3450  0fc6d04c             shufps   xmm2, xmm0, 0x4c
0000000142ce3454  0fc6e1a0             shufps   xmm4, xmm1, 0xa0
0000000142ce3458  488b8378010000       mov      rax, qword ptr [rbx + 0x178]
0000000142ce345f  0f58f6               addps    xmm6, xmm6
0000000142ce3462  440f28442470         movaps   xmm8, xmmword ptr [rsp + 0x70]
0000000142ce3468  0f28cd               movaps   xmm1, xmm5
0000000142ce346b  0fc6c8ed             shufps   xmm1, xmm0, 0xed
0000000142ce346f  0f1004d1             movups   xmm0, xmmword ptr [rcx + rdx*8]
0000000142ce3473  0fc6e488             shufps   xmm4, xmm4, 0x88
0000000142ce3477  0f58f7               addps    xmm6, xmm7
0000000142ce347a  0fc6d278             shufps   xmm2, xmm2, 0x78
0000000142ce347e  0fc6c972             shufps   xmm1, xmm1, 0x72
0000000142ce3482  410f59d1             mulps    xmm2, xmm9
0000000142ce3486  0fc6e5e4             shufps   xmm4, xmm5, 0xe4
0000000142ce348a  410f59f1             mulps    xmm6, xmm9
0000000142ce348e  420f111400           movups   xmmword ptr [rax + r8], xmm2
0000000142ce3493  410f59c9             mulps    xmm1, xmm9
0000000142ce3497  410f59e1             mulps    xmm4, xmm9
0000000142ce349b  0f5cc6               subps    xmm0, xmm6
0000000142ce349e  420f114c0010         movups   xmmword ptr [rax + r8 + 0x10], xmm1
0000000142ce34a4  420f11640020         movups   xmmword ptr [rax + r8 + 0x20], xmm4
0000000142ce34aa  420f11440030         movups   xmmword ptr [rax + r8 + 0x30], xmm0
0000000142ce34b0  0fbf83fa000000       movsx    eax, word ptr [rbx + 0xfa]
0000000142ce34b7  41ffc2               inc      r10d
0000000142ce34ba  660f6f3ddee22900     movdqa   xmm7, xmmword ptr [rip + 0x29e2de]
0000000142ce34c2  4983c102             add      r9, 2
0000000142ce34c6  4983c330             add      r11, 0x30
0000000142ce34ca  443bd0               cmp      r10d, eax
0000000142ce34cd  0f8c8dfbffff         jl       0x142ce3060
0000000142ce34d3  f3440f105c2434       movss    xmm11, dword ptr [rsp + 0x34]
0000000142ce34da  450f57d2             xorps    xmm10, xmm10
0000000142ce34de  f3440f106c2438       movss    xmm13, dword ptr [rsp + 0x38]
0000000142ce34e5  440f28742460         movaps   xmm14, xmmword ptr [rsp + 0x60]
0000000142ce34eb  458bce               mov      r9d, r14d
0000000142ce34ee  66443bb3fe000000     cmp      r14w, word ptr [rbx + 0xfe]
0000000142ce34f6  0f8dba030000         jge      0x142ce38b6
0000000142ce34fc  66440f6f1ddb2b2a00   movdqa   xmm11, xmmword ptr [rip + 0x2a2bdb]
0000000142ce3505  498bd6               mov      rdx, r14
0000000142ce3508  66440f6f354fd84200   movdqa   xmm14, xmmword ptr [rip + 0x42d84f]
0000000142ce3511  66440f6f1556d84200   movdqa   xmm10, xmmword ptr [rip + 0x42d856]
0000000142ce351a  66440f6f2dcd2d2c00   movdqa   xmm13, xmmword ptr [rip + 0x2c2dcd]
0000000142ce3523  66440f6f3dc4163c00   movdqa   xmm15, xmmword ptr [rip + 0x3c16c4]
0000000142ce352c  0f1f4000             nop      dword ptr [rax]
0000000142ce3530  4c8b8380010000       mov      r8, qword ptr [rbx + 0x180]
0000000142ce3537  410f10441050         movups   xmm0, xmmword ptr [r8 + rdx + 0x50]
0000000142ce353d  490fbf8410a0010000   movsx    rax, word ptr [r8 + rdx + 0x1a0]
0000000142ce3546  410f106c1010         movups   xmm5, xmmword ptr [r8 + rdx + 0x10]
0000000142ce354c  450f100410           movups   xmm8, xmmword ptr [r8 + rdx]
0000000142ce3551  410f104c1060         movups   xmm1, xmmword ptr [r8 + rdx + 0x60]
0000000142ce3557  410f11441020         movups   xmmword ptr [r8 + rdx + 0x20], xmm0
0000000142ce355d  410f10441070         movups   xmm0, xmmword ptr [r8 + rdx + 0x70]
0000000142ce3563  410f114c1030         movups   xmmword ptr [r8 + rdx + 0x30], xmm1
0000000142ce3569  410f108c10d0000000   movups   xmm1, xmmword ptr [r8 + rdx + 0xd0]
0000000142ce3572  410f11441040         movups   xmmword ptr [r8 + rdx + 0x40], xmm0
0000000142ce3578  410f108410c0000000   movups   xmm0, xmmword ptr [r8 + rdx + 0xc0]
0000000142ce3581  410f11841080000000   movups   xmmword ptr [r8 + rdx + 0x80], xmm0
0000000142ce358a  410f108410e0000000   movups   xmm0, xmmword ptr [r8 + rdx + 0xe0]
0000000142ce3593  410f118c1090000000   movups   xmmword ptr [r8 + rdx + 0x90], xmm1
0000000142ce359c  410f108c10f0000000   movups   xmm1, xmmword ptr [r8 + rdx + 0xf0]
0000000142ce35a5  410f118410a0000000   movups   xmmword ptr [r8 + rdx + 0xa0], xmm0
0000000142ce35ae  410f118c10b0000000   movups   xmmword ptr [r8 + rdx + 0xb0], xmm1
0000000142ce35b7  440f280d61773800     movaps   xmm9, xmmword ptr [rip + 0x387761]
0000000142ce35bf  6683f8ff             cmp      ax, -1
0000000142ce35c3  0f84bb000000         je       0x142ce3684
0000000142ce35c9  488d0c40             lea      rcx, [rax + rax*2]
0000000142ce35cd  488b8368010000       mov      rax, qword ptr [rbx + 0x168]
0000000142ce35d4  4803c9               add      rcx, rcx
0000000142ce35d7  0f1064c810           movups   xmm4, xmmword ptr [rax + rcx*8 + 0x10]
0000000142ce35dc  440f5944c820         mulps    xmm8, xmmword ptr [rax + rcx*8 + 0x20]
0000000142ce35e2  0f28d4               movaps   xmm2, xmm4
0000000142ce35e5  440f594cc820         mulps    xmm9, xmmword ptr [rax + rcx*8 + 0x20]
0000000142ce35eb  0f28f4               movaps   xmm6, xmm4
0000000142ce35ee  0fc6d4c9             shufps   xmm2, xmm4, 0xc9
0000000142ce35f2  0fc6f41b             shufps   xmm6, xmm4, 0x1b
0000000142ce35f6  0f28c2               movaps   xmm0, xmm2
0000000142ce35f9  410f59c0             mulps    xmm0, xmm8
0000000142ce35fd  410f57f2             xorps    xmm6, xmm10
0000000142ce3601  410f28c8             movaps   xmm1, xmm8
0000000142ce3605  410fc6c8c9           shufps   xmm1, xmm8, 0xc9
0000000142ce360a  0f59cc               mulps    xmm1, xmm4
0000000142ce360d  0f5cc8               subps    xmm1, xmm0
0000000142ce3610  0f28c4               movaps   xmm0, xmm4
0000000142ce3613  0fc6c4ff             shufps   xmm0, xmm4, 0xff
0000000142ce3617  410f59c0             mulps    xmm0, xmm8
0000000142ce361b  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ce361f  0f58c1               addps    xmm0, xmm1
0000000142ce3622  0f28cd               movaps   xmm1, xmm5
0000000142ce3625  0fc6cdff             shufps   xmm1, xmm5, 0xff
0000000142ce3629  0f59cc               mulps    xmm1, xmm4
0000000142ce362c  0f28f8               movaps   xmm7, xmm0
0000000142ce362f  0fc6f8c9             shufps   xmm7, xmm0, 0xc9
0000000142ce3633  0f59c2               mulps    xmm0, xmm2
0000000142ce3636  0f28d4               movaps   xmm2, xmm4
0000000142ce3639  0f59fc               mulps    xmm7, xmm4
0000000142ce363c  0fc6d44e             shufps   xmm2, xmm4, 0x4e
0000000142ce3640  0fc6e4b1             shufps   xmm4, xmm4, 0xb1
0000000142ce3644  410f57d6             xorps    xmm2, xmm14
0000000142ce3648  410f57e3             xorps    xmm4, xmm11
0000000142ce364c  0f5cf8               subps    xmm7, xmm0
0000000142ce364f  0f28c5               movaps   xmm0, xmm5
0000000142ce3652  0fc6c500             shufps   xmm0, xmm5, 0
0000000142ce3656  0f59f0               mulps    xmm6, xmm0
0000000142ce3659  0f28c5               movaps   xmm0, xmm5
0000000142ce365c  0fc6c555             shufps   xmm0, xmm5, 0x55
0000000142ce3660  0fc6ffc9             shufps   xmm7, xmm7, 0xc9
0000000142ce3664  0f58ff               addps    xmm7, xmm7
0000000142ce3667  0f59d0               mulps    xmm2, xmm0
0000000142ce366a  0f58f1               addps    xmm6, xmm1
0000000142ce366d  0fc6edaa             shufps   xmm5, xmm5, 0xaa
0000000142ce3671  0f59e5               mulps    xmm4, xmm5
0000000142ce3674  410f58f8             addps    xmm7, xmm8
0000000142ce3678  0f58f2               addps    xmm6, xmm2
0000000142ce367b  0f583cc8             addps    xmm7, xmmword ptr [rax + rcx*8]
0000000142ce367f  0f58f4               addps    xmm6, xmm4
0000000142ce3682  eb07                 jmp      0x142ce368b
0000000142ce3684  0f28f5               movaps   xmm6, xmm5
0000000142ce3687  410f28f8             movaps   xmm7, xmm8
0000000142ce368b  410f117c1050         movups   xmmword ptr [r8 + rdx + 0x50], xmm7
0000000142ce3691  410f11741060         movups   xmmword ptr [r8 + rdx + 0x60], xmm6
0000000142ce3697  450f114c1070         movups   xmmword ptr [r8 + rdx + 0x70], xmm9
0000000142ce369d  0f28de               movaps   xmm3, xmm6
0000000142ce36a0  410f28ef             movaps   xmm5, xmm15
0000000142ce36a4  0f58de               addps    xmm3, xmm6
0000000142ce36a7  0f28d3               movaps   xmm2, xmm3
0000000142ce36aa  0f28cb               movaps   xmm1, xmm3
0000000142ce36ad  0f59d6               mulps    xmm2, xmm6
0000000142ce36b0  0fc6cbe6             shufps   xmm1, xmm3, 0xe6
0000000142ce36b4  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142ce36b8  0f28c2               movaps   xmm0, xmm2
0000000142ce36bb  0fc6c2c1             shufps   xmm0, xmm2, 0xc1
0000000142ce36bf  0f54057a143c00       andps    xmm0, xmmword ptr [rip + 0x3c147a]
0000000142ce36c6  0f5ce8               subps    xmm5, xmm0
0000000142ce36c9  0fc6d2da             shufps   xmm2, xmm2, 0xda
0000000142ce36cd  0f54156c143c00       andps    xmm2, xmmword ptr [rip + 0x3c146c]
0000000142ce36d4  0f28c6               movaps   xmm0, xmm6
0000000142ce36d7  0fc6c6d0             shufps   xmm0, xmm6, 0xd0
0000000142ce36db  0f59c8               mulps    xmm1, xmm0
0000000142ce36de  0f5cea               subps    xmm5, xmm2
0000000142ce36e1  0fc6f6ff             shufps   xmm6, xmm6, 0xff
0000000142ce36e5  0f59de               mulps    xmm3, xmm6
0000000142ce36e8  0f28d5               movaps   xmm2, xmm5
0000000142ce36eb  0f28e3               movaps   xmm4, xmm3
0000000142ce36ee  0f58e1               addps    xmm4, xmm1
0000000142ce36f1  0f5ccb               subps    xmm1, xmm3
0000000142ce36f4  0f28c4               movaps   xmm0, xmm4
0000000142ce36f7  0fc6c149             shufps   xmm0, xmm1, 0x49
0000000142ce36fb  0fc6e1a0             shufps   xmm4, xmm1, 0xa0
0000000142ce36ff  0f28cd               movaps   xmm1, xmm5
0000000142ce3702  0fc6c078             shufps   xmm0, xmm0, 0x78
0000000142ce3706  0fc6d04c             shufps   xmm2, xmm0, 0x4c
0000000142ce370a  0fc6c8ed             shufps   xmm1, xmm0, 0xed
0000000142ce370e  0fc6d278             shufps   xmm2, xmm2, 0x78
0000000142ce3712  410f59d1             mulps    xmm2, xmm9
0000000142ce3716  0fc6c972             shufps   xmm1, xmm1, 0x72
0000000142ce371a  410f59c9             mulps    xmm1, xmm9
0000000142ce371e  410f119410c0000000   movups   xmmword ptr [r8 + rdx + 0xc0], xmm2
0000000142ce3727  0fc6e488             shufps   xmm4, xmm4, 0x88
0000000142ce372b  410f118c10d0000000   movups   xmmword ptr [r8 + rdx + 0xd0], xmm1
0000000142ce3734  0fc6e5e4             shufps   xmm4, xmm5, 0xe4
0000000142ce3738  410f59e1             mulps    xmm4, xmm9
0000000142ce373c  410f11a410e0000000   movups   xmmword ptr [r8 + rdx + 0xe0], xmm4
0000000142ce3745  410f11bc10f0000000   movups   xmmword ptr [r8 + rdx + 0xf0], xmm7
0000000142ce374e  410f10a410c0000000   movups   xmm4, xmmword ptr [r8 + rdx + 0xc0]
0000000142ce3757  410f10ac10d0000000   movups   xmm5, xmmword ptr [r8 + rdx + 0xd0]
0000000142ce3760  0f28dc               movaps   xmm3, xmm4
0000000142ce3763  410f10bc10e0000000   movups   xmm7, xmmword ptr [r8 + rdx + 0xe0]
0000000142ce376c  0f28d5               movaps   xmm2, xmm5
0000000142ce376f  0fc6d5c9             shufps   xmm2, xmm5, 0xc9
0000000142ce3773  0f28c5               movaps   xmm0, xmm5
0000000142ce3776  0f28cf               movaps   xmm1, xmm7
0000000142ce3779  0fc6dcc9             shufps   xmm3, xmm4, 0xc9
0000000142ce377d  0f59c3               mulps    xmm0, xmm3
0000000142ce3780  0f28f4               movaps   xmm6, xmm4
0000000142ce3783  0fc6cfc9             shufps   xmm1, xmm7, 0xc9
0000000142ce3787  0f59f2               mulps    xmm6, xmm2
0000000142ce378a  0f59e9               mulps    xmm5, xmm1
0000000142ce378d  0f5cf0               subps    xmm6, xmm0
0000000142ce3790  0f28c7               movaps   xmm0, xmm7
0000000142ce3793  0f59c2               mulps    xmm0, xmm2
0000000142ce3796  0f59fb               mulps    xmm7, xmm3
0000000142ce3799  0f5ce8               subps    xmm5, xmm0
0000000142ce379c  0f28c4               movaps   xmm0, xmm4
0000000142ce379f  0f59c1               mulps    xmm0, xmm1
0000000142ce37a2  0fc6edc9             shufps   xmm5, xmm5, 0xc9
0000000142ce37a6  0f5cf8               subps    xmm7, xmm0
0000000142ce37a9  0f28d5               movaps   xmm2, xmm5
0000000142ce37ac  0f59d4               mulps    xmm2, xmm4
0000000142ce37af  0f28ca               movaps   xmm1, xmm2
0000000142ce37b2  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142ce37b6  f30f58d1             addss    xmm2, xmm1
0000000142ce37ba  0f28c1               movaps   xmm0, xmm1
0000000142ce37bd  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142ce37c1  660f6f0d67d86a00     movdqa   xmm1, xmmword ptr [rip + 0x6ad867]
0000000142ce37c9  f30f58d0             addss    xmm2, xmm0
0000000142ce37cd  0fc6d200             shufps   xmm2, xmm2, 0
0000000142ce37d1  0f28c2               movaps   xmm0, xmm2
0000000142ce37d4  0f540515732900       andps    xmm0, xmmword ptr [rip + 0x297315]
0000000142ce37db  0fc2c801             cmpltps  xmm1, xmm0
0000000142ce37df  410f28c5             movaps   xmm0, xmm13
0000000142ce37e3  0fc6ffc9             shufps   xmm7, xmm7, 0xc9
0000000142ce37e7  0f5ec2               divps    xmm0, xmm2
0000000142ce37ea  41ffc1               inc      r9d
0000000142ce37ed  0fc6f6c9             shufps   xmm6, xmm6, 0xc9
0000000142ce37f1  0f54c1               andps    xmm0, xmm1
0000000142ce37f4  0f550d05122a00       andnps   xmm1, xmmword ptr [rip + 0x2a1205]
0000000142ce37fb  0f56c1               orps     xmm0, xmm1
0000000142ce37fe  0f59f8               mulps    xmm7, xmm0
0000000142ce3801  0f28c8               movaps   xmm1, xmm0
0000000142ce3804  0f59cd               mulps    xmm1, xmm5
0000000142ce3807  0f59f0               mulps    xmm6, xmm0
0000000142ce380a  0f28e1               movaps   xmm4, xmm1
0000000142ce380d  0f16e7               movlhps  xmm4, xmm7
0000000142ce3810  0f543529133c00       andps    xmm6, xmmword ptr [rip + 0x3c1329]
0000000142ce3817  0f28dc               movaps   xmm3, xmm4
0000000142ce381a  0f12f9               movhlps  xmm7, xmm1
0000000142ce381d  410f108c10f0000000   movups   xmm1, xmmword ptr [r8 + rdx + 0xf0]
0000000142ce3826  0f28d1               movaps   xmm2, xmm1
0000000142ce3829  0fc6dec8             shufps   xmm3, xmm6, 0xc8
0000000142ce382d  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000142ce3831  0f28c1               movaps   xmm0, xmm1
0000000142ce3834  410f119c1000010000   movups   xmmword ptr [r8 + rdx + 0x100], xmm3
0000000142ce383d  0fc6c100             shufps   xmm0, xmm1, 0
0000000142ce3841  0fc6e6dd             shufps   xmm4, xmm6, 0xdd
0000000142ce3845  410f11a41010010000   movups   xmmword ptr [r8 + rdx + 0x110], xmm4
0000000142ce384e  0f59d4               mulps    xmm2, xmm4
0000000142ce3851  0fc6fee8             shufps   xmm7, xmm6, 0xe8
0000000142ce3855  410f11bc1020010000   movups   xmmword ptr [r8 + rdx + 0x120], xmm7
0000000142ce385e  0f59c3               mulps    xmm0, xmm3
0000000142ce3861  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142ce3865  0f59cf               mulps    xmm1, xmm7
0000000142ce3868  0f58d0               addps    xmm2, xmm0
0000000142ce386b  0f58d1               addps    xmm2, xmm1
0000000142ce386e  0f57152bdf2900       xorps    xmm2, xmmword ptr [rip + 0x29df2b]
0000000142ce3875  410f11941030010000   movups   xmmword ptr [r8 + rdx + 0x130], xmm2
0000000142ce387e  0fbf83fe000000       movsx    eax, word ptr [rbx + 0xfe]
0000000142ce3885  4881c2b0010000       add      rdx, 0x1b0
0000000142ce388c  443bc8               cmp      r9d, eax
0000000142ce388f  0f8c9bfcffff         jl       0x142ce3530
0000000142ce3895  f3440f105c2434       movss    xmm11, dword ptr [rsp + 0x34]
0000000142ce389c  450f57d2             xorps    xmm10, xmm10
0000000142ce38a0  f3440f106c2438       movss    xmm13, dword ptr [rsp + 0x38]
0000000142ce38a7  440f28742460         movaps   xmm14, xmmword ptr [rsp + 0x60]
0000000142ce38ad  f3440f103d2e722900   movss    xmm15, dword ptr [rip + 0x29722e]
0000000142ce38b6  458bce               mov      r9d, r14d
0000000142ce38b9  66443bb300010000     cmp      r14w, word ptr [rbx + 0x100]
0000000142ce38c1  0f8db2000000         jge      0x142ce3979
0000000142ce38c7  498bd6               mov      rdx, r14
0000000142ce38ca  660f1f440000         nop      word ptr [rax + rax]
0000000142ce38d0  4c8b8388010000       mov      r8, qword ptr [rbx + 0x188]
0000000142ce38d7  410f10441030         movups   xmm0, xmmword ptr [r8 + rdx + 0x30]
0000000142ce38dd  490fbf841088000000   movsx    rax, word ptr [r8 + rdx + 0x88]
0000000142ce38e6  410f104c1040         movups   xmm1, xmmword ptr [r8 + rdx + 0x40]
0000000142ce38ec  410f110410           movups   xmmword ptr [r8 + rdx], xmm0
0000000142ce38f1  410f10441050         movups   xmm0, xmmword ptr [r8 + rdx + 0x50]
0000000142ce38f7  410f114c1010         movups   xmmword ptr [r8 + rdx + 0x10], xmm1
0000000142ce38fd  410f11441020         movups   xmmword ptr [r8 + rdx + 0x20], xmm0
0000000142ce3903  83f8ff               cmp      eax, -1
0000000142ce3906  7430                 je       0x142ce3938
0000000142ce3908  488d0c40             lea      rcx, [rax + rax*2]
0000000142ce390c  488b8368010000       mov      rax, qword ptr [rbx + 0x168]
0000000142ce3913  4803c9               add      rcx, rcx
0000000142ce3916  0f1004c8             movups   xmm0, xmmword ptr [rax + rcx*8]
0000000142ce391a  0f104cc810           movups   xmm1, xmmword ptr [rax + rcx*8 + 0x10]
0000000142ce391f  0f1054c820           movups   xmm2, xmmword ptr [rax + rcx*8 + 0x20]
0000000142ce3924  410f11441030         movups   xmmword ptr [r8 + rdx + 0x30], xmm0
0000000142ce392a  410f114c1040         movups   xmmword ptr [r8 + rdx + 0x40], xmm1
0000000142ce3930  410f11541050         movups   xmmword ptr [r8 + rdx + 0x50], xmm2
0000000142ce3936  eb27                 jmp      0x142ce395f
0000000142ce3938  0f280581727b00       movaps   xmm0, xmmword ptr [rip + 0x7b7281]
0000000142ce393f  410f11441030         movups   xmmword ptr [r8 + rdx + 0x30], xmm0
0000000142ce3945  0f280d84727b00       movaps   xmm1, xmmword ptr [rip + 0x7b7284]
0000000142ce394c  410f114c1040         movups   xmmword ptr [r8 + rdx + 0x40], xmm1
0000000142ce3952  0f280587727b00       movaps   xmm0, xmmword ptr [rip + 0x7b7287]
0000000142ce3959  410f11441050         movups   xmmword ptr [r8 + rdx + 0x50], xmm0
0000000142ce395f  0fbf8300010000       movsx    eax, word ptr [rbx + 0x100]
0000000142ce3966  41ffc1               inc      r9d
0000000142ce3969  4881c290000000       add      rdx, 0x90
0000000142ce3970  443bc8               cmp      r9d, eax
0000000142ce3973  0f8c57ffffff         jl       0x142ce38d0
0000000142ce3979  4c0fbf83ea000000     movsx    r8, word ptr [rbx + 0xea]
0000000142ce3981  0fbf83e4000000       movsx    eax, word ptr [rbx + 0xe4]
0000000142ce3988  443bc0               cmp      r8d, eax
0000000142ce398b  7d32                 jge      0x142ce39bf
0000000142ce398d  498bd0               mov      rdx, r8
0000000142ce3990  48c1e204             shl      rdx, 4
0000000142ce3994  488b8310010000       mov      rax, qword ptr [rbx + 0x110]
0000000142ce399b  488d5210             lea      rdx, [rdx + 0x10]
0000000142ce399f  488b8b18010000       mov      rcx, qword ptr [rbx + 0x118]
0000000142ce39a6  41ffc0               inc      r8d
0000000142ce39a9  0f104402f0           movups   xmm0, xmmword ptr [rdx + rax - 0x10]
0000000142ce39ae  0f11440af0           movups   xmmword ptr [rdx + rcx - 0x10], xmm0
0000000142ce39b3  0fbf83e4000000       movsx    eax, word ptr [rbx + 0xe4]
0000000142ce39ba  443bc0               cmp      r8d, eax
0000000142ce39bd  7cd5                 jl       0x142ce3994
0000000142ce39bf  488d55b0             lea      rdx, [rbp - 0x50]
0000000142ce39c3  488bcb               mov      rcx, rbx
0000000142ce39c6  e8f57f0000           call     0x142ceb9c0
0000000142ce39cb  4c0fbf83ea000000     movsx    r8, word ptr [rbx + 0xea]
0000000142ce39d3  440fb6f0             movzx    r14d, al
0000000142ce39d7  0fbf8be4000000       movsx    ecx, word ptr [rbx + 0xe4]
0000000142ce39de  443bc1               cmp      r8d, ecx
0000000142ce39e1  0f8da4000000         jge      0x142ce3a8b
0000000142ce39e7  440f285d90           movaps   xmm11, xmmword ptr [rbp - 0x70]
0000000142ce39ec  4a8d0c8500000000     lea      rcx, [r8*4]
0000000142ce39f4  440f287da0           movaps   xmm15, xmmword ptr [rbp - 0x60]
0000000142ce39f9  498bd0               mov      rdx, r8
0000000142ce39fc  48c1e204             shl      rdx, 4
0000000142ce3a00  488b4310             mov      rax, qword ptr [rbx + 0x10]
0000000142ce3a04  440f2e1401           ucomiss  xmm10, dword ptr [rcx + rax]
0000000142ce3a09  7459                 je       0x142ce3a64
0000000142ce3a0b  488b8310010000       mov      rax, qword ptr [rbx + 0x110]
0000000142ce3a12  0f100c02             movups   xmm1, xmmword ptr [rdx + rax]
0000000142ce3a16  488b8320010000       mov      rax, qword ptr [rbx + 0x120]
0000000142ce3a1d  0f110c02             movups   xmmword ptr [rdx + rax], xmm1
0000000142ce3a21  488b8328010000       mov      rax, qword ptr [rbx + 0x128]
0000000142ce3a28  0f100402             movups   xmm0, xmmword ptr [rdx + rax]
0000000142ce3a2c  410f59c7             mulps    xmm0, xmm15
0000000142ce3a30  0f110402             movups   xmmword ptr [rdx + rax], xmm0
0000000142ce3a34  488b8328010000       mov      rax, qword ptr [rbx + 0x128]
0000000142ce3a3b  0f100402             movups   xmm0, xmmword ptr [rdx + rax]
0000000142ce3a3f  410f58c6             addps    xmm0, xmm14
0000000142ce3a43  0f110402             movups   xmmword ptr [rdx + rax], xmm0
0000000142ce3a47  488b8328010000       mov      rax, qword ptr [rbx + 0x128]
0000000142ce3a4e  0f100402             movups   xmm0, xmmword ptr [rdx + rax]
0000000142ce3a52  488b8310010000       mov      rax, qword ptr [rbx + 0x110]
0000000142ce3a59  410f59c3             mulps    xmm0, xmm11
0000000142ce3a5d  0f58c1               addps    xmm0, xmm1
0000000142ce3a60  0f110402             movups   xmmword ptr [rdx + rax], xmm0
0000000142ce3a64  0fbf83e4000000       movsx    eax, word ptr [rbx + 0xe4]
0000000142ce3a6b  41ffc0               inc      r8d
0000000142ce3a6e  4883c104             add      rcx, 4
0000000142ce3a72  4883c210             add      rdx, 0x10
0000000142ce3a76  443bc0               cmp      r8d, eax
0000000142ce3a79  7c85                 jl       0x142ce3a00
0000000142ce3a7b  f3440f105c2434       movss    xmm11, dword ptr [rsp + 0x34]
0000000142ce3a82  f3440f103d59702900   movss    xmm15, dword ptr [rip + 0x297059]
0000000142ce3a8b  4584ed               test     r13b, r13b
0000000142ce3a8e  7426                 je       0x142ce3ab6
0000000142ce3a90  488bcb               mov      rcx, rbx
0000000142ce3a93  e8a8caffff           call     0x142ce0540
0000000142ce3a98  f30f109be4020000     movss    xmm3, dword ptr [rbx + 0x2e4]
0000000142ce3aa0  488bcb               mov      rcx, rbx
0000000142ce3aa3  f30f10542430         movss    xmm2, dword ptr [rsp + 0x30]
0000000142ce3aa9  f30f108bdc020000     movss    xmm1, dword ptr [rbx + 0x2dc]
0000000142ce3ab1  e86ae4ffff           call     0x142ce1f20
0000000142ce3ab6  33ff                 xor      edi, edi
0000000142ce3ab8  39bb94020000         cmp      dword ptr [rbx + 0x294], edi
0000000142ce3abe  0f8ec6000000         jle      0x142ce3b8a
0000000142ce3ac4  f3440f107c2440       movss    xmm15, dword ptr [rsp + 0x40]
0000000142ce3acb  f3440f10542444       movss    xmm10, dword ptr [rsp + 0x44]
0000000142ce3ad2  f3440f10742448       movss    xmm14, dword ptr [rsp + 0x48]
0000000142ce3ad9  0f1f8000000000       nop      dword ptr [rax]
0000000142ce3ae0  440fb783ec000000     movzx    r8d, word ptr [rbx + 0xec]
0000000142ce3ae8  410f28df             movaps   xmm3, xmm15
0000000142ce3aec  488b9398000000       mov      rdx, qword ptr [rbx + 0x98]
0000000142ce3af3  488bcb               mov      rcx, rbx
0000000142ce3af6  e805280000           call     0x142ce6300
0000000142ce3afb  8b83ac020000         mov      eax, dword ptr [rbx + 0x2ac]
0000000142ce3b01  85c0                 test     eax, eax
0000000142ce3b03  751d                 jne      0x142ce3b22
0000000142ce3b05  440fb783ee000000     movzx    r8d, word ptr [rbx + 0xee]
0000000142ce3b0d  410f28db             movaps   xmm3, xmm11
0000000142ce3b11  488b93a0000000       mov      rdx, qword ptr [rbx + 0xa0]
0000000142ce3b18  488bcb               mov      rcx, rbx
0000000142ce3b1b  e8e0270000           call     0x142ce6300
0000000142ce3b20  eb11                 jmp      0x142ce3b33
0000000142ce3b22  83f801               cmp      eax, 1
0000000142ce3b25  750c                 jne      0x142ce3b33
0000000142ce3b27  410f28cb             movaps   xmm1, xmm11
0000000142ce3b2b  488bcb               mov      rcx, rbx
0000000142ce3b2e  e8ad0f0000           call     0x142ce4ae0
0000000142ce3b33  440fb783f0000000     movzx    r8d, word ptr [rbx + 0xf0]
0000000142ce3b3b  410f28da             movaps   xmm3, xmm10
0000000142ce3b3f  488b93a8000000       mov      rdx, qword ptr [rbx + 0xa8]
0000000142ce3b46  488bcb               mov      rcx, rbx
0000000142ce3b49  e8b2270000           call     0x142ce6300
0000000142ce3b4e  440fb783f2000000     movzx    r8d, word ptr [rbx + 0xf2]
0000000142ce3b56  410f28de             movaps   xmm3, xmm14
0000000142ce3b5a  488b93b0000000       mov      rdx, qword ptr [rbx + 0xb0]
0000000142ce3b61  488bcb               mov      rcx, rbx
0000000142ce3b64  e897270000           call     0x142ce6300
0000000142ce3b69  ffc7                 inc      edi
0000000142ce3b6b  3bbb94020000         cmp      edi, dword ptr [rbx + 0x294]
0000000142ce3b71  0f8c69ffffff         jl       0x142ce3ae0
0000000142ce3b77  440f28742460         movaps   xmm14, xmmword ptr [rsp + 0x60]
0000000142ce3b7d  450f57d2             xorps    xmm10, xmm10
0000000142ce3b81  f3440f103d5a6f2900   movss    xmm15, dword ptr [rip + 0x296f5a]
0000000142ce3b8a  f30f104c244c         movss    xmm1, dword ptr [rsp + 0x4c]
0000000142ce3b90  488bcb               mov      rcx, rbx
0000000142ce3b93  e8e80d0000           call     0x142ce4980
0000000142ce3b98  488bcb               mov      rcx, rbx
0000000142ce3b9b  e840470000           call     0x142ce82e0
0000000142ce3ba0  410fb6d6             movzx    edx, r14b
0000000142ce3ba4  488bcb               mov      rcx, rbx
0000000142ce3ba7  e8f42b0000           call     0x142ce67a0
0000000142ce3bac  f3440f58ab40030000   addss    xmm13, dword ptr [rbx + 0x340]
0000000142ce3bb5  480fbf93ea000000     movsx    rdx, word ptr [rbx + 0xea]
0000000142ce3bbd  0fbf83e4000000       movsx    eax, word ptr [rbx + 0xe4]
0000000142ce3bc4  f3440f116c2438       movss    dword ptr [rsp + 0x38], xmm13
0000000142ce3bcb  3bd0                 cmp      edx, eax
0000000142ce3bcd  0f8d91010000         jge      0x142ce3d64
0000000142ce3bd3  440f287580           movaps   xmm14, xmmword ptr [rbp - 0x80]
0000000142ce3bd8  4c8d049500000000     lea      r8, [rdx*4]
0000000142ce3be0  440f281df8949000     movaps   xmm11, xmmword ptr [rip + 0x9094f8]
0000000142ce3be8  488bca               mov      rcx, rdx
0000000142ce3beb  440f283d5d949000     movaps   xmm15, xmmword ptr [rip + 0x90945d]
0000000142ce3bf3  48c1e104             shl      rcx, 4
0000000142ce3bf7  660f1f840000000000   nop      word ptr [rax + rax]
0000000142ce3c00  488b4310             mov      rax, qword ptr [rbx + 0x10]
0000000142ce3c04  450f2e1400           ucomiss  xmm10, dword ptr [r8 + rax]
0000000142ce3c09  0f841f010000         je       0x142ce3d2e
0000000142ce3c0f  4c8b8b10010000       mov      r9, qword ptr [rbx + 0x110]
0000000142ce3c16  410f102c09           movups   xmm5, xmmword ptr [r9 + rcx]
0000000142ce3c1b  0f28cd               movaps   xmm1, xmm5
0000000142ce3c1e  0f540d6bf63900       andps    xmm1, xmmword ptr [rip + 0x39f66b]
0000000142ce3c25  0fc20d63f6390000     cmpeqps  xmm1, xmmword ptr [rip + 0x39f663]
0000000142ce3c2d  0f50c1               movmskps eax, xmm1
0000000142ce3c30  a807                 test     al, 7
0000000142ce3c32  7530                 jne      0x142ce3c64
0000000142ce3c34  0f28d5               movaps   xmm2, xmm5
0000000142ce3c37  0f59d5               mulps    xmm2, xmm5
0000000142ce3c3a  0f28ca               movaps   xmm1, xmm2
0000000142ce3c3d  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142ce3c41  f30f58d1             addss    xmm2, xmm1
0000000142ce3c45  0f28c1               movaps   xmm0, xmm1
0000000142ce3c48  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142ce3c4c  f30f58d0             addss    xmm2, xmm0
0000000142ce3c50  410f28c3             movaps   xmm0, xmm11
0000000142ce3c54  0fc6d200             shufps   xmm2, xmm2, 0
0000000142ce3c58  0fc2c201             cmpltps  xmm0, xmm2
0000000142ce3c5c  0f50c0               movmskps eax, xmm0
0000000142ce3c5f  83f80f               cmp      eax, 0xf
0000000142ce3c62  7566                 jne      0x142ce3cca
0000000142ce3c64  0f1093f0010000       movups   xmm2, xmmword ptr [rbx + 0x1f0]
0000000142ce3c6b  488b03               mov      rax, qword ptr [rbx]
0000000142ce3c6e  0f28da               movaps   xmm3, xmm2
0000000142ce3c71  0fc6dac9             shufps   xmm3, xmm2, 0xc9
0000000142ce3c75  0f28c3               movaps   xmm0, xmm3
0000000142ce3c78  0f102401             movups   xmm4, xmmword ptr [rcx + rax]
0000000142ce3c7c  0f59a300020000       mulps    xmm4, xmmword ptr [rbx + 0x200]
0000000142ce3c83  0f59c4               mulps    xmm0, xmm4
0000000142ce3c86  0f28cc               movaps   xmm1, xmm4
0000000142ce3c89  0fc6ccc9             shufps   xmm1, xmm4, 0xc9
0000000142ce3c8d  0f59ca               mulps    xmm1, xmm2
0000000142ce3c90  0f5cc8               subps    xmm1, xmm0
0000000142ce3c93  0f28c2               movaps   xmm0, xmm2
0000000142ce3c96  0fc6c2ff             shufps   xmm0, xmm2, 0xff
0000000142ce3c9a  0f59c4               mulps    xmm0, xmm4
0000000142ce3c9d  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ce3ca1  0f58c1               addps    xmm0, xmm1
0000000142ce3ca4  0f28e8               movaps   xmm5, xmm0
0000000142ce3ca7  0fc6e8c9             shufps   xmm5, xmm0, 0xc9
0000000142ce3cab  0f59ea               mulps    xmm5, xmm2
0000000142ce3cae  0f59c3               mulps    xmm0, xmm3
0000000142ce3cb1  0f5ce8               subps    xmm5, xmm0
0000000142ce3cb4  0fc6edc9             shufps   xmm5, xmm5, 0xc9
0000000142ce3cb8  0f58ed               addps    xmm5, xmm5
0000000142ce3cbb  0f58ec               addps    xmm5, xmm4
0000000142ce3cbe  0f58abe0010000       addps    xmm5, xmmword ptr [rbx + 0x1e0]
0000000142ce3cc5  410f112c09           movups   xmmword ptr [r9 + rcx], xmm5
0000000142ce3cca  488b8320010000       mov      rax, qword ptr [rbx + 0x120]
0000000142ce3cd1  0f28c5               movaps   xmm0, xmm5
0000000142ce3cd4  0f5c0408             subps    xmm0, xmmword ptr [rax + rcx]
0000000142ce3cd8  488b8328010000       mov      rax, qword ptr [rbx + 0x128]
0000000142ce3cdf  410f59c6             mulps    xmm0, xmm14
0000000142ce3ce3  0f110401             movups   xmmword ptr [rcx + rax], xmm0
0000000142ce3ce7  488b8328010000       mov      rax, qword ptr [rbx + 0x128]
0000000142ce3cee  0f101401             movups   xmm2, xmmword ptr [rcx + rax]
0000000142ce3cf2  0f59d2               mulps    xmm2, xmm2
0000000142ce3cf5  0f28ca               movaps   xmm1, xmm2
0000000142ce3cf8  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142ce3cfc  f30f58d1             addss    xmm2, xmm1
0000000142ce3d00  0f28c1               movaps   xmm0, xmm1
0000000142ce3d03  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142ce3d07  f30f58d0             addss    xmm2, xmm0
0000000142ce3d0b  410f28c7             movaps   xmm0, xmm15
0000000142ce3d0f  0fc6d200             shufps   xmm2, xmm2, 0
0000000142ce3d13  0fc2c201             cmpltps  xmm0, xmm2
0000000142ce3d17  0f50c0               movmskps eax, xmm0
0000000142ce3d1a  83f80f               cmp      eax, 0xf
0000000142ce3d1d  7504                 jne      0x142ce3d23
0000000142ce3d1f  450f28ea             movaps   xmm13, xmm10
0000000142ce3d23  488b8310010000       mov      rax, qword ptr [rbx + 0x110]
0000000142ce3d2a  0f112c01             movups   xmmword ptr [rcx + rax], xmm5
0000000142ce3d2e  0fbf83e4000000       movsx    eax, word ptr [rbx + 0xe4]
0000000142ce3d35  ffc2                 inc      edx
0000000142ce3d37  4983c004             add      r8, 4
0000000142ce3d3b  4883c110             add      rcx, 0x10
0000000142ce3d3f  3bd0                 cmp      edx, eax
0000000142ce3d41  0f8cb9feffff         jl       0x142ce3c00
0000000142ce3d47  f3440f105c2434       movss    xmm11, dword ptr [rsp + 0x34]
0000000142ce3d4e  440f28742460         movaps   xmm14, xmmword ptr [rsp + 0x60]
0000000142ce3d54  f3440f103d876d2900   movss    xmm15, dword ptr [rip + 0x296d87]
0000000142ce3d5d  f3440f116c2438       movss    dword ptr [rsp + 0x38], xmm13
0000000142ce3d64  440f2f2d8cd22900     comiss   xmm13, dword ptr [rip + 0x29d28c]
0000000142ce3d6c  7325                 jae      0x142ce3d93
0000000142ce3d6e  660f6f3d2ada2900     movdqa   xmm7, xmmword ptr [rip + 0x29da2a]
0000000142ce3d76  ffc6                 inc      esi
0000000142ce3d78  41be00000000         mov      r14d, 0
0000000142ce3d7e  440f28442470         movaps   xmm8, xmmword ptr [rsp + 0x70]
0000000142ce3d84  488b7c2450           mov      rdi, qword ptr [rsp + 0x50]
0000000142ce3d89  413b7708             cmp      esi, dword ptr [r15 + 8]
0000000142ce3d8d  0f8c51f2ffff         jl       0x142ce2fe4
0000000142ce3d93  f30f104c243c         movss    xmm1, dword ptr [rsp + 0x3c]
0000000142ce3d99  440f28bc2430010000   movaps   xmm15, xmmword ptr [rsp + 0x130]
0000000142ce3da2  440f28b42440010000   movaps   xmm14, xmmword ptr [rsp + 0x140]
0000000142ce3dab  440f28ac2450010000   movaps   xmm13, xmmword ptr [rsp + 0x150]
0000000142ce3db4  440f28a42460010000   movaps   xmm12, xmmword ptr [rsp + 0x160]
0000000142ce3dbd  440f289c2470010000   movaps   xmm11, xmmword ptr [rsp + 0x170]
0000000142ce3dc6  440f288c2490010000   movaps   xmm9, xmmword ptr [rsp + 0x190]
0000000142ce3dcf  440f288424a0010000   movaps   xmm8, xmmword ptr [rsp + 0x1a0]
0000000142ce3dd8  0f28bc24b0010000     movaps   xmm7, xmmword ptr [rsp + 0x1b0]
0000000142ce3de0  4c8bb424d0010000     mov      r14, qword ptr [rsp + 0x1d0]
0000000142ce3de8  4c8bac24d8010000     mov      r13, qword ptr [rsp + 0x1d8]
0000000142ce3df0  4c8ba424e0010000     mov      r12, qword ptr [rsp + 0x1e0]
0000000142ce3df8  488bbc24e8010000     mov      rdi, qword ptr [rsp + 0x1e8]
0000000142ce3e00  410f2fca             comiss   xmm1, xmm10
0000000142ce3e04  440f28942480010000   movaps   xmm10, xmmword ptr [rsp + 0x180]
0000000142ce3e0d  7308                 jae      0x142ce3e17
0000000142ce3e0f  f30f108be8020000     movss    xmm1, dword ptr [rbx + 0x2e8]
0000000142ce3e17  0f28c1               movaps   xmm0, xmm1
0000000142ce3e1a  488bcb               mov      rcx, rbx
0000000142ce3e1d  0f280ddc0b2a00       movaps   xmm1, xmmword ptr [rip + 0x2a0bdc]
0000000142ce3e24  0f28f1               movaps   xmm6, xmm1
0000000142ce3e27  0fc6c000             shufps   xmm0, xmm0, 0
0000000142ce3e2b  0f5d05ee6e3800       minps    xmm0, xmmword ptr [rip + 0x386eee]
0000000142ce3e32  0f5ff0               maxps    xmm6, xmm0
0000000142ce3e35  0fc2ce01             cmpltps  xmm1, xmm6
0000000142ce3e39  0f50c1               movmskps eax, xmm1
0000000142ce3e3c  83f80f               cmp      eax, 0xf
0000000142ce3e3f  7508                 jne      0x142ce3e49
0000000142ce3e41  e8fac6ffff           call     0x142ce0540
0000000142ce3e46  488bcb               mov      rcx, rbx
0000000142ce3e49  488d5580             lea      rdx, [rbp - 0x80]
0000000142ce3e4d  0f297580             movaps   xmmword ptr [rbp - 0x80], xmm6
0000000142ce3e51  e84a690000           call     0x142cea7a0
0000000142ce3e56  0f28b424c0010000     movaps   xmm6, xmmword ptr [rsp + 0x1c0]
0000000142ce3e5e  8bc6                 mov      eax, esi
0000000142ce3e60  488bb42420020000     mov      rsi, qword ptr [rsp + 0x220]
0000000142ce3e68  c783500300000000803f mov      dword ptr [rbx + 0x350], 0x3f800000
0000000142ce3e72  4881c4f0010000       add      rsp, 0x1f0
0000000142ce3e79  415f                 pop      r15
0000000142ce3e7b  5b                   pop      rbx
0000000142ce3e7c  5d                   pop      rbp
0000000142ce3e7d  c3                   ret      
