; 0x14204bff0..0x14204c952 linear .pdata disassembly
000000014204bff0  488bc4               mov      rax, rsp
000000014204bff3  48895818             mov      qword ptr [rax + 0x18], rbx
000000014204bff7  55                   push     rbp
000000014204bff8  56                   push     rsi
000000014204bff9  57                   push     rdi
000000014204bffa  488d6c2480           lea      rbp, [rsp - 0x80]
000000014204bfff  4881ec80010000       sub      rsp, 0x180
000000014204c006  836170fb             and      dword ptr [rcx + 0x70], 0xfffffffb
000000014204c00a  488bda               mov      rbx, rdx
000000014204c00d  833d4824100202       cmp      dword ptr [rip + 0x2102448], 2
000000014204c014  488bf1               mov      rsi, rcx
000000014204c017  0f848e080000         je       0x14204c8ab
000000014204c01d  4883793000           cmp      qword ptr [rcx + 0x30], 0
000000014204c022  0f8483080000         je       0x14204c8ab
000000014204c028  4883ba9802000000     cmp      qword ptr [rdx + 0x298], 0
000000014204c030  4c897810             mov      qword ptr [rax + 0x10], r15
000000014204c034  49bf0000008001000000 movabs   r15, 0x180000000
000000014204c03e  440f29a078ffffff     movaps   xmmword ptr [rax - 0x88], xmm12
000000014204c046  440f10a2d0000000     movups   xmm12, xmmword ptr [rdx + 0xd0]
000000014204c04e  440f29a868ffffff     movaps   xmmword ptr [rax - 0x98], xmm13
000000014204c056  440f10aae0000000     movups   xmm13, xmmword ptr [rdx + 0xe0]
000000014204c05e  440f29b848ffffff     movaps   xmmword ptr [rax - 0xb8], xmm15
000000014204c066  440f10baf0000000     movups   xmm15, xmmword ptr [rdx + 0xf0]
000000014204c06e  0f2970d8             movaps   xmmword ptr [rax - 0x28], xmm6
000000014204c072  0f2978c8             movaps   xmmword ptr [rax - 0x38], xmm7
000000014204c076  440f2940b8           movaps   xmmword ptr [rax - 0x48], xmm8
000000014204c07b  440f2948a8           movaps   xmmword ptr [rax - 0x58], xmm9
000000014204c080  440f295098           movaps   xmmword ptr [rax - 0x68], xmm10
000000014204c085  440f295888           movaps   xmmword ptr [rax - 0x78], xmm11
000000014204c08a  440f29b058ffffff     movaps   xmmword ptr [rax - 0xa8], xmm14
000000014204c092  0f847f020000         je       0x14204c317
000000014204c098  488d542450           lea      rdx, [rsp + 0x50]
000000014204c09d  488bcb               mov      rcx, rbx
000000014204c0a0  e8ebeafaff           call     0x141ffab90
000000014204c0a5  f3440f1054245c       movss    xmm10, dword ptr [rsp + 0x5c]
000000014204c0ac  410f28c4             movaps   xmm0, xmm12
000000014204c0b0  f3440f105c2450       movss    xmm11, dword ptr [rsp + 0x50]
000000014204c0b7  410f28fc             movaps   xmm7, xmm12
000000014204c0bb  f3440f10442454       movss    xmm8, dword ptr [rsp + 0x54]
000000014204c0c2  410f28db             movaps   xmm3, xmm11
000000014204c0c6  f3440f104c2458       movss    xmm9, dword ptr [rsp + 0x58]
000000014204c0cd  410f28f3             movaps   xmm6, xmm11
000000014204c0d1  440f283517e99c01     movaps   xmm14, xmmword ptr [rip + 0x19ce917]
000000014204c0d9  410fc6c4d2           shufps   xmm0, xmm12, 0xd2
000000014204c0de  0fc6f6e1             shufps   xmm6, xmm6, 0xe1
000000014204c0e2  0fc6dbe1             shufps   xmm3, xmm3, 0xe1
000000014204c0e6  f3410f10f0           movss    xmm6, xmm8
000000014204c0eb  450fc6dbe1           shufps   xmm11, xmm11, 0xe1
000000014204c0f0  f3410f10d8           movss    xmm3, xmm8
000000014204c0f5  f3450f10d8           movss    xmm11, xmm8
000000014204c0fa  0fc6f6c6             shufps   xmm6, xmm6, 0xc6
000000014204c0fe  410fc6fcff           shufps   xmm7, xmm12, 0xff
000000014204c103  f3410f10f1           movss    xmm6, xmm9
000000014204c108  0fc6dbc6             shufps   xmm3, xmm3, 0xc6
000000014204c10c  450fc6dbc6           shufps   xmm11, xmm11, 0xc6
000000014204c111  f3410f10d9           movss    xmm3, xmm9
000000014204c116  f3450f10d9           movss    xmm11, xmm9
000000014204c11b  0fc6f627             shufps   xmm6, xmm6, 0x27
000000014204c11f  0fc6db27             shufps   xmm3, xmm3, 0x27
000000014204c123  f3410f10f2           movss    xmm6, xmm10
000000014204c128  450fc6db27           shufps   xmm11, xmm11, 0x27
000000014204c12d  f3410f10da           movss    xmm3, xmm10
000000014204c132  0fc6db39             shufps   xmm3, xmm3, 0x39
000000014204c136  f3450f10da           movss    xmm11, xmm10
000000014204c13b  450fc6db39           shufps   xmm11, xmm11, 0x39
000000014204c140  0f28d3               movaps   xmm2, xmm3
000000014204c143  0fc6d3c9             shufps   xmm2, xmm3, 0xc9
000000014204c147  0f28cb               movaps   xmm1, xmm3
000000014204c14a  0f59d0               mulps    xmm2, xmm0
000000014204c14d  0f28e3               movaps   xmm4, xmm3
000000014204c150  0fc6cbd2             shufps   xmm1, xmm3, 0xd2
000000014204c154  410f28c4             movaps   xmm0, xmm12
000000014204c158  410fc6c4c9           shufps   xmm0, xmm12, 0xc9
000000014204c15d  0f59c8               mulps    xmm1, xmm0
000000014204c160  0f28c7               movaps   xmm0, xmm7
000000014204c163  410f59e4             mulps    xmm4, xmm12
000000014204c167  0f59c3               mulps    xmm0, xmm3
000000014204c16a  0f5cd1               subps    xmm2, xmm1
000000014204c16d  0fc6f639             shufps   xmm6, xmm6, 0x39
000000014204c171  0f28cc               movaps   xmm1, xmm4
000000014204c174  0f29742420           movaps   xmmword ptr [rsp + 0x20], xmm6
000000014204c179  0fc6cc00             shufps   xmm1, xmm4, 0
000000014204c17d  0fc6f6ff             shufps   xmm6, xmm6, 0xff
000000014204c181  0f59fe               mulps    xmm7, xmm6
000000014204c184  440f59e6             mulps    xmm12, xmm6
000000014204c188  0f295c2420           movaps   xmmword ptr [rsp + 0x20], xmm3
000000014204c18d  440f295c2420         movaps   xmmword ptr [rsp + 0x20], xmm11
000000014204c193  410f58c4             addps    xmm0, xmm12
000000014204c197  0f58d0               addps    xmm2, xmm0
000000014204c19a  0f28c4               movaps   xmm0, xmm4
000000014204c19d  0fc6c455             shufps   xmm0, xmm4, 0x55
000000014204c1a1  0f58c8               addps    xmm1, xmm0
000000014204c1a4  0fc6e4aa             shufps   xmm4, xmm4, 0xaa
000000014204c1a8  410f28c7             movaps   xmm0, xmm15
000000014204c1ac  410fc6c7c9           shufps   xmm0, xmm15, 0xc9
000000014204c1b1  440f55f2             andnps   xmm14, xmm2
000000014204c1b5  410f28d3             movaps   xmm2, xmm11
000000014204c1b9  410fc6d3d2           shufps   xmm2, xmm11, 0xd2
000000014204c1be  0f58cc               addps    xmm1, xmm4
000000014204c1c1  0f59c2               mulps    xmm0, xmm2
000000014204c1c4  0f28642460           movaps   xmm4, xmmword ptr [rsp + 0x60]
000000014204c1c9  450fc6dbc9           shufps   xmm11, xmm11, 0xc9
000000014204c1ce  410f59e5             mulps    xmm4, xmm13
000000014204c1d2  0f5cf9               subps    xmm7, xmm1
000000014204c1d5  410f28cf             movaps   xmm1, xmm15
000000014204c1d9  410fc6cfd2           shufps   xmm1, xmm15, 0xd2
000000014204c1de  410f59cb             mulps    xmm1, xmm11
000000014204c1e2  0f543d07e89c01       andps    xmm7, xmmword ptr [rip + 0x19ce807]
000000014204c1e9  440f56f7             orps     xmm14, xmm7
000000014204c1ed  0f5cc8               subps    xmm1, xmm0
000000014204c1f0  440f297580           movaps   xmmword ptr [rbp - 0x80], xmm14
000000014204c1f5  410f28c2             movaps   xmm0, xmm10
000000014204c1f9  440f28057f0b2401     movaps   xmm8, xmmword ptr [rip + 0x1240b7f]
000000014204c201  0fc6c000             shufps   xmm0, xmm0, 0
000000014204c205  410f59c7             mulps    xmm0, xmm15
000000014204c209  0f58c8               addps    xmm1, xmm0
000000014204c20c  410f28c6             movaps   xmm0, xmm14
000000014204c210  410fc6c6aa           shufps   xmm0, xmm14, 0xaa
000000014204c215  f30f59c0             mulss    xmm0, xmm0
000000014204c219  0f28e9               movaps   xmm5, xmm1
000000014204c21c  0fc6e9d2             shufps   xmm5, xmm1, 0xd2
000000014204c220  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
000000014204c224  0f59ca               mulps    xmm1, xmm2
000000014204c227  410f28d6             movaps   xmm2, xmm14
000000014204c22b  410f59eb             mulps    xmm5, xmm11
000000014204c22f  410fc6d6ff           shufps   xmm2, xmm14, 0xff
000000014204c234  f30f59d2             mulss    xmm2, xmm2
000000014204c238  0f5ce9               subps    xmm5, xmm1
000000014204c23b  410f28ce             movaps   xmm1, xmm14
000000014204c23f  410fc6ce55           shufps   xmm1, xmm14, 0x55
000000014204c244  f30f58d0             addss    xmm2, xmm0
000000014204c248  f30f59c9             mulss    xmm1, xmm1
000000014204c24c  410f28c6             movaps   xmm0, xmm14
000000014204c250  410f59e8             mulps    xmm5, xmm8
000000014204c254  f3410f59c6           mulss    xmm0, xmm14
000000014204c259  410f58ef             addps    xmm5, xmm15
000000014204c25d  f3440f103d6ae8f200   movss    xmm15, dword ptr [rip + 0xf2e86a]
000000014204c266  f30f58c8             addss    xmm1, xmm0
000000014204c26a  0f596c2460           mulps    xmm5, xmmword ptr [rsp + 0x60]
000000014204c26f  f30f58d1             addss    xmm2, xmm1
000000014204c273  0f586c2470           addps    xmm5, xmmword ptr [rsp + 0x70]
000000014204c278  410f2fd7             comiss   xmm2, xmm15
000000014204c27c  7239                 jb       0x14204c2b7
000000014204c27e  440f28254af53101     movaps   xmm12, xmmword ptr [rip + 0x131f54a]
000000014204c286  410f28d6             movaps   xmm2, xmm14
000000014204c28a  410f59d6             mulps    xmm2, xmm14
000000014204c28e  f20f7cd2             haddps   xmm2, xmm2
000000014204c292  f20f7cd2             haddps   xmm2, xmm2
000000014204c296  0f52ca               rsqrtps  xmm1, xmm2
000000014204c299  0f28c1               movaps   xmm0, xmm1
000000014204c29c  0f59c1               mulps    xmm0, xmm1
000000014204c29f  0f590d4af53101       mulps    xmm1, xmmword ptr [rip + 0x131f54a]
000000014204c2a6  0f59c2               mulps    xmm0, xmm2
000000014204c2a9  440f5ce0             subps    xmm12, xmm0
000000014204c2ad  440f59e1             mulps    xmm12, xmm1
000000014204c2b1  450f59e6             mulps    xmm12, xmm14
000000014204c2b5  eb49                 jmp      0x14204c300
000000014204c2b7  f3440f1025a00a2401   movss    xmm12, dword ptr [rip + 0x1240aa0]
000000014204c2c0  f30f10059c0a2401     movss    xmm0, dword ptr [rip + 0x1240a9c]
000000014204c2c8  f30f100d980a2401     movss    xmm1, dword ptr [rip + 0x1240a98]
000000014204c2d0  f30f1015940a2401     movss    xmm2, dword ptr [rip + 0x1240a94]
000000014204c2d8  450fc6e4e1           shufps   xmm12, xmm12, 0xe1
000000014204c2dd  f3440f10e0           movss    xmm12, xmm0
000000014204c2e2  450fc6e4c6           shufps   xmm12, xmm12, 0xc6
000000014204c2e7  f3440f10e1           movss    xmm12, xmm1
000000014204c2ec  450fc6e427           shufps   xmm12, xmm12, 0x27
000000014204c2f1  f3440f10e2           movss    xmm12, xmm2
000000014204c2f6  450fc6e439           shufps   xmm12, xmm12, 0x39
000000014204c2fb  440f296580           movaps   xmmword ptr [rbp - 0x80], xmm12
000000014204c300  4c85bb30020000       test     qword ptr [rbx + 0x230], r15
000000014204c307  7404                 je       0x14204c30d
000000014204c309  410f28e5             movaps   xmm4, xmm13
000000014204c30d  0f2965c0             movaps   xmmword ptr [rbp - 0x40], xmm4
000000014204c311  0f296dd0             movaps   xmmword ptr [rbp - 0x30], xmm5
000000014204c315  eb1b                 jmp      0x14204c332
000000014204c317  440f2805610a2401     movaps   xmm8, xmmword ptr [rip + 0x1240a61]
000000014204c31f  440f297dd0           movaps   xmmword ptr [rbp - 0x30], xmm15
000000014204c324  f3440f103da3e7f200   movss    xmm15, dword ptr [rip + 0xf2e7a3]
000000014204c32d  440f296dc0           movaps   xmmword ptr [rbp - 0x40], xmm13
000000014204c332  8b8eb4000000         mov      ecx, dword ptr [rsi + 0xb4]
000000014204c338  440f2965b0           movaps   xmmword ptr [rbp - 0x50], xmm12
000000014204c33d  85c9                 test     ecx, ecx
000000014204c33f  0f8eb5010000         jle      0x14204c4fa
000000014204c345  488b96a8000000       mov      rdx, qword ptr [rsi + 0xa8]
000000014204c34c  0f57ed               xorps    xmm5, xmm5
000000014204c34f  0f57f6               xorps    xmm6, xmm6
000000014204c352  f30f116c2430         movss    dword ptr [rsp + 0x30], xmm5
000000014204c358  0f57ff               xorps    xmm7, xmm7
000000014204c35b  0f29742420           movaps   xmmword ptr [rsp + 0x20], xmm6
000000014204c360  33ff                 xor      edi, edi
000000014204c362  488d4210             lea      rax, [rdx + 0x10]
000000014204c366  0f2f38               comiss   xmm7, dword ptr [rax]
000000014204c369  720c                 jb       0x14204c377
000000014204c36b  ffc7                 inc      edi
000000014204c36d  4883c020             add      rax, 0x20
000000014204c371  3bf9                 cmp      edi, ecx
000000014204c373  7cf1                 jl       0x14204c366
000000014204c375  eb75                 jmp      0x14204c3ec
000000014204c377  4c89b424a0010000     mov      qword ptr [rsp + 0x1a0], r14
000000014204c37f  448bf7               mov      r14d, edi
000000014204c382  49c1e605             shl      r14, 5
000000014204c386  410f100416           movups   xmm0, xmmword ptr [r14 + rdx]
000000014204c38b  0f29442420           movaps   xmmword ptr [rsp + 0x20], xmm0
000000014204c390  f3410f104c1610       movss    xmm1, dword ptr [r14 + rdx + 0x10]
000000014204c397  f30f114c2430         movss    dword ptr [rsp + 0x30], xmm1
000000014204c39d  0f1f00               nop      dword ptr [rax]
000000014204c3a0  488b86a8000000       mov      rax, qword ptr [rsi + 0xa8]
000000014204c3a7  410f2f7c0610         comiss   xmm7, dword ptr [r14 + rax + 0x10]
000000014204c3ad  7314                 jae      0x14204c3c3
000000014204c3af  4863d7               movsxd   rdx, edi
000000014204c3b2  488d4c2420           lea      rcx, [rsp + 0x20]
000000014204c3b7  48c1e205             shl      rdx, 5
000000014204c3bb  4803d0               add      rdx, rax
000000014204c3be  e8ddb7c1ff           call     0x141c67ba0
000000014204c3c3  ffc7                 inc      edi
000000014204c3c5  4983c620             add      r14, 0x20
000000014204c3c9  3bbeb4000000         cmp      edi, dword ptr [rsi + 0xb4]
000000014204c3cf  7ccf                 jl       0x14204c3a0
000000014204c3d1  4c8bb424a0010000     mov      r14, qword ptr [rsp + 0x1a0]
000000014204c3d9  440f2865b0           movaps   xmm12, xmmword ptr [rbp - 0x50]
000000014204c3de  f30f106c2430         movss    xmm5, dword ptr [rsp + 0x30]
000000014204c3e4  440f280594092401     movaps   xmm8, xmmword ptr [rip + 0x1240994]
000000014204c3ec  0f2fef               comiss   xmm5, xmm7
000000014204c3ef  0f86ad000000         jbe      0x14204c4a2
000000014204c3f5  4883bb9802000000     cmp      qword ptr [rbx + 0x298], 0
000000014204c3fd  0f10b3e0000000       movups   xmm6, xmmword ptr [rbx + 0xe0]
000000014204c404  7434                 je       0x14204c43a
000000014204c406  488d5580             lea      rdx, [rbp - 0x80]
000000014204c40a  488bcb               mov      rcx, rbx
000000014204c40d  e87ee7faff           call     0x141ffab90
000000014204c412  0f286590             movaps   xmm4, xmmword ptr [rbp - 0x70]
000000014204c416  0f59e6               mulps    xmm4, xmm6
000000014204c419  4c85bb30020000       test     qword ptr [rbx + 0x230], r15
000000014204c420  7403                 je       0x14204c425
000000014204c422  0f28e6               movaps   xmm4, xmm6
000000014204c425  440f2865b0           movaps   xmm12, xmmword ptr [rbp - 0x50]
000000014204c42a  f30f106c2430         movss    xmm5, dword ptr [rsp + 0x30]
000000014204c430  440f280548092401     movaps   xmm8, xmmword ptr [rip + 0x1240948]
000000014204c438  eb03                 jmp      0x14204c43d
000000014204c43a  0f28e6               movaps   xmm4, xmm6
000000014204c43d  0f285c2420           movaps   xmm3, xmmword ptr [rsp + 0x20]
000000014204c442  410f28d4             movaps   xmm2, xmm12
000000014204c446  0f5c5dd0             subps    xmm3, xmmword ptr [rbp - 0x30]
000000014204c44a  410fc6d4c9           shufps   xmm2, xmm12, 0xc9
000000014204c44f  0f28fd               movaps   xmm7, xmm5
000000014204c452  450fc6e4d2           shufps   xmm12, xmm12, 0xd2
000000014204c457  f30f5efc             divss    xmm7, xmm4
000000014204c45b  0f28cb               movaps   xmm1, xmm3
000000014204c45e  0f28c3               movaps   xmm0, xmm3
000000014204c461  0fc6cbc9             shufps   xmm1, xmm3, 0xc9
000000014204c465  0fc6c3d2             shufps   xmm0, xmm3, 0xd2
000000014204c469  410f59cc             mulps    xmm1, xmm12
000000014204c46d  0f59c2               mulps    xmm0, xmm2
000000014204c470  0f5cc8               subps    xmm1, xmm0
000000014204c473  f30f1045bc           movss    xmm0, dword ptr [rbp - 0x44]
000000014204c478  0fc6c000             shufps   xmm0, xmm0, 0
000000014204c47c  0f59c3               mulps    xmm0, xmm3
000000014204c47f  0f58c8               addps    xmm1, xmm0
000000014204c482  0f28f1               movaps   xmm6, xmm1
000000014204c485  0fc6f1c9             shufps   xmm6, xmm1, 0xc9
000000014204c489  410f59f4             mulps    xmm6, xmm12
000000014204c48d  0fc6c9d2             shufps   xmm1, xmm1, 0xd2
000000014204c491  0f59ca               mulps    xmm1, xmm2
000000014204c494  0f5cf1               subps    xmm6, xmm1
000000014204c497  410f59f0             mulps    xmm6, xmm8
000000014204c49b  0f58f3               addps    xmm6, xmm3
000000014204c49e  0f5e75c0             divps    xmm6, xmmword ptr [rbp - 0x40]
000000014204c4a2  0f28d6               movaps   xmm2, xmm6
000000014204c4a5  0f28c6               movaps   xmm0, xmm6
000000014204c4a8  0fc6d655             shufps   xmm2, xmm6, 0x55
000000014204c4ac  0f28de               movaps   xmm3, xmm6
000000014204c4af  f30f5c5344           subss    xmm2, dword ptr [rbx + 0x44]
000000014204c4b4  f30f5c5b40           subss    xmm3, dword ptr [rbx + 0x40]
000000014204c4b9  0fc6c6aa             shufps   xmm0, xmm6, 0xaa
000000014204c4bd  0f28cf               movaps   xmm1, xmm7
000000014204c4c0  f30f5c4b50           subss    xmm1, dword ptr [rbx + 0x50]
000000014204c4c5  f30f5c4348           subss    xmm0, dword ptr [rbx + 0x48]
000000014204c4ca  f30f59d2             mulss    xmm2, xmm2
000000014204c4ce  f30f59db             mulss    xmm3, xmm3
000000014204c4d2  f30f59c9             mulss    xmm1, xmm1
000000014204c4d6  f30f59c0             mulss    xmm0, xmm0
000000014204c4da  f30f58d3             addss    xmm2, xmm3
000000014204c4de  f30f58c8             addss    xmm1, xmm0
000000014204c4e2  f30f58ca             addss    xmm1, xmm2
000000014204c4e6  0f2f0de7e5f200       comiss   xmm1, dword ptr [rip + 0xf2e5e7]
000000014204c4ed  765d                 jbe      0x14204c54c
000000014204c4ef  f30f117b50           movss    dword ptr [rbx + 0x50], xmm7
000000014204c4f4  0f117340             movups   xmmword ptr [rbx + 0x40], xmm6
000000014204c4f8  eb45                 jmp      0x14204c53f
000000014204c4fa  f30f104b40           movss    xmm1, dword ptr [rbx + 0x40]
000000014204c4ff  0f57e4               xorps    xmm4, xmm4
000000014204c502  f30f105344           movss    xmm2, dword ptr [rbx + 0x44]
000000014204c507  f30f104348           movss    xmm0, dword ptr [rbx + 0x48]
000000014204c50c  f30f105b50           movss    xmm3, dword ptr [rbx + 0x50]
000000014204c511  f30f59db             mulss    xmm3, xmm3
000000014204c515  f30f59c0             mulss    xmm0, xmm0
000000014204c519  f30f59d2             mulss    xmm2, xmm2
000000014204c51d  f30f59c9             mulss    xmm1, xmm1
000000014204c521  f30f58d8             addss    xmm3, xmm0
000000014204c525  f30f58d1             addss    xmm2, xmm1
000000014204c529  f30f58da             addss    xmm3, xmm2
000000014204c52d  0f2f1da0e5f200       comiss   xmm3, dword ptr [rip + 0xf2e5a0]
000000014204c534  7616                 jbe      0x14204c54c
000000014204c536  33ff                 xor      edi, edi
000000014204c538  0f116340             movups   xmmword ptr [rbx + 0x40], xmm4
000000014204c53c  897b50               mov      dword ptr [rbx + 0x50], edi
000000014204c53f  ba10000000           mov      edx, 0x10
000000014204c544  488bcb               mov      rcx, rbx
000000014204c547  e884a3fbff           call     0x1420068d0
000000014204c54c  488b5630             mov      rdx, qword ptr [rsi + 0x30]
000000014204c550  4c8d45b0             lea      r8, [rbp - 0x50]
000000014204c554  488d4c2420           lea      rcx, [rsp + 0x20]
000000014204c559  e8424a0800           call     0x1420d0fa0
000000014204c55e  f7467000010000       test     dword ptr [rsi + 0x70], 0x100
000000014204c565  0f1000               movups   xmm0, xmmword ptr [rax]
000000014204c568  0f114650             movups   xmmword ptr [rsi + 0x50], xmm0
000000014204c56c  0f104810             movups   xmm1, xmmword ptr [rax + 0x10]
000000014204c570  0f114e60             movups   xmmword ptr [rsi + 0x60], xmm1
000000014204c574  0f84be020000         je       0x14204c838
000000014204c57a  4883bb9802000000     cmp      qword ptr [rbx + 0x298], 0
000000014204c582  440f10a3d0000000     movups   xmm12, xmmword ptr [rbx + 0xd0]
000000014204c58a  440f10abe0000000     movups   xmm13, xmmword ptr [rbx + 0xe0]
000000014204c592  440f10b3f0000000     movups   xmm14, xmmword ptr [rbx + 0xf0]
000000014204c59a  0f844e020000         je       0x14204c7ee
000000014204c5a0  488d542450           lea      rdx, [rsp + 0x50]
000000014204c5a5  488bcb               mov      rcx, rbx
000000014204c5a8  e8e3e5faff           call     0x141ffab90
000000014204c5ad  f3440f1054245c       movss    xmm10, dword ptr [rsp + 0x5c]
000000014204c5b4  410f28cc             movaps   xmm1, xmm12
000000014204c5b8  f3440f105c2450       movss    xmm11, dword ptr [rsp + 0x50]
000000014204c5bf  410f28d4             movaps   xmm2, xmm12
000000014204c5c3  f3440f10442454       movss    xmm8, dword ptr [rsp + 0x54]
000000014204c5ca  410f28db             movaps   xmm3, xmm11
000000014204c5ce  f3440f104c2458       movss    xmm9, dword ptr [rsp + 0x58]
000000014204c5d5  410f28fb             movaps   xmm7, xmm11
000000014204c5d9  0f28642460           movaps   xmm4, xmmword ptr [rsp + 0x60]
000000014204c5de  410f28f4             movaps   xmm6, xmm12
000000014204c5e2  410fc6ccc9           shufps   xmm1, xmm12, 0xc9
000000014204c5e7  410f28ec             movaps   xmm5, xmm12
000000014204c5eb  0fc6ffe1             shufps   xmm7, xmm7, 0xe1
000000014204c5ef  f3410f10f8           movss    xmm7, xmm8
000000014204c5f4  410fc6d4d2           shufps   xmm2, xmm12, 0xd2
000000014204c5f9  0fc6ffc6             shufps   xmm7, xmm7, 0xc6
000000014204c5fd  0fc6dbe1             shufps   xmm3, xmm3, 0xe1
000000014204c601  f3410f10f9           movss    xmm7, xmm9
000000014204c606  450fc6dbe1           shufps   xmm11, xmm11, 0xe1
000000014204c60b  f3410f10d8           movss    xmm3, xmm8
000000014204c610  f3450f10d8           movss    xmm11, xmm8
000000014204c615  0fc6ff27             shufps   xmm7, xmm7, 0x27
000000014204c619  410fc6f4ff           shufps   xmm6, xmm12, 0xff
000000014204c61e  f3410f10fa           movss    xmm7, xmm10
000000014204c623  0fc6dbc6             shufps   xmm3, xmm3, 0xc6
000000014204c627  450fc6dbc6           shufps   xmm11, xmm11, 0xc6
000000014204c62c  f3410f10d9           movss    xmm3, xmm9
000000014204c631  0fc6ff00             shufps   xmm7, xmm7, 0
000000014204c635  f3450f10d9           movss    xmm11, xmm9
000000014204c63a  0fc6db27             shufps   xmm3, xmm3, 0x27
000000014204c63e  450fc6db27           shufps   xmm11, xmm11, 0x27
000000014204c643  f3410f10da           movss    xmm3, xmm10
000000014204c648  0fc6db39             shufps   xmm3, xmm3, 0x39
000000014204c64c  f3450f10da           movss    xmm11, xmm10
000000014204c651  0f59eb               mulps    xmm5, xmm3
000000014204c654  0f28c3               movaps   xmm0, xmm3
000000014204c657  0fc6c3d2             shufps   xmm0, xmm3, 0xd2
000000014204c65b  0f59c8               mulps    xmm1, xmm0
000000014204c65e  0f28c3               movaps   xmm0, xmm3
000000014204c661  0fc6c3c9             shufps   xmm0, xmm3, 0xc9
000000014204c665  0f59d0               mulps    xmm2, xmm0
000000014204c668  0f28c7               movaps   xmm0, xmm7
000000014204c66b  410f59c4             mulps    xmm0, xmm12
000000014204c66f  440f282579e39c01     movaps   xmm12, xmmword ptr [rip + 0x19ce379]
000000014204c677  0f5cd1               subps    xmm2, xmm1
000000014204c67a  450fc6db39           shufps   xmm11, xmm11, 0x39
000000014204c67f  0f59fe               mulps    xmm7, xmm6
000000014204c682  0f28ce               movaps   xmm1, xmm6
000000014204c685  0f59cb               mulps    xmm1, xmm3
000000014204c688  410f59e5             mulps    xmm4, xmm13
000000014204c68c  0f58c8               addps    xmm1, xmm0
000000014204c68f  0f28c5               movaps   xmm0, xmm5
000000014204c692  0fc6c500             shufps   xmm0, xmm5, 0
000000014204c696  0f58d1               addps    xmm2, xmm1
000000014204c699  0f28cd               movaps   xmm1, xmm5
000000014204c69c  0fc6cd55             shufps   xmm1, xmm5, 0x55
000000014204c6a0  0f58c8               addps    xmm1, xmm0
000000014204c6a3  0fc6edaa             shufps   xmm5, xmm5, 0xaa
000000014204c6a7  410f28c6             movaps   xmm0, xmm14
000000014204c6ab  410fc6c6c9           shufps   xmm0, xmm14, 0xc9
000000014204c6b0  440f55e2             andnps   xmm12, xmm2
000000014204c6b4  410f28d3             movaps   xmm2, xmm11
000000014204c6b8  410fc6d3d2           shufps   xmm2, xmm11, 0xd2
000000014204c6bd  0f58cd               addps    xmm1, xmm5
000000014204c6c0  0f59c2               mulps    xmm0, xmm2
000000014204c6c3  450fc6dbc9           shufps   xmm11, xmm11, 0xc9
000000014204c6c8  0f5cf9               subps    xmm7, xmm1
000000014204c6cb  410f28ce             movaps   xmm1, xmm14
000000014204c6cf  410fc6ced2           shufps   xmm1, xmm14, 0xd2
000000014204c6d4  410f59cb             mulps    xmm1, xmm11
000000014204c6d8  0f543d11e39c01       andps    xmm7, xmmword ptr [rip + 0x19ce311]
000000014204c6df  440f56e7             orps     xmm12, xmm7
000000014204c6e3  0f5cc8               subps    xmm1, xmm0
000000014204c6e6  410f28c2             movaps   xmm0, xmm10
000000014204c6ea  0fc6c000             shufps   xmm0, xmm0, 0
000000014204c6ee  410f59c6             mulps    xmm0, xmm14
000000014204c6f2  0f58c8               addps    xmm1, xmm0
000000014204c6f5  0f28e9               movaps   xmm5, xmm1
000000014204c6f8  0fc6e9d2             shufps   xmm5, xmm1, 0xd2
000000014204c6fc  410f28c4             movaps   xmm0, xmm12
000000014204c700  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
000000014204c704  0f59ca               mulps    xmm1, xmm2
000000014204c707  410f28d4             movaps   xmm2, xmm12
000000014204c70b  410f59eb             mulps    xmm5, xmm11
000000014204c70f  410fc6d4ff           shufps   xmm2, xmm12, 0xff
000000014204c714  410fc6c4aa           shufps   xmm0, xmm12, 0xaa
000000014204c719  f30f59c0             mulss    xmm0, xmm0
000000014204c71d  0f5ce9               subps    xmm5, xmm1
000000014204c720  f30f59d2             mulss    xmm2, xmm2
000000014204c724  410f28cc             movaps   xmm1, xmm12
000000014204c728  410fc6cc55           shufps   xmm1, xmm12, 0x55
000000014204c72d  f30f58d0             addss    xmm2, xmm0
000000014204c731  f30f59c9             mulss    xmm1, xmm1
000000014204c735  0f592d44062401       mulps    xmm5, xmmword ptr [rip + 0x1240644]
000000014204c73c  410f28c4             movaps   xmm0, xmm12
000000014204c740  f3410f59c4           mulss    xmm0, xmm12
000000014204c745  410f58ee             addps    xmm5, xmm14
000000014204c749  f30f58c8             addss    xmm1, xmm0
000000014204c74d  0f596c2460           mulps    xmm5, xmmword ptr [rsp + 0x60]
000000014204c752  f30f58d1             addss    xmm2, xmm1
000000014204c756  0f586c2470           addps    xmm5, xmmword ptr [rsp + 0x70]
000000014204c75b  410f2fd7             comiss   xmm2, xmm15
000000014204c75f  7236                 jb       0x14204c797
000000014204c761  0f281d68f03101       movaps   xmm3, xmmword ptr [rip + 0x131f068]
000000014204c768  410f28d4             movaps   xmm2, xmm12
000000014204c76c  410f59d4             mulps    xmm2, xmm12
000000014204c770  f20f7cd2             haddps   xmm2, xmm2
000000014204c774  f20f7cd2             haddps   xmm2, xmm2
000000014204c778  0f52ca               rsqrtps  xmm1, xmm2
000000014204c77b  0f28c1               movaps   xmm0, xmm1
000000014204c77e  0f59c1               mulps    xmm0, xmm1
000000014204c781  0f590d68f03101       mulps    xmm1, xmmword ptr [rip + 0x131f068]
000000014204c788  0f59c2               mulps    xmm0, xmm2
000000014204c78b  0f5cd8               subps    xmm3, xmm0
000000014204c78e  0f59d9               mulps    xmm3, xmm1
000000014204c791  410f59dc             mulps    xmm3, xmm12
000000014204c795  eb3c                 jmp      0x14204c7d3
000000014204c797  f30f101dc1052401     movss    xmm3, dword ptr [rip + 0x12405c1]
000000014204c79f  f30f1005bd052401     movss    xmm0, dword ptr [rip + 0x12405bd]
000000014204c7a7  f30f100db9052401     movss    xmm1, dword ptr [rip + 0x12405b9]
000000014204c7af  f30f1015b5052401     movss    xmm2, dword ptr [rip + 0x12405b5]
000000014204c7b7  0fc6dbe1             shufps   xmm3, xmm3, 0xe1
000000014204c7bb  f30f10d8             movss    xmm3, xmm0
000000014204c7bf  0fc6dbc6             shufps   xmm3, xmm3, 0xc6
000000014204c7c3  f30f10d9             movss    xmm3, xmm1
000000014204c7c7  0fc6db27             shufps   xmm3, xmm3, 0x27
000000014204c7cb  f30f10da             movss    xmm3, xmm2
000000014204c7cf  0fc6db39             shufps   xmm3, xmm3, 0x39
000000014204c7d3  4c85bb30020000       test     qword ptr [rbx + 0x230], r15
000000014204c7da  7404                 je       0x14204c7e0
000000014204c7dc  410f28e5             movaps   xmm4, xmm13
000000014204c7e0  0f295d80             movaps   xmmword ptr [rbp - 0x80], xmm3
000000014204c7e4  0f296590             movaps   xmmword ptr [rbp - 0x70], xmm4
000000014204c7e8  0f296da0             movaps   xmmword ptr [rbp - 0x60], xmm5
000000014204c7ec  eb0f                 jmp      0x14204c7fd
000000014204c7ee  440f296580           movaps   xmmword ptr [rbp - 0x80], xmm12
000000014204c7f3  440f296d90           movaps   xmmword ptr [rbp - 0x70], xmm13
000000014204c7f8  440f2975a0           movaps   xmmword ptr [rbp - 0x60], xmm14
000000014204c7fd  48b8bf4a99c0b8e0d389 movabs   rax, 0x89d3e0b8c0994abf
000000014204c807  4c8d4580             lea      r8, [rbp - 0x80]
000000014204c80b  48b92c1d87cfd15a48b2 movabs   rcx, 0xb2485ad1cf871d2c
000000014204c815  488bd3               mov      rdx, rbx
000000014204c818  48030d69279601       add      rcx, qword ptr [rip + 0x1962769]
000000014204c81f  4833c8               xor      rcx, rax
000000014204c822  48b8b06eab40e3880b82 movabs   rax, 0x820b88e340ab6eb0
000000014204c82c  4803c8               add      rcx, rax
000000014204c82f  488b01               mov      rax, qword ptr [rcx]
000000014204c832  ff90f8070000         call     qword ptr [rax + 0x7f8]
000000014204c838  440f28b424f0000000   movaps   xmm14, xmmword ptr [rsp + 0xf0]
000000014204c841  0f28bc2460010000     movaps   xmm7, xmmword ptr [rsp + 0x160]
000000014204c849  440f28842450010000   movaps   xmm8, xmmword ptr [rsp + 0x150]
000000014204c852  440f289c2420010000   movaps   xmm11, xmmword ptr [rsp + 0x120]
000000014204c85b  440f28942430010000   movaps   xmm10, xmmword ptr [rsp + 0x130]
000000014204c864  440f288c2440010000   movaps   xmm9, xmmword ptr [rsp + 0x140]
000000014204c86d  0f28b42470010000     movaps   xmm6, xmmword ptr [rsp + 0x170]
000000014204c875  440f28a42410010000   movaps   xmm12, xmmword ptr [rsp + 0x110]
000000014204c87e  440f28ac2400010000   movaps   xmm13, xmmword ptr [rsp + 0x100]
000000014204c887  4c8bbc24a8010000     mov      r15, qword ptr [rsp + 0x1a8]
000000014204c88f  440f28bc24e0000000   movaps   xmm15, xmmword ptr [rsp + 0xe0]
000000014204c898  488b9c24b0010000     mov      rbx, qword ptr [rsp + 0x1b0]
000000014204c8a0  4881c480010000       add      rsp, 0x180
000000014204c8a7  5f                   pop      rdi
000000014204c8a8  5e                   pop      rsi
000000014204c8a9  5d                   pop      rbp
000000014204c8aa  c3                   ret      
000000014204c8ab  f30f100d8d042401     movss    xmm1, dword ptr [rip + 0x124048d]
000000014204c8b3  f30f101d89042401     movss    xmm3, dword ptr [rip + 0x1240489]
000000014204c8bb  f30f101585042401     movss    xmm2, dword ptr [rip + 0x1240485]
000000014204c8c3  f30f100581042401     movss    xmm0, dword ptr [rip + 0x1240481]
000000014204c8cb  f30f115c2424         movss    dword ptr [rsp + 0x24], xmm3
000000014204c8d1  f30f5c5a44           subss    xmm3, dword ptr [rdx + 0x44]
000000014204c8d6  f30f1144242c         movss    dword ptr [rsp + 0x2c], xmm0
000000014204c8dc  f30f104250           movss    xmm0, dword ptr [rdx + 0x50]
000000014204c8e1  f30f114c2420         movss    dword ptr [rsp + 0x20], xmm1
000000014204c8e7  f30f5c4a40           subss    xmm1, dword ptr [rdx + 0x40]
000000014204c8ec  f30f11542428         movss    dword ptr [rsp + 0x28], xmm2
000000014204c8f2  f30f5c5248           subss    xmm2, dword ptr [rdx + 0x48]
000000014204c8f7  f30f59db             mulss    xmm3, xmm3
000000014204c8fb  f30f59c9             mulss    xmm1, xmm1
000000014204c8ff  f30f59d2             mulss    xmm2, xmm2
000000014204c903  f30f59c0             mulss    xmm0, xmm0
000000014204c907  f30f58d9             addss    xmm3, xmm1
000000014204c90b  f30f58c2             addss    xmm0, xmm2
000000014204c90f  f30f58d8             addss    xmm3, xmm0
000000014204c913  0f2f1dbae1f200       comiss   xmm3, dword ptr [rip + 0xf2e1ba]
000000014204c91a  761b                 jbe      0x14204c937
000000014204c91c  0f28442420           movaps   xmm0, xmmword ptr [rsp + 0x20]
000000014204c921  33ff                 xor      edi, edi
000000014204c923  0f114240             movups   xmmword ptr [rdx + 0x40], xmm0
000000014204c927  488bcb               mov      rcx, rbx
000000014204c92a  897a50               mov      dword ptr [rdx + 0x50], edi
000000014204c92d  ba10000000           mov      edx, 0x10
000000014204c932  e8999ffbff           call     0x1420068d0
000000014204c937  0f280502042401       movaps   xmm0, xmmword ptr [rip + 0x1240402]
000000014204c93e  0f114650             movups   xmmword ptr [rsi + 0x50], xmm0
000000014204c942  0f280df7032401       movaps   xmm1, xmmword ptr [rip + 0x12403f7]
000000014204c949  0f114e60             movups   xmmword ptr [rsi + 0x60], xmm1
000000014204c94d  e946ffffff           jmp      0x14204c898
