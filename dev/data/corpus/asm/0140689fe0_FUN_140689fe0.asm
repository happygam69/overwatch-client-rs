; 0x140689fe0..0x14068a473 linear .pdata disassembly
0000000140689fe0  4053                 push     rbx
0000000140689fe2  55                   push     rbp
0000000140689fe3  57                   push     rdi
0000000140689fe4  4154                 push     r12
0000000140689fe6  4156                 push     r14
0000000140689fe8  4157                 push     r15
0000000140689fea  4883ec58             sub      rsp, 0x58
0000000140689fee  488b51f8             mov      rdx, qword ptr [rcx - 8]
0000000140689ff2  48b81e6d2e7b32952b62 movabs   rax, 0x622b95327b2e6d1e
0000000140689ffc  4803d0               add      rdx, rax
0000000140689fff  488bf9               mov      rdi, rcx
000000014068a002  48b88144e4d078acc0d6 movabs   rax, 0xd6c0ac78d0e44481
000000014068a00c  488d4c2428           lea      rcx, [rsp + 0x28]
000000014068a011  4833d0               xor      rdx, rax
000000014068a014  e8478bfcff           call     0x140652b60
000000014068a019  4c8b642428           mov      r12, qword ptr [rsp + 0x28]
000000014068a01e  33ed                 xor      ebp, ebp
000000014068a020  4c8b7c2430           mov      r15, qword ptr [rsp + 0x30]
000000014068a025  448bf5               mov      r14d, ebp
000000014068a028  48b9a9ff70a0157139ba movabs   rcx, 0xba397115a070ffa9
000000014068a032  49b8891a91c7a9aa9440 movabs   r8, 0x4094aaa9c7911a89
000000014068a03c  49b938dd47fa90a91911 movabs   r9, 0x1119a990fa47dd38
000000014068a046  41396c2408           cmp      dword ptr [r12 + 8], ebp
000000014068a04b  751b                 jne      0x14068a068
000000014068a04d  41396f08             cmp      dword ptr [r15 + 8], ebp
000000014068a051  0f840e040000         je       0x14068a465
000000014068a057  498b1f               mov      rbx, qword ptr [r15]
000000014068a05a  41be01000000         mov      r14d, 1
000000014068a060  488b1b               mov      rbx, qword ptr [rbx]
000000014068a063  e9ec000000           jmp      0x14068a154
000000014068a068  498b0424             mov      rax, qword ptr [r12]
000000014068a06c  bd01000000           mov      ebp, 1
000000014068a071  488b10               mov      rdx, qword ptr [rax]
000000014068a074  4833d1               xor      rdx, rcx
000000014068a077  4903d0               add      rdx, r8
000000014068a07a  660f1f440000         nop      word ptr [rax + rax]
000000014068a080  80f300               xor      bl, 0
000000014068a083  711d                 jno      0x14068a0a2
000000014068a085  90                   nop      
000000014068a086  90                   nop      
000000014068a087  6690                 nop      
000000014068a089  c6c711               mov      bh, 0x11
000000014068a08c  5c                   pop      rsp
000000014068a08d  e8f5620000           call     0x140690387
000000014068a092  c6c0dc               mov      al, 0xdc
000000014068a095  80c0d0               add      al, 0xd0
000000014068a098  c6c2c3               mov      dl, 0xc3
000000014068a09b  e8ec020000           call     0x14068a38c
000000014068a0a0  0f8aeb130100         jp       0x14069b491
000000014068a0a6  80effe               sub      bh, 0xfe
000000014068a0a9  7cc9                 jl       0x14068a074
000000014068a0ab  80c665               add      dh, 0x65
000000014068a0ae  80c1d0               add      cl, 0xd0
000000014068a0b1  80c75c               add      bh, 0x5c
000000014068a0b4  6bb1db90710219       imul     esi, dword ptr [rcx + 0x27190db], 0x19
000000014068a0bb  8a0f                 mov      cl, byte ptr [rdi]
000000014068a0bd  b605                 mov      dh, 5
000000014068a0bf  08e6                 or       dh, ah
000000014068a0c1  1b03                 sbb      eax, dword ptr [rbx]
000000014068a0c3  488bca               mov      rcx, rdx
000000014068a0c6  48c1e138             shl      rcx, 0x38
000000014068a0ca  48c1ea08             shr      rdx, 8
000000014068a0ce  480bca               or       rcx, rdx
000000014068a0d1  4903c9               add      rcx, r9
000000014068a0d4  4833c8               xor      rcx, rax
000000014068a0d7  48898c2490000000     mov      qword ptr [rsp + 0x90], rcx
000000014068a0df  488d8c2490000000     lea      rcx, [rsp + 0x90]
000000014068a0e7  e8c493ebff           call     0x1405434b0
000000014068a0ec  488b842490000000     mov      rax, qword ptr [rsp + 0x90]
000000014068a0f4  488bd8               mov      rbx, rax
000000014068a0f7  48c1e021             shl      rax, 0x21
000000014068a0fb  48c1eb1f             shr      rbx, 0x1f
000000014068a0ff  480bd8               or       rbx, rax
000000014068a102  7342                 jae      0x14068a146
000000014068a104  8aed                 mov      ch, ch
000000014068a106  7237                 jb       0x14068a13f
000000014068a108  90                   nop      
000000014068a109  90                   nop      
000000014068a10a  6690                 nop      
000000014068a10c  0f892c810000         jns      0x14069223e
000000014068a112  5f                   pop      rdi
000000014068a113  f6df                 neg      bh
000000014068a115  80c3f0               add      bl, 0xf0
000000014068a118  c7c719b00079         mov      edi, 0x7900b019
000000014068a11e  0f8072240100         jo       0x14069c596
000000014068a124  81ed72f8c15a         sub      ebp, 0x5ac1f872
000000014068a12a  c7c5bfe39adb         mov      ebp, 0xdb9ae3bf
000000014068a130  c6c165               mov      cl, 0x65
000000014068a133  0f8911380100         jns      0x14069d94a
000000014068a139  f6df                 neg      bh
000000014068a13b  c7c7fe2c72e5         mov      edi, 0xe5722cfe
000000014068a141  c0a775558f488b       shl      byte ptr [rdi + 0x488f5575], 0x8b
000000014068a148  054bf44e03           add      eax, 0x34ef44b
000000014068a14d  483398ac000000       xor      rbx, qword ptr [rax + 0xac]
000000014068a154  4885db               test     rbx, rbx
000000014068a157  0f8408030000         je       0x14068a465
000000014068a15d  4889742450           mov      qword ptr [rsp + 0x50], rsi
000000014068a162  4c896c2448           mov      qword ptr [rsp + 0x48], r13
000000014068a167  4c8d6ff0             lea      r13, [rdi - 0x10]
000000014068a16b  0f1f440000           nop      dword ptr [rax + rax]
000000014068a170  0f108350130000       movups   xmm0, xmmword ptr [rbx + 0x1350]
000000014068a177  488bcb               mov      rcx, rbx
000000014068a17a  0f118370130000       movups   xmmword ptr [rbx + 0x1370], xmm0
000000014068a181  c683e10d000000       mov      byte ptr [rbx + 0xde1], 0
000000014068a188  e8d3c10f00           call     0x140786360
000000014068a18d  488bf0               mov      rsi, rax
000000014068a190  4885c0               test     rax, rax
000000014068a193  0f847e010000         je       0x14068a317
000000014068a199  4c8d8c2490000000     lea      r9, [rsp + 0x90]
000000014068a1a1  4c8d842498000000     lea      r8, [rsp + 0x98]
000000014068a1a9  488d542420           lea      rdx, [rsp + 0x20]
000000014068a1ae  488d8c24a8000000     lea      rcx, [rsp + 0xa8]
000000014068a1b6  e865f06100           call     0x140ca9220
000000014068a1bb  448b842490000000     mov      r8d, dword ptr [rsp + 0x90]
000000014068a1c3  8b8c2498000000       mov      ecx, dword ptr [rsp + 0x98]
000000014068a1ca  4a8b94c610010000     mov      rdx, qword ptr [rsi + r8*8 + 0x110]
000000014068a1d2  488bfa               mov      rdi, rdx
000000014068a1d5  4823542420           and      rdx, qword ptr [rsp + 0x20]
000000014068a1da  4823bc24a8000000     and      rdi, qword ptr [rsp + 0xa8]
000000014068a1e2  488bc2               mov      rax, rdx
000000014068a1e5  48d1e8               shr      rax, 1
000000014068a1e8  48d3ef               shr      rdi, cl
000000014068a1eb  48b95555555555555555 movabs   rcx, 0x5555555555555555
000000014068a1f5  4823c1               and      rax, rcx
000000014068a1f8  48b93333333333333333 movabs   rcx, 0x3333333333333333
000000014068a202  482bd0               sub      rdx, rax
000000014068a205  488bc2               mov      rax, rdx
000000014068a208  4823d1               and      rdx, rcx
000000014068a20b  48c1e802             shr      rax, 2
000000014068a20f  4823c1               and      rax, rcx
000000014068a212  4803c2               add      rax, rdx
000000014068a215  488bc8               mov      rcx, rax
000000014068a218  48c1e904             shr      rcx, 4
000000014068a21c  4803c8               add      rcx, rax
000000014068a21f  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
000000014068a229  4823c8               and      rcx, rax
000000014068a22c  48b80101010101010101 movabs   rax, 0x101010101010101
000000014068a236  480fafc8             imul     rcx, rax
000000014068a23a  410fb6843030010000   movzx    eax, byte ptr [r8 + rsi + 0x130]
000000014068a243  48c1e938             shr      rcx, 0x38
000000014068a247  4803c8               add      rcx, rax
000000014068a24a  488b8680000000       mov      rax, qword ptr [rsi + 0x80]
000000014068a251  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
000000014068a255  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
000000014068a25f  48c1ca38             ror      rdx, 0x38
000000014068a263  488d8c24a0000000     lea      rcx, [rsp + 0xa0]
000000014068a26b  4803d0               add      rdx, rax
000000014068a26e  488b0523f34e03       mov      rax, qword ptr [rip + 0x34ef323]
000000014068a275  48339098010000       xor      rdx, qword ptr [rax + 0x198]
000000014068a27c  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
000000014068a286  4833d0               xor      rdx, rax
000000014068a289  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
000000014068a293  482bd0               sub      rdx, rax
000000014068a296  0fb60556de1b03       movzx    eax, byte ptr [rip + 0x31bde56]
000000014068a29d  4833d0               xor      rdx, rax
000000014068a2a0  48899424a0000000     mov      qword ptr [rsp + 0xa0], rdx
000000014068a2a8  e89391ebff           call     0x140543440
000000014068a2ad  0f1f00               nop      dword ptr [rax]
000000014068a2b0  7835                 js       0x14068a2e7
000000014068a2b2  8ac0                 mov      al, al
000000014068a2b4  790b                 jns      0x14068a2c1
000000014068a2b6  6690                 nop      
000000014068a2b8  6690                 nop      
000000014068a2ba  53                   push     rbx
000000014068a2bb  83c22a               add      edx, 0x2a
000000014068a2be  81c352907927         add      ebx, 0x27799052
000000014068a2c4  81ee172c4299         sub      esi, 0x99422c17
000000014068a2ca  f6df                 neg      bh
000000014068a2cc  c7c790f0e3dd         mov      edi, 0xdde3f090
000000014068a2d2  c6c5f8               mov      ch, 0xf8
000000014068a2d5  83c74f               add      edi, 0x4f
000000014068a2d8  f6d9                 neg      cl
000000014068a2da  f6db                 neg      bl
000000014068a2dc  80eee0               sub      dh, 0xe0
000000014068a2df  0f8178080000         jno      0x14068ab5d
000000014068a2e5  69b978f84d27488b8424 imul     edi, dword ptr [rcx + 0x274df878], 0x24848b48
000000014068a2ef  a0000000f7df488bc8   movabs   al, byte ptr [0xc88b48dff7000000]
000000014068a2f8  48c1e815             shr      rax, 0x15
000000014068a2fc  48c1e12b             shl      rcx, 0x2b
000000014068a300  480bc8               or       rcx, rax
000000014068a303  4863c7               movsxd   rax, edi
000000014068a306  4823c8               and      rcx, rax
000000014068a309  740c                 je       0x14068a317
000000014068a30b  488d9140150000       lea      rdx, [rcx + 0x1540]
000000014068a312  e8a9096300           call     0x140cbacc0
000000014068a317  488bd3               mov      rdx, rbx
000000014068a31a  498bcd               mov      rcx, r13
000000014068a31d  e8ee1f0000           call     0x14068c310
000000014068a322  413b6c2408           cmp      ebp, dword ptr [r12 + 8]
000000014068a327  751d                 jne      0x14068a346
000000014068a329  453b7708             cmp      r14d, dword ptr [r15 + 8]
000000014068a32d  0f8428010000         je       0x14068a45b
000000014068a333  498b1f               mov      rbx, qword ptr [r15]
000000014068a336  4963c6               movsxd   rax, r14d
000000014068a339  488b1cc3             mov      rbx, qword ptr [rbx + rax*8]
000000014068a33d  448d7001             lea      r14d, [rax + 1]
000000014068a341  e90c010000           jmp      0x14068a452
000000014068a346  4863c5               movsxd   rax, ebp
000000014068a349  488bc8               mov      rcx, rax
000000014068a34c  8d6801               lea      ebp, [rax + 1]
000000014068a34f  498b0424             mov      rax, qword ptr [r12]
000000014068a353  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
000000014068a357  48b8a9ff70a0157139ba movabs   rax, 0xba397115a070ffa9
000000014068a361  4833d0               xor      rdx, rax
000000014068a364  48b8891a91c7a9aa9440 movabs   rax, 0x4094aaa9c7911a89
000000014068a36e  4803d0               add      rdx, rax
000000014068a371  f9                   stc      
000000014068a372  7612                 jbe      0x14068a386
000000014068a374  e884fc0000           call     0x140699ffd
000000014068a379  83c04d               add      eax, 0x4d
000000014068a37c  80e9c2               sub      cl, 0xc2
000000014068a37f  83c20f               add      edx, 0xf
000000014068a382  81eb00d47625         sub      ebx, 0x2576d400
000000014068a388  81c2e79d223b         add      edx, 0x3b229de7
000000014068a38e  83c78f               add      edi, -0x71
000000014068a391  e8a6f30000           call     0x14069973c
000000014068a396  83c567               add      ebp, 0x67
000000014068a399  55                   push     rbp
000000014068a39a  5f                   pop      rdi
000000014068a39b  81c29b14bb26         add      edx, 0x26bb149b
000000014068a3a1  81c744e6be57         add      edi, 0x57bee644
000000014068a3a7  83915650597c48       adc      dword ptr [rcx + 0x7c595056], 0x48
000000014068a3ae  8bca                 mov      ecx, edx
000000014068a3b0  48b838dd47fa90a91911 movabs   rax, 0x1119a990fa47dd38
000000014068a3ba  48c1e138             shl      rcx, 0x38
000000014068a3be  48c1ea08             shr      rdx, 8
000000014068a3c2  480bca               or       rcx, rdx
000000014068a3c5  4803c8               add      rcx, rax
000000014068a3c8  0fb605fce21b03       movzx    eax, byte ptr [rip + 0x31be2fc]
000000014068a3cf  4833c8               xor      rcx, rax
000000014068a3d2  48898c24a0000000     mov      qword ptr [rsp + 0xa0], rcx
000000014068a3da  488d8c24a0000000     lea      rcx, [rsp + 0xa0]
000000014068a3e2  e8c990ebff           call     0x1405434b0
000000014068a3e7  488b8424a0000000     mov      rax, qword ptr [rsp + 0xa0]
000000014068a3ef  488bd8               mov      rbx, rax
000000014068a3f2  48c1e021             shl      rax, 0x21
000000014068a3f6  48c1eb1f             shr      rbx, 0x1f
000000014068a3fa  480bd8               or       rbx, rax
000000014068a3fd  0f1f00               nop      dword ptr [rax]
000000014068a400  7232                 jb       0x14068a434
000000014068a402  c0e000               shl      al, 0
000000014068a405  7323                 jae      0x14068a42a
000000014068a407  81c6ea553e40         add      esi, 0x403e55ea
000000014068a40d  50                   push     rax
000000014068a40e  81c12b1abd48         add      ecx, 0x48bd1a2b
000000014068a414  0f8ec0950000         jle      0x1406939da
000000014068a41a  f6db                 neg      bl
000000014068a41c  6add                 push     -0x23
000000014068a41e  e824350000           call     0x14068d947
000000014068a423  f6df                 neg      bh
000000014068a425  f6d9                 neg      cl
000000014068a427  5d                   pop      rbp
000000014068a428  0f83730d0000         jae      0x14068b1a1
000000014068a42e  7ca5                 jl       0x14068a3d5
000000014068a430  83c367               add      ebx, 0x67
000000014068a433  e8720e0000           call     0x14068b2aa
000000014068a438  e873090100           call     0x14069adb0
000000014068a43d  83c69e               add      esi, -0x62
000000014068a440  4f0b8948488b05       or       r9, qword ptr [r9 + 0x58b4848]
000000014068a447  4df1                 int1     
000000014068a449  4e034833             add      r9, qword ptr [rax + 0x33]
000000014068a44d  98                   cwde     
000000014068a44e  ac                   lodsb    al, byte ptr [rsi]
000000014068a44f  0000                 add      byte ptr [rax], al
000000014068a451  004885               add      byte ptr [rax - 0x7b], cl
000000014068a454  db0f                 fisttp   dword ptr [rdi]
000000014068a456  8515fdffff48         test     dword ptr [rip + 0x48fffffd], edx
000000014068a45c  8b742450             mov      esi, dword ptr [rsp + 0x50]
000000014068a460  4c8b6c2448           mov      r13, qword ptr [rsp + 0x48]
000000014068a465  4883c458             add      rsp, 0x58
000000014068a469  415f                 pop      r15
000000014068a46b  415e                 pop      r14
000000014068a46d  415c                 pop      r12
000000014068a46f  5f                   pop      rdi
000000014068a470  5d                   pop      rbp
000000014068a471  5b                   pop      rbx
000000014068a472  c3                   ret      
