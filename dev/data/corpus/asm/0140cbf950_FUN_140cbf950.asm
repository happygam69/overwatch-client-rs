; 0x140cbf950..0x140cc03c5 linear .pdata disassembly
0000000140cbf950  4c8bdc               mov      r11, rsp
0000000140cbf953  55                   push     rbp
0000000140cbf954  498dab98f2ffff       lea      rbp, [r11 - 0xd68]
0000000140cbf95b  4881ec600e0000       sub      rsp, 0xe60
0000000140cbf962  488b05d765e002       mov      rax, qword ptr [rip + 0x2e065d7]
0000000140cbf969  4833c4               xor      rax, rsp
0000000140cbf96c  488985800c0000       mov      qword ptr [rbp + 0xc80], rax
0000000140cbf973  f30f1005c5572c02     movss    xmm0, dword ptr [rip + 0x22c57c5]
0000000140cbf97b  49895bf0             mov      qword ptr [r11 - 0x10], rbx
0000000140cbf97f  0f28e0               movaps   xmm4, xmm0
0000000140cbf982  498973e8             mov      qword ptr [r11 - 0x18], rsi
0000000140cbf986  488bd9               mov      rbx, rcx
0000000140cbf989  49897be0             mov      qword ptr [r11 - 0x20], rdi
0000000140cbf98d  4d8963d8             mov      qword ptr [r11 - 0x28], r12
0000000140cbf991  4d896bd0             mov      qword ptr [r11 - 0x30], r13
0000000140cbf995  4c8bea               mov      r13, rdx
0000000140cbf998  4d8973c8             mov      qword ptr [r11 - 0x38], r14
0000000140cbf99c  4d897bc0             mov      qword ptr [r11 - 0x40], r15
0000000140cbf9a0  4c8db9d0100000       lea      r15, [rcx + 0x10d0]
0000000140cbf9a7  c781b81900000000803f mov      dword ptr [rcx + 0x19b8], 0x3f800000
0000000140cbf9b1  41810f00000008       or       dword ptr [r15], 0x8000000
0000000140cbf9b8  410f2973a8           movaps   xmmword ptr [r11 - 0x58], xmm6
0000000140cbf9bd  0f28f2               movaps   xmm6, xmm2
0000000140cbf9c0  f30f101568572c02     movss    xmm2, dword ptr [rip + 0x22c5768]
0000000140cbf9c8  0f28c2               movaps   xmm0, xmm2
0000000140cbf9cb  450f298b78ffffff     movaps   xmmword ptr [r11 - 0x88], xmm9
0000000140cbf9d3  0f28d8               movaps   xmm3, xmm0
0000000140cbf9d6  450f29ab38ffffff     movaps   xmmword ptr [r11 - 0xc8], xmm13
0000000140cbf9de  f30f108284000000     movss    xmm0, dword ptr [rdx + 0x84]
0000000140cbf9e6  f30f59c2             mulss    xmm0, xmm2
0000000140cbf9ea  4c894c2470           mov      qword ptr [rsp + 0x70], r9
0000000140cbf9ef  0f28c8               movaps   xmm1, xmm0
0000000140cbf9f2  f30f5dcb             minss    xmm1, xmm3
0000000140cbf9f6  f30f5fcc             maxss    xmm1, xmm4
0000000140cbf9fa  f30f2cd1             cvttss2si edx, xmm1
0000000140cbf9fe  8891f1100000         mov      byte ptr [rcx + 0x10f1], dl
0000000140cbfa04  f3410f108580000000   movss    xmm0, dword ptr [r13 + 0x80]
0000000140cbfa0d  f30f59c2             mulss    xmm0, xmm2
0000000140cbfa11  0f28c8               movaps   xmm1, xmm0
0000000140cbfa14  f30f5dcb             minss    xmm1, xmm3
0000000140cbfa18  f30f5fcc             maxss    xmm1, xmm4
0000000140cbfa1c  f30f2cc9             cvttss2si ecx, xmm1
0000000140cbfa20  888bf0100000         mov      byte ptr [rbx + 0x10f0], cl
0000000140cbfa26  84d2                 test     dl, dl
0000000140cbfa28  7504                 jne      0x140cbfa2e
0000000140cbfa2a  84c9                 test     cl, cl
0000000140cbfa2c  7418                 je       0x140cbfa46
0000000140cbfa2e  8b83e4000000         mov      eax, dword ptr [rbx + 0xe4]
0000000140cbfa34  8983f4100000         mov      dword ptr [rbx + 0x10f4], eax
0000000140cbfa3a  888bf2100000         mov      byte ptr [rbx + 0x10f2], cl
0000000140cbfa40  8893f3100000         mov      byte ptr [rbx + 0x10f3], dl
0000000140cbfa46  488d5590             lea      rdx, [rbp - 0x70]
0000000140cbfa4a  c644244000           mov      byte ptr [rsp + 0x40], 0
0000000140cbfa4f  498bcf               mov      rcx, r15
0000000140cbfa52  c644244100           mov      byte ptr [rsp + 0x41], 0
0000000140cbfa57  41b401               mov      r12b, 1
0000000140cbfa5a  e811ecfdff           call     0x140c9e670
0000000140cbfa5f  0f284590             movaps   xmm0, xmmword ptr [rbp - 0x70]
0000000140cbfa63  488d55b0             lea      rdx, [rbp - 0x50]
0000000140cbfa67  498bcf               mov      rcx, r15
0000000140cbfa6a  0f294580             movaps   xmmword ptr [rbp - 0x80], xmm0
0000000140cbfa6e  e88df8fdff           call     0x140c9f300
0000000140cbfa73  33ff                 xor      edi, edi
0000000140cbfa75  448bf7               mov      r14d, edi
0000000140cbfa78  39bbf8000000         cmp      dword ptr [rbx + 0xf8], edi
0000000140cbfa7e  7e7a                 jle      0x140cbfafa
0000000140cbfa80  488d93d0000000       lea      rdx, [rbx + 0xd0]
0000000140cbfa87  8bf7                 mov      esi, edi
0000000140cbfa89  0f1f8000000000       nop      dword ptr [rax]
0000000140cbfa90  4c8ba3f0000000       mov      r12, qword ptr [rbx + 0xf0]
0000000140cbfa97  4c8d442441           lea      r8, [rsp + 0x41]
0000000140cbfa9c  4c89442438           mov      qword ptr [rsp + 0x38], r8
0000000140cbfaa1  4c8bca               mov      r9, rdx
0000000140cbfaa4  4c8d45b0             lea      r8, [rbp - 0x50]
0000000140cbfaa8  0f28ce               movaps   xmm1, xmm6
0000000140cbfaab  4c89442430           mov      qword ptr [rsp + 0x30], r8
0000000140cbfab0  4c8d442440           lea      r8, [rsp + 0x40]
0000000140cbfab5  498b4c3428           mov      rcx, qword ptr [r12 + rsi + 0x28]
0000000140cbfaba  4c89442428           mov      qword ptr [rsp + 0x28], r8
0000000140cbfabf  4c8d4580             lea      r8, [rbp - 0x80]
0000000140cbfac3  4c89442420           mov      qword ptr [rsp + 0x20], r8
0000000140cbfac8  458b8590000000       mov      r8d, dword ptr [r13 + 0x90]
0000000140cbfacf  488b01               mov      rax, qword ptr [rcx]
0000000140cbfad2  ff9080000000         call     qword ptr [rax + 0x80]
0000000140cbfad8  84c0                 test     al, al
0000000140cbfada  0f85cd000000         jne      0x140cbfbad
0000000140cbfae0  41ffc6               inc      r14d
0000000140cbfae3  488d93d0000000       lea      rdx, [rbx + 0xd0]
0000000140cbfaea  4883c630             add      rsi, 0x30
0000000140cbfaee  443bb3f8000000       cmp      r14d, dword ptr [rbx + 0xf8]
0000000140cbfaf5  7c99                 jl       0x140cbfa90
0000000140cbfaf7  41b401               mov      r12b, 1
0000000140cbfafa  32c0                 xor      al, al
0000000140cbfafc  0f2805fd4e2c02       movaps   xmm0, xmmword ptr [rip + 0x22c4efd]
0000000140cbfb03  488d8d30060000       lea      rcx, [rbp + 0x630]
0000000140cbfb0a  f3440f102dd1af2b02   movss    xmm13, dword ptr [rip + 0x22bafd1]
0000000140cbfb13  488db530060000       lea      rsi, [rbp + 0x630]
0000000140cbfb1a  48898d30080000       mov      qword ptr [rbp + 0x830], rcx
0000000140cbfb21  450f57c9             xorps    xmm9, xmm9
0000000140cbfb25  488d8d40080000       lea      rcx, [rbp + 0x840]
0000000140cbfb2c  0f29bc24000e0000     movaps   xmmword ptr [rsp + 0xe00], xmm7
0000000140cbfb34  48898d400c0000       mov      qword ptr [rbp + 0xc40], rcx
0000000140cbfb3b  488b4c2470           mov      rcx, qword ptr [rsp + 0x70]
0000000140cbfb40  4885c9               test     rcx, rcx
0000000140cbfb43  440f298424f00d0000   movaps   xmmword ptr [rsp + 0xdf0], xmm8
0000000140cbfb4c  48c7853808000010000000 mov      qword ptr [rbp + 0x838], 0x10
0000000140cbfb57  480f45f1             cmovne   rsi, rcx
0000000140cbfb5b  48c785480c000020000000 mov      qword ptr [rbp + 0xc48], 0x20
0000000140cbfb66  4889742470           mov      qword ptr [rsp + 0x70], rsi
0000000140cbfb6b  0f2985500c0000       movaps   xmmword ptr [rbp + 0xc50], xmm0
0000000140cbfb72  0f2985600c0000       movaps   xmmword ptr [rbp + 0xc60], xmm0
0000000140cbfb79  4889bd700c0000       mov      qword ptr [rbp + 0xc70], rdi
0000000140cbfb80  84c0                 test     al, al
0000000140cbfb82  0f84e0000000         je       0x140cbfc68
0000000140cbfb88  488bcb               mov      rcx, rbx
0000000140cbfb8b  40387c2440           cmp      byte ptr [rsp + 0x40], dil
0000000140cbfb90  7474                 je       0x140cbfc06
0000000140cbfb92  e8597afeff           call     0x140ca75f0
0000000140cbfb97  4584e4               test     r12b, r12b
0000000140cbfb9a  7427                 je       0x140cbfbc3
0000000140cbfb9c  0fc6c000             shufps   xmm0, xmm0, 0
0000000140cbfba0  0f5983c0000000       mulps    xmm0, xmmword ptr [rbx + 0xc0]
0000000140cbfba7  0f584580             addps    xmm0, xmmword ptr [rbp - 0x80]
0000000140cbfbab  eb1a                 jmp      0x140cbfbc7
0000000140cbfbad  498b4c3428           mov      rcx, qword ptr [r12 + rsi + 0x28]
0000000140cbfbb2  488b01               mov      rax, qword ptr [rcx]
0000000140cbfbb5  ff5008               call     qword ptr [rax + 8]
0000000140cbfbb8  440fb6e0             movzx    r12d, al
0000000140cbfbbc  b001                 mov      al, 1
0000000140cbfbbe  e939ffffff           jmp      0x140cbfafc
0000000140cbfbc3  0f284580             movaps   xmm0, xmmword ptr [rbp - 0x80]
0000000140cbfbc7  488b8bd81a0000       mov      rcx, qword ptr [rbx + 0x1ad8]
0000000140cbfbce  488d542450           lea      rdx, [rsp + 0x50]
0000000140cbfbd3  0f29442450           movaps   xmmword ptr [rsp + 0x50], xmm0
0000000140cbfbd8  e8d3d5ff01           call     0x142cbd1b0
0000000140cbfbdd  488b03               mov      rax, qword ptr [rbx]
0000000140cbfbe0  488bcb               mov      rcx, rbx
0000000140cbfbe3  ff9098000000         call     qword ptr [rax + 0x98]
0000000140cbfbe9  4c8d4580             lea      r8, [rbp - 0x80]
0000000140cbfbed  488bcb               mov      rcx, rbx
0000000140cbfbf0  488d542460           lea      rdx, [rsp + 0x60]
0000000140cbfbf5  e8567afeff           call     0x140ca7650
0000000140cbfbfa  0f1000               movups   xmm0, xmmword ptr [rax]
0000000140cbfbfd  0f118340110000       movups   xmmword ptr [rbx + 0x1140], xmm0
0000000140cbfc04  eb46                 jmp      0x140cbfc4c
0000000140cbfc06  0f284580             movaps   xmm0, xmmword ptr [rbp - 0x80]
0000000140cbfc0a  4c8d0d2fd15c02       lea      r9, [rip + 0x25cd12f]
0000000140cbfc11  0f5c4590             subps    xmm0, xmmword ptr [rbp - 0x70]
0000000140cbfc15  488b03               mov      rax, qword ptr [rbx]
0000000140cbfc18  4c8d442450           lea      r8, [rsp + 0x50]
0000000140cbfc1d  4889742438           mov      qword ptr [rsp + 0x38], rsi
0000000140cbfc22  488d542460           lea      rdx, [rsp + 0x60]
0000000140cbfc27  0f28ce               movaps   xmm1, xmm6
0000000140cbfc2a  4c896c2430           mov      qword ptr [rsp + 0x30], r13
0000000140cbfc2f  f30f598b0c110000     mulss    xmm1, dword ptr [rbx + 0x110c]
0000000140cbfc37  f3440f116c2428       movss    dword ptr [rsp + 0x28], xmm13
0000000140cbfc3e  0f29442450           movaps   xmmword ptr [rsp + 0x50], xmm0
0000000140cbfc43  f30f114c2420         movss    dword ptr [rsp + 0x20], xmm1
0000000140cbfc49  ff5078               call     qword ptr [rax + 0x78]
0000000140cbfc4c  40387c2441           cmp      byte ptr [rsp + 0x41], dil
0000000140cbfc51  0f84bb040000         je       0x140cc0112
0000000140cbfc57  488d55b0             lea      rdx, [rbp - 0x50]
0000000140cbfc5b  498bcf               mov      rcx, r15
0000000140cbfc5e  e8dd2afeff           call     0x140ca2740
0000000140cbfc63  e9aa040000           jmp      0x140cc0112
0000000140cbfc68  418b0f               mov      ecx, dword ptr [r15]
0000000140cbfc6b  498d8720010000       lea      rax, [r15 + 0x120]
0000000140cbfc72  81e180000000         and      ecx, 0x80
0000000140cbfc78  480f44c7             cmove    rax, rdi
0000000140cbfc7c  4885c0               test     rax, rax
0000000140cbfc7f  7429                 je       0x140cbfcaa
0000000140cbfc81  85c9                 test     ecx, ecx
0000000140cbfc83  488d8b10120000       lea      rcx, [rbx + 0x1210]
0000000140cbfc8a  7505                 jne      0x140cbfc91
0000000140cbfc8c  b920000000           mov      ecx, 0x20
0000000140cbfc91  0fb609               movzx    ecx, byte ptr [rcx]
0000000140cbfc94  80f904               cmp      cl, 4
0000000140cbfc97  740c                 je       0x140cbfca5
0000000140cbfc99  8d41fe               lea      eax, [rcx - 2]
0000000140cbfc9c  a8fc                 test     al, 0xfc
0000000140cbfc9e  750a                 jne      0x140cbfcaa
0000000140cbfca0  80f904               cmp      cl, 4
0000000140cbfca3  7405                 je       0x140cbfcaa
0000000140cbfca5  41b601               mov      r14b, 1
0000000140cbfca8  eb03                 jmp      0x140cbfcad
0000000140cbfcaa  4532f6               xor      r14b, r14b
0000000140cbfcad  488d542450           lea      rdx, [rsp + 0x50]
0000000140cbfcb2  440f299424d00d0000   movaps   xmmword ptr [rsp + 0xdd0], xmm10
0000000140cbfcbb  498bcf               mov      rcx, r15
0000000140cbfcbe  e83df6fdff           call     0x140c9f300
0000000140cbfcc3  41f7070c008000       test     dword ptr [r15], 0x80000c
0000000140cbfcca  f3440f1005fdad2b02   movss    xmm8, dword ptr [rip + 0x22badfd]
0000000140cbfcd3  0f8591020000         jne      0x140cbff6a
0000000140cbfcd9  4584f6               test     r14b, r14b
0000000140cbfcdc  0f8588020000         jne      0x140cbff6a
0000000140cbfce2  f30f10542454         movss    xmm2, dword ptr [rsp + 0x54]
0000000140cbfce8  f30f10442450         movss    xmm0, dword ptr [rsp + 0x50]
0000000140cbfcee  f30f104c2458         movss    xmm1, dword ptr [rsp + 0x58]
0000000140cbfcf4  f30f59d2             mulss    xmm2, xmm2
0000000140cbfcf8  f30f59c0             mulss    xmm0, xmm0
0000000140cbfcfc  f30f59c9             mulss    xmm1, xmm1
0000000140cbfd00  f30f58d0             addss    xmm2, xmm0
0000000140cbfd04  f30f58d1             addss    xmm2, xmm1
0000000140cbfd08  410f2fd0             comiss   xmm2, xmm8
0000000140cbfd0c  0f8258020000         jb       0x140cbff6a
0000000140cbfd12  440f29a424b00d0000   movaps   xmmword ptr [rsp + 0xdb0], xmm12
0000000140cbfd1b  488d55a0             lea      rdx, [rbp - 0x60]
0000000140cbfd1f  498bcf               mov      rcx, r15
0000000140cbfd22  440f29b424900d0000   movaps   xmmword ptr [rsp + 0xd90], xmm14
0000000140cbfd2b  e830e5fdff           call     0x140c9e260
0000000140cbfd30  4c8d442460           lea      r8, [rsp + 0x60]
0000000140cbfd35  488d55d0             lea      rdx, [rbp - 0x30]
0000000140cbfd39  488d4da0             lea      rcx, [rbp - 0x60]
0000000140cbfd3d  e87e64fa00           call     0x141c661c0
0000000140cbfd42  440f28542450         movaps   xmm10, xmmword ptr [rsp + 0x50]
0000000140cbfd48  0f57e4               xorps    xmm4, xmm4
0000000140cbfd4b  0f284c2460           movaps   xmm1, xmmword ptr [rsp + 0x60]
0000000140cbfd50  410f28d2             movaps   xmm2, xmm10
0000000140cbfd54  0f109bc0000000       movups   xmm3, xmmword ptr [rbx + 0xc0]
0000000140cbfd5b  0f28c1               movaps   xmm0, xmm1
0000000140cbfd5e  0f283d7b0a4502       movaps   xmm7, xmmword ptr [rip + 0x2450a7b]
0000000140cbfd65  410f28ea             movaps   xmm5, xmm10
0000000140cbfd69  440f28358f0a4502     movaps   xmm14, xmmword ptr [rip + 0x2450a8f]
0000000140cbfd71  0fc6c1d2             shufps   xmm0, xmm1, 0xd2
0000000140cbfd75  410fc6d2c9           shufps   xmm2, xmm10, 0xc9
0000000140cbfd7a  0f59d0               mulps    xmm2, xmm0
0000000140cbfd7d  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000140cbfd81  410fc6ead2           shufps   xmm5, xmm10, 0xd2
0000000140cbfd86  0f59e9               mulps    xmm5, xmm1
0000000140cbfd89  0f5cea               subps    xmm5, xmm2
0000000140cbfd8c  0f28d3               movaps   xmm2, xmm3
0000000140cbfd8f  410f59d2             mulps    xmm2, xmm10
0000000140cbfd93  0f28ca               movaps   xmm1, xmm2
0000000140cbfd96  0f28c2               movaps   xmm0, xmm2
0000000140cbfd99  0fc6c200             shufps   xmm0, xmm2, 0
0000000140cbfd9d  0fc6ca55             shufps   xmm1, xmm2, 0x55
0000000140cbfda1  0f58c1               addps    xmm0, xmm1
0000000140cbfda4  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000140cbfda8  0f58c2               addps    xmm0, xmm2
0000000140cbfdab  0f28c0               movaps   xmm0, xmm0
0000000140cbfdae  0fc6c000             shufps   xmm0, xmm0, 0
0000000140cbfdb2  0f59c3               mulps    xmm0, xmm3
0000000140cbfdb5  440f5cd0             subps    xmm10, xmm0
0000000140cbfdb9  410f28ca             movaps   xmm1, xmm10
0000000140cbfdbd  410f59ca             mulps    xmm1, xmm10
0000000140cbfdc1  0f28d1               movaps   xmm2, xmm1
0000000140cbfdc4  0f28c1               movaps   xmm0, xmm1
0000000140cbfdc7  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000140cbfdcb  0fc6c100             shufps   xmm0, xmm1, 0
0000000140cbfdcf  0f58d0               addps    xmm2, xmm0
0000000140cbfdd2  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000140cbfdd6  0f58d1               addps    xmm2, xmm1
0000000140cbfdd9  410f2fd0             comiss   xmm2, xmm8
0000000140cbfddd  762d                 jbe      0x140cbfe0c
0000000140cbfddf  f30f10e2             movss    xmm4, xmm2
0000000140cbfde3  0f28d7               movaps   xmm2, xmm7
0000000140cbfde6  0f28dc               movaps   xmm3, xmm4
0000000140cbfde9  0f28cc               movaps   xmm1, xmm4
0000000140cbfdec  f30f52dc             rsqrtss  xmm3, xmm4
0000000140cbfdf0  0f28c3               movaps   xmm0, xmm3
0000000140cbfdf3  f30f59c3             mulss    xmm0, xmm3
0000000140cbfdf7  f3410f59de           mulss    xmm3, xmm14
0000000140cbfdfc  f30f59c8             mulss    xmm1, xmm0
0000000140cbfe00  f30f5cd1             subss    xmm2, xmm1
0000000140cbfe04  f30f59d3             mulss    xmm2, xmm3
0000000140cbfe08  f30f59e2             mulss    xmm4, xmm2
0000000140cbfe0c  450f106510           movups   xmm12, xmmword ptr [r13 + 0x10]
0000000140cbfe11  410f28d4             movaps   xmm2, xmm12
0000000140cbfe15  410f59d2             mulps    xmm2, xmm10
0000000140cbfe19  0f28ca               movaps   xmm1, xmm2
0000000140cbfe1c  0f28c2               movaps   xmm0, xmm2
0000000140cbfe1f  0fc6c200             shufps   xmm0, xmm2, 0
0000000140cbfe23  0fc6ca55             shufps   xmm1, xmm2, 0x55
0000000140cbfe27  0f58c1               addps    xmm0, xmm1
0000000140cbfe2a  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000140cbfe2e  0f28cd               movaps   xmm1, xmm5
0000000140cbfe31  0fc6cdaa             shufps   xmm1, xmm5, 0xaa
0000000140cbfe35  f30f59c9             mulss    xmm1, xmm1
0000000140cbfe39  0f58c2               addps    xmm0, xmm2
0000000140cbfe3c  0f28d5               movaps   xmm2, xmm5
0000000140cbfe3f  0fc6d555             shufps   xmm2, xmm5, 0x55
0000000140cbfe43  f30f59d2             mulss    xmm2, xmm2
0000000140cbfe47  0f28c0               movaps   xmm0, xmm0
0000000140cbfe4a  0fc6c000             shufps   xmm0, xmm0, 0
0000000140cbfe4e  410f59c4             mulps    xmm0, xmm12
0000000140cbfe52  440f5cd0             subps    xmm10, xmm0
0000000140cbfe56  0f28c5               movaps   xmm0, xmm5
0000000140cbfe59  f30f59c5             mulss    xmm0, xmm5
0000000140cbfe5d  f30f58d0             addss    xmm2, xmm0
0000000140cbfe61  440f29542450         movaps   xmmword ptr [rsp + 0x50], xmm10
0000000140cbfe67  f30f58d1             addss    xmm2, xmm1
0000000140cbfe6b  410f2fd0             comiss   xmm2, xmm8
0000000140cbfe6f  0f82e3000000         jb       0x140cbff58
0000000140cbfe75  0f28da               movaps   xmm3, xmm2
0000000140cbfe78  440f299c24c00d0000   movaps   xmmword ptr [rsp + 0xdc0], xmm11
0000000140cbfe81  0fc6db00             shufps   xmm3, xmm3, 0
0000000140cbfe85  0f28d7               movaps   xmm2, xmm7
0000000140cbfe88  0f52cb               rsqrtps  xmm1, xmm3
0000000140cbfe8b  0f28c1               movaps   xmm0, xmm1
0000000140cbfe8e  0f59c1               mulps    xmm0, xmm1
0000000140cbfe91  410f59ce             mulps    xmm1, xmm14
0000000140cbfe95  0f59c3               mulps    xmm0, xmm3
0000000140cbfe98  0f5cd0               subps    xmm2, xmm0
0000000140cbfe9b  0f59d1               mulps    xmm2, xmm1
0000000140cbfe9e  440f28da             movaps   xmm11, xmm2
0000000140cbfea2  0f59d3               mulps    xmm2, xmm3
0000000140cbfea5  440f59dd             mulps    xmm11, xmm5
0000000140cbfea9  410f2fd1             comiss   xmm2, xmm9
0000000140cbfead  0f869c000000         jbe      0x140cbff4f
0000000140cbfeb3  410f28cc             movaps   xmm1, xmm12
0000000140cbfeb7  410f28c3             movaps   xmm0, xmm11
0000000140cbfebb  410fc6ccc9           shufps   xmm1, xmm12, 0xc9
0000000140cbfec0  410fc6c3d2           shufps   xmm0, xmm11, 0xd2
0000000140cbfec5  0f59c8               mulps    xmm1, xmm0
0000000140cbfec8  450fc6e4d2           shufps   xmm12, xmm12, 0xd2
0000000140cbfecd  450fc6dbc9           shufps   xmm11, xmm11, 0xc9
0000000140cbfed2  450f59e3             mulps    xmm12, xmm11
0000000140cbfed6  440f5ce1             subps    xmm12, xmm1
0000000140cbfeda  410f28cc             movaps   xmm1, xmm12
0000000140cbfede  410f59cc             mulps    xmm1, xmm12
0000000140cbfee2  0f28d1               movaps   xmm2, xmm1
0000000140cbfee5  0f28c1               movaps   xmm0, xmm1
0000000140cbfee8  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000140cbfeec  0fc6c100             shufps   xmm0, xmm1, 0
0000000140cbfef0  0f58d0               addps    xmm2, xmm0
0000000140cbfef3  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000140cbfef7  0f58d1               addps    xmm2, xmm1
0000000140cbfefa  0f52ca               rsqrtps  xmm1, xmm2
0000000140cbfefd  0f28c1               movaps   xmm0, xmm1
0000000140cbff00  0f59c1               mulps    xmm0, xmm1
0000000140cbff03  410f59ce             mulps    xmm1, xmm14
0000000140cbff07  0f59c2               mulps    xmm0, xmm2
0000000140cbff0a  0f5cf8               subps    xmm7, xmm0
0000000140cbff0d  0f59f9               mulps    xmm7, xmm1
0000000140cbff10  410f59fc             mulps    xmm7, xmm12
0000000140cbff14  0f28cf               movaps   xmm1, xmm7
0000000140cbff17  410f59ca             mulps    xmm1, xmm10
0000000140cbff1b  0f28d1               movaps   xmm2, xmm1
0000000140cbff1e  0f28c1               movaps   xmm0, xmm1
0000000140cbff21  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000140cbff25  0fc6c100             shufps   xmm0, xmm1, 0
0000000140cbff29  0f58d0               addps    xmm2, xmm0
0000000140cbff2c  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000140cbff30  0f58d1               addps    xmm2, xmm1
0000000140cbff33  410f2fd1             comiss   xmm2, xmm9
0000000140cbff37  7307                 jae      0x140cbff40
0000000140cbff39  0f572560182c02       xorps    xmm4, xmmword ptr [rip + 0x22c1860]
0000000140cbff40  0f28c4               movaps   xmm0, xmm4
0000000140cbff43  0fc6c000             shufps   xmm0, xmm0, 0
0000000140cbff47  0f59c7               mulps    xmm0, xmm7
0000000140cbff4a  0f29442450           movaps   xmmword ptr [rsp + 0x50], xmm0
0000000140cbff4f  440f289c24c00d0000   movaps   xmm11, xmmword ptr [rsp + 0xdc0]
0000000140cbff58  440f28a424b00d0000   movaps   xmm12, xmmword ptr [rsp + 0xdb0]
0000000140cbff61  440f28b424900d0000   movaps   xmm14, xmmword ptr [rsp + 0xd90]
0000000140cbff6a  488b03               mov      rax, qword ptr [rbx]
0000000140cbff6d  4d8d4d70             lea      r9, [r13 + 0x70]
0000000140cbff71  0f28c6               movaps   xmm0, xmm6
0000000140cbff74  4889742438           mov      qword ptr [rsp + 0x38], rsi
0000000140cbff79  f30f598368060000     mulss    xmm0, dword ptr [rbx + 0x668]
0000000140cbff81  4c8d442450           lea      r8, [rsp + 0x50]
0000000140cbff86  4c896c2430           mov      qword ptr [rsp + 0x30], r13
0000000140cbff8b  488d55d0             lea      rdx, [rbp - 0x30]
0000000140cbff8f  488bcb               mov      rcx, rbx
0000000140cbff92  f30f11442428         movss    dword ptr [rsp + 0x28], xmm0
0000000140cbff98  f30f10830c110000     movss    xmm0, dword ptr [rbx + 0x110c]
0000000140cbffa0  f30f11442420         movss    dword ptr [rsp + 0x20], xmm0
0000000140cbffa6  ff5078               call     qword ptr [rax + 0x78]
0000000140cbffa9  41f7070c008000       test     dword ptr [r15], 0x80000c
0000000140cbffb0  0f1020               movups   xmm4, xmmword ptr [rax]
0000000140cbffb3  0f29642450           movaps   xmmword ptr [rsp + 0x50], xmm4
0000000140cbffb8  0f853e010000         jne      0x140cc00fc
0000000140cbffbe  4584f6               test     r14b, r14b
0000000140cbffc1  0f8535010000         jne      0x140cc00fc
0000000140cbffc7  0f28d4               movaps   xmm2, xmm4
0000000140cbffca  0f28c4               movaps   xmm0, xmm4
0000000140cbffcd  0fc6d455             shufps   xmm2, xmm4, 0x55
0000000140cbffd1  0f28cc               movaps   xmm1, xmm4
0000000140cbffd4  f30f59d2             mulss    xmm2, xmm2
0000000140cbffd8  f30f59c4             mulss    xmm0, xmm4
0000000140cbffdc  0fc6ccaa             shufps   xmm1, xmm4, 0xaa
0000000140cbffe0  f30f59c9             mulss    xmm1, xmm1
0000000140cbffe4  f30f58d0             addss    xmm2, xmm0
0000000140cbffe8  f30f58d1             addss    xmm2, xmm1
0000000140cbffec  410f2fd0             comiss   xmm2, xmm8
0000000140cbfff0  0f8206010000         jb       0x140cc00fc
0000000140cbfff6  0f283de3074502       movaps   xmm7, xmmword ptr [rip + 0x24507e3]
0000000140cbfffd  0f28cc               movaps   xmm1, xmm4
0000000140cc0000  440f2815f8074502     movaps   xmm10, xmmword ptr [rip + 0x24507f8]
0000000140cc0008  0f57ed               xorps    xmm5, xmm5
0000000140cc000b  0f59cc               mulps    xmm1, xmm4
0000000140cc000e  0f28d1               movaps   xmm2, xmm1
0000000140cc0011  0f28c1               movaps   xmm0, xmm1
0000000140cc0014  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000140cc0018  0fc6c100             shufps   xmm0, xmm1, 0
0000000140cc001c  0f58d0               addps    xmm2, xmm0
0000000140cc001f  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000140cc0023  0f58d1               addps    xmm2, xmm1
0000000140cc0026  410f2fd0             comiss   xmm2, xmm8
0000000140cc002a  762d                 jbe      0x140cc0059
0000000140cc002c  f30f10ea             movss    xmm5, xmm2
0000000140cc0030  0f28d7               movaps   xmm2, xmm7
0000000140cc0033  0f28dd               movaps   xmm3, xmm5
0000000140cc0036  0f28cd               movaps   xmm1, xmm5
0000000140cc0039  f30f52dd             rsqrtss  xmm3, xmm5
0000000140cc003d  0f28c3               movaps   xmm0, xmm3
0000000140cc0040  f30f59c3             mulss    xmm0, xmm3
0000000140cc0044  f3410f59da           mulss    xmm3, xmm10
0000000140cc0049  f30f59c8             mulss    xmm1, xmm0
0000000140cc004d  f30f5cd1             subss    xmm2, xmm1
0000000140cc0051  f30f59d3             mulss    xmm2, xmm3
0000000140cc0055  f30f59ea             mulss    xmm5, xmm2
0000000140cc0059  0f109bc0000000       movups   xmm3, xmmword ptr [rbx + 0xc0]
0000000140cc0060  0f28d3               movaps   xmm2, xmm3
0000000140cc0063  0f59d4               mulps    xmm2, xmm4
0000000140cc0066  0f28ca               movaps   xmm1, xmm2
0000000140cc0069  0f28c2               movaps   xmm0, xmm2
0000000140cc006c  0fc6c200             shufps   xmm0, xmm2, 0
0000000140cc0070  0fc6ca55             shufps   xmm1, xmm2, 0x55
0000000140cc0074  0f58c1               addps    xmm0, xmm1
0000000140cc0077  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000140cc007b  0f58c2               addps    xmm0, xmm2
0000000140cc007e  0f28c0               movaps   xmm0, xmm0
0000000140cc0081  0fc6c000             shufps   xmm0, xmm0, 0
0000000140cc0085  0f59c3               mulps    xmm0, xmm3
0000000140cc0088  0f5ce0               subps    xmm4, xmm0
0000000140cc008b  0f28d4               movaps   xmm2, xmm4
0000000140cc008e  0f28c4               movaps   xmm0, xmm4
0000000140cc0091  0fc6d455             shufps   xmm2, xmm4, 0x55
0000000140cc0095  0f28cc               movaps   xmm1, xmm4
0000000140cc0098  f30f59d2             mulss    xmm2, xmm2
0000000140cc009c  f30f59c4             mulss    xmm0, xmm4
0000000140cc00a0  0fc6ccaa             shufps   xmm1, xmm4, 0xaa
0000000140cc00a4  f30f59c9             mulss    xmm1, xmm1
0000000140cc00a8  f30f58d0             addss    xmm2, xmm0
0000000140cc00ac  f30f58d1             addss    xmm2, xmm1
0000000140cc00b0  410f2fd0             comiss   xmm2, xmm8
0000000140cc00b4  7246                 jb       0x140cc00fc
0000000140cc00b6  0f28cc               movaps   xmm1, xmm4
0000000140cc00b9  0f59cc               mulps    xmm1, xmm4
0000000140cc00bc  0f28d1               movaps   xmm2, xmm1
0000000140cc00bf  0f28c1               movaps   xmm0, xmm1
0000000140cc00c2  0fc6c100             shufps   xmm0, xmm1, 0
0000000140cc00c6  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000140cc00ca  0f58d0               addps    xmm2, xmm0
0000000140cc00cd  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000140cc00d1  0f58d1               addps    xmm2, xmm1
0000000140cc00d4  0f52ca               rsqrtps  xmm1, xmm2
0000000140cc00d7  0f28c1               movaps   xmm0, xmm1
0000000140cc00da  0f59c1               mulps    xmm0, xmm1
0000000140cc00dd  410f59ca             mulps    xmm1, xmm10
0000000140cc00e1  0f59c2               mulps    xmm0, xmm2
0000000140cc00e4  0f5cf8               subps    xmm7, xmm0
0000000140cc00e7  0f28c5               movaps   xmm0, xmm5
0000000140cc00ea  0fc6c000             shufps   xmm0, xmm0, 0
0000000140cc00ee  0f59f9               mulps    xmm7, xmm1
0000000140cc00f1  0f59fc               mulps    xmm7, xmm4
0000000140cc00f4  0f59f8               mulps    xmm7, xmm0
0000000140cc00f7  0f297c2450           movaps   xmmword ptr [rsp + 0x50], xmm7
0000000140cc00fc  488d542450           lea      rdx, [rsp + 0x50]
0000000140cc0101  498bcf               mov      rcx, r15
0000000140cc0104  e83726feff           call     0x140ca2740
0000000140cc0109  440f289424d00d0000   movaps   xmm10, xmmword ptr [rsp + 0xdd0]
0000000140cc0112  488d55c0             lea      rdx, [rbp - 0x40]
0000000140cc0116  498bcf               mov      rcx, r15
0000000140cc0119  e852e5fdff           call     0x140c9e670
0000000140cc011e  4532e4               xor      r12b, r12b
0000000140cc0121  448bf7               mov      r14d, edi
0000000140cc0124  39bbf8000000         cmp      dword ptr [rbx + 0xf8], edi
0000000140cc012a  0f8ead010000         jle      0x140cc02dd
0000000140cc0130  4c8b7c2470           mov      r15, qword ptr [rsp + 0x70]
0000000140cc0135  488bf7               mov      rsi, rdi
0000000140cc0138  0f1f840000000000     nop      dword ptr [rax + rax]
0000000140cc0140  488b83f0000000       mov      rax, qword ptr [rbx + 0xf0]
0000000140cc0147  4c8d45c0             lea      r8, [rbp - 0x40]
0000000140cc014b  4d8bcf               mov      r9, r15
0000000140cc014e  0f28ce               movaps   xmm1, xmm6
0000000140cc0151  488b4c3028           mov      rcx, qword ptr [rax + rsi + 0x28]
0000000140cc0156  488b01               mov      rax, qword ptr [rcx]
0000000140cc0159  488b9088000000       mov      rdx, qword ptr [rax + 0x88]
0000000140cc0160  0fb6442440           movzx    eax, byte ptr [rsp + 0x40]
0000000140cc0165  88442420             mov      byte ptr [rsp + 0x20], al
0000000140cc0169  ffd2                 call     rdx
0000000140cc016b  440ae0               or       r12b, al
0000000140cc016e  488d7630             lea      rsi, [rsi + 0x30]
0000000140cc0172  41ffc6               inc      r14d
0000000140cc0175  443bb3f8000000       cmp      r14d, dword ptr [rbx + 0xf8]
0000000140cc017c  7cc2                 jl       0x140cc0140
0000000140cc017e  4584e4               test     r12b, r12b
0000000140cc0181  0f8456010000         je       0x140cc02dd
0000000140cc0187  0f108340110000       movups   xmm0, xmmword ptr [rbx + 0x1140]
0000000140cc018e  4c8d442460           lea      r8, [rsp + 0x60]
0000000140cc0193  488d55d0             lea      rdx, [rbp - 0x30]
0000000140cc0197  0f29442460           movaps   xmmword ptr [rsp + 0x60], xmm0
0000000140cc019c  488bcb               mov      rcx, rbx
0000000140cc019f  e85c75feff           call     0x140ca7700
0000000140cc01a4  0f284dc0             movaps   xmm1, xmmword ptr [rbp - 0x40]
0000000140cc01a8  0f28fe               movaps   xmm7, xmm6
0000000140cc01ab  f30f59bb68060000     mulss    xmm7, dword ptr [rbx + 0x668]
0000000140cc01b3  0f1000               movups   xmm0, xmmword ptr [rax]
0000000140cc01b6  f3440f100561882f02   movss    xmm8, dword ptr [rip + 0x22f8861]
0000000140cc01bf  0f5cc8               subps    xmm1, xmm0
0000000140cc01c2  410f2ff8             comiss   xmm7, xmm8
0000000140cc01c6  0f294c2450           movaps   xmmword ptr [rsp + 0x50], xmm1
0000000140cc01cb  0f294590             movaps   xmmword ptr [rbp - 0x70], xmm0
0000000140cc01cf  760f                 jbe      0x140cc01e0
0000000140cc01d1  0f28c7               movaps   xmm0, xmm7
0000000140cc01d4  0fc6c000             shufps   xmm0, xmm0, 0
0000000140cc01d8  0f5ec8               divps    xmm1, xmm0
0000000140cc01db  0f294c2450           movaps   xmmword ptr [rsp + 0x50], xmm1
0000000140cc01e0  410f2ff9             comiss   xmm7, xmm9
0000000140cc01e4  488d45e0             lea      rax, [rbp - 0x20]
0000000140cc01e8  48c785e801000010000000 mov      qword ptr [rbp + 0x1e8], 0x10
0000000140cc01f3  488985e0010000       mov      qword ptr [rbp + 0x1e0], rax
0000000140cc01fa  488d85f0010000       lea      rax, [rbp + 0x1f0]
0000000140cc0201  488985f0050000       mov      qword ptr [rbp + 0x5f0], rax
0000000140cc0208  488b03               mov      rax, qword ptr [rbx]
0000000140cc020b  48c785f805000020000000 mov      qword ptr [rbp + 0x5f8], 0x20
0000000140cc0216  4889bd20060000       mov      qword ptr [rbp + 0x620], rdi
0000000140cc021d  0f2805dc472c02       movaps   xmm0, xmmword ptr [rip + 0x22c47dc]
0000000140cc0224  0f298500060000       movaps   xmmword ptr [rbp + 0x600], xmm0
0000000140cc022b  0f298510060000       movaps   xmmword ptr [rbp + 0x610], xmm0
0000000140cc0232  7604                 jbe      0x140cc0238
0000000140cc0234  440f28ef             movaps   xmm13, xmm7
0000000140cc0238  488d4de0             lea      rcx, [rbp - 0x20]
0000000140cc023c  48894c2438           mov      qword ptr [rsp + 0x38], rcx
0000000140cc0241  4c8d0df8ca5c02       lea      r9, [rip + 0x25ccaf8]
0000000140cc0248  4c896c2430           mov      qword ptr [rsp + 0x30], r13
0000000140cc024d  4c8d442450           lea      r8, [rsp + 0x50]
0000000140cc0252  f3440f116c2428       movss    dword ptr [rsp + 0x28], xmm13
0000000140cc0259  488d542470           lea      rdx, [rsp + 0x70]
0000000140cc025e  488bcb               mov      rcx, rbx
0000000140cc0261  f3440f114c2420       movss    dword ptr [rsp + 0x20], xmm9
0000000140cc0268  ff5078               call     qword ptr [rax + 0x78]
0000000140cc026b  410f2ff8             comiss   xmm7, xmm8
0000000140cc026f  763f                 jbe      0x140cc02b0
0000000140cc0271  f783d01000000c008000 test     dword ptr [rbx + 0x10d0], 0x80000c
0000000140cc027b  7504                 jne      0x140cc0281
0000000140cc027d  897c2474             mov      dword ptr [rsp + 0x74], edi
0000000140cc0281  488d542460           lea      rdx, [rsp + 0x60]
0000000140cc0286  488d8bd0100000       lea      rcx, [rbx + 0x10d0]
0000000140cc028d  e86ef0fdff           call     0x140c9f300
0000000140cc0292  0f28442470           movaps   xmm0, xmmword ptr [rsp + 0x70]
0000000140cc0297  488d55a0             lea      rdx, [rbp - 0x60]
0000000140cc029b  0f58442460           addps    xmm0, xmmword ptr [rsp + 0x60]
0000000140cc02a0  488d8bd0100000       lea      rcx, [rbx + 0x10d0]
0000000140cc02a7  0f2945a0             movaps   xmmword ptr [rbp - 0x60], xmm0
0000000140cc02ab  e89024feff           call     0x140ca2740
0000000140cc02b0  488b8df0050000       mov      rcx, qword ptr [rbp + 0x5f0]
0000000140cc02b7  488d85f0010000       lea      rax, [rbp + 0x1f0]
0000000140cc02be  483bc8               cmp      rcx, rax
0000000140cc02c1  7405                 je       0x140cc02c8
0000000140cc02c3  e838dcfe01           call     0x142cadf00
0000000140cc02c8  488b8de0010000       mov      rcx, qword ptr [rbp + 0x1e0]
0000000140cc02cf  488d45e0             lea      rax, [rbp - 0x20]
0000000140cc02d3  483bc8               cmp      rcx, rax
0000000140cc02d6  7405                 je       0x140cc02dd
0000000140cc02d8  e823dcfe01           call     0x142cadf00
0000000140cc02dd  440f28ac24a00d0000   movaps   xmm13, xmmword ptr [rsp + 0xda0]
0000000140cc02e6  440f288c24e00d0000   movaps   xmm9, xmmword ptr [rsp + 0xde0]
0000000140cc02ef  440f288424f00d0000   movaps   xmm8, xmmword ptr [rsp + 0xdf0]
0000000140cc02f8  0f28bc24000e0000     movaps   xmm7, xmmword ptr [rsp + 0xe00]
0000000140cc0300  4c8bbc24280e0000     mov      r15, qword ptr [rsp + 0xe28]
0000000140cc0308  4c8bb424300e0000     mov      r14, qword ptr [rsp + 0xe30]
0000000140cc0310  4c8bac24380e0000     mov      r13, qword ptr [rsp + 0xe38]
0000000140cc0318  4c8ba424400e0000     mov      r12, qword ptr [rsp + 0xe40]
0000000140cc0320  39bbf8000000         cmp      dword ptr [rbx + 0xf8], edi
0000000140cc0326  7e2e                 jle      0x140cc0356
0000000140cc0328  488bf7               mov      rsi, rdi
0000000140cc032b  0f1f440000           nop      dword ptr [rax + rax]
0000000140cc0330  488b83f0000000       mov      rax, qword ptr [rbx + 0xf0]
0000000140cc0337  0f28ce               movaps   xmm1, xmm6
0000000140cc033a  488b4c3028           mov      rcx, qword ptr [rax + rsi + 0x28]
0000000140cc033f  488b01               mov      rax, qword ptr [rcx]
0000000140cc0342  ff9090000000         call     qword ptr [rax + 0x90]
0000000140cc0348  ffc7                 inc      edi
0000000140cc034a  488d7630             lea      rsi, [rsi + 0x30]
0000000140cc034e  3bbbf8000000         cmp      edi, dword ptr [rbx + 0xf8]
0000000140cc0354  7cda                 jl       0x140cc0330
0000000140cc0356  488b8d400c0000       mov      rcx, qword ptr [rbp + 0xc40]
0000000140cc035d  488d8540080000       lea      rax, [rbp + 0x840]
0000000140cc0364  0f28b424100e0000     movaps   xmm6, xmmword ptr [rsp + 0xe10]
0000000140cc036c  488bbc24480e0000     mov      rdi, qword ptr [rsp + 0xe48]
0000000140cc0374  488bb424500e0000     mov      rsi, qword ptr [rsp + 0xe50]
0000000140cc037c  c683831a000001       mov      byte ptr [rbx + 0x1a83], 1
0000000140cc0383  488b9c24580e0000     mov      rbx, qword ptr [rsp + 0xe58]
0000000140cc038b  483bc8               cmp      rcx, rax
0000000140cc038e  7405                 je       0x140cc0395
0000000140cc0390  e86bdbfe01           call     0x142cadf00
0000000140cc0395  488b8d30080000       mov      rcx, qword ptr [rbp + 0x830]
0000000140cc039c  488d8530060000       lea      rax, [rbp + 0x630]
0000000140cc03a3  483bc8               cmp      rcx, rax
0000000140cc03a6  7405                 je       0x140cc03ad
0000000140cc03a8  e853dbfe01           call     0x142cadf00
0000000140cc03ad  488b8d800c0000       mov      rcx, qword ptr [rbp + 0xc80]
0000000140cc03b4  4833cc               xor      rcx, rsp
0000000140cc03b7  e88439a001           call     0x1426c3d40
0000000140cc03bc  4881c4600e0000       add      rsp, 0xe60
0000000140cc03c3  5d                   pop      rbp
0000000140cc03c4  c3                   ret      
