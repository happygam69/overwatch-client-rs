; 0x142cc0cc0..0x142cc138b linear .pdata disassembly
0000000142cc0cc0  4c8bdc               mov      r11, rsp
0000000142cc0cc3  55                   push     rbp
0000000142cc0cc4  57                   push     rdi
0000000142cc0cc5  498dab28feffff       lea      rbp, [r11 - 0x1d8]
0000000142cc0ccc  4881ecc8020000       sub      rsp, 0x2c8
0000000142cc0cd3  488b056652e000       mov      rax, qword ptr [rip + 0xe05266]
0000000142cc0cda  4833c4               xor      rax, rsp
0000000142cc0cdd  48898510010000       mov      qword ptr [rbp + 0x110], rax
0000000142cc0ce4  4c634220             movsxd   r8, dword ptr [rdx + 0x20]
0000000142cc0ce8  488bf9               mov      rdi, rcx
0000000142cc0ceb  4c634a24             movsxd   r9, dword ptr [rdx + 0x24]
0000000142cc0cef  488b4a18             mov      rcx, qword ptr [rdx + 0x18]
0000000142cc0cf3  4c8b5210             mov      r10, qword ptr [rdx + 0x10]
0000000142cc0cf7  488b4208             mov      rax, qword ptr [rdx + 8]
0000000142cc0cfb  48894c2450           mov      qword ptr [rsp + 0x50], rcx
0000000142cc0d00  4c89542448           mov      qword ptr [rsp + 0x48], r10
0000000142cc0d05  4889442460           mov      qword ptr [rsp + 0x60], rax
0000000142cc0d0a  4c89442438           mov      qword ptr [rsp + 0x38], r8
0000000142cc0d0f  4c894c2430           mov      qword ptr [rsp + 0x30], r9
0000000142cc0d14  4d3bc1               cmp      r8, r9
0000000142cc0d17  0f8d55060000         jge      0x142cc1372
0000000142cc0d1d  488b442430           mov      rax, qword ptr [rsp + 0x30]
0000000142cc0d22  4e8d0c81             lea      r9, [rcx + r8*4]
0000000142cc0d26  49895b18             mov      qword ptr [r11 + 0x18], rbx
0000000142cc0d2a  498973e8             mov      qword ptr [r11 - 0x18], rsi
0000000142cc0d2e  4d8963e0             mov      qword ptr [r11 - 0x20], r12
0000000142cc0d32  4d896bd8             mov      qword ptr [r11 - 0x28], r13
0000000142cc0d36  4d8973d0             mov      qword ptr [r11 - 0x30], r14
0000000142cc0d3a  4d897bc8             mov      qword ptr [r11 - 0x38], r15
0000000142cc0d3e  410f2973b8           movaps   xmmword ptr [r11 - 0x48], xmm6
0000000142cc0d43  0f283596bd9200       movaps   xmm6, xmmword ptr [rip + 0x92bd96]
0000000142cc0d4a  450f29a358ffffff     movaps   xmmword ptr [r11 - 0xa8], xmm12
0000000142cc0d52  f3440f1025899d2b00   movss    xmm12, dword ptr [rip + 0x2b9d89]
0000000142cc0d5b  450f29ab48ffffff     movaps   xmmword ptr [r11 - 0xb8], xmm13
0000000142cc0d63  66440f6f2dd4bd9200   movdqa   xmm13, xmmword ptr [rip + 0x92bdd4]
0000000142cc0d6c  410f297ba8           movaps   xmmword ptr [r11 - 0x58], xmm7
0000000142cc0d71  450f294398           movaps   xmmword ptr [r11 - 0x68], xmm8
0000000142cc0d76  450f294b88           movaps   xmmword ptr [r11 - 0x78], xmm9
0000000142cc0d7b  450f299378ffffff     movaps   xmmword ptr [r11 - 0x88], xmm10
0000000142cc0d83  450f299b68ffffff     movaps   xmmword ptr [r11 - 0x98], xmm11
0000000142cc0d8b  4c894c2440           mov      qword ptr [rsp + 0x40], r9
0000000142cc0d90  450f2e21             ucomiss  xmm12, dword ptr [r9]
0000000142cc0d94  0f8443050000         je       0x142cc12dd
0000000142cc0d9a  488b9788020000       mov      rdx, qword ptr [rdi + 0x288]
0000000142cc0da1  488b8780010000       mov      rax, qword ptr [rdi + 0x180]
0000000142cc0da8  482bc1               sub      rax, rcx
0000000142cc0dab  4889542468           mov      qword ptr [rsp + 0x68], rdx
0000000142cc0db0  4a630408             movsxd   rax, dword ptr [rax + r9]
0000000142cc0db4  4869c8c0010000       imul     rcx, rax, 0x1c0
0000000142cc0dbb  48894c2458           mov      qword ptr [rsp + 0x58], rcx
0000000142cc0dc0  80bc119a0100000c     cmp      byte ptr [rcx + rdx + 0x19a], 0xc
0000000142cc0dc8  488d0411             lea      rax, [rcx + rdx]
0000000142cc0dcc  440fb6ac11b2010000   movzx    r13d, byte ptr [rcx + rdx + 0x1b2]
0000000142cc0dd5  7509                 jne      0x142cc0de0
0000000142cc0dd7  0f106850             movups   xmm5, xmmword ptr [rax + 0x50]
0000000142cc0ddb  e971040000           jmp      0x142cc1251
0000000142cc0de0  0f104050             movups   xmm0, xmmword ptr [rax + 0x50]
0000000142cc0de4  4532e4               xor      r12b, r12b
0000000142cc0de7  4533ff               xor      r15d, r15d
0000000142cc0dea  33f6                 xor      esi, esi
0000000142cc0dec  0f294580             movaps   xmmword ptr [rbp - 0x80], xmm0
0000000142cc0df0  0f104860             movups   xmm1, xmmword ptr [rax + 0x60]
0000000142cc0df4  0f294d90             movaps   xmmword ptr [rbp - 0x70], xmm1
0000000142cc0df8  0f104070             movups   xmm0, xmmword ptr [rax + 0x70]
0000000142cc0dfc  0f2945a0             movaps   xmmword ptr [rbp - 0x60], xmm0
0000000142cc0e00  0f108880000000       movups   xmm1, xmmword ptr [rax + 0x80]
0000000142cc0e07  0f294db0             movaps   xmmword ptr [rbp - 0x50], xmm1
0000000142cc0e0b  0f108090000000       movups   xmm0, xmmword ptr [rax + 0x90]
0000000142cc0e12  0f2945c0             movaps   xmmword ptr [rbp - 0x40], xmm0
0000000142cc0e16  0f1088a0000000       movups   xmm1, xmmword ptr [rax + 0xa0]
0000000142cc0e1d  0f294dd0             movaps   xmmword ptr [rbp - 0x30], xmm1
0000000142cc0e21  8b841158010000       mov      eax, dword ptr [rcx + rdx + 0x158]
0000000142cc0e28  83f8ff               cmp      eax, -1
0000000142cc0e2b  0f841b040000         je       0x142cc124c
0000000142cc0e31  4898                 cdqe     
0000000142cc0e33  4c8d3440             lea      r14, [rax + rax*2]
0000000142cc0e37  488b87b8020000       mov      rax, qword ptr [rdi + 0x2b8]
0000000142cc0e3e  49c1e606             shl      r14, 6
0000000142cc0e42  4c89742470           mov      qword ptr [rsp + 0x70], r14
0000000142cc0e47  418b5c0648           mov      ebx, dword ptr [r14 + rax + 0x48]
0000000142cc0e4c  83fbff               cmp      ebx, -1
0000000142cc0e4f  0f8451010000         je       0x142cc0fa6
0000000142cc0e55  4c8b742460           mov      r14, qword ptr [rsp + 0x60]
0000000142cc0e5a  660f1f440000         nop      word ptr [rax + rax]
0000000142cc0e60  4883fe20             cmp      rsi, 0x20
0000000142cc0e64  0f8d37010000         jge      0x142cc0fa1
0000000142cc0e6a  448bc3               mov      r8d, ebx
0000000142cc0e6d  83e301               and      ebx, 1
0000000142cc0e70  41d1f8               sar      r8d, 1
0000000142cc0e73  4963c0               movsxd   rax, r8d
0000000142cc0e76  4c6bd058             imul     r10, rax, 0x58
0000000142cc0e7a  488d045b             lea      rax, [rbx + rbx*2]
0000000142cc0e7e  448bdb               mov      r11d, ebx
0000000142cc0e81  4c039748030000       add      r10, qword ptr [rdi + 0x348]
0000000142cc0e88  488d0c8500000000     lea      rcx, [rax*4]
0000000142cc0e90  498bc2               mov      rax, r10
0000000142cc0e93  482bc1               sub      rax, rcx
0000000142cc0e96  428b5c111c           mov      ebx, dword ptr [rcx + r10 + 0x1c]
0000000142cc0e9b  48634020             movsxd   rax, dword ptr [rax + 0x20]
0000000142cc0e9f  488d0c40             lea      rcx, [rax + rax*2]
0000000142cc0ea3  488b87b8020000       mov      rax, qword ptr [rdi + 0x2b8]
0000000142cc0eaa  48c1e106             shl      rcx, 6
0000000142cc0eae  80bc01b000000001     cmp      byte ptr [rcx + rax + 0xb0], 1
0000000142cc0eb6  0f85dc000000         jne      0x142cc0f98
0000000142cc0ebc  4863440150           movsxd   rax, dword ptr [rcx + rax + 0x50]
0000000142cc0ec1  4869c8c0010000       imul     rcx, rax, 0x1c0
0000000142cc0ec8  488b8788020000       mov      rax, qword ptr [rdi + 0x288]
0000000142cc0ecf  0fb69401ac010000     movzx    edx, byte ptr [rcx + rax + 0x1ac]
0000000142cc0ed7  4584ed               test     r13b, r13b
0000000142cc0eda  7414                 je       0x142cc0ef0
0000000142cc0edc  84d2                 test     dl, dl
0000000142cc0ede  0f84b4000000         je       0x142cc0f98
0000000142cc0ee4  80fa01               cmp      dl, 1
0000000142cc0ee7  7510                 jne      0x142cc0ef9
0000000142cc0ee9  41807a5200           cmp      byte ptr [r10 + 0x52], 0
0000000142cc0eee  eb03                 jmp      0x142cc0ef3
0000000142cc0ef0  80fa02               cmp      dl, 2
0000000142cc0ef3  0f859f000000         jne      0x142cc0f98
0000000142cc0ef9  0f10440150           movups   xmm0, xmmword ptr [rcx + rax + 0x50]
0000000142cc0efe  448984b590000000     mov      dword ptr [rbp + rsi*4 + 0x90], r8d
0000000142cc0f06  4c8d4d80             lea      r9, [rbp - 0x80]
0000000142cc0f0a  41ffc7               inc      r15d
0000000142cc0f0d  4c89742428           mov      qword ptr [rsp + 0x28], r14
0000000142cc0f12  0f2945e0             movaps   xmmword ptr [rbp - 0x20], xmm0
0000000142cc0f16  488d5540             lea      rdx, [rbp + 0x40]
0000000142cc0f1a  0f104c0160           movups   xmm1, xmmword ptr [rcx + rax + 0x60]
0000000142cc0f1f  48ffc6               inc      rsi
0000000142cc0f22  4c8bc7               mov      r8, rdi
0000000142cc0f25  4585db               test     r11d, r11d
0000000142cc0f28  0f294df0             movaps   xmmword ptr [rbp - 0x10], xmm1
0000000142cc0f2c  0f10440170           movups   xmm0, xmmword ptr [rcx + rax + 0x70]
0000000142cc0f31  0f294500             movaps   xmmword ptr [rbp], xmm0
0000000142cc0f35  0f108c0180000000     movups   xmm1, xmmword ptr [rcx + rax + 0x80]
0000000142cc0f3d  0f294d10             movaps   xmmword ptr [rbp + 0x10], xmm1
0000000142cc0f41  0f10840190000000     movups   xmm0, xmmword ptr [rcx + rax + 0x90]
0000000142cc0f49  488d4d80             lea      rcx, [rbp - 0x80]
0000000142cc0f4d  488d45e0             lea      rax, [rbp - 0x20]
0000000142cc0f51  480f45c1             cmovne   rax, rcx
0000000142cc0f55  0f294520             movaps   xmmword ptr [rbp + 0x20], xmm0
0000000142cc0f59  0f2845d0             movaps   xmm0, xmmword ptr [rbp - 0x30]
0000000142cc0f5d  488d4de0             lea      rcx, [rbp - 0x20]
0000000142cc0f61  4c0f45c9             cmovne   r9, rcx
0000000142cc0f65  0f294530             movaps   xmmword ptr [rbp + 0x30], xmm0
0000000142cc0f69  498bca               mov      rcx, r10
0000000142cc0f6c  4889442420           mov      qword ptr [rsp + 0x20], rax
0000000142cc0f71  e80a460000           call     0x142cc5580
0000000142cc0f76  83bd8000000001       cmp      dword ptr [rbp + 0x80], 1
0000000142cc0f7d  7419                 je       0x142cc0f98
0000000142cc0f7f  0f284d70             movaps   xmm1, xmmword ptr [rbp + 0x70]
0000000142cc0f83  0f28c1               movaps   xmm0, xmm1
0000000142cc0f86  0fc2c601             cmpltps  xmm0, xmm6
0000000142cc0f8a  0f50c0               movmskps eax, xmm0
0000000142cc0f8d  83f80f               cmp      eax, 0xf
0000000142cc0f90  7506                 jne      0x142cc0f98
0000000142cc0f92  41b401               mov      r12b, 1
0000000142cc0f95  0f28f1               movaps   xmm6, xmm1
0000000142cc0f98  83fbff               cmp      ebx, -1
0000000142cc0f9b  0f85bffeffff         jne      0x142cc0e60
0000000142cc0fa1  4c8b742470           mov      r14, qword ptr [rsp + 0x70]
0000000142cc0fa6  488b87b8020000       mov      rax, qword ptr [rdi + 0x2b8]
0000000142cc0fad  418b440654           mov      eax, dword ptr [r14 + rax + 0x54]
0000000142cc0fb2  83f8ff               cmp      eax, -1
0000000142cc0fb5  0f8576feffff         jne      0x142cc0e31
0000000142cc0fbb  4584e4               test     r12b, r12b
0000000142cc0fbe  0f8468020000         je       0x142cc122c
0000000142cc0fc4  0f2815559d3a00       movaps   xmm2, xmmword ptr [rip + 0x3a9d55]
0000000142cc0fcb  410f28c5             movaps   xmm0, xmm13
0000000142cc0fcf  0f28ca               movaps   xmm1, xmm2
0000000142cc0fd2  0f5c4dd0             subps    xmm1, xmmword ptr [rbp - 0x30]
0000000142cc0fd6  0f59ce               mulps    xmm1, xmm6
0000000142cc0fd9  0f584dd0             addps    xmm1, xmmword ptr [rbp - 0x30]
0000000142cc0fdd  0fc2c101             cmpltps  xmm0, xmm1
0000000142cc0fe1  0f50c0               movmskps eax, xmm0
0000000142cc0fe4  83f80f               cmp      eax, 0xf
0000000142cc0fe7  7503                 jne      0x142cc0fec
0000000142cc0fe9  0f28ca               movaps   xmm1, xmm2
0000000142cc0fec  4c8b6c2468           mov      r13, qword ptr [rsp + 0x68]
0000000142cc0ff1  4c8b642458           mov      r12, qword ptr [rsp + 0x58]
0000000142cc0ff6  488b442440           mov      rax, qword ptr [rsp + 0x40]
0000000142cc0ffb  488b4c2448           mov      rcx, qword ptr [rsp + 0x48]
0000000142cc1000  498d5d50             lea      rbx, [r13 + 0x50]
0000000142cc1004  4903dc               add      rbx, r12
0000000142cc1007  f30f1108             movss    dword ptr [rax], xmm1
0000000142cc100b  488b442438           mov      rax, qword ptr [rsp + 0x38]
0000000142cc1010  c6040101             mov      byte ptr [rcx + rax], 1
0000000142cc1014  43fe842c9a010000     inc      byte ptr [r12 + r13 + 0x19a]
0000000142cc101c  4380bc2cac01000002   cmp      byte ptr [r12 + r13 + 0x1ac], 2
0000000142cc1025  0f1033               movups   xmm6, xmmword ptr [rbx]
0000000142cc1028  0f107b10             movups   xmm7, xmmword ptr [rbx + 0x10]
0000000142cc102c  440f104320           movups   xmm8, xmmword ptr [rbx + 0x20]
0000000142cc1031  440f104b30           movups   xmm9, xmmword ptr [rbx + 0x30]
0000000142cc1036  440f105340           movups   xmm10, xmmword ptr [rbx + 0x40]
0000000142cc103b  440f105b50           movups   xmm11, xmmword ptr [rbx + 0x50]
0000000142cc1040  0f8487000000         je       0x142cc10cd
0000000142cc1046  488d542470           lea      rdx, [rsp + 0x70]
0000000142cc104b  0f294c2470           movaps   xmmword ptr [rsp + 0x70], xmm1
0000000142cc1050  488bcb               mov      rcx, rbx
0000000142cc1053  e8d84f0300           call     0x142cf6030
0000000142cc1058  430f109c2c90000000   movups   xmm3, xmmword ptr [r12 + r13 + 0x90]
0000000142cc1061  430f10642c70         movups   xmm4, xmmword ptr [r12 + r13 + 0x70]
0000000142cc1067  0f28d3               movaps   xmm2, xmm3
0000000142cc106a  430f10ac2c80000000   movups   xmm5, xmmword ptr [r12 + r13 + 0x80]
0000000142cc1073  0f28cc               movaps   xmm1, xmm4
0000000142cc1076  0fc6ccc9             shufps   xmm1, xmm4, 0xc9
0000000142cc107a  0f59cb               mulps    xmm1, xmm3
0000000142cc107d  0fc6d3c9             shufps   xmm2, xmm3, 0xc9
0000000142cc1081  0f28c2               movaps   xmm0, xmm2
0000000142cc1084  0f112b               movups   xmmword ptr [rbx], xmm5
0000000142cc1087  0f59c4               mulps    xmm0, xmm4
0000000142cc108a  430f115c2c60         movups   xmmword ptr [r12 + r13 + 0x60], xmm3
0000000142cc1090  430f115c2c20         movups   xmmword ptr [r12 + r13 + 0x20], xmm3
0000000142cc1096  0f5cc8               subps    xmm1, xmm0
0000000142cc1099  0f28c3               movaps   xmm0, xmm3
0000000142cc109c  0fc6c3ff             shufps   xmm0, xmm3, 0xff
0000000142cc10a0  0f59c4               mulps    xmm0, xmm4
0000000142cc10a3  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cc10a7  0f58c1               addps    xmm0, xmm1
0000000142cc10aa  0f28c8               movaps   xmm1, xmm0
0000000142cc10ad  0fc6c8c9             shufps   xmm1, xmm0, 0xc9
0000000142cc10b1  0f59cb               mulps    xmm1, xmm3
0000000142cc10b4  0f59c2               mulps    xmm0, xmm2
0000000142cc10b7  0f5cc8               subps    xmm1, xmm0
0000000142cc10ba  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cc10be  0f58c9               addps    xmm1, xmm1
0000000142cc10c1  0f58cc               addps    xmm1, xmm4
0000000142cc10c4  0f5ce9               subps    xmm5, xmm1
0000000142cc10c7  430f116c2c10         movups   xmmword ptr [r12 + r13 + 0x10], xmm5
0000000142cc10cd  4183ff20             cmp      r15d, 0x20
0000000142cc10d1  7510                 jne      0x142cc10e3
0000000142cc10d3  803d8afc5d0100       cmp      byte ptr [rip + 0x15dfc8a], 0
0000000142cc10da  7507                 jne      0x142cc10e3
0000000142cc10dc  c60581fc5d0101       mov      byte ptr [rip + 0x15dfc81], 1
0000000142cc10e3  4032f6               xor      sil, sil
0000000142cc10e6  4d63ff               movsxd   r15, r15d
0000000142cc10e9  4533f6               xor      r14d, r14d
0000000142cc10ec  4d85ff               test     r15, r15
0000000142cc10ef  0f8e7c000000         jle      0x142cc1171
0000000142cc10f5  41bc01000000         mov      r12d, 1
0000000142cc10fb  0f1f440000           nop      dword ptr [rax + rax]
0000000142cc1100  4a6384b590000000     movsxd   rax, dword ptr [rbp + r14*4 + 0x90]
0000000142cc1108  450fb6cc             movzx    r9d, r12b
0000000142cc110c  4c8b442460           mov      r8, qword ptr [rsp + 0x60]
0000000142cc1111  488bd7               mov      rdx, rdi
0000000142cc1114  486bd858             imul     rbx, rax, 0x58
0000000142cc1118  48039f48030000       add      rbx, qword ptr [rdi + 0x348]
0000000142cc111f  488bcb               mov      rcx, rbx
0000000142cc1122  e889450000           call     0x142cc56b0
0000000142cc1127  807b5200             cmp      byte ptr [rbx + 0x52], 0
0000000142cc112b  400fb6f6             movzx    esi, sil
0000000142cc112f  410f45f4             cmovne   esi, r12d
0000000142cc1133  49ffc6               inc      r14
0000000142cc1136  4d3bf7               cmp      r14, r15
0000000142cc1139  7cc5                 jl       0x142cc1100
0000000142cc113b  4c8b642458           mov      r12, qword ptr [rsp + 0x58]
0000000142cc1140  4084f6               test     sil, sil
0000000142cc1143  7425                 je       0x142cc116a
0000000142cc1145  0f283594b99200       movaps   xmm6, xmmword ptr [rip + 0x92b994]
0000000142cc114c  4c8b442438           mov      r8, qword ptr [rsp + 0x38]
0000000142cc1151  4c8b4c2440           mov      r9, qword ptr [rsp + 0x40]
0000000142cc1156  4c8b542448           mov      r10, qword ptr [rsp + 0x48]
0000000142cc115b  488b442430           mov      rax, qword ptr [rsp + 0x30]
0000000142cc1160  488b4c2450           mov      rcx, qword ptr [rsp + 0x50]
0000000142cc1165  e978010000           jmp      0x142cc12e2
0000000142cc116a  498d5d50             lea      rbx, [r13 + 0x50]
0000000142cc116e  4903dc               add      rbx, r12
0000000142cc1171  4c8b4c2440           mov      r9, qword ptr [rsp + 0x40]
0000000142cc1176  4c8b442438           mov      r8, qword ptr [rsp + 0x38]
0000000142cc117b  4c8b542448           mov      r10, qword ptr [rsp + 0x48]
0000000142cc1180  0f1133               movups   xmmword ptr [rbx], xmm6
0000000142cc1183  0f283556b99200       movaps   xmm6, xmmword ptr [rip + 0x92b956]
0000000142cc118a  0f117b10             movups   xmmword ptr [rbx + 0x10], xmm7
0000000142cc118e  440f114320           movups   xmmword ptr [rbx + 0x20], xmm8
0000000142cc1193  440f114b30           movups   xmmword ptr [rbx + 0x30], xmm9
0000000142cc1198  440f115340           movups   xmmword ptr [rbx + 0x40], xmm10
0000000142cc119d  440f115b50           movups   xmmword ptr [rbx + 0x50], xmm11
0000000142cc11a2  430f105c2c60         movups   xmm3, xmmword ptr [r12 + r13 + 0x60]
0000000142cc11a8  430f10642c70         movups   xmm4, xmmword ptr [r12 + r13 + 0x70]
0000000142cc11ae  0f28d3               movaps   xmm2, xmm3
0000000142cc11b1  0f102b               movups   xmm5, xmmword ptr [rbx]
0000000142cc11b4  0f28cc               movaps   xmm1, xmm4
0000000142cc11b7  0fc6ccc9             shufps   xmm1, xmm4, 0xc9
0000000142cc11bb  0f59cb               mulps    xmm1, xmm3
0000000142cc11be  430f11ac2c80000000   movups   xmmword ptr [r12 + r13 + 0x80], xmm5
0000000142cc11c7  0fc6d3c9             shufps   xmm2, xmm3, 0xc9
0000000142cc11cb  430f119c2c90000000   movups   xmmword ptr [r12 + r13 + 0x90], xmm3
0000000142cc11d4  0f2805459b3a00       movaps   xmm0, xmmword ptr [rip + 0x3a9b45]
0000000142cc11db  430f11842ca0000000   movups   xmmword ptr [r12 + r13 + 0xa0], xmm0
0000000142cc11e4  0f28c2               movaps   xmm0, xmm2
0000000142cc11e7  0f59c4               mulps    xmm0, xmm4
0000000142cc11ea  430f115c2c20         movups   xmmword ptr [r12 + r13 + 0x20], xmm3
0000000142cc11f0  0f5cc8               subps    xmm1, xmm0
0000000142cc11f3  0f28c3               movaps   xmm0, xmm3
0000000142cc11f6  0fc6c3ff             shufps   xmm0, xmm3, 0xff
0000000142cc11fa  0f59c4               mulps    xmm0, xmm4
0000000142cc11fd  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cc1201  0f58c1               addps    xmm0, xmm1
0000000142cc1204  0f28c8               movaps   xmm1, xmm0
0000000142cc1207  0fc6c8c9             shufps   xmm1, xmm0, 0xc9
0000000142cc120b  0f59cb               mulps    xmm1, xmm3
0000000142cc120e  0f59c2               mulps    xmm0, xmm2
0000000142cc1211  0f5cc8               subps    xmm1, xmm0
0000000142cc1214  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cc1218  0f58c9               addps    xmm1, xmm1
0000000142cc121b  0f58cc               addps    xmm1, xmm4
0000000142cc121e  0f5ce9               subps    xmm5, xmm1
0000000142cc1221  430f116c2c10         movups   xmmword ptr [r12 + r13 + 0x10], xmm5
0000000142cc1227  e9a0000000           jmp      0x142cc12cc
0000000142cc122c  0f2835adb89200       movaps   xmm6, xmmword ptr [rip + 0x92b8ad]
0000000142cc1233  488b4c2458           mov      rcx, qword ptr [rsp + 0x58]
0000000142cc1238  488b542468           mov      rdx, qword ptr [rsp + 0x68]
0000000142cc123d  4c8b442438           mov      r8, qword ptr [rsp + 0x38]
0000000142cc1242  4c8b4c2440           mov      r9, qword ptr [rsp + 0x40]
0000000142cc1247  4c8b542448           mov      r10, qword ptr [rsp + 0x48]
0000000142cc124c  0f106c1150           movups   xmm5, xmmword ptr [rcx + rdx + 0x50]
0000000142cc1251  0f105c1160           movups   xmm3, xmmword ptr [rcx + rdx + 0x60]
0000000142cc1256  0f10641170           movups   xmm4, xmmword ptr [rcx + rdx + 0x70]
0000000142cc125b  0f28d3               movaps   xmm2, xmm3
0000000142cc125e  0f11ac1180000000     movups   xmmword ptr [rcx + rdx + 0x80], xmm5
0000000142cc1266  0f28cc               movaps   xmm1, xmm4
0000000142cc1269  0fc6ccc9             shufps   xmm1, xmm4, 0xc9
0000000142cc126d  0f59cb               mulps    xmm1, xmm3
0000000142cc1270  0fc6d3c9             shufps   xmm2, xmm3, 0xc9
0000000142cc1274  0f119c1190000000     movups   xmmword ptr [rcx + rdx + 0x90], xmm3
0000000142cc127c  0f28059d9a3a00       movaps   xmm0, xmmword ptr [rip + 0x3a9a9d]
0000000142cc1283  0f118411a0000000     movups   xmmword ptr [rcx + rdx + 0xa0], xmm0
0000000142cc128b  0f28c2               movaps   xmm0, xmm2
0000000142cc128e  0f59c4               mulps    xmm0, xmm4
0000000142cc1291  0f115c1120           movups   xmmword ptr [rcx + rdx + 0x20], xmm3
0000000142cc1296  0f5cc8               subps    xmm1, xmm0
0000000142cc1299  0f28c3               movaps   xmm0, xmm3
0000000142cc129c  0fc6c3ff             shufps   xmm0, xmm3, 0xff
0000000142cc12a0  0f59c4               mulps    xmm0, xmm4
0000000142cc12a3  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cc12a7  0f58c1               addps    xmm0, xmm1
0000000142cc12aa  0f28c8               movaps   xmm1, xmm0
0000000142cc12ad  0fc6c8c9             shufps   xmm1, xmm0, 0xc9
0000000142cc12b1  0f59cb               mulps    xmm1, xmm3
0000000142cc12b4  0f59c2               mulps    xmm0, xmm2
0000000142cc12b7  0f5cc8               subps    xmm1, xmm0
0000000142cc12ba  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cc12be  0f58c9               addps    xmm1, xmm1
0000000142cc12c1  0f58cc               addps    xmm1, xmm4
0000000142cc12c4  0f5ce9               subps    xmm5, xmm1
0000000142cc12c7  0f116c1110           movups   xmmword ptr [rcx + rdx + 0x10], xmm5
0000000142cc12cc  488b442430           mov      rax, qword ptr [rsp + 0x30]
0000000142cc12d1  488b4c2450           mov      rcx, qword ptr [rsp + 0x50]
0000000142cc12d6  41c7010000803f       mov      dword ptr [r9], 0x3f800000
0000000142cc12dd  43c6040200           mov      byte ptr [r10 + r8], 0
0000000142cc12e2  49ffc0               inc      r8
0000000142cc12e5  4983c104             add      r9, 4
0000000142cc12e9  4c89442438           mov      qword ptr [rsp + 0x38], r8
0000000142cc12ee  4c894c2440           mov      qword ptr [rsp + 0x40], r9
0000000142cc12f3  4c3bc0               cmp      r8, rax
0000000142cc12f6  0f8c94faffff         jl       0x142cc0d90
0000000142cc12fc  440f28ac2420020000   movaps   xmm13, xmmword ptr [rsp + 0x220]
0000000142cc1305  440f28a42430020000   movaps   xmm12, xmmword ptr [rsp + 0x230]
0000000142cc130e  440f289c2440020000   movaps   xmm11, xmmword ptr [rsp + 0x240]
0000000142cc1317  440f28942450020000   movaps   xmm10, xmmword ptr [rsp + 0x250]
0000000142cc1320  440f288c2460020000   movaps   xmm9, xmmword ptr [rsp + 0x260]
0000000142cc1329  440f28842470020000   movaps   xmm8, xmmword ptr [rsp + 0x270]
0000000142cc1332  0f28bc2480020000     movaps   xmm7, xmmword ptr [rsp + 0x280]
0000000142cc133a  0f28b42490020000     movaps   xmm6, xmmword ptr [rsp + 0x290]
0000000142cc1342  4c8bbc24a0020000     mov      r15, qword ptr [rsp + 0x2a0]
0000000142cc134a  4c8bb424a8020000     mov      r14, qword ptr [rsp + 0x2a8]
0000000142cc1352  4c8bac24b0020000     mov      r13, qword ptr [rsp + 0x2b0]
0000000142cc135a  4c8ba424b8020000     mov      r12, qword ptr [rsp + 0x2b8]
0000000142cc1362  488bb424c0020000     mov      rsi, qword ptr [rsp + 0x2c0]
0000000142cc136a  488b9c24f0020000     mov      rbx, qword ptr [rsp + 0x2f0]
0000000142cc1372  488b8d10010000       mov      rcx, qword ptr [rbp + 0x110]
0000000142cc1379  4833cc               xor      rcx, rsp
0000000142cc137c  e8bf29a0ff           call     0x1426c3d40
0000000142cc1381  4881c4c8020000       add      rsp, 0x2c8
0000000142cc1388  5f                   pop      rdi
0000000142cc1389  5d                   pop      rbp
0000000142cc138a  c3                   ret      
