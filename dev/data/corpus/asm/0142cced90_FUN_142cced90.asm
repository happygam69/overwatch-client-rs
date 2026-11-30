; 0x142cced90..0x142ccf198 linear .pdata disassembly
0000000142cced90  4c8bdc               mov      r11, rsp
0000000142cced93  49895b08             mov      qword ptr [r11 + 8], rbx
0000000142cced97  49897b20             mov      qword ptr [r11 + 0x20], rdi
0000000142cced9b  55                   push     rbp
0000000142cced9c  498dab48ffffff       lea      rbp, [r11 - 0xb8]
0000000142cceda3  4881ecb0010000       sub      rsp, 0x1b0
0000000142ccedaa  410f2973e8           movaps   xmmword ptr [r11 - 0x18], xmm6
0000000142ccedaf  450f294bb8           movaps   xmmword ptr [r11 - 0x48], xmm9
0000000142ccedb4  450f2953a8           movaps   xmmword ptr [r11 - 0x58], xmm10
0000000142ccedb9  450f295b98           movaps   xmmword ptr [r11 - 0x68], xmm11
0000000142ccedbe  450f296388           movaps   xmmword ptr [r11 - 0x78], xmm12
0000000142ccedc3  450f29ab78ffffff     movaps   xmmword ptr [r11 - 0x88], xmm13
0000000142ccedcb  450f29b368ffffff     movaps   xmmword ptr [r11 - 0x98], xmm14
0000000142ccedd3  488b056671df00       mov      rax, qword ptr [rip + 0xdf7166]
0000000142ccedda  4833c4               xor      rax, rsp
0000000142cceddd  48894510             mov      qword ptr [rbp + 0x10], rax
0000000142ccede1  410f105850           movups   xmm3, xmmword ptr [r8 + 0x50]
0000000142ccede6  488bda               mov      rbx, rdx
0000000142ccede9  0f28c3               movaps   xmm0, xmm3
0000000142ccedec  0fc205acdf910002     cmpleps  xmm0, xmmword ptr [rip + 0x91dfac]
0000000142ccedf4  0f50c0               movmskps eax, xmm0
0000000142ccedf7  83f80f               cmp      eax, 0xf
0000000142ccedfa  0f854e020000         jne      0x142ccf04e
0000000142ccee00  450f1030             movups   xmm14, xmmword ptr [r8]
0000000142ccee04  440f105120           movups   xmm10, xmmword ptr [rcx + 0x20]
0000000142ccee09  440f104910           movups   xmm9, xmmword ptr [rcx + 0x10]
0000000142ccee0e  410f28e2             movaps   xmm4, xmm10
0000000142ccee12  450f105810           movups   xmm11, xmmword ptr [r8 + 0x10]
0000000142ccee17  410f5ce6             subps    xmm4, xmm14
0000000142ccee1b  440f1021             movups   xmm12, xmmword ptr [rcx]
0000000142ccee1f  450f5cde             subps    xmm11, xmm14
0000000142ccee23  410f297bd8           movaps   xmmword ptr [r11 - 0x28], xmm7
0000000142ccee28  450f28ec             movaps   xmm13, xmm12
0000000142ccee2c  450f2943c8           movaps   xmmword ptr [r11 - 0x38], xmm8
0000000142ccee31  450f5cee             subps    xmm13, xmm14
0000000142ccee35  410f28f9             movaps   xmm7, xmm9
0000000142ccee39  410f5cfe             subps    xmm7, xmm14
0000000142ccee3d  0f28dc               movaps   xmm3, xmm4
0000000142ccee40  0fc6dcd2             shufps   xmm3, xmm4, 0xd2
0000000142ccee44  0f28c3               movaps   xmm0, xmm3
0000000142ccee47  0fc6e4c9             shufps   xmm4, xmm4, 0xc9
0000000142ccee4b  0f28cc               movaps   xmm1, xmm4
0000000142ccee4e  410f28ed             movaps   xmm5, xmm13
0000000142ccee52  410fc6edd2           shufps   xmm5, xmm13, 0xd2
0000000142ccee57  410f28d5             movaps   xmm2, xmm13
0000000142ccee5b  0f28f7               movaps   xmm6, xmm7
0000000142ccee5e  410fc6d5c9           shufps   xmm2, xmm13, 0xc9
0000000142ccee63  0fc6f7c9             shufps   xmm6, xmm7, 0xc9
0000000142ccee67  0f59c6               mulps    xmm0, xmm6
0000000142ccee6a  0fc6ffd2             shufps   xmm7, xmm7, 0xd2
0000000142ccee6e  0f59cf               mulps    xmm1, xmm7
0000000142ccee71  0f5cc8               subps    xmm1, xmm0
0000000142ccee74  410f59cb             mulps    xmm1, xmm11
0000000142ccee78  440f28c1             movaps   xmm8, xmm1
0000000142ccee7c  0f28c1               movaps   xmm0, xmm1
0000000142ccee7f  0fc6c100             shufps   xmm0, xmm1, 0
0000000142ccee83  440fc6c155           shufps   xmm8, xmm1, 0x55
0000000142ccee88  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142ccee8c  440f58c0             addps    xmm8, xmm0
0000000142ccee90  0f28c5               movaps   xmm0, xmm5
0000000142ccee93  0f59ee               mulps    xmm5, xmm6
0000000142ccee96  0f59c4               mulps    xmm0, xmm4
0000000142ccee99  440f58c1             addps    xmm8, xmm1
0000000142ccee9d  0f28ca               movaps   xmm1, xmm2
0000000142cceea0  0f59cb               mulps    xmm1, xmm3
0000000142cceea3  0f59d7               mulps    xmm2, xmm7
0000000142cceea6  410f287bd8           movaps   xmm7, xmmword ptr [r11 - 0x28]
0000000142cceeab  0f5cc8               subps    xmm1, xmm0
0000000142cceeae  0f5cea               subps    xmm5, xmm2
0000000142cceeb1  410f59cb             mulps    xmm1, xmm11
0000000142cceeb5  410f59eb             mulps    xmm5, xmm11
0000000142cceeb9  0f28d9               movaps   xmm3, xmm1
0000000142cceebc  0f28c1               movaps   xmm0, xmm1
0000000142cceebf  0fc6d955             shufps   xmm3, xmm1, 0x55
0000000142cceec3  0fc6c100             shufps   xmm0, xmm1, 0
0000000142cceec7  0f58d8               addps    xmm3, xmm0
0000000142cceeca  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142cceece  0f28c5               movaps   xmm0, xmm5
0000000142cceed1  0fc6c500             shufps   xmm0, xmm5, 0
0000000142cceed5  0f58d9               addps    xmm3, xmm1
0000000142cceed8  0f28cd               movaps   xmm1, xmm5
0000000142cceedb  0fc6cd55             shufps   xmm1, xmm5, 0x55
0000000142cceedf  0f58c8               addps    xmm1, xmm0
0000000142cceee2  0fc6edaa             shufps   xmm5, xmm5, 0xaa
0000000142cceee6  0f58cd               addps    xmm1, xmm5
0000000142cceee9  0f282d105b2b00       movaps   xmm5, xmmword ptr [rip + 0x2b5b10]
0000000142cceef0  0f28c1               movaps   xmm0, xmm1
0000000142cceef3  410f59c8             mulps    xmm1, xmm8
0000000142cceef7  0f59c3               mulps    xmm0, xmm3
0000000142cceefa  410f59d8             mulps    xmm3, xmm8
0000000142cceefe  450f2843c8           movaps   xmm8, xmmword ptr [r11 - 0x38]
0000000142ccef03  0f5dd8               minps    xmm3, xmm0
0000000142ccef06  0f5dd9               minps    xmm3, xmm1
0000000142ccef09  0fc2dd01             cmpltps  xmm3, xmm5
0000000142ccef0d  0f50c3               movmskps eax, xmm3
0000000142ccef10  83f80f               cmp      eax, 0xf
0000000142ccef13  0f8436020000         je       0x142ccf14f
0000000142ccef19  660f6f357f282b00     movdqa   xmm6, xmmword ptr [rip + 0x2b287f]
0000000142ccef21  450f5cd4             subps    xmm10, xmm12
0000000142ccef25  450f5ccc             subps    xmm9, xmm12
0000000142ccef29  410f28e2             movaps   xmm4, xmm10
0000000142ccef2d  410fc6e2c9           shufps   xmm4, xmm10, 0xc9
0000000142ccef32  410f59e1             mulps    xmm4, xmm9
0000000142ccef36  450fc6c9c9           shufps   xmm9, xmm9, 0xc9
0000000142ccef3b  450f59ca             mulps    xmm9, xmm10
0000000142ccef3f  410f5ce1             subps    xmm4, xmm9
0000000142ccef43  0fc6e4c9             shufps   xmm4, xmm4, 0xc9
0000000142ccef47  0f28dc               movaps   xmm3, xmm4
0000000142ccef4a  410f59db             mulps    xmm3, xmm11
0000000142ccef4e  0f28cb               movaps   xmm1, xmm3
0000000142ccef51  0fc6cb99             shufps   xmm1, xmm3, 0x99
0000000142ccef55  f30f58d9             addss    xmm3, xmm1
0000000142ccef59  0f28c1               movaps   xmm0, xmm1
0000000142ccef5c  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142ccef60  f30f58d8             addss    xmm3, xmm0
0000000142ccef64  660f6f0584bb2a00     movdqa   xmm0, xmmword ptr [rip + 0x2abb84]
0000000142ccef6c  0fc6db00             shufps   xmm3, xmm3, 0
0000000142ccef70  0f57de               xorps    xmm3, xmm6
0000000142ccef73  0f54c3               andps    xmm0, xmm3
0000000142ccef76  0fc20502de910001     cmpltps  xmm0, xmmword ptr [rip + 0x91de02]
0000000142ccef7e  0f50c0               movmskps eax, xmm0
0000000142ccef81  83f80f               cmp      eax, 0xf
0000000142ccef84  0f84c5010000         je       0x142ccf14f
0000000142ccef8a  0f28d4               movaps   xmm2, xmm4
0000000142ccef8d  410f59d5             mulps    xmm2, xmm13
0000000142ccef91  0f28ca               movaps   xmm1, xmm2
0000000142ccef94  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142ccef98  f30f58d1             addss    xmm2, xmm1
0000000142ccef9c  0f28c1               movaps   xmm0, xmm1
0000000142ccef9f  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142ccefa3  f30f58d0             addss    xmm2, xmm0
0000000142ccefa7  0fc6d200             shufps   xmm2, xmm2, 0
0000000142ccefab  0f57d6               xorps    xmm2, xmm6
0000000142ccefae  0f5ed3               divps    xmm2, xmm3
0000000142ccefb1  0fc2ea02             cmpleps  xmm5, xmm2
0000000142ccefb5  0f50c5               movmskps eax, xmm5
0000000142ccefb8  83f80f               cmp      eax, 0xf
0000000142ccefbb  0f858e010000         jne      0x142ccf14f
0000000142ccefc1  0f28c2               movaps   xmm0, xmm2
0000000142ccefc4  410fc2402002         cmpleps  xmm0, xmmword ptr [r8 + 0x20]
0000000142ccefca  0f50c0               movmskps eax, xmm0
0000000142ccefcd  83f80f               cmp      eax, 0xf
0000000142ccefd0  0f8579010000         jne      0x142ccf14f
0000000142ccefd6  0f115220             movups   xmmword ptr [rdx + 0x20], xmm2
0000000142ccefda  0f28c2               movaps   xmm0, xmm2
0000000142ccefdd  410f59c3             mulps    xmm0, xmm11
0000000142ccefe1  0f28d4               movaps   xmm2, xmm4
0000000142ccefe4  33ff                 xor      edi, edi
0000000142ccefe6  0f59d4               mulps    xmm2, xmm4
0000000142ccefe9  410f58c6             addps    xmm0, xmm14
0000000142ccefed  0f28ca               movaps   xmm1, xmm2
0000000142cceff0  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cceff4  f30f58d1             addss    xmm2, xmm1
0000000142cceff8  0f1102               movups   xmmword ptr [rdx], xmm0
0000000142cceffb  0f28c1               movaps   xmm0, xmm1
0000000142cceffe  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142ccf002  f30f100ddaba2a00     movss    xmm1, dword ptr [rip + 0x2abada]
0000000142ccf00a  f30f58d0             addss    xmm2, xmm0
0000000142ccf00e  f30f51d2             sqrtss   xmm2, xmm2
0000000142ccf012  f30f5eca             divss    xmm1, xmm2
0000000142ccf016  0fc6c900             shufps   xmm1, xmm1, 0
0000000142ccf01a  0f59cc               mulps    xmm1, xmm4
0000000142ccf01d  0f114a10             movups   xmmword ptr [rdx + 0x10], xmm1
0000000142ccf021  0fb78182000000       movzx    eax, word ptr [rcx + 0x82]
0000000142ccf028  66894236             mov      word ptr [rdx + 0x36], ax
0000000142ccf02c  0fb78180000000       movzx    eax, word ptr [rcx + 0x80]
0000000142ccf033  66894234             mov      word ptr [rdx + 0x34], ax
0000000142ccf037  b8ffffffff           mov      eax, 0xffffffff
0000000142ccf03c  894230               mov      dword ptr [rdx + 0x30], eax
0000000142ccf03f  66894238             mov      word ptr [rdx + 0x38], ax
0000000142ccf043  b001                 mov      al, 1
0000000142ccf045  48897a3c             mov      qword ptr [rdx + 0x3c], rdi
0000000142ccf049  e903010000           jmp      0x142ccf151
0000000142ccf04e  660f6f156af04400     movdqa   xmm2, xmmword ptr [rip + 0x44f06a]
0000000142ccf056  0f280543bb7c00       movaps   xmm0, xmmword ptr [rip + 0x7cbb43]
0000000142ccf05d  0f280d4cbb7c00       movaps   xmm1, xmmword ptr [rip + 0x7cbb4c]
0000000142ccf064  0f29542470           movaps   xmmword ptr [rsp + 0x70], xmm2
0000000142ccf069  0f5fd3               maxps    xmm2, xmm3
0000000142ccf06c  48894c2460           mov      qword ptr [rsp + 0x60], rcx
0000000142ccf071  418b4838             mov      ecx, dword ptr [r8 + 0x38]
0000000142ccf075  c6450100             mov      byte ptr [rbp + 1], 0
0000000142ccf079  c744246803000000     mov      dword ptr [rsp + 0x68], 3
0000000142ccf081  0f281d78592b00       movaps   xmm3, xmmword ptr [rip + 0x2b5978]
0000000142ccf088  0f295590             movaps   xmmword ptr [rbp - 0x70], xmm2
0000000142ccf08c  0f2945a0             movaps   xmmword ptr [rbp - 0x60], xmm0
0000000142ccf090  0f294db0             movaps   xmmword ptr [rbp - 0x50], xmm1
0000000142ccf094  85c9                 test     ecx, ecx
0000000142ccf096  751c                 jne      0x142ccf0b4
0000000142ccf098  0f2805b1dc2b00       movaps   xmm0, xmmword ptr [rip + 0x2bdcb1]
0000000142ccf09f  0f2945d0             movaps   xmmword ptr [rbp - 0x30], xmm0
0000000142ccf0a3  4c894580             mov      qword ptr [rbp - 0x80], r8
0000000142ccf0a7  c7458801000000       mov      dword ptr [rbp - 0x78], 1
0000000142ccf0ae  0f295dc0             movaps   xmmword ptr [rbp - 0x40], xmm3
0000000142ccf0b2  eb1c                 jmp      0x142ccf0d0
0000000142ccf0b4  498b4030             mov      rax, qword ptr [r8 + 0x30]
0000000142ccf0b8  410f1000             movups   xmm0, xmmword ptr [r8]
0000000142ccf0bc  410f104840           movups   xmm1, xmmword ptr [r8 + 0x40]
0000000142ccf0c1  48894580             mov      qword ptr [rbp - 0x80], rax
0000000142ccf0c5  0f2945c0             movaps   xmmword ptr [rbp - 0x40], xmm0
0000000142ccf0c9  0f294dd0             movaps   xmmword ptr [rbp - 0x30], xmm1
0000000142ccf0cd  894d88               mov      dword ptr [rbp - 0x78], ecx
0000000142ccf0d0  410f104010           movups   xmm0, xmmword ptr [r8 + 0x10]
0000000142ccf0d5  488d542460           lea      rdx, [rsp + 0x60]
0000000142ccf0da  410f5c00             subps    xmm0, xmmword ptr [r8]
0000000142ccf0de  410fb64072           movzx    eax, byte ptr [r8 + 0x72]
0000000142ccf0e3  488d4c2420           lea      rcx, [rsp + 0x20]
0000000142ccf0e8  33ff                 xor      edi, edi
0000000142ccf0ea  884500               mov      byte ptr [rbp], al
0000000142ccf0ed  0f295c2420           movaps   xmmword ptr [rsp + 0x20], xmm3
0000000142ccf0f2  0f295c2430           movaps   xmmword ptr [rsp + 0x30], xmm3
0000000142ccf0f7  0f2945e0             movaps   xmmword ptr [rbp - 0x20], xmm0
0000000142ccf0fb  410f104020           movups   xmm0, xmmword ptr [r8 + 0x20]
0000000142ccf100  0f2945f0             movaps   xmmword ptr [rbp - 0x10], xmm0
0000000142ccf104  0f280515bc3900       movaps   xmm0, xmmword ptr [rip + 0x39bc15]
0000000142ccf10b  0f29442440           movaps   xmmword ptr [rsp + 0x40], xmm0
0000000142ccf110  48897c2450           mov      qword ptr [rsp + 0x50], rdi
0000000142ccf115  e846a3ffff           call     0x142cc9460
0000000142ccf11a  84c0                 test     al, al
0000000142ccf11c  7431                 je       0x142ccf14f
0000000142ccf11e  0f28442420           movaps   xmm0, xmmword ptr [rsp + 0x20]
0000000142ccf123  b8ffffffff           mov      eax, 0xffffffff
0000000142ccf128  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000142ccf12d  0f1103               movups   xmmword ptr [rbx], xmm0
0000000142ccf130  0f28442440           movaps   xmm0, xmmword ptr [rsp + 0x40]
0000000142ccf135  894330               mov      dword ptr [rbx + 0x30], eax
0000000142ccf138  66894338             mov      word ptr [rbx + 0x38], ax
0000000142ccf13c  b001                 mov      al, 1
0000000142ccf13e  0f114320             movups   xmmword ptr [rbx + 0x20], xmm0
0000000142ccf142  0f114b10             movups   xmmword ptr [rbx + 0x10], xmm1
0000000142ccf146  897b34               mov      dword ptr [rbx + 0x34], edi
0000000142ccf149  48897b3c             mov      qword ptr [rbx + 0x3c], rdi
0000000142ccf14d  eb02                 jmp      0x142ccf151
0000000142ccf14f  32c0                 xor      al, al
0000000142ccf151  488b4d10             mov      rcx, qword ptr [rbp + 0x10]
0000000142ccf155  4833cc               xor      rcx, rsp
0000000142ccf158  e8e34b9fff           call     0x1426c3d40
0000000142ccf15d  4c8d9c24b0010000     lea      r11, [rsp + 0x1b0]
0000000142ccf165  498b5b10             mov      rbx, qword ptr [r11 + 0x10]
0000000142ccf169  498b7b28             mov      rdi, qword ptr [r11 + 0x28]
0000000142ccf16d  410f2873f0           movaps   xmm6, xmmword ptr [r11 - 0x10]
0000000142ccf172  450f284bc0           movaps   xmm9, xmmword ptr [r11 - 0x40]
0000000142ccf177  450f2853b0           movaps   xmm10, xmmword ptr [r11 - 0x50]
0000000142ccf17c  450f285ba0           movaps   xmm11, xmmword ptr [r11 - 0x60]
0000000142ccf181  450f286390           movaps   xmm12, xmmword ptr [r11 - 0x70]
0000000142ccf186  450f286b80           movaps   xmm13, xmmword ptr [r11 - 0x80]
0000000142ccf18b  450f28b370ffffff     movaps   xmm14, xmmword ptr [r11 - 0x90]
0000000142ccf193  498be3               mov      rsp, r11
0000000142ccf196  5d                   pop      rbp
0000000142ccf197  c3                   ret      
