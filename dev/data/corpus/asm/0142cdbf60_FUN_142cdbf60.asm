; 0x142cdbf60..0x142cde1df linear .pdata disassembly
0000000142cdbf60  4c8bdc               mov      r11, rsp
0000000142cdbf63  55                   push     rbp
0000000142cdbf64  53                   push     rbx
0000000142cdbf65  56                   push     rsi
0000000142cdbf66  4154                 push     r12
0000000142cdbf68  498dab28fcffff       lea      rbp, [r11 - 0x3d8]
0000000142cdbf6f  4881ecb8040000       sub      rsp, 0x4b8
0000000142cdbf76  450f294388           movaps   xmmword ptr [r11 - 0x78], xmm8
0000000142cdbf7b  488b05be9fde00       mov      rax, qword ptr [rip + 0xde9fbe]
0000000142cdbf82  4833c4               xor      rax, rsp
0000000142cdbf85  488985e0020000       mov      qword ptr [rbp + 0x2e0], rax
0000000142cdbf8c  80b98800000000       cmp      byte ptr [rcx + 0x88], 0
0000000142cdbf93  498bd8               mov      rbx, r8
0000000142cdbf96  48895c2430           mov      qword ptr [rsp + 0x30], rbx
0000000142cdbf9b  440f28c3             movaps   xmm8, xmm3
0000000142cdbf9f  f30f115c2424         movss    dword ptr [rsp + 0x24], xmm3
0000000142cdbfa5  4c8be2               mov      r12, rdx
0000000142cdbfa8  4889542440           mov      qword ptr [rsp + 0x40], rdx
0000000142cdbfad  488bf1               mov      rsi, rcx
0000000142cdbfb0  0f8404220000         je       0x142cde1ba
0000000142cdbfb6  8b4124               mov      eax, dword ptr [rcx + 0x24]
0000000142cdbfb9  89442428             mov      dword ptr [rsp + 0x28], eax
0000000142cdbfbd  85c0                 test     eax, eax
0000000142cdbfbf  0f84f5210000         je       0x142cde1ba
0000000142cdbfc5  410f2973a8           movaps   xmmword ptr [r11 - 0x58], xmm6
0000000142cdbfca  0f57f6               xorps    xmm6, xmm6
0000000142cdbfcd  0f2fde               comiss   xmm3, xmm6
0000000142cdbfd0  450f29ab38ffffff     movaps   xmmword ptr [r11 - 0xc8], xmm13
0000000142cdbfd8  f3440f102d03eb2900   movss    xmm13, dword ptr [rip + 0x29eb03]
0000000142cdbfe1  450f29b328ffffff     movaps   xmmword ptr [r11 - 0xd8], xmm14
0000000142cdbfe9  760a                 jbe      0x142cdbff5
0000000142cdbfeb  410f28c5             movaps   xmm0, xmm13
0000000142cdbfef  f30f5ec3             divss    xmm0, xmm3
0000000142cdbff3  eb03                 jmp      0x142cdbff8
0000000142cdbff5  0f57c0               xorps    xmm0, xmm0
0000000142cdbff8  80b92101000000       cmp      byte ptr [rcx + 0x121], 0
0000000142cdbfff  440f28f0             movaps   xmm14, xmm0
0000000142cdc003  450fc6f600           shufps   xmm14, xmm14, 0
0000000142cdc008  440f2975d0           movaps   xmmword ptr [rbp - 0x30], xmm14
0000000142cdc00d  740d                 je       0x142cdc01c
0000000142cdc00f  80b92001000000       cmp      byte ptr [rcx + 0x120], 0
0000000142cdc016  0f8584210000         jne      0x142cde1a0
0000000142cdc01c  f30f1001             movss    xmm0, dword ptr [rcx]
0000000142cdc020  4889bc24b0040000     mov      qword ptr [rsp + 0x4b0], rdi
0000000142cdc028  4c89ac24a8040000     mov      qword ptr [rsp + 0x4a8], r13
0000000142cdc030  4533ed               xor      r13d, r13d
0000000142cdc033  4c89b424a0040000     mov      qword ptr [rsp + 0x4a0], r14
0000000142cdc03b  4c89bc2498040000     mov      qword ptr [rsp + 0x498], r15
0000000142cdc043  0f29bc2470040000     movaps   xmmword ptr [rsp + 0x470], xmm7
0000000142cdc04b  440f298c2450040000   movaps   xmmword ptr [rsp + 0x450], xmm9
0000000142cdc054  440f29942440040000   movaps   xmmword ptr [rsp + 0x440], xmm10
0000000142cdc05d  440f299c2430040000   movaps   xmmword ptr [rsp + 0x430], xmm11
0000000142cdc066  440f29a42420040000   movaps   xmmword ptr [rsp + 0x420], xmm12
0000000142cdc06f  0fc6c000             shufps   xmm0, xmm0, 0
0000000142cdc073  440f29bc24f0030000   movaps   xmmword ptr [rsp + 0x3f0], xmm15
0000000142cdc07c  66440f6f3dcb8a2a00   movdqa   xmm15, xmmword ptr [rip + 0x2a8acb]
0000000142cdc085  0f294550             movaps   xmmword ptr [rbp + 0x50], xmm0
0000000142cdc089  4438a989000000       cmp      byte ptr [rcx + 0x89], r13b
0000000142cdc090  0f84b0160000         je       0x142cdd746
0000000142cdc096  410f1000             movups   xmm0, xmmword ptr [r8]
0000000142cdc09a  0f118190000000       movups   xmmword ptr [rcx + 0x90], xmm0
0000000142cdc0a1  410f104810           movups   xmm1, xmmword ptr [r8 + 0x10]
0000000142cdc0a6  0f1189a0000000       movups   xmmword ptr [rcx + 0xa0], xmm1
0000000142cdc0ad  410f104020           movups   xmm0, xmmword ptr [r8 + 0x20]
0000000142cdc0b2  0f1181b0000000       movups   xmmword ptr [rcx + 0xb0], xmm0
0000000142cdc0b9  85c0                 test     eax, eax
0000000142cdc0bb  0f8e2c160000         jle      0x142cdd6ed
0000000142cdc0c1  66440f6f1d16a02a00   movdqa   xmm11, xmmword ptr [rip + 0x2aa016]
0000000142cdc0ca  458bf5               mov      r14d, r13d
0000000142cdc0cd  66440f6f258a4c4300   movdqa   xmm12, xmmword ptr [rip + 0x434c8a]
0000000142cdc0d6  41bfffff0000         mov      r15d, 0xffff
0000000142cdc0dc  66440f6f158b4c4300   movdqa   xmm10, xmmword ptr [rip + 0x434c8b]
0000000142cdc0e5  660f6f3db3562a00     movdqa   xmm7, xmmword ptr [rip + 0x2a56b3]
0000000142cdc0ed  66440f6f0d5a4c4300   movdqa   xmm9, xmmword ptr [rip + 0x434c5a]
0000000142cdc0f6  f30f10051a474300     movss    xmm0, dword ptr [rip + 0x43471a]
0000000142cdc0fe  f30f11442430         movss    dword ptr [rsp + 0x30], xmm0
0000000142cdc104  66440f7f5c2460       movdqa   xmmword ptr [rsp + 0x60], xmm11
0000000142cdc10b  66440f7f642470       movdqa   xmmword ptr [rsp + 0x70], xmm12
0000000142cdc112  66440f7f542440       movdqa   xmmword ptr [rsp + 0x40], xmm10
0000000142cdc119  660f7f7d90           movdqa   xmmword ptr [rbp - 0x70], xmm7
0000000142cdc11e  66440f7f4d80         movdqa   xmmword ptr [rbp - 0x80], xmm9
0000000142cdc124  488b5e18             mov      rbx, qword ptr [rsi + 0x18]
0000000142cdc128  498b7c1e34           mov      rdi, qword ptr [r14 + rbx + 0x34]
0000000142cdc12d  488bcf               mov      rcx, rdi
0000000142cdc130  e8eb87fdff           call     0x142cb4920
0000000142cdc135  88442420             mov      byte ptr [rsp + 0x20], al
0000000142cdc139  3c02                 cmp      al, 2
0000000142cdc13b  0f849a150000         je       0x142cdd6db
0000000142cdc141  488bcf               mov      rcx, rdi
0000000142cdc144  e8578afdff           call     0x142cb4ba0
0000000142cdc149  84c0                 test     al, al
0000000142cdc14b  7561                 jne      0x142cdc1ae
0000000142cdc14d  410fbf441e30         movsx    eax, word ptr [r14 + rbx + 0x30]
0000000142cdc153  488d9520020000       lea      rdx, [rbp + 0x220]
0000000142cdc15a  410faf442418         imul     eax, dword ptr [r12 + 0x18]
0000000142cdc160  4863c8               movsxd   rcx, eax
0000000142cdc163  498b0424             mov      rax, qword ptr [r12]
0000000142cdc167  0f100401             movups   xmm0, xmmword ptr [rcx + rax]
0000000142cdc16b  498b442408           mov      rax, qword ptr [r12 + 8]
0000000142cdc170  0f298520020000       movaps   xmmword ptr [rbp + 0x220], xmm0
0000000142cdc177  0f100401             movups   xmm0, xmmword ptr [rcx + rax]
0000000142cdc17b  488bcf               mov      rcx, rdi
0000000142cdc17e  0f298530020000       movaps   xmmword ptr [rbp + 0x230], xmm0
0000000142cdc185  e85693fdff           call     0x142cb54e0
0000000142cdc18a  0f28056f882a00       movaps   xmm0, xmmword ptr [rip + 0x2a886f]
0000000142cdc191  410f11041e           movups   xmmword ptr [r14 + rbx], xmm0
0000000142cdc196  0f280db30b2b00       movaps   xmm1, xmmword ptr [rip + 0x2b0bb3]
0000000142cdc19d  410f114c1e10         movups   xmmword ptr [r14 + rbx + 0x10], xmm1
0000000142cdc1a3  41c6441e3c00         mov      byte ptr [r14 + rbx + 0x3c], 0
0000000142cdc1a9  e92d150000           jmp      0x142cdd6db
0000000142cdc1ae  807c242001           cmp      byte ptr [rsp + 0x20], 1
0000000142cdc1b3  0f8508060000         jne      0x142cdc7c1
0000000142cdc1b9  410fbf441e30         movsx    eax, word ptr [r14 + rbx + 0x30]
0000000142cdc1bf  4c8d85c0010000       lea      r8, [rbp + 0x1c0]
0000000142cdc1c6  45886c1e2e           mov      byte ptr [r14 + rbx + 0x2e], r13b
0000000142cdc1cb  488d95b0010000       lea      rdx, [rbp + 0x1b0]
0000000142cdc1d2  410faf442418         imul     eax, dword ptr [r12 + 0x18]
0000000142cdc1d8  0f280541eb3800       movaps   xmm0, xmmword ptr [rip + 0x38eb41]
0000000142cdc1df  4863c8               movsxd   rcx, eax
0000000142cdc1e2  498b0424             mov      rax, qword ptr [r12]
0000000142cdc1e6  0f103401             movups   xmm6, xmmword ptr [rcx + rax]
0000000142cdc1ea  498b442408           mov      rax, qword ptr [r12 + 8]
0000000142cdc1ef  440f101401           movups   xmm10, xmmword ptr [rcx + rax]
0000000142cdc1f4  488bcf               mov      rcx, rdi
0000000142cdc1f7  0f2985d0010000       movaps   xmmword ptr [rbp + 0x1d0], xmm0
0000000142cdc1fe  e8ed85fdff           call     0x142cb47f0
0000000142cdc203  0f2895c0010000       movaps   xmm2, xmmword ptr [rbp + 0x1c0]
0000000142cdc20a  0f28c6               movaps   xmm0, xmm6
0000000142cdc20d  0fc285b001000000     cmpeqps  xmm0, xmmword ptr [rbp + 0x1b0]
0000000142cdc215  0f50c0               movmskps eax, xmm0
0000000142cdc218  83e007               and      eax, 7
0000000142cdc21b  3c07                 cmp      al, 7
0000000142cdc21d  755f                 jne      0x142cdc27e
0000000142cdc21f  410f28c2             movaps   xmm0, xmm10
0000000142cdc223  0fc2c200             cmpeqps  xmm0, xmm2
0000000142cdc227  0f50c0               movmskps eax, xmm0
0000000142cdc22a  83f80f               cmp      eax, 0xf
0000000142cdc22d  754f                 jne      0x142cdc27e
0000000142cdc22f  0f2805ca872a00       movaps   xmm0, xmmword ptr [rip + 0x2a87ca]
0000000142cdc236  4c8d8590000000       lea      r8, [rbp + 0x90]
0000000142cdc23d  410f11041e           movups   xmmword ptr [r14 + rbx], xmm0
0000000142cdc242  488d9580000000       lea      rdx, [rbp + 0x80]
0000000142cdc249  0f280d000b2b00       movaps   xmm1, xmmword ptr [rip + 0x2b0b00]
0000000142cdc250  488bcf               mov      rcx, rdi
0000000142cdc253  410f114c1e10         movups   xmmword ptr [r14 + rbx + 0x10], xmm1
0000000142cdc259  41c6441e3c00         mov      byte ptr [r14 + rbx + 0x3c], 0
0000000142cdc25f  0f28059a872a00       movaps   xmm0, xmmword ptr [rip + 0x2a879a]
0000000142cdc266  0f298590000000       movaps   xmmword ptr [rbp + 0x90], xmm0
0000000142cdc26d  0f298580000000       movaps   xmmword ptr [rbp + 0x80], xmm0
0000000142cdc274  e8678efdff           call     0x142cb50e0
0000000142cdc279  e953140000           jmp      0x142cdd6d1
0000000142cdc27e  410f28c2             movaps   xmm0, xmm10
0000000142cdc282  0f59c2               mulps    xmm0, xmm2
0000000142cdc285  0f28c8               movaps   xmm1, xmm0
0000000142cdc288  0fc6c8b1             shufps   xmm1, xmm0, 0xb1
0000000142cdc28c  0f58c8               addps    xmm1, xmm0
0000000142cdc28f  0f28c1               movaps   xmm0, xmm1
0000000142cdc292  0fc6c14e             shufps   xmm0, xmm1, 0x4e
0000000142cdc296  0f58c1               addps    xmm0, xmm1
0000000142cdc299  0fc2055f872a0001     cmpltps  xmm0, xmmword ptr [rip + 0x2a875f]
0000000142cdc2a1  0f50c0               movmskps eax, xmm0
0000000142cdc2a4  83f80f               cmp      eax, 0xf
0000000142cdc2a7  7504                 jne      0x142cdc2ad
0000000142cdc2a9  440f57d7             xorps    xmm10, xmm7
0000000142cdc2ad  450f28f9             movaps   xmm15, xmm9
0000000142cdc2b1  488bcf               mov      rcx, rdi
0000000142cdc2b4  440f57fa             xorps    xmm15, xmm2
0000000142cdc2b8  e89380fdff           call     0x142cb4350
0000000142cdc2bd  440f289dc0010000     movaps   xmm11, xmmword ptr [rbp + 0x1c0]
0000000142cdc2c5  0f28d8               movaps   xmm3, xmm0
0000000142cdc2c8  440f28e0             movaps   xmm12, xmm0
0000000142cdc2cc  0f2945f0             movaps   xmmword ptr [rbp - 0x10], xmm0
0000000142cdc2d0  440fc6e0c9           shufps   xmm12, xmm0, 0xc9
0000000142cdc2d5  410f28d3             movaps   xmm2, xmm11
0000000142cdc2d9  410fc6d3c9           shufps   xmm2, xmm11, 0xc9
0000000142cdc2de  410f28cc             movaps   xmm1, xmm12
0000000142cdc2e2  410f59cb             mulps    xmm1, xmm11
0000000142cdc2e6  0f28c2               movaps   xmm0, xmm2
0000000142cdc2e9  0f59c3               mulps    xmm0, xmm3
0000000142cdc2ec  0f5cc8               subps    xmm1, xmm0
0000000142cdc2ef  410f28c3             movaps   xmm0, xmm11
0000000142cdc2f3  410fc6c3ff           shufps   xmm0, xmm11, 0xff
0000000142cdc2f8  0f59c3               mulps    xmm0, xmm3
0000000142cdc2fb  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cdc2ff  0f58c1               addps    xmm0, xmm1
0000000142cdc302  410f28cc             movaps   xmm1, xmm12
0000000142cdc306  410f59ca             mulps    xmm1, xmm10
0000000142cdc30a  440f28c0             movaps   xmm8, xmm0
0000000142cdc30e  440fc6c0c9           shufps   xmm8, xmm0, 0xc9
0000000142cdc313  0f59c2               mulps    xmm0, xmm2
0000000142cdc316  410f28d2             movaps   xmm2, xmm10
0000000142cdc31a  450f59c3             mulps    xmm8, xmm11
0000000142cdc31e  410fc6d2c9           shufps   xmm2, xmm10, 0xc9
0000000142cdc323  440f5cc0             subps    xmm8, xmm0
0000000142cdc327  0f28c2               movaps   xmm0, xmm2
0000000142cdc32a  0f59c3               mulps    xmm0, xmm3
0000000142cdc32d  450fc6c0c9           shufps   xmm8, xmm8, 0xc9
0000000142cdc332  0f5cc8               subps    xmm1, xmm0
0000000142cdc335  410f28c2             movaps   xmm0, xmm10
0000000142cdc339  410fc6c2ff           shufps   xmm0, xmm10, 0xff
0000000142cdc33e  450f58c0             addps    xmm8, xmm8
0000000142cdc342  0f59c3               mulps    xmm0, xmm3
0000000142cdc345  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cdc349  440f58c3             addps    xmm8, xmm3
0000000142cdc34d  0f58c1               addps    xmm0, xmm1
0000000142cdc350  440f5885b0010000     addps    xmm8, xmmword ptr [rbp + 0x1b0]
0000000142cdc358  440f28c8             movaps   xmm9, xmm0
0000000142cdc35c  440fc6c8c9           shufps   xmm9, xmm0, 0xc9
0000000142cdc361  0f59c2               mulps    xmm0, xmm2
0000000142cdc364  450f59ca             mulps    xmm9, xmm10
0000000142cdc368  440f5cc8             subps    xmm9, xmm0
0000000142cdc36c  450fc6c9c9           shufps   xmm9, xmm9, 0xc9
0000000142cdc371  450f58c9             addps    xmm9, xmm9
0000000142cdc375  440f58cb             addps    xmm9, xmm3
0000000142cdc379  660f6f5d80           movdqa   xmm3, xmmword ptr [rbp - 0x80]
0000000142cdc37e  410f57db             xorps    xmm3, xmm11
0000000142cdc382  440f58ce             addps    xmm9, xmm6
0000000142cdc386  410f28c1             movaps   xmm0, xmm9
0000000142cdc38a  410f5cc0             subps    xmm0, xmm8
0000000142cdc38e  0f29442450           movaps   xmmword ptr [rsp + 0x50], xmm0
0000000142cdc393  410f28c3             movaps   xmm0, xmm11
0000000142cdc397  410f59c2             mulps    xmm0, xmm10
0000000142cdc39b  0f28c8               movaps   xmm1, xmm0
0000000142cdc39e  0fc6c8b1             shufps   xmm1, xmm0, 0xb1
0000000142cdc3a2  0f58c8               addps    xmm1, xmm0
0000000142cdc3a5  0f28c1               movaps   xmm0, xmm1
0000000142cdc3a8  0fc6c14e             shufps   xmm0, xmm1, 0x4e
0000000142cdc3ac  0f58c1               addps    xmm0, xmm1
0000000142cdc3af  0f280d4a862a00       movaps   xmm1, xmmword ptr [rip + 0x2a864a]
0000000142cdc3b6  0f294db0             movaps   xmmword ptr [rbp - 0x50], xmm1
0000000142cdc3ba  0fc2c802             cmpleps  xmm1, xmm0
0000000142cdc3be  0f28e1               movaps   xmm4, xmm1
0000000142cdc3c1  0f28c7               movaps   xmm0, xmm7
0000000142cdc3c4  410f57c2             xorps    xmm0, xmm10
0000000142cdc3c8  410f54ca             andps    xmm1, xmm10
0000000142cdc3cc  0f55e0               andnps   xmm4, xmm0
0000000142cdc3cf  0f2945a0             movaps   xmmword ptr [rbp - 0x60], xmm0
0000000142cdc3d3  0f56e1               orps     xmm4, xmm1
0000000142cdc3d6  0f28c3               movaps   xmm0, xmm3
0000000142cdc3d9  410f5ce3             subps    xmm4, xmm11
0000000142cdc3dd  0fc6c300             shufps   xmm0, xmm3, 0
0000000142cdc3e1  0f592538e93800       mulps    xmm4, xmmword ptr [rip + 0x38e938]
0000000142cdc3e8  0f28ec               movaps   xmm5, xmm4
0000000142cdc3eb  0fc6ec1b             shufps   xmm5, xmm4, 0x1b
0000000142cdc3ef  0f576c2440           xorps    xmm5, xmmword ptr [rsp + 0x40]
0000000142cdc3f4  0f59e8               mulps    xmm5, xmm0
0000000142cdc3f7  0f28d4               movaps   xmm2, xmm4
0000000142cdc3fa  0fc6d44e             shufps   xmm2, xmm4, 0x4e
0000000142cdc3fe  0f28cb               movaps   xmm1, xmm3
0000000142cdc401  0f57542470           xorps    xmm2, xmmword ptr [rsp + 0x70]
0000000142cdc406  0f28c3               movaps   xmm0, xmm3
0000000142cdc409  0fc6c355             shufps   xmm0, xmm3, 0x55
0000000142cdc40d  0f59d0               mulps    xmm2, xmm0
0000000142cdc410  0f2845b0             movaps   xmm0, xmmword ptr [rbp - 0x50]
0000000142cdc414  0fc6cbff             shufps   xmm1, xmm3, 0xff
0000000142cdc418  0f59cc               mulps    xmm1, xmm4
0000000142cdc41b  0f2945e0             movaps   xmmword ptr [rbp - 0x20], xmm0
0000000142cdc41f  0f2945c0             movaps   xmmword ptr [rbp - 0x40], xmm0
0000000142cdc423  0fc6e4b1             shufps   xmm4, xmm4, 0xb1
0000000142cdc427  0f57642460           xorps    xmm4, xmmword ptr [rsp + 0x60]
0000000142cdc42c  0f58e9               addps    xmm5, xmm1
0000000142cdc42f  0fc6dbaa             shufps   xmm3, xmm3, 0xaa
0000000142cdc433  0f59e3               mulps    xmm4, xmm3
0000000142cdc436  0f58ea               addps    xmm5, xmm2
0000000142cdc439  0f58ec               addps    xmm5, xmm4
0000000142cdc43c  0f28642450           movaps   xmm4, xmmword ptr [rsp + 0x50]
0000000142cdc441  0f28d4               movaps   xmm2, xmm4
0000000142cdc444  0f28fc               movaps   xmm7, xmm4
0000000142cdc447  0f59d4               mulps    xmm2, xmm4
0000000142cdc44a  410f59fe             mulps    xmm7, xmm14
0000000142cdc44e  0f58ed               addps    xmm5, xmm5
0000000142cdc451  0f28ca               movaps   xmm1, xmm2
0000000142cdc454  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cdc458  f30f58d1             addss    xmm2, xmm1
0000000142cdc45c  0f28c1               movaps   xmm0, xmm1
0000000142cdc45f  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cdc463  0f28f5               movaps   xmm6, xmm5
0000000142cdc466  410f59f6             mulps    xmm6, xmm14
0000000142cdc46a  f30f58d0             addss    xmm2, xmm0
0000000142cdc46e  0f2805db862a00       movaps   xmm0, xmmword ptr [rip + 0x2a86db]
0000000142cdc475  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cdc479  0fc2c201             cmpltps  xmm0, xmm2
0000000142cdc47d  0f28159ce83800       movaps   xmm2, xmmword ptr [rip + 0x38e89c]
0000000142cdc484  0f50c0               movmskps eax, xmm0
0000000142cdc487  83f80f               cmp      eax, 0xf
0000000142cdc48a  7504                 jne      0x142cdc490
0000000142cdc48c  0f2955e0             movaps   xmmword ptr [rbp - 0x20], xmm2
0000000142cdc490  0f59ed               mulps    xmm5, xmm5
0000000142cdc493  0f28cd               movaps   xmm1, xmm5
0000000142cdc496  0fc6cd99             shufps   xmm1, xmm5, 0x99
0000000142cdc49a  f30f58e9             addss    xmm5, xmm1
0000000142cdc49e  0f28c1               movaps   xmm0, xmm1
0000000142cdc4a1  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cdc4a5  0f284dc0             movaps   xmm1, xmmword ptr [rbp - 0x40]
0000000142cdc4a9  0f28d9               movaps   xmm3, xmm1
0000000142cdc4ac  f30f58e8             addss    xmm5, xmm0
0000000142cdc4b0  0f2805b90b9100       movaps   xmm0, xmmword ptr [rip + 0x910bb9]
0000000142cdc4b7  0fc6ed00             shufps   xmm5, xmm5, 0
0000000142cdc4bb  0fc2c501             cmpltps  xmm0, xmm5
0000000142cdc4bf  0f50c0               movmskps eax, xmm0
0000000142cdc4c2  83f80f               cmp      eax, 0xf
0000000142cdc4c5  7503                 jne      0x142cdc4ca
0000000142cdc4c7  0f28da               movaps   xmm3, xmm2
0000000142cdc4ca  0f5f5de0             maxps    xmm3, xmmword ptr [rbp - 0x20]
0000000142cdc4ce  0f285550             movaps   xmm2, xmmword ptr [rbp + 0x50]
0000000142cdc4d2  0f28c1               movaps   xmm0, xmm1
0000000142cdc4d5  0f5fda               maxps    xmm3, xmm2
0000000142cdc4d8  0fc2c301             cmpltps  xmm0, xmm3
0000000142cdc4dc  0f50c0               movmskps eax, xmm0
0000000142cdc4df  83f80f               cmp      eax, 0xf
0000000142cdc4e2  0f8571020000         jne      0x142cdc759
0000000142cdc4e8  0fc2ca01             cmpltps  xmm1, xmm2
0000000142cdc4ec  0f50c1               movmskps eax, xmm1
0000000142cdc4ef  83f80f               cmp      eax, 0xf
0000000142cdc4f2  0f8561020000         jne      0x142cdc759
0000000142cdc4f8  410f28fa             movaps   xmm7, xmm10
0000000142cdc4fc  410f5cfb             subps    xmm7, xmm11
0000000142cdc500  0f59fb               mulps    xmm7, xmm3
0000000142cdc503  410f58fb             addps    xmm7, xmm11
0000000142cdc507  0f28c7               movaps   xmm0, xmm7
0000000142cdc50a  0f59c7               mulps    xmm0, xmm7
0000000142cdc50d  0f28c8               movaps   xmm1, xmm0
0000000142cdc510  0fc6c8b1             shufps   xmm1, xmm0, 0xb1
0000000142cdc514  0f58c8               addps    xmm1, xmm0
0000000142cdc517  0f28d1               movaps   xmm2, xmm1
0000000142cdc51a  0fc6d14e             shufps   xmm2, xmm1, 0x4e
0000000142cdc51e  0f58d1               addps    xmm2, xmm1
0000000142cdc521  0f2f542430           comiss   xmm2, dword ptr [rsp + 0x30]
0000000142cdc526  7619                 jbe      0x142cdc541
0000000142cdc528  0f57c9               xorps    xmm1, xmm1
0000000142cdc52b  f30f51d2             sqrtss   xmm2, xmm2
0000000142cdc52f  f3410f10cd           movss    xmm1, xmm13
0000000142cdc534  f30f5eca             divss    xmm1, xmm2
0000000142cdc538  0fc6c900             shufps   xmm1, xmm1, 0
0000000142cdc53c  0f59f9               mulps    xmm7, xmm1
0000000142cdc53f  eb04                 jmp      0x142cdc545
0000000142cdc541  410f28fb             movaps   xmm7, xmm11
0000000142cdc545  0f59e3               mulps    xmm4, xmm3
0000000142cdc548  488d9540020000       lea      rdx, [rbp + 0x240]
0000000142cdc54f  488bcf               mov      rcx, rdi
0000000142cdc552  0f285df0             movaps   xmm3, xmmword ptr [rbp - 0x10]
0000000142cdc556  0f28d7               movaps   xmm2, xmm7
0000000142cdc559  0fc6d7c9             shufps   xmm2, xmm7, 0xc9
0000000142cdc55d  440f59e7             mulps    xmm12, xmm7
0000000142cdc561  0f28c2               movaps   xmm0, xmm2
0000000142cdc564  0f59c3               mulps    xmm0, xmm3
0000000142cdc567  410f58e0             addps    xmm4, xmm8
0000000142cdc56b  0f29bd50020000       movaps   xmmword ptr [rbp + 0x250], xmm7
0000000142cdc572  440f5ce0             subps    xmm12, xmm0
0000000142cdc576  0f29642450           movaps   xmmword ptr [rsp + 0x50], xmm4
0000000142cdc57b  0f28c7               movaps   xmm0, xmm7
0000000142cdc57e  0f28f4               movaps   xmm6, xmm4
0000000142cdc581  0fc6c7ff             shufps   xmm0, xmm7, 0xff
0000000142cdc585  0f59c3               mulps    xmm0, xmm3
0000000142cdc588  450fc6e4c9           shufps   xmm12, xmm12, 0xc9
0000000142cdc58d  410f58c4             addps    xmm0, xmm12
0000000142cdc591  0f28c8               movaps   xmm1, xmm0
0000000142cdc594  0fc6c8c9             shufps   xmm1, xmm0, 0xc9
0000000142cdc598  0f59cf               mulps    xmm1, xmm7
0000000142cdc59b  0f59c2               mulps    xmm0, xmm2
0000000142cdc59e  0f5cc8               subps    xmm1, xmm0
0000000142cdc5a1  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cdc5a5  0f58c9               addps    xmm1, xmm1
0000000142cdc5a8  0f58cb               addps    xmm1, xmm3
0000000142cdc5ab  0f5cf1               subps    xmm6, xmm1
0000000142cdc5ae  0f29b540020000       movaps   xmmword ptr [rbp + 0x240], xmm6
0000000142cdc5b5  e8268ffdff           call     0x142cb54e0
0000000142cdc5ba  66440f6f642470       movdqa   xmm12, xmmword ptr [rsp + 0x70]
0000000142cdc5c1  410f28c7             movaps   xmm0, xmm15
0000000142cdc5c5  66440f6f5c2460       movdqa   xmm11, xmmword ptr [rsp + 0x60]
0000000142cdc5cc  410f28cf             movaps   xmm1, xmm15
0000000142cdc5d0  410fc6c700           shufps   xmm0, xmm15, 0
0000000142cdc5d5  0f28df               movaps   xmm3, xmm7
0000000142cdc5d8  410fc6cfff           shufps   xmm1, xmm15, 0xff
0000000142cdc5dd  0f28d7               movaps   xmm2, xmm7
0000000142cdc5e0  0f59cf               mulps    xmm1, xmm7
0000000142cdc5e3  0f57e4               xorps    xmm4, xmm4
0000000142cdc5e6  0fc6d74e             shufps   xmm2, xmm7, 0x4e
0000000142cdc5ea  f3410f10e5           movss    xmm4, xmm13
0000000142cdc5ef  410f57d4             xorps    xmm2, xmm12
0000000142cdc5f3  0fc6df1b             shufps   xmm3, xmm7, 0x1b
0000000142cdc5f7  0f575c2440           xorps    xmm3, xmmword ptr [rsp + 0x40]
0000000142cdc5fc  0f59d8               mulps    xmm3, xmm0
0000000142cdc5ff  410f28c7             movaps   xmm0, xmm15
0000000142cdc603  410fc6c755           shufps   xmm0, xmm15, 0x55
0000000142cdc608  0f59d0               mulps    xmm2, xmm0
0000000142cdc60b  0f28c7               movaps   xmm0, xmm7
0000000142cdc60e  0f58d9               addps    xmm3, xmm1
0000000142cdc611  0fc6c7b1             shufps   xmm0, xmm7, 0xb1
0000000142cdc615  410f57c3             xorps    xmm0, xmm11
0000000142cdc619  450fc6ffaa           shufps   xmm15, xmm15, 0xaa
0000000142cdc61e  410f59c7             mulps    xmm0, xmm15
0000000142cdc622  0f58da               addps    xmm3, xmm2
0000000142cdc625  0f58d8               addps    xmm3, xmm0
0000000142cdc628  0f28c3               movaps   xmm0, xmm3
0000000142cdc62b  0f59c3               mulps    xmm0, xmm3
0000000142cdc62e  0f28c8               movaps   xmm1, xmm0
0000000142cdc631  0fc6c8b1             shufps   xmm1, xmm0, 0xb1
0000000142cdc635  0f58c8               addps    xmm1, xmm0
0000000142cdc638  0f28d1               movaps   xmm2, xmm1
0000000142cdc63b  0fc6d14e             shufps   xmm2, xmm1, 0x4e
0000000142cdc63f  0f58d1               addps    xmm2, xmm1
0000000142cdc642  f30f51d2             sqrtss   xmm2, xmm2
0000000142cdc646  f30f5ee2             divss    xmm4, xmm2
0000000142cdc64a  0fc6e400             shufps   xmm4, xmm4, 0
0000000142cdc64e  0f59e3               mulps    xmm4, xmm3
0000000142cdc651  410f11641e10         movups   xmmword ptr [r14 + rbx + 0x10], xmm4
0000000142cdc657  0f28d4               movaps   xmm2, xmm4
0000000142cdc65a  0f289db0010000       movaps   xmm3, xmmword ptr [rbp + 0x1b0]
0000000142cdc661  0f28cb               movaps   xmm1, xmm3
0000000142cdc664  0fc6d4c9             shufps   xmm2, xmm4, 0xc9
0000000142cdc668  0fc6cbc9             shufps   xmm1, xmm3, 0xc9
0000000142cdc66c  0f28c2               movaps   xmm0, xmm2
0000000142cdc66f  0f59c3               mulps    xmm0, xmm3
0000000142cdc672  0f59cc               mulps    xmm1, xmm4
0000000142cdc675  0f5cc8               subps    xmm1, xmm0
0000000142cdc678  0f28c4               movaps   xmm0, xmm4
0000000142cdc67b  0fc6c4ff             shufps   xmm0, xmm4, 0xff
0000000142cdc67f  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cdc683  0f59c3               mulps    xmm0, xmm3
0000000142cdc686  0f58c1               addps    xmm0, xmm1
0000000142cdc689  0f59d0               mulps    xmm2, xmm0
0000000142cdc68c  0f28c8               movaps   xmm1, xmm0
0000000142cdc68f  0fc6c8c9             shufps   xmm1, xmm0, 0xc9
0000000142cdc693  0f28c7               movaps   xmm0, xmm7
0000000142cdc696  0f59cc               mulps    xmm1, xmm4
0000000142cdc699  410f59c2             mulps    xmm0, xmm10
0000000142cdc69d  0f5cca               subps    xmm1, xmm2
0000000142cdc6a0  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cdc6a4  0f58c9               addps    xmm1, xmm1
0000000142cdc6a7  0f58cb               addps    xmm1, xmm3
0000000142cdc6aa  660f6f5d80           movdqa   xmm3, xmmword ptr [rbp - 0x80]
0000000142cdc6af  0f57df               xorps    xmm3, xmm7
0000000142cdc6b2  0f5cf1               subps    xmm6, xmm1
0000000142cdc6b5  0f28c8               movaps   xmm1, xmm0
0000000142cdc6b8  0fc6c8b1             shufps   xmm1, xmm0, 0xb1
0000000142cdc6bc  0f58c8               addps    xmm1, xmm0
0000000142cdc6bf  410f11341e           movups   xmmword ptr [r14 + rbx], xmm6
0000000142cdc6c4  41c6441e3c01         mov      byte ptr [r14 + rbx + 0x3c], 1
0000000142cdc6ca  0f28152f832a00       movaps   xmm2, xmmword ptr [rip + 0x2a832f]
0000000142cdc6d1  0f28c1               movaps   xmm0, xmm1
0000000142cdc6d4  0fc6c14e             shufps   xmm0, xmm1, 0x4e
0000000142cdc6d8  0f58c1               addps    xmm0, xmm1
0000000142cdc6db  0f28cb               movaps   xmm1, xmm3
0000000142cdc6de  0fc6cbff             shufps   xmm1, xmm3, 0xff
0000000142cdc6e2  0fc2d002             cmpleps  xmm2, xmm0
0000000142cdc6e6  0f28e2               movaps   xmm4, xmm2
0000000142cdc6e9  0f28c3               movaps   xmm0, xmm3
0000000142cdc6ec  0f5565a0             andnps   xmm4, xmmword ptr [rbp - 0x60]
0000000142cdc6f0  410f54d2             andps    xmm2, xmm10
0000000142cdc6f4  66440f6f542440       movdqa   xmm10, xmmword ptr [rsp + 0x40]
0000000142cdc6fb  0f56e2               orps     xmm4, xmm2
0000000142cdc6fe  0f5ce7               subps    xmm4, xmm7
0000000142cdc701  0fc6c300             shufps   xmm0, xmm3, 0
0000000142cdc705  410f28f9             movaps   xmm7, xmm9
0000000142cdc709  0f5c7c2450           subps    xmm7, xmmword ptr [rsp + 0x50]
0000000142cdc70e  410f59e6             mulps    xmm4, xmm14
0000000142cdc712  410f59fe             mulps    xmm7, xmm14
0000000142cdc716  0f28f4               movaps   xmm6, xmm4
0000000142cdc719  0f59cc               mulps    xmm1, xmm4
0000000142cdc71c  0fc6f41b             shufps   xmm6, xmm4, 0x1b
0000000142cdc720  0f28d4               movaps   xmm2, xmm4
0000000142cdc723  410f57f2             xorps    xmm6, xmm10
0000000142cdc727  0fc6d44e             shufps   xmm2, xmm4, 0x4e
0000000142cdc72b  0f59f0               mulps    xmm6, xmm0
0000000142cdc72e  410f57d4             xorps    xmm2, xmm12
0000000142cdc732  0f28c3               movaps   xmm0, xmm3
0000000142cdc735  0fc6e4b1             shufps   xmm4, xmm4, 0xb1
0000000142cdc739  0fc6c355             shufps   xmm0, xmm3, 0x55
0000000142cdc73d  410f57e3             xorps    xmm4, xmm11
0000000142cdc741  0f59d0               mulps    xmm2, xmm0
0000000142cdc744  0f58f1               addps    xmm6, xmm1
0000000142cdc747  0fc6dbaa             shufps   xmm3, xmm3, 0xaa
0000000142cdc74b  0f59e3               mulps    xmm4, xmm3
0000000142cdc74e  0f58f2               addps    xmm6, xmm2
0000000142cdc751  0f58f4               addps    xmm6, xmm4
0000000142cdc754  0f58f6               addps    xmm6, xmm6
0000000142cdc757  eb31                 jmp      0x142cdc78a
0000000142cdc759  0f2845b0             movaps   xmm0, xmmword ptr [rbp - 0x50]
0000000142cdc75d  66440f6f5c2460       movdqa   xmm11, xmmword ptr [rsp + 0x60]
0000000142cdc764  66440f6f642470       movdqa   xmm12, xmmword ptr [rsp + 0x70]
0000000142cdc76b  66440f6f542440       movdqa   xmm10, xmmword ptr [rsp + 0x40]
0000000142cdc772  410f11041e           movups   xmmword ptr [r14 + rbx], xmm0
0000000142cdc777  0f2805d2052b00       movaps   xmm0, xmmword ptr [rip + 0x2b05d2]
0000000142cdc77e  410f11441e10         movups   xmmword ptr [r14 + rbx + 0x10], xmm0
0000000142cdc784  41c6441e3c00         mov      byte ptr [r14 + rbx + 0x3c], 0
0000000142cdc78a  4c8d4570             lea      r8, [rbp + 0x70]
0000000142cdc78e  0f297570             movaps   xmmword ptr [rbp + 0x70], xmm6
0000000142cdc792  488d5560             lea      rdx, [rbp + 0x60]
0000000142cdc796  0f297d60             movaps   xmmword ptr [rbp + 0x60], xmm7
0000000142cdc79a  488bcf               mov      rcx, rdi
0000000142cdc79d  e83e89fdff           call     0x142cb50e0
0000000142cdc7a2  440f283da6832a00     movaps   xmm15, xmmword ptr [rip + 0x2a83a6]
0000000142cdc7aa  66440f6f4d80         movdqa   xmm9, xmmword ptr [rbp - 0x80]
0000000142cdc7b0  660f6f7d90           movdqa   xmm7, xmmword ptr [rbp - 0x70]
0000000142cdc7b5  f3440f10442424       movss    xmm8, dword ptr [rsp + 0x24]
0000000142cdc7bc  e9170f0000           jmp      0x142cdd6d8
0000000142cdc7c1  6641837c1e2cff       cmp      word ptr [r14 + rbx + 0x2c], -1
0000000142cdc7c8  750b                 jne      0x142cdc7d5
0000000142cdc7ca  41c6441e2eff         mov      byte ptr [r14 + rbx + 0x2e], 0xff
0000000142cdc7d0  e9060f0000           jmp      0x142cdd6db
0000000142cdc7d5  410f28c0             movaps   xmm0, xmm8
0000000142cdc7d9  4c8d85f0010000       lea      r8, [rbp + 0x1f0]
0000000142cdc7e0  f30f5fc6             maxss    xmm0, xmm6
0000000142cdc7e4  488bcf               mov      rcx, rdi
0000000142cdc7e7  488d95e0010000       lea      rdx, [rbp + 0x1e0]
0000000142cdc7ee  0fc6c000             shufps   xmm0, xmm0, 0
0000000142cdc7f2  0f2945b0             movaps   xmmword ptr [rbp - 0x50], xmm0
0000000142cdc7f6  e8f57ffdff           call     0x142cb47f0
0000000142cdc7fb  488bcf               mov      rcx, rdi
0000000142cdc7fe  e8fd74fdff           call     0x142cb3d00
0000000142cdc803  488bcf               mov      rcx, rdi
0000000142cdc806  0f29442450           movaps   xmmword ptr [rsp + 0x50], xmm0
0000000142cdc80b  e83079fdff           call     0x142cb4140
0000000142cdc810  0f10aed0000000       movups   xmm5, xmmword ptr [rsi + 0xd0]
0000000142cdc817  0f10a6a0000000       movups   xmm4, xmmword ptr [rsi + 0xa0]
0000000142cdc81e  0f28dd               movaps   xmm3, xmm5
0000000142cdc821  0f10bec0000000       movups   xmm7, xmmword ptr [rsi + 0xc0]
0000000142cdc828  410f57d9             xorps    xmm3, xmm9
0000000142cdc82c  0f10b690000000       movups   xmm6, xmmword ptr [rsi + 0x90]
0000000142cdc833  440f28c3             movaps   xmm8, xmm3
0000000142cdc837  440fc6c31b           shufps   xmm8, xmm3, 0x1b
0000000142cdc83c  0f5cf7               subps    xmm6, xmm7
0000000142cdc83f  0f5cbef0000000       subps    xmm7, xmmword ptr [rsi + 0xf0]
0000000142cdc846  0f28d3               movaps   xmm2, xmm3
0000000142cdc849  0f294540             movaps   xmmword ptr [rbp + 0x40], xmm0
0000000142cdc84d  0fc6d34e             shufps   xmm2, xmm3, 0x4e
0000000142cdc851  450f57c2             xorps    xmm8, xmm10
0000000142cdc855  410f57d4             xorps    xmm2, xmm12
0000000142cdc859  0f28c4               movaps   xmm0, xmm4
0000000142cdc85c  0fc6c400             shufps   xmm0, xmm4, 0
0000000142cdc860  0f28cc               movaps   xmm1, xmm4
0000000142cdc863  440f59c0             mulps    xmm8, xmm0
0000000142cdc867  0f28c4               movaps   xmm0, xmm4
0000000142cdc86a  0fc6ccff             shufps   xmm1, xmm4, 0xff
0000000142cdc86e  0f59cb               mulps    xmm1, xmm3
0000000142cdc871  0fc6dbb1             shufps   xmm3, xmm3, 0xb1
0000000142cdc875  410f57db             xorps    xmm3, xmm11
0000000142cdc879  0fc6c455             shufps   xmm0, xmm4, 0x55
0000000142cdc87d  0f59d0               mulps    xmm2, xmm0
0000000142cdc880  0f28c5               movaps   xmm0, xmm5
0000000142cdc883  440f58c1             addps    xmm8, xmm1
0000000142cdc887  0fc6c500             shufps   xmm0, xmm5, 0
0000000142cdc88b  0fc6e4aa             shufps   xmm4, xmm4, 0xaa
0000000142cdc88f  0f28cd               movaps   xmm1, xmm5
0000000142cdc892  0f59dc               mulps    xmm3, xmm4
0000000142cdc895  0fc6cdff             shufps   xmm1, xmm5, 0xff
0000000142cdc899  440f58c2             addps    xmm8, xmm2
0000000142cdc89d  440f58c3             addps    xmm8, xmm3
0000000142cdc8a1  0f109e00010000       movups   xmm3, xmmword ptr [rsi + 0x100]
0000000142cdc8a8  410f57d9             xorps    xmm3, xmm9
0000000142cdc8ac  0f59cb               mulps    xmm1, xmm3
0000000142cdc8af  440f28cb             movaps   xmm9, xmm3
0000000142cdc8b3  440fc6cb1b           shufps   xmm9, xmm3, 0x1b
0000000142cdc8b8  0f28d3               movaps   xmm2, xmm3
0000000142cdc8bb  0fc6d34e             shufps   xmm2, xmm3, 0x4e
0000000142cdc8bf  450f58c0             addps    xmm8, xmm8
0000000142cdc8c3  450f57ca             xorps    xmm9, xmm10
0000000142cdc8c7  0fc6dbb1             shufps   xmm3, xmm3, 0xb1
0000000142cdc8cb  440f28154de43800     movaps   xmm10, xmmword ptr [rip + 0x38e44d]
0000000142cdc8d3  410f57db             xorps    xmm3, xmm11
0000000142cdc8d7  440f59c8             mulps    xmm9, xmm0
0000000142cdc8db  410f57d4             xorps    xmm2, xmm12
0000000142cdc8df  0f28c5               movaps   xmm0, xmm5
0000000142cdc8e2  410f28e2             movaps   xmm4, xmm10
0000000142cdc8e6  0fc6c555             shufps   xmm0, xmm5, 0x55
0000000142cdc8ea  0f59d0               mulps    xmm2, xmm0
0000000142cdc8ed  440f58c9             addps    xmm9, xmm1
0000000142cdc8f1  0fc6edaa             shufps   xmm5, xmm5, 0xaa
0000000142cdc8f5  0f59dd               mulps    xmm3, xmm5
0000000142cdc8f8  440f58ca             addps    xmm9, xmm2
0000000142cdc8fc  440f58cb             addps    xmm9, xmm3
0000000142cdc900  0f28de               movaps   xmm3, xmm6
0000000142cdc903  0f59de               mulps    xmm3, xmm6
0000000142cdc906  450f58c9             addps    xmm9, xmm9
0000000142cdc90a  0f28cb               movaps   xmm1, xmm3
0000000142cdc90d  0fc6cb99             shufps   xmm1, xmm3, 0x99
0000000142cdc911  f30f58d9             addss    xmm3, xmm1
0000000142cdc915  0f28c1               movaps   xmm0, xmm1
0000000142cdc918  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cdc91c  f30f58d8             addss    xmm3, xmm0
0000000142cdc920  0f28cb               movaps   xmm1, xmm3
0000000142cdc923  0f282db67b2a00       movaps   xmm5, xmmword ptr [rip + 0x2a7bb6]
0000000142cdc92a  410f28c7             movaps   xmm0, xmm15
0000000142cdc92e  0fc6cb00             shufps   xmm1, xmm3, 0
0000000142cdc932  0fc2c101             cmpltps  xmm0, xmm1
0000000142cdc936  0f50c0               movmskps eax, xmm0
0000000142cdc939  83f80f               cmp      eax, 0xf
0000000142cdc93c  7511                 jne      0x142cdc94f
0000000142cdc93e  0f28c3               movaps   xmm0, xmm3
0000000142cdc941  0f28e5               movaps   xmm4, xmm5
0000000142cdc944  f30f51c3             sqrtss   xmm0, xmm3
0000000142cdc948  0fc6c000             shufps   xmm0, xmm0, 0
0000000142cdc94c  0f5ee0               divps    xmm4, xmm0
0000000142cdc94f  0f28d7               movaps   xmm2, xmm7
0000000142cdc952  0f59d7               mulps    xmm2, xmm7
0000000142cdc955  0f28ca               movaps   xmm1, xmm2
0000000142cdc958  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cdc95c  f30f58d1             addss    xmm2, xmm1
0000000142cdc960  0f28c1               movaps   xmm0, xmm1
0000000142cdc963  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cdc967  f30f58d0             addss    xmm2, xmm0
0000000142cdc96b  410f28c7             movaps   xmm0, xmm15
0000000142cdc96f  0f28ca               movaps   xmm1, xmm2
0000000142cdc972  0fc6ca00             shufps   xmm1, xmm2, 0
0000000142cdc976  0fc2c101             cmpltps  xmm0, xmm1
0000000142cdc97a  0f50c0               movmskps eax, xmm0
0000000142cdc97d  83f80f               cmp      eax, 0xf
0000000142cdc980  750e                 jne      0x142cdc990
0000000142cdc982  f30f51d2             sqrtss   xmm2, xmm2
0000000142cdc986  0f28e5               movaps   xmm4, xmm5
0000000142cdc989  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cdc98d  0f5ee2               divps    xmm4, xmm2
0000000142cdc990  410f28d0             movaps   xmm2, xmm8
0000000142cdc994  410f59d0             mulps    xmm2, xmm8
0000000142cdc998  0f28ca               movaps   xmm1, xmm2
0000000142cdc99b  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cdc99f  f30f58d1             addss    xmm2, xmm1
0000000142cdc9a3  0f28c1               movaps   xmm0, xmm1
0000000142cdc9a6  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cdc9aa  f30f58d0             addss    xmm2, xmm0
0000000142cdc9ae  0f2805bb069100       movaps   xmm0, xmmword ptr [rip + 0x9106bb]
0000000142cdc9b5  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cdc9b9  0fc2c201             cmpltps  xmm0, xmm2
0000000142cdc9bd  0f50c0               movmskps eax, xmm0
0000000142cdc9c0  83f80f               cmp      eax, 0xf
0000000142cdc9c3  7512                 jne      0x142cdc9d7
0000000142cdc9c5  0f2825b4069100       movaps   xmm4, xmmword ptr [rip + 0x9106b4]
0000000142cdc9cc  f30f51db             sqrtss   xmm3, xmm3
0000000142cdc9d0  0fc6db00             shufps   xmm3, xmm3, 0
0000000142cdc9d4  0f5ee3               divps    xmm4, xmm3
0000000142cdc9d7  0f280562813c00       movaps   xmm0, xmmword ptr [rip + 0x3c8162]
0000000142cdc9de  0f28151b802a00       movaps   xmm2, xmmword ptr [rip + 0x2a801b]
0000000142cdc9e5  0f28c8               movaps   xmm1, xmm0
0000000142cdc9e8  450f59c6             mulps    xmm8, xmm14
0000000142cdc9ec  0f55ca               andnps   xmm1, xmm2
0000000142cdc9ef  450f59ce             mulps    xmm9, xmm14
0000000142cdc9f3  410fc2e201           cmpltps  xmm4, xmm10
0000000142cdc9f8  410f59f6             mulps    xmm6, xmm14
0000000142cdc9fc  440f54c0             andps    xmm8, xmm0
0000000142cdca00  410f59fe             mulps    xmm7, xmm14
0000000142cdca04  440f56c1             orps     xmm8, xmm1
0000000142cdca08  0f50c4               movmskps eax, xmm4
0000000142cdca0b  440f54c8             andps    xmm9, xmm0
0000000142cdca0f  440f56c9             orps     xmm9, xmm1
0000000142cdca13  0f2975a0             movaps   xmmword ptr [rbp - 0x60], xmm6
0000000142cdca17  0f297de0             movaps   xmmword ptr [rbp - 0x20], xmm7
0000000142cdca1b  83f80f               cmp      eax, 0xf
0000000142cdca1e  7516                 jne      0x142cdca36
0000000142cdca20  0f28f2               movaps   xmm6, xmm2
0000000142cdca23  0f2955a0             movaps   xmmword ptr [rbp - 0x60], xmm2
0000000142cdca27  0f28fa               movaps   xmm7, xmm2
0000000142cdca2a  0f2955e0             movaps   xmmword ptr [rbp - 0x20], xmm2
0000000142cdca2e  440f28c2             movaps   xmm8, xmm2
0000000142cdca32  440f28ca             movaps   xmm9, xmm2
0000000142cdca36  490fbf4c1e2c         movsx    rcx, word ptr [r14 + rbx + 0x2c]
0000000142cdca3c  488b4618             mov      rax, qword ptr [rsi + 0x18]
0000000142cdca40  48c1e106             shl      rcx, 6
0000000142cdca44  480fbe4c012e         movsx    rcx, byte ptr [rcx + rax + 0x2e]
0000000142cdca4a  884c2420             mov      byte ptr [rsp + 0x20], cl
0000000142cdca4e  41884c1e2e           mov      byte ptr [r14 + rbx + 0x2e], cl
0000000142cdca53  84c9                 test     cl, cl
0000000142cdca55  7837                 js       0x142cdca8e
0000000142cdca57  3b4c2428             cmp      ecx, dword ptr [rsp + 0x28]
0000000142cdca5b  7d31                 jge      0x142cdca8e
0000000142cdca5d  488b4618             mov      rax, qword ptr [rsi + 0x18]
0000000142cdca61  48c1e106             shl      rcx, 6
0000000142cdca65  807c013c00           cmp      byte ptr [rcx + rax + 0x3c], 0
0000000142cdca6a  7422                 je       0x142cdca8e
0000000142cdca6c  410f28cd             movaps   xmm1, xmm13
0000000142cdca70  f30f5c0e             subss    xmm1, dword ptr [rsi]
0000000142cdca74  0fc6c900             shufps   xmm1, xmm1, 0
0000000142cdca78  0f59f1               mulps    xmm6, xmm1
0000000142cdca7b  0f59f9               mulps    xmm7, xmm1
0000000142cdca7e  440f59c1             mulps    xmm8, xmm1
0000000142cdca82  0f2975a0             movaps   xmmword ptr [rbp - 0x60], xmm6
0000000142cdca86  0f297de0             movaps   xmmword ptr [rbp - 0x20], xmm7
0000000142cdca8a  440f59c9             mulps    xmm9, xmm1
0000000142cdca8e  0f1096a0000000       movups   xmm2, xmmword ptr [rsi + 0xa0]
0000000142cdca95  488d8d20010000       lea      rcx, [rbp + 0x120]
0000000142cdca9c  0f282d9d803c00       movaps   xmm5, xmmword ptr [rip + 0x3c809d]
0000000142cdcaa3  0f28da               movaps   xmm3, xmm2
0000000142cdcaa6  660f6f2542813c00     movdqa   xmm4, xmmword ptr [rip + 0x3c8142]
0000000142cdcaae  0f58da               addps    xmm3, xmm2
0000000142cdcab1  450f28d8             movaps   xmm11, xmm8
0000000142cdcab5  488bd7               mov      rdx, rdi
0000000142cdcab8  450fc6d855           shufps   xmm11, xmm8, 0x55
0000000142cdcabd  0f28cb               movaps   xmm1, xmm3
0000000142cdcac0  0f59ca               mulps    xmm1, xmm2
0000000142cdcac3  0f28c1               movaps   xmm0, xmm1
0000000142cdcac6  0fc6c1c1             shufps   xmm0, xmm1, 0xc1
0000000142cdcaca  0fc6c9da             shufps   xmm1, xmm1, 0xda
0000000142cdcace  0f54c5               andps    xmm0, xmm5
0000000142cdcad1  0f54cd               andps    xmm1, xmm5
0000000142cdcad4  0f5ce0               subps    xmm4, xmm0
0000000142cdcad7  0f28c2               movaps   xmm0, xmm2
0000000142cdcada  0fc6c2d0             shufps   xmm0, xmm2, 0xd0
0000000142cdcade  0fc6d2ff             shufps   xmm2, xmm2, 0xff
0000000142cdcae2  0f5ce1               subps    xmm4, xmm1
0000000142cdcae5  0f28cb               movaps   xmm1, xmm3
0000000142cdcae8  0fc6cbe6             shufps   xmm1, xmm3, 0xe6
0000000142cdcaec  0f59c8               mulps    xmm1, xmm0
0000000142cdcaef  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142cdcaf3  0f59da               mulps    xmm3, xmm2
0000000142cdcaf6  0f28fc               movaps   xmm7, xmm4
0000000142cdcaf9  0f28d3               movaps   xmm2, xmm3
0000000142cdcafc  0f58d1               addps    xmm2, xmm1
0000000142cdcaff  0f5ccb               subps    xmm1, xmm3
0000000142cdcb02  0f28c2               movaps   xmm0, xmm2
0000000142cdcb05  0fc6c149             shufps   xmm0, xmm1, 0x49
0000000142cdcb09  0fc6d1a0             shufps   xmm2, xmm1, 0xa0
0000000142cdcb0d  0f28cc               movaps   xmm1, xmm4
0000000142cdcb10  0fc6c078             shufps   xmm0, xmm0, 0x78
0000000142cdcb14  0fc6c84c             shufps   xmm1, xmm0, 0x4c
0000000142cdcb18  0fc6c978             shufps   xmm1, xmm1, 0x78
0000000142cdcb1c  0f28f1               movaps   xmm6, xmm1
0000000142cdcb1f  0fc6f8ed             shufps   xmm7, xmm0, 0xed
0000000142cdcb23  410f28c0             movaps   xmm0, xmm8
0000000142cdcb27  0fc6ff72             shufps   xmm7, xmm7, 0x72
0000000142cdcb2b  410fc6c000           shufps   xmm0, xmm8, 0
0000000142cdcb30  0f16f7               movlhps  xmm6, xmm7
0000000142cdcb33  0f12f9               movhlps  xmm7, xmm1
0000000142cdcb36  0f28de               movaps   xmm3, xmm6
0000000142cdcb39  410f28c8             movaps   xmm1, xmm8
0000000142cdcb3d  0fc6d288             shufps   xmm2, xmm2, 0x88
0000000142cdcb41  410fc6c8aa           shufps   xmm1, xmm8, 0xaa
0000000142cdcb46  450f5cc1             subps    xmm8, xmm9
0000000142cdcb4a  0fc6d4e4             shufps   xmm2, xmm4, 0xe4
0000000142cdcb4e  0f54d5               andps    xmm2, xmm5
0000000142cdcb51  0fc6dac8             shufps   xmm3, xmm2, 0xc8
0000000142cdcb55  0f59c3               mulps    xmm0, xmm3
0000000142cdcb58  450f59c6             mulps    xmm8, xmm14
0000000142cdcb5c  0fc6f2dd             shufps   xmm6, xmm2, 0xdd
0000000142cdcb60  0fc6fae8             shufps   xmm7, xmm2, 0xe8
0000000142cdcb64  0f59cf               mulps    xmm1, xmm7
0000000142cdcb67  440f59de             mulps    xmm11, xmm6
0000000142cdcb6b  0f295d20             movaps   xmmword ptr [rbp + 0x20], xmm3
0000000142cdcb6f  0f297530             movaps   xmmword ptr [rbp + 0x30], xmm6
0000000142cdcb73  0f297d10             movaps   xmmword ptr [rbp + 0x10], xmm7
0000000142cdcb77  440f58d8             addps    xmm11, xmm0
0000000142cdcb7b  410f28c0             movaps   xmm0, xmm8
0000000142cdcb7f  410fc6c000           shufps   xmm0, xmm8, 0
0000000142cdcb84  0f59c3               mulps    xmm0, xmm3
0000000142cdcb87  440f58d9             addps    xmm11, xmm1
0000000142cdcb8b  410f28c8             movaps   xmm1, xmm8
0000000142cdcb8f  410fc6c855           shufps   xmm1, xmm8, 0x55
0000000142cdcb94  0f59ce               mulps    xmm1, xmm6
0000000142cdcb97  450fc6c0aa           shufps   xmm8, xmm8, 0xaa
0000000142cdcb9c  440f59c7             mulps    xmm8, xmm7
0000000142cdcba0  0f58c8               addps    xmm1, xmm0
0000000142cdcba3  440f295dc0           movaps   xmmword ptr [rbp - 0x40], xmm11
0000000142cdcba8  410f58c8             addps    xmm1, xmm8
0000000142cdcbac  0f294df0             movaps   xmmword ptr [rbp - 0x10], xmm1
0000000142cdcbb0  e81b78fdff           call     0x142cb43d0
0000000142cdcbb5  0f104030             movups   xmm0, xmmword ptr [rax + 0x30]
0000000142cdcbb9  440f1008             movups   xmm9, xmmword ptr [rax]
0000000142cdcbbd  440f104010           movups   xmm8, xmmword ptr [rax + 0x10]
0000000142cdcbc2  0f106820             movups   xmm5, xmmword ptr [rax + 0x20]
0000000142cdcbc6  0f298510010000       movaps   xmmword ptr [rbp + 0x110], xmm0
0000000142cdcbcd  0f289df0010000       movaps   xmm3, xmmword ptr [rbp + 0x1f0]
0000000142cdcbd4  440f2825647f3c00     movaps   xmm12, xmmword ptr [rip + 0x3c7f64]
0000000142cdcbdc  0f28d3               movaps   xmm2, xmm3
0000000142cdcbdf  660f6f2509803c00     movdqa   xmm4, xmmword ptr [rip + 0x3c8009]
0000000142cdcbe7  0f58d3               addps    xmm2, xmm3
0000000142cdcbea  0f28ca               movaps   xmm1, xmm2
0000000142cdcbed  0f59cb               mulps    xmm1, xmm3
0000000142cdcbf0  0f28c1               movaps   xmm0, xmm1
0000000142cdcbf3  0fc6c1c1             shufps   xmm0, xmm1, 0xc1
0000000142cdcbf7  410f54c4             andps    xmm0, xmm12
0000000142cdcbfb  0fc6c9da             shufps   xmm1, xmm1, 0xda
0000000142cdcbff  0f5ce0               subps    xmm4, xmm0
0000000142cdcc02  410f54cc             andps    xmm1, xmm12
0000000142cdcc06  0f28c2               movaps   xmm0, xmm2
0000000142cdcc09  0fc6c2e6             shufps   xmm0, xmm2, 0xe6
0000000142cdcc0d  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000142cdcc11  0f5ce1               subps    xmm4, xmm1
0000000142cdcc14  0f28cb               movaps   xmm1, xmm3
0000000142cdcc17  0fc6cbd0             shufps   xmm1, xmm3, 0xd0
0000000142cdcc1b  0f59c8               mulps    xmm1, xmm0
0000000142cdcc1e  0fc6dbff             shufps   xmm3, xmm3, 0xff
0000000142cdcc22  0f59da               mulps    xmm3, xmm2
0000000142cdcc25  0f28f4               movaps   xmm6, xmm4
0000000142cdcc28  0f28fc               movaps   xmm7, xmm4
0000000142cdcc2b  440f28d3             movaps   xmm10, xmm3
0000000142cdcc2f  440f58d1             addps    xmm10, xmm1
0000000142cdcc33  0f5ccb               subps    xmm1, xmm3
0000000142cdcc36  410f28c2             movaps   xmm0, xmm10
0000000142cdcc3a  0fc6c149             shufps   xmm0, xmm1, 0x49
0000000142cdcc3e  0fc6c078             shufps   xmm0, xmm0, 0x78
0000000142cdcc42  0fc6f0ed             shufps   xmm6, xmm0, 0xed
0000000142cdcc46  0fc6f84c             shufps   xmm7, xmm0, 0x4c
0000000142cdcc4a  440fc6d1a0           shufps   xmm10, xmm1, 0xa0
0000000142cdcc4f  0fc6f672             shufps   xmm6, xmm6, 0x72
0000000142cdcc53  0fc6ff78             shufps   xmm7, xmm7, 0x78
0000000142cdcc57  0f28c6               movaps   xmm0, xmm6
0000000142cdcc5a  0fc6c600             shufps   xmm0, xmm6, 0
0000000142cdcc5e  0f28cf               movaps   xmm1, xmm7
0000000142cdcc61  410f59c0             mulps    xmm0, xmm8
0000000142cdcc65  0fc6cf00             shufps   xmm1, xmm7, 0
0000000142cdcc69  410f59c9             mulps    xmm1, xmm9
0000000142cdcc6d  450fc6d288           shufps   xmm10, xmm10, 0x88
0000000142cdcc72  440fc6d4e4           shufps   xmm10, xmm4, 0xe4
0000000142cdcc77  410f28da             movaps   xmm3, xmm10
0000000142cdcc7b  410f28e2             movaps   xmm4, xmm10
0000000142cdcc7f  410fc6da00           shufps   xmm3, xmm10, 0
0000000142cdcc84  410f28d2             movaps   xmm2, xmm10
0000000142cdcc88  0f59dd               mulps    xmm3, xmm5
0000000142cdcc8b  410fc6e255           shufps   xmm4, xmm10, 0x55
0000000142cdcc90  0f59e5               mulps    xmm4, xmm5
0000000142cdcc93  0f58d8               addps    xmm3, xmm0
0000000142cdcc96  410fc6d2aa           shufps   xmm2, xmm10, 0xaa
0000000142cdcc9b  0f59d5               mulps    xmm2, xmm5
0000000142cdcc9e  0f28c6               movaps   xmm0, xmm6
0000000142cdcca1  0fc6c655             shufps   xmm0, xmm6, 0x55
0000000142cdcca5  410f59c0             mulps    xmm0, xmm8
0000000142cdcca9  0f58d9               addps    xmm3, xmm1
0000000142cdccac  0f28cf               movaps   xmm1, xmm7
0000000142cdccaf  0fc6cf55             shufps   xmm1, xmm7, 0x55
0000000142cdccb3  410f59c9             mulps    xmm1, xmm9
0000000142cdccb7  0f58e0               addps    xmm4, xmm0
0000000142cdccba  0f28c6               movaps   xmm0, xmm6
0000000142cdccbd  0fc6c6aa             shufps   xmm0, xmm6, 0xaa
0000000142cdccc1  0f28eb               movaps   xmm5, xmm3
0000000142cdccc4  0fc6ebaa             shufps   xmm5, xmm3, 0xaa
0000000142cdccc8  410f59c0             mulps    xmm0, xmm8
0000000142cdcccc  410f59ea             mulps    xmm5, xmm10
0000000142cdccd0  0f58e1               addps    xmm4, xmm1
0000000142cdccd3  0f28cf               movaps   xmm1, xmm7
0000000142cdccd6  450fc6d2e9           shufps   xmm10, xmm10, 0xe9
0000000142cdccdb  0f58d0               addps    xmm2, xmm0
0000000142cdccde  0fc6cfaa             shufps   xmm1, xmm7, 0xaa
0000000142cdcce2  0f28c3               movaps   xmm0, xmm3
0000000142cdcce5  410f59c9             mulps    xmm1, xmm9
0000000142cdcce9  0fc6c355             shufps   xmm0, xmm3, 0x55
0000000142cdcced  0f59c6               mulps    xmm0, xmm6
0000000142cdccf0  0fc6db00             shufps   xmm3, xmm3, 0
0000000142cdccf4  0f58d1               addps    xmm2, xmm1
0000000142cdccf7  0f59df               mulps    xmm3, xmm7
0000000142cdccfa  0f58e8               addps    xmm5, xmm0
0000000142cdccfd  0f58eb               addps    xmm5, xmm3
0000000142cdcd00  0fc6ffe9             shufps   xmm7, xmm7, 0xe9
0000000142cdcd04  0f28c4               movaps   xmm0, xmm4
0000000142cdcd07  0fc6c2aa             shufps   xmm0, xmm2, 0xaa
0000000142cdcd0b  0f28dd               movaps   xmm3, xmm5
0000000142cdcd0e  440f59d0             mulps    xmm10, xmm0
0000000142cdcd12  450f28fb             movaps   xmm15, xmm11
0000000142cdcd16  440f587c2450         addps    xmm15, xmmword ptr [rsp + 0x50]
0000000142cdcd1c  0f28c4               movaps   xmm0, xmm4
0000000142cdcd1f  0fc6f6e9             shufps   xmm6, xmm6, 0xe9
0000000142cdcd23  0fc6c255             shufps   xmm0, xmm2, 0x55
0000000142cdcd27  0f59f0               mulps    xmm6, xmm0
0000000142cdcd2a  0fc6e200             shufps   xmm4, xmm2, 0
0000000142cdcd2e  0f59fc               mulps    xmm7, xmm4
0000000142cdcd31  440f58d6             addps    xmm10, xmm6
0000000142cdcd35  0f28f5               movaps   xmm6, xmm5
0000000142cdcd38  440f58d7             addps    xmm10, xmm7
0000000142cdcd3c  0f28fd               movaps   xmm7, xmm5
0000000142cdcd3f  0fc6fdc9             shufps   xmm7, xmm5, 0xc9
0000000142cdcd43  0f28c7               movaps   xmm0, xmm7
0000000142cdcd46  410fc6f24d           shufps   xmm6, xmm10, 0x4d
0000000142cdcd4b  0fc6f678             shufps   xmm6, xmm6, 0x78
0000000142cdcd4f  0f59c6               mulps    xmm0, xmm6
0000000142cdcd52  0f28ce               movaps   xmm1, xmm6
0000000142cdcd55  0fc6cec9             shufps   xmm1, xmm6, 0xc9
0000000142cdcd59  0f28e1               movaps   xmm4, xmm1
0000000142cdcd5c  410fc6da9e           shufps   xmm3, xmm10, 0x9e
0000000142cdcd61  0f59e5               mulps    xmm4, xmm5
0000000142cdcd64  0fc6db78             shufps   xmm3, xmm3, 0x78
0000000142cdcd68  0f59fb               mulps    xmm7, xmm3
0000000142cdcd6b  0f28d3               movaps   xmm2, xmm3
0000000142cdcd6e  0f5ce0               subps    xmm4, xmm0
0000000142cdcd71  0fc6d3c9             shufps   xmm2, xmm3, 0xc9
0000000142cdcd75  0f59f2               mulps    xmm6, xmm2
0000000142cdcd78  0f28c3               movaps   xmm0, xmm3
0000000142cdcd7b  0f59c1               mulps    xmm0, xmm1
0000000142cdcd7e  0f59d5               mulps    xmm2, xmm5
0000000142cdcd81  0fc6e4c9             shufps   xmm4, xmm4, 0xc9
0000000142cdcd85  0f5cf0               subps    xmm6, xmm0
0000000142cdcd88  0f5cfa               subps    xmm7, xmm2
0000000142cdcd8b  0fc6f6c9             shufps   xmm6, xmm6, 0xc9
0000000142cdcd8f  0f28d6               movaps   xmm2, xmm6
0000000142cdcd92  0f59d5               mulps    xmm2, xmm5
0000000142cdcd95  0fc6ffc9             shufps   xmm7, xmm7, 0xc9
0000000142cdcd99  0f28ca               movaps   xmm1, xmm2
0000000142cdcd9c  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cdcda0  f30f58d1             addss    xmm2, xmm1
0000000142cdcda4  0f28c1               movaps   xmm0, xmm1
0000000142cdcda7  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cdcdab  660f6f0d7d426b00     movdqa   xmm1, xmmword ptr [rip + 0x6b427d]
0000000142cdcdb3  f30f58d0             addss    xmm2, xmm0
0000000142cdcdb7  660f6f0531dd2900     movdqa   xmm0, xmmword ptr [rip + 0x29dd31]
0000000142cdcdbf  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cdcdc3  0f54c2               andps    xmm0, xmm2
0000000142cdcdc6  0fc2c801             cmpltps  xmm1, xmm0
0000000142cdcdca  660f6f051e952c00     movdqa   xmm0, xmmword ptr [rip + 0x2c951e]
0000000142cdcdd2  0f5ec2               divps    xmm0, xmm2
0000000142cdcdd5  0f2815247c2a00       movaps   xmm2, xmmword ptr [rip + 0x2a7c24]
0000000142cdcddc  0f54c1               andps    xmm0, xmm1
0000000142cdcddf  0f55ca               andnps   xmm1, xmm2
0000000142cdcde2  0f56c1               orps     xmm0, xmm1
0000000142cdcde5  410f28cf             movaps   xmm1, xmm15
0000000142cdcde9  0f59f8               mulps    xmm7, xmm0
0000000142cdcdec  0f59f0               mulps    xmm6, xmm0
0000000142cdcdef  0f59e0               mulps    xmm4, xmm0
0000000142cdcdf2  410f28c7             movaps   xmm0, xmm15
0000000142cdcdf6  410fc6c700           shufps   xmm0, xmm15, 0
0000000142cdcdfb  440f28d6             movaps   xmm10, xmm6
0000000142cdcdff  410fc6cfaa           shufps   xmm1, xmm15, 0xaa
0000000142cdce04  440f16d7             movlhps  xmm10, xmm7
0000000142cdce08  410f54e4             andps    xmm4, xmm12
0000000142cdce0c  0f12fe               movhlps  xmm7, xmm6
0000000142cdce0f  450f28c2             movaps   xmm8, xmm10
0000000142cdce13  0fc6fce8             shufps   xmm7, xmm4, 0xe8
0000000142cdce17  450f28e7             movaps   xmm12, xmm15
0000000142cdce1b  440fc6c4c8           shufps   xmm8, xmm4, 0xc8
0000000142cdce20  450fc6e755           shufps   xmm12, xmm15, 0x55
0000000142cdce25  440fc6d4dd           shufps   xmm10, xmm4, 0xdd
0000000142cdce2a  410f59c0             mulps    xmm0, xmm8
0000000142cdce2e  450f59e2             mulps    xmm12, xmm10
0000000142cdce32  0f297d00             movaps   xmmword ptr [rbp], xmm7
0000000142cdce36  440f58e0             addps    xmm12, xmm0
0000000142cdce3a  0f285db0             movaps   xmm3, xmmword ptr [rbp - 0x50]
0000000142cdce3e  450f28cf             movaps   xmm9, xmm15
0000000142cdce42  0f59cf               mulps    xmm1, xmm7
0000000142cdce45  410f59db             mulps    xmm3, xmm11
0000000142cdce49  450fc6cf27           shufps   xmm9, xmm15, 0x27
0000000142cdce4e  440f58e1             addps    xmm12, xmm1
0000000142cdce52  f3440f10ca           movss    xmm9, xmm2
0000000142cdce57  660f6f4d90           movdqa   xmm1, xmmword ptr [rbp - 0x70]
0000000142cdce5c  450fc6c927           shufps   xmm9, xmm9, 0x27
0000000142cdce61  410f28c1             movaps   xmm0, xmm9
0000000142cdce65  0fc6db27             shufps   xmm3, xmm3, 0x27
0000000142cdce69  0f57c1               xorps    xmm0, xmm1
0000000142cdce6c  f30f10da             movss    xmm3, xmm2
0000000142cdce70  0f28f0               movaps   xmm6, xmm0
0000000142cdce73  0fc6db27             shufps   xmm3, xmm3, 0x27
0000000142cdce77  410fc6f1ce           shufps   xmm6, xmm9, 0xce
0000000142cdce7c  410f28f9             movaps   xmm7, xmm9
0000000142cdce80  440fc6c8cd           shufps   xmm9, xmm0, 0xcd
0000000142cdce85  410f28e4             movaps   xmm4, xmm12
0000000142cdce89  0fc6f8db             shufps   xmm7, xmm0, 0xdb
0000000142cdce8d  0f28eb               movaps   xmm5, xmm3
0000000142cdce90  410f28c0             movaps   xmm0, xmm8
0000000142cdce94  450fc6c9f8           shufps   xmm9, xmm9, 0xf8
0000000142cdce99  410fc6c000           shufps   xmm0, xmm8, 0
0000000142cdce9e  0f59c7               mulps    xmm0, xmm7
0000000142cdcea1  410fc6e427           shufps   xmm4, xmm12, 0x27
0000000142cdcea6  f30f10e2             movss    xmm4, xmm2
0000000142cdceaa  0f28d3               movaps   xmm2, xmm3
0000000142cdcead  0f57d1               xorps    xmm2, xmm1
0000000142cdceb0  0fc6e427             shufps   xmm4, xmm4, 0x27
0000000142cdceb4  0fc6eacd             shufps   xmm5, xmm2, 0xcd
0000000142cdceb8  440f28f4             movaps   xmm14, xmm4
0000000142cdcebc  440f57f1             xorps    xmm14, xmm1
0000000142cdcec0  440f28dc             movaps   xmm11, xmm4
0000000142cdcec4  450fc6dedb           shufps   xmm11, xmm14, 0xdb
0000000142cdcec9  410f28c8             movaps   xmm1, xmm8
0000000142cdcecd  410fc6c855           shufps   xmm1, xmm8, 0x55
0000000142cdced2  440f28ec             movaps   xmm13, xmm4
0000000142cdced6  0f59ce               mulps    xmm1, xmm6
0000000142cdced9  450fc6eecd           shufps   xmm13, xmm14, 0xcd
0000000142cdcede  450fc6c0aa           shufps   xmm8, xmm8, 0xaa
0000000142cdcee3  450f59c1             mulps    xmm8, xmm9
0000000142cdcee7  0f58c8               addps    xmm1, xmm0
0000000142cdceea  440fc6f4ce           shufps   xmm14, xmm4, 0xce
0000000142cdceef  0f28c3               movaps   xmm0, xmm3
0000000142cdcef2  450fc6edf8           shufps   xmm13, xmm13, 0xf8
0000000142cdcef7  0fc6c2db             shufps   xmm0, xmm2, 0xdb
0000000142cdcefb  0f58052edd7b00       addps    xmm0, xmmword ptr [rip + 0x7bdd2e]
0000000142cdcf02  0fc6d3ce             shufps   xmm2, xmm3, 0xce
0000000142cdcf06  0f581533dd7b00       addps    xmm2, xmmword ptr [rip + 0x7bdd33]
0000000142cdcf0d  410f58c8             addps    xmm1, xmm8
0000000142cdcf11  440f2845b0           movaps   xmm8, xmmword ptr [rbp - 0x50]
0000000142cdcf16  440f5cd9             subps    xmm11, xmm1
0000000142cdcf1a  410f28ca             movaps   xmm1, xmm10
0000000142cdcf1e  410fc6ca55           shufps   xmm1, xmm10, 0x55
0000000142cdcf23  0f59ce               mulps    xmm1, xmm6
0000000142cdcf26  450f59d8             mulps    xmm11, xmm8
0000000142cdcf2a  440f58d8             addps    xmm11, xmm0
0000000142cdcf2e  410f28c2             movaps   xmm0, xmm10
0000000142cdcf32  410fc6c200           shufps   xmm0, xmm10, 0
0000000142cdcf37  0f59c7               mulps    xmm0, xmm7
0000000142cdcf3a  450fc6d2aa           shufps   xmm10, xmm10, 0xaa
0000000142cdcf3f  450f59d1             mulps    xmm10, xmm9
0000000142cdcf43  0f58c8               addps    xmm1, xmm0
0000000142cdcf46  410f58ca             addps    xmm1, xmm10
0000000142cdcf4a  440f5cf1             subps    xmm14, xmm1
0000000142cdcf4e  450f59f0             mulps    xmm14, xmm8
0000000142cdcf52  440f58f2             addps    xmm14, xmm2
0000000142cdcf56  0f285500             movaps   xmm2, xmmword ptr [rbp]
0000000142cdcf5a  0f28ca               movaps   xmm1, xmm2
0000000142cdcf5d  0f28c2               movaps   xmm0, xmm2
0000000142cdcf60  0fc6ca55             shufps   xmm1, xmm2, 0x55
0000000142cdcf64  0fc6c200             shufps   xmm0, xmm2, 0
0000000142cdcf68  0f59ce               mulps    xmm1, xmm6
0000000142cdcf6b  0f59c7               mulps    xmm0, xmm7
0000000142cdcf6e  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000142cdcf72  410f59d1             mulps    xmm2, xmm9
0000000142cdcf76  0f58c8               addps    xmm1, xmm0
0000000142cdcf79  0f58ca               addps    xmm1, xmm2
0000000142cdcf7c  440f5ce9             subps    xmm13, xmm1
0000000142cdcf80  450f59e8             mulps    xmm13, xmm8
0000000142cdcf84  440f284c2450         movaps   xmm9, xmmword ptr [rsp + 0x50]
0000000142cdcf8a  410f28c4             movaps   xmm0, xmm12
0000000142cdcf8e  440f2855f0           movaps   xmm10, xmmword ptr [rbp - 0x10]
0000000142cdcf93  410f28e6             movaps   xmm4, xmm14
0000000142cdcf97  660f6f3591406b00     movdqa   xmm6, xmmword ptr [rip + 0x6b4091]
0000000142cdcf9f  410f28f9             movaps   xmm7, xmm9
0000000142cdcfa3  410fc6c4c9           shufps   xmm0, xmm12, 0xc9
0000000142cdcfa8  410f59c7             mulps    xmm0, xmm15
0000000142cdcfac  410fc6f9c9           shufps   xmm7, xmm9, 0xc9
0000000142cdcfb1  0fc6edf8             shufps   xmm5, xmm5, 0xf8
0000000142cdcfb5  0f582d94dc7b00       addps    xmm5, xmmword ptr [rip + 0x7bdc94]
0000000142cdcfbc  450fc6ffc9           shufps   xmm15, xmm15, 0xc9
0000000142cdcfc1  450f59fc             mulps    xmm15, xmm12
0000000142cdcfc5  440f2865c0           movaps   xmm12, xmmword ptr [rbp - 0x40]
0000000142cdcfca  440f58ed             addps    xmm13, xmm5
0000000142cdcfce  410f59fc             mulps    xmm7, xmm12
0000000142cdcfd2  440f5cf8             subps    xmm15, xmm0
0000000142cdcfd6  410fc6e6d2           shufps   xmm4, xmm14, 0xd2
0000000142cdcfdb  450fc6f6c9           shufps   xmm14, xmm14, 0xc9
0000000142cdcfe0  410f28c4             movaps   xmm0, xmm12
0000000142cdcfe4  410fc6c4c9           shufps   xmm0, xmm12, 0xc9
0000000142cdcfe9  410f28d6             movaps   xmm2, xmm14
0000000142cdcfed  0f294500             movaps   xmmword ptr [rbp], xmm0
0000000142cdcff1  410f28dd             movaps   xmm3, xmm13
0000000142cdcff5  410f59c1             mulps    xmm0, xmm9
0000000142cdcff9  410fc6ddc9           shufps   xmm3, xmm13, 0xc9
0000000142cdcffe  450fc6edd2           shufps   xmm13, xmm13, 0xd2
0000000142cdd003  410f59d5             mulps    xmm2, xmm13
0000000142cdd007  0f5cf8               subps    xmm7, xmm0
0000000142cdd00a  450fc6ffc9           shufps   xmm15, xmm15, 0xc9
0000000142cdd00f  0f28c4               movaps   xmm0, xmm4
0000000142cdd012  0f59c3               mulps    xmm0, xmm3
0000000142cdd015  0fc6ffc9             shufps   xmm7, xmm7, 0xc9
0000000142cdd019  410f58fa             addps    xmm7, xmm10
0000000142cdd01d  0f5cd0               subps    xmm2, xmm0
0000000142cdd020  410f58ff             addps    xmm7, xmm15
0000000142cdd024  0f28ca               movaps   xmm1, xmm2
0000000142cdd027  410f59cb             mulps    xmm1, xmm11
0000000142cdd02b  410f59f8             mulps    xmm7, xmm8
0000000142cdd02f  440f28c1             movaps   xmm8, xmm1
0000000142cdd033  0f28c1               movaps   xmm0, xmm1
0000000142cdd036  0fc6c100             shufps   xmm0, xmm1, 0
0000000142cdd03a  440fc6c155           shufps   xmm8, xmm1, 0x55
0000000142cdd03f  440f58c0             addps    xmm8, xmm0
0000000142cdd043  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142cdd047  0f28ef               movaps   xmm5, xmm7
0000000142cdd04a  0fc6efd2             shufps   xmm5, xmm7, 0xd2
0000000142cdd04e  440f58c1             addps    xmm8, xmm1
0000000142cdd052  0f28cf               movaps   xmm1, xmm7
0000000142cdd055  0f59ca               mulps    xmm1, xmm2
0000000142cdd058  0fc6ffc9             shufps   xmm7, xmm7, 0xc9
0000000142cdd05c  0f28d7               movaps   xmm2, xmm7
0000000142cdd05f  0f59fc               mulps    xmm7, xmm4
0000000142cdd062  410f59d5             mulps    xmm2, xmm13
0000000142cdd066  410f28c0             movaps   xmm0, xmm8
0000000142cdd06a  0f54057fda2900       andps    xmm0, xmmword ptr [rip + 0x29da7f]
0000000142cdd071  0fc2f001             cmpltps  xmm6, xmm0
0000000142cdd075  0f28c5               movaps   xmm0, xmm5
0000000142cdd078  410f59ee             mulps    xmm5, xmm14
0000000142cdd07c  0f59c3               mulps    xmm0, xmm3
0000000142cdd07f  0f28d9               movaps   xmm3, xmm1
0000000142cdd082  0fc6d955             shufps   xmm3, xmm1, 0x55
0000000142cdd086  0f5cef               subps    xmm5, xmm7
0000000142cdd089  0f5cd0               subps    xmm2, xmm0
0000000142cdd08c  0f28c1               movaps   xmm0, xmm1
0000000142cdd08f  0fc6c100             shufps   xmm0, xmm1, 0
0000000142cdd093  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142cdd097  0f58d8               addps    xmm3, xmm0
0000000142cdd09a  410f59eb             mulps    xmm5, xmm11
0000000142cdd09e  410f59d3             mulps    xmm2, xmm11
0000000142cdd0a2  0f58d9               addps    xmm3, xmm1
0000000142cdd0a5  0f28ca               movaps   xmm1, xmm2
0000000142cdd0a8  0f28c2               movaps   xmm0, xmm2
0000000142cdd0ab  0fc6ca55             shufps   xmm1, xmm2, 0x55
0000000142cdd0af  0fc6c200             shufps   xmm0, xmm2, 0
0000000142cdd0b3  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000142cdd0b7  0f58c8               addps    xmm1, xmm0
0000000142cdd0ba  0f58ca               addps    xmm1, xmm2
0000000142cdd0bd  0f28d5               movaps   xmm2, xmm5
0000000142cdd0c0  0fc6d555             shufps   xmm2, xmm5, 0x55
0000000142cdd0c4  0f14d9               unpcklps xmm3, xmm1
0000000142cdd0c7  440f283d31792a00     movaps   xmm15, xmmword ptr [rip + 0x2a7931]
0000000142cdd0cf  0f28c5               movaps   xmm0, xmm5
0000000142cdd0d2  660f6f4d90           movdqa   xmm1, xmmword ptr [rbp - 0x70]
0000000142cdd0d7  410f28fc             movaps   xmm7, xmm12
0000000142cdd0db  0fc6c500             shufps   xmm0, xmm5, 0
0000000142cdd0df  0f58d0               addps    xmm2, xmm0
0000000142cdd0e2  0fc6edaa             shufps   xmm5, xmm5, 0xaa
0000000142cdd0e6  660f6f0502922c00     movdqa   xmm0, xmmword ptr [rip + 0x2c9202]
0000000142cdd0ee  410f5ec0             divps    xmm0, xmm8
0000000142cdd0f2  0f58d5               addps    xmm2, xmm5
0000000142cdd0f5  410fc6fc27           shufps   xmm7, xmm12, 0x27
0000000142cdd0fa  0f54c6               andps    xmm0, xmm6
0000000142cdd0fd  f3410f10ff           movss    xmm7, xmm15
0000000142cdd102  0fc6ff27             shufps   xmm7, xmm7, 0x27
0000000142cdd106  410f55f7             andnps   xmm6, xmm15
0000000142cdd10a  0f56c6               orps     xmm0, xmm6
0000000142cdd10d  410f28ea             movaps   xmm5, xmm10
0000000142cdd111  0f2875b0             movaps   xmm6, xmmword ptr [rbp - 0x50]
0000000142cdd115  0f28e7               movaps   xmm4, xmm7
0000000142cdd118  410fc6ea27           shufps   xmm5, xmm10, 0x27
0000000142cdd11d  0f16da               movlhps  xmm3, xmm2
0000000142cdd120  f3410f10ef           movss    xmm5, xmm15
0000000142cdd125  0f541d147a3c00       andps    xmm3, xmmword ptr [rip + 0x3c7a14]
0000000142cdd12c  0f59d8               mulps    xmm3, xmm0
0000000142cdd12f  0f2845a0             movaps   xmm0, xmmword ptr [rbp - 0x60]
0000000142cdd133  0f5c45e0             subps    xmm0, xmmword ptr [rbp - 0x20]
0000000142cdd137  0fc6ed27             shufps   xmm5, xmm5, 0x27
0000000142cdd13b  440f5ccb             subps    xmm9, xmm3
0000000142cdd13f  0f59f6               mulps    xmm6, xmm6
0000000142cdd142  0f28dd               movaps   xmm3, xmm5
0000000142cdd145  440f28d5             movaps   xmm10, xmm5
0000000142cdd149  0f5945d0             mulps    xmm0, xmmword ptr [rbp - 0x30]
0000000142cdd14d  0f57d9               xorps    xmm3, xmm1
0000000142cdd150  440f294c2450         movaps   xmmword ptr [rsp + 0x50], xmm9
0000000142cdd156  450f28cc             movaps   xmm9, xmm12
0000000142cdd15a  450f58cc             addps    xmm9, xmm12
0000000142cdd15e  440fc6d3cd           shufps   xmm10, xmm3, 0xcd
0000000142cdd163  0f2945a0             movaps   xmmword ptr [rbp - 0x60], xmm0
0000000142cdd167  0f28c7               movaps   xmm0, xmm7
0000000142cdd16a  0f57c1               xorps    xmm0, xmm1
0000000142cdd16d  0fc6e0db             shufps   xmm4, xmm0, 0xdb
0000000142cdd171  0f28d0               movaps   xmm2, xmm0
0000000142cdd174  0fc6d7ce             shufps   xmm2, xmm7, 0xce
0000000142cdd178  440f28f4             movaps   xmm14, xmm4
0000000142cdd17c  0fc6f8cd             shufps   xmm7, xmm0, 0xcd
0000000142cdd180  440f28ea             movaps   xmm13, xmm2
0000000142cdd184  440fc6f455           shufps   xmm14, xmm4, 0x55
0000000142cdd189  0f28c4               movaps   xmm0, xmm4
0000000142cdd18c  0fc6c400             shufps   xmm0, xmm4, 0
0000000142cdd190  0f59c4               mulps    xmm0, xmm4
0000000142cdd193  440f59f2             mulps    xmm14, xmm2
0000000142cdd197  450fc6c927           shufps   xmm9, xmm9, 0x27
0000000142cdd19c  f3450f10cf           movss    xmm9, xmm15
0000000142cdd1a1  440fc6ea55           shufps   xmm13, xmm2, 0x55
0000000142cdd1a6  450fc6c927           shufps   xmm9, xmm9, 0x27
0000000142cdd1ab  440f58f0             addps    xmm14, xmm0
0000000142cdd1af  0fc6fff8             shufps   xmm7, xmm7, 0xf8
0000000142cdd1b3  450f28c1             movaps   xmm8, xmm9
0000000142cdd1b7  440f59ea             mulps    xmm13, xmm2
0000000142cdd1bb  440f57c1             xorps    xmm8, xmm1
0000000142cdd1bf  0f28c5               movaps   xmm0, xmm5
0000000142cdd1c2  0fc6c3db             shufps   xmm0, xmm3, 0xdb
0000000142cdd1c6  0f28cc               movaps   xmm1, xmm4
0000000142cdd1c9  0fc6ccaa             shufps   xmm1, xmm4, 0xaa
0000000142cdd1cd  450f28d9             movaps   xmm11, xmm9
0000000142cdd1d1  0f59cf               mulps    xmm1, xmm7
0000000142cdd1d4  450fc6d8cd           shufps   xmm11, xmm8, 0xcd
0000000142cdd1d9  440f58f1             addps    xmm14, xmm1
0000000142cdd1dd  410f28c9             movaps   xmm1, xmm9
0000000142cdd1e1  410fc6c8db           shufps   xmm1, xmm8, 0xdb
0000000142cdd1e6  0f594dd0             mulps    xmm1, xmmword ptr [rbp - 0x30]
0000000142cdd1ea  440f58f0             addps    xmm14, xmm0
0000000142cdd1ee  0f28c2               movaps   xmm0, xmm2
0000000142cdd1f1  0fc6c200             shufps   xmm0, xmm2, 0
0000000142cdd1f5  0f59c4               mulps    xmm0, xmm4
0000000142cdd1f8  440f58f1             addps    xmm14, xmm1
0000000142cdd1fc  0f28ca               movaps   xmm1, xmm2
0000000142cdd1ff  0fc6caaa             shufps   xmm1, xmm2, 0xaa
0000000142cdd203  440f58e8             addps    xmm13, xmm0
0000000142cdd207  440f59f6             mulps    xmm14, xmm6
0000000142cdd20b  440f58351dda7b00     addps    xmm14, xmmword ptr [rip + 0x7bda1d]
0000000142cdd213  0f59cf               mulps    xmm1, xmm7
0000000142cdd216  440f28e7             movaps   xmm12, xmm7
0000000142cdd21a  440fc6e755           shufps   xmm12, xmm7, 0x55
0000000142cdd21f  0f28c7               movaps   xmm0, xmm7
0000000142cdd222  440f59e2             mulps    xmm12, xmm2
0000000142cdd226  440f58e9             addps    xmm13, xmm1
0000000142cdd22a  0fc6c700             shufps   xmm0, xmm7, 0
0000000142cdd22e  0f59c4               mulps    xmm0, xmm4
0000000142cdd231  0f28cf               movaps   xmm1, xmm7
0000000142cdd234  0f2865f0             movaps   xmm4, xmmword ptr [rbp - 0x10]
0000000142cdd238  0fc6cfaa             shufps   xmm1, xmm7, 0xaa
0000000142cdd23c  0f59cf               mulps    xmm1, xmm7
0000000142cdd23f  440f58e0             addps    xmm12, xmm0
0000000142cdd243  450fc6c1ce           shufps   xmm8, xmm9, 0xce
0000000142cdd248  440f5945d0           mulps    xmm8, xmmword ptr [rbp - 0x30]
0000000142cdd24d  0f28c4               movaps   xmm0, xmm4
0000000142cdd250  0fc6c4c9             shufps   xmm0, xmm4, 0xc9
0000000142cdd254  0fc6ddce             shufps   xmm3, xmm5, 0xce
0000000142cdd258  440f58e1             addps    xmm12, xmm1
0000000142cdd25c  450fc6d2f8           shufps   xmm10, xmm10, 0xf8
0000000142cdd261  440f58eb             addps    xmm13, xmm3
0000000142cdd265  450fc6dbf8           shufps   xmm11, xmm11, 0xf8
0000000142cdd26a  440f595dd0           mulps    xmm11, xmmword ptr [rbp - 0x30]
0000000142cdd26f  450f58e2             addps    xmm12, xmm10
0000000142cdd273  440f2855b0           movaps   xmm10, xmmword ptr [rbp - 0x50]
0000000142cdd278  450f58e8             addps    xmm13, xmm8
0000000142cdd27c  410f28ca             movaps   xmm1, xmm10
0000000142cdd280  450f58e3             addps    xmm12, xmm11
0000000142cdd284  440f285d40           movaps   xmm11, xmmword ptr [rbp + 0x40]
0000000142cdd289  410f59cb             mulps    xmm1, xmm11
0000000142cdd28d  440f59ee             mulps    xmm13, xmm6
0000000142cdd291  440f59e6             mulps    xmm12, xmm6
0000000142cdd295  0f588de0010000       addps    xmm1, xmmword ptr [rbp + 0x1e0]
0000000142cdd29c  440f582d9cd97b00     addps    xmm13, xmmword ptr [rip + 0x7bd99c]
0000000142cdd2a4  440f5825a4d97b00     addps    xmm12, xmmword ptr [rip + 0x7bd9a4]
0000000142cdd2ac  0f59c1               mulps    xmm0, xmm1
0000000142cdd2af  0f28d1               movaps   xmm2, xmm1
0000000142cdd2b2  0fc6d1c9             shufps   xmm2, xmm1, 0xc9
0000000142cdd2b6  0f594d00             mulps    xmm1, xmmword ptr [rbp]
0000000142cdd2ba  0f28da               movaps   xmm3, xmm2
0000000142cdd2bd  0f5955c0             mulps    xmm2, xmmword ptr [rbp - 0x40]
0000000142cdd2c1  0f59dc               mulps    xmm3, xmm4
0000000142cdd2c4  410f28e5             movaps   xmm4, xmm13
0000000142cdd2c8  410fc6e5d2           shufps   xmm4, xmm13, 0xd2
0000000142cdd2cd  0f5cd1               subps    xmm2, xmm1
0000000142cdd2d0  450fc6edc9           shufps   xmm13, xmm13, 0xc9
0000000142cdd2d5  410f28f5             movaps   xmm6, xmm13
0000000142cdd2d9  0f5cd8               subps    xmm3, xmm0
0000000142cdd2dc  410f28c3             movaps   xmm0, xmm11
0000000142cdd2e0  410f58c3             addps    xmm0, xmm11
0000000142cdd2e4  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000142cdd2e8  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142cdd2ec  0f58d0               addps    xmm2, xmm0
0000000142cdd2ef  0f28ca               movaps   xmm1, xmm2
0000000142cdd2f2  0fc6cac9             shufps   xmm1, xmm2, 0xc9
0000000142cdd2f6  0f595500             mulps    xmm2, xmmword ptr [rbp]
0000000142cdd2fa  0f594dc0             mulps    xmm1, xmmword ptr [rbp - 0x40]
0000000142cdd2fe  0f5cca               subps    xmm1, xmm2
0000000142cdd301  0f2855a0             movaps   xmm2, xmmword ptr [rbp - 0x60]
0000000142cdd305  440f28ca             movaps   xmm9, xmm2
0000000142cdd309  0f28c2               movaps   xmm0, xmm2
0000000142cdd30c  440fc6ca55           shufps   xmm9, xmm2, 0x55
0000000142cdd311  440f594d30           mulps    xmm9, xmmword ptr [rbp + 0x30]
0000000142cdd316  0fc6c200             shufps   xmm0, xmm2, 0
0000000142cdd31a  0f594520             mulps    xmm0, xmmword ptr [rbp + 0x20]
0000000142cdd31e  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cdd322  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000142cdd326  0f595510             mulps    xmm2, xmmword ptr [rbp + 0x10]
0000000142cdd32a  440f58c8             addps    xmm9, xmm0
0000000142cdd32e  0f28c4               movaps   xmm0, xmm4
0000000142cdd331  440f58ca             addps    xmm9, xmm2
0000000142cdd335  440f58c9             addps    xmm9, xmm1
0000000142cdd339  440f58cb             addps    xmm9, xmm3
0000000142cdd33d  410f28dc             movaps   xmm3, xmm12
0000000142cdd341  410fc6dcc9           shufps   xmm3, xmm12, 0xc9
0000000142cdd346  450fc6e4d2           shufps   xmm12, xmm12, 0xd2
0000000142cdd34b  410f59f4             mulps    xmm6, xmm12
0000000142cdd34f  0f59c3               mulps    xmm0, xmm3
0000000142cdd352  450f59ca             mulps    xmm9, xmm10
0000000142cdd356  0f5cf0               subps    xmm6, xmm0
0000000142cdd359  0f28ce               movaps   xmm1, xmm6
0000000142cdd35c  660f6f3dcc3c6b00     movdqa   xmm7, xmmword ptr [rip + 0x6b3ccc]
0000000142cdd364  410f28e9             movaps   xmm5, xmm9
0000000142cdd368  410f59ce             mulps    xmm1, xmm14
0000000142cdd36c  410f59f1             mulps    xmm6, xmm9
0000000142cdd370  410fc6e9d2           shufps   xmm5, xmm9, 0xd2
0000000142cdd375  440f28c1             movaps   xmm8, xmm1
0000000142cdd379  450fc6c9c9           shufps   xmm9, xmm9, 0xc9
0000000142cdd37e  440fc6c155           shufps   xmm8, xmm1, 0x55
0000000142cdd383  0f28c1               movaps   xmm0, xmm1
0000000142cdd386  0fc6c100             shufps   xmm0, xmm1, 0
0000000142cdd38a  410f28d1             movaps   xmm2, xmm9
0000000142cdd38e  440f58c0             addps    xmm8, xmm0
0000000142cdd392  410f59d4             mulps    xmm2, xmm12
0000000142cdd396  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142cdd39a  440f59cc             mulps    xmm9, xmm4
0000000142cdd39e  440f58c1             addps    xmm8, xmm1
0000000142cdd3a2  410f28c0             movaps   xmm0, xmm8
0000000142cdd3a6  0f540543d72900       andps    xmm0, xmmword ptr [rip + 0x29d743]
0000000142cdd3ad  0fc2f801             cmpltps  xmm7, xmm0
0000000142cdd3b1  0f28c5               movaps   xmm0, xmm5
0000000142cdd3b4  410f59ed             mulps    xmm5, xmm13
0000000142cdd3b8  0f59c3               mulps    xmm0, xmm3
0000000142cdd3bb  0f28de               movaps   xmm3, xmm6
0000000142cdd3be  0fc6de55             shufps   xmm3, xmm6, 0x55
0000000142cdd3c2  410f5ce9             subps    xmm5, xmm9
0000000142cdd3c6  0f5cd0               subps    xmm2, xmm0
0000000142cdd3c9  0f28c6               movaps   xmm0, xmm6
0000000142cdd3cc  0fc6c600             shufps   xmm0, xmm6, 0
0000000142cdd3d0  0f58d8               addps    xmm3, xmm0
0000000142cdd3d3  0fc6f6aa             shufps   xmm6, xmm6, 0xaa
0000000142cdd3d7  410f59ee             mulps    xmm5, xmm14
0000000142cdd3db  410f59d6             mulps    xmm2, xmm14
0000000142cdd3df  0f58de               addps    xmm3, xmm6
0000000142cdd3e2  0f28ca               movaps   xmm1, xmm2
0000000142cdd3e5  0f28c2               movaps   xmm0, xmm2
0000000142cdd3e8  0fc6c200             shufps   xmm0, xmm2, 0
0000000142cdd3ec  0fc6ca55             shufps   xmm1, xmm2, 0x55
0000000142cdd3f0  0f58c8               addps    xmm1, xmm0
0000000142cdd3f3  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000142cdd3f7  0f28c5               movaps   xmm0, xmm5
0000000142cdd3fa  0fc6c500             shufps   xmm0, xmm5, 0
0000000142cdd3fe  0f58ca               addps    xmm1, xmm2
0000000142cdd401  0f28d5               movaps   xmm2, xmm5
0000000142cdd404  0fc6d555             shufps   xmm2, xmm5, 0x55
0000000142cdd408  0f58d0               addps    xmm2, xmm0
0000000142cdd40b  0fc6edaa             shufps   xmm5, xmm5, 0xaa
0000000142cdd40f  660f6f05d98e2c00     movdqa   xmm0, xmmword ptr [rip + 0x2c8ed9]
0000000142cdd417  410f5ec0             divps    xmm0, xmm8
0000000142cdd41b  0f14d9               unpcklps xmm3, xmm1
0000000142cdd41e  0f58d5               addps    xmm2, xmm5
0000000142cdd421  0f54c7               andps    xmm0, xmm7
0000000142cdd424  410f55ff             andnps   xmm7, xmm15
0000000142cdd428  440f283d20772a00     movaps   xmm15, xmmword ptr [rip + 0x2a7720]
0000000142cdd430  0f56c7               orps     xmm0, xmm7
0000000142cdd433  0f16da               movlhps  xmm3, xmm2
0000000142cdd436  0f541d03773c00       andps    xmm3, xmmword ptr [rip + 0x3c7703]
0000000142cdd43d  0f59d8               mulps    xmm3, xmm0
0000000142cdd440  440f5cdb             subps    xmm11, xmm3
0000000142cdd444  0f281dd5d83800       movaps   xmm3, xmmword ptr [rip + 0x38d8d5]
0000000142cdd44b  410f28d3             movaps   xmm2, xmm11
0000000142cdd44f  410f59d2             mulps    xmm2, xmm10
0000000142cdd453  0f59d2               mulps    xmm2, xmm2
0000000142cdd456  0f28ca               movaps   xmm1, xmm2
0000000142cdd459  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cdd45d  f30f58d1             addss    xmm2, xmm1
0000000142cdd461  0f28c1               movaps   xmm0, xmm1
0000000142cdd464  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cdd468  f30f58d0             addss    xmm2, xmm0
0000000142cdd46c  410f28c7             movaps   xmm0, xmm15
0000000142cdd470  0f28ca               movaps   xmm1, xmm2
0000000142cdd473  0fc6ca00             shufps   xmm1, xmm2, 0
0000000142cdd477  0fc2c101             cmpltps  xmm0, xmm1
0000000142cdd47b  0f50c0               movmskps eax, xmm0
0000000142cdd47e  83f80f               cmp      eax, 0xf
0000000142cdd481  7512                 jne      0x142cdd495
0000000142cdd483  0f281d56702a00       movaps   xmm3, xmmword ptr [rip + 0x2a7056]
0000000142cdd48a  f30f51d2             sqrtss   xmm2, xmm2
0000000142cdd48e  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cdd492  0f5eda               divps    xmm3, xmm2
0000000142cdd495  0f28642450           movaps   xmm4, xmmword ptr [rsp + 0x50]
0000000142cdd49a  0f28d4               movaps   xmm2, xmm4
0000000142cdd49d  410f59d2             mulps    xmm2, xmm10
0000000142cdd4a1  0f59d2               mulps    xmm2, xmm2
0000000142cdd4a4  0f28ca               movaps   xmm1, xmm2
0000000142cdd4a7  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cdd4ab  f30f58d1             addss    xmm2, xmm1
0000000142cdd4af  0f28c1               movaps   xmm0, xmm1
0000000142cdd4b2  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cdd4b6  f30f58d0             addss    xmm2, xmm0
0000000142cdd4ba  410f28c7             movaps   xmm0, xmm15
0000000142cdd4be  0f28ca               movaps   xmm1, xmm2
0000000142cdd4c1  0fc6ca00             shufps   xmm1, xmm2, 0
0000000142cdd4c5  0fc2c101             cmpltps  xmm0, xmm1
0000000142cdd4c9  0f50c0               movmskps eax, xmm0
0000000142cdd4cc  83f80f               cmp      eax, 0xf
0000000142cdd4cf  7515                 jne      0x142cdd4e6
0000000142cdd4d1  0f2805a8fb9000       movaps   xmm0, xmmword ptr [rip + 0x90fba8]
0000000142cdd4d8  f30f51d2             sqrtss   xmm2, xmm2
0000000142cdd4dc  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cdd4e0  0f5ec2               divps    xmm0, xmm2
0000000142cdd4e3  0f5dd8               minps    xmm3, xmm0
0000000142cdd4e6  0f59e3               mulps    xmm4, xmm3
0000000142cdd4e9  4c8d4510             lea      r8, [rbp + 0x10]
0000000142cdd4ed  488d5520             lea      rdx, [rbp + 0x20]
0000000142cdd4f1  488bcf               mov      rcx, rdi
0000000142cdd4f4  440f59db             mulps    xmm11, xmm3
0000000142cdd4f8  0f296510             movaps   xmmword ptr [rbp + 0x10], xmm4
0000000142cdd4fc  440f295d20           movaps   xmmword ptr [rbp + 0x20], xmm11
0000000142cdd501  e8da7bfdff           call     0x142cb50e0
0000000142cdd506  f30f100e             movss    xmm1, dword ptr [rsi]
0000000142cdd50a  0f2f0dab6f2a00       comiss   xmm1, dword ptr [rip + 0x2a6fab]
0000000142cdd511  f3440f102dcad52900   movss    xmm13, dword ptr [rip + 0x29d5ca]
0000000142cdd51a  7364                 jae      0x142cdd580
0000000142cdd51c  410f28c5             movaps   xmm0, xmm13
0000000142cdd520  410f28f5             movaps   xmm6, xmm13
0000000142cdd524  f30f5cc1             subss    xmm0, xmm1
0000000142cdd528  488bcf               mov      rcx, rdi
0000000142cdd52b  f30f5ef0             divss    xmm6, xmm0
0000000142cdd52f  e84c69fdff           call     0x142cb3e80
0000000142cdd534  488bd8               mov      rbx, rax
0000000142cdd537  48c1e830             shr      rax, 0x30
0000000142cdd53b  413bc7               cmp      eax, r15d
0000000142cdd53e  7511                 jne      0x142cdd551
0000000142cdd540  83fbff               cmp      ebx, -1
0000000142cdd543  750c                 jne      0x142cdd551
0000000142cdd545  488bc3               mov      rax, rbx
0000000142cdd548  48c1e820             shr      rax, 0x20
0000000142cdd54c  6685c0               test     ax, ax
0000000142cdd54f  742f                 je       0x142cdd580
0000000142cdd551  0f2805a8742a00       movaps   xmm0, xmmword ptr [rip + 0x2a74a8]
0000000142cdd558  488d95a0000000       lea      rdx, [rbp + 0xa0]
0000000142cdd55f  f30f105e04           movss    xmm3, dword ptr [rsi + 4]
0000000142cdd564  0f28d6               movaps   xmm2, xmm6
0000000142cdd567  488bcb               mov      rcx, rbx
0000000142cdd56a  0f2985a0000000       movaps   xmmword ptr [rbp + 0xa0], xmm0
0000000142cdd571  e8dabefdff           call     0x142cb9450
0000000142cdd576  488bcb               mov      rcx, rbx
0000000142cdd579  e83271fdff           call     0x142cb46b0
0000000142cdd57e  ebb4                 jmp      0x142cdd534
0000000142cdd580  480fbe4c2420         movsx    rcx, byte ptr [rsp + 0x20]
0000000142cdd586  84c9                 test     cl, cl
0000000142cdd588  0f881e010000         js       0x142cdd6ac
0000000142cdd58e  3b4c2428             cmp      ecx, dword ptr [rsp + 0x28]
0000000142cdd592  0f8d14010000         jge      0x142cdd6ac
0000000142cdd598  488b4618             mov      rax, qword ptr [rsi + 0x18]
0000000142cdd59c  488bd9               mov      rbx, rcx
0000000142cdd59f  48c1e306             shl      rbx, 6
0000000142cdd5a3  807c183c00           cmp      byte ptr [rax + rbx + 0x3c], 0
0000000142cdd5a8  0f84fe000000         je       0x142cdd6ac
0000000142cdd5ae  4c8d8510020000       lea      r8, [rbp + 0x210]
0000000142cdd5b5  488bcf               mov      rcx, rdi
0000000142cdd5b8  488d9500020000       lea      rdx, [rbp + 0x200]
0000000142cdd5bf  e82c72fdff           call     0x142cb47f0
0000000142cdd5c4  0f289d00020000       movaps   xmm3, xmmword ptr [rbp + 0x200]
0000000142cdd5cb  488d9560020000       lea      rdx, [rbp + 0x260]
0000000142cdd5d2  488b4618             mov      rax, qword ptr [rsi + 0x18]
0000000142cdd5d6  0f28cb               movaps   xmm1, xmm3
0000000142cdd5d9  66440f6f542440       movdqa   xmm10, xmmword ptr [rsp + 0x40]
0000000142cdd5e0  0f28c3               movaps   xmm0, xmm3
0000000142cdd5e3  66440f6f642470       movdqa   xmm12, xmmword ptr [rsp + 0x70]
0000000142cdd5ea  488bcf               mov      rcx, rdi
0000000142cdd5ed  66440f6f5c2460       movdqa   xmm11, xmmword ptr [rsp + 0x60]
0000000142cdd5f4  0f106c0310           movups   xmm5, xmmword ptr [rbx + rax + 0x10]
0000000142cdd5f9  0fc6cbc9             shufps   xmm1, xmm3, 0xc9
0000000142cdd5fd  0f28d5               movaps   xmm2, xmm5
0000000142cdd600  0f59cd               mulps    xmm1, xmm5
0000000142cdd603  0f28e5               movaps   xmm4, xmm5
0000000142cdd606  0fc6d5c9             shufps   xmm2, xmm5, 0xc9
0000000142cdd60a  0f59c2               mulps    xmm0, xmm2
0000000142cdd60d  0fc6e51b             shufps   xmm4, xmm5, 0x1b
0000000142cdd611  410f57e2             xorps    xmm4, xmm10
0000000142cdd615  0f5cc8               subps    xmm1, xmm0
0000000142cdd618  0f28c5               movaps   xmm0, xmm5
0000000142cdd61b  0fc6c5ff             shufps   xmm0, xmm5, 0xff
0000000142cdd61f  0f59c3               mulps    xmm0, xmm3
0000000142cdd622  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cdd626  0f58c1               addps    xmm0, xmm1
0000000142cdd629  0f28c8               movaps   xmm1, xmm0
0000000142cdd62c  0fc6c8c9             shufps   xmm1, xmm0, 0xc9
0000000142cdd630  0f59cd               mulps    xmm1, xmm5
0000000142cdd633  0f59c2               mulps    xmm0, xmm2
0000000142cdd636  0f28d5               movaps   xmm2, xmm5
0000000142cdd639  0fc6d54e             shufps   xmm2, xmm5, 0x4e
0000000142cdd63d  410f57d4             xorps    xmm2, xmm12
0000000142cdd641  0f5cc8               subps    xmm1, xmm0
0000000142cdd644  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cdd648  0f58c9               addps    xmm1, xmm1
0000000142cdd64b  0f58cb               addps    xmm1, xmm3
0000000142cdd64e  0f289d10020000       movaps   xmm3, xmmword ptr [rbp + 0x210]
0000000142cdd655  0f28c3               movaps   xmm0, xmm3
0000000142cdd658  0fc6c300             shufps   xmm0, xmm3, 0
0000000142cdd65c  0f59e0               mulps    xmm4, xmm0
0000000142cdd65f  0f28c3               movaps   xmm0, xmm3
0000000142cdd662  0f580c03             addps    xmm1, xmmword ptr [rbx + rax]
0000000142cdd666  0fc6c355             shufps   xmm0, xmm3, 0x55
0000000142cdd66a  0f59d0               mulps    xmm2, xmm0
0000000142cdd66d  0f298d60020000       movaps   xmmword ptr [rbp + 0x260], xmm1
0000000142cdd674  0f28cb               movaps   xmm1, xmm3
0000000142cdd677  0fc6cbff             shufps   xmm1, xmm3, 0xff
0000000142cdd67b  0f59cd               mulps    xmm1, xmm5
0000000142cdd67e  0fc6edb1             shufps   xmm5, xmm5, 0xb1
0000000142cdd682  410f57eb             xorps    xmm5, xmm11
0000000142cdd686  0fc6dbaa             shufps   xmm3, xmm3, 0xaa
0000000142cdd68a  0f59eb               mulps    xmm5, xmm3
0000000142cdd68d  0f58e1               addps    xmm4, xmm1
0000000142cdd690  0f58e2               addps    xmm4, xmm2
0000000142cdd693  0f58e5               addps    xmm4, xmm5
0000000142cdd696  0f29a570020000       movaps   xmmword ptr [rbp + 0x270], xmm4
0000000142cdd69d  e83e7efdff           call     0x142cb54e0
0000000142cdd6a2  440f2875d0           movaps   xmm14, xmmword ptr [rbp - 0x30]
0000000142cdd6a7  e9fef0ffff           jmp      0x142cdc7aa
0000000142cdd6ac  440f2875d0           movaps   xmm14, xmmword ptr [rbp - 0x30]
0000000142cdd6b1  66440f6f5c2460       movdqa   xmm11, xmmword ptr [rsp + 0x60]
0000000142cdd6b8  66440f6f642470       movdqa   xmm12, xmmword ptr [rsp + 0x70]
0000000142cdd6bf  66440f6f4d80         movdqa   xmm9, xmmword ptr [rbp - 0x80]
0000000142cdd6c5  660f6f7d90           movdqa   xmm7, xmmword ptr [rbp - 0x70]
0000000142cdd6ca  f3440f10442424       movss    xmm8, dword ptr [rsp + 0x24]
0000000142cdd6d1  66440f6f542440       movdqa   xmm10, xmmword ptr [rsp + 0x40]
0000000142cdd6d8  0f57f6               xorps    xmm6, xmm6
0000000142cdd6db  41ffc5               inc      r13d
0000000142cdd6de  4983c640             add      r14, 0x40
0000000142cdd6e2  443b6c2428           cmp      r13d, dword ptr [rsp + 0x28]
0000000142cdd6e7  0f8c37eaffff         jl       0x142cdc124
0000000142cdd6ed  0f1086c0000000       movups   xmm0, xmmword ptr [rsi + 0xc0]
0000000142cdd6f4  0f108ed0000000       movups   xmm1, xmmword ptr [rsi + 0xd0]
0000000142cdd6fb  0f1186f0000000       movups   xmmword ptr [rsi + 0xf0], xmm0
0000000142cdd702  0f1086e0000000       movups   xmm0, xmmword ptr [rsi + 0xe0]
0000000142cdd709  0f118e00010000       movups   xmmword ptr [rsi + 0x100], xmm1
0000000142cdd710  0f108ea0000000       movups   xmm1, xmmword ptr [rsi + 0xa0]
0000000142cdd717  0f118610010000       movups   xmmword ptr [rsi + 0x110], xmm0
0000000142cdd71e  0f108690000000       movups   xmm0, xmmword ptr [rsi + 0x90]
0000000142cdd725  0f1186c0000000       movups   xmmword ptr [rsi + 0xc0], xmm0
0000000142cdd72c  0f1086b0000000       movups   xmm0, xmmword ptr [rsi + 0xb0]
0000000142cdd733  0f118ed0000000       movups   xmmword ptr [rsi + 0xd0], xmm1
0000000142cdd73a  0f1186e0000000       movups   xmmword ptr [rsi + 0xe0], xmm0
0000000142cdd741  e9050a0000           jmp      0x142cde14b
0000000142cdd746  85c0                 test     eax, eax
0000000142cdd748  0f8efd090000         jle      0x142cde14b
0000000142cdd74e  66440f6f3d89892a00   movdqa   xmm15, xmmword ptr [rip + 0x2a8989]
0000000142cdd757  4d8bf5               mov      r14, r13
0000000142cdd75a  66440f6f05fd354300   movdqa   xmm8, xmmword ptr [rip + 0x4335fd]
0000000142cdd763  66440f6f0d04364300   movdqa   xmm9, xmmword ptr [rip + 0x433604]
0000000142cdd76c  66440f6f1ddb354300   movdqa   xmm11, xmmword ptr [rip + 0x4335db]
0000000142cdd775  6666660f1f840000000000 nop      word ptr [rax + rax]
0000000142cdd780  4c8b7e18             mov      r15, qword ptr [rsi + 0x18]
0000000142cdd784  4b8b7c3e34           mov      rdi, qword ptr [r14 + r15 + 0x34]
0000000142cdd789  488bcf               mov      rcx, rdi
0000000142cdd78c  e80f74fdff           call     0x142cb4ba0
0000000142cdd791  84c0                 test     al, al
0000000142cdd793  0f8534010000         jne      0x142cdd8cd
0000000142cdd799  0f107310             movups   xmm6, xmmword ptr [rbx + 0x10]
0000000142cdd79d  488d9580020000       lea      rdx, [rbp + 0x280]
0000000142cdd7a4  430fbf443e30         movsx    eax, word ptr [r14 + r15 + 0x30]
0000000142cdd7aa  0f28e6               movaps   xmm4, xmm6
0000000142cdd7ad  410faf442418         imul     eax, dword ptr [r12 + 0x18]
0000000142cdd7b3  0f28d6               movaps   xmm2, xmm6
0000000142cdd7b6  0fc6d64e             shufps   xmm2, xmm6, 0x4e
0000000142cdd7ba  410f57d0             xorps    xmm2, xmm8
0000000142cdd7be  0fc6e61b             shufps   xmm4, xmm6, 0x1b
0000000142cdd7c2  410f57e1             xorps    xmm4, xmm9
0000000142cdd7c6  4863c8               movsxd   rcx, eax
0000000142cdd7c9  498b0424             mov      rax, qword ptr [r12]
0000000142cdd7cd  0f102c01             movups   xmm5, xmmword ptr [rcx + rax]
0000000142cdd7d1  498b442408           mov      rax, qword ptr [r12 + 8]
0000000142cdd7d6  0f101c01             movups   xmm3, xmmword ptr [rcx + rax]
0000000142cdd7da  488bcf               mov      rcx, rdi
0000000142cdd7dd  0f28c3               movaps   xmm0, xmm3
0000000142cdd7e0  0f28cb               movaps   xmm1, xmm3
0000000142cdd7e3  0fc6cbff             shufps   xmm1, xmm3, 0xff
0000000142cdd7e7  0f59ce               mulps    xmm1, xmm6
0000000142cdd7ea  0fc6c300             shufps   xmm0, xmm3, 0
0000000142cdd7ee  0f59e0               mulps    xmm4, xmm0
0000000142cdd7f1  0f28c3               movaps   xmm0, xmm3
0000000142cdd7f4  0fc6c355             shufps   xmm0, xmm3, 0x55
0000000142cdd7f8  0f59d0               mulps    xmm2, xmm0
0000000142cdd7fb  0f28c6               movaps   xmm0, xmm6
0000000142cdd7fe  0f58e1               addps    xmm4, xmm1
0000000142cdd801  0fc6c6b1             shufps   xmm0, xmm6, 0xb1
0000000142cdd805  410f57c7             xorps    xmm0, xmm15
0000000142cdd809  0fc6dbaa             shufps   xmm3, xmm3, 0xaa
0000000142cdd80d  0f59c3               mulps    xmm0, xmm3
0000000142cdd810  0f105b20             movups   xmm3, xmmword ptr [rbx + 0x20]
0000000142cdd814  0f58e2               addps    xmm4, xmm2
0000000142cdd817  0f59dd               mulps    xmm3, xmm5
0000000142cdd81a  0f58e0               addps    xmm4, xmm0
0000000142cdd81d  0f28c4               movaps   xmm0, xmm4
0000000142cdd820  0f59c4               mulps    xmm0, xmm4
0000000142cdd823  0f28c8               movaps   xmm1, xmm0
0000000142cdd826  0fc6c8b1             shufps   xmm1, xmm0, 0xb1
0000000142cdd82a  0f58c8               addps    xmm1, xmm0
0000000142cdd82d  0f28c3               movaps   xmm0, xmm3
0000000142cdd830  0f28d1               movaps   xmm2, xmm1
0000000142cdd833  0fc6d14e             shufps   xmm2, xmm1, 0x4e
0000000142cdd837  0f58d1               addps    xmm2, xmm1
0000000142cdd83a  0f57c9               xorps    xmm1, xmm1
0000000142cdd83d  f3410f10cd           movss    xmm1, xmm13
0000000142cdd842  f30f51d2             sqrtss   xmm2, xmm2
0000000142cdd846  f30f5eca             divss    xmm1, xmm2
0000000142cdd84a  0f28d6               movaps   xmm2, xmm6
0000000142cdd84d  0fc6c900             shufps   xmm1, xmm1, 0
0000000142cdd851  0f59cc               mulps    xmm1, xmm4
0000000142cdd854  0fc6d6c9             shufps   xmm2, xmm6, 0xc9
0000000142cdd858  0f59c2               mulps    xmm0, xmm2
0000000142cdd85b  0f298d90020000       movaps   xmmword ptr [rbp + 0x290], xmm1
0000000142cdd862  0f28cb               movaps   xmm1, xmm3
0000000142cdd865  0fc6cbc9             shufps   xmm1, xmm3, 0xc9
0000000142cdd869  0f59ce               mulps    xmm1, xmm6
0000000142cdd86c  0f5cc8               subps    xmm1, xmm0
0000000142cdd86f  0f28c6               movaps   xmm0, xmm6
0000000142cdd872  0fc6c6ff             shufps   xmm0, xmm6, 0xff
0000000142cdd876  0f59c3               mulps    xmm0, xmm3
0000000142cdd879  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cdd87d  0f58c1               addps    xmm0, xmm1
0000000142cdd880  0f28c8               movaps   xmm1, xmm0
0000000142cdd883  0fc6c8c9             shufps   xmm1, xmm0, 0xc9
0000000142cdd887  0f59ce               mulps    xmm1, xmm6
0000000142cdd88a  0f59c2               mulps    xmm0, xmm2
0000000142cdd88d  0f5cc8               subps    xmm1, xmm0
0000000142cdd890  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cdd894  0f58c9               addps    xmm1, xmm1
0000000142cdd897  0f58cb               addps    xmm1, xmm3
0000000142cdd89a  0f580b               addps    xmm1, xmmword ptr [rbx]
0000000142cdd89d  0f298d80020000       movaps   xmmword ptr [rbp + 0x280], xmm1
0000000142cdd8a4  e8377cfdff           call     0x142cb54e0
0000000142cdd8a9  0f280550712a00       movaps   xmm0, xmmword ptr [rip + 0x2a7150]
0000000142cdd8b0  430f11043e           movups   xmmword ptr [r14 + r15], xmm0
0000000142cdd8b5  0f280d94f42a00       movaps   xmm1, xmmword ptr [rip + 0x2af494]
0000000142cdd8bc  430f114c3e10         movups   xmmword ptr [r14 + r15 + 0x10], xmm1
0000000142cdd8c2  43c6443e3c00         mov      byte ptr [r14 + r15 + 0x3c], 0
0000000142cdd8c8  e96c080000           jmp      0x142cde139
0000000142cdd8cd  488bcf               mov      rcx, rdi
0000000142cdd8d0  e84b70fdff           call     0x142cb4920
0000000142cdd8d5  3c02                 cmp      al, 2
0000000142cdd8d7  0f845c080000         je       0x142cde139
0000000142cdd8dd  3c01                 cmp      al, 1
0000000142cdd8df  0f8593060000         jne      0x142cddf78
0000000142cdd8e5  430fbf443e30         movsx    eax, word ptr [r14 + r15 + 0x30]
0000000142cdd8eb  4c8d8590010000       lea      r8, [rbp + 0x190]
0000000142cdd8f2  47886c3e2e           mov      byte ptr [r14 + r15 + 0x2e], r13b
0000000142cdd8f7  488d9580010000       lea      rdx, [rbp + 0x180]
0000000142cdd8fe  410faf442418         imul     eax, dword ptr [r12 + 0x18]
0000000142cdd904  0f280515d43800       movaps   xmm0, xmmword ptr [rip + 0x38d415]
0000000142cdd90b  4863c8               movsxd   rcx, eax
0000000142cdd90e  498b0424             mov      rax, qword ptr [r12]
0000000142cdd912  0f103c01             movups   xmm7, xmmword ptr [rcx + rax]
0000000142cdd916  498b442408           mov      rax, qword ptr [r12 + 8]
0000000142cdd91b  0f103401             movups   xmm6, xmmword ptr [rcx + rax]
0000000142cdd91f  488bcf               mov      rcx, rdi
0000000142cdd922  0f2985a0010000       movaps   xmmword ptr [rbp + 0x1a0], xmm0
0000000142cdd929  e8c26efdff           call     0x142cb47f0
0000000142cdd92e  0f106310             movups   xmm4, xmmword ptr [rbx + 0x10]
0000000142cdd932  0f28ce               movaps   xmm1, xmm6
0000000142cdd935  0f288580010000       movaps   xmm0, xmmword ptr [rbp + 0x180]
0000000142cdd93c  0f28dc               movaps   xmm3, xmm4
0000000142cdd93f  0f5c03               subps    xmm0, xmmword ptr [rbx]
0000000142cdd942  440f28a590010000     movaps   xmm12, xmmword ptr [rbp + 0x190]
0000000142cdd94a  0f28d4               movaps   xmm2, xmm4
0000000142cdd94d  0fc6ceff             shufps   xmm1, xmm6, 0xff
0000000142cdd951  450f57d2             xorps    xmm10, xmm10
0000000142cdd955  0f59cc               mulps    xmm1, xmm4
0000000142cdd958  f3450f10d5           movss    xmm10, xmm13
0000000142cdd95d  0f298580010000       movaps   xmmword ptr [rbp + 0x180], xmm0
0000000142cdd964  0f28c6               movaps   xmm0, xmm6
0000000142cdd967  0fc6c600             shufps   xmm0, xmm6, 0
0000000142cdd96b  0fc6dc1b             shufps   xmm3, xmm4, 0x1b
0000000142cdd96f  410f57d9             xorps    xmm3, xmm9
0000000142cdd973  0fc6d44e             shufps   xmm2, xmm4, 0x4e
0000000142cdd977  0f59d8               mulps    xmm3, xmm0
0000000142cdd97a  410f57d0             xorps    xmm2, xmm8
0000000142cdd97e  0f28c6               movaps   xmm0, xmm6
0000000142cdd981  450f28c2             movaps   xmm8, xmm10
0000000142cdd985  0fc6c655             shufps   xmm0, xmm6, 0x55
0000000142cdd989  0f59d0               mulps    xmm2, xmm0
0000000142cdd98c  0f28c4               movaps   xmm0, xmm4
0000000142cdd98f  0fc6c4b1             shufps   xmm0, xmm4, 0xb1
0000000142cdd993  0f58d9               addps    xmm3, xmm1
0000000142cdd996  410f57c7             xorps    xmm0, xmm15
0000000142cdd99a  0fc6f6aa             shufps   xmm6, xmm6, 0xaa
0000000142cdd99e  0f59c6               mulps    xmm0, xmm6
0000000142cdd9a1  0f58da               addps    xmm3, xmm2
0000000142cdd9a4  0f28d4               movaps   xmm2, xmm4
0000000142cdd9a7  0fc6d4c9             shufps   xmm2, xmm4, 0xc9
0000000142cdd9ab  0f58d8               addps    xmm3, xmm0
0000000142cdd9ae  0f28c3               movaps   xmm0, xmm3
0000000142cdd9b1  0f59c3               mulps    xmm0, xmm3
0000000142cdd9b4  0f28c8               movaps   xmm1, xmm0
0000000142cdd9b7  0fc6c8b1             shufps   xmm1, xmm0, 0xb1
0000000142cdd9bb  0f58c8               addps    xmm1, xmm0
0000000142cdd9be  0f28c1               movaps   xmm0, xmm1
0000000142cdd9c1  0fc6c14e             shufps   xmm0, xmm1, 0x4e
0000000142cdd9c5  0f58c1               addps    xmm0, xmm1
0000000142cdd9c8  f30f51c0             sqrtss   xmm0, xmm0
0000000142cdd9cc  f3440f5ec0           divss    xmm8, xmm0
0000000142cdd9d1  450fc6c000           shufps   xmm8, xmm8, 0
0000000142cdd9d6  440f59c3             mulps    xmm8, xmm3
0000000142cdd9da  0f105b20             movups   xmm3, xmmword ptr [rbx + 0x20]
0000000142cdd9de  0f59df               mulps    xmm3, xmm7
0000000142cdd9e1  0f28cb               movaps   xmm1, xmm3
0000000142cdd9e4  0f28c3               movaps   xmm0, xmm3
0000000142cdd9e7  0f59c2               mulps    xmm0, xmm2
0000000142cdd9ea  0fc6cbc9             shufps   xmm1, xmm3, 0xc9
0000000142cdd9ee  0f59cc               mulps    xmm1, xmm4
0000000142cdd9f1  0f5cc8               subps    xmm1, xmm0
0000000142cdd9f4  0f28c4               movaps   xmm0, xmm4
0000000142cdd9f7  0fc6c4ff             shufps   xmm0, xmm4, 0xff
0000000142cdd9fb  0f59c3               mulps    xmm0, xmm3
0000000142cdd9fe  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cdda02  0f58c1               addps    xmm0, xmm1
0000000142cdda05  0f28f8               movaps   xmm7, xmm0
0000000142cdda08  0fc6f8c9             shufps   xmm7, xmm0, 0xc9
0000000142cdda0c  0f59fc               mulps    xmm7, xmm4
0000000142cdda0f  0f59c2               mulps    xmm0, xmm2
0000000142cdda12  0f5cf8               subps    xmm7, xmm0
0000000142cdda15  410f28c4             movaps   xmm0, xmm12
0000000142cdda19  0fc6ffc9             shufps   xmm7, xmm7, 0xc9
0000000142cdda1d  0f58ff               addps    xmm7, xmm7
0000000142cdda20  0f58fb               addps    xmm7, xmm3
0000000142cdda23  410f59c0             mulps    xmm0, xmm8
0000000142cdda27  0f28c8               movaps   xmm1, xmm0
0000000142cdda2a  0fc6c8b1             shufps   xmm1, xmm0, 0xb1
0000000142cdda2e  0f58c8               addps    xmm1, xmm0
0000000142cdda31  0f28c1               movaps   xmm0, xmm1
0000000142cdda34  0fc6c14e             shufps   xmm0, xmm1, 0x4e
0000000142cdda38  0f58c1               addps    xmm0, xmm1
0000000142cdda3b  0fc205bd6f2a0001     cmpltps  xmm0, xmmword ptr [rip + 0x2a6fbd]
0000000142cdda43  0f50c0               movmskps eax, xmm0
0000000142cdda46  83f80f               cmp      eax, 0xf
0000000142cdda49  7508                 jne      0x142cdda53
0000000142cdda4b  440f57054d3d2a00     xorps    xmm8, xmmword ptr [rip + 0x2a3d4d]
0000000142cdda53  488bcf               mov      rcx, rdi
0000000142cdda56  450f57e3             xorps    xmm12, xmm11
0000000142cdda5a  e8f168fdff           call     0x142cb4350
0000000142cdda5f  440f28ad90010000     movaps   xmm13, xmmword ptr [rbp + 0x190]
0000000142cdda67  440f28f8             movaps   xmm15, xmm0
0000000142cdda6b  0f28d8               movaps   xmm3, xmm0
0000000142cdda6e  0f28c8               movaps   xmm1, xmm0
0000000142cdda71  0fc6d8c9             shufps   xmm3, xmm0, 0xc9
0000000142cdda75  410f28d5             movaps   xmm2, xmm13
0000000142cdda79  410fc6d5c9           shufps   xmm2, xmm13, 0xc9
0000000142cdda7e  410f28c5             movaps   xmm0, xmm13
0000000142cdda82  0f59c3               mulps    xmm0, xmm3
0000000142cdda85  0f59ca               mulps    xmm1, xmm2
0000000142cdda88  0f295d40             movaps   xmmword ptr [rbp + 0x40], xmm3
0000000142cdda8c  0f5cc1               subps    xmm0, xmm1
0000000142cdda8f  410f28cd             movaps   xmm1, xmm13
0000000142cdda93  410fc6cdff           shufps   xmm1, xmm13, 0xff
0000000142cdda98  410f59cf             mulps    xmm1, xmm15
0000000142cdda9c  0fc6c0c9             shufps   xmm0, xmm0, 0xc9
0000000142cddaa0  0f58c8               addps    xmm1, xmm0
0000000142cddaa3  410f28c7             movaps   xmm0, xmm15
0000000142cddaa7  0f28f1               movaps   xmm6, xmm1
0000000142cddaaa  0fc6f1c9             shufps   xmm6, xmm1, 0xc9
0000000142cddaae  0f59ca               mulps    xmm1, xmm2
0000000142cddab1  410f28d0             movaps   xmm2, xmm8
0000000142cddab5  410f59f5             mulps    xmm6, xmm13
0000000142cddab9  410fc6d0c9           shufps   xmm2, xmm8, 0xc9
0000000142cddabe  0f59c2               mulps    xmm0, xmm2
0000000142cddac1  0f5cf1               subps    xmm6, xmm1
0000000142cddac4  410f28c8             movaps   xmm1, xmm8
0000000142cddac8  0f59cb               mulps    xmm1, xmm3
0000000142cddacb  410f28dd             movaps   xmm3, xmm13
0000000142cddacf  0f571d7a324300       xorps    xmm3, xmmword ptr [rip + 0x43327a]
0000000142cddad6  0fc6f6c9             shufps   xmm6, xmm6, 0xc9
0000000142cddada  0f5cc8               subps    xmm1, xmm0
0000000142cddadd  410f28c0             movaps   xmm0, xmm8
0000000142cddae1  410fc6c0ff           shufps   xmm0, xmm8, 0xff
0000000142cddae6  0f58f6               addps    xmm6, xmm6
0000000142cddae9  410f59c7             mulps    xmm0, xmm15
0000000142cddaed  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cddaf1  410f58f7             addps    xmm6, xmm15
0000000142cddaf5  0f58c1               addps    xmm0, xmm1
0000000142cddaf8  0f58b580010000       addps    xmm6, xmmword ptr [rbp + 0x180]
0000000142cddaff  440f28c8             movaps   xmm9, xmm0
0000000142cddb03  440fc6c8c9           shufps   xmm9, xmm0, 0xc9
0000000142cddb08  0f59c2               mulps    xmm0, xmm2
0000000142cddb0b  450f59c8             mulps    xmm9, xmm8
0000000142cddb0f  440f5cc8             subps    xmm9, xmm0
0000000142cddb13  410f28c5             movaps   xmm0, xmm13
0000000142cddb17  410f59c0             mulps    xmm0, xmm8
0000000142cddb1b  450fc6c9c9           shufps   xmm9, xmm9, 0xc9
0000000142cddb20  0f28c8               movaps   xmm1, xmm0
0000000142cddb23  450f58c9             addps    xmm9, xmm9
0000000142cddb27  0fc6c8b1             shufps   xmm1, xmm0, 0xb1
0000000142cddb2b  0f58c8               addps    xmm1, xmm0
0000000142cddb2e  450f58cf             addps    xmm9, xmm15
0000000142cddb32  0f28c1               movaps   xmm0, xmm1
0000000142cddb35  0fc6c14e             shufps   xmm0, xmm1, 0x4e
0000000142cddb39  0f58c1               addps    xmm0, xmm1
0000000142cddb3c  440f58cf             addps    xmm9, xmm7
0000000142cddb40  0f283db96e2a00       movaps   xmm7, xmmword ptr [rip + 0x2a6eb9]
0000000142cddb47  0f28cf               movaps   xmm1, xmm7
0000000142cddb4a  0f297df0             movaps   xmmword ptr [rbp - 0x10], xmm7
0000000142cddb4e  0fc2c802             cmpleps  xmm1, xmm0
0000000142cddb52  660f6f05463c2a00     movdqa   xmm0, xmmword ptr [rip + 0x2a3c46]
0000000142cddb5a  0f28e1               movaps   xmm4, xmm1
0000000142cddb5d  410f57c0             xorps    xmm0, xmm8
0000000142cddb61  450f28d9             movaps   xmm11, xmm9
0000000142cddb65  0f55e0               andnps   xmm4, xmm0
0000000142cddb68  0f294500             movaps   xmmword ptr [rbp], xmm0
0000000142cddb6c  410f28c0             movaps   xmm0, xmm8
0000000142cddb70  440f5cde             subps    xmm11, xmm6
0000000142cddb74  0f54c1               andps    xmm0, xmm1
0000000142cddb77  0f56e0               orps     xmm4, xmm0
0000000142cddb7a  0f28c3               movaps   xmm0, xmm3
0000000142cddb7d  410f5ce5             subps    xmm4, xmm13
0000000142cddb81  440f295d30           movaps   xmmword ptr [rbp + 0x30], xmm11
0000000142cddb86  0f592593d13800       mulps    xmm4, xmmword ptr [rip + 0x38d193]
0000000142cddb8d  0f28ec               movaps   xmm5, xmm4
0000000142cddb90  0fc6ec1b             shufps   xmm5, xmm4, 0x1b
0000000142cddb94  0f572dd5314300       xorps    xmm5, xmmword ptr [rip + 0x4331d5]
0000000142cddb9b  0fc6c300             shufps   xmm0, xmm3, 0
0000000142cddb9f  0f28d4               movaps   xmm2, xmm4
0000000142cddba2  0fc6d44e             shufps   xmm2, xmm4, 0x4e
0000000142cddba6  0f28cb               movaps   xmm1, xmm3
0000000142cddba9  0f5715b0314300       xorps    xmm2, xmmword ptr [rip + 0x4331b0]
0000000142cddbb0  0f59e8               mulps    xmm5, xmm0
0000000142cddbb3  0f28c3               movaps   xmm0, xmm3
0000000142cddbb6  0fc6c355             shufps   xmm0, xmm3, 0x55
0000000142cddbba  0f59d0               mulps    xmm2, xmm0
0000000142cddbbd  0fc6cbff             shufps   xmm1, xmm3, 0xff
0000000142cddbc1  0f59cc               mulps    xmm1, xmm4
0000000142cddbc4  0fc6e4b1             shufps   xmm4, xmm4, 0xb1
0000000142cddbc8  0f572511852a00       xorps    xmm4, xmmword ptr [rip + 0x2a8511]
0000000142cddbcf  0fc6dbaa             shufps   xmm3, xmm3, 0xaa
0000000142cddbd3  0f58e9               addps    xmm5, xmm1
0000000142cddbd6  0f59e3               mulps    xmm4, xmm3
0000000142cddbd9  410f28db             movaps   xmm3, xmm11
0000000142cddbdd  0f297dc0             movaps   xmmword ptr [rbp - 0x40], xmm7
0000000142cddbe1  410f59de             mulps    xmm3, xmm14
0000000142cddbe5  0f58ea               addps    xmm5, xmm2
0000000142cddbe8  410f28d3             movaps   xmm2, xmm11
0000000142cddbec  410f59d3             mulps    xmm2, xmm11
0000000142cddbf0  0f58ec               addps    xmm5, xmm4
0000000142cddbf3  0f28ca               movaps   xmm1, xmm2
0000000142cddbf6  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cddbfa  f30f58d1             addss    xmm2, xmm1
0000000142cddbfe  0f28c1               movaps   xmm0, xmm1
0000000142cddc01  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cddc05  0f58ed               addps    xmm5, xmm5
0000000142cddc08  f30f58d0             addss    xmm2, xmm0
0000000142cddc0c  0f28053d6f2a00       movaps   xmm0, xmmword ptr [rip + 0x2a6f3d]
0000000142cddc13  0f28e5               movaps   xmm4, xmm5
0000000142cddc16  410f59e6             mulps    xmm4, xmm14
0000000142cddc1a  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cddc1e  0fc2c201             cmpltps  xmm0, xmm2
0000000142cddc22  0f2815f7d03800       movaps   xmm2, xmmword ptr [rip + 0x38d0f7]
0000000142cddc29  0f50c0               movmskps eax, xmm0
0000000142cddc2c  83f80f               cmp      eax, 0xf
0000000142cddc2f  7504                 jne      0x142cddc35
0000000142cddc31  0f2955c0             movaps   xmmword ptr [rbp - 0x40], xmm2
0000000142cddc35  0f59ed               mulps    xmm5, xmm5
0000000142cddc38  440f28df             movaps   xmm11, xmm7
0000000142cddc3c  0f28cd               movaps   xmm1, xmm5
0000000142cddc3f  0fc6cd99             shufps   xmm1, xmm5, 0x99
0000000142cddc43  f30f58e9             addss    xmm5, xmm1
0000000142cddc47  0f28c1               movaps   xmm0, xmm1
0000000142cddc4a  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cddc4e  f30f58e8             addss    xmm5, xmm0
0000000142cddc52  0f280517f49000       movaps   xmm0, xmmword ptr [rip + 0x90f417]
0000000142cddc59  0fc6ed00             shufps   xmm5, xmm5, 0
0000000142cddc5d  0fc2c501             cmpltps  xmm0, xmm5
0000000142cddc61  0f50c0               movmskps eax, xmm0
0000000142cddc64  83f80f               cmp      eax, 0xf
0000000142cddc67  7504                 jne      0x142cddc6d
0000000142cddc69  440f28da             movaps   xmm11, xmm2
0000000142cddc6d  440f5f5dc0           maxps    xmm11, xmmword ptr [rbp - 0x40]
0000000142cddc72  0f284d50             movaps   xmm1, xmmword ptr [rbp + 0x50]
0000000142cddc76  0f28c7               movaps   xmm0, xmm7
0000000142cddc79  440f5fd9             maxps    xmm11, xmm1
0000000142cddc7d  410fc2c301           cmpltps  xmm0, xmm11
0000000142cddc82  0f50c0               movmskps eax, xmm0
0000000142cddc85  83f80f               cmp      eax, 0xf
0000000142cddc88  0f8578020000         jne      0x142cddf06
0000000142cddc8e  0fc2f901             cmpltps  xmm7, xmm1
0000000142cddc92  0f50c7               movmskps eax, xmm7
0000000142cddc95  83f80f               cmp      eax, 0xf
0000000142cddc98  0f8568020000         jne      0x142cddf06
0000000142cddc9e  410f28f8             movaps   xmm7, xmm8
0000000142cddca2  410f5cfd             subps    xmm7, xmm13
0000000142cddca6  410f59fb             mulps    xmm7, xmm11
0000000142cddcaa  410f58fd             addps    xmm7, xmm13
0000000142cddcae  0f28c7               movaps   xmm0, xmm7
0000000142cddcb1  0f59c7               mulps    xmm0, xmm7
0000000142cddcb4  0f28c8               movaps   xmm1, xmm0
0000000142cddcb7  0fc6c8b1             shufps   xmm1, xmm0, 0xb1
0000000142cddcbb  0f58c8               addps    xmm1, xmm0
0000000142cddcbe  0f28d1               movaps   xmm2, xmm1
0000000142cddcc1  0fc6d14e             shufps   xmm2, xmm1, 0x4e
0000000142cddcc5  0f58d1               addps    xmm2, xmm1
0000000142cddcc8  0f2f15492b4300       comiss   xmm2, dword ptr [rip + 0x432b49]
0000000142cddccf  7615                 jbe      0x142cddce6
0000000142cddcd1  f30f51d2             sqrtss   xmm2, xmm2
0000000142cddcd5  410f28c2             movaps   xmm0, xmm10
0000000142cddcd9  f30f5ec2             divss    xmm0, xmm2
0000000142cddcdd  0fc6c000             shufps   xmm0, xmm0, 0
0000000142cddce1  0f59f8               mulps    xmm7, xmm0
0000000142cddce4  eb04                 jmp      0x142cddcea
0000000142cddce6  410f28fd             movaps   xmm7, xmm13
0000000142cddcea  440f595d30           mulps    xmm11, xmmword ptr [rbp + 0x30]
0000000142cddcef  488d95c0020000       lea      rdx, [rbp + 0x2c0]
0000000142cddcf6  488bcf               mov      rcx, rdi
0000000142cddcf9  0f28d7               movaps   xmm2, xmm7
0000000142cddcfc  0f29bdd0020000       movaps   xmmword ptr [rbp + 0x2d0], xmm7
0000000142cddd03  0fc6d7c9             shufps   xmm2, xmm7, 0xc9
0000000142cddd07  0f28cf               movaps   xmm1, xmm7
0000000142cddd0a  0f594d40             mulps    xmm1, xmmword ptr [rbp + 0x40]
0000000142cddd0e  410f28c7             movaps   xmm0, xmm15
0000000142cddd12  0f59c2               mulps    xmm0, xmm2
0000000142cddd15  440f58de             addps    xmm11, xmm6
0000000142cddd19  0f5cc8               subps    xmm1, xmm0
0000000142cddd1c  410f28f3             movaps   xmm6, xmm11
0000000142cddd20  0f28c7               movaps   xmm0, xmm7
0000000142cddd23  0fc6c7ff             shufps   xmm0, xmm7, 0xff
0000000142cddd27  410f59c7             mulps    xmm0, xmm15
0000000142cddd2b  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cddd2f  0f58c1               addps    xmm0, xmm1
0000000142cddd32  0f28c8               movaps   xmm1, xmm0
0000000142cddd35  0fc6c8c9             shufps   xmm1, xmm0, 0xc9
0000000142cddd39  0f59cf               mulps    xmm1, xmm7
0000000142cddd3c  0f59c2               mulps    xmm0, xmm2
0000000142cddd3f  0f5cc8               subps    xmm1, xmm0
0000000142cddd42  0f1003               movups   xmm0, xmmword ptr [rbx]
0000000142cddd45  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cddd49  0f58c9               addps    xmm1, xmm1
0000000142cddd4c  410f58cf             addps    xmm1, xmm15
0000000142cddd50  0f5cf1               subps    xmm6, xmm1
0000000142cddd53  0f58c6               addps    xmm0, xmm6
0000000142cddd56  0f2985c0020000       movaps   xmmword ptr [rbp + 0x2c0], xmm0
0000000142cddd5d  e87e77fdff           call     0x142cb54e0
0000000142cddd62  660f6f2d06304300     movdqa   xmm5, xmmword ptr [rip + 0x433006]
0000000142cddd6a  410f28c4             movaps   xmm0, xmm12
0000000142cddd6e  66440f6f3d69832a00   movdqa   xmm15, xmmword ptr [rip + 0x2a8369]
0000000142cddd77  410f28cc             movaps   xmm1, xmm12
0000000142cddd7b  410fc6c400           shufps   xmm0, xmm12, 0
0000000142cddd80  0f28df               movaps   xmm3, xmm7
0000000142cddd83  410fc6ccff           shufps   xmm1, xmm12, 0xff
0000000142cddd88  0f28d7               movaps   xmm2, xmm7
0000000142cddd8b  0f59cf               mulps    xmm1, xmm7
0000000142cddd8e  0fc6df1b             shufps   xmm3, xmm7, 0x1b
0000000142cddd92  0f57dd               xorps    xmm3, xmm5
0000000142cddd95  0fc6d74e             shufps   xmm2, xmm7, 0x4e
0000000142cddd99  0f5715c02f4300       xorps    xmm2, xmmword ptr [rip + 0x432fc0]
0000000142cddda0  0f59d8               mulps    xmm3, xmm0
0000000142cddda3  410f28c4             movaps   xmm0, xmm12
0000000142cddda7  410fc6c455           shufps   xmm0, xmm12, 0x55
0000000142cdddac  0f59d0               mulps    xmm2, xmm0
0000000142cdddaf  0f28c7               movaps   xmm0, xmm7
0000000142cdddb2  0fc6c7b1             shufps   xmm0, xmm7, 0xb1
0000000142cdddb6  0f58d9               addps    xmm3, xmm1
0000000142cdddb9  410f57c7             xorps    xmm0, xmm15
0000000142cdddbd  450fc6e4aa           shufps   xmm12, xmm12, 0xaa
0000000142cdddc2  410f59c4             mulps    xmm0, xmm12
0000000142cdddc6  0f58da               addps    xmm3, xmm2
0000000142cdddc9  0f58d8               addps    xmm3, xmm0
0000000142cdddcc  0f28c3               movaps   xmm0, xmm3
0000000142cdddcf  0f59c3               mulps    xmm0, xmm3
0000000142cdddd2  0f28c8               movaps   xmm1, xmm0
0000000142cdddd5  0fc6c8b1             shufps   xmm1, xmm0, 0xb1
0000000142cdddd9  0f58c8               addps    xmm1, xmm0
0000000142cddddc  0f28c1               movaps   xmm0, xmm1
0000000142cddddf  0fc6c14e             shufps   xmm0, xmm1, 0x4e
0000000142cddde3  0f58c1               addps    xmm0, xmm1
0000000142cddde6  f30f51c0             sqrtss   xmm0, xmm0
0000000142cdddea  f3440f5ed0           divss    xmm10, xmm0
0000000142cdddef  450fc6d200           shufps   xmm10, xmm10, 0
0000000142cdddf4  440f59d3             mulps    xmm10, xmm3
0000000142cdddf8  470f11543e10         movups   xmmword ptr [r14 + r15 + 0x10], xmm10
0000000142cdddfe  410f28d2             movaps   xmm2, xmm10
0000000142cdde02  0f289d80010000       movaps   xmm3, xmmword ptr [rbp + 0x180]
0000000142cdde09  0f28cb               movaps   xmm1, xmm3
0000000142cdde0c  410fc6d2c9           shufps   xmm2, xmm10, 0xc9
0000000142cdde11  0fc6cbc9             shufps   xmm1, xmm3, 0xc9
0000000142cdde15  0f28c3               movaps   xmm0, xmm3
0000000142cdde18  0f59c2               mulps    xmm0, xmm2
0000000142cdde1b  410f59ca             mulps    xmm1, xmm10
0000000142cdde1f  0f5cc8               subps    xmm1, xmm0
0000000142cdde22  410f28c2             movaps   xmm0, xmm10
0000000142cdde26  410fc6c2ff           shufps   xmm0, xmm10, 0xff
0000000142cdde2b  0f59c3               mulps    xmm0, xmm3
0000000142cdde2e  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cdde32  0f58c1               addps    xmm0, xmm1
0000000142cdde35  0f59d0               mulps    xmm2, xmm0
0000000142cdde38  0f28c8               movaps   xmm1, xmm0
0000000142cdde3b  0fc6c8c9             shufps   xmm1, xmm0, 0xc9
0000000142cdde3f  0f28c7               movaps   xmm0, xmm7
0000000142cdde42  410f59ca             mulps    xmm1, xmm10
0000000142cdde46  410f59c0             mulps    xmm0, xmm8
0000000142cdde4a  0f5cca               subps    xmm1, xmm2
0000000142cdde4d  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cdde51  0f58c9               addps    xmm1, xmm1
0000000142cdde54  0f58cb               addps    xmm1, xmm3
0000000142cdde57  0f5cf1               subps    xmm6, xmm1
0000000142cdde5a  0f28c8               movaps   xmm1, xmm0
0000000142cdde5d  0fc6c8b1             shufps   xmm1, xmm0, 0xb1
0000000142cdde61  0f58c8               addps    xmm1, xmm0
0000000142cdde64  430f11343e           movups   xmmword ptr [r14 + r15], xmm6
0000000142cdde69  43c6443e3c01         mov      byte ptr [r14 + r15 + 0x3c], 1
0000000142cdde6f  0f28c1               movaps   xmm0, xmm1
0000000142cdde72  0fc6c14e             shufps   xmm0, xmm1, 0x4e
0000000142cdde76  0f58c1               addps    xmm0, xmm1
0000000142cdde79  0f280d806b2a00       movaps   xmm1, xmmword ptr [rip + 0x2a6b80]
0000000142cdde80  0fc2c802             cmpleps  xmm1, xmm0
0000000142cdde84  440f54c1             andps    xmm8, xmm1
0000000142cdde88  0f28d9               movaps   xmm3, xmm1
0000000142cdde8b  0f555d00             andnps   xmm3, xmmword ptr [rbp]
0000000142cdde8f  410f56d8             orps     xmm3, xmm8
0000000142cdde93  66440f6f05c42e4300   movdqa   xmm8, xmmword ptr [rip + 0x432ec4]
0000000142cdde9c  0f5cdf               subps    xmm3, xmm7
0000000142cdde9f  0f573daa2e4300       xorps    xmm7, xmmword ptr [rip + 0x432eaa]
0000000142cddea6  0f28c7               movaps   xmm0, xmm7
0000000142cddea9  0f28cf               movaps   xmm1, xmm7
0000000142cddeac  0fc6c700             shufps   xmm0, xmm7, 0
0000000142cddeb0  0fc6cfff             shufps   xmm1, xmm7, 0xff
0000000142cddeb4  410f59de             mulps    xmm3, xmm14
0000000142cddeb8  0f28e3               movaps   xmm4, xmm3
0000000142cddebb  0f59cb               mulps    xmm1, xmm3
0000000142cddebe  0fc6e31b             shufps   xmm4, xmm3, 0x1b
0000000142cddec2  0f28d3               movaps   xmm2, xmm3
0000000142cddec5  0fc6d34e             shufps   xmm2, xmm3, 0x4e
0000000142cddec9  0f57e5               xorps    xmm4, xmm5
0000000142cddecc  0f59e0               mulps    xmm4, xmm0
0000000142cddecf  410f57d0             xorps    xmm2, xmm8
0000000142cdded3  0fc6dbb1             shufps   xmm3, xmm3, 0xb1
0000000142cdded7  0f28c7               movaps   xmm0, xmm7
0000000142cddeda  410f57df             xorps    xmm3, xmm15
0000000142cddede  0fc6c755             shufps   xmm0, xmm7, 0x55
0000000142cddee2  0f59d0               mulps    xmm2, xmm0
0000000142cddee5  0f58e1               addps    xmm4, xmm1
0000000142cddee8  0fc6ffaa             shufps   xmm7, xmm7, 0xaa
0000000142cddeec  0f59df               mulps    xmm3, xmm7
0000000142cddeef  0f58e2               addps    xmm4, xmm2
0000000142cddef2  0f58e3               addps    xmm4, xmm3
0000000142cddef5  410f28d9             movaps   xmm3, xmm9
0000000142cddef9  410f5cdb             subps    xmm3, xmm11
0000000142cddefd  0f58e4               addps    xmm4, xmm4
0000000142cddf00  410f59de             mulps    xmm3, xmm14
0000000142cddf04  eb2e                 jmp      0x142cddf34
0000000142cddf06  0f2845f0             movaps   xmm0, xmmword ptr [rbp - 0x10]
0000000142cddf0a  430f11043e           movups   xmmword ptr [r14 + r15], xmm0
0000000142cddf0f  0f28053aee2a00       movaps   xmm0, xmmword ptr [rip + 0x2aee3a]
0000000142cddf16  430f11443e10         movups   xmmword ptr [r14 + r15 + 0x10], xmm0
0000000142cddf1c  43c6443e3c00         mov      byte ptr [r14 + r15 + 0x3c], 0
0000000142cddf22  66440f6f3db5812a00   movdqa   xmm15, xmmword ptr [rip + 0x2a81b5]
0000000142cddf2b  66440f6f052c2e4300   movdqa   xmm8, xmmword ptr [rip + 0x432e2c]
0000000142cddf34  4c8d85b0000000       lea      r8, [rbp + 0xb0]
0000000142cddf3b  0f29a5b0000000       movaps   xmmword ptr [rbp + 0xb0], xmm4
0000000142cddf42  488d95c0000000       lea      rdx, [rbp + 0xc0]
0000000142cddf49  0f299dc0000000       movaps   xmmword ptr [rbp + 0xc0], xmm3
0000000142cddf50  488bcf               mov      rcx, rdi
0000000142cddf53  e88871fdff           call     0x142cb50e0
0000000142cddf58  f3440f102d83cb2900   movss    xmm13, dword ptr [rip + 0x29cb83]
0000000142cddf61  66440f6f0d062e4300   movdqa   xmm9, xmmword ptr [rip + 0x432e06]
0000000142cddf6a  66440f6f1ddd2d4300   movdqa   xmm11, xmmword ptr [rip + 0x432ddd]
0000000142cddf73  e9c1010000           jmp      0x142cde139
0000000142cddf78  6643837c3e2cff       cmp      word ptr [r14 + r15 + 0x2c], -1
0000000142cddf7f  750b                 jne      0x142cddf8c
0000000142cddf81  43c6443e2eff         mov      byte ptr [r14 + r15 + 0x2e], 0xff
0000000142cddf87  e9ad010000           jmp      0x142cde139
0000000142cddf8c  488bcf               mov      rcx, rdi
0000000142cddf8f  e8ec5efdff           call     0x142cb3e80
0000000142cddf94  41bcffff0000         mov      r12d, 0xffff
0000000142cddf9a  488bc8               mov      rcx, rax
0000000142cddf9d  488bd8               mov      rbx, rax
0000000142cddfa0  8bd0                 mov      edx, eax
0000000142cddfa2  48c1e930             shr      rcx, 0x30
0000000142cddfa6  48c1e820             shr      rax, 0x20
0000000142cddfaa  66413bcc             cmp      cx, r12w
0000000142cddfae  750a                 jne      0x142cddfba
0000000142cddfb0  83faff               cmp      edx, -1
0000000142cddfb3  7505                 jne      0x142cddfba
0000000142cddfb5  6685c0               test     ax, ax
0000000142cddfb8  7430                 je       0x142cddfea
0000000142cddfba  0f28053f6a2a00       movaps   xmm0, xmmword ptr [rip + 0x2a6a3f]
0000000142cddfc1  488d95d0000000       lea      rdx, [rbp + 0xd0]
0000000142cddfc8  f30f105e04           movss    xmm3, dword ptr [rsi + 4]
0000000142cddfcd  410f28d5             movaps   xmm2, xmm13
0000000142cddfd1  488bcb               mov      rcx, rbx
0000000142cddfd4  0f2985d0000000       movaps   xmmword ptr [rbp + 0xd0], xmm0
0000000142cddfdb  e870b4fdff           call     0x142cb9450
0000000142cddfe0  488bcb               mov      rcx, rbx
0000000142cddfe3  e8c866fdff           call     0x142cb46b0
0000000142cddfe8  ebb0                 jmp      0x142cddf9a
0000000142cddfea  4b0fbf4c3e2c         movsx    rcx, word ptr [r14 + r15 + 0x2c]
0000000142cddff0  488b4618             mov      rax, qword ptr [rsi + 0x18]
0000000142cddff4  4c8b642440           mov      r12, qword ptr [rsp + 0x40]
0000000142cddff9  48c1e106             shl      rcx, 6
0000000142cddffd  480fbe54012e         movsx    rdx, byte ptr [rcx + rax + 0x2e]
0000000142cde003  4388543e2e           mov      byte ptr [r14 + r15 + 0x2e], dl
0000000142cde008  84d2                 test     dl, dl
0000000142cde00a  0f8824010000         js       0x142cde134
0000000142cde010  3b542428             cmp      edx, dword ptr [rsp + 0x28]
0000000142cde014  0f8d1a010000         jge      0x142cde134
0000000142cde01a  488b4618             mov      rax, qword ptr [rsi + 0x18]
0000000142cde01e  4c8bfa               mov      r15, rdx
0000000142cde021  49c1e706             shl      r15, 6
0000000142cde025  41807c073c00         cmp      byte ptr [r15 + rax + 0x3c], 0
0000000142cde02b  0f8403010000         je       0x142cde134
0000000142cde031  4c8d8570010000       lea      r8, [rbp + 0x170]
0000000142cde038  488bcf               mov      rcx, rdi
0000000142cde03b  488d9560010000       lea      rdx, [rbp + 0x160]
0000000142cde042  e8a967fdff           call     0x142cb47f0
0000000142cde047  0f289d60010000       movaps   xmm3, xmmword ptr [rbp + 0x160]
0000000142cde04e  488d95a0020000       lea      rdx, [rbp + 0x2a0]
0000000142cde055  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000142cde05a  488bcf               mov      rcx, rdi
0000000142cde05d  0f5c1b               subps    xmm3, xmmword ptr [rbx]
0000000142cde060  0f299d60010000       movaps   xmmword ptr [rbp + 0x160], xmm3
0000000142cde067  0f28cb               movaps   xmm1, xmm3
0000000142cde06a  488b4618             mov      rax, qword ptr [rsi + 0x18]
0000000142cde06e  0fc6cbc9             shufps   xmm1, xmm3, 0xc9
0000000142cde072  410f10740710         movups   xmm6, xmmword ptr [r15 + rax + 0x10]
0000000142cde078  0f59ce               mulps    xmm1, xmm6
0000000142cde07b  0f28d6               movaps   xmm2, xmm6
0000000142cde07e  0fc6d6c9             shufps   xmm2, xmm6, 0xc9
0000000142cde082  0f28e6               movaps   xmm4, xmm6
0000000142cde085  0fc6e61b             shufps   xmm4, xmm6, 0x1b
0000000142cde089  0f28c2               movaps   xmm0, xmm2
0000000142cde08c  0f59c3               mulps    xmm0, xmm3
0000000142cde08f  410f57e1             xorps    xmm4, xmm9
0000000142cde093  0f5cc8               subps    xmm1, xmm0
0000000142cde096  0f28c6               movaps   xmm0, xmm6
0000000142cde099  0fc6c6ff             shufps   xmm0, xmm6, 0xff
0000000142cde09d  0f59c3               mulps    xmm0, xmm3
0000000142cde0a0  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cde0a4  0f58c1               addps    xmm0, xmm1
0000000142cde0a7  0f28e8               movaps   xmm5, xmm0
0000000142cde0aa  0fc6e8c9             shufps   xmm5, xmm0, 0xc9
0000000142cde0ae  0f59ee               mulps    xmm5, xmm6
0000000142cde0b1  0f59c2               mulps    xmm0, xmm2
0000000142cde0b4  0f28d6               movaps   xmm2, xmm6
0000000142cde0b7  0fc6d64e             shufps   xmm2, xmm6, 0x4e
0000000142cde0bb  410f57d0             xorps    xmm2, xmm8
0000000142cde0bf  0f5ce8               subps    xmm5, xmm0
0000000142cde0c2  0fc6edc9             shufps   xmm5, xmm5, 0xc9
0000000142cde0c6  0f58ed               addps    xmm5, xmm5
0000000142cde0c9  0f58eb               addps    xmm5, xmm3
0000000142cde0cc  0f289d70010000       movaps   xmm3, xmmword ptr [rbp + 0x170]
0000000142cde0d3  0f28c3               movaps   xmm0, xmm3
0000000142cde0d6  0f28cb               movaps   xmm1, xmm3
0000000142cde0d9  0fc6c300             shufps   xmm0, xmm3, 0
0000000142cde0dd  0f59e0               mulps    xmm4, xmm0
0000000142cde0e0  0f28c3               movaps   xmm0, xmm3
0000000142cde0e3  410f582c07           addps    xmm5, xmmword ptr [r15 + rax]
0000000142cde0e8  0fc6cbff             shufps   xmm1, xmm3, 0xff
0000000142cde0ec  0f59ce               mulps    xmm1, xmm6
0000000142cde0ef  0fc6c355             shufps   xmm0, xmm3, 0x55
0000000142cde0f3  0fc6f6b1             shufps   xmm6, xmm6, 0xb1
0000000142cde0f7  0f59d0               mulps    xmm2, xmm0
0000000142cde0fa  410f57f7             xorps    xmm6, xmm15
0000000142cde0fe  0f58e1               addps    xmm4, xmm1
0000000142cde101  0fc6dbaa             shufps   xmm3, xmm3, 0xaa
0000000142cde105  0f59f3               mulps    xmm6, xmm3
0000000142cde108  0f29ad60010000       movaps   xmmword ptr [rbp + 0x160], xmm5
0000000142cde10f  0f582b               addps    xmm5, xmmword ptr [rbx]
0000000142cde112  0f58e2               addps    xmm4, xmm2
0000000142cde115  0f29ada0020000       movaps   xmmword ptr [rbp + 0x2a0], xmm5
0000000142cde11c  0f58e6               addps    xmm4, xmm6
0000000142cde11f  0f29a570010000       movaps   xmmword ptr [rbp + 0x170], xmm4
0000000142cde126  0f29a5b0020000       movaps   xmmword ptr [rbp + 0x2b0], xmm4
0000000142cde12d  e8ae73fdff           call     0x142cb54e0
0000000142cde132  eb05                 jmp      0x142cde139
0000000142cde134  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000142cde139  41ffc5               inc      r13d
0000000142cde13c  4983c640             add      r14, 0x40
0000000142cde140  443b6c2428           cmp      r13d, dword ptr [rsp + 0x28]
0000000142cde145  0f8c35f6ffff         jl       0x142cdd780
0000000142cde14b  488bbc24b0040000     mov      rdi, qword ptr [rsp + 0x4b0]
0000000142cde153  4c8bac24a8040000     mov      r13, qword ptr [rsp + 0x4a8]
0000000142cde15b  440f28a42420040000   movaps   xmm12, xmmword ptr [rsp + 0x420]
0000000142cde164  440f289c2430040000   movaps   xmm11, xmmword ptr [rsp + 0x430]
0000000142cde16d  440f28942440040000   movaps   xmm10, xmmword ptr [rsp + 0x440]
0000000142cde176  440f288c2450040000   movaps   xmm9, xmmword ptr [rsp + 0x450]
0000000142cde17f  0f28bc2470040000     movaps   xmm7, xmmword ptr [rsp + 0x470]
0000000142cde187  4c8bb424a0040000     mov      r14, qword ptr [rsp + 0x4a0]
0000000142cde18f  4c8bbc2498040000     mov      r15, qword ptr [rsp + 0x498]
0000000142cde197  440f28bc24f0030000   movaps   xmm15, xmmword ptr [rsp + 0x3f0]
0000000142cde1a0  0f28b42480040000     movaps   xmm6, xmmword ptr [rsp + 0x480]
0000000142cde1a8  440f28ac2410040000   movaps   xmm13, xmmword ptr [rsp + 0x410]
0000000142cde1b1  440f28b42400040000   movaps   xmm14, xmmword ptr [rsp + 0x400]
0000000142cde1ba  488b8de0020000       mov      rcx, qword ptr [rbp + 0x2e0]
0000000142cde1c1  4833cc               xor      rcx, rsp
0000000142cde1c4  e8775b9eff           call     0x1426c3d40
0000000142cde1c9  440f28842460040000   movaps   xmm8, xmmword ptr [rsp + 0x460]
0000000142cde1d2  4881c4b8040000       add      rsp, 0x4b8
0000000142cde1d9  415c                 pop      r12
0000000142cde1db  5e                   pop      rsi
0000000142cde1dc  5b                   pop      rbx
0000000142cde1dd  5d                   pop      rbp
0000000142cde1de  c3                   ret      
