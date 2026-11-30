; 0x140cbcbe0..0x140cbf944 linear .pdata disassembly
0000000140cbcbe0  4053                 push     rbx
0000000140cbcbe2  56                   push     rsi
0000000140cbcbe3  57                   push     rdi
0000000140cbcbe4  4881ec20030000       sub      rsp, 0x320
0000000140cbcbeb  f30f101d05442c02     movss    xmm3, dword ptr [rip + 0x22c4405]
0000000140cbcbf3  488bd9               mov      rbx, rcx
0000000140cbcbf6  8b89e4100000         mov      ecx, dword ptr [rcx + 0x10e4]
0000000140cbcbfc  0f29b42400030000     movaps   xmmword ptr [rsp + 0x300], xmm6
0000000140cbcc04  f30f1035d8de2b02     movss    xmm6, dword ptr [rip + 0x22bded8]
0000000140cbcc0c  440f29ac2490020000   movaps   xmmword ptr [rsp + 0x290], xmm13
0000000140cbcc15  83f9ff               cmp      ecx, -1
0000000140cbcc18  0f84b6000000         je       0x140cbccd4
0000000140cbcc1e  398bd8100000         cmp      dword ptr [rbx + 0x10d8], ecx
0000000140cbcc24  0f82aa000000         jb       0x140cbccd4
0000000140cbcc2a  0f28ce               movaps   xmm1, xmm6
0000000140cbcc2d  0f57c0               xorps    xmm0, xmm0
0000000140cbcc30  f3480f2a05cf51bb02   cvtsi2ss xmm0, qword ptr [rip + 0x2bb51cf]
0000000140cbcc39  450f57ed             xorps    xmm13, xmm13
0000000140cbcc3d  f30f5ec8             divss    xmm1, xmm0
0000000140cbcc41  0f28d1               movaps   xmm2, xmm1
0000000140cbcc44  f30f5915e43b4502     mulss    xmm2, dword ptr [rip + 0x2453be4]
0000000140cbcc4c  410f2fd5             comiss   xmm2, xmm13
0000000140cbcc50  7306                 jae      0x140cbcc58
0000000140cbcc52  f30f5cd3             subss    xmm2, xmm3
0000000140cbcc56  eb04                 jmp      0x140cbcc5c
0000000140cbcc58  f30f58d3             addss    xmm2, xmm3
0000000140cbcc5c  f30f590d84752c02     mulss    xmm1, dword ptr [rip + 0x22c7584]
0000000140cbcc64  f30f2cd2             cvttss2si edx, xmm2
0000000140cbcc68  410f2fcd             comiss   xmm1, xmm13
0000000140cbcc6c  7306                 jae      0x140cbcc74
0000000140cbcc6e  f30f5ccb             subss    xmm1, xmm3
0000000140cbcc72  eb04                 jmp      0x140cbcc78
0000000140cbcc74  f30f58cb             addss    xmm1, xmm3
0000000140cbcc78  8b83e4000000         mov      eax, dword ptr [rbx + 0xe4]
0000000140cbcc7e  488dbbe4000000       lea      rdi, [rbx + 0xe4]
0000000140cbcc85  f3440f2cc1           cvttss2si r8d, xmm1
0000000140cbcc8a  3bc1                 cmp      eax, ecx
0000000140cbcc8c  7251                 jb       0x140cbccdf
0000000140cbcc8e  2bc1                 sub      eax, ecx
0000000140cbcc90  413bc0               cmp      eax, r8d
0000000140cbcc93  7328                 jae      0x140cbccbd
0000000140cbcc95  3bc2                 cmp      eax, edx
0000000140cbcc97  720c                 jb       0x140cbcca5
0000000140cbcc99  f783d01000000c008000 test     dword ptr [rbx + 0x10d0], 0x80000c
0000000140cbcca3  7418                 je       0x140cbccbd
0000000140cbcca5  488dbbe4000000       lea      rdi, [rbx + 0xe4]
0000000140cbccac  3bc2                 cmp      eax, edx
0000000140cbccae  752f                 jne      0x140cbccdf
0000000140cbccb0  488b03               mov      rax, qword ptr [rbx]
0000000140cbccb3  b201                 mov      dl, 1
0000000140cbccb5  488bcb               mov      rcx, rbx
0000000140cbccb8  ff5068               call     qword ptr [rax + 0x68]
0000000140cbccbb  eb1b                 jmp      0x140cbccd8
0000000140cbccbd  488b03               mov      rax, qword ptr [rbx]
0000000140cbccc0  b201                 mov      dl, 1
0000000140cbccc2  488bcb               mov      rcx, rbx
0000000140cbccc5  c783e4100000ffffffff mov      dword ptr [rbx + 0x10e4], 0xffffffff
0000000140cbcccf  ff5068               call     qword ptr [rax + 0x68]
0000000140cbccd2  eb04                 jmp      0x140cbccd8
0000000140cbccd4  450f57ed             xorps    xmm13, xmm13
0000000140cbccd8  488dbbe4000000       lea      rdi, [rbx + 0xe4]
0000000140cbccdf  488b03               mov      rax, qword ptr [rbx]
0000000140cbcce2  488bcb               mov      rcx, rbx
0000000140cbcce5  ff5070               call     qword ptr [rax + 0x70]
0000000140cbcce8  84c0                 test     al, al
0000000140cbccea  0f8402280000         je       0x140cbf4f2
0000000140cbccf0  8b93780a0000         mov      edx, dword ptr [rbx + 0xa78]
0000000140cbccf6  83ea01               sub      edx, 1
0000000140cbccf9  448b07               mov      r8d, dword ptr [rdi]
0000000140cbccfc  4889ac2450030000     mov      qword ptr [rsp + 0x350], rbp
0000000140cbcd04  4c89a42458030000     mov      qword ptr [rsp + 0x358], r12
0000000140cbcd0c  4c89b42418030000     mov      qword ptr [rsp + 0x318], r14
0000000140cbcd14  4c89bc2410030000     mov      qword ptr [rsp + 0x310], r15
0000000140cbcd1c  0f29bc24f0020000     movaps   xmmword ptr [rsp + 0x2f0], xmm7
0000000140cbcd24  440f298424e0020000   movaps   xmmword ptr [rsp + 0x2e0], xmm8
0000000140cbcd2d  440f298c24d0020000   movaps   xmmword ptr [rsp + 0x2d0], xmm9
0000000140cbcd36  440f299424c0020000   movaps   xmmword ptr [rsp + 0x2c0], xmm10
0000000140cbcd3f  440f299c24b0020000   movaps   xmmword ptr [rsp + 0x2b0], xmm11
0000000140cbcd48  440f29a424a0020000   movaps   xmmword ptr [rsp + 0x2a0], xmm12
0000000140cbcd51  440f29b42480020000   movaps   xmmword ptr [rsp + 0x280], xmm14
0000000140cbcd5a  440f29bc2470020000   movaps   xmmword ptr [rsp + 0x270], xmm15
0000000140cbcd63  782c                 js       0x140cbcd91
0000000140cbcd65  4c8b8b700a0000       mov      r9, qword ptr [rbx + 0xa70]
0000000140cbcd6c  0f1f4000             nop      dword ptr [rax]
0000000140cbcd70  8bc2                 mov      eax, edx
0000000140cbcd72  4869c088010000       imul     rax, rax, 0x188
0000000140cbcd79  4903c1               add      rax, r9
0000000140cbcd7c  443b401c             cmp      r8d, dword ptr [rax + 0x1c]
0000000140cbcd80  720a                 jb       0x140cbcd8c
0000000140cbcd82  443b4020             cmp      r8d, dword ptr [rax + 0x20]
0000000140cbcd86  0f8247020000         jb       0x140cbcfd3
0000000140cbcd8c  83ea01               sub      edx, 1
0000000140cbcd8f  79df                 jns      0x140cbcd70
0000000140cbcd91  488db3c8030000       lea      rsi, [rbx + 0x3c8]
0000000140cbcd98  80bb811a000001       cmp      byte ptr [rbx + 0x1a81], 1
0000000140cbcd9f  7516                 jne      0x140cbcdb7
0000000140cbcda1  488d9368020000       lea      rdx, [rbx + 0x268]
0000000140cbcda8  488bce               mov      rcx, rsi
0000000140cbcdab  e8d07bfeff           call     0x140ca4980
0000000140cbcdb0  c683811a000000       mov      byte ptr [rbx + 0x1a81], 0
0000000140cbcdb7  f30f108360060000     movss    xmm0, dword ptr [rbx + 0x660]
0000000140cbcdbf  488d8b28050000       lea      rcx, [rbx + 0x528]
0000000140cbcdc6  0fb7ab50060000       movzx    ebp, word ptr [rbx + 0x650]
0000000140cbcdcd  488bd6               mov      rdx, rsi
0000000140cbcdd0  f30f11842440030000   movss    dword ptr [rsp + 0x340], xmm0
0000000140cbcdd9  f30f108364060000     movss    xmm0, dword ptr [rbx + 0x664]
0000000140cbcde1  f30f11842448030000   movss    dword ptr [rsp + 0x348], xmm0
0000000140cbcdea  e8917bfeff           call     0x140ca4980
0000000140cbcdef  f30f103d413a4502     movss    xmm7, dword ptr [rip + 0x2453a41]
0000000140cbcdf7  410f28ed             movaps   xmm5, xmm13
0000000140cbcdfb  f3440f100588783a02   movss    xmm8, dword ptr [rip + 0x23a7888]
0000000140cbce04  450f28dd             movaps   xmm11, xmm13
0000000140cbce08  f30f10830c060000     movss    xmm0, dword ptr [rbx + 0x60c]
0000000140cbce10  450f28e5             movaps   xmm12, xmm13
0000000140cbce14  0fb68352060000       movzx    eax, byte ptr [rbx + 0x652]
0000000140cbce1b  0f28ce               movaps   xmm1, xmm6
0000000140cbce1e  448b0f               mov      r9d, dword ptr [rdi]
0000000140cbce21  0f28d6               movaps   xmm2, xmm6
0000000140cbce24  448b9378080000       mov      r10d, dword ptr [rbx + 0x878]
0000000140cbce2b  33ff                 xor      edi, edi
0000000140cbce2d  0f29842420010000     movaps   xmmword ptr [rsp + 0x120], xmm0
0000000140cbce35  440f28cf             movaps   xmm9, xmm7
0000000140cbce39  f30f108314060000     movss    xmm0, dword ptr [rbx + 0x614]
0000000140cbce41  450f28d0             movaps   xmm10, xmm8
0000000140cbce45  0f29842480000000     movaps   xmmword ptr [rsp + 0x80], xmm0
0000000140cbce4d  440f28f6             movaps   xmm14, xmm6
0000000140cbce51  f30f108318060000     movss    xmm0, dword ptr [rbx + 0x618]
0000000140cbce59  440f28fe             movaps   xmm15, xmm6
0000000140cbce5d  0f29842490000000     movaps   xmmword ptr [rsp + 0x90], xmm0
0000000140cbce65  0f28de               movaps   xmm3, xmm6
0000000140cbce68  660f6ec0             movd     xmm0, eax
0000000140cbce6c  0f28e6               movaps   xmm4, xmm6
0000000140cbce6f  f3440f11ac24b0010000 movss    dword ptr [rsp + 0x1b0], xmm13
0000000140cbce79  448bc7               mov      r8d, edi
0000000140cbce7c  440f29ac24d0010000   movaps   xmmword ptr [rsp + 0x1d0], xmm13
0000000140cbce85  440f29ac2410020000   movaps   xmmword ptr [rsp + 0x210], xmm13
0000000140cbce8e  440f28ee             movaps   xmm13, xmm6
0000000140cbce92  f30f11b424a0000000   movss    dword ptr [rsp + 0xa0], xmm6
0000000140cbce9b  f30f11b424b0000000   movss    dword ptr [rsp + 0xb0], xmm6
0000000140cbcea4  f30f11b424c0000000   movss    dword ptr [rsp + 0xc0], xmm6
0000000140cbcead  f30f11b424d0000000   movss    dword ptr [rsp + 0xd0], xmm6
0000000140cbceb6  f30f11b424e0000000   movss    dword ptr [rsp + 0xe0], xmm6
0000000140cbcebf  f30f11b424f0000000   movss    dword ptr [rsp + 0xf0], xmm6
0000000140cbcec8  f30f11b42400010000   movss    dword ptr [rsp + 0x100], xmm6
0000000140cbced1  f30f11b42410010000   movss    dword ptr [rsp + 0x110], xmm6
0000000140cbceda  f30f11b42450010000   movss    dword ptr [rsp + 0x150], xmm6
0000000140cbcee3  f30f11b42430010000   movss    dword ptr [rsp + 0x130], xmm6
0000000140cbceec  f30f11b42490010000   movss    dword ptr [rsp + 0x190], xmm6
0000000140cbcef5  f30f11b424a0010000   movss    dword ptr [rsp + 0x1a0], xmm6
0000000140cbcefe  f30f11742470         movss    dword ptr [rsp + 0x70], xmm6
0000000140cbcf04  f30f11b42440010000   movss    dword ptr [rsp + 0x140], xmm6
0000000140cbcf0d  0f29742430           movaps   xmmword ptr [rsp + 0x30], xmm6
0000000140cbcf12  0f29742440           movaps   xmmword ptr [rsp + 0x40], xmm6
0000000140cbcf17  0f29742420           movaps   xmmword ptr [rsp + 0x20], xmm6
0000000140cbcf1c  0f29bc24c0010000     movaps   xmmword ptr [rsp + 0x1c0], xmm7
0000000140cbcf24  440f298424e0010000   movaps   xmmword ptr [rsp + 0x1e0], xmm8
0000000140cbcf2d  0f29bc24f0010000     movaps   xmmword ptr [rsp + 0x1f0], xmm7
0000000140cbcf35  440f29842400020000   movaps   xmmword ptr [rsp + 0x200], xmm8
0000000140cbcf3e  0f29ac2420020000     movaps   xmmword ptr [rsp + 0x220], xmm5
0000000140cbcf46  0f29b42430020000     movaps   xmmword ptr [rsp + 0x230], xmm6
0000000140cbcf4e  0f29b42440020000     movaps   xmmword ptr [rsp + 0x240], xmm6
0000000140cbcf56  0f29b42450020000     movaps   xmmword ptr [rsp + 0x250], xmm6
0000000140cbcf5e  0f29742450           movaps   xmmword ptr [rsp + 0x50], xmm6
0000000140cbcf63  0f29742460           movaps   xmmword ptr [rsp + 0x60], xmm6
0000000140cbcf68  0f29b42460020000     movaps   xmmword ptr [rsp + 0x260], xmm6
0000000140cbcf70  0f5bc0               cvtdq2ps xmm0, xmm0
0000000140cbcf73  0f29842480010000     movaps   xmmword ptr [rsp + 0x180], xmm0
0000000140cbcf7b  f30f10831c060000     movss    xmm0, dword ptr [rbx + 0x61c]
0000000140cbcf83  0f29842460010000     movaps   xmmword ptr [rsp + 0x160], xmm0
0000000140cbcf8b  f30f108320060000     movss    xmm0, dword ptr [rbx + 0x620]
0000000140cbcf93  0f29842470010000     movaps   xmmword ptr [rsp + 0x170], xmm0
0000000140cbcf9b  0f28c6               movaps   xmm0, xmm6
0000000140cbcf9e  4585d2               test     r10d, r10d
0000000140cbcfa1  0f8e4e1e0000         jle      0x140cbedf5
0000000140cbcfa7  4c8b9b70080000       mov      r11, qword ptr [rbx + 0x870]
0000000140cbcfae  6690                 nop      
0000000140cbcfb0  4963c0               movsxd   rax, r8d
0000000140cbcfb3  486bd038             imul     rdx, rax, 0x38
0000000140cbcfb7  4903d3               add      rdx, r11
0000000140cbcfba  443b4a1c             cmp      r9d, dword ptr [rdx + 0x1c]
0000000140cbcfbe  7206                 jb       0x140cbcfc6
0000000140cbcfc0  443b4a20             cmp      r9d, dword ptr [rdx + 0x20]
0000000140cbcfc4  7235                 jb       0x140cbcffb
0000000140cbcfc6  41ffc0               inc      r8d
0000000140cbcfc9  453bc2               cmp      r8d, r10d
0000000140cbcfcc  7ce2                 jl       0x140cbcfb0
0000000140cbcfce  e9221e0000           jmp      0x140cbedf5
0000000140cbcfd3  488db3c8030000       lea      rsi, [rbx + 0x3c8]
0000000140cbcfda  4885c0               test     rax, rax
0000000140cbcfdd  0f84b5fdffff         je       0x140cbcd98
0000000140cbcfe3  488d5028             lea      rdx, [rax + 0x28]
0000000140cbcfe7  488bce               mov      rcx, rsi
0000000140cbcfea  e89179feff           call     0x140ca4980
0000000140cbcfef  c683811a000001       mov      byte ptr [rbx + 0x1a81], 1
0000000140cbcff6  e9bcfdffff           jmp      0x140cbcdb7
0000000140cbcffb  4885d2               test     rdx, rdx
0000000140cbcffe  0f84f11d0000         je       0x140cbedf5
0000000140cbd004  448b9b78080000       mov      r11d, dword ptr [rbx + 0x878]
0000000140cbd00b  488d35ee2f34ff       lea      rsi, [rip - 0xcbd012]
0000000140cbd012  48634228             movsxd   rax, dword ptr [rdx + 0x28]
0000000140cbd016  83f82e               cmp      eax, 0x2e
0000000140cbd019  7744                 ja       0x140cbd05f
0000000140cbd01b  8b8c8610f5cb00       mov      ecx, dword ptr [rsi + rax*4 + 0xcbf510]
0000000140cbd022  4803ce               add      rcx, rsi
0000000140cbd025  ffe1                 jmp      rcx
0000000140cbd027  4863422c             movsxd   rax, dword ptr [rdx + 0x2c]
0000000140cbd02b  f30f104230           movss    xmm0, dword ptr [rdx + 0x30]
0000000140cbd030  83f805               cmp      eax, 5
0000000140cbd033  7725                 ja       0x140cbd05a
0000000140cbd035  8b8c86ccf5cb00       mov      ecx, dword ptr [rsi + rax*4 + 0xcbf5cc]
0000000140cbd03c  4803ce               add      rcx, rsi
0000000140cbd03f  ffe1                 jmp      rcx
0000000140cbd041  0f288c24a0000000     movaps   xmm1, xmmword ptr [rsp + 0xa0]
0000000140cbd049  f30f58c8             addss    xmm1, xmm0
0000000140cbd04d  0f298c24a0000000     movaps   xmmword ptr [rsp + 0xa0], xmm1
0000000140cbd055  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbd05a  0f28442420           movaps   xmm0, xmmword ptr [rsp + 0x20]
0000000140cbd05f  41ffc0               inc      r8d
0000000140cbd062  453bc3               cmp      r8d, r11d
0000000140cbd065  0f8d3b1d0000         jge      0x140cbeda6
0000000140cbd06b  4c8b9370080000       mov      r10, qword ptr [rbx + 0x870]
0000000140cbd072  0f1f4000             nop      dword ptr [rax]
0000000140cbd076  66660f1f840000000000 nop      word ptr [rax + rax]
0000000140cbd080  4963c0               movsxd   rax, r8d
0000000140cbd083  486bd038             imul     rdx, rax, 0x38
0000000140cbd087  4903d2               add      rdx, r10
0000000140cbd08a  443b4a1c             cmp      r9d, dword ptr [rdx + 0x1c]
0000000140cbd08e  720a                 jb       0x140cbd09a
0000000140cbd090  443b4a20             cmp      r9d, dword ptr [rdx + 0x20]
0000000140cbd094  0f82031d0000         jb       0x140cbed9d
0000000140cbd09a  41ffc0               inc      r8d
0000000140cbd09d  453bc3               cmp      r8d, r11d
0000000140cbd0a0  7cde                 jl       0x140cbd080
0000000140cbd0a2  e9ff1c0000           jmp      0x140cbeda6
0000000140cbd0a7  0f288c24a0000000     movaps   xmm1, xmmword ptr [rsp + 0xa0]
0000000140cbd0af  f30f59c8             mulss    xmm1, xmm0
0000000140cbd0b3  eb98                 jmp      0x140cbd04d
0000000140cbd0b5  f30f118424a0000000   movss    dword ptr [rsp + 0xa0], xmm0
0000000140cbd0be  eb9a                 jmp      0x140cbd05a
0000000140cbd0c0  0f28d0               movaps   xmm2, xmm0
0000000140cbd0c3  f30f108424a0000000   movss    xmm0, dword ptr [rsp + 0xa0]
0000000140cbd0cc  f30f5dc2             minss    xmm0, xmm2
0000000140cbd0d0  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbd0d5  0f298424a0000000     movaps   xmmword ptr [rsp + 0xa0], xmm0
0000000140cbd0dd  e973ffffff           jmp      0x140cbd055
0000000140cbd0e2  0f28d0               movaps   xmm2, xmm0
0000000140cbd0e5  f30f108424a0000000   movss    xmm0, dword ptr [rsp + 0xa0]
0000000140cbd0ee  f30f5fc2             maxss    xmm0, xmm2
0000000140cbd0f2  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbd0f7  0f298424a0000000     movaps   xmmword ptr [rsp + 0xa0], xmm0
0000000140cbd0ff  e951ffffff           jmp      0x140cbd055
0000000140cbd104  0f28d0               movaps   xmm2, xmm0
0000000140cbd107  0f28e0               movaps   xmm4, xmm0
0000000140cbd10a  f30f108424a0000000   movss    xmm0, dword ptr [rsp + 0xa0]
0000000140cbd113  f30f5f5234           maxss    xmm2, dword ptr [rdx + 0x34]
0000000140cbd118  0f28c8               movaps   xmm1, xmm0
0000000140cbd11b  f30f5dca             minss    xmm1, xmm2
0000000140cbd11f  f30f5fcc             maxss    xmm1, xmm4
0000000140cbd123  0f28c1               movaps   xmm0, xmm1
0000000140cbd126  0f298424a0000000     movaps   xmmword ptr [rsp + 0xa0], xmm0
0000000140cbd12e  0f285c2450           movaps   xmm3, xmmword ptr [rsp + 0x50]
0000000140cbd133  0f28642460           movaps   xmm4, xmmword ptr [rsp + 0x60]
0000000140cbd138  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbd13d  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbd142  e913ffffff           jmp      0x140cbd05a
0000000140cbd147  4863422c             movsxd   rax, dword ptr [rdx + 0x2c]
0000000140cbd14b  f30f104230           movss    xmm0, dword ptr [rdx + 0x30]
0000000140cbd150  83f805               cmp      eax, 5
0000000140cbd153  0f8701ffffff         ja       0x140cbd05a
0000000140cbd159  8b8c86e4f5cb00       mov      ecx, dword ptr [rsi + rax*4 + 0xcbf5e4]
0000000140cbd160  4803ce               add      rcx, rsi
0000000140cbd163  ffe1                 jmp      rcx
0000000140cbd165  0f288c24b0000000     movaps   xmm1, xmmword ptr [rsp + 0xb0]
0000000140cbd16d  f30f58c8             addss    xmm1, xmm0
0000000140cbd171  0f298c24b0000000     movaps   xmmword ptr [rsp + 0xb0], xmm1
0000000140cbd179  e9d7feffff           jmp      0x140cbd055
0000000140cbd17e  0f288c24b0000000     movaps   xmm1, xmmword ptr [rsp + 0xb0]
0000000140cbd186  f30f59c8             mulss    xmm1, xmm0
0000000140cbd18a  0f298c24b0000000     movaps   xmmword ptr [rsp + 0xb0], xmm1
0000000140cbd192  e9befeffff           jmp      0x140cbd055
0000000140cbd197  f30f118424b0000000   movss    dword ptr [rsp + 0xb0], xmm0
0000000140cbd1a0  e9b5feffff           jmp      0x140cbd05a
0000000140cbd1a5  0f28d0               movaps   xmm2, xmm0
0000000140cbd1a8  f30f108424b0000000   movss    xmm0, dword ptr [rsp + 0xb0]
0000000140cbd1b1  f30f5dc2             minss    xmm0, xmm2
0000000140cbd1b5  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbd1ba  0f298424b0000000     movaps   xmmword ptr [rsp + 0xb0], xmm0
0000000140cbd1c2  e98efeffff           jmp      0x140cbd055
0000000140cbd1c7  0f28d0               movaps   xmm2, xmm0
0000000140cbd1ca  f30f108424b0000000   movss    xmm0, dword ptr [rsp + 0xb0]
0000000140cbd1d3  f30f5fc2             maxss    xmm0, xmm2
0000000140cbd1d7  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbd1dc  0f298424b0000000     movaps   xmmword ptr [rsp + 0xb0], xmm0
0000000140cbd1e4  e96cfeffff           jmp      0x140cbd055
0000000140cbd1e9  0f28d0               movaps   xmm2, xmm0
0000000140cbd1ec  0f28e0               movaps   xmm4, xmm0
0000000140cbd1ef  f30f108424b0000000   movss    xmm0, dword ptr [rsp + 0xb0]
0000000140cbd1f8  f30f5f5234           maxss    xmm2, dword ptr [rdx + 0x34]
0000000140cbd1fd  0f28c8               movaps   xmm1, xmm0
0000000140cbd200  f30f5dca             minss    xmm1, xmm2
0000000140cbd204  f30f5fcc             maxss    xmm1, xmm4
0000000140cbd208  0f28c1               movaps   xmm0, xmm1
0000000140cbd20b  0f298424b0000000     movaps   xmmword ptr [rsp + 0xb0], xmm0
0000000140cbd213  e916ffffff           jmp      0x140cbd12e
0000000140cbd218  4863422c             movsxd   rax, dword ptr [rdx + 0x2c]
0000000140cbd21c  f30f104230           movss    xmm0, dword ptr [rdx + 0x30]
0000000140cbd221  83f805               cmp      eax, 5
0000000140cbd224  0f8730feffff         ja       0x140cbd05a
0000000140cbd22a  8b8c86fcf5cb00       mov      ecx, dword ptr [rsi + rax*4 + 0xcbf5fc]
0000000140cbd231  4803ce               add      rcx, rsi
0000000140cbd234  ffe1                 jmp      rcx
0000000140cbd236  0f288c24c0000000     movaps   xmm1, xmmword ptr [rsp + 0xc0]
0000000140cbd23e  f30f58c8             addss    xmm1, xmm0
0000000140cbd242  0f298c24c0000000     movaps   xmmword ptr [rsp + 0xc0], xmm1
0000000140cbd24a  e906feffff           jmp      0x140cbd055
0000000140cbd24f  0f288c24c0000000     movaps   xmm1, xmmword ptr [rsp + 0xc0]
0000000140cbd257  f30f59c8             mulss    xmm1, xmm0
0000000140cbd25b  0f298c24c0000000     movaps   xmmword ptr [rsp + 0xc0], xmm1
0000000140cbd263  e9edfdffff           jmp      0x140cbd055
0000000140cbd268  f30f118424c0000000   movss    dword ptr [rsp + 0xc0], xmm0
0000000140cbd271  e9e4fdffff           jmp      0x140cbd05a
0000000140cbd276  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbd27b  0f28d0               movaps   xmm2, xmm0
0000000140cbd27e  f30f108424c0000000   movss    xmm0, dword ptr [rsp + 0xc0]
0000000140cbd287  f30f5dc2             minss    xmm0, xmm2
0000000140cbd28b  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbd290  0f298424c0000000     movaps   xmmword ptr [rsp + 0xc0], xmm0
0000000140cbd298  e9bdfdffff           jmp      0x140cbd05a
0000000140cbd29d  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbd2a2  0f28d0               movaps   xmm2, xmm0
0000000140cbd2a5  f30f108424c0000000   movss    xmm0, dword ptr [rsp + 0xc0]
0000000140cbd2ae  f30f5fc2             maxss    xmm0, xmm2
0000000140cbd2b2  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbd2b7  0f298424c0000000     movaps   xmmword ptr [rsp + 0xc0], xmm0
0000000140cbd2bf  e996fdffff           jmp      0x140cbd05a
0000000140cbd2c4  0f28d0               movaps   xmm2, xmm0
0000000140cbd2c7  0f28e0               movaps   xmm4, xmm0
0000000140cbd2ca  f30f108424c0000000   movss    xmm0, dword ptr [rsp + 0xc0]
0000000140cbd2d3  f30f5f5234           maxss    xmm2, dword ptr [rdx + 0x34]
0000000140cbd2d8  0f28c8               movaps   xmm1, xmm0
0000000140cbd2db  f30f5dca             minss    xmm1, xmm2
0000000140cbd2df  f30f5fcc             maxss    xmm1, xmm4
0000000140cbd2e3  0f28c1               movaps   xmm0, xmm1
0000000140cbd2e6  0f298424c0000000     movaps   xmmword ptr [rsp + 0xc0], xmm0
0000000140cbd2ee  e93bfeffff           jmp      0x140cbd12e
0000000140cbd2f3  4863422c             movsxd   rax, dword ptr [rdx + 0x2c]
0000000140cbd2f7  f30f104230           movss    xmm0, dword ptr [rdx + 0x30]
0000000140cbd2fc  83f805               cmp      eax, 5
0000000140cbd2ff  0f8755fdffff         ja       0x140cbd05a
0000000140cbd305  8b8c8614f6cb00       mov      ecx, dword ptr [rsi + rax*4 + 0xcbf614]
0000000140cbd30c  4803ce               add      rcx, rsi
0000000140cbd30f  ffe1                 jmp      rcx
0000000140cbd311  0f288c24d0000000     movaps   xmm1, xmmword ptr [rsp + 0xd0]
0000000140cbd319  f30f58c8             addss    xmm1, xmm0
0000000140cbd31d  0f298c24d0000000     movaps   xmmword ptr [rsp + 0xd0], xmm1
0000000140cbd325  e92bfdffff           jmp      0x140cbd055
0000000140cbd32a  0f288c24d0000000     movaps   xmm1, xmmword ptr [rsp + 0xd0]
0000000140cbd332  f30f59c8             mulss    xmm1, xmm0
0000000140cbd336  0f298c24d0000000     movaps   xmmword ptr [rsp + 0xd0], xmm1
0000000140cbd33e  e912fdffff           jmp      0x140cbd055
0000000140cbd343  f30f118424d0000000   movss    dword ptr [rsp + 0xd0], xmm0
0000000140cbd34c  e909fdffff           jmp      0x140cbd05a
0000000140cbd351  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbd356  0f28d0               movaps   xmm2, xmm0
0000000140cbd359  f30f108424d0000000   movss    xmm0, dword ptr [rsp + 0xd0]
0000000140cbd362  f30f5dc2             minss    xmm0, xmm2
0000000140cbd366  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbd36b  0f298424d0000000     movaps   xmmword ptr [rsp + 0xd0], xmm0
0000000140cbd373  e9e2fcffff           jmp      0x140cbd05a
0000000140cbd378  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbd37d  0f28d0               movaps   xmm2, xmm0
0000000140cbd380  f30f108424d0000000   movss    xmm0, dword ptr [rsp + 0xd0]
0000000140cbd389  f30f5fc2             maxss    xmm0, xmm2
0000000140cbd38d  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbd392  0f298424d0000000     movaps   xmmword ptr [rsp + 0xd0], xmm0
0000000140cbd39a  e9bbfcffff           jmp      0x140cbd05a
0000000140cbd39f  0f28d0               movaps   xmm2, xmm0
0000000140cbd3a2  0f28e0               movaps   xmm4, xmm0
0000000140cbd3a5  f30f108424d0000000   movss    xmm0, dword ptr [rsp + 0xd0]
0000000140cbd3ae  f30f5f5234           maxss    xmm2, dword ptr [rdx + 0x34]
0000000140cbd3b3  0f28c8               movaps   xmm1, xmm0
0000000140cbd3b6  f30f5dca             minss    xmm1, xmm2
0000000140cbd3ba  f30f5fcc             maxss    xmm1, xmm4
0000000140cbd3be  0f28c1               movaps   xmm0, xmm1
0000000140cbd3c1  0f298424d0000000     movaps   xmmword ptr [rsp + 0xd0], xmm0
0000000140cbd3c9  e960fdffff           jmp      0x140cbd12e
0000000140cbd3ce  4863422c             movsxd   rax, dword ptr [rdx + 0x2c]
0000000140cbd3d2  f30f104230           movss    xmm0, dword ptr [rdx + 0x30]
0000000140cbd3d7  83f805               cmp      eax, 5
0000000140cbd3da  0f877afcffff         ja       0x140cbd05a
0000000140cbd3e0  8b8c862cf6cb00       mov      ecx, dword ptr [rsi + rax*4 + 0xcbf62c]
0000000140cbd3e7  4803ce               add      rcx, rsi
0000000140cbd3ea  ffe1                 jmp      rcx
0000000140cbd3ec  0f288c24e0000000     movaps   xmm1, xmmword ptr [rsp + 0xe0]
0000000140cbd3f4  f30f58c8             addss    xmm1, xmm0
0000000140cbd3f8  0f298c24e0000000     movaps   xmmword ptr [rsp + 0xe0], xmm1
0000000140cbd400  e950fcffff           jmp      0x140cbd055
0000000140cbd405  0f288c24e0000000     movaps   xmm1, xmmword ptr [rsp + 0xe0]
0000000140cbd40d  f30f59c8             mulss    xmm1, xmm0
0000000140cbd411  0f298c24e0000000     movaps   xmmword ptr [rsp + 0xe0], xmm1
0000000140cbd419  e937fcffff           jmp      0x140cbd055
0000000140cbd41e  f30f118424e0000000   movss    dword ptr [rsp + 0xe0], xmm0
0000000140cbd427  e92efcffff           jmp      0x140cbd05a
0000000140cbd42c  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbd431  0f28d0               movaps   xmm2, xmm0
0000000140cbd434  f30f108424e0000000   movss    xmm0, dword ptr [rsp + 0xe0]
0000000140cbd43d  f30f5dc2             minss    xmm0, xmm2
0000000140cbd441  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbd446  0f298424e0000000     movaps   xmmword ptr [rsp + 0xe0], xmm0
0000000140cbd44e  e907fcffff           jmp      0x140cbd05a
0000000140cbd453  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbd458  0f28d0               movaps   xmm2, xmm0
0000000140cbd45b  f30f108424e0000000   movss    xmm0, dword ptr [rsp + 0xe0]
0000000140cbd464  f30f5fc2             maxss    xmm0, xmm2
0000000140cbd468  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbd46d  0f298424e0000000     movaps   xmmword ptr [rsp + 0xe0], xmm0
0000000140cbd475  e9e0fbffff           jmp      0x140cbd05a
0000000140cbd47a  0f28d0               movaps   xmm2, xmm0
0000000140cbd47d  0f28e0               movaps   xmm4, xmm0
0000000140cbd480  f30f108424e0000000   movss    xmm0, dword ptr [rsp + 0xe0]
0000000140cbd489  f30f5f5234           maxss    xmm2, dword ptr [rdx + 0x34]
0000000140cbd48e  0f28c8               movaps   xmm1, xmm0
0000000140cbd491  f30f5dca             minss    xmm1, xmm2
0000000140cbd495  f30f5fcc             maxss    xmm1, xmm4
0000000140cbd499  0f28c1               movaps   xmm0, xmm1
0000000140cbd49c  0f298424e0000000     movaps   xmmword ptr [rsp + 0xe0], xmm0
0000000140cbd4a4  e985fcffff           jmp      0x140cbd12e
0000000140cbd4a9  4863422c             movsxd   rax, dword ptr [rdx + 0x2c]
0000000140cbd4ad  f30f104230           movss    xmm0, dword ptr [rdx + 0x30]
0000000140cbd4b2  83f805               cmp      eax, 5
0000000140cbd4b5  0f879ffbffff         ja       0x140cbd05a
0000000140cbd4bb  8b8c8644f6cb00       mov      ecx, dword ptr [rsi + rax*4 + 0xcbf644]
0000000140cbd4c2  4803ce               add      rcx, rsi
0000000140cbd4c5  ffe1                 jmp      rcx
0000000140cbd4c7  0f288c24f0000000     movaps   xmm1, xmmword ptr [rsp + 0xf0]
0000000140cbd4cf  f30f58c8             addss    xmm1, xmm0
0000000140cbd4d3  0f298c24f0000000     movaps   xmmword ptr [rsp + 0xf0], xmm1
0000000140cbd4db  e975fbffff           jmp      0x140cbd055
0000000140cbd4e0  0f288c24f0000000     movaps   xmm1, xmmword ptr [rsp + 0xf0]
0000000140cbd4e8  f30f59c8             mulss    xmm1, xmm0
0000000140cbd4ec  0f298c24f0000000     movaps   xmmword ptr [rsp + 0xf0], xmm1
0000000140cbd4f4  e95cfbffff           jmp      0x140cbd055
0000000140cbd4f9  f30f118424f0000000   movss    dword ptr [rsp + 0xf0], xmm0
0000000140cbd502  e953fbffff           jmp      0x140cbd05a
0000000140cbd507  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbd50c  0f28d0               movaps   xmm2, xmm0
0000000140cbd50f  f30f108424f0000000   movss    xmm0, dword ptr [rsp + 0xf0]
0000000140cbd518  f30f5dc2             minss    xmm0, xmm2
0000000140cbd51c  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbd521  0f298424f0000000     movaps   xmmword ptr [rsp + 0xf0], xmm0
0000000140cbd529  e92cfbffff           jmp      0x140cbd05a
0000000140cbd52e  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbd533  0f28d0               movaps   xmm2, xmm0
0000000140cbd536  f30f108424f0000000   movss    xmm0, dword ptr [rsp + 0xf0]
0000000140cbd53f  f30f5fc2             maxss    xmm0, xmm2
0000000140cbd543  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbd548  0f298424f0000000     movaps   xmmword ptr [rsp + 0xf0], xmm0
0000000140cbd550  e905fbffff           jmp      0x140cbd05a
0000000140cbd555  0f28d0               movaps   xmm2, xmm0
0000000140cbd558  0f28e0               movaps   xmm4, xmm0
0000000140cbd55b  f30f108424f0000000   movss    xmm0, dword ptr [rsp + 0xf0]
0000000140cbd564  f30f5f5234           maxss    xmm2, dword ptr [rdx + 0x34]
0000000140cbd569  0f28c8               movaps   xmm1, xmm0
0000000140cbd56c  f30f5dca             minss    xmm1, xmm2
0000000140cbd570  f30f5fcc             maxss    xmm1, xmm4
0000000140cbd574  0f28c1               movaps   xmm0, xmm1
0000000140cbd577  0f298424f0000000     movaps   xmmword ptr [rsp + 0xf0], xmm0
0000000140cbd57f  e9aafbffff           jmp      0x140cbd12e
0000000140cbd584  4863422c             movsxd   rax, dword ptr [rdx + 0x2c]
0000000140cbd588  f30f104230           movss    xmm0, dword ptr [rdx + 0x30]
0000000140cbd58d  83f805               cmp      eax, 5
0000000140cbd590  0f87c4faffff         ja       0x140cbd05a
0000000140cbd596  8b8c865cf6cb00       mov      ecx, dword ptr [rsi + rax*4 + 0xcbf65c]
0000000140cbd59d  4803ce               add      rcx, rsi
0000000140cbd5a0  ffe1                 jmp      rcx
0000000140cbd5a2  f30f58c8             addss    xmm1, xmm0
0000000140cbd5a6  0f294c2430           movaps   xmmword ptr [rsp + 0x30], xmm1
0000000140cbd5ab  e9aafaffff           jmp      0x140cbd05a
0000000140cbd5b0  f30f59c8             mulss    xmm1, xmm0
0000000140cbd5b4  0f294c2430           movaps   xmmword ptr [rsp + 0x30], xmm1
0000000140cbd5b9  e99cfaffff           jmp      0x140cbd05a
0000000140cbd5be  0f28c8               movaps   xmm1, xmm0
0000000140cbd5c1  0f29442430           movaps   xmmword ptr [rsp + 0x30], xmm0
0000000140cbd5c6  e98ffaffff           jmp      0x140cbd05a
0000000140cbd5cb  0f28d0               movaps   xmm2, xmm0
0000000140cbd5ce  0f57c0               xorps    xmm0, xmm0
0000000140cbd5d1  f30f10c1             movss    xmm0, xmm1
0000000140cbd5d5  0f28c8               movaps   xmm1, xmm0
0000000140cbd5d8  0f29442430           movaps   xmmword ptr [rsp + 0x30], xmm0
0000000140cbd5dd  f30f5dca             minss    xmm1, xmm2
0000000140cbd5e1  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbd5e6  0f294c2430           movaps   xmmword ptr [rsp + 0x30], xmm1
0000000140cbd5eb  e96afaffff           jmp      0x140cbd05a
0000000140cbd5f0  0f28d0               movaps   xmm2, xmm0
0000000140cbd5f3  0f57c0               xorps    xmm0, xmm0
0000000140cbd5f6  f30f10c1             movss    xmm0, xmm1
0000000140cbd5fa  f30f5fc2             maxss    xmm0, xmm2
0000000140cbd5fe  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbd603  0f28c8               movaps   xmm1, xmm0
0000000140cbd606  0f294c2430           movaps   xmmword ptr [rsp + 0x30], xmm1
0000000140cbd60b  e94afaffff           jmp      0x140cbd05a
0000000140cbd610  0f285c2450           movaps   xmm3, xmmword ptr [rsp + 0x50]
0000000140cbd615  0f28d0               movaps   xmm2, xmm0
0000000140cbd618  f30f5f5234           maxss    xmm2, dword ptr [rdx + 0x34]
0000000140cbd61d  0f28e0               movaps   xmm4, xmm0
0000000140cbd620  0f57c9               xorps    xmm1, xmm1
0000000140cbd623  0f28442430           movaps   xmm0, xmmword ptr [rsp + 0x30]
0000000140cbd628  f30f10c8             movss    xmm1, xmm0
0000000140cbd62c  f30f5dca             minss    xmm1, xmm2
0000000140cbd630  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbd635  f30f5fcc             maxss    xmm1, xmm4
0000000140cbd639  0f28642460           movaps   xmm4, xmmword ptr [rsp + 0x60]
0000000140cbd63e  0f294c2430           movaps   xmmword ptr [rsp + 0x30], xmm1
0000000140cbd643  e912faffff           jmp      0x140cbd05a
0000000140cbd648  4863422c             movsxd   rax, dword ptr [rdx + 0x2c]
0000000140cbd64c  f30f104230           movss    xmm0, dword ptr [rdx + 0x30]
0000000140cbd651  83f805               cmp      eax, 5
0000000140cbd654  0f8700faffff         ja       0x140cbd05a
0000000140cbd65a  8b8c8674f6cb00       mov      ecx, dword ptr [rsi + rax*4 + 0xcbf674]
0000000140cbd661  4803ce               add      rcx, rsi
0000000140cbd664  ffe1                 jmp      rcx
0000000140cbd666  0f288c2400010000     movaps   xmm1, xmmword ptr [rsp + 0x100]
0000000140cbd66e  f30f58c8             addss    xmm1, xmm0
0000000140cbd672  0f298c2400010000     movaps   xmmword ptr [rsp + 0x100], xmm1
0000000140cbd67a  e9d6f9ffff           jmp      0x140cbd055
0000000140cbd67f  0f288c2400010000     movaps   xmm1, xmmword ptr [rsp + 0x100]
0000000140cbd687  f30f59c8             mulss    xmm1, xmm0
0000000140cbd68b  0f298c2400010000     movaps   xmmword ptr [rsp + 0x100], xmm1
0000000140cbd693  e9bdf9ffff           jmp      0x140cbd055
0000000140cbd698  f30f11842400010000   movss    dword ptr [rsp + 0x100], xmm0
0000000140cbd6a1  e9b4f9ffff           jmp      0x140cbd05a
0000000140cbd6a6  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbd6ab  0f28d0               movaps   xmm2, xmm0
0000000140cbd6ae  f30f10842400010000   movss    xmm0, dword ptr [rsp + 0x100]
0000000140cbd6b7  f30f5dc2             minss    xmm0, xmm2
0000000140cbd6bb  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbd6c0  0f29842400010000     movaps   xmmword ptr [rsp + 0x100], xmm0
0000000140cbd6c8  e98df9ffff           jmp      0x140cbd05a
0000000140cbd6cd  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbd6d2  0f28d0               movaps   xmm2, xmm0
0000000140cbd6d5  f30f10842400010000   movss    xmm0, dword ptr [rsp + 0x100]
0000000140cbd6de  f30f5fc2             maxss    xmm0, xmm2
0000000140cbd6e2  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbd6e7  0f29842400010000     movaps   xmmword ptr [rsp + 0x100], xmm0
0000000140cbd6ef  e966f9ffff           jmp      0x140cbd05a
0000000140cbd6f4  0f28d0               movaps   xmm2, xmm0
0000000140cbd6f7  0f28e0               movaps   xmm4, xmm0
0000000140cbd6fa  f30f10842400010000   movss    xmm0, dword ptr [rsp + 0x100]
0000000140cbd703  f30f5f5234           maxss    xmm2, dword ptr [rdx + 0x34]
0000000140cbd708  0f28c8               movaps   xmm1, xmm0
0000000140cbd70b  f30f5dca             minss    xmm1, xmm2
0000000140cbd70f  f30f5fcc             maxss    xmm1, xmm4
0000000140cbd713  0f28c1               movaps   xmm0, xmm1
0000000140cbd716  0f29842400010000     movaps   xmmword ptr [rsp + 0x100], xmm0
0000000140cbd71e  e90bfaffff           jmp      0x140cbd12e
0000000140cbd723  4863422c             movsxd   rax, dword ptr [rdx + 0x2c]
0000000140cbd727  f30f104230           movss    xmm0, dword ptr [rdx + 0x30]
0000000140cbd72c  83f805               cmp      eax, 5
0000000140cbd72f  0f8725f9ffff         ja       0x140cbd05a
0000000140cbd735  8b8c868cf6cb00       mov      ecx, dword ptr [rsi + rax*4 + 0xcbf68c]
0000000140cbd73c  4803ce               add      rcx, rsi
0000000140cbd73f  ffe1                 jmp      rcx
0000000140cbd741  0f288c2410010000     movaps   xmm1, xmmword ptr [rsp + 0x110]
0000000140cbd749  f30f58c8             addss    xmm1, xmm0
0000000140cbd74d  0f298c2410010000     movaps   xmmword ptr [rsp + 0x110], xmm1
0000000140cbd755  e9fbf8ffff           jmp      0x140cbd055
0000000140cbd75a  0f288c2410010000     movaps   xmm1, xmmword ptr [rsp + 0x110]
0000000140cbd762  f30f59c8             mulss    xmm1, xmm0
0000000140cbd766  0f298c2410010000     movaps   xmmword ptr [rsp + 0x110], xmm1
0000000140cbd76e  e9e2f8ffff           jmp      0x140cbd055
0000000140cbd773  f30f11842410010000   movss    dword ptr [rsp + 0x110], xmm0
0000000140cbd77c  e9d9f8ffff           jmp      0x140cbd05a
0000000140cbd781  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbd786  0f28d0               movaps   xmm2, xmm0
0000000140cbd789  f30f10842410010000   movss    xmm0, dword ptr [rsp + 0x110]
0000000140cbd792  f30f5dc2             minss    xmm0, xmm2
0000000140cbd796  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbd79b  0f29842410010000     movaps   xmmword ptr [rsp + 0x110], xmm0
0000000140cbd7a3  e9b2f8ffff           jmp      0x140cbd05a
0000000140cbd7a8  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbd7ad  0f28d0               movaps   xmm2, xmm0
0000000140cbd7b0  f30f10842410010000   movss    xmm0, dword ptr [rsp + 0x110]
0000000140cbd7b9  f30f5fc2             maxss    xmm0, xmm2
0000000140cbd7bd  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbd7c2  0f29842410010000     movaps   xmmword ptr [rsp + 0x110], xmm0
0000000140cbd7ca  e98bf8ffff           jmp      0x140cbd05a
0000000140cbd7cf  0f28d0               movaps   xmm2, xmm0
0000000140cbd7d2  0f28e0               movaps   xmm4, xmm0
0000000140cbd7d5  f30f10842410010000   movss    xmm0, dword ptr [rsp + 0x110]
0000000140cbd7de  f30f5f5234           maxss    xmm2, dword ptr [rdx + 0x34]
0000000140cbd7e3  0f28c8               movaps   xmm1, xmm0
0000000140cbd7e6  f30f5dca             minss    xmm1, xmm2
0000000140cbd7ea  f30f5fcc             maxss    xmm1, xmm4
0000000140cbd7ee  0f28c1               movaps   xmm0, xmm1
0000000140cbd7f1  0f29842410010000     movaps   xmmword ptr [rsp + 0x110], xmm0
0000000140cbd7f9  e930f9ffff           jmp      0x140cbd12e
0000000140cbd7fe  4863422c             movsxd   rax, dword ptr [rdx + 0x2c]
0000000140cbd802  f30f104230           movss    xmm0, dword ptr [rdx + 0x30]
0000000140cbd807  83f805               cmp      eax, 5
0000000140cbd80a  0f874af8ffff         ja       0x140cbd05a
0000000140cbd810  8b8c86a4f6cb00       mov      ecx, dword ptr [rsi + rax*4 + 0xcbf6a4]
0000000140cbd817  4803ce               add      rcx, rsi
0000000140cbd81a  ffe1                 jmp      rcx
0000000140cbd81c  f30f58d0             addss    xmm2, xmm0
0000000140cbd820  0f29542440           movaps   xmmword ptr [rsp + 0x40], xmm2
0000000140cbd825  e930f8ffff           jmp      0x140cbd05a
0000000140cbd82a  f30f59d0             mulss    xmm2, xmm0
0000000140cbd82e  0f29542440           movaps   xmmword ptr [rsp + 0x40], xmm2
0000000140cbd833  e922f8ffff           jmp      0x140cbd05a
0000000140cbd838  0f28d0               movaps   xmm2, xmm0
0000000140cbd83b  0f29442440           movaps   xmmword ptr [rsp + 0x40], xmm0
0000000140cbd840  e915f8ffff           jmp      0x140cbd05a
0000000140cbd845  0f284c2440           movaps   xmm1, xmmword ptr [rsp + 0x40]
0000000140cbd84a  0f28d0               movaps   xmm2, xmm0
0000000140cbd84d  0f57c0               xorps    xmm0, xmm0
0000000140cbd850  f30f10c1             movss    xmm0, xmm1
0000000140cbd854  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbd859  f30f5dc2             minss    xmm0, xmm2
0000000140cbd85d  0f29442440           movaps   xmmword ptr [rsp + 0x40], xmm0
0000000140cbd862  0f28d0               movaps   xmm2, xmm0
0000000140cbd865  e9f0f7ffff           jmp      0x140cbd05a
0000000140cbd86a  0f284c2440           movaps   xmm1, xmmword ptr [rsp + 0x40]
0000000140cbd86f  0f28d0               movaps   xmm2, xmm0
0000000140cbd872  0f57c0               xorps    xmm0, xmm0
0000000140cbd875  f30f10c1             movss    xmm0, xmm1
0000000140cbd879  f30f5fc2             maxss    xmm0, xmm2
0000000140cbd87d  0f28d0               movaps   xmm2, xmm0
0000000140cbd880  0f29542440           movaps   xmmword ptr [rsp + 0x40], xmm2
0000000140cbd885  e9cbf7ffff           jmp      0x140cbd055
0000000140cbd88a  0f285c2450           movaps   xmm3, xmmword ptr [rsp + 0x50]
0000000140cbd88f  0f28d0               movaps   xmm2, xmm0
0000000140cbd892  f30f5f5234           maxss    xmm2, dword ptr [rdx + 0x34]
0000000140cbd897  0f28e0               movaps   xmm4, xmm0
0000000140cbd89a  0f57c9               xorps    xmm1, xmm1
0000000140cbd89d  0f28442440           movaps   xmm0, xmmword ptr [rsp + 0x40]
0000000140cbd8a2  f30f10c8             movss    xmm1, xmm0
0000000140cbd8a6  f30f5dca             minss    xmm1, xmm2
0000000140cbd8aa  f30f5fcc             maxss    xmm1, xmm4
0000000140cbd8ae  0f28642460           movaps   xmm4, xmmword ptr [rsp + 0x60]
0000000140cbd8b3  0f28d1               movaps   xmm2, xmm1
0000000140cbd8b6  0f29542440           movaps   xmmword ptr [rsp + 0x40], xmm2
0000000140cbd8bb  e995f7ffff           jmp      0x140cbd055
0000000140cbd8c0  4863422c             movsxd   rax, dword ptr [rdx + 0x2c]
0000000140cbd8c4  f30f104230           movss    xmm0, dword ptr [rdx + 0x30]
0000000140cbd8c9  83f805               cmp      eax, 5
0000000140cbd8cc  0f8788f7ffff         ja       0x140cbd05a
0000000140cbd8d2  8b8c86bcf6cb00       mov      ecx, dword ptr [rsi + rax*4 + 0xcbf6bc]
0000000140cbd8d9  4803ce               add      rcx, rsi
0000000140cbd8dc  ffe1                 jmp      rcx
0000000140cbd8de  0f28942420010000     movaps   xmm2, xmmword ptr [rsp + 0x120]
0000000140cbd8e6  f30f58d0             addss    xmm2, xmm0
0000000140cbd8ea  0f29942420010000     movaps   xmmword ptr [rsp + 0x120], xmm2
0000000140cbd8f2  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbd8f7  e95ef7ffff           jmp      0x140cbd05a
0000000140cbd8fc  0f288c2420010000     movaps   xmm1, xmmword ptr [rsp + 0x120]
0000000140cbd904  f30f59c8             mulss    xmm1, xmm0
0000000140cbd908  0f298c2420010000     movaps   xmmword ptr [rsp + 0x120], xmm1
0000000140cbd910  e940f7ffff           jmp      0x140cbd055
0000000140cbd915  f30f11842420010000   movss    dword ptr [rsp + 0x120], xmm0
0000000140cbd91e  e937f7ffff           jmp      0x140cbd05a
0000000140cbd923  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbd928  0f28d0               movaps   xmm2, xmm0
0000000140cbd92b  f30f10842420010000   movss    xmm0, dword ptr [rsp + 0x120]
0000000140cbd934  f30f5dc2             minss    xmm0, xmm2
0000000140cbd938  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbd93d  0f29842420010000     movaps   xmmword ptr [rsp + 0x120], xmm0
0000000140cbd945  e910f7ffff           jmp      0x140cbd05a
0000000140cbd94a  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbd94f  0f28d0               movaps   xmm2, xmm0
0000000140cbd952  f30f10842420010000   movss    xmm0, dword ptr [rsp + 0x120]
0000000140cbd95b  f30f5fc2             maxss    xmm0, xmm2
0000000140cbd95f  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbd964  0f29842420010000     movaps   xmmword ptr [rsp + 0x120], xmm0
0000000140cbd96c  e9e9f6ffff           jmp      0x140cbd05a
0000000140cbd971  0f28d0               movaps   xmm2, xmm0
0000000140cbd974  0f28e0               movaps   xmm4, xmm0
0000000140cbd977  f30f10842420010000   movss    xmm0, dword ptr [rsp + 0x120]
0000000140cbd980  f30f5f5234           maxss    xmm2, dword ptr [rdx + 0x34]
0000000140cbd985  0f28c8               movaps   xmm1, xmm0
0000000140cbd988  f30f5dca             minss    xmm1, xmm2
0000000140cbd98c  f30f5fcc             maxss    xmm1, xmm4
0000000140cbd990  0f28c1               movaps   xmm0, xmm1
0000000140cbd993  0f29842420010000     movaps   xmmword ptr [rsp + 0x120], xmm0
0000000140cbd99b  e98ef7ffff           jmp      0x140cbd12e
0000000140cbd9a0  4863422c             movsxd   rax, dword ptr [rdx + 0x2c]
0000000140cbd9a4  f30f104230           movss    xmm0, dword ptr [rdx + 0x30]
0000000140cbd9a9  83f805               cmp      eax, 5
0000000140cbd9ac  0f87a8f6ffff         ja       0x140cbd05a
0000000140cbd9b2  8b8c86d4f6cb00       mov      ecx, dword ptr [rsi + rax*4 + 0xcbf6d4]
0000000140cbd9b9  4803ce               add      rcx, rsi
0000000140cbd9bc  ffe1                 jmp      rcx
0000000140cbd9be  0f288c2450010000     movaps   xmm1, xmmword ptr [rsp + 0x150]
0000000140cbd9c6  f30f58c8             addss    xmm1, xmm0
0000000140cbd9ca  0f298c2450010000     movaps   xmmword ptr [rsp + 0x150], xmm1
0000000140cbd9d2  e97ef6ffff           jmp      0x140cbd055
0000000140cbd9d7  0f28942450010000     movaps   xmm2, xmmword ptr [rsp + 0x150]
0000000140cbd9df  f30f59d0             mulss    xmm2, xmm0
0000000140cbd9e3  0f29942450010000     movaps   xmmword ptr [rsp + 0x150], xmm2
0000000140cbd9eb  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbd9f0  e965f6ffff           jmp      0x140cbd05a
0000000140cbd9f5  f30f11842450010000   movss    dword ptr [rsp + 0x150], xmm0
0000000140cbd9fe  e957f6ffff           jmp      0x140cbd05a
0000000140cbda03  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbda08  0f28d0               movaps   xmm2, xmm0
0000000140cbda0b  f30f10842450010000   movss    xmm0, dword ptr [rsp + 0x150]
0000000140cbda14  f30f5dc2             minss    xmm0, xmm2
0000000140cbda18  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbda1d  0f29842450010000     movaps   xmmword ptr [rsp + 0x150], xmm0
0000000140cbda25  e930f6ffff           jmp      0x140cbd05a
0000000140cbda2a  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbda2f  0f28d0               movaps   xmm2, xmm0
0000000140cbda32  f30f10842450010000   movss    xmm0, dword ptr [rsp + 0x150]
0000000140cbda3b  f30f5fc2             maxss    xmm0, xmm2
0000000140cbda3f  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbda44  0f29842450010000     movaps   xmmword ptr [rsp + 0x150], xmm0
0000000140cbda4c  e909f6ffff           jmp      0x140cbd05a
0000000140cbda51  0f28d0               movaps   xmm2, xmm0
0000000140cbda54  0f28e0               movaps   xmm4, xmm0
0000000140cbda57  f30f10842450010000   movss    xmm0, dword ptr [rsp + 0x150]
0000000140cbda60  f30f5f5234           maxss    xmm2, dword ptr [rdx + 0x34]
0000000140cbda65  0f28c8               movaps   xmm1, xmm0
0000000140cbda68  f30f5dca             minss    xmm1, xmm2
0000000140cbda6c  f30f5fcc             maxss    xmm1, xmm4
0000000140cbda70  0f28c1               movaps   xmm0, xmm1
0000000140cbda73  0f29842450010000     movaps   xmmword ptr [rsp + 0x150], xmm0
0000000140cbda7b  e9aef6ffff           jmp      0x140cbd12e
0000000140cbda80  4863422c             movsxd   rax, dword ptr [rdx + 0x2c]
0000000140cbda84  f30f104230           movss    xmm0, dword ptr [rdx + 0x30]
0000000140cbda89  83f805               cmp      eax, 5
0000000140cbda8c  0f87c8f5ffff         ja       0x140cbd05a
0000000140cbda92  8b8c86ecf6cb00       mov      ecx, dword ptr [rsi + rax*4 + 0xcbf6ec]
0000000140cbda99  4803ce               add      rcx, rsi
0000000140cbda9c  ffe1                 jmp      rcx
0000000140cbda9e  0f288c2430010000     movaps   xmm1, xmmword ptr [rsp + 0x130]
0000000140cbdaa6  f30f58c8             addss    xmm1, xmm0
0000000140cbdaaa  0f298c2430010000     movaps   xmmword ptr [rsp + 0x130], xmm1
0000000140cbdab2  e99ef5ffff           jmp      0x140cbd055
0000000140cbdab7  0f28942430010000     movaps   xmm2, xmmword ptr [rsp + 0x130]
0000000140cbdabf  f30f59d0             mulss    xmm2, xmm0
0000000140cbdac3  0f29942430010000     movaps   xmmword ptr [rsp + 0x130], xmm2
0000000140cbdacb  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbdad0  e985f5ffff           jmp      0x140cbd05a
0000000140cbdad5  f30f11842430010000   movss    dword ptr [rsp + 0x130], xmm0
0000000140cbdade  e977f5ffff           jmp      0x140cbd05a
0000000140cbdae3  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbdae8  0f28d0               movaps   xmm2, xmm0
0000000140cbdaeb  f30f10842430010000   movss    xmm0, dword ptr [rsp + 0x130]
0000000140cbdaf4  f30f5dc2             minss    xmm0, xmm2
0000000140cbdaf8  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbdafd  0f29842430010000     movaps   xmmword ptr [rsp + 0x130], xmm0
0000000140cbdb05  e950f5ffff           jmp      0x140cbd05a
0000000140cbdb0a  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbdb0f  0f28d0               movaps   xmm2, xmm0
0000000140cbdb12  f30f10842430010000   movss    xmm0, dword ptr [rsp + 0x130]
0000000140cbdb1b  f30f5fc2             maxss    xmm0, xmm2
0000000140cbdb1f  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbdb24  0f29842430010000     movaps   xmmword ptr [rsp + 0x130], xmm0
0000000140cbdb2c  e929f5ffff           jmp      0x140cbd05a
0000000140cbdb31  0f28d0               movaps   xmm2, xmm0
0000000140cbdb34  0f28e0               movaps   xmm4, xmm0
0000000140cbdb37  f30f10842430010000   movss    xmm0, dword ptr [rsp + 0x130]
0000000140cbdb40  f30f5f5234           maxss    xmm2, dword ptr [rdx + 0x34]
0000000140cbdb45  0f28c8               movaps   xmm1, xmm0
0000000140cbdb48  f30f5dca             minss    xmm1, xmm2
0000000140cbdb4c  f30f5fcc             maxss    xmm1, xmm4
0000000140cbdb50  0f28c1               movaps   xmm0, xmm1
0000000140cbdb53  0f29842430010000     movaps   xmmword ptr [rsp + 0x130], xmm0
0000000140cbdb5b  e9cef5ffff           jmp      0x140cbd12e
0000000140cbdb60  4863422c             movsxd   rax, dword ptr [rdx + 0x2c]
0000000140cbdb64  f30f104230           movss    xmm0, dword ptr [rdx + 0x30]
0000000140cbdb69  83f805               cmp      eax, 5
0000000140cbdb6c  0f87e8f4ffff         ja       0x140cbd05a
0000000140cbdb72  8b8c8604f7cb00       mov      ecx, dword ptr [rsi + rax*4 + 0xcbf704]
0000000140cbdb79  4803ce               add      rcx, rsi
0000000140cbdb7c  ffe1                 jmp      rcx
0000000140cbdb7e  0f288c2480000000     movaps   xmm1, xmmword ptr [rsp + 0x80]
0000000140cbdb86  f30f58c8             addss    xmm1, xmm0
0000000140cbdb8a  0f298c2480000000     movaps   xmmword ptr [rsp + 0x80], xmm1
0000000140cbdb92  e9bef4ffff           jmp      0x140cbd055
0000000140cbdb97  0f28942480000000     movaps   xmm2, xmmword ptr [rsp + 0x80]
0000000140cbdb9f  f30f59d0             mulss    xmm2, xmm0
0000000140cbdba3  0f29942480000000     movaps   xmmword ptr [rsp + 0x80], xmm2
0000000140cbdbab  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbdbb0  e9a5f4ffff           jmp      0x140cbd05a
0000000140cbdbb5  f30f11842480000000   movss    dword ptr [rsp + 0x80], xmm0
0000000140cbdbbe  e997f4ffff           jmp      0x140cbd05a
0000000140cbdbc3  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbdbc8  0f28d0               movaps   xmm2, xmm0
0000000140cbdbcb  f30f10842480000000   movss    xmm0, dword ptr [rsp + 0x80]
0000000140cbdbd4  f30f5dc2             minss    xmm0, xmm2
0000000140cbdbd8  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbdbdd  0f29842480000000     movaps   xmmword ptr [rsp + 0x80], xmm0
0000000140cbdbe5  e970f4ffff           jmp      0x140cbd05a
0000000140cbdbea  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbdbef  0f28d0               movaps   xmm2, xmm0
0000000140cbdbf2  f30f10842480000000   movss    xmm0, dword ptr [rsp + 0x80]
0000000140cbdbfb  f30f5fc2             maxss    xmm0, xmm2
0000000140cbdbff  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbdc04  0f29842480000000     movaps   xmmword ptr [rsp + 0x80], xmm0
0000000140cbdc0c  e949f4ffff           jmp      0x140cbd05a
0000000140cbdc11  0f28d0               movaps   xmm2, xmm0
0000000140cbdc14  0f28e0               movaps   xmm4, xmm0
0000000140cbdc17  f30f10842480000000   movss    xmm0, dword ptr [rsp + 0x80]
0000000140cbdc20  f30f5f5234           maxss    xmm2, dword ptr [rdx + 0x34]
0000000140cbdc25  0f28c8               movaps   xmm1, xmm0
0000000140cbdc28  f30f5dca             minss    xmm1, xmm2
0000000140cbdc2c  f30f5fcc             maxss    xmm1, xmm4
0000000140cbdc30  0f28c1               movaps   xmm0, xmm1
0000000140cbdc33  0f29842480000000     movaps   xmmword ptr [rsp + 0x80], xmm0
0000000140cbdc3b  e9eef4ffff           jmp      0x140cbd12e
0000000140cbdc40  4863422c             movsxd   rax, dword ptr [rdx + 0x2c]
0000000140cbdc44  f30f104230           movss    xmm0, dword ptr [rdx + 0x30]
0000000140cbdc49  83f805               cmp      eax, 5
0000000140cbdc4c  0f8708f4ffff         ja       0x140cbd05a
0000000140cbdc52  8b8c861cf7cb00       mov      ecx, dword ptr [rsi + rax*4 + 0xcbf71c]
0000000140cbdc59  4803ce               add      rcx, rsi
0000000140cbdc5c  ffe1                 jmp      rcx
0000000140cbdc5e  0f288c2490000000     movaps   xmm1, xmmword ptr [rsp + 0x90]
0000000140cbdc66  f30f58c8             addss    xmm1, xmm0
0000000140cbdc6a  0f298c2490000000     movaps   xmmword ptr [rsp + 0x90], xmm1
0000000140cbdc72  e9def3ffff           jmp      0x140cbd055
0000000140cbdc77  0f28942490000000     movaps   xmm2, xmmword ptr [rsp + 0x90]
0000000140cbdc7f  f30f59d0             mulss    xmm2, xmm0
0000000140cbdc83  0f29942490000000     movaps   xmmword ptr [rsp + 0x90], xmm2
0000000140cbdc8b  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbdc90  e9c5f3ffff           jmp      0x140cbd05a
0000000140cbdc95  f30f11842490000000   movss    dword ptr [rsp + 0x90], xmm0
0000000140cbdc9e  e9b7f3ffff           jmp      0x140cbd05a
0000000140cbdca3  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbdca8  0f28d0               movaps   xmm2, xmm0
0000000140cbdcab  f30f10842490000000   movss    xmm0, dword ptr [rsp + 0x90]
0000000140cbdcb4  f30f5dc2             minss    xmm0, xmm2
0000000140cbdcb8  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbdcbd  0f29842490000000     movaps   xmmword ptr [rsp + 0x90], xmm0
0000000140cbdcc5  e990f3ffff           jmp      0x140cbd05a
0000000140cbdcca  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbdccf  0f28d0               movaps   xmm2, xmm0
0000000140cbdcd2  f30f10842490000000   movss    xmm0, dword ptr [rsp + 0x90]
0000000140cbdcdb  f30f5fc2             maxss    xmm0, xmm2
0000000140cbdcdf  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbdce4  0f29842490000000     movaps   xmmword ptr [rsp + 0x90], xmm0
0000000140cbdcec  e969f3ffff           jmp      0x140cbd05a
0000000140cbdcf1  0f28d0               movaps   xmm2, xmm0
0000000140cbdcf4  0f28e0               movaps   xmm4, xmm0
0000000140cbdcf7  f30f10842490000000   movss    xmm0, dword ptr [rsp + 0x90]
0000000140cbdd00  f30f5f5234           maxss    xmm2, dword ptr [rdx + 0x34]
0000000140cbdd05  0f28c8               movaps   xmm1, xmm0
0000000140cbdd08  f30f5dca             minss    xmm1, xmm2
0000000140cbdd0c  f30f5fcc             maxss    xmm1, xmm4
0000000140cbdd10  0f28c1               movaps   xmm0, xmm1
0000000140cbdd13  0f29842490000000     movaps   xmmword ptr [rsp + 0x90], xmm0
0000000140cbdd1b  e90ef4ffff           jmp      0x140cbd12e
0000000140cbdd20  4863422c             movsxd   rax, dword ptr [rdx + 0x2c]
0000000140cbdd24  f30f104230           movss    xmm0, dword ptr [rdx + 0x30]
0000000140cbdd29  83f805               cmp      eax, 5
0000000140cbdd2c  0f8728f3ffff         ja       0x140cbd05a
0000000140cbdd32  8b8c8634f7cb00       mov      ecx, dword ptr [rsi + rax*4 + 0xcbf734]
0000000140cbdd39  4803ce               add      rcx, rsi
0000000140cbdd3c  ffe1                 jmp      rcx
0000000140cbdd3e  0f288c2460010000     movaps   xmm1, xmmword ptr [rsp + 0x160]
0000000140cbdd46  f30f58c8             addss    xmm1, xmm0
0000000140cbdd4a  0f298c2460010000     movaps   xmmword ptr [rsp + 0x160], xmm1
0000000140cbdd52  e9fef2ffff           jmp      0x140cbd055
0000000140cbdd57  0f28942460010000     movaps   xmm2, xmmword ptr [rsp + 0x160]
0000000140cbdd5f  f30f59d0             mulss    xmm2, xmm0
0000000140cbdd63  0f29942460010000     movaps   xmmword ptr [rsp + 0x160], xmm2
0000000140cbdd6b  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbdd70  e9e5f2ffff           jmp      0x140cbd05a
0000000140cbdd75  f30f11842460010000   movss    dword ptr [rsp + 0x160], xmm0
0000000140cbdd7e  e9d7f2ffff           jmp      0x140cbd05a
0000000140cbdd83  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbdd88  0f28d0               movaps   xmm2, xmm0
0000000140cbdd8b  f30f10842460010000   movss    xmm0, dword ptr [rsp + 0x160]
0000000140cbdd94  f30f5dc2             minss    xmm0, xmm2
0000000140cbdd98  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbdd9d  0f29842460010000     movaps   xmmword ptr [rsp + 0x160], xmm0
0000000140cbdda5  e9b0f2ffff           jmp      0x140cbd05a
0000000140cbddaa  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbddaf  0f28d0               movaps   xmm2, xmm0
0000000140cbddb2  f30f10842460010000   movss    xmm0, dword ptr [rsp + 0x160]
0000000140cbddbb  f30f5fc2             maxss    xmm0, xmm2
0000000140cbddbf  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbddc4  0f29842460010000     movaps   xmmword ptr [rsp + 0x160], xmm0
0000000140cbddcc  e989f2ffff           jmp      0x140cbd05a
0000000140cbddd1  0f28d0               movaps   xmm2, xmm0
0000000140cbddd4  0f28e0               movaps   xmm4, xmm0
0000000140cbddd7  f30f10842460010000   movss    xmm0, dword ptr [rsp + 0x160]
0000000140cbdde0  f30f5f5234           maxss    xmm2, dword ptr [rdx + 0x34]
0000000140cbdde5  0f28c8               movaps   xmm1, xmm0
0000000140cbdde8  f30f5dca             minss    xmm1, xmm2
0000000140cbddec  f30f5fcc             maxss    xmm1, xmm4
0000000140cbddf0  0f28c1               movaps   xmm0, xmm1
0000000140cbddf3  0f29842460010000     movaps   xmmword ptr [rsp + 0x160], xmm0
0000000140cbddfb  e92ef3ffff           jmp      0x140cbd12e
0000000140cbde00  4863422c             movsxd   rax, dword ptr [rdx + 0x2c]
0000000140cbde04  f30f104230           movss    xmm0, dword ptr [rdx + 0x30]
0000000140cbde09  83f805               cmp      eax, 5
0000000140cbde0c  0f8748f2ffff         ja       0x140cbd05a
0000000140cbde12  8b8c864cf7cb00       mov      ecx, dword ptr [rsi + rax*4 + 0xcbf74c]
0000000140cbde19  4803ce               add      rcx, rsi
0000000140cbde1c  ffe1                 jmp      rcx
0000000140cbde1e  0f288c2470010000     movaps   xmm1, xmmword ptr [rsp + 0x170]
0000000140cbde26  f30f58c8             addss    xmm1, xmm0
0000000140cbde2a  0f298c2470010000     movaps   xmmword ptr [rsp + 0x170], xmm1
0000000140cbde32  e91ef2ffff           jmp      0x140cbd055
0000000140cbde37  0f28942470010000     movaps   xmm2, xmmword ptr [rsp + 0x170]
0000000140cbde3f  f30f59d0             mulss    xmm2, xmm0
0000000140cbde43  0f29942470010000     movaps   xmmword ptr [rsp + 0x170], xmm2
0000000140cbde4b  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbde50  e905f2ffff           jmp      0x140cbd05a
0000000140cbde55  f30f11842470010000   movss    dword ptr [rsp + 0x170], xmm0
0000000140cbde5e  e9f7f1ffff           jmp      0x140cbd05a
0000000140cbde63  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbde68  0f28d0               movaps   xmm2, xmm0
0000000140cbde6b  f30f10842470010000   movss    xmm0, dword ptr [rsp + 0x170]
0000000140cbde74  f30f5dc2             minss    xmm0, xmm2
0000000140cbde78  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbde7d  0f29842470010000     movaps   xmmword ptr [rsp + 0x170], xmm0
0000000140cbde85  e9d0f1ffff           jmp      0x140cbd05a
0000000140cbde8a  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbde8f  0f28d0               movaps   xmm2, xmm0
0000000140cbde92  f30f10842470010000   movss    xmm0, dword ptr [rsp + 0x170]
0000000140cbde9b  f30f5fc2             maxss    xmm0, xmm2
0000000140cbde9f  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbdea4  0f29842470010000     movaps   xmmword ptr [rsp + 0x170], xmm0
0000000140cbdeac  e9a9f1ffff           jmp      0x140cbd05a
0000000140cbdeb1  0f28d0               movaps   xmm2, xmm0
0000000140cbdeb4  0f28e0               movaps   xmm4, xmm0
0000000140cbdeb7  f30f10842470010000   movss    xmm0, dword ptr [rsp + 0x170]
0000000140cbdec0  f30f5f5234           maxss    xmm2, dword ptr [rdx + 0x34]
0000000140cbdec5  0f28c8               movaps   xmm1, xmm0
0000000140cbdec8  f30f5dca             minss    xmm1, xmm2
0000000140cbdecc  f30f5fcc             maxss    xmm1, xmm4
0000000140cbded0  0f28c1               movaps   xmm0, xmm1
0000000140cbded3  0f29842470010000     movaps   xmmword ptr [rsp + 0x170], xmm0
0000000140cbdedb  e94ef2ffff           jmp      0x140cbd12e
0000000140cbdee0  4863422c             movsxd   rax, dword ptr [rdx + 0x2c]
0000000140cbdee4  f30f104230           movss    xmm0, dword ptr [rdx + 0x30]
0000000140cbdee9  83f805               cmp      eax, 5
0000000140cbdeec  0f8768f1ffff         ja       0x140cbd05a
0000000140cbdef2  8b8c8664f7cb00       mov      ecx, dword ptr [rsi + rax*4 + 0xcbf764]
0000000140cbdef9  4803ce               add      rcx, rsi
0000000140cbdefc  ffe1                 jmp      rcx
0000000140cbdefe  0f288c2480010000     movaps   xmm1, xmmword ptr [rsp + 0x180]
0000000140cbdf06  f30f58c8             addss    xmm1, xmm0
0000000140cbdf0a  0f298c2480010000     movaps   xmmword ptr [rsp + 0x180], xmm1
0000000140cbdf12  e93ef1ffff           jmp      0x140cbd055
0000000140cbdf17  0f28942480010000     movaps   xmm2, xmmword ptr [rsp + 0x180]
0000000140cbdf1f  f30f59d0             mulss    xmm2, xmm0
0000000140cbdf23  0f29942480010000     movaps   xmmword ptr [rsp + 0x180], xmm2
0000000140cbdf2b  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbdf30  e925f1ffff           jmp      0x140cbd05a
0000000140cbdf35  f30f11842480010000   movss    dword ptr [rsp + 0x180], xmm0
0000000140cbdf3e  e917f1ffff           jmp      0x140cbd05a
0000000140cbdf43  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbdf48  0f28d0               movaps   xmm2, xmm0
0000000140cbdf4b  f30f10842480010000   movss    xmm0, dword ptr [rsp + 0x180]
0000000140cbdf54  f30f5dc2             minss    xmm0, xmm2
0000000140cbdf58  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbdf5d  0f29842480010000     movaps   xmmword ptr [rsp + 0x180], xmm0
0000000140cbdf65  e9f0f0ffff           jmp      0x140cbd05a
0000000140cbdf6a  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbdf6f  0f28d0               movaps   xmm2, xmm0
0000000140cbdf72  f30f10842480010000   movss    xmm0, dword ptr [rsp + 0x180]
0000000140cbdf7b  f30f5fc2             maxss    xmm0, xmm2
0000000140cbdf7f  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbdf84  0f29842480010000     movaps   xmmword ptr [rsp + 0x180], xmm0
0000000140cbdf8c  e9c9f0ffff           jmp      0x140cbd05a
0000000140cbdf91  0f28d0               movaps   xmm2, xmm0
0000000140cbdf94  0f28e0               movaps   xmm4, xmm0
0000000140cbdf97  f30f10842480010000   movss    xmm0, dword ptr [rsp + 0x180]
0000000140cbdfa0  f30f5f5234           maxss    xmm2, dword ptr [rdx + 0x34]
0000000140cbdfa5  0f28c8               movaps   xmm1, xmm0
0000000140cbdfa8  f30f5dca             minss    xmm1, xmm2
0000000140cbdfac  f30f5fcc             maxss    xmm1, xmm4
0000000140cbdfb0  0f28c1               movaps   xmm0, xmm1
0000000140cbdfb3  0f29842480010000     movaps   xmmword ptr [rsp + 0x180], xmm0
0000000140cbdfbb  e96ef1ffff           jmp      0x140cbd12e
0000000140cbdfc0  4863422c             movsxd   rax, dword ptr [rdx + 0x2c]
0000000140cbdfc4  f30f104230           movss    xmm0, dword ptr [rdx + 0x30]
0000000140cbdfc9  83f805               cmp      eax, 5
0000000140cbdfcc  0f8788f0ffff         ja       0x140cbd05a
0000000140cbdfd2  8b8c867cf7cb00       mov      ecx, dword ptr [rsi + rax*4 + 0xcbf77c]
0000000140cbdfd9  4803ce               add      rcx, rsi
0000000140cbdfdc  ffe1                 jmp      rcx
0000000140cbdfde  0f288c2490010000     movaps   xmm1, xmmword ptr [rsp + 0x190]
0000000140cbdfe6  f30f58c8             addss    xmm1, xmm0
0000000140cbdfea  0f298c2490010000     movaps   xmmword ptr [rsp + 0x190], xmm1
0000000140cbdff2  e95ef0ffff           jmp      0x140cbd055
0000000140cbdff7  0f28942490010000     movaps   xmm2, xmmword ptr [rsp + 0x190]
0000000140cbdfff  f30f59d0             mulss    xmm2, xmm0
0000000140cbe003  0f29942490010000     movaps   xmmword ptr [rsp + 0x190], xmm2
0000000140cbe00b  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbe010  e945f0ffff           jmp      0x140cbd05a
0000000140cbe015  f30f11842490010000   movss    dword ptr [rsp + 0x190], xmm0
0000000140cbe01e  e937f0ffff           jmp      0x140cbd05a
0000000140cbe023  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbe028  0f28d0               movaps   xmm2, xmm0
0000000140cbe02b  f30f10842490010000   movss    xmm0, dword ptr [rsp + 0x190]
0000000140cbe034  f30f5dc2             minss    xmm0, xmm2
0000000140cbe038  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbe03d  0f29842490010000     movaps   xmmword ptr [rsp + 0x190], xmm0
0000000140cbe045  e910f0ffff           jmp      0x140cbd05a
0000000140cbe04a  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbe04f  0f28d0               movaps   xmm2, xmm0
0000000140cbe052  f30f10842490010000   movss    xmm0, dword ptr [rsp + 0x190]
0000000140cbe05b  f30f5fc2             maxss    xmm0, xmm2
0000000140cbe05f  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbe064  0f29842490010000     movaps   xmmword ptr [rsp + 0x190], xmm0
0000000140cbe06c  e9e9efffff           jmp      0x140cbd05a
0000000140cbe071  0f28d0               movaps   xmm2, xmm0
0000000140cbe074  0f28e0               movaps   xmm4, xmm0
0000000140cbe077  f30f10842490010000   movss    xmm0, dword ptr [rsp + 0x190]
0000000140cbe080  f30f5f5234           maxss    xmm2, dword ptr [rdx + 0x34]
0000000140cbe085  0f28c8               movaps   xmm1, xmm0
0000000140cbe088  f30f5dca             minss    xmm1, xmm2
0000000140cbe08c  f30f5fcc             maxss    xmm1, xmm4
0000000140cbe090  0f28c1               movaps   xmm0, xmm1
0000000140cbe093  0f29842490010000     movaps   xmmword ptr [rsp + 0x190], xmm0
0000000140cbe09b  e98ef0ffff           jmp      0x140cbd12e
0000000140cbe0a0  4863422c             movsxd   rax, dword ptr [rdx + 0x2c]
0000000140cbe0a4  f30f104230           movss    xmm0, dword ptr [rdx + 0x30]
0000000140cbe0a9  83f805               cmp      eax, 5
0000000140cbe0ac  0f87a8efffff         ja       0x140cbd05a
0000000140cbe0b2  8b8c8694f7cb00       mov      ecx, dword ptr [rsi + rax*4 + 0xcbf794]
0000000140cbe0b9  4803ce               add      rcx, rsi
0000000140cbe0bc  ffe1                 jmp      rcx
0000000140cbe0be  0f288c24a0010000     movaps   xmm1, xmmword ptr [rsp + 0x1a0]
0000000140cbe0c6  f30f58c8             addss    xmm1, xmm0
0000000140cbe0ca  0f298c24a0010000     movaps   xmmword ptr [rsp + 0x1a0], xmm1
0000000140cbe0d2  e97eefffff           jmp      0x140cbd055
0000000140cbe0d7  0f289424a0010000     movaps   xmm2, xmmword ptr [rsp + 0x1a0]
0000000140cbe0df  f30f59d0             mulss    xmm2, xmm0
0000000140cbe0e3  0f299424a0010000     movaps   xmmword ptr [rsp + 0x1a0], xmm2
0000000140cbe0eb  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbe0f0  e965efffff           jmp      0x140cbd05a
0000000140cbe0f5  f30f118424a0010000   movss    dword ptr [rsp + 0x1a0], xmm0
0000000140cbe0fe  e957efffff           jmp      0x140cbd05a
0000000140cbe103  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbe108  0f28d0               movaps   xmm2, xmm0
0000000140cbe10b  f30f108424a0010000   movss    xmm0, dword ptr [rsp + 0x1a0]
0000000140cbe114  f30f5dc2             minss    xmm0, xmm2
0000000140cbe118  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbe11d  0f298424a0010000     movaps   xmmword ptr [rsp + 0x1a0], xmm0
0000000140cbe125  e930efffff           jmp      0x140cbd05a
0000000140cbe12a  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbe12f  0f28d0               movaps   xmm2, xmm0
0000000140cbe132  f30f108424a0010000   movss    xmm0, dword ptr [rsp + 0x1a0]
0000000140cbe13b  f30f5fc2             maxss    xmm0, xmm2
0000000140cbe13f  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbe144  0f298424a0010000     movaps   xmmword ptr [rsp + 0x1a0], xmm0
0000000140cbe14c  e909efffff           jmp      0x140cbd05a
0000000140cbe151  0f28d0               movaps   xmm2, xmm0
0000000140cbe154  0f28e0               movaps   xmm4, xmm0
0000000140cbe157  f30f108424a0010000   movss    xmm0, dword ptr [rsp + 0x1a0]
0000000140cbe160  f30f5f5234           maxss    xmm2, dword ptr [rdx + 0x34]
0000000140cbe165  0f28c8               movaps   xmm1, xmm0
0000000140cbe168  f30f5dca             minss    xmm1, xmm2
0000000140cbe16c  f30f5fcc             maxss    xmm1, xmm4
0000000140cbe170  0f28c1               movaps   xmm0, xmm1
0000000140cbe173  0f298424a0010000     movaps   xmmword ptr [rsp + 0x1a0], xmm0
0000000140cbe17b  e9aeefffff           jmp      0x140cbd12e
0000000140cbe180  4863422c             movsxd   rax, dword ptr [rdx + 0x2c]
0000000140cbe184  f30f104230           movss    xmm0, dword ptr [rdx + 0x30]
0000000140cbe189  83f805               cmp      eax, 5
0000000140cbe18c  0f87c8eeffff         ja       0x140cbd05a
0000000140cbe192  8b8c86acf7cb00       mov      ecx, dword ptr [rsi + rax*4 + 0xcbf7ac]
0000000140cbe199  4803ce               add      rcx, rsi
0000000140cbe19c  ffe1                 jmp      rcx
0000000140cbe19e  0f288c24b0010000     movaps   xmm1, xmmword ptr [rsp + 0x1b0]
0000000140cbe1a6  f30f58c8             addss    xmm1, xmm0
0000000140cbe1aa  0f298c24b0010000     movaps   xmmword ptr [rsp + 0x1b0], xmm1
0000000140cbe1b2  e99eeeffff           jmp      0x140cbd055
0000000140cbe1b7  0f289424b0010000     movaps   xmm2, xmmword ptr [rsp + 0x1b0]
0000000140cbe1bf  f30f59d0             mulss    xmm2, xmm0
0000000140cbe1c3  0f299424b0010000     movaps   xmmword ptr [rsp + 0x1b0], xmm2
0000000140cbe1cb  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbe1d0  e985eeffff           jmp      0x140cbd05a
0000000140cbe1d5  f30f118424b0010000   movss    dword ptr [rsp + 0x1b0], xmm0
0000000140cbe1de  e977eeffff           jmp      0x140cbd05a
0000000140cbe1e3  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbe1e8  0f28d0               movaps   xmm2, xmm0
0000000140cbe1eb  f30f108424b0010000   movss    xmm0, dword ptr [rsp + 0x1b0]
0000000140cbe1f4  f30f5dc2             minss    xmm0, xmm2
0000000140cbe1f8  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbe1fd  0f298424b0010000     movaps   xmmword ptr [rsp + 0x1b0], xmm0
0000000140cbe205  e950eeffff           jmp      0x140cbd05a
0000000140cbe20a  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbe20f  0f28d0               movaps   xmm2, xmm0
0000000140cbe212  f30f108424b0010000   movss    xmm0, dword ptr [rsp + 0x1b0]
0000000140cbe21b  f30f5fc2             maxss    xmm0, xmm2
0000000140cbe21f  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbe224  0f298424b0010000     movaps   xmmword ptr [rsp + 0x1b0], xmm0
0000000140cbe22c  e929eeffff           jmp      0x140cbd05a
0000000140cbe231  0f28d0               movaps   xmm2, xmm0
0000000140cbe234  0f28e0               movaps   xmm4, xmm0
0000000140cbe237  f30f108424b0010000   movss    xmm0, dword ptr [rsp + 0x1b0]
0000000140cbe240  f30f5f5234           maxss    xmm2, dword ptr [rdx + 0x34]
0000000140cbe245  0f28c8               movaps   xmm1, xmm0
0000000140cbe248  f30f5dca             minss    xmm1, xmm2
0000000140cbe24c  f30f5fcc             maxss    xmm1, xmm4
0000000140cbe250  0f28c1               movaps   xmm0, xmm1
0000000140cbe253  0f298424b0010000     movaps   xmmword ptr [rsp + 0x1b0], xmm0
0000000140cbe25b  e9ceeeffff           jmp      0x140cbd12e
0000000140cbe260  4863422c             movsxd   rax, dword ptr [rdx + 0x2c]
0000000140cbe264  f30f104a30           movss    xmm1, dword ptr [rdx + 0x30]
0000000140cbe269  83f805               cmp      eax, 5
0000000140cbe26c  7715                 ja       0x140cbe283
0000000140cbe26e  8b8c86c4f7cb00       mov      ecx, dword ptr [rsi + rax*4 + 0xcbf7c4]
0000000140cbe275  4803ce               add      rcx, rsi
0000000140cbe278  ffe1                 jmp      rcx
0000000140cbe27a  f30f58c1             addss    xmm0, xmm1
0000000140cbe27e  0f29442420           movaps   xmmword ptr [rsp + 0x20], xmm0
0000000140cbe283  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbe288  e9d2edffff           jmp      0x140cbd05f
0000000140cbe28d  f30f59c1             mulss    xmm0, xmm1
0000000140cbe291  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbe296  0f29442420           movaps   xmmword ptr [rsp + 0x20], xmm0
0000000140cbe29b  e9bfedffff           jmp      0x140cbd05f
0000000140cbe2a0  0f28c1               movaps   xmm0, xmm1
0000000140cbe2a3  0f294c2420           movaps   xmmword ptr [rsp + 0x20], xmm1
0000000140cbe2a8  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbe2ad  e9adedffff           jmp      0x140cbd05f
0000000140cbe2b2  0f57d2               xorps    xmm2, xmm2
0000000140cbe2b5  f30f10d0             movss    xmm2, xmm0
0000000140cbe2b9  0f28c1               movaps   xmm0, xmm1
0000000140cbe2bc  0f28ca               movaps   xmm1, xmm2
0000000140cbe2bf  0f29542420           movaps   xmmword ptr [rsp + 0x20], xmm2
0000000140cbe2c4  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbe2c9  f30f5dc8             minss    xmm1, xmm0
0000000140cbe2cd  0f294c2420           movaps   xmmword ptr [rsp + 0x20], xmm1
0000000140cbe2d2  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbe2d7  e97eedffff           jmp      0x140cbd05a
0000000140cbe2dc  0f57d2               xorps    xmm2, xmm2
0000000140cbe2df  f30f10d0             movss    xmm2, xmm0
0000000140cbe2e3  0f28c1               movaps   xmm0, xmm1
0000000140cbe2e6  f30f5fd1             maxss    xmm2, xmm1
0000000140cbe2ea  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbe2ef  0f28c2               movaps   xmm0, xmm2
0000000140cbe2f2  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbe2f7  0f29442420           movaps   xmmword ptr [rsp + 0x20], xmm0
0000000140cbe2fc  e95eedffff           jmp      0x140cbd05f
0000000140cbe301  0f285c2450           movaps   xmm3, xmmword ptr [rsp + 0x50]
0000000140cbe306  0f28c1               movaps   xmm0, xmm1
0000000140cbe309  0f28d0               movaps   xmm2, xmm0
0000000140cbe30c  0f28e0               movaps   xmm4, xmm0
0000000140cbe30f  f30f10442420         movss    xmm0, dword ptr [rsp + 0x20]
0000000140cbe315  f30f5f5234           maxss    xmm2, dword ptr [rdx + 0x34]
0000000140cbe31a  0f28c8               movaps   xmm1, xmm0
0000000140cbe31d  f30f5dca             minss    xmm1, xmm2
0000000140cbe321  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbe326  f30f5fcc             maxss    xmm1, xmm4
0000000140cbe32a  0f28642460           movaps   xmm4, xmmword ptr [rsp + 0x60]
0000000140cbe32f  0f28c1               movaps   xmm0, xmm1
0000000140cbe332  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbe337  0f29442420           movaps   xmmword ptr [rsp + 0x20], xmm0
0000000140cbe33c  e91eedffff           jmp      0x140cbd05f
0000000140cbe341  4863422c             movsxd   rax, dword ptr [rdx + 0x2c]
0000000140cbe345  f30f104230           movss    xmm0, dword ptr [rdx + 0x30]
0000000140cbe34a  83f805               cmp      eax, 5
0000000140cbe34d  0f8707edffff         ja       0x140cbd05a
0000000140cbe353  8b8c86dcf7cb00       mov      ecx, dword ptr [rsi + rax*4 + 0xcbf7dc]
0000000140cbe35a  4803ce               add      rcx, rsi
0000000140cbe35d  ffe1                 jmp      rcx
0000000140cbe35f  0f284c2470           movaps   xmm1, xmmword ptr [rsp + 0x70]
0000000140cbe364  f30f58c8             addss    xmm1, xmm0
0000000140cbe368  0f294c2470           movaps   xmmword ptr [rsp + 0x70], xmm1
0000000140cbe36d  e9e3ecffff           jmp      0x140cbd055
0000000140cbe372  0f28542470           movaps   xmm2, xmmword ptr [rsp + 0x70]
0000000140cbe377  f30f59d0             mulss    xmm2, xmm0
0000000140cbe37b  0f29542470           movaps   xmmword ptr [rsp + 0x70], xmm2
0000000140cbe380  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbe385  e9d0ecffff           jmp      0x140cbd05a
0000000140cbe38a  f30f11442470         movss    dword ptr [rsp + 0x70], xmm0
0000000140cbe390  e9c5ecffff           jmp      0x140cbd05a
0000000140cbe395  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbe39a  0f28d0               movaps   xmm2, xmm0
0000000140cbe39d  f30f10442470         movss    xmm0, dword ptr [rsp + 0x70]
0000000140cbe3a3  f30f5dc2             minss    xmm0, xmm2
0000000140cbe3a7  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbe3ac  0f29442470           movaps   xmmword ptr [rsp + 0x70], xmm0
0000000140cbe3b1  e9a4ecffff           jmp      0x140cbd05a
0000000140cbe3b6  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbe3bb  0f28d0               movaps   xmm2, xmm0
0000000140cbe3be  f30f10442470         movss    xmm0, dword ptr [rsp + 0x70]
0000000140cbe3c4  f30f5fc2             maxss    xmm0, xmm2
0000000140cbe3c8  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbe3cd  0f29442470           movaps   xmmword ptr [rsp + 0x70], xmm0
0000000140cbe3d2  e983ecffff           jmp      0x140cbd05a
0000000140cbe3d7  0f28d0               movaps   xmm2, xmm0
0000000140cbe3da  0f28e0               movaps   xmm4, xmm0
0000000140cbe3dd  f30f10442470         movss    xmm0, dword ptr [rsp + 0x70]
0000000140cbe3e3  f30f5f5234           maxss    xmm2, dword ptr [rdx + 0x34]
0000000140cbe3e8  0f28c8               movaps   xmm1, xmm0
0000000140cbe3eb  f30f5dca             minss    xmm1, xmm2
0000000140cbe3ef  f30f5fcc             maxss    xmm1, xmm4
0000000140cbe3f3  0f28c1               movaps   xmm0, xmm1
0000000140cbe3f6  0f29442470           movaps   xmmword ptr [rsp + 0x70], xmm0
0000000140cbe3fb  e92eedffff           jmp      0x140cbd12e
0000000140cbe400  4863422c             movsxd   rax, dword ptr [rdx + 0x2c]
0000000140cbe404  f30f104230           movss    xmm0, dword ptr [rdx + 0x30]
0000000140cbe409  83f805               cmp      eax, 5
0000000140cbe40c  0f8748ecffff         ja       0x140cbd05a
0000000140cbe412  8b8c86f4f7cb00       mov      ecx, dword ptr [rsi + rax*4 + 0xcbf7f4]
0000000140cbe419  4803ce               add      rcx, rsi
0000000140cbe41c  ffe1                 jmp      rcx
0000000140cbe41e  f3440f58d8           addss    xmm11, xmm0
0000000140cbe423  440f299c24d0010000   movaps   xmmword ptr [rsp + 0x1d0], xmm11
0000000140cbe42c  e929ecffff           jmp      0x140cbd05a
0000000140cbe431  f3440f59d8           mulss    xmm11, xmm0
0000000140cbe436  440f299c24d0010000   movaps   xmmword ptr [rsp + 0x1d0], xmm11
0000000140cbe43f  e916ecffff           jmp      0x140cbd05a
0000000140cbe444  440f28d8             movaps   xmm11, xmm0
0000000140cbe448  0f298424d0010000     movaps   xmmword ptr [rsp + 0x1d0], xmm0
0000000140cbe450  e905ecffff           jmp      0x140cbd05a
0000000140cbe455  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbe45a  410f28cb             movaps   xmm1, xmm11
0000000140cbe45e  450f57db             xorps    xmm11, xmm11
0000000140cbe462  f3440f10d9           movss    xmm11, xmm1
0000000140cbe467  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbe46c  f3440f5dd8           minss    xmm11, xmm0
0000000140cbe471  440f299c24d0010000   movaps   xmmword ptr [rsp + 0x1d0], xmm11
0000000140cbe47a  e9dbebffff           jmp      0x140cbd05a
0000000140cbe47f  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbe484  0f28d0               movaps   xmm2, xmm0
0000000140cbe487  0f57c0               xorps    xmm0, xmm0
0000000140cbe48a  f3410f10c3           movss    xmm0, xmm11
0000000140cbe48f  f30f5fc2             maxss    xmm0, xmm2
0000000140cbe493  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbe498  440f28d8             movaps   xmm11, xmm0
0000000140cbe49c  440f299c24d0010000   movaps   xmmword ptr [rsp + 0x1d0], xmm11
0000000140cbe4a5  e9b0ebffff           jmp      0x140cbd05a
0000000140cbe4aa  0f57c9               xorps    xmm1, xmm1
0000000140cbe4ad  0f28d0               movaps   xmm2, xmm0
0000000140cbe4b0  f30f5f5234           maxss    xmm2, dword ptr [rdx + 0x34]
0000000140cbe4b5  f3410f10cb           movss    xmm1, xmm11
0000000140cbe4ba  f30f5dca             minss    xmm1, xmm2
0000000140cbe4be  f30f5fc8             maxss    xmm1, xmm0
0000000140cbe4c2  440f28d9             movaps   xmm11, xmm1
0000000140cbe4c6  440f299c24d0010000   movaps   xmmword ptr [rsp + 0x1d0], xmm11
0000000140cbe4cf  e95aecffff           jmp      0x140cbd12e
0000000140cbe4d4  4863422c             movsxd   rax, dword ptr [rdx + 0x2c]
0000000140cbe4d8  f30f104230           movss    xmm0, dword ptr [rdx + 0x30]
0000000140cbe4dd  83f805               cmp      eax, 5
0000000140cbe4e0  0f8774ebffff         ja       0x140cbd05a
0000000140cbe4e6  8b8c860cf8cb00       mov      ecx, dword ptr [rsi + rax*4 + 0xcbf80c]
0000000140cbe4ed  4803ce               add      rcx, rsi
0000000140cbe4f0  ffe1                 jmp      rcx
0000000140cbe4f2  f30f58f8             addss    xmm7, xmm0
0000000140cbe4f6  0f29bc24c0010000     movaps   xmmword ptr [rsp + 0x1c0], xmm7
0000000140cbe4fe  e957ebffff           jmp      0x140cbd05a
0000000140cbe503  f30f59f8             mulss    xmm7, xmm0
0000000140cbe507  0f29bc24c0010000     movaps   xmmword ptr [rsp + 0x1c0], xmm7
0000000140cbe50f  e946ebffff           jmp      0x140cbd05a
0000000140cbe514  0f28f8               movaps   xmm7, xmm0
0000000140cbe517  0f298424c0010000     movaps   xmmword ptr [rsp + 0x1c0], xmm0
0000000140cbe51f  e936ebffff           jmp      0x140cbd05a
0000000140cbe524  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbe529  0f28cf               movaps   xmm1, xmm7
0000000140cbe52c  0f57ff               xorps    xmm7, xmm7
0000000140cbe52f  f30f10f9             movss    xmm7, xmm1
0000000140cbe533  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbe538  f30f5df8             minss    xmm7, xmm0
0000000140cbe53c  0f29bc24c0010000     movaps   xmmword ptr [rsp + 0x1c0], xmm7
0000000140cbe544  e911ebffff           jmp      0x140cbd05a
0000000140cbe549  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbe54e  0f28d0               movaps   xmm2, xmm0
0000000140cbe551  0f57c0               xorps    xmm0, xmm0
0000000140cbe554  f30f10c7             movss    xmm0, xmm7
0000000140cbe558  f30f5fc2             maxss    xmm0, xmm2
0000000140cbe55c  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbe561  0f28f8               movaps   xmm7, xmm0
0000000140cbe564  0f29bc24c0010000     movaps   xmmword ptr [rsp + 0x1c0], xmm7
0000000140cbe56c  e9e9eaffff           jmp      0x140cbd05a
0000000140cbe571  0f57c9               xorps    xmm1, xmm1
0000000140cbe574  0f28d0               movaps   xmm2, xmm0
0000000140cbe577  f30f5f5234           maxss    xmm2, dword ptr [rdx + 0x34]
0000000140cbe57c  f30f10cf             movss    xmm1, xmm7
0000000140cbe580  f30f5dca             minss    xmm1, xmm2
0000000140cbe584  f30f5fc8             maxss    xmm1, xmm0
0000000140cbe588  0f28f9               movaps   xmm7, xmm1
0000000140cbe58b  0f29bc24c0010000     movaps   xmmword ptr [rsp + 0x1c0], xmm7
0000000140cbe593  e996ebffff           jmp      0x140cbd12e
0000000140cbe598  4863422c             movsxd   rax, dword ptr [rdx + 0x2c]
0000000140cbe59c  f30f104230           movss    xmm0, dword ptr [rdx + 0x30]
0000000140cbe5a1  83f805               cmp      eax, 5
0000000140cbe5a4  0f87b0eaffff         ja       0x140cbd05a
0000000140cbe5aa  8b8c8624f8cb00       mov      ecx, dword ptr [rsi + rax*4 + 0xcbf824]
0000000140cbe5b1  4803ce               add      rcx, rsi
0000000140cbe5b4  ffe1                 jmp      rcx
0000000140cbe5b6  f3440f58c0           addss    xmm8, xmm0
0000000140cbe5bb  e99aeaffff           jmp      0x140cbd05a
0000000140cbe5c0  f3440f59c0           mulss    xmm8, xmm0
0000000140cbe5c5  e990eaffff           jmp      0x140cbd05a
0000000140cbe5ca  440f28c0             movaps   xmm8, xmm0
0000000140cbe5ce  e987eaffff           jmp      0x140cbd05a
0000000140cbe5d3  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbe5d8  410f28c8             movaps   xmm1, xmm8
0000000140cbe5dc  450f57c0             xorps    xmm8, xmm8
0000000140cbe5e0  f3440f10c1           movss    xmm8, xmm1
0000000140cbe5e5  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbe5ea  f3440f5dc0           minss    xmm8, xmm0
0000000140cbe5ef  e966eaffff           jmp      0x140cbd05a
0000000140cbe5f4  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbe5f9  0f28d0               movaps   xmm2, xmm0
0000000140cbe5fc  0f57c0               xorps    xmm0, xmm0
0000000140cbe5ff  f3410f10c0           movss    xmm0, xmm8
0000000140cbe604  f30f5fc2             maxss    xmm0, xmm2
0000000140cbe608  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbe60d  440f28c0             movaps   xmm8, xmm0
0000000140cbe611  e944eaffff           jmp      0x140cbd05a
0000000140cbe616  0f57c9               xorps    xmm1, xmm1
0000000140cbe619  0f28d0               movaps   xmm2, xmm0
0000000140cbe61c  f30f5f5234           maxss    xmm2, dword ptr [rdx + 0x34]
0000000140cbe621  f3410f10c8           movss    xmm1, xmm8
0000000140cbe626  f30f5dca             minss    xmm1, xmm2
0000000140cbe62a  f30f5fc8             maxss    xmm1, xmm0
0000000140cbe62e  440f28c1             movaps   xmm8, xmm1
0000000140cbe632  e9f7eaffff           jmp      0x140cbd12e
0000000140cbe637  4863422c             movsxd   rax, dword ptr [rdx + 0x2c]
0000000140cbe63b  f30f104230           movss    xmm0, dword ptr [rdx + 0x30]
0000000140cbe640  83f805               cmp      eax, 5
0000000140cbe643  0f8711eaffff         ja       0x140cbd05a
0000000140cbe649  8b8c863cf8cb00       mov      ecx, dword ptr [rsi + rax*4 + 0xcbf83c]
0000000140cbe650  4803ce               add      rcx, rsi
0000000140cbe653  ffe1                 jmp      rcx
0000000140cbe655  f3440f58e0           addss    xmm12, xmm0
0000000140cbe65a  e9fbe9ffff           jmp      0x140cbd05a
0000000140cbe65f  f3440f59e0           mulss    xmm12, xmm0
0000000140cbe664  e9f1e9ffff           jmp      0x140cbd05a
0000000140cbe669  440f28e0             movaps   xmm12, xmm0
0000000140cbe66d  e9e8e9ffff           jmp      0x140cbd05a
0000000140cbe672  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbe677  410f28cc             movaps   xmm1, xmm12
0000000140cbe67b  450f57e4             xorps    xmm12, xmm12
0000000140cbe67f  f3440f10e1           movss    xmm12, xmm1
0000000140cbe684  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbe689  f3440f5de0           minss    xmm12, xmm0
0000000140cbe68e  e9c7e9ffff           jmp      0x140cbd05a
0000000140cbe693  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbe698  0f28d0               movaps   xmm2, xmm0
0000000140cbe69b  0f57c0               xorps    xmm0, xmm0
0000000140cbe69e  f3410f10c4           movss    xmm0, xmm12
0000000140cbe6a3  f30f5fc2             maxss    xmm0, xmm2
0000000140cbe6a7  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbe6ac  440f28e0             movaps   xmm12, xmm0
0000000140cbe6b0  e9a5e9ffff           jmp      0x140cbd05a
0000000140cbe6b5  0f57c9               xorps    xmm1, xmm1
0000000140cbe6b8  0f28d0               movaps   xmm2, xmm0
0000000140cbe6bb  f30f5f5234           maxss    xmm2, dword ptr [rdx + 0x34]
0000000140cbe6c0  f3410f10cc           movss    xmm1, xmm12
0000000140cbe6c5  f30f5dca             minss    xmm1, xmm2
0000000140cbe6c9  f30f5fc8             maxss    xmm1, xmm0
0000000140cbe6cd  440f28e1             movaps   xmm12, xmm1
0000000140cbe6d1  e958eaffff           jmp      0x140cbd12e
0000000140cbe6d6  4863422c             movsxd   rax, dword ptr [rdx + 0x2c]
0000000140cbe6da  f30f104230           movss    xmm0, dword ptr [rdx + 0x30]
0000000140cbe6df  83f805               cmp      eax, 5
0000000140cbe6e2  0f8772e9ffff         ja       0x140cbd05a
0000000140cbe6e8  8b8c8654f8cb00       mov      ecx, dword ptr [rsi + rax*4 + 0xcbf854]
0000000140cbe6ef  4803ce               add      rcx, rsi
0000000140cbe6f2  ffe1                 jmp      rcx
0000000140cbe6f4  f3440f58c8           addss    xmm9, xmm0
0000000140cbe6f9  e95ce9ffff           jmp      0x140cbd05a
0000000140cbe6fe  f3440f59c8           mulss    xmm9, xmm0
0000000140cbe703  e952e9ffff           jmp      0x140cbd05a
0000000140cbe708  440f28c8             movaps   xmm9, xmm0
0000000140cbe70c  e949e9ffff           jmp      0x140cbd05a
0000000140cbe711  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbe716  410f28c9             movaps   xmm1, xmm9
0000000140cbe71a  450f57c9             xorps    xmm9, xmm9
0000000140cbe71e  f3440f10c9           movss    xmm9, xmm1
0000000140cbe723  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbe728  f3440f5dc8           minss    xmm9, xmm0
0000000140cbe72d  e928e9ffff           jmp      0x140cbd05a
0000000140cbe732  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbe737  0f28d0               movaps   xmm2, xmm0
0000000140cbe73a  0f57c0               xorps    xmm0, xmm0
0000000140cbe73d  f3410f10c1           movss    xmm0, xmm9
0000000140cbe742  f30f5fc2             maxss    xmm0, xmm2
0000000140cbe746  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbe74b  440f28c8             movaps   xmm9, xmm0
0000000140cbe74f  e906e9ffff           jmp      0x140cbd05a
0000000140cbe754  0f57c9               xorps    xmm1, xmm1
0000000140cbe757  0f28d0               movaps   xmm2, xmm0
0000000140cbe75a  f30f5f5234           maxss    xmm2, dword ptr [rdx + 0x34]
0000000140cbe75f  f3410f10c9           movss    xmm1, xmm9
0000000140cbe764  f30f5dca             minss    xmm1, xmm2
0000000140cbe768  f30f5fc8             maxss    xmm1, xmm0
0000000140cbe76c  440f28c9             movaps   xmm9, xmm1
0000000140cbe770  e9b9e9ffff           jmp      0x140cbd12e
0000000140cbe775  4863422c             movsxd   rax, dword ptr [rdx + 0x2c]
0000000140cbe779  f30f104230           movss    xmm0, dword ptr [rdx + 0x30]
0000000140cbe77e  83f805               cmp      eax, 5
0000000140cbe781  0f87d3e8ffff         ja       0x140cbd05a
0000000140cbe787  8b8c866cf8cb00       mov      ecx, dword ptr [rsi + rax*4 + 0xcbf86c]
0000000140cbe78e  4803ce               add      rcx, rsi
0000000140cbe791  ffe1                 jmp      rcx
0000000140cbe793  f3440f58d0           addss    xmm10, xmm0
0000000140cbe798  e9bde8ffff           jmp      0x140cbd05a
0000000140cbe79d  f3440f59d0           mulss    xmm10, xmm0
0000000140cbe7a2  e9b3e8ffff           jmp      0x140cbd05a
0000000140cbe7a7  440f28d0             movaps   xmm10, xmm0
0000000140cbe7ab  e9aae8ffff           jmp      0x140cbd05a
0000000140cbe7b0  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbe7b5  410f28ca             movaps   xmm1, xmm10
0000000140cbe7b9  450f57d2             xorps    xmm10, xmm10
0000000140cbe7bd  f3440f10d1           movss    xmm10, xmm1
0000000140cbe7c2  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbe7c7  f3440f5dd0           minss    xmm10, xmm0
0000000140cbe7cc  e989e8ffff           jmp      0x140cbd05a
0000000140cbe7d1  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbe7d6  0f28d0               movaps   xmm2, xmm0
0000000140cbe7d9  0f57c0               xorps    xmm0, xmm0
0000000140cbe7dc  f3410f10c2           movss    xmm0, xmm10
0000000140cbe7e1  f30f5fc2             maxss    xmm0, xmm2
0000000140cbe7e5  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbe7ea  440f28d0             movaps   xmm10, xmm0
0000000140cbe7ee  e967e8ffff           jmp      0x140cbd05a
0000000140cbe7f3  0f57c9               xorps    xmm1, xmm1
0000000140cbe7f6  0f28d0               movaps   xmm2, xmm0
0000000140cbe7f9  f30f5f5234           maxss    xmm2, dword ptr [rdx + 0x34]
0000000140cbe7fe  f3410f10ca           movss    xmm1, xmm10
0000000140cbe803  f30f5dca             minss    xmm1, xmm2
0000000140cbe807  f30f5fc8             maxss    xmm1, xmm0
0000000140cbe80b  440f28d1             movaps   xmm10, xmm1
0000000140cbe80f  e91ae9ffff           jmp      0x140cbd12e
0000000140cbe814  4863422c             movsxd   rax, dword ptr [rdx + 0x2c]
0000000140cbe818  f30f104230           movss    xmm0, dword ptr [rdx + 0x30]
0000000140cbe81d  83f805               cmp      eax, 5
0000000140cbe820  0f8734e8ffff         ja       0x140cbd05a
0000000140cbe826  8b8c8684f8cb00       mov      ecx, dword ptr [rsi + rax*4 + 0xcbf884]
0000000140cbe82d  4803ce               add      rcx, rsi
0000000140cbe830  ffe1                 jmp      rcx
0000000140cbe832  f30f58e8             addss    xmm5, xmm0
0000000140cbe836  e91fe8ffff           jmp      0x140cbd05a
0000000140cbe83b  f30f59e8             mulss    xmm5, xmm0
0000000140cbe83f  e916e8ffff           jmp      0x140cbd05a
0000000140cbe844  0f28e8               movaps   xmm5, xmm0
0000000140cbe847  e90ee8ffff           jmp      0x140cbd05a
0000000140cbe84c  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbe851  0f28cd               movaps   xmm1, xmm5
0000000140cbe854  0f57ed               xorps    xmm5, xmm5
0000000140cbe857  f30f10e9             movss    xmm5, xmm1
0000000140cbe85b  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbe860  f30f5de8             minss    xmm5, xmm0
0000000140cbe864  e9f1e7ffff           jmp      0x140cbd05a
0000000140cbe869  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbe86e  0f28d0               movaps   xmm2, xmm0
0000000140cbe871  0f57c0               xorps    xmm0, xmm0
0000000140cbe874  f30f10c5             movss    xmm0, xmm5
0000000140cbe878  f30f5fc2             maxss    xmm0, xmm2
0000000140cbe87c  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbe881  0f28e8               movaps   xmm5, xmm0
0000000140cbe884  e9d1e7ffff           jmp      0x140cbd05a
0000000140cbe889  0f57c9               xorps    xmm1, xmm1
0000000140cbe88c  0f28d0               movaps   xmm2, xmm0
0000000140cbe88f  f30f5f5234           maxss    xmm2, dword ptr [rdx + 0x34]
0000000140cbe894  f30f10cd             movss    xmm1, xmm5
0000000140cbe898  f30f5dca             minss    xmm1, xmm2
0000000140cbe89c  f30f5fc8             maxss    xmm1, xmm0
0000000140cbe8a0  0f28e9               movaps   xmm5, xmm1
0000000140cbe8a3  e986e8ffff           jmp      0x140cbd12e
0000000140cbe8a8  4863422c             movsxd   rax, dword ptr [rdx + 0x2c]
0000000140cbe8ac  f30f104230           movss    xmm0, dword ptr [rdx + 0x30]
0000000140cbe8b1  83f805               cmp      eax, 5
0000000140cbe8b4  0f87a0e7ffff         ja       0x140cbd05a
0000000140cbe8ba  8b8c869cf8cb00       mov      ecx, dword ptr [rsi + rax*4 + 0xcbf89c]
0000000140cbe8c1  4803ce               add      rcx, rsi
0000000140cbe8c4  ffe1                 jmp      rcx
0000000140cbe8c6  440f289c2440010000   movaps   xmm11, xmmword ptr [rsp + 0x140]
0000000140cbe8cf  f3440f58d8           addss    xmm11, xmm0
0000000140cbe8d4  440f299c2440010000   movaps   xmmword ptr [rsp + 0x140], xmm11
0000000140cbe8dd  440f289c24d0010000   movaps   xmm11, xmmword ptr [rsp + 0x1d0]
0000000140cbe8e6  e96fe7ffff           jmp      0x140cbd05a
0000000140cbe8eb  0f28bc2440010000     movaps   xmm7, xmmword ptr [rsp + 0x140]
0000000140cbe8f3  f30f59f8             mulss    xmm7, xmm0
0000000140cbe8f7  0f29bc2440010000     movaps   xmmword ptr [rsp + 0x140], xmm7
0000000140cbe8ff  0f28bc24c0010000     movaps   xmm7, xmmword ptr [rsp + 0x1c0]
0000000140cbe907  e94ee7ffff           jmp      0x140cbd05a
0000000140cbe90c  f30f11842440010000   movss    dword ptr [rsp + 0x140], xmm0
0000000140cbe915  e940e7ffff           jmp      0x140cbd05a
0000000140cbe91a  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbe91f  0f28d0               movaps   xmm2, xmm0
0000000140cbe922  f30f10842440010000   movss    xmm0, dword ptr [rsp + 0x140]
0000000140cbe92b  f30f5dc2             minss    xmm0, xmm2
0000000140cbe92f  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbe934  0f29842440010000     movaps   xmmword ptr [rsp + 0x140], xmm0
0000000140cbe93c  e919e7ffff           jmp      0x140cbd05a
0000000140cbe941  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbe946  0f28d0               movaps   xmm2, xmm0
0000000140cbe949  f30f10842440010000   movss    xmm0, dword ptr [rsp + 0x140]
0000000140cbe952  f30f5fc2             maxss    xmm0, xmm2
0000000140cbe956  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbe95b  0f29842440010000     movaps   xmmword ptr [rsp + 0x140], xmm0
0000000140cbe963  e9f2e6ffff           jmp      0x140cbd05a
0000000140cbe968  0f28d0               movaps   xmm2, xmm0
0000000140cbe96b  0f28e0               movaps   xmm4, xmm0
0000000140cbe96e  f30f10842440010000   movss    xmm0, dword ptr [rsp + 0x140]
0000000140cbe977  f30f5f5234           maxss    xmm2, dword ptr [rdx + 0x34]
0000000140cbe97c  0f28c8               movaps   xmm1, xmm0
0000000140cbe97f  f30f5dca             minss    xmm1, xmm2
0000000140cbe983  f30f5fcc             maxss    xmm1, xmm4
0000000140cbe987  0f28c1               movaps   xmm0, xmm1
0000000140cbe98a  0f29842440010000     movaps   xmmword ptr [rsp + 0x140], xmm0
0000000140cbe992  e997e7ffff           jmp      0x140cbd12e
0000000140cbe997  4863422c             movsxd   rax, dword ptr [rdx + 0x2c]
0000000140cbe99b  f30f104230           movss    xmm0, dword ptr [rdx + 0x30]
0000000140cbe9a0  83f805               cmp      eax, 5
0000000140cbe9a3  0f87b1e6ffff         ja       0x140cbd05a
0000000140cbe9a9  8b8c86b4f8cb00       mov      ecx, dword ptr [rsi + rax*4 + 0xcbf8b4]
0000000140cbe9b0  4803ce               add      rcx, rsi
0000000140cbe9b3  ffe1                 jmp      rcx
0000000140cbe9b5  f3440f58e8           addss    xmm13, xmm0
0000000140cbe9ba  e99be6ffff           jmp      0x140cbd05a
0000000140cbe9bf  f3440f59e8           mulss    xmm13, xmm0
0000000140cbe9c4  e991e6ffff           jmp      0x140cbd05a
0000000140cbe9c9  440f28e8             movaps   xmm13, xmm0
0000000140cbe9cd  e988e6ffff           jmp      0x140cbd05a
0000000140cbe9d2  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbe9d7  410f28cd             movaps   xmm1, xmm13
0000000140cbe9db  450f57ed             xorps    xmm13, xmm13
0000000140cbe9df  f3440f10e9           movss    xmm13, xmm1
0000000140cbe9e4  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbe9e9  f3440f5de8           minss    xmm13, xmm0
0000000140cbe9ee  e967e6ffff           jmp      0x140cbd05a
0000000140cbe9f3  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbe9f8  0f28d0               movaps   xmm2, xmm0
0000000140cbe9fb  0f57c0               xorps    xmm0, xmm0
0000000140cbe9fe  f3410f10c5           movss    xmm0, xmm13
0000000140cbea03  f30f5fc2             maxss    xmm0, xmm2
0000000140cbea07  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbea0c  440f28e8             movaps   xmm13, xmm0
0000000140cbea10  e945e6ffff           jmp      0x140cbd05a
0000000140cbea15  0f57c9               xorps    xmm1, xmm1
0000000140cbea18  0f28d0               movaps   xmm2, xmm0
0000000140cbea1b  f30f5f5234           maxss    xmm2, dword ptr [rdx + 0x34]
0000000140cbea20  f3410f10cd           movss    xmm1, xmm13
0000000140cbea25  f30f5dca             minss    xmm1, xmm2
0000000140cbea29  f30f5fc8             maxss    xmm1, xmm0
0000000140cbea2d  440f28e9             movaps   xmm13, xmm1
0000000140cbea31  e9f8e6ffff           jmp      0x140cbd12e
0000000140cbea36  4863422c             movsxd   rax, dword ptr [rdx + 0x2c]
0000000140cbea3a  f30f104230           movss    xmm0, dword ptr [rdx + 0x30]
0000000140cbea3f  83f805               cmp      eax, 5
0000000140cbea42  0f8712e6ffff         ja       0x140cbd05a
0000000140cbea48  8b8c86ccf8cb00       mov      ecx, dword ptr [rsi + rax*4 + 0xcbf8cc]
0000000140cbea4f  4803ce               add      rcx, rsi
0000000140cbea52  ffe1                 jmp      rcx
0000000140cbea54  f3440f58f0           addss    xmm14, xmm0
0000000140cbea59  e9fce5ffff           jmp      0x140cbd05a
0000000140cbea5e  f3440f59f0           mulss    xmm14, xmm0
0000000140cbea63  e9f2e5ffff           jmp      0x140cbd05a
0000000140cbea68  440f28f0             movaps   xmm14, xmm0
0000000140cbea6c  e9e9e5ffff           jmp      0x140cbd05a
0000000140cbea71  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbea76  410f28ce             movaps   xmm1, xmm14
0000000140cbea7a  450f57f6             xorps    xmm14, xmm14
0000000140cbea7e  f3440f10f1           movss    xmm14, xmm1
0000000140cbea83  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbea88  f3440f5df0           minss    xmm14, xmm0
0000000140cbea8d  e9c8e5ffff           jmp      0x140cbd05a
0000000140cbea92  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbea97  0f28d0               movaps   xmm2, xmm0
0000000140cbea9a  0f57c0               xorps    xmm0, xmm0
0000000140cbea9d  f3410f10c6           movss    xmm0, xmm14
0000000140cbeaa2  f30f5fc2             maxss    xmm0, xmm2
0000000140cbeaa6  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbeaab  440f28f0             movaps   xmm14, xmm0
0000000140cbeaaf  e9a6e5ffff           jmp      0x140cbd05a
0000000140cbeab4  0f57c9               xorps    xmm1, xmm1
0000000140cbeab7  0f28d0               movaps   xmm2, xmm0
0000000140cbeaba  f30f5f5234           maxss    xmm2, dword ptr [rdx + 0x34]
0000000140cbeabf  f3410f10ce           movss    xmm1, xmm14
0000000140cbeac4  f30f5dca             minss    xmm1, xmm2
0000000140cbeac8  f30f5fc8             maxss    xmm1, xmm0
0000000140cbeacc  440f28f1             movaps   xmm14, xmm1
0000000140cbead0  e959e6ffff           jmp      0x140cbd12e
0000000140cbead5  4863422c             movsxd   rax, dword ptr [rdx + 0x2c]
0000000140cbead9  f30f104230           movss    xmm0, dword ptr [rdx + 0x30]
0000000140cbeade  83f805               cmp      eax, 5
0000000140cbeae1  0f8773e5ffff         ja       0x140cbd05a
0000000140cbeae7  8b8c86e4f8cb00       mov      ecx, dword ptr [rsi + rax*4 + 0xcbf8e4]
0000000140cbeaee  4803ce               add      rcx, rsi
0000000140cbeaf1  ffe1                 jmp      rcx
0000000140cbeaf3  f3440f58f8           addss    xmm15, xmm0
0000000140cbeaf8  e95de5ffff           jmp      0x140cbd05a
0000000140cbeafd  f3440f59f8           mulss    xmm15, xmm0
0000000140cbeb02  e953e5ffff           jmp      0x140cbd05a
0000000140cbeb07  440f28f8             movaps   xmm15, xmm0
0000000140cbeb0b  e94ae5ffff           jmp      0x140cbd05a
0000000140cbeb10  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbeb15  410f28cf             movaps   xmm1, xmm15
0000000140cbeb19  450f57ff             xorps    xmm15, xmm15
0000000140cbeb1d  f3440f10f9           movss    xmm15, xmm1
0000000140cbeb22  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbeb27  f3440f5df8           minss    xmm15, xmm0
0000000140cbeb2c  e929e5ffff           jmp      0x140cbd05a
0000000140cbeb31  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbeb36  0f28d0               movaps   xmm2, xmm0
0000000140cbeb39  0f57c0               xorps    xmm0, xmm0
0000000140cbeb3c  f3410f10c7           movss    xmm0, xmm15
0000000140cbeb41  f30f5fc2             maxss    xmm0, xmm2
0000000140cbeb45  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbeb4a  440f28f8             movaps   xmm15, xmm0
0000000140cbeb4e  e907e5ffff           jmp      0x140cbd05a
0000000140cbeb53  0f57c9               xorps    xmm1, xmm1
0000000140cbeb56  0f28d0               movaps   xmm2, xmm0
0000000140cbeb59  f30f5f5234           maxss    xmm2, dword ptr [rdx + 0x34]
0000000140cbeb5e  f3410f10cf           movss    xmm1, xmm15
0000000140cbeb63  f30f5dca             minss    xmm1, xmm2
0000000140cbeb67  f30f5fc8             maxss    xmm1, xmm0
0000000140cbeb6b  440f28f9             movaps   xmm15, xmm1
0000000140cbeb6f  e9bae5ffff           jmp      0x140cbd12e
0000000140cbeb74  4863422c             movsxd   rax, dword ptr [rdx + 0x2c]
0000000140cbeb78  f30f104230           movss    xmm0, dword ptr [rdx + 0x30]
0000000140cbeb7d  83f805               cmp      eax, 5
0000000140cbeb80  0f87d4e4ffff         ja       0x140cbd05a
0000000140cbeb86  8b8c86fcf8cb00       mov      ecx, dword ptr [rsi + rax*4 + 0xcbf8fc]
0000000140cbeb8d  4803ce               add      rcx, rsi
0000000140cbeb90  ffe1                 jmp      rcx
0000000140cbeb92  f30f58d8             addss    xmm3, xmm0
0000000140cbeb96  0f295c2450           movaps   xmmword ptr [rsp + 0x50], xmm3
0000000140cbeb9b  e9bae4ffff           jmp      0x140cbd05a
0000000140cbeba0  f30f59d8             mulss    xmm3, xmm0
0000000140cbeba4  0f295c2450           movaps   xmmword ptr [rsp + 0x50], xmm3
0000000140cbeba9  e9ace4ffff           jmp      0x140cbd05a
0000000140cbebae  0f28d8               movaps   xmm3, xmm0
0000000140cbebb1  0f29442450           movaps   xmmword ptr [rsp + 0x50], xmm0
0000000140cbebb6  e99fe4ffff           jmp      0x140cbd05a
0000000140cbebbb  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbebc0  0f28cb               movaps   xmm1, xmm3
0000000140cbebc3  0f57db               xorps    xmm3, xmm3
0000000140cbebc6  f30f10d9             movss    xmm3, xmm1
0000000140cbebca  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbebcf  f30f5dd8             minss    xmm3, xmm0
0000000140cbebd3  0f295c2450           movaps   xmmword ptr [rsp + 0x50], xmm3
0000000140cbebd8  e97de4ffff           jmp      0x140cbd05a
0000000140cbebdd  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbebe2  0f28d0               movaps   xmm2, xmm0
0000000140cbebe5  0f57c0               xorps    xmm0, xmm0
0000000140cbebe8  f30f10c3             movss    xmm0, xmm3
0000000140cbebec  f30f5fc2             maxss    xmm0, xmm2
0000000140cbebf0  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbebf5  0f28d8               movaps   xmm3, xmm0
0000000140cbebf8  0f295c2450           movaps   xmmword ptr [rsp + 0x50], xmm3
0000000140cbebfd  e958e4ffff           jmp      0x140cbd05a
0000000140cbec02  0f28d0               movaps   xmm2, xmm0
0000000140cbec05  0f57c9               xorps    xmm1, xmm1
0000000140cbec08  f30f5f5234           maxss    xmm2, dword ptr [rdx + 0x34]
0000000140cbec0d  0f28e0               movaps   xmm4, xmm0
0000000140cbec10  0f28442450           movaps   xmm0, xmmword ptr [rsp + 0x50]
0000000140cbec15  f30f10c8             movss    xmm1, xmm0
0000000140cbec19  f30f5dca             minss    xmm1, xmm2
0000000140cbec1d  0f28da               movaps   xmm3, xmm2
0000000140cbec20  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbec25  f30f5fcc             maxss    xmm1, xmm4
0000000140cbec29  0f28642460           movaps   xmm4, xmmword ptr [rsp + 0x60]
0000000140cbec2e  0f28d9               movaps   xmm3, xmm1
0000000140cbec31  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbec36  0f295c2450           movaps   xmmword ptr [rsp + 0x50], xmm3
0000000140cbec3b  e91ae4ffff           jmp      0x140cbd05a
0000000140cbec40  4863422c             movsxd   rax, dword ptr [rdx + 0x2c]
0000000140cbec44  f30f104230           movss    xmm0, dword ptr [rdx + 0x30]
0000000140cbec49  83f805               cmp      eax, 5
0000000140cbec4c  0f8708e4ffff         ja       0x140cbd05a
0000000140cbec52  8b8c8614f9cb00       mov      ecx, dword ptr [rsi + rax*4 + 0xcbf914]
0000000140cbec59  4803ce               add      rcx, rsi
0000000140cbec5c  ffe1                 jmp      rcx
0000000140cbec5e  f30f58e0             addss    xmm4, xmm0
0000000140cbec62  0f29642460           movaps   xmmword ptr [rsp + 0x60], xmm4
0000000140cbec67  e9eee3ffff           jmp      0x140cbd05a
0000000140cbec6c  f30f59e0             mulss    xmm4, xmm0
0000000140cbec70  0f29642460           movaps   xmmword ptr [rsp + 0x60], xmm4
0000000140cbec75  e9e0e3ffff           jmp      0x140cbd05a
0000000140cbec7a  0f28e0               movaps   xmm4, xmm0
0000000140cbec7d  0f29442460           movaps   xmmword ptr [rsp + 0x60], xmm0
0000000140cbec82  e9d3e3ffff           jmp      0x140cbd05a
0000000140cbec87  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbec8c  0f28cc               movaps   xmm1, xmm4
0000000140cbec8f  0f57e4               xorps    xmm4, xmm4
0000000140cbec92  f30f10e1             movss    xmm4, xmm1
0000000140cbec96  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbec9b  f30f5de0             minss    xmm4, xmm0
0000000140cbec9f  0f29642460           movaps   xmmword ptr [rsp + 0x60], xmm4
0000000140cbeca4  e9b1e3ffff           jmp      0x140cbd05a
0000000140cbeca9  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbecae  0f28d0               movaps   xmm2, xmm0
0000000140cbecb1  0f57c0               xorps    xmm0, xmm0
0000000140cbecb4  f30f10c4             movss    xmm0, xmm4
0000000140cbecb8  f30f5fc2             maxss    xmm0, xmm2
0000000140cbecbc  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbecc1  0f28e0               movaps   xmm4, xmm0
0000000140cbecc4  0f29642460           movaps   xmmword ptr [rsp + 0x60], xmm4
0000000140cbecc9  e98ce3ffff           jmp      0x140cbd05a
0000000140cbecce  0f285c2450           movaps   xmm3, xmmword ptr [rsp + 0x50]
0000000140cbecd3  0f28e0               movaps   xmm4, xmm0
0000000140cbecd6  0f57c9               xorps    xmm1, xmm1
0000000140cbecd9  0f28d0               movaps   xmm2, xmm0
0000000140cbecdc  f30f5f5234           maxss    xmm2, dword ptr [rdx + 0x34]
0000000140cbece1  0f28442460           movaps   xmm0, xmmword ptr [rsp + 0x60]
0000000140cbece6  f30f10c8             movss    xmm1, xmm0
0000000140cbecea  f30f5dca             minss    xmm1, xmm2
0000000140cbecee  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbecf3  f30f5fcc             maxss    xmm1, xmm4
0000000140cbecf7  0f28e1               movaps   xmm4, xmm1
0000000140cbecfa  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbecff  0f29642460           movaps   xmmword ptr [rsp + 0x60], xmm4
0000000140cbed04  e951e3ffff           jmp      0x140cbd05a
0000000140cbed09  4863422c             movsxd   rax, dword ptr [rdx + 0x2c]
0000000140cbed0d  f30f104230           movss    xmm0, dword ptr [rdx + 0x30]
0000000140cbed12  83f805               cmp      eax, 5
0000000140cbed15  0f873fe3ffff         ja       0x140cbd05a
0000000140cbed1b  8b8c862cf9cb00       mov      ecx, dword ptr [rsi + rax*4 + 0xcbf92c]
0000000140cbed22  4803ce               add      rcx, rsi
0000000140cbed25  ffe1                 jmp      rcx
0000000140cbed27  f30f58f0             addss    xmm6, xmm0
0000000140cbed2b  e92ae3ffff           jmp      0x140cbd05a
0000000140cbed30  f30f59f0             mulss    xmm6, xmm0
0000000140cbed34  e921e3ffff           jmp      0x140cbd05a
0000000140cbed39  0f28f0               movaps   xmm6, xmm0
0000000140cbed3c  e919e3ffff           jmp      0x140cbd05a
0000000140cbed41  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbed46  0f28ce               movaps   xmm1, xmm6
0000000140cbed49  0f57f6               xorps    xmm6, xmm6
0000000140cbed4c  f30f10f1             movss    xmm6, xmm1
0000000140cbed50  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbed55  f30f5df0             minss    xmm6, xmm0
0000000140cbed59  e9fce2ffff           jmp      0x140cbd05a
0000000140cbed5e  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cbed63  0f28d0               movaps   xmm2, xmm0
0000000140cbed66  0f57c0               xorps    xmm0, xmm0
0000000140cbed69  f30f10c6             movss    xmm0, xmm6
0000000140cbed6d  f30f5fc2             maxss    xmm0, xmm2
0000000140cbed71  0f28542440           movaps   xmm2, xmmword ptr [rsp + 0x40]
0000000140cbed76  0f28f0               movaps   xmm6, xmm0
0000000140cbed79  e9dce2ffff           jmp      0x140cbd05a
0000000140cbed7e  0f57c9               xorps    xmm1, xmm1
0000000140cbed81  0f28d0               movaps   xmm2, xmm0
0000000140cbed84  f30f5f5234           maxss    xmm2, dword ptr [rdx + 0x34]
0000000140cbed89  f30f10ce             movss    xmm1, xmm6
0000000140cbed8d  f30f5dca             minss    xmm1, xmm2
0000000140cbed91  f30f5fc8             maxss    xmm1, xmm0
0000000140cbed95  0f28f1               movaps   xmm6, xmm1
0000000140cbed98  e991e3ffff           jmp      0x140cbd12e
0000000140cbed9d  4885d2               test     rdx, rdx
0000000140cbeda0  0f856ce2ffff         jne      0x140cbd012
0000000140cbeda6  0f29b42460020000     movaps   xmmword ptr [rsp + 0x260], xmm6
0000000140cbedae  440f29bc2450020000   movaps   xmmword ptr [rsp + 0x250], xmm15
0000000140cbedb7  440f29b42440020000   movaps   xmmword ptr [rsp + 0x240], xmm14
0000000140cbedc0  440f29ac2430020000   movaps   xmmword ptr [rsp + 0x230], xmm13
0000000140cbedc9  440f29a42410020000   movaps   xmmword ptr [rsp + 0x210], xmm12
0000000140cbedd2  440f29942400020000   movaps   xmmword ptr [rsp + 0x200], xmm10
0000000140cbeddb  440f298c24f0010000   movaps   xmmword ptr [rsp + 0x1f0], xmm9
0000000140cbede4  440f298424e0010000   movaps   xmmword ptr [rsp + 0x1e0], xmm8
0000000140cbeded  0f29ac2420020000     movaps   xmmword ptr [rsp + 0x220], xmm5
0000000140cbedf5  f3440f10ac2430010000 movss    xmm13, dword ptr [rsp + 0x130]
0000000140cbedff  0f57c0               xorps    xmm0, xmm0
0000000140cbee02  8b93e4100000         mov      edx, dword ptr [rbx + 0x10e4]
0000000140cbee08  440f28e0             movaps   xmm12, xmm0
0000000140cbee0c  f20f10051c24cf02     movsd    xmm0, qword ptr [rip + 0x2cf241c]
0000000140cbee14  0f57db               xorps    xmm3, xmm3
0000000140cbee17  450f57ff             xorps    xmm15, xmm15
0000000140cbee1b  450f57c0             xorps    xmm8, xmm8
0000000140cbee1f  450f57c9             xorps    xmm9, xmm9
0000000140cbee23  450f57d2             xorps    xmm10, xmm10
0000000140cbee27  0f57f6               xorps    xmm6, xmm6
0000000140cbee2a  0f57ff               xorps    xmm7, xmm7
0000000140cbee2d  0f57ed               xorps    xmm5, xmm5
0000000140cbee30  0f57e4               xorps    xmm4, xmm4
0000000140cbee33  450f57f6             xorps    xmm14, xmm14
0000000140cbee37  450f57db             xorps    xmm11, xmm11
0000000140cbee3b  f3440f5fbc2480000000 maxss    xmm15, dword ptr [rsp + 0x80]
0000000140cbee45  f30f5f9c24a0000000   maxss    xmm3, dword ptr [rsp + 0xa0]
0000000140cbee4e  f3440f5f8424b0000000 maxss    xmm8, dword ptr [rsp + 0xb0]
0000000140cbee58  f3440f5f8c24c0000000 maxss    xmm9, dword ptr [rsp + 0xc0]
0000000140cbee62  f3440f5f9424d0000000 maxss    xmm10, dword ptr [rsp + 0xd0]
0000000140cbee6c  f30f5fb424e0000000   maxss    xmm6, dword ptr [rsp + 0xe0]
0000000140cbee75  0fc6db00             shufps   xmm3, xmm3, 0
0000000140cbee79  f30f5fbc24f0000000   maxss    xmm7, dword ptr [rsp + 0xf0]
0000000140cbee82  f30f5fac2400010000   maxss    xmm5, dword ptr [rsp + 0x100]
0000000140cbee8b  f30f5fa42410010000   maxss    xmm4, dword ptr [rsp + 0x110]
0000000140cbee94  f3440f5fb42420010000 maxss    xmm14, dword ptr [rsp + 0x120]
0000000140cbee9e  f3440f5f9c2440010000 maxss    xmm11, dword ptr [rsp + 0x140]
0000000140cbeea8  660f5ac0             cvtpd2ps xmm0, xmm0
0000000140cbeeac  f3440f5de8           minss    xmm13, xmm0
0000000140cbeeb1  f20f1005b723cf02     movsd    xmm0, qword ptr [rip + 0x2cf23b7]
0000000140cbeeb9  660f5ac0             cvtpd2ps xmm0, xmm0
0000000140cbeebd  f3440f5fe8           maxss    xmm13, xmm0
0000000140cbeec2  0f57c0               xorps    xmm0, xmm0
0000000140cbeec5  f30f5f842490000000   maxss    xmm0, dword ptr [rsp + 0x90]
0000000140cbeece  0f29842490000000     movaps   xmmword ptr [rsp + 0x90], xmm0
0000000140cbeed6  0f57c0               xorps    xmm0, xmm0
0000000140cbeed9  f30f5f442420         maxss    xmm0, dword ptr [rsp + 0x20]
0000000140cbeedf  0f29842480000000     movaps   xmmword ptr [rsp + 0x80], xmm0
0000000140cbeee7  0f57c0               xorps    xmm0, xmm0
0000000140cbeeea  f30f5f442470         maxss    xmm0, dword ptr [rsp + 0x70]
0000000140cbeef0  0f29442470           movaps   xmmword ptr [rsp + 0x70], xmm0
0000000140cbeef5  83faff               cmp      edx, -1
0000000140cbeef8  0f849f000000         je       0x140cbef9d
0000000140cbeefe  f30f100ddebb2b02     movss    xmm1, dword ptr [rip + 0x22bbbde]
0000000140cbef06  0f57c0               xorps    xmm0, xmm0
0000000140cbef09  f3480f2a05f62ebb02   cvtsi2ss xmm0, qword ptr [rip + 0x2bb2ef6]
0000000140cbef12  f30f5ec8             divss    xmm1, xmm0
0000000140cbef16  f30f1005da202c02     movss    xmm0, dword ptr [rip + 0x22c20da]
0000000140cbef1e  0f28d1               movaps   xmm2, xmm1
0000000140cbef21  f30f591507194502     mulss    xmm2, dword ptr [rip + 0x2451907]
0000000140cbef29  0f2f15e8343e02       comiss   xmm2, dword ptr [rip + 0x23e34e8]
0000000140cbef30  7306                 jae      0x140cbef38
0000000140cbef32  f30f5cd0             subss    xmm2, xmm0
0000000140cbef36  eb04                 jmp      0x140cbef3c
0000000140cbef38  f30f58d0             addss    xmm2, xmm0
0000000140cbef3c  f30f590da4522c02     mulss    xmm1, dword ptr [rip + 0x22c52a4]
0000000140cbef44  f30f2cca             cvttss2si ecx, xmm2
0000000140cbef48  0f57d2               xorps    xmm2, xmm2
0000000140cbef4b  0f2fca               comiss   xmm1, xmm2
0000000140cbef4e  7306                 jae      0x140cbef56
0000000140cbef50  f30f5cc8             subss    xmm1, xmm0
0000000140cbef54  eb04                 jmp      0x140cbef5a
0000000140cbef56  f30f58c8             addss    xmm1, xmm0
0000000140cbef5a  f30f2cc1             cvttss2si eax, xmm1
0000000140cbef5e  443bca               cmp      r9d, edx
0000000140cbef61  723a                 jb       0x140cbef9d
0000000140cbef63  442bca               sub      r9d, edx
0000000140cbef66  443bc9               cmp      r9d, ecx
0000000140cbef69  7316                 jae      0x140cbef81
0000000140cbef6b  8b83ec050000         mov      eax, dword ptr [rbx + 0x5ec]
0000000140cbef71  f30f10359b612c02     movss    xmm6, dword ptr [rip + 0x22c619b]
0000000140cbef79  8983e8050000         mov      dword ptr [rbx + 0x5e8], eax
0000000140cbef7f  eb11                 jmp      0x140cbef92
0000000140cbef81  f783d01000000c008000 test     dword ptr [rbx + 0x10d0], 0x80000c
0000000140cbef8b  7410                 je       0x140cbef9d
0000000140cbef8d  443bc8               cmp      r9d, eax
0000000140cbef90  730b                 jae      0x140cbef9d
0000000140cbef92  f30f102d4abb2b02     movss    xmm5, dword ptr [rip + 0x22bbb4a]
0000000140cbef9a  0f57e4               xorps    xmm4, xmm4
0000000140cbef9d  0f1083d0050000       movups   xmm0, xmmword ptr [rbx + 0x5d0]
0000000140cbefa4  f3440f5983e8050000   mulss    xmm8, dword ptr [rbx + 0x5e8]
0000000140cbefad  0f28cb               movaps   xmm1, xmm3
0000000140cbefb0  f30f598be4050000     mulss    xmm1, dword ptr [rbx + 0x5e4]
0000000140cbefb8  f3440f598bec050000   mulss    xmm9, dword ptr [rbx + 0x5ec]
0000000140cbefc1  f3440f5993f0050000   mulss    xmm10, dword ptr [rbx + 0x5f0]
0000000140cbefca  f3440f599bcc050000   mulss    xmm11, dword ptr [rbx + 0x5cc]
0000000140cbefd3  f30f10542470         movss    xmm2, dword ptr [rsp + 0x70]
0000000140cbefd9  f30f5d152b202c02     minss    xmm2, dword ptr [rip + 0x22c202b]
0000000140cbefe1  0f59c3               mulps    xmm0, xmm3
0000000140cbefe4  f30f118be4050000     movss    dword ptr [rbx + 0x5e4], xmm1
0000000140cbefec  0f284c2440           movaps   xmm1, xmmword ptr [rsp + 0x40]
0000000140cbeff1  f30f59fe             mulss    xmm7, xmm6
0000000140cbeff5  f3410f5fd4           maxss    xmm2, xmm12
0000000140cbeffa  f30f59b3fc050000     mulss    xmm6, dword ptr [rbx + 0x5fc]
0000000140cbf002  f30f59bbf4050000     mulss    xmm7, dword ptr [rbx + 0x5f4]
0000000140cbf00a  440f28a424a0020000   movaps   xmm12, xmmword ptr [rsp + 0x2a0]
0000000140cbf013  0f1183d0050000       movups   xmmword ptr [rbx + 0x5d0], xmm0
0000000140cbf01a  0f28c3               movaps   xmm0, xmm3
0000000140cbf01d  f30f11b3fc050000     movss    dword ptr [rbx + 0x5fc], xmm6
0000000140cbf025  f30f5983e0050000     mulss    xmm0, dword ptr [rbx + 0x5e0]
0000000140cbf02d  f30f10359fba2b02     movss    xmm6, dword ptr [rip + 0x22bba9f]
0000000140cbf035  f3440f1183e8050000   movss    dword ptr [rbx + 0x5e8], xmm8
0000000140cbf03e  440f288424e0020000   movaps   xmm8, xmmword ptr [rsp + 0x2e0]
0000000140cbf047  f30f1183e0050000     movss    dword ptr [rbx + 0x5e0], xmm0
0000000140cbf04f  0f28442430           movaps   xmm0, xmmword ptr [rsp + 0x30]
0000000140cbf054  f30f59c3             mulss    xmm0, xmm3
0000000140cbf058  f3440f118bec050000   movss    dword ptr [rbx + 0x5ec], xmm9
0000000140cbf061  440f288c24d0020000   movaps   xmm9, xmmword ptr [rsp + 0x2d0]
0000000140cbf06a  f30f5983f8050000     mulss    xmm0, dword ptr [rbx + 0x5f8]
0000000140cbf072  f3440f1193f0050000   movss    dword ptr [rbx + 0x5f0], xmm10
0000000140cbf07b  440f289424c0020000   movaps   xmm10, xmmword ptr [rsp + 0x2c0]
0000000140cbf084  f30f1183f8050000     movss    dword ptr [rbx + 0x5f8], xmm0
0000000140cbf08c  0f28842450010000     movaps   xmm0, xmmword ptr [rsp + 0x150]
0000000140cbf094  f30f598310060000     mulss    xmm0, dword ptr [rbx + 0x610]
0000000140cbf09c  f3440f11b30c060000   movss    dword ptr [rbx + 0x60c], xmm14
0000000140cbf0a5  440f28b42480020000   movaps   xmm14, xmmword ptr [rsp + 0x280]
0000000140cbf0ae  f30f118310060000     movss    dword ptr [rbx + 0x610], xmm0
0000000140cbf0b6  0f28842490000000     movaps   xmm0, xmmword ptr [rsp + 0x90]
0000000140cbf0be  f30f118318060000     movss    dword ptr [rbx + 0x618], xmm0
0000000140cbf0c6  0f28842460010000     movaps   xmm0, xmmword ptr [rsp + 0x160]
0000000140cbf0ce  f30f11831c060000     movss    dword ptr [rbx + 0x61c], xmm0
0000000140cbf0d6  0f28842470010000     movaps   xmm0, xmmword ptr [rsp + 0x170]
0000000140cbf0de  f30f118320060000     movss    dword ptr [rbx + 0x620], xmm0
0000000140cbf0e6  0f28842480010000     movaps   xmm0, xmmword ptr [rsp + 0x180]
0000000140cbf0ee  0f2fc6               comiss   xmm0, xmm6
0000000140cbf0f1  0f28842490010000     movaps   xmm0, xmmword ptr [rsp + 0x190]
0000000140cbf0f9  f3440f11bb14060000   movss    dword ptr [rbx + 0x614], xmm15
0000000140cbf102  440f28bc2470020000   movaps   xmm15, xmmword ptr [rsp + 0x270]
0000000140cbf10b  0f97c0               seta     al
0000000140cbf10e  0f2fc6               comiss   xmm0, xmm6
0000000140cbf111  888352060000         mov      byte ptr [rbx + 0x652], al
0000000140cbf117  0f288424a0010000     movaps   xmm0, xmmword ptr [rsp + 0x1a0]
0000000140cbf11f  f3440f119bcc050000   movss    dword ptr [rbx + 0x5cc], xmm11
0000000140cbf128  440f289c24b0020000   movaps   xmm11, xmmword ptr [rsp + 0x2b0]
0000000140cbf131  0f97c0               seta     al
0000000140cbf134  0f2fc6               comiss   xmm0, xmm6
0000000140cbf137  888358060000         mov      byte ptr [rbx + 0x658], al
0000000140cbf13d  0f28842480000000     movaps   xmm0, xmmword ptr [rsp + 0x80]
0000000140cbf145  f30f118364060000     movss    dword ptr [rbx + 0x664], xmm0
0000000140cbf14d  f30f119368060000     movss    dword ptr [rbx + 0x668], xmm2
0000000140cbf155  0f97c0               seta     al
0000000140cbf158  0f289424e0010000     movaps   xmm2, xmmword ptr [rsp + 0x1e0]
0000000140cbf160  f30f59e5             mulss    xmm4, xmm5
0000000140cbf164  888359060000         mov      byte ptr [rbx + 0x659], al
0000000140cbf16a  f30f59ab08060000     mulss    xmm5, dword ptr [rbx + 0x608]
0000000140cbf172  f30f59a300060000     mulss    xmm4, dword ptr [rbx + 0x600]
0000000140cbf17a  f30f59cb             mulss    xmm1, xmm3
0000000140cbf17e  f30f11bbf4050000     movss    dword ptr [rbx + 0x5f4], xmm7
0000000140cbf186  f30f11a300060000     movss    dword ptr [rbx + 0x600], xmm4
0000000140cbf18e  f30f598b04060000     mulss    xmm1, dword ptr [rbx + 0x604]
0000000140cbf196  f30f11ab08060000     movss    dword ptr [rbx + 0x608], xmm5
0000000140cbf19e  f3440f11ab5c060000   movss    dword ptr [rbx + 0x65c], xmm13
0000000140cbf1a7  f30f118b04060000     movss    dword ptr [rbx + 0x604], xmm1
0000000140cbf1af  0f288c24c0010000     movaps   xmm1, xmmword ptr [rsp + 0x1c0]
0000000140cbf1b7  0f2fd1               comiss   xmm2, xmm1
0000000140cbf1ba  f30f119b60060000     movss    dword ptr [rbx + 0x660], xmm3
0000000140cbf1c2  0f108338060000       movups   xmm0, xmmword ptr [rbx + 0x638]
0000000140cbf1c9  0f59c3               mulps    xmm0, xmm3
0000000140cbf1cc  0f118338060000       movups   xmmword ptr [rbx + 0x638], xmm0
0000000140cbf1d3  7309                 jae      0x140cbf1de
0000000140cbf1d5  0f28c2               movaps   xmm0, xmm2
0000000140cbf1d8  0f28d1               movaps   xmm2, xmm1
0000000140cbf1db  0f28c8               movaps   xmm1, xmm0
0000000140cbf1de  0f289c24f0010000     movaps   xmm3, xmmword ptr [rsp + 0x1f0]
0000000140cbf1e6  0f28a42400020000     movaps   xmm4, xmmword ptr [rsp + 0x200]
0000000140cbf1ee  0f2fe3               comiss   xmm4, xmm3
0000000140cbf1f1  7309                 jae      0x140cbf1fc
0000000140cbf1f3  0f28c4               movaps   xmm0, xmm4
0000000140cbf1f6  0f28e3               movaps   xmm4, xmm3
0000000140cbf1f9  0f28d8               movaps   xmm3, xmm0
0000000140cbf1fc  f30f1005b4522c02     movss    xmm0, dword ptr [rip + 0x22c52b4]
0000000140cbf204  0f28ac24d0010000     movaps   xmm5, xmmword ptr [rsp + 0x1d0]
0000000140cbf20c  f30f103de41d2c02     movss    xmm7, dword ptr [rip + 0x22c1de4]
0000000140cbf214  f30f59c8             mulss    xmm1, xmm0
0000000140cbf218  f30f59e8             mulss    xmm5, xmm0
0000000140cbf21c  f30f118b70060000     movss    dword ptr [rbx + 0x670], xmm1
0000000140cbf224  0f288c2410020000     movaps   xmm1, xmmword ptr [rsp + 0x210]
0000000140cbf22c  f30f59c8             mulss    xmm1, xmm0
0000000140cbf230  f30f59d0             mulss    xmm2, xmm0
0000000140cbf234  f30f59d8             mulss    xmm3, xmm0
0000000140cbf238  f30f59e0             mulss    xmm4, xmm0
0000000140cbf23c  0f28842420020000     movaps   xmm0, xmmword ptr [rsp + 0x220]
0000000140cbf244  0f2f05cd313e02       comiss   xmm0, dword ptr [rip + 0x23e31cd]
0000000140cbf24b  f30f118b78060000     movss    dword ptr [rbx + 0x678], xmm1
0000000140cbf253  f30f11ab6c060000     movss    dword ptr [rbx + 0x66c], xmm5
0000000140cbf25b  f30f119374060000     movss    dword ptr [rbx + 0x674], xmm2
0000000140cbf263  f30f119b7c060000     movss    dword ptr [rbx + 0x67c], xmm3
0000000140cbf26b  f30f11a380060000     movss    dword ptr [rbx + 0x680], xmm4
0000000140cbf273  7306                 jae      0x140cbf27b
0000000140cbf275  f30f5cc7             subss    xmm0, xmm7
0000000140cbf279  eb04                 jmp      0x140cbf27f
0000000140cbf27b  f30f58c7             addss    xmm0, xmm7
0000000140cbf27f  488b4b08             mov      rcx, qword ptr [rbx + 8]
0000000140cbf283  48be28a398471a42e201 movabs   rsi, 0x1e2421a4798a328
0000000140cbf28d  4803ce               add      rcx, rsi
0000000140cbf290  49be0d1708b33c9e37e1 movabs   r14, 0xe1379e3cb308170d
0000000140cbf29a  48c1c922             ror      rcx, 0x22
0000000140cbf29e  b25d                 mov      dl, 0x5d
0000000140cbf2a0  f30f2cc0             cvttss2si eax, xmm0
0000000140cbf2a4  4933ce               xor      rcx, r14
0000000140cbf2a7  48c1c92b             ror      rcx, 0x2b
0000000140cbf2ab  66898350060000       mov      word ptr [rbx + 0x650], ax
0000000140cbf2b2  e8c9e4f900           call     0x141c5d780
0000000140cbf2b7  84c0                 test     al, al
0000000140cbf2b9  745d                 je       0x140cbf318
0000000140cbf2bb  4038bb54060000       cmp      byte ptr [rbx + 0x654], dil
0000000140cbf2c2  7454                 je       0x140cbf318
0000000140cbf2c4  0f28c7               movaps   xmm0, xmm7
0000000140cbf2c7  0f28d8               movaps   xmm3, xmm0
0000000140cbf2ca  0f28c8               movaps   xmm1, xmm0
0000000140cbf2cd  f30f5d9b44040000     minss    xmm3, dword ptr [rbx + 0x444]
0000000140cbf2d5  f30f5d8b50040000     minss    xmm1, dword ptr [rbx + 0x450]
0000000140cbf2dd  f30f119ba4050000     movss    dword ptr [rbx + 0x5a4], xmm3
0000000140cbf2e5  f30f101d0f1d2c02     movss    xmm3, dword ptr [rip + 0x22c1d0f]
0000000140cbf2ed  f30f118bb0050000     movss    dword ptr [rbx + 0x5b0], xmm1
0000000140cbf2f5  0f28cb               movaps   xmm1, xmm3
0000000140cbf2f8  f30f5d8b4c040000     minss    xmm1, dword ptr [rbx + 0x44c]
0000000140cbf300  f30f5d9b40040000     minss    xmm3, dword ptr [rbx + 0x440]
0000000140cbf308  f30f118bac050000     movss    dword ptr [rbx + 0x5ac], xmm1
0000000140cbf310  f30f119ba0050000     movss    dword ptr [rbx + 0x5a0], xmm3
0000000140cbf318  0f28842430020000     movaps   xmm0, xmmword ptr [rsp + 0x230]
0000000140cbf320  f30f598378050000     mulss    xmm0, dword ptr [rbx + 0x578]
0000000140cbf328  8b8b78080000         mov      ecx, dword ptr [rbx + 0x878]
0000000140cbf32e  0f28bc24f0020000     movaps   xmm7, xmmword ptr [rsp + 0x2f0]
0000000140cbf336  f30f118378050000     movss    dword ptr [rbx + 0x578], xmm0
0000000140cbf33e  0f28842440020000     movaps   xmm0, xmmword ptr [rsp + 0x240]
0000000140cbf346  f30f59837c050000     mulss    xmm0, dword ptr [rbx + 0x57c]
0000000140cbf34e  f30f11837c050000     movss    dword ptr [rbx + 0x57c], xmm0
0000000140cbf356  0f28842450020000     movaps   xmm0, xmmword ptr [rsp + 0x250]
0000000140cbf35e  f30f598380050000     mulss    xmm0, dword ptr [rbx + 0x580]
0000000140cbf366  f30f118380050000     movss    dword ptr [rbx + 0x580], xmm0
0000000140cbf36e  0f28442450           movaps   xmm0, xmmword ptr [rsp + 0x50]
0000000140cbf373  f30f598384050000     mulss    xmm0, dword ptr [rbx + 0x584]
0000000140cbf37b  f30f118384050000     movss    dword ptr [rbx + 0x584], xmm0
0000000140cbf383  0f28442460           movaps   xmm0, xmmword ptr [rsp + 0x60]
0000000140cbf388  f30f598388050000     mulss    xmm0, dword ptr [rbx + 0x588]
0000000140cbf390  f30f118388050000     movss    dword ptr [rbx + 0x588], xmm0
0000000140cbf398  0f28842460020000     movaps   xmm0, xmmword ptr [rsp + 0x260]
0000000140cbf3a0  f30f59838c050000     mulss    xmm0, dword ptr [rbx + 0x58c]
0000000140cbf3a8  f30f11838c050000     movss    dword ptr [rbx + 0x58c], xmm0
0000000140cbf3b0  85c9                 test     ecx, ecx
0000000140cbf3b2  7e1f                 jle      0x140cbf3d3
0000000140cbf3b4  488b8370080000       mov      rax, qword ptr [rbx + 0x870]
0000000140cbf3bb  8b93e4000000         mov      edx, dword ptr [rbx + 0xe4]
0000000140cbf3c1  4883c01c             add      rax, 0x1c
0000000140cbf3c5  3910                 cmp      dword ptr [rax], edx
0000000140cbf3c7  7715                 ja       0x140cbf3de
0000000140cbf3c9  ffc7                 inc      edi
0000000140cbf3cb  4883c038             add      rax, 0x38
0000000140cbf3cf  3bf9                 cmp      edi, ecx
0000000140cbf3d1  7cf2                 jl       0x140cbf3c5
0000000140cbf3d3  488b03               mov      rax, qword ptr [rbx]
0000000140cbf3d6  33d2                 xor      edx, edx
0000000140cbf3d8  488bcb               mov      rcx, rbx
0000000140cbf3db  ff5068               call     qword ptr [rax + 0x68]
0000000140cbf3de  f30f108b10060000     movss    xmm1, dword ptr [rbx + 0x610]
0000000140cbf3e6  488bcb               mov      rcx, rbx
0000000140cbf3e9  e8929dfeff           call     0x140ca9180
0000000140cbf3ee  0f288424b0010000     movaps   xmm0, xmmword ptr [rsp + 0x1b0]
0000000140cbf3f6  48bf21782cdd67461872 movabs   rdi, 0x72184667dd2c7821
0000000140cbf400  0f2fc6               comiss   xmm0, xmm6
0000000140cbf403  49bf9937f5229b26f38e movabs   r15, 0x8ef3269b22f53799
0000000140cbf40d  49bcf7bc6eda03141746 movabs   r12, 0x46171403da6ebcf7
0000000140cbf417  f30f10842440030000   movss    xmm0, dword ptr [rsp + 0x340]
0000000140cbf420  0f97c0               seta     al
0000000140cbf423  0f2e8360060000       ucomiss  xmm0, dword ptr [rbx + 0x660]
0000000140cbf42a  88837b1a0000         mov      byte ptr [rbx + 0x1a7b], al
0000000140cbf430  743b                 je       0x140cbf46d
0000000140cbf432  488b4b08             mov      rcx, qword ptr [rbx + 8]
0000000140cbf436  4803ce               add      rcx, rsi
0000000140cbf439  48c1c922             ror      rcx, 0x22
0000000140cbf43d  4933ce               xor      rcx, r14
0000000140cbf440  48c1c92b             ror      rcx, 0x2b
0000000140cbf444  488b4928             mov      rcx, qword ptr [rcx + 0x28]
0000000140cbf448  482bcf               sub      rcx, rdi
0000000140cbf44b  4933cf               xor      rcx, r15
0000000140cbf44e  492bcc               sub      rcx, r12
0000000140cbf451  e85a9af6ff           call     0x140c28eb0
0000000140cbf456  4885c0               test     rax, rax
0000000140cbf459  7412                 je       0x140cbf46d
0000000140cbf45b  488b08               mov      rcx, qword ptr [rax]
0000000140cbf45e  ba11000000           mov      edx, 0x11
0000000140cbf463  4c8b4118             mov      r8, qword ptr [rcx + 0x18]
0000000140cbf467  488bc8               mov      rcx, rax
0000000140cbf46a  41ffd0               call     r8
0000000140cbf46d  f30f10842448030000   movss    xmm0, dword ptr [rsp + 0x348]
0000000140cbf476  0f2e8364060000       ucomiss  xmm0, dword ptr [rbx + 0x664]
0000000140cbf47d  743b                 je       0x140cbf4ba
0000000140cbf47f  488b4b08             mov      rcx, qword ptr [rbx + 8]
0000000140cbf483  4803ce               add      rcx, rsi
0000000140cbf486  48c1c922             ror      rcx, 0x22
0000000140cbf48a  4933ce               xor      rcx, r14
0000000140cbf48d  48c1c92b             ror      rcx, 0x2b
0000000140cbf491  488b4928             mov      rcx, qword ptr [rcx + 0x28]
0000000140cbf495  482bcf               sub      rcx, rdi
0000000140cbf498  4933cf               xor      rcx, r15
0000000140cbf49b  492bcc               sub      rcx, r12
0000000140cbf49e  e80d9af6ff           call     0x140c28eb0
0000000140cbf4a3  4885c0               test     rax, rax
0000000140cbf4a6  7412                 je       0x140cbf4ba
0000000140cbf4a8  488b08               mov      rcx, qword ptr [rax]
0000000140cbf4ab  ba12000000           mov      edx, 0x12
0000000140cbf4b0  4c8b4118             mov      r8, qword ptr [rcx + 0x18]
0000000140cbf4b4  488bc8               mov      rcx, rax
0000000140cbf4b7  41ffd0               call     r8
0000000140cbf4ba  0fb79350060000       movzx    edx, word ptr [rbx + 0x650]
0000000140cbf4c1  4c8bbc2410030000     mov      r15, qword ptr [rsp + 0x310]
0000000140cbf4c9  663bd5               cmp      dx, bp
0000000140cbf4cc  488bac2450030000     mov      rbp, qword ptr [rsp + 0x350]
0000000140cbf4d4  4c8bb42418030000     mov      r14, qword ptr [rsp + 0x318]
0000000140cbf4dc  4c8ba42458030000     mov      r12, qword ptr [rsp + 0x358]
0000000140cbf4e4  740c                 je       0x140cbf4f2
0000000140cbf4e6  488b8bd81a0000       mov      rcx, qword ptr [rbx + 0x1ad8]
0000000140cbf4ed  e89edcff01           call     0x142cbd190
0000000140cbf4f2  0f28b42400030000     movaps   xmm6, xmmword ptr [rsp + 0x300]
0000000140cbf4fa  440f28ac2490020000   movaps   xmm13, xmmword ptr [rsp + 0x290]
0000000140cbf503  4881c420030000       add      rsp, 0x320
0000000140cbf50a  5f                   pop      rdi
0000000140cbf50b  5e                   pop      rsi
0000000140cbf50c  5b                   pop      rbx
0000000140cbf50d  c3                   ret      
0000000140cbf50e  6690                 nop      
0000000140cbf510  27                   .byte    0x27
0000000140cbf511  d0cb                 ror      bl, 1
0000000140cbf513  0047d1               add      byte ptr [rdi - 0x2f], al
0000000140cbf516  cb                   retf     
0000000140cbf517  0018                 add      byte ptr [rax], bl
0000000140cbf519  d2cb                 ror      bl, cl
0000000140cbf51b  00f3                 add      bl, dh
0000000140cbf51d  d2cb                 ror      bl, cl
0000000140cbf51f  00ce                 add      dh, cl
0000000140cbf521  d3cb                 ror      ebx, cl
0000000140cbf523  00a9d4cb0084         add      byte ptr [rcx - 0x7bff342c], ch
0000000140cbf529  d5                   .byte    0xd5
0000000140cbf52a  cb                   retf     
0000000140cbf52b  0048d6               add      byte ptr [rax - 0x2a], cl
0000000140cbf52e  cb                   retf     
0000000140cbf52f  0023                 add      byte ptr [rbx], ah
0000000140cbf531  d7                   xlatb    
0000000140cbf532  cb                   retf     
0000000140cbf533  00fe                 add      dh, bh
0000000140cbf535  d7                   xlatb    
0000000140cbf536  cb                   retf     
0000000140cbf537  00c0                 add      al, al
0000000140cbf539  d8cb                 fmul     st(3)
0000000140cbf53b  00a0d9cb0080         add      byte ptr [rax - 0x7fff3427], ah
0000000140cbf541  dacb                 fcmove   st(0), st(3)
0000000140cbf543  0060db               add      byte ptr [rax - 0x25], ah
0000000140cbf546  cb                   retf     
0000000140cbf547  0040dc               add      byte ptr [rax - 0x24], al
0000000140cbf54a  cb                   retf     
0000000140cbf54b  0020                 add      byte ptr [rax], ah
0000000140cbf54d  dd                   .byte    0xdd
0000000140cbf54e  cb                   retf     
0000000140cbf54f  0000                 add      byte ptr [rax], al
0000000140cbf551  decb                 fmulp    st(3)
0000000140cbf553  005fd0               add      byte ptr [rdi - 0x30], bl
0000000140cbf556  cb                   retf     
0000000140cbf557  005fd0               add      byte ptr [rdi - 0x30], bl
0000000140cbf55a  cb                   retf     
0000000140cbf55b  005fd0               add      byte ptr [rdi - 0x30], bl
0000000140cbf55e  cb                   retf     
0000000140cbf55f  005fd0               add      byte ptr [rdi - 0x30], bl
0000000140cbf562  cb                   retf     
0000000140cbf563  005fd0               add      byte ptr [rdi - 0x30], bl
0000000140cbf566  cb                   retf     
0000000140cbf567  00e0                 add      al, ah
0000000140cbf569  decb                 fmulp    st(3)
0000000140cbf56b  00c0                 add      al, al
0000000140cbf56d  df                   .byte    0xdf
0000000140cbf56e  cb                   retf     
0000000140cbf56f  00a0e0cb0080         add      byte ptr [rax - 0x7fff3420], ah
0000000140cbf575  e1cb                 loope    0x140cbf542
0000000140cbf577  0060e2               add      byte ptr [rax - 0x1e], ah
0000000140cbf57a  cb                   retf     
0000000140cbf57b  0041e3               add      byte ptr [rcx - 0x1d], al
0000000140cbf57e  cb                   retf     
0000000140cbf57f  0000                 add      byte ptr [rax], al
0000000140cbf581  e4cb                 in       al, 0xcb
0000000140cbf583  00d4                 add      ah, dl
0000000140cbf585  e4cb                 in       al, 0xcb
0000000140cbf587  0098e5cb0037         add      byte ptr [rax + 0x3700cbe5], bl
0000000140cbf58d  e6cb                 out      0xcb, al
0000000140cbf58f  00d6                 add      dh, dl
0000000140cbf591  e6cb                 out      0xcb, al
0000000140cbf593  0075e7               add      byte ptr [rbp - 0x19], dh
0000000140cbf596  cb                   retf     
0000000140cbf597  005fd0               add      byte ptr [rdi - 0x30], bl
0000000140cbf59a  cb                   retf     
0000000140cbf59b  005fd0               add      byte ptr [rdi - 0x30], bl
0000000140cbf59e  cb                   retf     
0000000140cbf59f  005fd0               add      byte ptr [rdi - 0x30], bl
0000000140cbf5a2  cb                   retf     
0000000140cbf5a3  005fd0               add      byte ptr [rdi - 0x30], bl
0000000140cbf5a6  cb                   retf     
0000000140cbf5a7  005fd0               add      byte ptr [rdi - 0x30], bl
0000000140cbf5aa  cb                   retf     
0000000140cbf5ab  0014e8               add      byte ptr [rax + rbp*8], dl
0000000140cbf5ae  cb                   retf     
0000000140cbf5af  00a8e8cb0097         add      byte ptr [rax - 0x68ff3418], ch
0000000140cbf5b5  e9cb0036ea           jmp      0x12b01f685
0000000140cbf5ba  cb                   retf     
0000000140cbf5bb  00d5                 add      ch, dl
0000000140cbf5bd  ea                   .byte    0xea
0000000140cbf5be  cb                   retf     
0000000140cbf5bf  0074ebcb             add      byte ptr [rbx + rbp*8 - 0x35], dh
0000000140cbf5c3  0040ec               add      byte ptr [rax - 0x14], al
0000000140cbf5c6  cb                   retf     
0000000140cbf5c7  0009                 add      byte ptr [rcx], cl
0000000140cbf5c9  ed                   in       eax, dx
0000000140cbf5ca  cb                   retf     
0000000140cbf5cb  0041d0               add      byte ptr [rcx - 0x30], al
0000000140cbf5ce  cb                   retf     
0000000140cbf5cf  00a7d0cb00b5         add      byte ptr [rdi - 0x4aff3430], ah
0000000140cbf5d5  d0cb                 ror      bl, 1
0000000140cbf5d7  00c0                 add      al, al
0000000140cbf5d9  d0cb                 ror      bl, 1
0000000140cbf5db  00e2                 add      dl, ah
0000000140cbf5dd  d0cb                 ror      bl, 1
0000000140cbf5df  0004d1               add      byte ptr [rcx + rdx*8], al
0000000140cbf5e2  cb                   retf     
0000000140cbf5e3  0065d1               add      byte ptr [rbp - 0x2f], ah
0000000140cbf5e6  cb                   retf     
0000000140cbf5e7  007ed1               add      byte ptr [rsi - 0x2f], bh
0000000140cbf5ea  cb                   retf     
0000000140cbf5eb  0097d1cb00a5         add      byte ptr [rdi - 0x5aff342f], dl
0000000140cbf5f1  d1cb                 ror      ebx, 1
0000000140cbf5f3  00c7                 add      bh, al
0000000140cbf5f5  d1cb                 ror      ebx, 1
0000000140cbf5f7  00e9                 add      cl, ch
0000000140cbf5f9  d1cb                 ror      ebx, 1
0000000140cbf5fb  0036                 add      byte ptr [rsi], dh
0000000140cbf5fd  d2cb                 ror      bl, cl
0000000140cbf5ff  004fd2               add      byte ptr [rdi - 0x2e], cl
0000000140cbf602  cb                   retf     
0000000140cbf603  0068d2               add      byte ptr [rax - 0x2e], ch
0000000140cbf606  cb                   retf     
0000000140cbf607  0076d2               add      byte ptr [rsi - 0x2e], dh
0000000140cbf60a  cb                   retf     
0000000140cbf60b  009dd2cb00c4         add      byte ptr [rbp - 0x3bff342e], bl
0000000140cbf611  d2cb                 ror      bl, cl
0000000140cbf613  0011                 add      byte ptr [rcx], dl
0000000140cbf615  d3cb                 ror      ebx, cl
0000000140cbf617  002a                 add      byte ptr [rdx], ch
0000000140cbf619  d3cb                 ror      ebx, cl
0000000140cbf61b  0043d3               add      byte ptr [rbx - 0x2d], al
0000000140cbf61e  cb                   retf     
0000000140cbf61f  0051d3               add      byte ptr [rcx - 0x2d], dl
0000000140cbf622  cb                   retf     
0000000140cbf623  0078d3               add      byte ptr [rax - 0x2d], bh
0000000140cbf626  cb                   retf     
0000000140cbf627  009fd3cb00ec         add      byte ptr [rdi - 0x13ff342d], bl
0000000140cbf62d  d3cb                 ror      ebx, cl
0000000140cbf62f  0005d4cb001e         add      byte ptr [rip + 0x1e00cbd4], al
0000000140cbf635  d4                   .byte    0xd4
0000000140cbf636  cb                   retf     
0000000140cbf637  002cd4               add      byte ptr [rsp + rdx*8], ch
0000000140cbf63a  cb                   retf     
0000000140cbf63b  0053d4               add      byte ptr [rbx - 0x2c], dl
0000000140cbf63e  cb                   retf     
0000000140cbf63f  007ad4               add      byte ptr [rdx - 0x2c], bh
0000000140cbf642  cb                   retf     
0000000140cbf643  00c7                 add      bh, al
0000000140cbf645  d4                   .byte    0xd4
0000000140cbf646  cb                   retf     
0000000140cbf647  00e0                 add      al, ah
0000000140cbf649  d4                   .byte    0xd4
0000000140cbf64a  cb                   retf     
0000000140cbf64b  00f9                 add      cl, bh
0000000140cbf64d  d4                   .byte    0xd4
0000000140cbf64e  cb                   retf     
0000000140cbf64f  0007                 add      byte ptr [rdi], al
0000000140cbf651  d5                   .byte    0xd5
0000000140cbf652  cb                   retf     
0000000140cbf653  002e                 add      byte ptr [rsi], ch
0000000140cbf655  d5                   .byte    0xd5
0000000140cbf656  cb                   retf     
0000000140cbf657  0055d5               add      byte ptr [rbp - 0x2b], dl
0000000140cbf65a  cb                   retf     
0000000140cbf65b  00a2d5cb00b0         add      byte ptr [rdx - 0x4fff342b], ah
0000000140cbf661  d5                   .byte    0xd5
0000000140cbf662  cb                   retf     
0000000140cbf663  00bed5cb00cb         add      byte ptr [rsi - 0x34ff342b], bh
0000000140cbf669  d5                   .byte    0xd5
0000000140cbf66a  cb                   retf     
0000000140cbf66b  00f0                 add      al, dh
0000000140cbf66d  d5                   .byte    0xd5
0000000140cbf66e  cb                   retf     
0000000140cbf66f  0010                 add      byte ptr [rax], dl
0000000140cbf671  d6                   .byte    0xd6
0000000140cbf672  cb                   retf     
0000000140cbf673  0066d6               add      byte ptr [rsi - 0x2a], ah
0000000140cbf676  cb                   retf     
0000000140cbf677  007fd6               add      byte ptr [rdi - 0x2a], bh
0000000140cbf67a  cb                   retf     
0000000140cbf67b  0098d6cb00a6         add      byte ptr [rax - 0x59ff342a], bl
0000000140cbf681  d6                   .byte    0xd6
0000000140cbf682  cb                   retf     
0000000140cbf683  00cd                 add      ch, cl
0000000140cbf685  d6                   .byte    0xd6
0000000140cbf686  cb                   retf     
0000000140cbf687  00f4                 add      ah, dh
0000000140cbf689  d6                   .byte    0xd6
0000000140cbf68a  cb                   retf     
0000000140cbf68b  0041d7               add      byte ptr [rcx - 0x29], al
0000000140cbf68e  cb                   retf     
0000000140cbf68f  005ad7               add      byte ptr [rdx - 0x29], bl
0000000140cbf692  cb                   retf     
0000000140cbf693  0073d7               add      byte ptr [rbx - 0x29], dh
0000000140cbf696  cb                   retf     
0000000140cbf697  0081d7cb00a8         add      byte ptr [rcx - 0x57ff3429], al
0000000140cbf69d  d7                   xlatb    
0000000140cbf69e  cb                   retf     
0000000140cbf69f  00cf                 add      bh, cl
0000000140cbf6a1  d7                   xlatb    
0000000140cbf6a2  cb                   retf     
0000000140cbf6a3  001cd8               add      byte ptr [rax + rbx*8], bl
0000000140cbf6a6  cb                   retf     
0000000140cbf6a7  002a                 add      byte ptr [rdx], ch
0000000140cbf6a9  d8cb                 fmul     st(3)
0000000140cbf6ab  0038                 add      byte ptr [rax], bh
0000000140cbf6ad  d8cb                 fmul     st(3)
0000000140cbf6af  0045d8               add      byte ptr [rbp - 0x28], al
0000000140cbf6b2  cb                   retf     
0000000140cbf6b3  006ad8               add      byte ptr [rdx - 0x28], ch
0000000140cbf6b6  cb                   retf     
0000000140cbf6b7  008ad8cb00de         add      byte ptr [rdx - 0x21ff3428], cl
0000000140cbf6bd  d8cb                 fmul     st(3)
0000000140cbf6bf  00fc                 add      ah, bh
0000000140cbf6c1  d8cb                 fmul     st(3)
0000000140cbf6c3  0015d9cb0023         add      byte ptr [rip + 0x2300cbd9], dl
0000000140cbf6c9  d9cb                 fxch     st(3)
0000000140cbf6cb  004ad9               add      byte ptr [rdx - 0x27], cl
0000000140cbf6ce  cb                   retf     
0000000140cbf6cf  0071d9               add      byte ptr [rcx - 0x27], dh
0000000140cbf6d2  cb                   retf     
0000000140cbf6d3  00bed9cb00d7         add      byte ptr [rsi - 0x28ff3427], bh
0000000140cbf6d9  d9cb                 fxch     st(3)
0000000140cbf6db  00f5                 add      ch, dh
0000000140cbf6dd  d9cb                 fxch     st(3)
0000000140cbf6df  0003                 add      byte ptr [rbx], al
0000000140cbf6e1  dacb                 fcmove   st(0), st(3)
0000000140cbf6e3  002a                 add      byte ptr [rdx], ch
0000000140cbf6e5  dacb                 fcmove   st(0), st(3)
0000000140cbf6e7  0051da               add      byte ptr [rcx - 0x26], dl
0000000140cbf6ea  cb                   retf     
0000000140cbf6eb  009edacb00b7         add      byte ptr [rsi - 0x48ff3426], bl
0000000140cbf6f1  dacb                 fcmove   st(0), st(3)
0000000140cbf6f3  00d5                 add      ch, dl
0000000140cbf6f5  dacb                 fcmove   st(0), st(3)
0000000140cbf6f7  00e3                 add      bl, ah
0000000140cbf6f9  dacb                 fcmove   st(0), st(3)
0000000140cbf6fb  000a                 add      byte ptr [rdx], cl
0000000140cbf6fd  dbcb                 fcmovne  st(0), st(3)
0000000140cbf6ff  0031                 add      byte ptr [rcx], dh
0000000140cbf701  dbcb                 fcmovne  st(0), st(3)
0000000140cbf703  007edb               add      byte ptr [rsi - 0x25], bh
0000000140cbf706  cb                   retf     
0000000140cbf707  0097dbcb00b5         add      byte ptr [rdi - 0x4aff3425], dl
0000000140cbf70d  dbcb                 fcmovne  st(0), st(3)
0000000140cbf70f  00c3                 add      bl, al
0000000140cbf711  dbcb                 fcmovne  st(0), st(3)
0000000140cbf713  00ea                 add      dl, ch
0000000140cbf715  dbcb                 fcmovne  st(0), st(3)
0000000140cbf717  0011                 add      byte ptr [rcx], dl
0000000140cbf719  dccb                 fmul     st(3), st(0)
0000000140cbf71b  005edc               add      byte ptr [rsi - 0x24], bl
0000000140cbf71e  cb                   retf     
0000000140cbf71f  0077dc               add      byte ptr [rdi - 0x24], dh
0000000140cbf722  cb                   retf     
0000000140cbf723  0095dccb00a3         add      byte ptr [rbp - 0x5cff3424], dl
0000000140cbf729  dccb                 fmul     st(3), st(0)
0000000140cbf72b  00ca                 add      dl, cl
0000000140cbf72d  dccb                 fmul     st(3), st(0)
0000000140cbf72f  00f1                 add      cl, dh
0000000140cbf731  dccb                 fmul     st(3), st(0)
0000000140cbf733  003e                 add      byte ptr [rsi], bh
0000000140cbf735  dd                   .byte    0xdd
0000000140cbf736  cb                   retf     
0000000140cbf737  0057dd               add      byte ptr [rdi - 0x23], dl
0000000140cbf73a  cb                   retf     
0000000140cbf73b  0075dd               add      byte ptr [rbp - 0x23], dh
0000000140cbf73e  cb                   retf     
0000000140cbf73f  0083ddcb00aa         add      byte ptr [rbx - 0x55ff3423], al
0000000140cbf745  dd                   .byte    0xdd
0000000140cbf746  cb                   retf     
0000000140cbf747  00d1                 add      cl, dl
0000000140cbf749  dd                   .byte    0xdd
0000000140cbf74a  cb                   retf     
0000000140cbf74b  001e                 add      byte ptr [rsi], bl
0000000140cbf74d  decb                 fmulp    st(3)
0000000140cbf74f  0037                 add      byte ptr [rdi], dh
0000000140cbf751  decb                 fmulp    st(3)
0000000140cbf753  0055de               add      byte ptr [rbp - 0x22], dl
0000000140cbf756  cb                   retf     
0000000140cbf757  0063de               add      byte ptr [rbx - 0x22], ah
0000000140cbf75a  cb                   retf     
0000000140cbf75b  008adecb00b1         add      byte ptr [rdx - 0x4eff3422], cl
0000000140cbf761  decb                 fmulp    st(3)
0000000140cbf763  00fe                 add      dh, bh
0000000140cbf765  decb                 fmulp    st(3)
0000000140cbf767  0017                 add      byte ptr [rdi], dl
0000000140cbf769  df                   .byte    0xdf
0000000140cbf76a  cb                   retf     
0000000140cbf76b  0035dfcb0043         add      byte ptr [rip + 0x4300cbdf], dh
0000000140cbf771  df                   .byte    0xdf
0000000140cbf772  cb                   retf     
0000000140cbf773  006adf               add      byte ptr [rdx - 0x21], ch
0000000140cbf776  cb                   retf     
0000000140cbf777  0091dfcb00de         add      byte ptr [rcx - 0x21ff3421], dl
0000000140cbf77d  df                   .byte    0xdf
0000000140cbf77e  cb                   retf     
0000000140cbf77f  00f7                 add      bh, dh
0000000140cbf781  df                   .byte    0xdf
0000000140cbf782  cb                   retf     
0000000140cbf783  0015e0cb0023         add      byte ptr [rip + 0x2300cbe0], dl
0000000140cbf789  e0cb                 loopne   0x140cbf756
0000000140cbf78b  004ae0               add      byte ptr [rdx - 0x20], cl
0000000140cbf78e  cb                   retf     
0000000140cbf78f  0071e0               add      byte ptr [rcx - 0x20], dh
0000000140cbf792  cb                   retf     
0000000140cbf793  00bee0cb00d7         add      byte ptr [rsi - 0x28ff3420], bh
0000000140cbf799  e0cb                 loopne   0x140cbf766
0000000140cbf79b  00f5                 add      ch, dh
0000000140cbf79d  e0cb                 loopne   0x140cbf76a
0000000140cbf79f  0003                 add      byte ptr [rbx], al
0000000140cbf7a1  e1cb                 loope    0x140cbf76e
0000000140cbf7a3  002a                 add      byte ptr [rdx], ch
0000000140cbf7a5  e1cb                 loope    0x140cbf772
0000000140cbf7a7  0051e1               add      byte ptr [rcx - 0x1f], dl
0000000140cbf7aa  cb                   retf     
0000000140cbf7ab  009ee1cb00b7         add      byte ptr [rsi - 0x48ff341f], bl
0000000140cbf7b1  e1cb                 loope    0x140cbf77e
0000000140cbf7b3  00d5                 add      ch, dl
0000000140cbf7b5  e1cb                 loope    0x140cbf782
0000000140cbf7b7  00e3                 add      bl, ah
0000000140cbf7b9  e1cb                 loope    0x140cbf786
0000000140cbf7bb  000a                 add      byte ptr [rdx], cl
0000000140cbf7bd  e2cb                 loop     0x140cbf78a
0000000140cbf7bf  0031                 add      byte ptr [rcx], dh
0000000140cbf7c1  e2cb                 loop     0x140cbf78e
0000000140cbf7c3  007ae2               add      byte ptr [rdx - 0x1e], bh
0000000140cbf7c6  cb                   retf     
0000000140cbf7c7  008de2cb00a0         add      byte ptr [rbp - 0x5fff341e], cl
0000000140cbf7cd  e2cb                 loop     0x140cbf79a
0000000140cbf7cf  00b2e2cb00dc         add      byte ptr [rdx - 0x23ff341e], dh
0000000140cbf7d5  e2cb                 loop     0x140cbf7a2
0000000140cbf7d7  0001                 add      byte ptr [rcx], al
0000000140cbf7d9  e3cb                 jrcxz    0x140cbf7a6
0000000140cbf7db  005fe3               add      byte ptr [rdi - 0x1d], bl
0000000140cbf7de  cb                   retf     
0000000140cbf7df  0072e3               add      byte ptr [rdx - 0x1d], dh
0000000140cbf7e2  cb                   retf     
0000000140cbf7e3  008ae3cb0095         add      byte ptr [rdx - 0x6aff341d], cl
0000000140cbf7e9  e3cb                 jrcxz    0x140cbf7b6
0000000140cbf7eb  00b6e3cb00d7         add      byte ptr [rsi - 0x28ff341d], dh
0000000140cbf7f1  e3cb                 jrcxz    0x140cbf7be
0000000140cbf7f3  001e                 add      byte ptr [rsi], bl
0000000140cbf7f5  e4cb                 in       al, 0xcb
0000000140cbf7f7  0031                 add      byte ptr [rcx], dh
0000000140cbf7f9  e4cb                 in       al, 0xcb
0000000140cbf7fb  0044e4cb             add      byte ptr [rsp + riz*8 - 0x35], al
0000000140cbf7ff  0055e4               add      byte ptr [rbp - 0x1c], dl
0000000140cbf802  cb                   retf     
0000000140cbf803  007fe4               add      byte ptr [rdi - 0x1c], bh
0000000140cbf806  cb                   retf     
0000000140cbf807  00aae4cb00f2         add      byte ptr [rdx - 0xdff341c], ch
0000000140cbf80d  e4cb                 in       al, 0xcb
0000000140cbf80f  0003                 add      byte ptr [rbx], al
0000000140cbf811  e5cb                 in       eax, 0xcb
0000000140cbf813  0014e5cb0024e5       add      byte ptr [riz*8 - 0x1adbff35], dl
0000000140cbf81a  cb                   retf     
0000000140cbf81b  0049e5               add      byte ptr [rcx - 0x1b], cl
0000000140cbf81e  cb                   retf     
0000000140cbf81f  0071e5               add      byte ptr [rcx - 0x1b], dh
0000000140cbf822  cb                   retf     
0000000140cbf823  00b6e5cb00c0         add      byte ptr [rsi - 0x3fff341b], dh
0000000140cbf829  e5cb                 in       eax, 0xcb
0000000140cbf82b  00ca                 add      dl, cl
0000000140cbf82d  e5cb                 in       eax, 0xcb
0000000140cbf82f  00d3                 add      bl, dl
0000000140cbf831  e5cb                 in       eax, 0xcb
0000000140cbf833  00f4                 add      ah, dh
0000000140cbf835  e5cb                 in       eax, 0xcb
0000000140cbf837  0016                 add      byte ptr [rsi], dl
0000000140cbf839  e6cb                 out      0xcb, al
0000000140cbf83b  0055e6               add      byte ptr [rbp - 0x1a], dl
0000000140cbf83e  cb                   retf     
0000000140cbf83f  005fe6               add      byte ptr [rdi - 0x1a], bl
0000000140cbf842  cb                   retf     
0000000140cbf843  0069e6               add      byte ptr [rcx - 0x1a], ch
0000000140cbf846  cb                   retf     
0000000140cbf847  0072e6               add      byte ptr [rdx - 0x1a], dh
0000000140cbf84a  cb                   retf     
0000000140cbf84b  0093e6cb00b5         add      byte ptr [rbx - 0x4aff341a], dl
0000000140cbf851  e6cb                 out      0xcb, al
0000000140cbf853  00f4                 add      ah, dh
0000000140cbf855  e6cb                 out      0xcb, al
0000000140cbf857  00fe                 add      dh, bh
0000000140cbf859  e6cb                 out      0xcb, al
0000000140cbf85b  0008                 add      byte ptr [rax], cl
0000000140cbf85d  e7cb                 out      0xcb, eax
0000000140cbf85f  0011                 add      byte ptr [rcx], dl
0000000140cbf861  e7cb                 out      0xcb, eax
0000000140cbf863  0032                 add      byte ptr [rdx], dh
0000000140cbf865  e7cb                 out      0xcb, eax
0000000140cbf867  0054e7cb             add      byte ptr [rdi + riz*8 - 0x35], dl
0000000140cbf86b  0093e7cb009d         add      byte ptr [rbx - 0x62ff3419], dl
0000000140cbf871  e7cb                 out      0xcb, eax
0000000140cbf873  00a7e7cb00b0         add      byte ptr [rdi - 0x4fff3419], ah
0000000140cbf879  e7cb                 out      0xcb, eax
0000000140cbf87b  00d1                 add      cl, dl
0000000140cbf87d  e7cb                 out      0xcb, eax
0000000140cbf87f  00f3                 add      bl, dh
0000000140cbf881  e7cb                 out      0xcb, eax
0000000140cbf883  0032                 add      byte ptr [rdx], dh
0000000140cbf885  e8cb003be8           call     0x12906f955
0000000140cbf88a  cb                   retf     
0000000140cbf88b  0044e8cb             add      byte ptr [rax + rbp*8 - 0x35], al
0000000140cbf88f  004ce8cb             add      byte ptr [rax + rbp*8 - 0x35], cl
0000000140cbf893  0069e8               add      byte ptr [rcx - 0x18], ch
0000000140cbf896  cb                   retf     
0000000140cbf897  0089e8cb00c6         add      byte ptr [rcx - 0x39ff3418], cl
0000000140cbf89d  e8cb00ebe8           call     0x129b6f96d
0000000140cbf8a2  cb                   retf     
0000000140cbf8a3  000ce9               add      byte ptr [rcx + rbp*8], cl
0000000140cbf8a6  cb                   retf     
0000000140cbf8a7  001a                 add      byte ptr [rdx], bl
0000000140cbf8a9  e9cb0041e9           jmp      0x12a0cf979
0000000140cbf8ae  cb                   retf     
0000000140cbf8af  0068e9               add      byte ptr [rax - 0x17], ch
0000000140cbf8b2  cb                   retf     
0000000140cbf8b3  00b5e9cb00bf         add      byte ptr [rbp - 0x40ff3417], dh
0000000140cbf8b9  e9cb00c9e9           jmp      0x12a94f989
0000000140cbf8be  cb                   retf     
0000000140cbf8bf  00d2                 add      dl, dl
0000000140cbf8c1  e9cb00f3e9           jmp      0x12abef991
0000000140cbf8c6  cb                   retf     
0000000140cbf8c7  0015eacb0054         add      byte ptr [rip + 0x5400cbea], dl
0000000140cbf8cd  ea                   .byte    0xea
0000000140cbf8ce  cb                   retf     
0000000140cbf8cf  005eea               add      byte ptr [rsi - 0x16], bl
0000000140cbf8d2  cb                   retf     
0000000140cbf8d3  0068ea               add      byte ptr [rax - 0x16], ch
0000000140cbf8d6  cb                   retf     
0000000140cbf8d7  0071ea               add      byte ptr [rcx - 0x16], dh
0000000140cbf8da  cb                   retf     
0000000140cbf8db  0092eacb00b4         add      byte ptr [rdx - 0x4bff3416], dl
0000000140cbf8e1  ea                   .byte    0xea
0000000140cbf8e2  cb                   retf     
0000000140cbf8e3  00f3                 add      bl, dh
0000000140cbf8e5  ea                   .byte    0xea
0000000140cbf8e6  cb                   retf     
0000000140cbf8e7  00fd                 add      ch, bh
0000000140cbf8e9  ea                   .byte    0xea
0000000140cbf8ea  cb                   retf     
0000000140cbf8eb  0007                 add      byte ptr [rdi], al
0000000140cbf8ed  ebcb                 jmp      0x140cbf8ba
0000000140cbf8ef  0010                 add      byte ptr [rax], dl
0000000140cbf8f1  ebcb                 jmp      0x140cbf8be
0000000140cbf8f3  0031                 add      byte ptr [rcx], dh
0000000140cbf8f5  ebcb                 jmp      0x140cbf8c2
0000000140cbf8f7  0053eb               add      byte ptr [rbx - 0x15], dl
0000000140cbf8fa  cb                   retf     
0000000140cbf8fb  0092ebcb00a0         add      byte ptr [rdx - 0x5fff3415], dl
0000000140cbf901  ebcb                 jmp      0x140cbf8ce
0000000140cbf903  00aeebcb00bb         add      byte ptr [rsi - 0x44ff3415], ch
0000000140cbf909  ebcb                 jmp      0x140cbf8d6
0000000140cbf90b  00dd                 add      ch, bl
0000000140cbf90d  ebcb                 jmp      0x140cbf8da
0000000140cbf90f  0002                 add      byte ptr [rdx], al
0000000140cbf911  ec                   in       al, dx
0000000140cbf912  cb                   retf     
0000000140cbf913  005eec               add      byte ptr [rsi - 0x14], bl
0000000140cbf916  cb                   retf     
0000000140cbf917  006ceccb             add      byte ptr [rsp + rbp*8 - 0x35], ch
0000000140cbf91b  007aec               add      byte ptr [rdx - 0x14], bh
0000000140cbf91e  cb                   retf     
0000000140cbf91f  0087eccb00a9         add      byte ptr [rdi - 0x56ff3414], al
0000000140cbf925  ec                   in       al, dx
0000000140cbf926  cb                   retf     
0000000140cbf927  00ce                 add      dh, cl
0000000140cbf929  ec                   in       al, dx
0000000140cbf92a  cb                   retf     
0000000140cbf92b  0027                 add      byte ptr [rdi], ah
0000000140cbf92d  ed                   in       eax, dx
0000000140cbf92e  cb                   retf     
0000000140cbf92f  0030                 add      byte ptr [rax], dh
0000000140cbf931  ed                   in       eax, dx
0000000140cbf932  cb                   retf     
0000000140cbf933  0039                 add      byte ptr [rcx], bh
0000000140cbf935  ed                   in       eax, dx
0000000140cbf936  cb                   retf     
0000000140cbf937  0041ed               add      byte ptr [rcx - 0x13], al
0000000140cbf93a  cb                   retf     
0000000140cbf93b  005eed               add      byte ptr [rsi - 0x13], bl
0000000140cbf93e  cb                   retf     
0000000140cbf93f  007eed               add      byte ptr [rsi - 0x13], bh
0000000140cbf942  cb                   retf     
0000000140cbf943  00                   .byte    0x00
