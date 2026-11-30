; 0x142cf5850..0x142cf5c00 linear .pdata disassembly
0000000142cf5850  4056                 push     rsi
0000000142cf5852  57                   push     rdi
0000000142cf5853  4156                 push     r14
0000000142cf5855  4883ec70             sub      rsp, 0x70
0000000142cf5859  0f1021               movups   xmm4, xmmword ptr [rcx]
0000000142cf585c  4c8bf2               mov      r14, rdx
0000000142cf585f  0f28dc               movaps   xmm3, xmm4
0000000142cf5862  440f291c24           movaps   xmmword ptr [rsp], xmm11
0000000142cf5867  66440f6f1d707a8f00   movdqa   xmm11, xmmword ptr [rip + 0x8f7a70]
0000000142cf5870  0f59dc               mulps    xmm3, xmm4
0000000142cf5873  4963f0               movsxd   rsi, r8d
0000000142cf5876  0f28cb               movaps   xmm1, xmm3
0000000142cf5879  0fc6cb99             shufps   xmm1, xmm3, 0x99
0000000142cf587d  f30f58d9             addss    xmm3, xmm1
0000000142cf5881  0f28c1               movaps   xmm0, xmm1
0000000142cf5884  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cf5888  f30f58d8             addss    xmm3, xmm0
0000000142cf588c  0fc6db00             shufps   xmm3, xmm3, 0
0000000142cf5890  0f28c3               movaps   xmm0, xmm3
0000000142cf5893  0fc205057a8f0001     cmpltps  xmm0, xmmword ptr [rip + 0x8f7a05]
0000000142cf589b  0f50c0               movmskps eax, xmm0
0000000142cf589e  83f80f               cmp      eax, 0xf
0000000142cf58a1  7511                 jne      0x142cf58b4
0000000142cf58a3  0f28c4               movaps   xmm0, xmm4
0000000142cf58a6  440f281c24           movaps   xmm11, xmmword ptr [rsp]
0000000142cf58ab  4883c470             add      rsp, 0x70
0000000142cf58af  415e                 pop      r14
0000000142cf58b1  5f                   pop      rdi
0000000142cf58b2  5e                   pop      rsi
0000000142cf58b3  c3                   ret      
0000000142cf58b4  0f282d95798f00       movaps   xmm5, xmmword ptr [rip + 0x8f7995]
0000000142cf58bb  4533d2               xor      r10d, r10d
0000000142cf58be  0f52d3               rsqrtps  xmm2, xmm3
0000000142cf58c1  0f28c5               movaps   xmm0, xmm5
0000000142cf58c4  48899c2498000000     mov      qword ptr [rsp + 0x98], rbx
0000000142cf58cc  32db                 xor      bl, bl
0000000142cf58ce  0f59c3               mulps    xmm0, xmm3
0000000142cf58d1  0f29742450           movaps   xmmword ptr [rsp + 0x50], xmm6
0000000142cf58d6  0f28ca               movaps   xmm1, xmm2
0000000142cf58d9  0f59ca               mulps    xmm1, xmm2
0000000142cf58dc  0f59c8               mulps    xmm1, xmm0
0000000142cf58df  0f5ce9               subps    xmm5, xmm1
0000000142cf58e2  0f59ea               mulps    xmm5, xmm2
0000000142cf58e5  0f58ea               addps    xmm5, xmm2
0000000142cf58e8  0f59ec               mulps    xmm5, xmm4
0000000142cf58eb  4585c0               test     r8d, r8d
0000000142cf58ee  0f8e07030000         jle      0x142cf5bfb
0000000142cf58f4  0f283505f12800       movaps   xmm6, xmmword ptr [rip + 0x28f105]
0000000142cf58fb  4533c0               xor      r8d, r8d
0000000142cf58fe  4d8bde               mov      r11, r14
0000000142cf5901  410f101b             movups   xmm3, xmmword ptr [r11]
0000000142cf5905  0f28d3               movaps   xmm2, xmm3
0000000142cf5908  0f59d5               mulps    xmm2, xmm5
0000000142cf590b  0f28ca               movaps   xmm1, xmm2
0000000142cf590e  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cf5912  f30f58d1             addss    xmm2, xmm1
0000000142cf5916  0f28c1               movaps   xmm0, xmm1
0000000142cf5919  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cf591d  f30f58d0             addss    xmm2, xmm0
0000000142cf5921  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cf5925  0fc2d601             cmpltps  xmm2, xmm6
0000000142cf5929  0f50c2               movmskps eax, xmm2
0000000142cf592c  83f80f               cmp      eax, 0xf
0000000142cf592f  7579                 jne      0x142cf59aa
0000000142cf5931  0f28d4               movaps   xmm2, xmm4
0000000142cf5934  33c9                 xor      ecx, ecx
0000000142cf5936  0f59d3               mulps    xmm2, xmm3
0000000142cf5939  b301                 mov      bl, 1
0000000142cf593b  0f28ca               movaps   xmm1, xmm2
0000000142cf593e  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cf5942  f30f58d1             addss    xmm2, xmm1
0000000142cf5946  0f28c1               movaps   xmm0, xmm1
0000000142cf5949  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cf594d  f30f58d0             addss    xmm2, xmm0
0000000142cf5951  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cf5955  0f59d3               mulps    xmm2, xmm3
0000000142cf5958  0f28dc               movaps   xmm3, xmm4
0000000142cf595b  0f5cda               subps    xmm3, xmm2
0000000142cf595e  85f6                 test     esi, esi
0000000142cf5960  7e40                 jle      0x142cf59a2
0000000142cf5962  498bd6               mov      rdx, r14
0000000142cf5965  493bc8               cmp      rcx, r8
0000000142cf5968  742c                 je       0x142cf5996
0000000142cf596a  0f28d3               movaps   xmm2, xmm3
0000000142cf596d  0f5912               mulps    xmm2, xmmword ptr [rdx]
0000000142cf5970  0f28ca               movaps   xmm1, xmm2
0000000142cf5973  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cf5977  f30f58d1             addss    xmm2, xmm1
0000000142cf597b  0f28c1               movaps   xmm0, xmm1
0000000142cf597e  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cf5982  f30f58d0             addss    xmm2, xmm0
0000000142cf5986  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cf598a  0fc2d601             cmpltps  xmm2, xmm6
0000000142cf598e  0f50c2               movmskps eax, xmm2
0000000142cf5991  83f80f               cmp      eax, 0xf
0000000142cf5994  7414                 je       0x142cf59aa
0000000142cf5996  48ffc1               inc      rcx
0000000142cf5999  4883c210             add      rdx, 0x10
0000000142cf599d  483bce               cmp      rcx, rsi
0000000142cf59a0  7cc3                 jl       0x142cf5965
0000000142cf59a2  0f28c3               movaps   xmm0, xmm3
0000000142cf59a5  e909020000           jmp      0x142cf5bb3
0000000142cf59aa  41ffc2               inc      r10d
0000000142cf59ad  49ffc0               inc      r8
0000000142cf59b0  4983c310             add      r11, 0x10
0000000142cf59b4  443bd6               cmp      r10d, esi
0000000142cf59b7  0f8c44ffffff         jl       0x142cf5901
0000000142cf59bd  84db                 test     bl, bl
0000000142cf59bf  0f8436020000         je       0x142cf5bfb
0000000142cf59c5  4c89642468           mov      qword ptr [rsp + 0x68], r12
0000000142cf59ca  448d66ff             lea      r12d, [rsi - 1]
0000000142cf59ce  4c897c2460           mov      qword ptr [rsp + 0x60], r15
0000000142cf59d3  4533ff               xor      r15d, r15d
0000000142cf59d6  4889ac24a0000000     mov      qword ptr [rsp + 0xa0], rbp
0000000142cf59de  0f297c2440           movaps   xmmword ptr [rsp + 0x40], xmm7
0000000142cf59e3  440f29442430         movaps   xmmword ptr [rsp + 0x30], xmm8
0000000142cf59e9  440f294c2420         movaps   xmmword ptr [rsp + 0x20], xmm9
0000000142cf59ef  440f29542410         movaps   xmmword ptr [rsp + 0x10], xmm10
0000000142cf59f5  4585e4               test     r12d, r12d
0000000142cf59f8  0f8ef8010000         jle      0x142cf5bf6
0000000142cf59fe  440f28151a533700     movaps   xmm10, xmmword ptr [rip + 0x37531a]
0000000142cf5a06  440f28c4             movaps   xmm8, xmm4
0000000142cf5a0a  4533d2               xor      r10d, r10d
0000000142cf5a0d  bf01000000           mov      edi, 1
0000000142cf5a12  498bee               mov      rbp, r14
0000000142cf5a15  6666660f1f840000000000 nop      word ptr [rax + rax]
0000000142cf5a20  440f104d00           movups   xmm9, xmmword ptr [rbp]
0000000142cf5a25  410f28f8             movaps   xmm7, xmm8
0000000142cf5a29  410f59f9             mulps    xmm7, xmm9
0000000142cf5a2d  0f28cf               movaps   xmm1, xmm7
0000000142cf5a30  0fc6cf99             shufps   xmm1, xmm7, 0x99
0000000142cf5a34  f30f58f9             addss    xmm7, xmm1
0000000142cf5a38  0f28c1               movaps   xmm0, xmm1
0000000142cf5a3b  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cf5a3f  f30f58f8             addss    xmm7, xmm0
0000000142cf5a43  0f28c6               movaps   xmm0, xmm6
0000000142cf5a46  0fc6ff00             shufps   xmm7, xmm7, 0
0000000142cf5a4a  0fc2c702             cmpleps  xmm0, xmm7
0000000142cf5a4e  0f50c0               movmskps eax, xmm0
0000000142cf5a51  83f80f               cmp      eax, 0xf
0000000142cf5a54  0f8487010000         je       0x142cf5be1
0000000142cf5a5a  4d8d4201             lea      r8, [r10 + 1]
0000000142cf5a5e  448bdf               mov      r11d, edi
0000000142cf5a61  3bfe                 cmp      edi, esi
0000000142cf5a63  0f8d78010000         jge      0x142cf5be1
0000000142cf5a69  488d5d10             lea      rbx, [rbp + 0x10]
0000000142cf5a6d  0f1f00               nop      dword ptr [rax]
0000000142cf5a70  0f1023               movups   xmm4, xmmword ptr [rbx]
0000000142cf5a73  0f28dc               movaps   xmm3, xmm4
0000000142cf5a76  410f59d8             mulps    xmm3, xmm8
0000000142cf5a7a  0f28cb               movaps   xmm1, xmm3
0000000142cf5a7d  0fc6cb99             shufps   xmm1, xmm3, 0x99
0000000142cf5a81  f30f58d9             addss    xmm3, xmm1
0000000142cf5a85  0f28c1               movaps   xmm0, xmm1
0000000142cf5a88  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cf5a8c  f30f58d8             addss    xmm3, xmm0
0000000142cf5a90  0f28c6               movaps   xmm0, xmm6
0000000142cf5a93  0fc6db00             shufps   xmm3, xmm3, 0
0000000142cf5a97  0fc2c302             cmpleps  xmm0, xmm3
0000000142cf5a9b  0f50c0               movmskps eax, xmm0
0000000142cf5a9e  83f80f               cmp      eax, 0xf
0000000142cf5aa1  0f8427010000         je       0x142cf5bce
0000000142cf5aa7  410f28d1             movaps   xmm2, xmm9
0000000142cf5aab  0f59d4               mulps    xmm2, xmm4
0000000142cf5aae  0f28ca               movaps   xmm1, xmm2
0000000142cf5ab1  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cf5ab5  f30f58d1             addss    xmm2, xmm1
0000000142cf5ab9  0f28c1               movaps   xmm0, xmm1
0000000142cf5abc  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cf5ac0  f30f58d0             addss    xmm2, xmm0
0000000142cf5ac4  410f28c3             movaps   xmm0, xmm11
0000000142cf5ac8  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cf5acc  0f28ca               movaps   xmm1, xmm2
0000000142cf5acf  0f59ca               mulps    xmm1, xmm2
0000000142cf5ad2  0fc2c101             cmpltps  xmm0, xmm1
0000000142cf5ad6  0f50c0               movmskps eax, xmm0
0000000142cf5ad9  83f80f               cmp      eax, 0xf
0000000142cf5adc  0f84ec000000         je       0x142cf5bce
0000000142cf5ae2  0f28ea               movaps   xmm5, xmm2
0000000142cf5ae5  410f28c2             movaps   xmm0, xmm10
0000000142cf5ae9  0f5cc1               subps    xmm0, xmm1
0000000142cf5aec  0f59eb               mulps    xmm5, xmm3
0000000142cf5aef  410f28ca             movaps   xmm1, xmm10
0000000142cf5af3  0f59d7               mulps    xmm2, xmm7
0000000142cf5af6  0f5ec8               divps    xmm1, xmm0
0000000142cf5af9  0f5cef               subps    xmm5, xmm7
0000000142cf5afc  0f5cd3               subps    xmm2, xmm3
0000000142cf5aff  0f59e9               mulps    xmm5, xmm1
0000000142cf5b02  0f59d1               mulps    xmm2, xmm1
0000000142cf5b05  0f28c5               movaps   xmm0, xmm5
0000000142cf5b08  0fc2c601             cmpltps  xmm0, xmm6
0000000142cf5b0c  0f50c0               movmskps eax, xmm0
0000000142cf5b0f  83f80f               cmp      eax, 0xf
0000000142cf5b12  0f84b6000000         je       0x142cf5bce
0000000142cf5b18  0f28c2               movaps   xmm0, xmm2
0000000142cf5b1b  0fc2c601             cmpltps  xmm0, xmm6
0000000142cf5b1f  0f50c0               movmskps eax, xmm0
0000000142cf5b22  83f80f               cmp      eax, 0xf
0000000142cf5b25  0f84a3000000         je       0x142cf5bce
0000000142cf5b2b  410f28d9             movaps   xmm3, xmm9
0000000142cf5b2f  0f59e2               mulps    xmm4, xmm2
0000000142cf5b32  33c9                 xor      ecx, ecx
0000000142cf5b34  0f59dd               mulps    xmm3, xmm5
0000000142cf5b37  410f58d8             addps    xmm3, xmm8
0000000142cf5b3b  0f58dc               addps    xmm3, xmm4
0000000142cf5b3e  85f6                 test     esi, esi
0000000142cf5b40  7e45                 jle      0x142cf5b87
0000000142cf5b42  498bd6               mov      rdx, r14
0000000142cf5b45  493bca               cmp      rcx, r10
0000000142cf5b48  7431                 je       0x142cf5b7b
0000000142cf5b4a  493bc8               cmp      rcx, r8
0000000142cf5b4d  742c                 je       0x142cf5b7b
0000000142cf5b4f  0f28d3               movaps   xmm2, xmm3
0000000142cf5b52  0f5912               mulps    xmm2, xmmword ptr [rdx]
0000000142cf5b55  0f28ca               movaps   xmm1, xmm2
0000000142cf5b58  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cf5b5c  f30f58d1             addss    xmm2, xmm1
0000000142cf5b60  0f28c1               movaps   xmm0, xmm1
0000000142cf5b63  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cf5b67  f30f58d0             addss    xmm2, xmm0
0000000142cf5b6b  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cf5b6f  0fc2d601             cmpltps  xmm2, xmm6
0000000142cf5b73  0f50c2               movmskps eax, xmm2
0000000142cf5b76  83f80f               cmp      eax, 0xf
0000000142cf5b79  7453                 je       0x142cf5bce
0000000142cf5b7b  48ffc1               inc      rcx
0000000142cf5b7e  4883c210             add      rdx, 0x10
0000000142cf5b82  483bce               cmp      rcx, rsi
0000000142cf5b85  7cbe                 jl       0x142cf5b45
0000000142cf5b87  0f28c3               movaps   xmm0, xmm3
0000000142cf5b8a  440f284c2420         movaps   xmm9, xmmword ptr [rsp + 0x20]
0000000142cf5b90  440f28442430         movaps   xmm8, xmmword ptr [rsp + 0x30]
0000000142cf5b96  0f287c2440           movaps   xmm7, xmmword ptr [rsp + 0x40]
0000000142cf5b9b  488bac24a0000000     mov      rbp, qword ptr [rsp + 0xa0]
0000000142cf5ba3  440f28542410         movaps   xmm10, xmmword ptr [rsp + 0x10]
0000000142cf5ba9  4c8b642468           mov      r12, qword ptr [rsp + 0x68]
0000000142cf5bae  4c8b7c2460           mov      r15, qword ptr [rsp + 0x60]
0000000142cf5bb3  488b9c2498000000     mov      rbx, qword ptr [rsp + 0x98]
0000000142cf5bbb  0f28742450           movaps   xmm6, xmmword ptr [rsp + 0x50]
0000000142cf5bc0  440f281c24           movaps   xmm11, xmmword ptr [rsp]
0000000142cf5bc5  4883c470             add      rsp, 0x70
0000000142cf5bc9  415e                 pop      r14
0000000142cf5bcb  5f                   pop      rdi
0000000142cf5bcc  5e                   pop      rsi
0000000142cf5bcd  c3                   ret      
0000000142cf5bce  41ffc3               inc      r11d
0000000142cf5bd1  49ffc0               inc      r8
0000000142cf5bd4  4883c310             add      rbx, 0x10
0000000142cf5bd8  443bde               cmp      r11d, esi
0000000142cf5bdb  0f8c8ffeffff         jl       0x142cf5a70
0000000142cf5be1  41ffc7               inc      r15d
0000000142cf5be4  ffc7                 inc      edi
0000000142cf5be6  49ffc2               inc      r10
0000000142cf5be9  4883c510             add      rbp, 0x10
0000000142cf5bed  453bfc               cmp      r15d, r12d
0000000142cf5bf0  0f8c2afeffff         jl       0x142cf5a20
0000000142cf5bf6  0f28c6               movaps   xmm0, xmm6
0000000142cf5bf9  eb8f                 jmp      0x142cf5b8a
0000000142cf5bfb  0f28c4               movaps   xmm0, xmm4
0000000142cf5bfe  ebb3                 jmp      0x142cf5bb3
