; 0x140cc1870..0x140cc1cae linear .pdata disassembly
0000000140cc1870  4c8bdc               mov      r11, rsp
0000000140cc1873  55                   push     rbp
0000000140cc1874  53                   push     rbx
0000000140cc1875  57                   push     rdi
0000000140cc1876  4156                 push     r14
0000000140cc1878  498dab98f6ffff       lea      rbp, [r11 - 0x968]
0000000140cc187f  4881ec480a0000       sub      rsp, 0xa48
0000000140cc1886  488b05b346e002       mov      rax, qword ptr [rip + 0x2e046b3]
0000000140cc188d  4833c4               xor      rax, rsp
0000000140cc1890  48898520090000       mov      qword ptr [rbp + 0x920], rax
0000000140cc1897  0f2805a2b45c02       movaps   xmm0, xmmword ptr [rip + 0x25cb4a2]
0000000140cc189e  488bd9               mov      rbx, rcx
0000000140cc18a1  488b0568ef4402       mov      rax, qword ptr [rip + 0x244ef68]
0000000140cc18a8  488bfa               mov      rdi, rdx
0000000140cc18ab  8b89001b0000         mov      ecx, dword ptr [rcx + 0x1b00]
0000000140cc18b1  49897320             mov      qword ptr [r11 + 0x20], rsi
0000000140cc18b5  498bf0               mov      rsi, r8
0000000140cc18b8  4d8963d8             mov      qword ptr [r11 - 0x28], r12
0000000140cc18bc  4d896bd0             mov      qword ptr [r11 - 0x30], r13
0000000140cc18c0  4d897bc8             mov      qword ptr [r11 - 0x38], r15
0000000140cc18c4  4533ff               xor      r15d, r15d
0000000140cc18c7  0f29442430           movaps   xmmword ptr [rsp + 0x30], xmm0
0000000140cc18cc  0f29442420           movaps   xmmword ptr [rsp + 0x20], xmm0
0000000140cc18d1  4c897c2440           mov      qword ptr [rsp + 0x40], r15
0000000140cc18d6  4889442448           mov      qword ptr [rsp + 0x48], rax
0000000140cc18db  c74424500000803f     mov      dword ptr [rsp + 0x50], 0x3f800000
0000000140cc18e3  48c7442454ffffffff   mov      qword ptr [rsp + 0x54], 0xffffffffffffffff
0000000140cc18ec  4c897c2460           mov      qword ptr [rsp + 0x60], r15
0000000140cc18f1  c744245c01000000     mov      dword ptr [rsp + 0x5c], 1
0000000140cc18f9  44887c2468           mov      byte ptr [rsp + 0x68], r15b
0000000140cc18fe  398b601a0000         cmp      dword ptr [rbx + 0x1a60], ecx
0000000140cc1904  0f8538010000         jne      0x140cc1a42
0000000140cc190a  f30f1083e01a0000     movss    xmm0, dword ptr [rbx + 0x1ae0]
0000000140cc1912  f3410f5c8050040000   subss    xmm0, dword ptr [r8 + 0x450]
0000000140cc191b  660f6f0dcd912b02     movdqa   xmm1, xmmword ptr [rip + 0x22b91cd]
0000000140cc1923  f30f1015ed312c02     movss    xmm2, dword ptr [rip + 0x22c31ed]
0000000140cc192b  0f54c1               andps    xmm0, xmm1
0000000140cc192e  0f2fc2               comiss   xmm0, xmm2
0000000140cc1931  0f870b010000         ja       0x140cc1a42
0000000140cc1937  f30f1083e41a0000     movss    xmm0, dword ptr [rbx + 0x1ae4]
0000000140cc193f  f3410f5c8054040000   subss    xmm0, dword ptr [r8 + 0x454]
0000000140cc1948  0f54c1               andps    xmm0, xmm1
0000000140cc194b  0f2fc2               comiss   xmm0, xmm2
0000000140cc194e  0f87ee000000         ja       0x140cc1a42
0000000140cc1954  f30f1083e81a0000     movss    xmm0, dword ptr [rbx + 0x1ae8]
0000000140cc195c  f3410f5c8058040000   subss    xmm0, dword ptr [r8 + 0x458]
0000000140cc1965  0f54c1               andps    xmm0, xmm1
0000000140cc1968  0f2fc2               comiss   xmm0, xmm2
0000000140cc196b  0f87d1000000         ja       0x140cc1a42
0000000140cc1971  f30f1083f01a0000     movss    xmm0, dword ptr [rbx + 0x1af0]
0000000140cc1979  f3410f5c8060040000   subss    xmm0, dword ptr [r8 + 0x460]
0000000140cc1982  0f54c1               andps    xmm0, xmm1
0000000140cc1985  0f2fc2               comiss   xmm0, xmm2
0000000140cc1988  0f87b4000000         ja       0x140cc1a42
0000000140cc198e  f30f1083f41a0000     movss    xmm0, dword ptr [rbx + 0x1af4]
0000000140cc1996  f3410f5c8064040000   subss    xmm0, dword ptr [r8 + 0x464]
0000000140cc199f  0f54c1               andps    xmm0, xmm1
0000000140cc19a2  0f2fc2               comiss   xmm0, xmm2
0000000140cc19a5  0f8797000000         ja       0x140cc1a42
0000000140cc19ab  f30f1083f81a0000     movss    xmm0, dword ptr [rbx + 0x1af8]
0000000140cc19b3  f3410f5c8068040000   subss    xmm0, dword ptr [r8 + 0x468]
0000000140cc19bc  0f54c1               andps    xmm0, xmm1
0000000140cc19bf  0f2fc2               comiss   xmm0, xmm2
0000000140cc19c2  777e                 ja       0x140cc1a42
0000000140cc19c4  488b93081b0000       mov      rdx, qword ptr [rbx + 0x1b08]
0000000140cc19cb  440fb6b3131b0000     movzx    r14d, byte ptr [rbx + 0x1b13]
0000000140cc19d3  0f1002               movups   xmm0, xmmword ptr [rdx]
0000000140cc19d6  0f29442420           movaps   xmmword ptr [rsp + 0x20], xmm0
0000000140cc19db  0f104a10             movups   xmm1, xmmword ptr [rdx + 0x10]
0000000140cc19df  0f294c2430           movaps   xmmword ptr [rsp + 0x30], xmm1
0000000140cc19e4  488b4a20             mov      rcx, qword ptr [rdx + 0x20]
0000000140cc19e8  48894c2440           mov      qword ptr [rsp + 0x40], rcx
0000000140cc19ed  488b4a28             mov      rcx, qword ptr [rdx + 0x28]
0000000140cc19f1  48894c2448           mov      qword ptr [rsp + 0x48], rcx
0000000140cc19f6  f30f104230           movss    xmm0, dword ptr [rdx + 0x30]
0000000140cc19fb  f30f11442450         movss    dword ptr [rsp + 0x50], xmm0
0000000140cc1a01  8b4a34               mov      ecx, dword ptr [rdx + 0x34]
0000000140cc1a04  894c2454             mov      dword ptr [rsp + 0x54], ecx
0000000140cc1a08  0fb74a38             movzx    ecx, word ptr [rdx + 0x38]
0000000140cc1a0c  66894c2458           mov      word ptr [rsp + 0x58], cx
0000000140cc1a11  0fb74a3a             movzx    ecx, word ptr [rdx + 0x3a]
0000000140cc1a15  66894c245a           mov      word ptr [rsp + 0x5a], cx
0000000140cc1a1a  0fb74a3c             movzx    ecx, word ptr [rdx + 0x3c]
0000000140cc1a1e  66894c245c           mov      word ptr [rsp + 0x5c], cx
0000000140cc1a23  0fb74a3e             movzx    ecx, word ptr [rdx + 0x3e]
0000000140cc1a27  66894c245e           mov      word ptr [rsp + 0x5e], cx
0000000140cc1a2c  488b4a40             mov      rcx, qword ptr [rdx + 0x40]
0000000140cc1a30  48894c2460           mov      qword ptr [rsp + 0x60], rcx
0000000140cc1a35  0fb64a48             movzx    ecx, byte ptr [rdx + 0x48]
0000000140cc1a39  884c2468             mov      byte ptr [rsp + 0x68], cl
0000000140cc1a3d  e9e3000000           jmp      0x140cc1b25
0000000140cc1a42  488bd6               mov      rdx, rsi
0000000140cc1a45  488d4dc0             lea      rcx, [rbp - 0x40]
0000000140cc1a49  e812fbd3ff           call     0x140a01560
0000000140cc1a4e  488b8b40020000       mov      rcx, qword ptr [rbx + 0x240]
0000000140cc1a55  4c8d45c0             lea      r8, [rbp - 0x40]
0000000140cc1a59  488d542420           lea      rdx, [rsp + 0x20]
0000000140cc1a5e  c645c601             mov      byte ptr [rbp - 0x3a], 1
0000000140cc1a62  e8590e3701           call     0x1420328c0
0000000140cc1a67  440fb6f0             movzx    r14d, al
0000000140cc1a6b  4c397c2440           cmp      qword ptr [rsp + 0x40], r15
0000000140cc1a70  0f859f000000         jne      0x140cc1b15
0000000140cc1a76  488b93081b0000       mov      rdx, qword ptr [rbx + 0x1b08]
0000000140cc1a7d  0f28442420           movaps   xmm0, xmmword ptr [rsp + 0x20]
0000000140cc1a82  8883131b0000         mov      byte ptr [rbx + 0x1b13], al
0000000140cc1a88  0f1102               movups   xmmword ptr [rdx], xmm0
0000000140cc1a8b  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cc1a90  0f114a10             movups   xmmword ptr [rdx + 0x10], xmm1
0000000140cc1a94  488b4c2440           mov      rcx, qword ptr [rsp + 0x40]
0000000140cc1a99  48894a20             mov      qword ptr [rdx + 0x20], rcx
0000000140cc1a9d  488b4c2448           mov      rcx, qword ptr [rsp + 0x48]
0000000140cc1aa2  48894a28             mov      qword ptr [rdx + 0x28], rcx
0000000140cc1aa6  f30f10442450         movss    xmm0, dword ptr [rsp + 0x50]
0000000140cc1aac  f30f114230           movss    dword ptr [rdx + 0x30], xmm0
0000000140cc1ab1  8b442454             mov      eax, dword ptr [rsp + 0x54]
0000000140cc1ab5  894234               mov      dword ptr [rdx + 0x34], eax
0000000140cc1ab8  0fb7442458           movzx    eax, word ptr [rsp + 0x58]
0000000140cc1abd  66894238             mov      word ptr [rdx + 0x38], ax
0000000140cc1ac1  0fb744245a           movzx    eax, word ptr [rsp + 0x5a]
0000000140cc1ac6  6689423a             mov      word ptr [rdx + 0x3a], ax
0000000140cc1aca  0fb744245c           movzx    eax, word ptr [rsp + 0x5c]
0000000140cc1acf  6689423c             mov      word ptr [rdx + 0x3c], ax
0000000140cc1ad3  0fb744245e           movzx    eax, word ptr [rsp + 0x5e]
0000000140cc1ad8  6689423e             mov      word ptr [rdx + 0x3e], ax
0000000140cc1adc  488b442460           mov      rax, qword ptr [rsp + 0x60]
0000000140cc1ae1  48894240             mov      qword ptr [rdx + 0x40], rax
0000000140cc1ae5  0fb6442468           movzx    eax, byte ptr [rsp + 0x68]
0000000140cc1aea  884248               mov      byte ptr [rdx + 0x48], al
0000000140cc1aed  8b83601a0000         mov      eax, dword ptr [rbx + 0x1a60]
0000000140cc1af3  8983001b0000         mov      dword ptr [rbx + 0x1b00], eax
0000000140cc1af9  0f108650040000       movups   xmm0, xmmword ptr [rsi + 0x450]
0000000140cc1b00  0f1183e01a0000       movups   xmmword ptr [rbx + 0x1ae0], xmm0
0000000140cc1b07  0f108e60040000       movups   xmm1, xmmword ptr [rsi + 0x460]
0000000140cc1b0e  0f118bf01a0000       movups   xmmword ptr [rbx + 0x1af0], xmm1
0000000140cc1b15  488d4dc0             lea      rcx, [rbp - 0x40]
0000000140cc1b19  e8527b8dff           call     0x140599670
0000000140cc1b1e  488b05ebec4402       mov      rax, qword ptr [rip + 0x244eceb]
0000000140cc1b25  fe83121b0000         inc      byte ptr [rbx + 0x1b12]
0000000140cc1b2b  488d8d70040000       lea      rcx, [rbp + 0x470]
0000000140cc1b32  0f280507b25c02       movaps   xmm0, xmmword ptr [rip + 0x25cb207]
0000000140cc1b39  488bd6               mov      rdx, rsi
0000000140cc1b3c  0f294580             movaps   xmmword ptr [rbp - 0x80], xmm0
0000000140cc1b40  0f29442470           movaps   xmmword ptr [rsp + 0x70], xmm0
0000000140cc1b45  4c897d90             mov      qword ptr [rbp - 0x70], r15
0000000140cc1b49  48894598             mov      qword ptr [rbp - 0x68], rax
0000000140cc1b4d  c745a00000803f       mov      dword ptr [rbp - 0x60], 0x3f800000
0000000140cc1b54  48c745a4ffffffff     mov      qword ptr [rbp - 0x5c], 0xffffffffffffffff
0000000140cc1b5c  4c897db0             mov      qword ptr [rbp - 0x50], r15
0000000140cc1b60  c745ac01000000       mov      dword ptr [rbp - 0x54], 1
0000000140cc1b67  44887db8             mov      byte ptr [rbp - 0x48], r15b
0000000140cc1b6b  e8f0f9d3ff           call     0x140a01560
0000000140cc1b70  488b8b40020000       mov      rcx, qword ptr [rbx + 0x240]
0000000140cc1b77  4c8d8570040000       lea      r8, [rbp + 0x470]
0000000140cc1b7e  488d542470           lea      rdx, [rsp + 0x70]
0000000140cc1b83  c685760400000e       mov      byte ptr [rbp + 0x476], 0xe
0000000140cc1b8a  e8310d3701           call     0x1420328c0
0000000140cc1b8f  f30f1055a0           movss    xmm2, dword ptr [rbp - 0x60]
0000000140cc1b94  0fb6d8               movzx    ebx, al
0000000140cc1b97  f30f105c2450         movss    xmm3, dword ptr [rsp + 0x50]
0000000140cc1b9d  0f2fd3               comiss   xmm2, xmm3
0000000140cc1ba0  4c8bbc24300a0000     mov      r15, qword ptr [rsp + 0xa30]
0000000140cc1ba8  4c8bac24380a0000     mov      r13, qword ptr [rsp + 0xa38]
0000000140cc1bb0  4c8ba424400a0000     mov      r12, qword ptr [rsp + 0xa40]
0000000140cc1bb8  488bb424880a0000     mov      rsi, qword ptr [rsp + 0xa88]
0000000140cc1bc0  7359                 jae      0x140cc1c1b
0000000140cc1bc2  488b4590             mov      rax, qword ptr [rbp - 0x70]
0000000140cc1bc6  0f28442470           movaps   xmm0, xmmword ptr [rsp + 0x70]
0000000140cc1bcb  0f284d80             movaps   xmm1, xmmword ptr [rbp - 0x80]
0000000140cc1bcf  0f1107               movups   xmmword ptr [rdi], xmm0
0000000140cc1bd2  0f114f10             movups   xmmword ptr [rdi + 0x10], xmm1
0000000140cc1bd6  48894720             mov      qword ptr [rdi + 0x20], rax
0000000140cc1bda  488b4598             mov      rax, qword ptr [rbp - 0x68]
0000000140cc1bde  48894728             mov      qword ptr [rdi + 0x28], rax
0000000140cc1be2  8b45a4               mov      eax, dword ptr [rbp - 0x5c]
0000000140cc1be5  894734               mov      dword ptr [rdi + 0x34], eax
0000000140cc1be8  0fb745a8             movzx    eax, word ptr [rbp - 0x58]
0000000140cc1bec  66894738             mov      word ptr [rdi + 0x38], ax
0000000140cc1bf0  0fb745aa             movzx    eax, word ptr [rbp - 0x56]
0000000140cc1bf4  6689473a             mov      word ptr [rdi + 0x3a], ax
0000000140cc1bf8  0fb745ac             movzx    eax, word ptr [rbp - 0x54]
0000000140cc1bfc  6689473c             mov      word ptr [rdi + 0x3c], ax
0000000140cc1c00  0fb745ae             movzx    eax, word ptr [rbp - 0x52]
0000000140cc1c04  6689473e             mov      word ptr [rdi + 0x3e], ax
0000000140cc1c08  488b45b0             mov      rax, qword ptr [rbp - 0x50]
0000000140cc1c0c  48894740             mov      qword ptr [rdi + 0x40], rax
0000000140cc1c10  0fb645b8             movzx    eax, byte ptr [rbp - 0x48]
0000000140cc1c14  f30f115730           movss    dword ptr [rdi + 0x30], xmm2
0000000140cc1c19  eb65                 jmp      0x140cc1c80
0000000140cc1c1b  488b442440           mov      rax, qword ptr [rsp + 0x40]
0000000140cc1c20  410fb6de             movzx    ebx, r14b
0000000140cc1c24  0f28442420           movaps   xmm0, xmmword ptr [rsp + 0x20]
0000000140cc1c29  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000140cc1c2e  48894720             mov      qword ptr [rdi + 0x20], rax
0000000140cc1c32  488b442448           mov      rax, qword ptr [rsp + 0x48]
0000000140cc1c37  0f1107               movups   xmmword ptr [rdi], xmm0
0000000140cc1c3a  0f114f10             movups   xmmword ptr [rdi + 0x10], xmm1
0000000140cc1c3e  48894728             mov      qword ptr [rdi + 0x28], rax
0000000140cc1c42  8b442454             mov      eax, dword ptr [rsp + 0x54]
0000000140cc1c46  894734               mov      dword ptr [rdi + 0x34], eax
0000000140cc1c49  0fb7442458           movzx    eax, word ptr [rsp + 0x58]
0000000140cc1c4e  66894738             mov      word ptr [rdi + 0x38], ax
0000000140cc1c52  0fb744245a           movzx    eax, word ptr [rsp + 0x5a]
0000000140cc1c57  6689473a             mov      word ptr [rdi + 0x3a], ax
0000000140cc1c5b  0fb744245c           movzx    eax, word ptr [rsp + 0x5c]
0000000140cc1c60  6689473c             mov      word ptr [rdi + 0x3c], ax
0000000140cc1c64  0fb744245e           movzx    eax, word ptr [rsp + 0x5e]
0000000140cc1c69  6689473e             mov      word ptr [rdi + 0x3e], ax
0000000140cc1c6d  488b442460           mov      rax, qword ptr [rsp + 0x60]
0000000140cc1c72  48894740             mov      qword ptr [rdi + 0x40], rax
0000000140cc1c76  0fb6442468           movzx    eax, byte ptr [rsp + 0x68]
0000000140cc1c7b  f30f115f30           movss    dword ptr [rdi + 0x30], xmm3
0000000140cc1c80  488d8d70040000       lea      rcx, [rbp + 0x470]
0000000140cc1c87  884748               mov      byte ptr [rdi + 0x48], al
0000000140cc1c8a  e8e1798dff           call     0x140599670
0000000140cc1c8f  0fb6c3               movzx    eax, bl
0000000140cc1c92  488b8d20090000       mov      rcx, qword ptr [rbp + 0x920]
0000000140cc1c99  4833cc               xor      rcx, rsp
0000000140cc1c9c  e89f20a001           call     0x1426c3d40
0000000140cc1ca1  4881c4480a0000       add      rsp, 0xa48
0000000140cc1ca8  415e                 pop      r14
0000000140cc1caa  5f                   pop      rdi
0000000140cc1cab  5b                   pop      rbx
0000000140cc1cac  5d                   pop      rbp
0000000140cc1cad  c3                   ret      
