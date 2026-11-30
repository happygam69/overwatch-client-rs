; 0x142cc2510..0x142cc2add linear .pdata disassembly
0000000142cc2510  48895c2420           mov      qword ptr [rsp + 0x20], rbx
0000000142cc2515  55                   push     rbp
0000000142cc2516  56                   push     rsi
0000000142cc2517  57                   push     rdi
0000000142cc2518  4154                 push     r12
0000000142cc251a  4155                 push     r13
0000000142cc251c  4156                 push     r14
0000000142cc251e  4157                 push     r15
0000000142cc2520  4881ec10020000       sub      rsp, 0x210
0000000142cc2527  488b05123ae000       mov      rax, qword ptr [rip + 0xe03a12]
0000000142cc252e  4833c4               xor      rax, rsp
0000000142cc2531  4889842400020000     mov      qword ptr [rsp + 0x200], rax
0000000142cc2539  81b98c010000ffffff7f cmp      dword ptr [rcx + 0x18c], 0x7fffffff
0000000142cc2543  498bd8               mov      rbx, r8
0000000142cc2546  48895c2470           mov      qword ptr [rsp + 0x70], rbx
0000000142cc254b  4c8bf9               mov      r15, rcx
0000000142cc254e  4889942490000000     mov      qword ptr [rsp + 0x90], rdx
0000000142cc2556  7210                 jb       0x142cc2568
0000000142cc2558  e8c3f2ffff           call     0x142cc1820
0000000142cc255d  41c7878c01000000000000 mov      dword ptr [r15 + 0x18c], 0
0000000142cc2568  418baf98020000       mov      ebp, dword ptr [r15 + 0x298]
0000000142cc256f  498d8f90000000       lea      rcx, [r15 + 0x90]
0000000142cc2576  4c63b30c010000       movsxd   r14, dword ptr [rbx + 0x10c]
0000000142cc257d  418b9f58030000       mov      ebx, dword ptr [r15 + 0x358]
0000000142cc2584  418bbfa0030000       mov      edi, dword ptr [r15 + 0x3a0]
0000000142cc258b  c1e502               shl      ebp, 2
0000000142cc258e  8bd5                 mov      edx, ebp
0000000142cc2590  e84bbb0200           call     0x142cee0e0
0000000142cc2595  8d149d00000000       lea      edx, [rbx*4]
0000000142cc259c  4889442430           mov      qword ptr [rsp + 0x30], rax
0000000142cc25a1  498d8f90000000       lea      rcx, [r15 + 0x90]
0000000142cc25a8  4c8be8               mov      r13, rax
0000000142cc25ab  e830bb0200           call     0x142cee0e0
0000000142cc25b0  8d14bd00000000       lea      edx, [rdi*4]
0000000142cc25b7  4889442460           mov      qword ptr [rsp + 0x60], rax
0000000142cc25bc  498d8f90000000       lea      rcx, [r15 + 0x90]
0000000142cc25c3  488bd8               mov      rbx, rax
0000000142cc25c6  e815bb0200           call     0x142cee0e0
0000000142cc25cb  8bd5                 mov      edx, ebp
0000000142cc25cd  4889442468           mov      qword ptr [rsp + 0x68], rax
0000000142cc25d2  498d8f90000000       lea      rcx, [r15 + 0x90]
0000000142cc25d9  e802bb0200           call     0x142cee0e0
0000000142cc25de  41ff878c010000       inc      dword ptr [r15 + 0x18c]
0000000142cc25e5  33ff                 xor      edi, edi
0000000142cc25e7  897c2420             mov      dword ptr [rsp + 0x20], edi
0000000142cc25eb  8bcf                 mov      ecx, edi
0000000142cc25ed  894c2424             mov      dword ptr [rsp + 0x24], ecx
0000000142cc25f1  4c8be0               mov      r12, rax
0000000142cc25f4  4c89b42488000000     mov      qword ptr [rsp + 0x88], r14
0000000142cc25fc  8bef                 mov      ebp, edi
0000000142cc25fe  448bdf               mov      r11d, edi
0000000142cc2601  4d85f6               test     r14, r14
0000000142cc2604  0f8e7b030000         jle      0x142cc2985
0000000142cc260a  48894c2458           mov      qword ptr [rsp + 0x58], rcx
0000000142cc260f  48897c2440           mov      qword ptr [rsp + 0x40], rdi
0000000142cc2614  48897c2450           mov      qword ptr [rsp + 0x50], rdi
0000000142cc2619  0f1f8000000000       nop      dword ptr [rax]
0000000142cc2620  488b442470           mov      rax, qword ptr [rsp + 0x70]
0000000142cc2625  488b8000010000       mov      rax, qword ptr [rax + 0x100]
0000000142cc262c  486314c8             movsxd   rdx, dword ptr [rax + rcx*8]
0000000142cc2630  418b878c010000       mov      eax, dword ptr [r15 + 0x18c]
0000000142cc2637  4c8bf2               mov      r14, rdx
0000000142cc263a  4869cac0010000       imul     rcx, rdx, 0x1c0
0000000142cc2641  4889542428           mov      qword ptr [rsp + 0x28], rdx
0000000142cc2646  49038f88020000       add      rcx, qword ptr [r15 + 0x288]
0000000142cc264d  48898c2480000000     mov      qword ptr [rsp + 0x80], rcx
0000000142cc2655  398190010000         cmp      dword ptr [rcx + 0x190], eax
0000000142cc265b  741b                 je       0x142cc2678
0000000142cc265d  4863c5               movsxd   rax, ebp
0000000142cc2660  4189548500           mov      dword ptr [r13 + rax*4], edx
0000000142cc2665  41892c94             mov      dword ptr [r12 + rdx*4], ebp
0000000142cc2669  ffc5                 inc      ebp
0000000142cc266b  418b878c010000       mov      eax, dword ptr [r15 + 0x18c]
0000000142cc2672  898190010000         mov      dword ptr [rcx + 0x190], eax
0000000142cc2678  80b9ac01000000       cmp      byte ptr [rcx + 0x1ac], 0
0000000142cc267f  0f85d7020000         jne      0x142cc295c
0000000142cc2685  8b9158010000         mov      edx, dword ptr [rcx + 0x158]
0000000142cc268b  83faff               cmp      edx, -1
0000000142cc268e  0f849f010000         je       0x142cc2833
0000000142cc2694  4863c5               movsxd   rax, ebp
0000000142cc2697  4889442448           mov      qword ptr [rsp + 0x48], rax
0000000142cc269c  0f1f4000             nop      dword ptr [rax]
0000000142cc26a0  4863c2               movsxd   rax, edx
0000000142cc26a3  488d0c40             lea      rcx, [rax + rax*2]
0000000142cc26a7  498b87b8020000       mov      rax, qword ptr [r15 + 0x2b8]
0000000142cc26ae  48c1e106             shl      rcx, 6
0000000142cc26b2  8b540154             mov      edx, dword ptr [rcx + rax + 0x54]
0000000142cc26b6  8b440148             mov      eax, dword ptr [rcx + rax + 0x48]
0000000142cc26ba  8954243c             mov      dword ptr [rsp + 0x3c], edx
0000000142cc26be  83f8ff               cmp      eax, -1
0000000142cc26c1  0f8456010000         je       0x142cc281d
0000000142cc26c7  660f1f840000000000   nop      word ptr [rax + rax]
0000000142cc26d0  448be8               mov      r13d, eax
0000000142cc26d3  83e001               and      eax, 1
0000000142cc26d6  8bd0                 mov      edx, eax
0000000142cc26d8  41d1fd               sar      r13d, 1
0000000142cc26db  4963c5               movsxd   rax, r13d
0000000142cc26de  486bd858             imul     rbx, rax, 0x58
0000000142cc26e2  488d0452             lea      rax, [rdx + rdx*2]
0000000142cc26e6  4889542478           mov      qword ptr [rsp + 0x78], rdx
0000000142cc26eb  49039f48030000       add      rbx, qword ptr [r15 + 0x348]
0000000142cc26f2  488d0c8500000000     lea      rcx, [rax*4]
0000000142cc26fa  8b44191c             mov      eax, dword ptr [rcx + rbx + 0x1c]
0000000142cc26fe  89442438             mov      dword ptr [rsp + 0x38], eax
0000000142cc2702  418b878c010000       mov      eax, dword ptr [r15 + 0x18c]
0000000142cc2709  394308               cmp      dword ptr [rbx + 8], eax
0000000142cc270c  0f84fa000000         je       0x142cc280c
0000000142cc2712  807b5100             cmp      byte ptr [rbx + 0x51], 0
0000000142cc2716  0f84f0000000         je       0x142cc280c
0000000142cc271c  488bc3               mov      rax, rbx
0000000142cc271f  482bc1               sub      rax, rcx
0000000142cc2722  48634020             movsxd   rax, dword ptr [rax + 0x20]
0000000142cc2726  488d0c40             lea      rcx, [rax + rax*2]
0000000142cc272a  498b87b8020000       mov      rax, qword ptr [r15 + 0x2b8]
0000000142cc2731  48c1e106             shl      rcx, 6
0000000142cc2735  4c63740150           movsxd   r14, dword ptr [rcx + rax + 0x50]
0000000142cc273a  4969fec0010000       imul     rdi, r14, 0x1c0
0000000142cc2741  498bf6               mov      rsi, r14
0000000142cc2744  4903bf88020000       add      rdi, qword ptr [r15 + 0x288]
0000000142cc274b  80bfb301000000       cmp      byte ptr [rdi + 0x1b3], 0
0000000142cc2752  750d                 jne      0x142cc2761
0000000142cc2754  80bfac01000000       cmp      byte ptr [rdi + 0x1ac], 0
0000000142cc275b  0f84a6000000         je       0x142cc2807
0000000142cc2761  4533c9               xor      r9d, r9d
0000000142cc2764  4533c0               xor      r8d, r8d
0000000142cc2767  498bd7               mov      rdx, r15
0000000142cc276a  488bcb               mov      rcx, rbx
0000000142cc276d  e83e2f0000           call     0x142cc56b0
0000000142cc2772  807b5200             cmp      byte ptr [rbx + 0x52], 0
0000000142cc2776  0f848b000000         je       0x142cc2807
0000000142cc277c  4c8b442440           mov      r8, qword ptr [rsp + 0x40]
0000000142cc2781  488b442460           mov      rax, qword ptr [rsp + 0x60]
0000000142cc2786  ff442420             inc      dword ptr [rsp + 0x20]
0000000142cc278a  46892c80             mov      dword ptr [rax + r8*4], r13d
0000000142cc278e  49ffc0               inc      r8
0000000142cc2791  418b878c010000       mov      eax, dword ptr [r15 + 0x18c]
0000000142cc2798  894308               mov      dword ptr [rbx + 8], eax
0000000142cc279b  418b878c010000       mov      eax, dword ptr [r15 + 0x18c]
0000000142cc27a2  4c89442440           mov      qword ptr [rsp + 0x40], r8
0000000142cc27a7  398790010000         cmp      dword ptr [rdi + 0x190], eax
0000000142cc27ad  7429                 je       0x142cc27d8
0000000142cc27af  488b542448           mov      rdx, qword ptr [rsp + 0x48]
0000000142cc27b4  488b442430           mov      rax, qword ptr [rsp + 0x30]
0000000142cc27b9  44893490             mov      dword ptr [rax + rdx*4], r14d
0000000142cc27bd  43892cb4             mov      dword ptr [r12 + r14*4], ebp
0000000142cc27c1  ffc5                 inc      ebp
0000000142cc27c3  418b878c010000       mov      eax, dword ptr [r15 + 0x18c]
0000000142cc27ca  48ffc2               inc      rdx
0000000142cc27cd  4889542448           mov      qword ptr [rsp + 0x48], rdx
0000000142cc27d2  898790010000         mov      dword ptr [rdi + 0x190], eax
0000000142cc27d8  837c247800           cmp      dword ptr [rsp + 0x78], 0
0000000142cc27dd  7514                 jne      0x142cc27f3
0000000142cc27df  4c8b742428           mov      r14, qword ptr [rsp + 0x28]
0000000142cc27e4  438b04b4             mov      eax, dword ptr [r12 + r14*4]
0000000142cc27e8  8903                 mov      dword ptr [rbx], eax
0000000142cc27ea  418b04b4             mov      eax, dword ptr [r12 + rsi*4]
0000000142cc27ee  894304               mov      dword ptr [rbx + 4], eax
0000000142cc27f1  eb19                 jmp      0x142cc280c
0000000142cc27f3  438b04b4             mov      eax, dword ptr [r12 + r14*4]
0000000142cc27f7  4c8b742428           mov      r14, qword ptr [rsp + 0x28]
0000000142cc27fc  8903                 mov      dword ptr [rbx], eax
0000000142cc27fe  438b04b4             mov      eax, dword ptr [r12 + r14*4]
0000000142cc2802  894304               mov      dword ptr [rbx + 4], eax
0000000142cc2805  eb05                 jmp      0x142cc280c
0000000142cc2807  4c8b742428           mov      r14, qword ptr [rsp + 0x28]
0000000142cc280c  8b442438             mov      eax, dword ptr [rsp + 0x38]
0000000142cc2810  83f8ff               cmp      eax, -1
0000000142cc2813  0f85b7feffff         jne      0x142cc26d0
0000000142cc2819  8b54243c             mov      edx, dword ptr [rsp + 0x3c]
0000000142cc281d  83faff               cmp      edx, -1
0000000142cc2820  0f857afeffff         jne      0x142cc26a0
0000000142cc2826  4c8b6c2430           mov      r13, qword ptr [rsp + 0x30]
0000000142cc282b  488b8c2480000000     mov      rcx, qword ptr [rsp + 0x80]
0000000142cc2833  448b9960010000       mov      r11d, dword ptr [rcx + 0x160]
0000000142cc283a  4183fbff             cmp      r11d, -1
0000000142cc283e  0f8413010000         je       0x142cc2957
0000000142cc2844  4863c5               movsxd   rax, ebp
0000000142cc2847  488d348500000000     lea      rsi, [rax*4]
0000000142cc284f  4903f5               add      rsi, r13
0000000142cc2852  4c8b6c2450           mov      r13, qword ptr [rsp + 0x50]
0000000142cc2857  660f1f840000000000   nop      word ptr [rax + rax]
0000000142cc2860  418bdb               mov      ebx, r11d
0000000142cc2863  4183e301             and      r11d, 1
0000000142cc2867  d1fb                 sar      ebx, 1
0000000142cc2869  4863c3               movsxd   rax, ebx
0000000142cc286c  4869d0e0000000       imul     rdx, rax, 0xe0
0000000142cc2873  4b8d045b             lea      rax, [r11 + r11*2]
0000000142cc2877  458bd3               mov      r10d, r11d
0000000142cc287a  49039790030000       add      rdx, qword ptr [r15 + 0x390]
0000000142cc2881  448b9c82b4000000     mov      r11d, dword ptr [rdx + rax*4 + 0xb4]
0000000142cc2889  418b878c010000       mov      eax, dword ptr [r15 + 0x18c]
0000000142cc2890  3982a0000000         cmp      dword ptr [rdx + 0xa0], eax
0000000142cc2896  0f84a7000000         je       0x142cc2943
0000000142cc289c  4b8d0c52             lea      rcx, [r10 + r10*2]
0000000142cc28a0  488bc2               mov      rax, rdx
0000000142cc28a3  48c1e102             shl      rcx, 2
0000000142cc28a7  482bc1               sub      rax, rcx
0000000142cc28aa  4863b8bc000000       movsxd   rdi, dword ptr [rax + 0xbc]
0000000142cc28b1  4c69c7c0010000       imul     r8, rdi, 0x1c0
0000000142cc28b8  4d038788020000       add      r8, qword ptr [r15 + 0x288]
0000000142cc28bf  4180b8b301000000     cmp      byte ptr [r8 + 0x1b3], 0
0000000142cc28c7  750a                 jne      0x142cc28d3
0000000142cc28c9  4180b8ac01000000     cmp      byte ptr [r8 + 0x1ac], 0
0000000142cc28d1  7470                 je       0x142cc2943
0000000142cc28d3  488b442468           mov      rax, qword ptr [rsp + 0x68]
0000000142cc28d8  ff442424             inc      dword ptr [rsp + 0x24]
0000000142cc28dc  42891ca8             mov      dword ptr [rax + r13*4], ebx
0000000142cc28e0  49ffc5               inc      r13
0000000142cc28e3  418b878c010000       mov      eax, dword ptr [r15 + 0x18c]
0000000142cc28ea  8982a0000000         mov      dword ptr [rdx + 0xa0], eax
0000000142cc28f0  418b878c010000       mov      eax, dword ptr [r15 + 0x18c]
0000000142cc28f7  41398090010000       cmp      dword ptr [r8 + 0x190], eax
0000000142cc28fe  741a                 je       0x142cc291a
0000000142cc2900  893e                 mov      dword ptr [rsi], edi
0000000142cc2902  41892cbc             mov      dword ptr [r12 + rdi*4], ebp
0000000142cc2906  ffc5                 inc      ebp
0000000142cc2908  418b878c010000       mov      eax, dword ptr [r15 + 0x18c]
0000000142cc290f  4883c604             add      rsi, 4
0000000142cc2913  41898090010000       mov      dword ptr [r8 + 0x190], eax
0000000142cc291a  4585d2               test     r10d, r10d
0000000142cc291d  7510                 jne      0x142cc292f
0000000142cc291f  438b04b4             mov      eax, dword ptr [r12 + r14*4]
0000000142cc2923  8982c8000000         mov      dword ptr [rdx + 0xc8], eax
0000000142cc2929  418b04bc             mov      eax, dword ptr [r12 + rdi*4]
0000000142cc292d  eb0e                 jmp      0x142cc293d
0000000142cc292f  418b04bc             mov      eax, dword ptr [r12 + rdi*4]
0000000142cc2933  8982c8000000         mov      dword ptr [rdx + 0xc8], eax
0000000142cc2939  438b04b4             mov      eax, dword ptr [r12 + r14*4]
0000000142cc293d  8982cc000000         mov      dword ptr [rdx + 0xcc], eax
0000000142cc2943  4183fbff             cmp      r11d, -1
0000000142cc2947  0f8513ffffff         jne      0x142cc2860
0000000142cc294d  4c896c2450           mov      qword ptr [rsp + 0x50], r13
0000000142cc2952  4c8b6c2430           mov      r13, qword ptr [rsp + 0x30]
0000000142cc2957  448b5c2420           mov      r11d, dword ptr [rsp + 0x20]
0000000142cc295c  488b4c2458           mov      rcx, qword ptr [rsp + 0x58]
0000000142cc2961  4c8bb42488000000     mov      r14, qword ptr [rsp + 0x88]
0000000142cc2969  48ffc1               inc      rcx
0000000142cc296c  48894c2458           mov      qword ptr [rsp + 0x58], rcx
0000000142cc2971  493bce               cmp      rcx, r14
0000000142cc2974  0f8ca6fcffff         jl       0x142cc2620
0000000142cc297a  488b5c2460           mov      rbx, qword ptr [rsp + 0x60]
0000000142cc297f  33ff                 xor      edi, edi
0000000142cc2981  8b4c2424             mov      ecx, dword ptr [rsp + 0x24]
0000000142cc2985  488b842490000000     mov      rax, qword ptr [rsp + 0x90]
0000000142cc298d  488d9424a0000000     lea      rdx, [rsp + 0xa0]
0000000142cc2995  488b742468           mov      rsi, qword ptr [rsp + 0x68]
0000000142cc299a  898c2410010000       mov      dword ptr [rsp + 0x110], ecx
0000000142cc29a1  488d8c2420010000     lea      rcx, [rsp + 0x120]
0000000142cc29a9  4c89bc24e0000000     mov      qword ptr [rsp + 0xe0], r15
0000000142cc29b1  0f2800               movaps   xmm0, xmmword ptr [rax]
0000000142cc29b4  0f284810             movaps   xmm1, xmmword ptr [rax + 0x10]
0000000142cc29b8  0f298424a0000000     movaps   xmmword ptr [rsp + 0xa0], xmm0
0000000142cc29c0  0f284020             movaps   xmm0, xmmword ptr [rax + 0x20]
0000000142cc29c4  0f298c24b0000000     movaps   xmmword ptr [rsp + 0xb0], xmm1
0000000142cc29cc  0f284830             movaps   xmm1, xmmword ptr [rax + 0x30]
0000000142cc29d0  0f298424c0000000     movaps   xmmword ptr [rsp + 0xc0], xmm0
0000000142cc29d8  0f298c24d0000000     movaps   xmmword ptr [rsp + 0xd0], xmm1
0000000142cc29e0  4c89ac24e8000000     mov      qword ptr [rsp + 0xe8], r13
0000000142cc29e8  89ac24f0000000       mov      dword ptr [rsp + 0xf0], ebp
0000000142cc29ef  48899c24f8000000     mov      qword ptr [rsp + 0xf8], rbx
0000000142cc29f7  44899c2400010000     mov      dword ptr [rsp + 0x100], r11d
0000000142cc29ff  4889b42408010000     mov      qword ptr [rsp + 0x108], rsi
0000000142cc2a07  e884500300           call     0x142cf7a90
0000000142cc2a0c  488d8c2420010000     lea      rcx, [rsp + 0x120]
0000000142cc2a14  e8b7570300           call     0x142cf81d0
0000000142cc2a19  488d8c2420010000     lea      rcx, [rsp + 0x120]
0000000142cc2a21  e8ea510300           call     0x142cf7c10
0000000142cc2a26  4d85f6               test     r14, r14
0000000142cc2a29  7e3c                 jle      0x142cc2a67
0000000142cc2a2b  4c8b6c2470           mov      r13, qword ptr [rsp + 0x70]
0000000142cc2a30  498b8500010000       mov      rax, qword ptr [r13 + 0x100]
0000000142cc2a37  48630cf8             movsxd   rcx, dword ptr [rax + rdi*8]
0000000142cc2a3b  4869c9c0010000       imul     rcx, rcx, 0x1c0
0000000142cc2a42  49038f88020000       add      rcx, qword ptr [r15 + 0x288]
0000000142cc2a49  80b9ac01000002       cmp      byte ptr [rcx + 0x1ac], 2
0000000142cc2a50  7408                 je       0x142cc2a5a
0000000142cc2a52  498bd7               mov      rdx, r15
0000000142cc2a55  e8d608ffff           call     0x142cb3330
0000000142cc2a5a  48ffc7               inc      rdi
0000000142cc2a5d  493bfe               cmp      rdi, r14
0000000142cc2a60  7cce                 jl       0x142cc2a30
0000000142cc2a62  4c8b6c2430           mov      r13, qword ptr [rsp + 0x30]
0000000142cc2a67  498d8fb0010000       lea      rcx, [r15 + 0x1b0]
0000000142cc2a6e  498bd7               mov      rdx, r15
0000000142cc2a71  e8facefeff           call     0x142caf970
0000000142cc2a76  498d8f90000000       lea      rcx, [r15 + 0x90]
0000000142cc2a7d  498bd4               mov      rdx, r12
0000000142cc2a80  e87bb80200           call     0x142cee300
0000000142cc2a85  498d8f90000000       lea      rcx, [r15 + 0x90]
0000000142cc2a8c  488bd6               mov      rdx, rsi
0000000142cc2a8f  e86cb80200           call     0x142cee300
0000000142cc2a94  498d8f90000000       lea      rcx, [r15 + 0x90]
0000000142cc2a9b  488bd3               mov      rdx, rbx
0000000142cc2a9e  e85db80200           call     0x142cee300
0000000142cc2aa3  498d8f90000000       lea      rcx, [r15 + 0x90]
0000000142cc2aaa  498bd5               mov      rdx, r13
0000000142cc2aad  e84eb80200           call     0x142cee300
0000000142cc2ab2  488b8c2400020000     mov      rcx, qword ptr [rsp + 0x200]
0000000142cc2aba  4833cc               xor      rcx, rsp
0000000142cc2abd  e87e12a0ff           call     0x1426c3d40
0000000142cc2ac2  488b9c2468020000     mov      rbx, qword ptr [rsp + 0x268]
0000000142cc2aca  4881c410020000       add      rsp, 0x210
0000000142cc2ad1  415f                 pop      r15
0000000142cc2ad3  415e                 pop      r14
0000000142cc2ad5  415d                 pop      r13
0000000142cc2ad7  415c                 pop      r12
0000000142cc2ad9  5f                   pop      rdi
0000000142cc2ada  5e                   pop      rsi
0000000142cc2adb  5d                   pop      rbp
0000000142cc2adc  c3                   ret      
