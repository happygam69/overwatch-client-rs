; 0x142ceb9c0..0x142cec0b8 linear .pdata disassembly
0000000142ceb9c0  4053                 push     rbx
0000000142ceb9c2  55                   push     rbp
0000000142ceb9c3  56                   push     rsi
0000000142ceb9c4  57                   push     rdi
0000000142ceb9c5  4156                 push     r14
0000000142ceb9c7  4883ec60             sub      rsp, 0x60
0000000142ceb9cb  6683b9fa00000000     cmp      word ptr [rcx + 0xfa], 0
0000000142ceb9d3  4c8bf2               mov      r14, rdx
0000000142ceb9d6  0f29742450           movaps   xmmword ptr [rsp + 0x50], xmm6
0000000142ceb9db  488bd9               mov      rbx, rcx
0000000142ceb9de  0f297c2440           movaps   xmmword ptr [rsp + 0x40], xmm7
0000000142ceb9e3  440f29442430         movaps   xmmword ptr [rsp + 0x30], xmm8
0000000142ceb9e9  440f294c2420         movaps   xmmword ptr [rsp + 0x20], xmm9
0000000142ceb9ef  440f280d09902900     movaps   xmm9, xmmword ptr [rip + 0x299009]
0000000142ceb9f7  440f29542410         movaps   xmmword ptr [rsp + 0x10], xmm10
0000000142ceb9fd  450f57d2             xorps    xmm10, xmm10
0000000142ceba01  440f291c24           movaps   xmmword ptr [rsp], xmm11
0000000142ceba06  450f28d9             movaps   xmm11, xmm9
0000000142ceba0a  0f8eac010000         jle      0x142cebbbc
0000000142ceba10  4533db               xor      r11d, r11d
0000000142ceba13  66443b99e4000000     cmp      r11w, word ptr [rcx + 0xe4]
0000000142ceba1b  0f8d9b010000         jge      0x142cebbbc
0000000142ceba21  418bf3               mov      esi, r11d
0000000142ceba24  418beb               mov      ebp, r11d
0000000142ceba27  418bfb               mov      edi, r11d
0000000142ceba2a  660f1f440000         nop      word ptr [rax + rax]
0000000142ceba30  488b4310             mov      rax, qword ptr [rbx + 0x10]
0000000142ceba34  440f2f1407           comiss   xmm10, dword ptr [rdi + rax]
0000000142ceba39  0f825e010000         jb       0x142cebb9d
0000000142ceba3f  4c8b9378010000       mov      r10, qword ptr [rbx + 0x178]
0000000142ceba46  488b4358             mov      rax, qword ptr [rbx + 0x58]
0000000142ceba4a  0f103406             movups   xmm6, xmmword ptr [rsi + rax]
0000000142ceba4e  488b03               mov      rax, qword ptr [rbx]
0000000142ceba51  0f103c06             movups   xmm7, xmmword ptr [rsi + rax]
0000000142ceba55  488b4360             mov      rax, qword ptr [rbx + 0x60]
0000000142ceba59  0f28ef               movaps   xmm5, xmm7
0000000142ceba5c  0fc6efaa             shufps   xmm5, xmm7, 0xaa
0000000142ceba60  0f28e7               movaps   xmm4, xmm7
0000000142ceba63  0fc6e755             shufps   xmm4, xmm7, 0x55
0000000142ceba67  0f28cd               movaps   xmm1, xmm5
0000000142ceba6a  0fc6ff00             shufps   xmm7, xmm7, 0
0000000142ceba6e  0f28c4               movaps   xmm0, xmm4
0000000142ceba71  480fbf0c28           movsx    rcx, word ptr [rax + rbp]
0000000142ceba76  440f28c7             movaps   xmm8, xmm7
0000000142ceba7a  480fbf542802         movsx    rdx, word ptr [rax + rbp + 2]
0000000142ceba80  0f28d7               movaps   xmm2, xmm7
0000000142ceba83  4c0fbf442804         movsx    r8, word ptr [rax + rbp + 4]
0000000142ceba89  0f28df               movaps   xmm3, xmm7
0000000142ceba8c  4c0fbf4c2806         movsx    r9, word ptr [rax + rbp + 6]
0000000142ceba92  488b8310010000       mov      rax, qword ptr [rbx + 0x110]
0000000142ceba99  48c1e106             shl      rcx, 6
0000000142ceba9d  48c1e206             shl      rdx, 6
0000000142cebaa1  49c1e006             shl      r8, 6
0000000142cebaa5  49c1e106             shl      r9, 6
0000000142cebaa9  420f59441110         mulps    xmm0, xmmword ptr [rcx + r10 + 0x10]
0000000142cebaaf  460f590411           mulps    xmm8, xmmword ptr [rcx + r10]
0000000142cebab4  420f594c1120         mulps    xmm1, xmmword ptr [rcx + r10 + 0x20]
0000000142cebaba  420f591412           mulps    xmm2, xmmword ptr [rdx + r10]
0000000142cebabf  460f58441130         addps    xmm8, xmmword ptr [rcx + r10 + 0x30]
0000000142cebac5  430f591c10           mulps    xmm3, xmmword ptr [r8 + r10]
0000000142cebaca  430f593c11           mulps    xmm7, xmmword ptr [r9 + r10]
0000000142cebacf  420f58541230         addps    xmm2, xmmword ptr [rdx + r10 + 0x30]
0000000142cebad5  430f585c1030         addps    xmm3, xmmword ptr [r8 + r10 + 0x30]
0000000142cebadb  440f58c0             addps    xmm8, xmm0
0000000142cebadf  0f28c6               movaps   xmm0, xmm6
0000000142cebae2  430f587c1130         addps    xmm7, xmmword ptr [r9 + r10 + 0x30]
0000000142cebae8  0fc6c600             shufps   xmm0, xmm6, 0
0000000142cebaec  440f58c1             addps    xmm8, xmm1
0000000142cebaf0  0f28cd               movaps   xmm1, xmm5
0000000142cebaf3  420f594c1220         mulps    xmm1, xmmword ptr [rdx + r10 + 0x20]
0000000142cebaf9  440f59c0             mulps    xmm8, xmm0
0000000142cebafd  0f28c4               movaps   xmm0, xmm4
0000000142cebb00  420f59441210         mulps    xmm0, xmmword ptr [rdx + r10 + 0x10]
0000000142cebb06  450f58c1             addps    xmm8, xmm9
0000000142cebb0a  0f58d0               addps    xmm2, xmm0
0000000142cebb0d  0f28c6               movaps   xmm0, xmm6
0000000142cebb10  0fc6c655             shufps   xmm0, xmm6, 0x55
0000000142cebb14  0f58d1               addps    xmm2, xmm1
0000000142cebb17  0f28cd               movaps   xmm1, xmm5
0000000142cebb1a  430f594c1020         mulps    xmm1, xmmword ptr [r8 + r10 + 0x20]
0000000142cebb20  430f596c1120         mulps    xmm5, xmmword ptr [r9 + r10 + 0x20]
0000000142cebb26  0f59d0               mulps    xmm2, xmm0
0000000142cebb29  0f28c4               movaps   xmm0, xmm4
0000000142cebb2c  430f59441010         mulps    xmm0, xmmword ptr [r8 + r10 + 0x10]
0000000142cebb32  430f59641110         mulps    xmm4, xmmword ptr [r9 + r10 + 0x10]
0000000142cebb38  440f58c2             addps    xmm8, xmm2
0000000142cebb3c  0f58d8               addps    xmm3, xmm0
0000000142cebb3f  0f28c6               movaps   xmm0, xmm6
0000000142cebb42  0fc6c6aa             shufps   xmm0, xmm6, 0xaa
0000000142cebb46  0f58fc               addps    xmm7, xmm4
0000000142cebb49  0fc6f6ff             shufps   xmm6, xmm6, 0xff
0000000142cebb4d  0f58d9               addps    xmm3, xmm1
0000000142cebb50  0f58fd               addps    xmm7, xmm5
0000000142cebb53  0f59d8               mulps    xmm3, xmm0
0000000142cebb56  0f100430             movups   xmm0, xmmword ptr [rax + rsi]
0000000142cebb5a  0f59fe               mulps    xmm7, xmm6
0000000142cebb5d  440f58c3             addps    xmm8, xmm3
0000000142cebb61  440f58c7             addps    xmm8, xmm7
0000000142cebb65  440f110430           movups   xmmword ptr [rax + rsi], xmm8
0000000142cebb6a  440f5cc0             subps    xmm8, xmm0
0000000142cebb6e  440f280d8a8e2900     movaps   xmm9, xmmword ptr [rip + 0x298e8a]
0000000142cebb76  450f59c0             mulps    xmm8, xmm8
0000000142cebb7a  410f28c8             movaps   xmm1, xmm8
0000000142cebb7e  410fc6c899           shufps   xmm1, xmm8, 0x99
0000000142cebb83  f3440f58c1           addss    xmm8, xmm1
0000000142cebb88  0f28c1               movaps   xmm0, xmm1
0000000142cebb8b  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cebb8f  f3440f58c0           addss    xmm8, xmm0
0000000142cebb94  450fc6c000           shufps   xmm8, xmm8, 0
0000000142cebb99  450f5fd8             maxps    xmm11, xmm8
0000000142cebb9d  0fbf83e4000000       movsx    eax, word ptr [rbx + 0xe4]
0000000142cebba4  41ffc3               inc      r11d
0000000142cebba7  4883c704             add      rdi, 4
0000000142cebbab  4883c508             add      rbp, 8
0000000142cebbaf  4883c610             add      rsi, 0x10
0000000142cebbb3  443bd8               cmp      r11d, eax
0000000142cebbb6  0f8c74feffff         jl       0x142ceba30
0000000142cebbbc  f30f109b98020000     movss    xmm3, dword ptr [rbx + 0x298]
0000000142cebbc4  410f2eda             ucomiss  xmm3, xmm10
0000000142cebbc8  7544                 jne      0x142cebc0e
0000000142cebbca  440f2e939c020000     ucomiss  xmm10, dword ptr [rbx + 0x29c]
0000000142cebbd2  753a                 jne      0x142cebc0e
0000000142cebbd4  80bb5403000000       cmp      byte ptr [rbx + 0x354], 0
0000000142cebbdb  7531                 jne      0x142cebc0e
0000000142cebbdd  0f1083b0010000       movups   xmm0, xmmword ptr [rbx + 0x1b0]
0000000142cebbe4  32c0                 xor      al, al
0000000142cebbe6  0f108bc0010000       movups   xmm1, xmmword ptr [rbx + 0x1c0]
0000000142cebbed  0f118310020000       movups   xmmword ptr [rbx + 0x210], xmm0
0000000142cebbf4  0f1083d0010000       movups   xmm0, xmmword ptr [rbx + 0x1d0]
0000000142cebbfb  0f118b20020000       movups   xmmword ptr [rbx + 0x220], xmm1
0000000142cebc02  0f118330020000       movups   xmmword ptr [rbx + 0x230], xmm0
0000000142cebc09  e97e040000           jmp      0x142cec08c
0000000142cebc0e  0f10b3e0010000       movups   xmm6, xmmword ptr [rbx + 0x1e0]
0000000142cebc15  0f5cb3b0010000       subps    xmm6, xmmword ptr [rbx + 0x1b0]
0000000142cebc1c  660f6f3dbc882900     movdqa   xmm7, xmmword ptr [rip + 0x2988bc]
0000000142cebc24  f3440f1005b7ee2800   movss    xmm8, dword ptr [rip + 0x28eeb7]
0000000142cebc2d  4c89ac2498000000     mov      qword ptr [rsp + 0x98], r13
0000000142cebc35  4532ed               xor      r13b, r13b
0000000142cebc38  0f28d6               movaps   xmm2, xmm6
0000000142cebc3b  0f59d6               mulps    xmm2, xmm6
0000000142cebc3e  0f28ca               movaps   xmm1, xmm2
0000000142cebc41  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cebc45  f30f58d1             addss    xmm2, xmm1
0000000142cebc49  0f28c1               movaps   xmm0, xmm1
0000000142cebc4c  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cebc50  f30f58d0             addss    xmm2, xmm0
0000000142cebc54  4438ab54030000       cmp      byte ptr [rbx + 0x354], r13b
0000000142cebc5b  0f85f7000000         jne      0x142cebd58
0000000142cebc61  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cebc65  0f28c7               movaps   xmm0, xmm7
0000000142cebc68  0fc2c201             cmpltps  xmm0, xmm2
0000000142cebc6c  0f50c0               movmskps eax, xmm0
0000000142cebc6f  83f80f               cmp      eax, 0xf
0000000142cebc72  0f84e0000000         je       0x142cebd58
0000000142cebc78  0f1093f0010000       movups   xmm2, xmmword ptr [rbx + 0x1f0]
0000000142cebc7f  f3410f5cd8           subss    xmm3, xmm8
0000000142cebc84  4c8d83ea000000       lea      r8, [rbx + 0xea]
0000000142cebc8b  488dabe4000000       lea      rbp, [rbx + 0xe4]
0000000142cebc92  f3410f595e04         mulss    xmm3, dword ptr [r14 + 4]
0000000142cebc98  f3410f58d8           addss    xmm3, xmm8
0000000142cebc9d  0f28eb               movaps   xmm5, xmm3
0000000142cebca0  0f109bc0010000       movups   xmm3, xmmword ptr [rbx + 0x1c0]
0000000142cebca7  0f28c3               movaps   xmm0, xmm3
0000000142cebcaa  0fc6ed00             shufps   xmm5, xmm5, 0
0000000142cebcae  0f59c2               mulps    xmm0, xmm2
0000000142cebcb1  0f28c8               movaps   xmm1, xmm0
0000000142cebcb4  0fc6c8b1             shufps   xmm1, xmm0, 0xb1
0000000142cebcb8  0f58c8               addps    xmm1, xmm0
0000000142cebcbb  0f28c1               movaps   xmm0, xmm1
0000000142cebcbe  0fc6c14e             shufps   xmm0, xmm1, 0x4e
0000000142cebcc2  0f58c1               addps    xmm0, xmm1
0000000142cebcc5  440fc2c801           cmpltps  xmm9, xmm0
0000000142cebcca  660f6f05ce5a2900     movdqa   xmm0, xmmword ptr [rip + 0x295ace]
0000000142cebcd2  410f28e1             movaps   xmm4, xmm9
0000000142cebcd6  0f57c2               xorps    xmm0, xmm2
0000000142cebcd9  440f54ca             andps    xmm9, xmm2
0000000142cebcdd  0f55e0               andnps   xmm4, xmm0
0000000142cebce0  410f56e1             orps     xmm4, xmm9
0000000142cebce4  0f5ce3               subps    xmm4, xmm3
0000000142cebce7  0f59e5               mulps    xmm4, xmm5
0000000142cebcea  0f58e3               addps    xmm4, xmm3
0000000142cebced  0f28c4               movaps   xmm0, xmm4
0000000142cebcf0  0f59c4               mulps    xmm0, xmm4
0000000142cebcf3  0f28c8               movaps   xmm1, xmm0
0000000142cebcf6  0fc6c8b1             shufps   xmm1, xmm0, 0xb1
0000000142cebcfa  0f58c8               addps    xmm1, xmm0
0000000142cebcfd  410f28c0             movaps   xmm0, xmm8
0000000142cebd01  0f28d8               movaps   xmm3, xmm0
0000000142cebd04  0f1083d0010000       movups   xmm0, xmmword ptr [rbx + 0x1d0]
0000000142cebd0b  0f28d1               movaps   xmm2, xmm1
0000000142cebd0e  0fc6d14e             shufps   xmm2, xmm1, 0x4e
0000000142cebd12  0f58d1               addps    xmm2, xmm1
0000000142cebd15  0f108b00020000       movups   xmm1, xmmword ptr [rbx + 0x200]
0000000142cebd1c  0f5cc8               subps    xmm1, xmm0
0000000142cebd1f  f30f51d2             sqrtss   xmm2, xmm2
0000000142cebd23  0f59cd               mulps    xmm1, xmm5
0000000142cebd26  f30f5eda             divss    xmm3, xmm2
0000000142cebd2a  0f59ee               mulps    xmm5, xmm6
0000000142cebd2d  0f58c8               addps    xmm1, xmm0
0000000142cebd30  0fc6db00             shufps   xmm3, xmm3, 0
0000000142cebd34  0f59dc               mulps    xmm3, xmm4
0000000142cebd37  0f58abb0010000       addps    xmm5, xmmword ptr [rbx + 0x1b0]
0000000142cebd3e  0f11ab10020000       movups   xmmword ptr [rbx + 0x210], xmm5
0000000142cebd45  0f119b20020000       movups   xmmword ptr [rbx + 0x220], xmm3
0000000142cebd4c  0f118b30020000       movups   xmmword ptr [rbx + 0x230], xmm1
0000000142cebd53  e982000000           jmp      0x142cebdda
0000000142cebd58  0f1083e0010000       movups   xmm0, xmmword ptr [rbx + 0x1e0]
0000000142cebd5f  4c8d83ea000000       lea      r8, [rbx + 0xea]
0000000142cebd66  0f108bf0010000       movups   xmm1, xmmword ptr [rbx + 0x1f0]
0000000142cebd6d  490fbf10             movsx    rdx, word ptr [r8]
0000000142cebd71  488dabe4000000       lea      rbp, [rbx + 0xe4]
0000000142cebd78  0fbf4500             movsx    eax, word ptr [rbp]
0000000142cebd7c  0f118310020000       movups   xmmword ptr [rbx + 0x210], xmm0
0000000142cebd83  0f108300020000       movups   xmm0, xmmword ptr [rbx + 0x200]
0000000142cebd8a  0f118b20020000       movups   xmmword ptr [rbx + 0x220], xmm1
0000000142cebd91  0f118330020000       movups   xmmword ptr [rbx + 0x230], xmm0
0000000142cebd98  3bd0                 cmp      edx, eax
0000000142cebd9a  7d3b                 jge      0x142cebdd7
0000000142cebd9c  488bca               mov      rcx, rdx
0000000142cebd9f  48c1e104             shl      rcx, 4
0000000142cebda3  488b8328010000       mov      rax, qword ptr [rbx + 0x128]
0000000142cebdaa  488d4910             lea      rcx, [rcx + 0x10]
0000000142cebdae  0f28054b8c2900       movaps   xmm0, xmmword ptr [rip + 0x298c4b]
0000000142cebdb5  ffc2                 inc      edx
0000000142cebdb7  0f114401f0           movups   xmmword ptr [rcx + rax - 0x10], xmm0
0000000142cebdbc  488b8330010000       mov      rax, qword ptr [rbx + 0x130]
0000000142cebdc3  0f280d368c2900       movaps   xmm1, xmmword ptr [rip + 0x298c36]
0000000142cebdca  0f114c01f0           movups   xmmword ptr [rcx + rax - 0x10], xmm1
0000000142cebdcf  0fbf4500             movsx    eax, word ptr [rbp]
0000000142cebdd3  3bd0                 cmp      edx, eax
0000000142cebdd5  7ccc                 jl       0x142cebda3
0000000142cebdd7  41b501               mov      r13b, 1
0000000142cebdda  80bb5403000000       cmp      byte ptr [rbx + 0x354], 0
0000000142cebde1  752d                 jne      0x142cebe10
0000000142cebde3  410fc2fb01           cmpltps  xmm7, xmm11
0000000142cebde8  0f50c7               movmskps eax, xmm7
0000000142cebdeb  83f80f               cmp      eax, 0xf
0000000142cebdee  7420                 je       0x142cebe10
0000000142cebdf0  f3440f109b9c020000   movss    xmm11, dword ptr [rbx + 0x29c]
0000000142cebdf9  f3450f5cd8           subss    xmm11, xmm8
0000000142cebdfe  f3450f595e04         mulss    xmm11, dword ptr [r14 + 4]
0000000142cebe04  f3450f58d8           addss    xmm11, xmm8
0000000142cebe09  450fc6db00           shufps   xmm11, xmm11, 0
0000000142cebe0e  eb65                 jmp      0x142cebe75
0000000142cebe10  490fbf10             movsx    rdx, word ptr [r8]
0000000142cebe14  0fbf4500             movsx    eax, word ptr [rbp]
0000000142cebe18  440f281d00ef3700     movaps   xmm11, xmmword ptr [rip + 0x37ef00]
0000000142cebe20  3bd0                 cmp      edx, eax
0000000142cebe22  7d4e                 jge      0x142cebe72
0000000142cebe24  488bca               mov      rcx, rdx
0000000142cebe27  48c1e104             shl      rcx, 4
0000000142cebe2b  0f1f440000           nop      dword ptr [rax + rax]
0000000142cebe30  488b8328010000       mov      rax, qword ptr [rbx + 0x128]
0000000142cebe37  488d4910             lea      rcx, [rcx + 0x10]
0000000142cebe3b  0f2805be8b2900       movaps   xmm0, xmmword ptr [rip + 0x298bbe]
0000000142cebe42  ffc2                 inc      edx
0000000142cebe44  0f114401f0           movups   xmmword ptr [rcx + rax - 0x10], xmm0
0000000142cebe49  488b8330010000       mov      rax, qword ptr [rbx + 0x130]
0000000142cebe50  0f280da98b2900       movaps   xmm1, xmmword ptr [rip + 0x298ba9]
0000000142cebe57  0f114c01f0           movups   xmmword ptr [rcx + rax - 0x10], xmm1
0000000142cebe5c  0fbf4500             movsx    eax, word ptr [rbp]
0000000142cebe60  3bd0                 cmp      edx, eax
0000000142cebe62  7ccc                 jl       0x142cebe30
0000000142cebe64  4c8d83ea000000       lea      r8, [rbx + 0xea]
0000000142cebe6b  488dabe4000000       lea      rbp, [rbx + 0xe4]
0000000142cebe72  41b501               mov      r13b, 1
0000000142cebe75  6683bbfa00000000     cmp      word ptr [rbx + 0xfa], 0
0000000142cebe7d  0f8ef6010000         jle      0x142cec079
0000000142cebe83  490fbf30             movsx    rsi, word ptr [r8]
0000000142cebe87  0fbf4500             movsx    eax, word ptr [rbp]
0000000142cebe8b  3bf0                 cmp      esi, eax
0000000142cebe8d  0f8de6010000         jge      0x142cec079
0000000142cebe93  4c89bc24a0000000     mov      qword ptr [rsp + 0xa0], r15
0000000142cebe9b  4c8d34b500000000     lea      r14, [rsi*4]
0000000142cebea3  488bfe               mov      rdi, rsi
0000000142cebea6  4c89a42490000000     mov      qword ptr [rsp + 0x90], r12
0000000142cebeae  48c1e704             shl      rdi, 4
0000000142cebeb2  4c8d3c36             lea      r15, [rsi + rsi]
0000000142cebeb6  66660f1f840000000000 nop      word ptr [rax + rax]
0000000142cebec0  488b4310             mov      rax, qword ptr [rbx + 0x10]
0000000142cebec4  450f2e1406           ucomiss  xmm10, dword ptr [r14 + rax]
0000000142cebec9  0f8480010000         je       0x142cec04f
0000000142cebecf  488b4348             mov      rax, qword ptr [rbx + 0x48]
0000000142cebed3  490fbf0c07           movsx    rcx, word ptr [r15 + rax]
0000000142cebed8  6683f9ff             cmp      cx, -1
0000000142cebedc  0f846d010000         je       0x142cec04f
0000000142cebee2  8bd1                 mov      edx, ecx
0000000142cebee4  3bce                 cmp      ecx, esi
0000000142cebee6  0f8463010000         je       0x142cec04f
0000000142cebeec  4c8b9b70010000       mov      r11, qword ptr [rbx + 0x170]
0000000142cebef3  4803c9               add      rcx, rcx
0000000142cebef6  488b4358             mov      rax, qword ptr [rbx + 0x58]
0000000142cebefa  4c8ba310010000       mov      r12, qword ptr [rbx + 0x110]
0000000142cebf01  0f103cc8             movups   xmm7, xmmword ptr [rax + rcx*8]
0000000142cebf05  8d049500000000       lea      eax, [rdx*4]
0000000142cebf0c  450f100c3c           movups   xmm9, xmmword ptr [r12 + rdi]
0000000142cebf11  4863c8               movsxd   rcx, eax
0000000142cebf14  410f28f1             movaps   xmm6, xmm9
0000000142cebf18  488b4360             mov      rax, qword ptr [rbx + 0x60]
0000000142cebf1c  410f28e1             movaps   xmm4, xmm9
0000000142cebf20  410fc6f100           shufps   xmm6, xmm9, 0
0000000142cebf25  410f28e9             movaps   xmm5, xmm9
0000000142cebf29  440f28c6             movaps   xmm8, xmm6
0000000142cebf2d  410fc6e155           shufps   xmm4, xmm9, 0x55
0000000142cebf32  0f28d6               movaps   xmm2, xmm6
0000000142cebf35  410fc6e9aa           shufps   xmm5, xmm9, 0xaa
0000000142cebf3a  480fbf1448           movsx    rdx, word ptr [rax + rcx*2]
0000000142cebf3f  0f28de               movaps   xmm3, xmm6
0000000142cebf42  4c0fbf444802         movsx    r8, word ptr [rax + rcx*2 + 2]
0000000142cebf48  0f28c4               movaps   xmm0, xmm4
0000000142cebf4b  4c0fbf4c4804         movsx    r9, word ptr [rax + rcx*2 + 4]
0000000142cebf51  0f28cd               movaps   xmm1, xmm5
0000000142cebf54  4c0fbf544806         movsx    r10, word ptr [rax + rcx*2 + 6]
0000000142cebf5a  48c1e206             shl      rdx, 6
0000000142cebf5e  49c1e006             shl      r8, 6
0000000142cebf62  49c1e106             shl      r9, 6
0000000142cebf66  49c1e206             shl      r10, 6
0000000142cebf6a  420f59441a10         mulps    xmm0, xmmword ptr [rdx + r11 + 0x10]
0000000142cebf70  460f59041a           mulps    xmm8, xmmword ptr [rdx + r11]
0000000142cebf75  420f594c1a20         mulps    xmm1, xmmword ptr [rdx + r11 + 0x20]
0000000142cebf7b  430f591418           mulps    xmm2, xmmword ptr [r8 + r11]
0000000142cebf80  430f591c19           mulps    xmm3, xmmword ptr [r9 + r11]
0000000142cebf85  430f59341a           mulps    xmm6, xmmword ptr [r10 + r11]
0000000142cebf8a  460f58441a30         addps    xmm8, xmmword ptr [rdx + r11 + 0x30]
0000000142cebf90  430f58541830         addps    xmm2, xmmword ptr [r8 + r11 + 0x30]
0000000142cebf96  430f585c1930         addps    xmm3, xmmword ptr [r9 + r11 + 0x30]
0000000142cebf9c  430f58741a30         addps    xmm6, xmmword ptr [r10 + r11 + 0x30]
0000000142cebfa2  440f58c0             addps    xmm8, xmm0
0000000142cebfa6  0f28c7               movaps   xmm0, xmm7
0000000142cebfa9  0fc6c700             shufps   xmm0, xmm7, 0
0000000142cebfad  440f58c1             addps    xmm8, xmm1
0000000142cebfb1  0f28cd               movaps   xmm1, xmm5
0000000142cebfb4  430f594c1820         mulps    xmm1, xmmword ptr [r8 + r11 + 0x20]
0000000142cebfba  440f59c0             mulps    xmm8, xmm0
0000000142cebfbe  0f28c4               movaps   xmm0, xmm4
0000000142cebfc1  430f59441810         mulps    xmm0, xmmword ptr [r8 + r11 + 0x10]
0000000142cebfc7  440f5805318a2900     addps    xmm8, xmmword ptr [rip + 0x298a31]
0000000142cebfcf  0f58d0               addps    xmm2, xmm0
0000000142cebfd2  0f28c7               movaps   xmm0, xmm7
0000000142cebfd5  0fc6c755             shufps   xmm0, xmm7, 0x55
0000000142cebfd9  0f58d1               addps    xmm2, xmm1
0000000142cebfdc  0f28cd               movaps   xmm1, xmm5
0000000142cebfdf  430f594c1920         mulps    xmm1, xmmword ptr [r9 + r11 + 0x20]
0000000142cebfe5  430f596c1a20         mulps    xmm5, xmmword ptr [r10 + r11 + 0x20]
0000000142cebfeb  0f59d0               mulps    xmm2, xmm0
0000000142cebfee  0f28c4               movaps   xmm0, xmm4
0000000142cebff1  430f59441910         mulps    xmm0, xmmword ptr [r9 + r11 + 0x10]
0000000142cebff7  430f59641a10         mulps    xmm4, xmmword ptr [r10 + r11 + 0x10]
0000000142cebffd  440f58c2             addps    xmm8, xmm2
0000000142cec001  0f58d8               addps    xmm3, xmm0
0000000142cec004  0f28c7               movaps   xmm0, xmm7
0000000142cec007  0fc6c7aa             shufps   xmm0, xmm7, 0xaa
0000000142cec00b  0fc6ffff             shufps   xmm7, xmm7, 0xff
0000000142cec00f  0f58f4               addps    xmm6, xmm4
0000000142cec012  0f58d9               addps    xmm3, xmm1
0000000142cec015  0f58f5               addps    xmm6, xmm5
0000000142cec018  0f59d8               mulps    xmm3, xmm0
0000000142cec01b  0f59f7               mulps    xmm6, xmm7
0000000142cec01e  440f58c3             addps    xmm8, xmm3
0000000142cec022  440f58c6             addps    xmm8, xmm6
0000000142cec026  4584ed               test     r13b, r13b
0000000142cec029  7413                 je       0x142cec03e
0000000142cec02b  450f11043c           movups   xmmword ptr [r12 + rdi], xmm8
0000000142cec030  488b8318010000       mov      rax, qword ptr [rbx + 0x118]
0000000142cec037  440f110407           movups   xmmword ptr [rdi + rax], xmm8
0000000142cec03c  eb11                 jmp      0x142cec04f
0000000142cec03e  450f5cc1             subps    xmm8, xmm9
0000000142cec042  450f59c3             mulps    xmm8, xmm11
0000000142cec046  450f58c1             addps    xmm8, xmm9
0000000142cec04a  450f11043c           movups   xmmword ptr [r12 + rdi], xmm8
0000000142cec04f  0fbf4d00             movsx    ecx, word ptr [rbp]
0000000142cec053  ffc6                 inc      esi
0000000142cec055  4983c604             add      r14, 4
0000000142cec059  4983c702             add      r15, 2
0000000142cec05d  4883c710             add      rdi, 0x10
0000000142cec061  3bf1                 cmp      esi, ecx
0000000142cec063  0f8c57feffff         jl       0x142cebec0
0000000142cec069  4c8bbc24a0000000     mov      r15, qword ptr [rsp + 0xa0]
0000000142cec071  4c8ba42490000000     mov      r12, qword ptr [rsp + 0x90]
0000000142cec079  410fb6c5             movzx    eax, r13b
0000000142cec07d  c6835403000000       mov      byte ptr [rbx + 0x354], 0
0000000142cec084  4c8bac2498000000     mov      r13, qword ptr [rsp + 0x98]
0000000142cec08c  0f28742450           movaps   xmm6, xmmword ptr [rsp + 0x50]
0000000142cec091  0f287c2440           movaps   xmm7, xmmword ptr [rsp + 0x40]
0000000142cec096  440f28442430         movaps   xmm8, xmmword ptr [rsp + 0x30]
0000000142cec09c  440f284c2420         movaps   xmm9, xmmword ptr [rsp + 0x20]
0000000142cec0a2  440f28542410         movaps   xmm10, xmmword ptr [rsp + 0x10]
0000000142cec0a8  440f281c24           movaps   xmm11, xmmword ptr [rsp]
0000000142cec0ad  4883c460             add      rsp, 0x60
0000000142cec0b1  415e                 pop      r14
0000000142cec0b3  5f                   pop      rdi
0000000142cec0b4  5e                   pop      rsi
0000000142cec0b5  5d                   pop      rbp
0000000142cec0b6  5b                   pop      rbx
0000000142cec0b7  c3                   ret      
