; 0x142ce0740..0x142ce1a54 linear .pdata disassembly
0000000142ce0740  48895c2418           mov      qword ptr [rsp + 0x18], rbx
0000000142ce0745  55                   push     rbp
0000000142ce0746  56                   push     rsi
0000000142ce0747  57                   push     rdi
0000000142ce0748  4154                 push     r12
0000000142ce074a  4155                 push     r13
0000000142ce074c  4156                 push     r14
0000000142ce074e  4157                 push     r15
0000000142ce0750  488dac2410feffff     lea      rbp, [rsp - 0x1f0]
0000000142ce0758  4881ecf0020000       sub      rsp, 0x2f0
0000000142ce075f  4c8b82e0000000       mov      r8, qword ptr [rdx + 0xe0]
0000000142ce0766  4c8bd1               mov      r10, rcx
0000000142ce0769  440f299424a0020000   movaps   xmmword ptr [rsp + 0x2a0], xmm10
0000000142ce0772  440f299c2490020000   movaps   xmmword ptr [rsp + 0x290], xmm11
0000000142ce077b  48894c2430           mov      qword ptr [rsp + 0x30], rcx
0000000142ce0780  498b00               mov      rax, qword ptr [r8]
0000000142ce0783  488901               mov      qword ptr [rcx], rax
0000000142ce0786  498b4010             mov      rax, qword ptr [r8 + 0x10]
0000000142ce078a  48894110             mov      qword ptr [rcx + 0x10], rax
0000000142ce078e  498b4018             mov      rax, qword ptr [r8 + 0x18]
0000000142ce0792  48894108             mov      qword ptr [rcx + 8], rax
0000000142ce0796  498b4020             mov      rax, qword ptr [r8 + 0x20]
0000000142ce079a  48894118             mov      qword ptr [rcx + 0x18], rax
0000000142ce079e  498b4008             mov      rax, qword ptr [r8 + 8]
0000000142ce07a2  48894120             mov      qword ptr [rcx + 0x20], rax
0000000142ce07a6  498b4028             mov      rax, qword ptr [r8 + 0x28]
0000000142ce07aa  48894128             mov      qword ptr [rcx + 0x28], rax
0000000142ce07ae  498b4030             mov      rax, qword ptr [r8 + 0x30]
0000000142ce07b2  48894130             mov      qword ptr [rcx + 0x30], rax
0000000142ce07b6  498b4038             mov      rax, qword ptr [r8 + 0x38]
0000000142ce07ba  48894138             mov      qword ptr [rcx + 0x38], rax
0000000142ce07be  498b4040             mov      rax, qword ptr [r8 + 0x40]
0000000142ce07c2  48894140             mov      qword ptr [rcx + 0x40], rax
0000000142ce07c6  498b4048             mov      rax, qword ptr [r8 + 0x48]
0000000142ce07ca  48894148             mov      qword ptr [rcx + 0x48], rax
0000000142ce07ce  498b4050             mov      rax, qword ptr [r8 + 0x50]
0000000142ce07d2  48894150             mov      qword ptr [rcx + 0x50], rax
0000000142ce07d6  498b4058             mov      rax, qword ptr [r8 + 0x58]
0000000142ce07da  48894158             mov      qword ptr [rcx + 0x58], rax
0000000142ce07de  498b4060             mov      rax, qword ptr [r8 + 0x60]
0000000142ce07e2  48894160             mov      qword ptr [rcx + 0x60], rax
0000000142ce07e6  498b4068             mov      rax, qword ptr [r8 + 0x68]
0000000142ce07ea  48894168             mov      qword ptr [rcx + 0x68], rax
0000000142ce07ee  498b4070             mov      rax, qword ptr [r8 + 0x70]
0000000142ce07f2  48894170             mov      qword ptr [rcx + 0x70], rax
0000000142ce07f6  498b4078             mov      rax, qword ptr [r8 + 0x78]
0000000142ce07fa  48894178             mov      qword ptr [rcx + 0x78], rax
0000000142ce07fe  498b8080000000       mov      rax, qword ptr [r8 + 0x80]
0000000142ce0805  48898180000000       mov      qword ptr [rcx + 0x80], rax
0000000142ce080c  498b8088000000       mov      rax, qword ptr [r8 + 0x88]
0000000142ce0813  48898188000000       mov      qword ptr [rcx + 0x88], rax
0000000142ce081a  498b8090000000       mov      rax, qword ptr [r8 + 0x90]
0000000142ce0821  48898190000000       mov      qword ptr [rcx + 0x90], rax
0000000142ce0828  498b80a8000000       mov      rax, qword ptr [r8 + 0xa8]
0000000142ce082f  48898198000000       mov      qword ptr [rcx + 0x98], rax
0000000142ce0836  498b80b0000000       mov      rax, qword ptr [r8 + 0xb0]
0000000142ce083d  488981a0000000       mov      qword ptr [rcx + 0xa0], rax
0000000142ce0844  498b80a0000000       mov      rax, qword ptr [r8 + 0xa0]
0000000142ce084b  488981a8000000       mov      qword ptr [rcx + 0xa8], rax
0000000142ce0852  498b8098000000       mov      rax, qword ptr [r8 + 0x98]
0000000142ce0859  488981b0000000       mov      qword ptr [rcx + 0xb0], rax
0000000142ce0860  498b80b8000000       mov      rax, qword ptr [r8 + 0xb8]
0000000142ce0867  488981b8000000       mov      qword ptr [rcx + 0xb8], rax
0000000142ce086e  498b80c0000000       mov      rax, qword ptr [r8 + 0xc0]
0000000142ce0875  488981c0000000       mov      qword ptr [rcx + 0xc0], rax
0000000142ce087c  498b80c8000000       mov      rax, qword ptr [r8 + 0xc8]
0000000142ce0883  488981c8000000       mov      qword ptr [rcx + 0xc8], rax
0000000142ce088a  498b80d0000000       mov      rax, qword ptr [r8 + 0xd0]
0000000142ce0891  488981d0000000       mov      qword ptr [rcx + 0xd0], rax
0000000142ce0898  498d80d8000000       lea      rax, [r8 + 0xd8]
0000000142ce089f  488981d8000000       mov      qword ptr [rcx + 0xd8], rax
0000000142ce08a6  418b80f8000000       mov      eax, dword ptr [r8 + 0xf8]
0000000142ce08ad  8981e0000000         mov      dword ptr [rcx + 0xe0], eax
0000000142ce08b3  410fb780fc000000     movzx    eax, word ptr [r8 + 0xfc]
0000000142ce08bb  668981e4000000       mov      word ptr [rcx + 0xe4], ax
0000000142ce08c2  410fbf88fe000000     movsx    ecx, word ptr [r8 + 0xfe]
0000000142ce08ca  6641898ae6000000     mov      word ptr [r10 + 0xe6], cx
0000000142ce08d2  410fb78002010000     movzx    eax, word ptr [r8 + 0x102]
0000000142ce08da  66418982e8000000     mov      word ptr [r10 + 0xe8], ax
0000000142ce08e2  410fb78000010000     movzx    eax, word ptr [r8 + 0x100]
0000000142ce08ea  66418982ea000000     mov      word ptr [r10 + 0xea], ax
0000000142ce08f2  410fb78008010000     movzx    eax, word ptr [r8 + 0x108]
0000000142ce08fa  66418982ec000000     mov      word ptr [r10 + 0xec], ax
0000000142ce0902  410fb78006010000     movzx    eax, word ptr [r8 + 0x106]
0000000142ce090a  66418982f0000000     mov      word ptr [r10 + 0xf0], ax
0000000142ce0912  410fb78004010000     movzx    eax, word ptr [r8 + 0x104]
0000000142ce091a  440f29a42480020000   movaps   xmmword ptr [rsp + 0x280], xmm12
0000000142ce0923  66418982f2000000     mov      word ptr [r10 + 0xf2], ax
0000000142ce092b  440f29bc2450020000   movaps   xmmword ptr [rsp + 0x250], xmm15
0000000142ce0934  4889542438           mov      qword ptr [rsp + 0x38], rdx
0000000142ce0939  4c89442440           mov      qword ptr [rsp + 0x40], r8
0000000142ce093e  410fb7800a010000     movzx    eax, word ptr [r8 + 0x10a]
0000000142ce0946  448bf9               mov      r15d, ecx
0000000142ce0949  66418982ee000000     mov      word ptr [r10 + 0xee], ax
0000000142ce0951  8bd9                 mov      ebx, ecx
0000000142ce0953  410fb7800c010000     movzx    eax, word ptr [r8 + 0x10c]
0000000142ce095b  c1e304               shl      ebx, 4
0000000142ce095e  66418982f4000000     mov      word ptr [r10 + 0xf4], ax
0000000142ce0966  410fb7800e010000     movzx    eax, word ptr [r8 + 0x10e]
0000000142ce096e  66418982f6000000     mov      word ptr [r10 + 0xf6], ax
0000000142ce0976  450fbf8810010000     movsx    r9d, word ptr [r8 + 0x110]
0000000142ce097e  6645898af8000000     mov      word ptr [r10 + 0xf8], r9w
0000000142ce0986  410fb78012010000     movzx    eax, word ptr [r8 + 0x112]
0000000142ce098e  66418982fa000000     mov      word ptr [r10 + 0xfa], ax
0000000142ce0996  410fbf8014010000     movsx    eax, word ptr [r8 + 0x114]
0000000142ce099e  428d3c8d13000000     lea      edi, [r9*4 + 0x13]
0000000142ce09a6  66418982fc000000     mov      word ptr [r10 + 0xfc], ax
0000000142ce09ae  448be8               mov      r13d, eax
0000000142ce09b1  410fbf9016010000     movsx    edx, word ptr [r8 + 0x116]
0000000142ce09b9  83e7f0               and      edi, 0xfffffff0
0000000142ce09bc  66418992fe000000     mov      word ptr [r10 + 0xfe], dx
0000000142ce09c4  4533c9               xor      r9d, r9d
0000000142ce09c7  450fbf8018010000     movsx    r8d, word ptr [r8 + 0x118]
0000000142ce09cf  8d344500000000       lea      esi, [rax*2]
0000000142ce09d6  4469e2b0010000       imul     r12d, edx, 0x1b0
0000000142ce09dd  03f0                 add      esi, eax
0000000142ce09df  41c1e706             shl      r15d, 6
0000000142ce09e3  8d0c1f               lea      ecx, [rdi + rbx]
0000000142ce09e6  c1e604               shl      esi, 4
0000000142ce09e9  03cb                 add      ecx, ebx
0000000142ce09eb  478d34c0             lea      r14d, [r8 + r8*8]
0000000142ce09ef  41c1e506             shl      r13d, 6
0000000142ce09f3  41c1e604             shl      r14d, 4
0000000142ce09f7  ba10000000           mov      edx, 0x10
0000000142ce09fc  6645898200010000     mov      word ptr [r10 + 0x100], r8w
0000000142ce0a04  4183c60f             add      r14d, 0xf
0000000142ce0a08  4c8d05f19f2900       lea      r8, [rip + 0x299ff1]
0000000142ce0a0f  895c2460             mov      dword ptr [rsp + 0x60], ebx
0000000142ce0a13  44897c2464           mov      dword ptr [rsp + 0x64], r15d
0000000142ce0a18  4183c40f             add      r12d, 0xf
0000000142ce0a1c  895c2468             mov      dword ptr [rsp + 0x68], ebx
0000000142ce0a20  4183e6f0             and      r14d, 0xfffffff0
0000000142ce0a24  895c246c             mov      dword ptr [rsp + 0x6c], ebx
0000000142ce0a28  4183e4f0             and      r12d, 0xfffffff0
0000000142ce0a2c  f30f6f4c2460         movdqu   xmm1, xmmword ptr [rsp + 0x60]
0000000142ce0a32  44897c2470           mov      dword ptr [rsp + 0x70], r15d
0000000142ce0a37  895c2474             mov      dword ptr [rsp + 0x74], ebx
0000000142ce0a3b  89742478             mov      dword ptr [rsp + 0x78], esi
0000000142ce0a3f  8974247c             mov      dword ptr [rsp + 0x7c], esi
0000000142ce0a43  660ffe4c2470         paddd    xmm1, xmmword ptr [rsp + 0x70]
0000000142ce0a49  4489758c             mov      dword ptr [rbp - 0x74], r14d
0000000142ce0a4d  44896d80             mov      dword ptr [rbp - 0x80], r13d
0000000142ce0a51  44896d84             mov      dword ptr [rbp - 0x7c], r13d
0000000142ce0a55  44896588             mov      dword ptr [rbp - 0x78], r12d
0000000142ce0a59  660ffe4d80           paddd    xmm1, xmmword ptr [rbp - 0x80]
0000000142ce0a5e  895c2450             mov      dword ptr [rsp + 0x50], ebx
0000000142ce0a62  895c2454             mov      dword ptr [rsp + 0x54], ebx
0000000142ce0a66  895c2458             mov      dword ptr [rsp + 0x58], ebx
0000000142ce0a6a  895c245c             mov      dword ptr [rsp + 0x5c], ebx
0000000142ce0a6e  660ffe4c2450         paddd    xmm1, xmmword ptr [rsp + 0x50]
0000000142ce0a74  660f6fc1             movdqa   xmm0, xmm1
0000000142ce0a78  4c89442420           mov      qword ptr [rsp + 0x20], r8
0000000142ce0a7d  660f73d808           psrldq   xmm0, 8
0000000142ce0a82  660ffec8             paddd    xmm1, xmm0
0000000142ce0a86  660f6fc1             movdqa   xmm0, xmm1
0000000142ce0a8a  660f73d804           psrldq   xmm0, 4
0000000142ce0a8f  660ffec8             paddd    xmm1, xmm0
0000000142ce0a93  660f7ec8             movd     eax, xmm1
0000000142ce0a97  03c8                 add      ecx, eax
0000000142ce0a99  e842d4fcff           call     0x142cadee0
0000000142ce0a9e  488b4c2430           mov      rcx, qword ptr [rsp + 0x30]
0000000142ce0aa3  4c63c3               movsxd   r8, ebx
0000000142ce0aa6  488bd9               mov      rbx, rcx
0000000142ce0aa9  48898108010000       mov      qword ptr [rcx + 0x108], rax
0000000142ce0ab0  48898110010000       mov      qword ptr [rcx + 0x110], rax
0000000142ce0ab7  4903c0               add      rax, r8
0000000142ce0aba  48898118010000       mov      qword ptr [rcx + 0x118], rax
0000000142ce0ac1  4a8d0c00             lea      rcx, [rax + r8]
0000000142ce0ac5  48898b20010000       mov      qword ptr [rbx + 0x120], rcx
0000000142ce0acc  4903c8               add      rcx, r8
0000000142ce0acf  48898b28010000       mov      qword ptr [rbx + 0x128], rcx
0000000142ce0ad6  4903c8               add      rcx, r8
0000000142ce0ad9  48898b30010000       mov      qword ptr [rbx + 0x130], rcx
0000000142ce0ae0  498d0408             lea      rax, [r8 + rcx]
0000000142ce0ae4  48898340010000       mov      qword ptr [rbx + 0x140], rax
0000000142ce0aeb  4863d6               movsxd   rdx, esi
0000000142ce0aee  4963cf               movsxd   rcx, r15d
0000000142ce0af1  4803c1               add      rax, rcx
0000000142ce0af4  48898338010000       mov      qword ptr [rbx + 0x138], rax
0000000142ce0afb  4903c0               add      rax, r8
0000000142ce0afe  48898348010000       mov      qword ptr [rbx + 0x148], rax
0000000142ce0b05  4903c0               add      rax, r8
0000000142ce0b08  4803c8               add      rcx, rax
0000000142ce0b0b  48898358010000       mov      qword ptr [rbx + 0x158], rax
0000000142ce0b12  48898b50010000       mov      qword ptr [rbx + 0x150], rcx
0000000142ce0b19  4a8d0401             lea      rax, [rcx + r8]
0000000142ce0b1d  488d0c10             lea      rcx, [rax + rdx]
0000000142ce0b21  48898360010000       mov      qword ptr [rbx + 0x160], rax
0000000142ce0b28  488d040a             lea      rax, [rdx + rcx]
0000000142ce0b2c  48898b68010000       mov      qword ptr [rbx + 0x168], rcx
0000000142ce0b33  48898370010000       mov      qword ptr [rbx + 0x170], rax
0000000142ce0b3a  4963d5               movsxd   rdx, r13d
0000000142ce0b3d  4533ed               xor      r13d, r13d
0000000142ce0b40  458bcd               mov      r9d, r13d
0000000142ce0b43  488d0c10             lea      rcx, [rax + rdx]
0000000142ce0b47  48898b78010000       mov      qword ptr [rbx + 0x178], rcx
0000000142ce0b4e  4803d1               add      rdx, rcx
0000000142ce0b51  48899380010000       mov      qword ptr [rbx + 0x180], rdx
0000000142ce0b58  4963cc               movsxd   rcx, r12d
0000000142ce0b5b  4803ca               add      rcx, rdx
0000000142ce0b5e  4963d6               movsxd   rdx, r14d
0000000142ce0b61  48898b88010000       mov      qword ptr [rbx + 0x188], rcx
0000000142ce0b68  4803d1               add      rdx, rcx
0000000142ce0b6b  48899390010000       mov      qword ptr [rbx + 0x190], rdx
0000000142ce0b72  4863cf               movsxd   rcx, edi
0000000142ce0b75  488b7c2438           mov      rdi, qword ptr [rsp + 0x38]
0000000142ce0b7a  4803ca               add      rcx, rdx
0000000142ce0b7d  48898b98010000       mov      qword ptr [rbx + 0x198], rcx
0000000142ce0b84  4a8d0401             lea      rax, [rcx + r8]
0000000142ce0b88  0fb78be4000000       movzx    ecx, word ptr [rbx + 0xe4]
0000000142ce0b8f  488983a0010000       mov      qword ptr [rbx + 0x1a0], rax
0000000142ce0b96  0f1007               movups   xmm0, xmmword ptr [rdi]
0000000142ce0b99  0f1183b0010000       movups   xmmword ptr [rbx + 0x1b0], xmm0
0000000142ce0ba0  0f104f10             movups   xmm1, xmmword ptr [rdi + 0x10]
0000000142ce0ba4  0f118bc0010000       movups   xmmword ptr [rbx + 0x1c0], xmm1
0000000142ce0bab  0f104720             movups   xmm0, xmmword ptr [rdi + 0x20]
0000000142ce0baf  0f1183d0010000       movups   xmmword ptr [rbx + 0x1d0], xmm0
0000000142ce0bb6  0f1007               movups   xmm0, xmmword ptr [rdi]
0000000142ce0bb9  0f1183e0010000       movups   xmmword ptr [rbx + 0x1e0], xmm0
0000000142ce0bc0  0f104f10             movups   xmm1, xmmword ptr [rdi + 0x10]
0000000142ce0bc4  0f118bf0010000       movups   xmmword ptr [rbx + 0x1f0], xmm1
0000000142ce0bcb  0f104720             movups   xmm0, xmmword ptr [rdi + 0x20]
0000000142ce0bcf  0f118300020000       movups   xmmword ptr [rbx + 0x200], xmm0
0000000142ce0bd6  66443be9             cmp      r13w, cx
0000000142ce0bda  0f8df2000000         jge      0x142ce0cd2
0000000142ce0be0  418bd5               mov      edx, r13d
0000000142ce0be3  458bc5               mov      r8d, r13d
0000000142ce0be6  66660f1f840000000000 nop      word ptr [rax + rax]
0000000142ce0bf0  488b03               mov      rax, qword ptr [rbx]
0000000142ce0bf3  4d8d4040             lea      r8, [r8 + 0x40]
0000000142ce0bf7  41ffc1               inc      r9d
0000000142ce0bfa  488d5210             lea      rdx, [rdx + 0x10]
0000000142ce0bfe  0f104402f0           movups   xmm0, xmmword ptr [rdx + rax - 0x10]
0000000142ce0c03  488b8310010000       mov      rax, qword ptr [rbx + 0x110]
0000000142ce0c0a  0f114402f0           movups   xmmword ptr [rdx + rax - 0x10], xmm0
0000000142ce0c0f  488b8318010000       mov      rax, qword ptr [rbx + 0x118]
0000000142ce0c16  0f114402f0           movups   xmmword ptr [rdx + rax - 0x10], xmm0
0000000142ce0c1b  488b8320010000       mov      rax, qword ptr [rbx + 0x120]
0000000142ce0c22  0f114402f0           movups   xmmword ptr [rdx + rax - 0x10], xmm0
0000000142ce0c27  488b8328010000       mov      rax, qword ptr [rbx + 0x128]
0000000142ce0c2e  0f2805cb3d2a00       movaps   xmm0, xmmword ptr [rip + 0x2a3dcb]
0000000142ce0c35  0f114402f0           movups   xmmword ptr [rdx + rax - 0x10], xmm0
0000000142ce0c3a  488b8330010000       mov      rax, qword ptr [rbx + 0x130]
0000000142ce0c41  0f2805b83d2a00       movaps   xmm0, xmmword ptr [rip + 0x2a3db8]
0000000142ce0c48  0f114402f0           movups   xmmword ptr [rdx + rax - 0x10], xmm0
0000000142ce0c4d  488b8340010000       mov      rax, qword ptr [rbx + 0x140]
0000000142ce0c54  0f2805d59f7b00       movaps   xmm0, xmmword ptr [rip + 0x7b9fd5]
0000000142ce0c5b  420f114400c0         movups   xmmword ptr [rax + r8 - 0x40], xmm0
0000000142ce0c61  0f280dd89f7b00       movaps   xmm1, xmmword ptr [rip + 0x7b9fd8]
0000000142ce0c68  420f114c00d0         movups   xmmword ptr [rax + r8 - 0x30], xmm1
0000000142ce0c6e  0f2805db9f7b00       movaps   xmm0, xmmword ptr [rip + 0x7b9fdb]
0000000142ce0c75  420f114400e0         movups   xmmword ptr [rax + r8 - 0x20], xmm0
0000000142ce0c7b  0f280dde9f7b00       movaps   xmm1, xmmword ptr [rip + 0x7b9fde]
0000000142ce0c82  420f114c00f0         movups   xmmword ptr [rax + r8 - 0x10], xmm1
0000000142ce0c88  488b8338010000       mov      rax, qword ptr [rbx + 0x138]
0000000142ce0c8f  0f28056a3d2a00       movaps   xmm0, xmmword ptr [rip + 0x2a3d6a]
0000000142ce0c96  0f114402f0           movups   xmmword ptr [rdx + rax - 0x10], xmm0
0000000142ce0c9b  488b03               mov      rax, qword ptr [rbx]
0000000142ce0c9e  488b8b98010000       mov      rcx, qword ptr [rbx + 0x198]
0000000142ce0ca5  0f104402f0           movups   xmm0, xmmword ptr [rdx + rax - 0x10]
0000000142ce0caa  0f11440af0           movups   xmmword ptr [rdx + rcx - 0x10], xmm0
0000000142ce0caf  488b83a0010000       mov      rax, qword ptr [rbx + 0x1a0]
0000000142ce0cb6  0f2805433d2a00       movaps   xmm0, xmmword ptr [rip + 0x2a3d43]
0000000142ce0cbd  0f114402f0           movups   xmmword ptr [rdx + rax - 0x10], xmm0
0000000142ce0cc2  0fbf8be4000000       movsx    ecx, word ptr [rbx + 0xe4]
0000000142ce0cc9  443bc9               cmp      r9d, ecx
0000000142ce0ccc  0f8c1effffff         jl       0x142ce0bf0
0000000142ce0cd2  0fbf83e6000000       movsx    eax, word ptr [rbx + 0xe6]
0000000142ce0cd9  4c0fbfc1             movsx    r8, cx
0000000142ce0cdd  443bc0               cmp      r8d, eax
0000000142ce0ce0  0f8df8000000         jge      0x142ce0dde
0000000142ce0ce6  498bc8               mov      rcx, r8
0000000142ce0ce9  498bd0               mov      rdx, r8
0000000142ce0cec  48c1e104             shl      rcx, 4
0000000142ce0cf0  48c1e206             shl      rdx, 6
0000000142ce0cf4  488b8310010000       mov      rax, qword ptr [rbx + 0x110]
0000000142ce0cfb  488d5240             lea      rdx, [rdx + 0x40]
0000000142ce0cff  0f2805fa3c2a00       movaps   xmm0, xmmword ptr [rip + 0x2a3cfa]
0000000142ce0d06  488d4910             lea      rcx, [rcx + 0x10]
0000000142ce0d0a  41ffc0               inc      r8d
0000000142ce0d0d  0f114401f0           movups   xmmword ptr [rcx + rax - 0x10], xmm0
0000000142ce0d12  488b8318010000       mov      rax, qword ptr [rbx + 0x118]
0000000142ce0d19  0f2805e03c2a00       movaps   xmm0, xmmword ptr [rip + 0x2a3ce0]
0000000142ce0d20  0f114401f0           movups   xmmword ptr [rcx + rax - 0x10], xmm0
0000000142ce0d25  488b8320010000       mov      rax, qword ptr [rbx + 0x120]
0000000142ce0d2c  0f2805cd3c2a00       movaps   xmm0, xmmword ptr [rip + 0x2a3ccd]
0000000142ce0d33  0f114401f0           movups   xmmword ptr [rcx + rax - 0x10], xmm0
0000000142ce0d38  488b8328010000       mov      rax, qword ptr [rbx + 0x128]
0000000142ce0d3f  0f2805ba3c2a00       movaps   xmm0, xmmword ptr [rip + 0x2a3cba]
0000000142ce0d46  0f114401f0           movups   xmmword ptr [rcx + rax - 0x10], xmm0
0000000142ce0d4b  488b8330010000       mov      rax, qword ptr [rbx + 0x130]
0000000142ce0d52  0f2805a73c2a00       movaps   xmm0, xmmword ptr [rip + 0x2a3ca7]
0000000142ce0d59  0f114401f0           movups   xmmword ptr [rcx + rax - 0x10], xmm0
0000000142ce0d5e  488b8340010000       mov      rax, qword ptr [rbx + 0x140]
0000000142ce0d65  0f2805c49e7b00       movaps   xmm0, xmmword ptr [rip + 0x7b9ec4]
0000000142ce0d6c  0f114410c0           movups   xmmword ptr [rax + rdx - 0x40], xmm0
0000000142ce0d71  0f280dc89e7b00       movaps   xmm1, xmmword ptr [rip + 0x7b9ec8]
0000000142ce0d78  0f114c10d0           movups   xmmword ptr [rax + rdx - 0x30], xmm1
0000000142ce0d7d  0f2805cc9e7b00       movaps   xmm0, xmmword ptr [rip + 0x7b9ecc]
0000000142ce0d84  0f114410e0           movups   xmmword ptr [rax + rdx - 0x20], xmm0
0000000142ce0d89  0f280dd09e7b00       movaps   xmm1, xmmword ptr [rip + 0x7b9ed0]
0000000142ce0d90  0f114c10f0           movups   xmmword ptr [rax + rdx - 0x10], xmm1
0000000142ce0d95  488b8338010000       mov      rax, qword ptr [rbx + 0x138]
0000000142ce0d9c  0f2805fdba9000       movaps   xmm0, xmmword ptr [rip + 0x90bafd]
0000000142ce0da3  0f114401f0           movups   xmmword ptr [rcx + rax - 0x10], xmm0
0000000142ce0da8  488b8398010000       mov      rax, qword ptr [rbx + 0x198]
0000000142ce0daf  0f28054a3c2a00       movaps   xmm0, xmmword ptr [rip + 0x2a3c4a]
0000000142ce0db6  0f114401f0           movups   xmmword ptr [rcx + rax - 0x10], xmm0
0000000142ce0dbb  488b83a0010000       mov      rax, qword ptr [rbx + 0x1a0]
0000000142ce0dc2  0f2805d7ba9000       movaps   xmm0, xmmword ptr [rip + 0x90bad7]
0000000142ce0dc9  0f114401f0           movups   xmmword ptr [rcx + rax - 0x10], xmm0
0000000142ce0dce  0fbf83e6000000       movsx    eax, word ptr [rbx + 0xe6]
0000000142ce0dd5  443bc0               cmp      r8d, eax
0000000142ce0dd8  0f8c16ffffff         jl       0x142ce0cf4
0000000142ce0dde  458bd5               mov      r10d, r13d
0000000142ce0de1  66440f6f15f6522a00   movdqa   xmm10, xmmword ptr [rip + 0x2a52f6]
0000000142ce0dea  66440f6f1d6dff4200   movdqa   xmm11, xmmword ptr [rip + 0x42ff6d]
0000000142ce0df3  66440f6f2574ff4200   movdqa   xmm12, xmmword ptr [rip + 0x42ff74]
0000000142ce0dfc  66440f6f3deb542c00   movdqa   xmm15, xmmword ptr [rip + 0x2c54eb]
0000000142ce0e05  660f6f2de33d3c00     movdqa   xmm5, xmmword ptr [rip + 0x3c3de3]
0000000142ce0e0d  0f29b424e0020000     movaps   xmmword ptr [rsp + 0x2e0], xmm6
0000000142ce0e15  0f29bc24d0020000     movaps   xmmword ptr [rsp + 0x2d0], xmm7
0000000142ce0e1d  440f298424c0020000   movaps   xmmword ptr [rsp + 0x2c0], xmm8
0000000142ce0e26  440f298c24b0020000   movaps   xmmword ptr [rsp + 0x2b0], xmm9
0000000142ce0e2f  440f29ac2470020000   movaps   xmmword ptr [rsp + 0x270], xmm13
0000000142ce0e38  440f29b42460020000   movaps   xmmword ptr [rsp + 0x260], xmm14
0000000142ce0e41  66443babfa000000     cmp      r13w, word ptr [rbx + 0xfa]
0000000142ce0e49  0f8da3020000         jge      0x142ce10f2
0000000142ce0e4f  440f282de9035c01     movaps   xmm13, xmmword ptr [rip + 0x15c03e9]
0000000142ce0e57  4d8bdd               mov      r11, r13
0000000142ce0e5a  66440f6f35edfe4200   movdqa   xmm14, xmmword ptr [rip + 0x42feed]
0000000142ce0e63  4d8bcd               mov      r9, r13
0000000142ce0e66  66660f1f840000000000 nop      word ptr [rax + rax]
0000000142ce0e70  488b83d0000000       mov      rax, qword ptr [rbx + 0xd0]
0000000142ce0e77  4a0fbf0c08           movsx    rcx, word ptr [rax + r9]
0000000142ce0e7c  83f9ff               cmp      ecx, -1
0000000142ce0e7f  0f8452020000         je       0x142ce10d7
0000000142ce0e85  488b4730             mov      rax, qword ptr [rdi + 0x30]
0000000142ce0e89  488d1449             lea      rdx, [rcx + rcx*2]
0000000142ce0e8d  4803d2               add      rdx, rdx
0000000142ce0e90  4c8bc1               mov      r8, rcx
0000000142ce0e93  488b8b60010000       mov      rcx, qword ptr [rbx + 0x160]
0000000142ce0e9a  450f28cf             movaps   xmm9, xmm15
0000000142ce0e9e  49c1e006             shl      r8, 6
0000000142ce0ea2  410f28e6             movaps   xmm4, xmm14
0000000142ce0ea6  420f100418           movups   xmm0, xmmword ptr [rax + r11]
0000000142ce0eab  0f1104d1             movups   xmmword ptr [rcx + rdx*8], xmm0
0000000142ce0eaf  420f104c1810         movups   xmm1, xmmword ptr [rax + r11 + 0x10]
0000000142ce0eb5  0f114cd110           movups   xmmword ptr [rcx + rdx*8 + 0x10], xmm1
0000000142ce0eba  420f10441820         movups   xmm0, xmmword ptr [rax + r11 + 0x20]
0000000142ce0ec0  0f1144d120           movups   xmmword ptr [rcx + rdx*8 + 0x20], xmm0
0000000142ce0ec5  488b4730             mov      rax, qword ptr [rdi + 0x30]
0000000142ce0ec9  488b8b68010000       mov      rcx, qword ptr [rbx + 0x168]
0000000142ce0ed0  420f100418           movups   xmm0, xmmword ptr [rax + r11]
0000000142ce0ed5  0f1104d1             movups   xmmword ptr [rcx + rdx*8], xmm0
0000000142ce0ed9  420f104c1810         movups   xmm1, xmmword ptr [rax + r11 + 0x10]
0000000142ce0edf  0f114cd110           movups   xmmword ptr [rcx + rdx*8 + 0x10], xmm1
0000000142ce0ee4  420f10441820         movups   xmm0, xmmword ptr [rax + r11 + 0x20]
0000000142ce0eea  0f1144d120           movups   xmmword ptr [rcx + rdx*8 + 0x20], xmm0
0000000142ce0eef  488b8360010000       mov      rax, qword ptr [rbx + 0x160]
0000000142ce0ef6  0f1044d020           movups   xmm0, xmmword ptr [rax + rdx*8 + 0x20]
0000000142ce0efb  410f5fc5             maxps    xmm0, xmm13
0000000142ce0eff  0f1144d020           movups   xmmword ptr [rax + rdx*8 + 0x20], xmm0
0000000142ce0f04  488b8368010000       mov      rax, qword ptr [rbx + 0x168]
0000000142ce0f0b  0f1044d020           movups   xmm0, xmmword ptr [rax + rdx*8 + 0x20]
0000000142ce0f10  410f5fc5             maxps    xmm0, xmm13
0000000142ce0f14  0f1144d020           movups   xmmword ptr [rax + rdx*8 + 0x20], xmm0
0000000142ce0f19  488b8370010000       mov      rax, qword ptr [rbx + 0x170]
0000000142ce0f20  0f2805099d7b00       movaps   xmm0, xmmword ptr [rip + 0x7b9d09]
0000000142ce0f27  420f110400           movups   xmmword ptr [rax + r8], xmm0
0000000142ce0f2c  0f280d0d9d7b00       movaps   xmm1, xmmword ptr [rip + 0x7b9d0d]
0000000142ce0f33  420f114c0010         movups   xmmword ptr [rax + r8 + 0x10], xmm1
0000000142ce0f39  0f2805109d7b00       movaps   xmm0, xmmword ptr [rip + 0x7b9d10]
0000000142ce0f40  420f11440020         movups   xmmword ptr [rax + r8 + 0x20], xmm0
0000000142ce0f46  0f280d139d7b00       movaps   xmm1, xmmword ptr [rip + 0x7b9d13]
0000000142ce0f4d  420f114c0030         movups   xmmword ptr [rax + r8 + 0x30], xmm1
0000000142ce0f53  488b83c8000000       mov      rax, qword ptr [rbx + 0xc8]
0000000142ce0f5a  488b8b68010000       mov      rcx, qword ptr [rbx + 0x168]
0000000142ce0f61  0f5764d010           xorps    xmm4, xmmword ptr [rax + rdx*8 + 0x10]
0000000142ce0f66  0f105cd110           movups   xmm3, xmmword ptr [rcx + rdx*8 + 0x10]
0000000142ce0f6b  0f28c4               movaps   xmm0, xmm4
0000000142ce0f6e  0f103cd0             movups   xmm7, xmmword ptr [rax + rdx*8]
0000000142ce0f72  440f28c3             movaps   xmm8, xmm3
0000000142ce0f76  440f5e4cd020         divps    xmm9, xmmword ptr [rax + rdx*8 + 0x20]
0000000142ce0f7c  0fc6c400             shufps   xmm0, xmm4, 0
0000000142ce0f80  0f28cc               movaps   xmm1, xmm4
0000000142ce0f83  440f594cd120         mulps    xmm9, xmmword ptr [rcx + rdx*8 + 0x20]
0000000142ce0f89  0f28d3               movaps   xmm2, xmm3
0000000142ce0f8c  0fc6ccff             shufps   xmm1, xmm4, 0xff
0000000142ce0f90  0f59cb               mulps    xmm1, xmm3
0000000142ce0f93  440fc6c31b           shufps   xmm8, xmm3, 0x1b
0000000142ce0f98  0fc6d34e             shufps   xmm2, xmm3, 0x4e
0000000142ce0f9c  450f57c4             xorps    xmm8, xmm12
0000000142ce0fa0  440f59c0             mulps    xmm8, xmm0
0000000142ce0fa4  410f57d3             xorps    xmm2, xmm11
0000000142ce0fa8  0f28c4               movaps   xmm0, xmm4
0000000142ce0fab  0fc6dbb1             shufps   xmm3, xmm3, 0xb1
0000000142ce0faf  0fc6c455             shufps   xmm0, xmm4, 0x55
0000000142ce0fb3  410f57da             xorps    xmm3, xmm10
0000000142ce0fb7  0f59d0               mulps    xmm2, xmm0
0000000142ce0fba  440f58c1             addps    xmm8, xmm1
0000000142ce0fbe  0fc6e4aa             shufps   xmm4, xmm4, 0xaa
0000000142ce0fc2  0f59dc               mulps    xmm3, xmm4
0000000142ce0fc5  0f28cf               movaps   xmm1, xmm7
0000000142ce0fc8  0fc6cfc9             shufps   xmm1, xmm7, 0xc9
0000000142ce0fcc  440f58c2             addps    xmm8, xmm2
0000000142ce0fd0  440f58c3             addps    xmm8, xmm3
0000000142ce0fd4  410f59c8             mulps    xmm1, xmm8
0000000142ce0fd8  410f28d0             movaps   xmm2, xmm8
0000000142ce0fdc  410fc6d0c9           shufps   xmm2, xmm8, 0xc9
0000000142ce0fe1  410f28e0             movaps   xmm4, xmm8
0000000142ce0fe5  0f28c2               movaps   xmm0, xmm2
0000000142ce0fe8  410fc6e0ff           shufps   xmm4, xmm8, 0xff
0000000142ce0fed  0f59c7               mulps    xmm0, xmm7
0000000142ce0ff0  0f5cc8               subps    xmm1, xmm0
0000000142ce0ff3  0f28c4               movaps   xmm0, xmm4
0000000142ce0ff6  0f59c7               mulps    xmm0, xmm7
0000000142ce0ff9  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ce0ffd  488b8378010000       mov      rax, qword ptr [rbx + 0x178]
0000000142ce1004  0f58c8               addps    xmm1, xmm0
0000000142ce1007  410f28d8             movaps   xmm3, xmm8
0000000142ce100b  410f58d8             addps    xmm3, xmm8
0000000142ce100f  0f28f1               movaps   xmm6, xmm1
0000000142ce1012  0fc6f1c9             shufps   xmm6, xmm1, 0xc9
0000000142ce1016  0f59ca               mulps    xmm1, xmm2
0000000142ce1019  0f28d3               movaps   xmm2, xmm3
0000000142ce101c  410f59d0             mulps    xmm2, xmm8
0000000142ce1020  410f59f0             mulps    xmm6, xmm8
0000000142ce1024  450fc6c0d0           shufps   xmm8, xmm8, 0xd0
0000000142ce1029  0f28c2               movaps   xmm0, xmm2
0000000142ce102c  0fc6c2c1             shufps   xmm0, xmm2, 0xc1
0000000142ce1030  0f5405093b3c00       andps    xmm0, xmmword ptr [rip + 0x3c3b09]
0000000142ce1037  0f5cf1               subps    xmm6, xmm1
0000000142ce103a  0f5ce8               subps    xmm5, xmm0
0000000142ce103d  0fc6d2da             shufps   xmm2, xmm2, 0xda
0000000142ce1041  0f5415f83a3c00       andps    xmm2, xmmword ptr [rip + 0x3c3af8]
0000000142ce1048  0f28c3               movaps   xmm0, xmm3
0000000142ce104b  0fc6c3e6             shufps   xmm0, xmm3, 0xe6
0000000142ce104f  440f59c0             mulps    xmm8, xmm0
0000000142ce1053  0f5cea               subps    xmm5, xmm2
0000000142ce1056  0fc6f6c9             shufps   xmm6, xmm6, 0xc9
0000000142ce105a  0f58f6               addps    xmm6, xmm6
0000000142ce105d  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142ce1061  0f59dc               mulps    xmm3, xmm4
0000000142ce1064  0f28d5               movaps   xmm2, xmm5
0000000142ce1067  0f28cd               movaps   xmm1, xmm5
0000000142ce106a  0f58f7               addps    xmm6, xmm7
0000000142ce106d  0f28e3               movaps   xmm4, xmm3
0000000142ce1070  410f58e0             addps    xmm4, xmm8
0000000142ce1074  440f5cc3             subps    xmm8, xmm3
0000000142ce1078  410f59f1             mulps    xmm6, xmm9
0000000142ce107c  0f28c4               movaps   xmm0, xmm4
0000000142ce107f  410fc6c049           shufps   xmm0, xmm8, 0x49
0000000142ce1084  0fc6c078             shufps   xmm0, xmm0, 0x78
0000000142ce1088  0fc6d04c             shufps   xmm2, xmm0, 0x4c
0000000142ce108c  0fc6c8ed             shufps   xmm1, xmm0, 0xed
0000000142ce1090  0f1004d1             movups   xmm0, xmmword ptr [rcx + rdx*8]
0000000142ce1094  410fc6e0a0           shufps   xmm4, xmm8, 0xa0
0000000142ce1099  0f5cc6               subps    xmm0, xmm6
0000000142ce109c  0fc6e488             shufps   xmm4, xmm4, 0x88
0000000142ce10a0  0fc6e5e4             shufps   xmm4, xmm5, 0xe4
0000000142ce10a4  660f6f2d443b3c00     movdqa   xmm5, xmmword ptr [rip + 0x3c3b44]
0000000142ce10ac  0fc6d278             shufps   xmm2, xmm2, 0x78
0000000142ce10b0  0fc6c972             shufps   xmm1, xmm1, 0x72
0000000142ce10b4  410f59d1             mulps    xmm2, xmm9
0000000142ce10b8  410f59c9             mulps    xmm1, xmm9
0000000142ce10bc  410f59e1             mulps    xmm4, xmm9
0000000142ce10c0  410f111400           movups   xmmword ptr [r8 + rax], xmm2
0000000142ce10c5  410f114c0010         movups   xmmword ptr [r8 + rax + 0x10], xmm1
0000000142ce10cb  410f11640020         movups   xmmword ptr [r8 + rax + 0x20], xmm4
0000000142ce10d1  410f11440030         movups   xmmword ptr [r8 + rax + 0x30], xmm0
0000000142ce10d7  0fbf83fa000000       movsx    eax, word ptr [rbx + 0xfa]
0000000142ce10de  41ffc2               inc      r10d
0000000142ce10e1  4983c102             add      r9, 2
0000000142ce10e5  4983c330             add      r11, 0x30
0000000142ce10e9  443bd0               cmp      r10d, eax
0000000142ce10ec  0f8c7efdffff         jl       0x142ce0e70
0000000142ce10f2  458bf5               mov      r14d, r13d
0000000142ce10f5  488b742440           mov      rsi, qword ptr [rsp + 0x40]
0000000142ce10fa  66443babfe000000     cmp      r13w, word ptr [rbx + 0xfe]
0000000142ce1102  0f8d52030000         jge      0x142ce145a
0000000142ce1108  66440f6f0ddf992900   movdqa   xmm9, xmmword ptr [rip + 0x2999df]
0000000142ce1111  4d8bfd               mov      r15, r13
0000000142ce1114  66440f6f2d13ff6a00   movdqa   xmm13, xmmword ptr [rip + 0x6aff13]
0000000142ce111d  66440f6f357a062a00   movdqa   xmm14, xmmword ptr [rip + 0x2a067a]
0000000142ce1126  66660f1f840000000000 nop      word ptr [rax + rax]
0000000142ce1130  488bbb80010000       mov      rdi, qword ptr [rbx + 0x180]
0000000142ce1137  4c8b83d0000000       mov      r8, qword ptr [rbx + 0xd0]
0000000142ce113e  4903ff               add      rdi, r15
0000000142ce1141  4963c6               movsxd   rax, r14d
0000000142ce1144  488bcf               mov      rcx, rdi
0000000142ce1147  488d1480             lea      rdx, [rax + rax*4]
0000000142ce114b  48c1e204             shl      rdx, 4
0000000142ce114f  480396b8000000       add      rdx, qword ptr [rsi + 0xb8]
0000000142ce1156  e805090000           call     0x142ce1a60
0000000142ce115b  480fbf87a0010000     movsx    rax, word ptr [rdi + 0x1a0]
0000000142ce1163  0f106f10             movups   xmm5, xmmword ptr [rdi + 0x10]
0000000142ce1167  0f1037               movups   xmm6, xmmword ptr [rdi]
0000000142ce116a  0f283daf9b3800       movaps   xmm7, xmmword ptr [rip + 0x389baf]
0000000142ce1171  6683f8ff             cmp      ax, -1
0000000142ce1175  0f84bb000000         je       0x142ce1236
0000000142ce117b  488d0c40             lea      rcx, [rax + rax*2]
0000000142ce117f  488b8360010000       mov      rax, qword ptr [rbx + 0x160]
0000000142ce1186  4803c9               add      rcx, rcx
0000000142ce1189  0f105cc810           movups   xmm3, xmmword ptr [rax + rcx*8 + 0x10]
0000000142ce118e  440f1044c820         movups   xmm8, xmmword ptr [rax + rcx*8 + 0x20]
0000000142ce1194  0f28d3               movaps   xmm2, xmm3
0000000142ce1197  0fc6d3c9             shufps   xmm2, xmm3, 0xc9
0000000142ce119b  410f28e0             movaps   xmm4, xmm8
0000000142ce119f  0f59e6               mulps    xmm4, xmm6
0000000142ce11a2  0f28c2               movaps   xmm0, xmm2
0000000142ce11a5  440f59c7             mulps    xmm8, xmm7
0000000142ce11a9  0f28fb               movaps   xmm7, xmm3
0000000142ce11ac  0fc6fb1b             shufps   xmm7, xmm3, 0x1b
0000000142ce11b0  0f59c4               mulps    xmm0, xmm4
0000000142ce11b3  410f57fc             xorps    xmm7, xmm12
0000000142ce11b7  0f28cc               movaps   xmm1, xmm4
0000000142ce11ba  0fc6ccc9             shufps   xmm1, xmm4, 0xc9
0000000142ce11be  0f59cb               mulps    xmm1, xmm3
0000000142ce11c1  0f5cc8               subps    xmm1, xmm0
0000000142ce11c4  0f28c3               movaps   xmm0, xmm3
0000000142ce11c7  0fc6c3ff             shufps   xmm0, xmm3, 0xff
0000000142ce11cb  0f59c4               mulps    xmm0, xmm4
0000000142ce11ce  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ce11d2  0f58c1               addps    xmm0, xmm1
0000000142ce11d5  0f28cd               movaps   xmm1, xmm5
0000000142ce11d8  0fc6cdff             shufps   xmm1, xmm5, 0xff
0000000142ce11dc  0f59cb               mulps    xmm1, xmm3
0000000142ce11df  0f28f0               movaps   xmm6, xmm0
0000000142ce11e2  0fc6f0c9             shufps   xmm6, xmm0, 0xc9
0000000142ce11e6  0f59c2               mulps    xmm0, xmm2
0000000142ce11e9  0f28d3               movaps   xmm2, xmm3
0000000142ce11ec  0f59f3               mulps    xmm6, xmm3
0000000142ce11ef  0fc6d34e             shufps   xmm2, xmm3, 0x4e
0000000142ce11f3  0fc6dbb1             shufps   xmm3, xmm3, 0xb1
0000000142ce11f7  410f57d3             xorps    xmm2, xmm11
0000000142ce11fb  410f57da             xorps    xmm3, xmm10
0000000142ce11ff  0f5cf0               subps    xmm6, xmm0
0000000142ce1202  0f28c5               movaps   xmm0, xmm5
0000000142ce1205  0fc6c500             shufps   xmm0, xmm5, 0
0000000142ce1209  0f59f8               mulps    xmm7, xmm0
0000000142ce120c  0f28c5               movaps   xmm0, xmm5
0000000142ce120f  0fc6c555             shufps   xmm0, xmm5, 0x55
0000000142ce1213  0fc6f6c9             shufps   xmm6, xmm6, 0xc9
0000000142ce1217  0f58f6               addps    xmm6, xmm6
0000000142ce121a  0f59d0               mulps    xmm2, xmm0
0000000142ce121d  0f58f9               addps    xmm7, xmm1
0000000142ce1220  0fc6edaa             shufps   xmm5, xmm5, 0xaa
0000000142ce1224  0f59dd               mulps    xmm3, xmm5
0000000142ce1227  0f58f4               addps    xmm6, xmm4
0000000142ce122a  0f58fa               addps    xmm7, xmm2
0000000142ce122d  0f5834c8             addps    xmm6, xmmword ptr [rax + rcx*8]
0000000142ce1231  0f58fb               addps    xmm7, xmm3
0000000142ce1234  eb07                 jmp      0x142ce123d
0000000142ce1236  440f28c7             movaps   xmm8, xmm7
0000000142ce123a  0f28fd               movaps   xmm7, xmm5
0000000142ce123d  0f117720             movups   xmmword ptr [rdi + 0x20], xmm6
0000000142ce1241  0f117f30             movups   xmmword ptr [rdi + 0x30], xmm7
0000000142ce1245  440f114740           movups   xmmword ptr [rdi + 0x40], xmm8
0000000142ce124a  660f6f2d9e393c00     movdqa   xmm5, xmmword ptr [rip + 0x3c399e]
0000000142ce1252  0f28df               movaps   xmm3, xmm7
0000000142ce1255  0f58df               addps    xmm3, xmm7
0000000142ce1258  0f28d7               movaps   xmm2, xmm7
0000000142ce125b  0f28cf               movaps   xmm1, xmm7
0000000142ce125e  0fc6cfd0             shufps   xmm1, xmm7, 0xd0
0000000142ce1262  0fc6ffff             shufps   xmm7, xmm7, 0xff
0000000142ce1266  0f59d3               mulps    xmm2, xmm3
0000000142ce1269  0f28c2               movaps   xmm0, xmm2
0000000142ce126c  0fc6c2c1             shufps   xmm0, xmm2, 0xc1
0000000142ce1270  0f5405c9383c00       andps    xmm0, xmmword ptr [rip + 0x3c38c9]
0000000142ce1277  0f5ce8               subps    xmm5, xmm0
0000000142ce127a  0fc6d2da             shufps   xmm2, xmm2, 0xda
0000000142ce127e  0f5415bb383c00       andps    xmm2, xmmword ptr [rip + 0x3c38bb]
0000000142ce1285  0f28c3               movaps   xmm0, xmm3
0000000142ce1288  0fc6c3e6             shufps   xmm0, xmm3, 0xe6
0000000142ce128c  0f59c8               mulps    xmm1, xmm0
0000000142ce128f  0f5cea               subps    xmm5, xmm2
0000000142ce1292  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142ce1296  0f59fb               mulps    xmm7, xmm3
0000000142ce1299  0f28dd               movaps   xmm3, xmm5
0000000142ce129c  0f28d5               movaps   xmm2, xmm5
0000000142ce129f  0f28e7               movaps   xmm4, xmm7
0000000142ce12a2  0f58e1               addps    xmm4, xmm1
0000000142ce12a5  0f5ccf               subps    xmm1, xmm7
0000000142ce12a8  0f28c4               movaps   xmm0, xmm4
0000000142ce12ab  0fc6c149             shufps   xmm0, xmm1, 0x49
0000000142ce12af  0fc6e1a0             shufps   xmm4, xmm1, 0xa0
0000000142ce12b3  0f104f30             movups   xmm1, xmmword ptr [rdi + 0x30]
0000000142ce12b7  0fc6c078             shufps   xmm0, xmm0, 0x78
0000000142ce12bb  0fc6d0ed             shufps   xmm2, xmm0, 0xed
0000000142ce12bf  0fc6d84c             shufps   xmm3, xmm0, 0x4c
0000000142ce12c3  0f104720             movups   xmm0, xmmword ptr [rdi + 0x20]
0000000142ce12c7  0fc6d272             shufps   xmm2, xmm2, 0x72
0000000142ce12cb  0f114750             movups   xmmword ptr [rdi + 0x50], xmm0
0000000142ce12cf  0f104740             movups   xmm0, xmmword ptr [rdi + 0x40]
0000000142ce12d3  0f114f60             movups   xmmword ptr [rdi + 0x60], xmm1
0000000142ce12d7  410f59d0             mulps    xmm2, xmm8
0000000142ce12db  0f114770             movups   xmmword ptr [rdi + 0x70], xmm0
0000000142ce12df  0fc6e488             shufps   xmm4, xmm4, 0x88
0000000142ce12e3  0fc6e5e4             shufps   xmm4, xmm5, 0xe4
0000000142ce12e7  410f59e0             mulps    xmm4, xmm8
0000000142ce12eb  0fc6db78             shufps   xmm3, xmm3, 0x78
0000000142ce12ef  410f59d8             mulps    xmm3, xmm8
0000000142ce12f3  0f119f80000000       movups   xmmword ptr [rdi + 0x80], xmm3
0000000142ce12fa  0f119790000000       movups   xmmword ptr [rdi + 0x90], xmm2
0000000142ce1301  0f119fc0000000       movups   xmmword ptr [rdi + 0xc0], xmm3
0000000142ce1308  0f1197d0000000       movups   xmmword ptr [rdi + 0xd0], xmm2
0000000142ce130f  0f11a7a0000000       movups   xmmword ptr [rdi + 0xa0], xmm4
0000000142ce1316  0f11b7b0000000       movups   xmmword ptr [rdi + 0xb0], xmm6
0000000142ce131d  0f11a7e0000000       movups   xmmword ptr [rdi + 0xe0], xmm4
0000000142ce1324  0f11b7f0000000       movups   xmmword ptr [rdi + 0xf0], xmm6
0000000142ce132b  0f10a7c0000000       movups   xmm4, xmmword ptr [rdi + 0xc0]
0000000142ce1332  0f109fd0000000       movups   xmm3, xmmword ptr [rdi + 0xd0]
0000000142ce1339  0f28fc               movaps   xmm7, xmm4
0000000142ce133c  0fc6fcc9             shufps   xmm7, xmm4, 0xc9
0000000142ce1340  0f28d3               movaps   xmm2, xmm3
0000000142ce1343  0fc6d3c9             shufps   xmm2, xmm3, 0xc9
0000000142ce1347  0f28c7               movaps   xmm0, xmm7
0000000142ce134a  0f28f2               movaps   xmm6, xmm2
0000000142ce134d  0f59c3               mulps    xmm0, xmm3
0000000142ce1350  0f59f4               mulps    xmm6, xmm4
0000000142ce1353  0f5cf0               subps    xmm6, xmm0
0000000142ce1356  0f1087e0000000       movups   xmm0, xmmword ptr [rdi + 0xe0]
0000000142ce135d  0f59d0               mulps    xmm2, xmm0
0000000142ce1360  0f28c8               movaps   xmm1, xmm0
0000000142ce1363  0fc6c8c9             shufps   xmm1, xmm0, 0xc9
0000000142ce1367  0f28e9               movaps   xmm5, xmm1
0000000142ce136a  0f59f8               mulps    xmm7, xmm0
0000000142ce136d  0f59cc               mulps    xmm1, xmm4
0000000142ce1370  0f59eb               mulps    xmm5, xmm3
0000000142ce1373  0f5cf9               subps    xmm7, xmm1
0000000142ce1376  0f5cea               subps    xmm5, xmm2
0000000142ce1379  0fc6edc9             shufps   xmm5, xmm5, 0xc9
0000000142ce137d  0f28d5               movaps   xmm2, xmm5
0000000142ce1380  0f59d4               mulps    xmm2, xmm4
0000000142ce1383  0f28ca               movaps   xmm1, xmm2
0000000142ce1386  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142ce138a  f30f58d1             addss    xmm2, xmm1
0000000142ce138e  0fc6ffc9             shufps   xmm7, xmm7, 0xc9
0000000142ce1392  0f28c1               movaps   xmm0, xmm1
0000000142ce1395  0fc6f6c9             shufps   xmm6, xmm6, 0xc9
0000000142ce1399  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142ce139d  41ffc6               inc      r14d
0000000142ce13a0  410f28cd             movaps   xmm1, xmm13
0000000142ce13a4  4981c7b0010000       add      r15, 0x1b0
0000000142ce13ab  f30f58d0             addss    xmm2, xmm0
0000000142ce13af  410f28c1             movaps   xmm0, xmm9
0000000142ce13b3  0fc6d200             shufps   xmm2, xmm2, 0
0000000142ce13b7  0f54c2               andps    xmm0, xmm2
0000000142ce13ba  0fc2c801             cmpltps  xmm1, xmm0
0000000142ce13be  410f28c7             movaps   xmm0, xmm15
0000000142ce13c2  0f5ec2               divps    xmm0, xmm2
0000000142ce13c5  0f54c1               andps    xmm0, xmm1
0000000142ce13c8  0f550d31362a00       andnps   xmm1, xmmword ptr [rip + 0x2a3631]
0000000142ce13cf  0f56c1               orps     xmm0, xmm1
0000000142ce13d2  0f59f8               mulps    xmm7, xmm0
0000000142ce13d5  0f28c8               movaps   xmm1, xmm0
0000000142ce13d8  0f59cd               mulps    xmm1, xmm5
0000000142ce13db  0f59f0               mulps    xmm6, xmm0
0000000142ce13de  0f28e1               movaps   xmm4, xmm1
0000000142ce13e1  0f16e7               movlhps  xmm4, xmm7
0000000142ce13e4  0f543555373c00       andps    xmm6, xmmword ptr [rip + 0x3c3755]
0000000142ce13eb  0f28dc               movaps   xmm3, xmm4
0000000142ce13ee  0f12f9               movhlps  xmm7, xmm1
0000000142ce13f1  0f108ff0000000       movups   xmm1, xmmword ptr [rdi + 0xf0]
0000000142ce13f8  0f28d1               movaps   xmm2, xmm1
0000000142ce13fb  0fc6dec8             shufps   xmm3, xmm6, 0xc8
0000000142ce13ff  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000142ce1403  0f28c1               movaps   xmm0, xmm1
0000000142ce1406  0f119f00010000       movups   xmmword ptr [rdi + 0x100], xmm3
0000000142ce140d  0fc6c100             shufps   xmm0, xmm1, 0
0000000142ce1411  0fc6e6dd             shufps   xmm4, xmm6, 0xdd
0000000142ce1415  0f59d4               mulps    xmm2, xmm4
0000000142ce1418  0f11a710010000       movups   xmmword ptr [rdi + 0x110], xmm4
0000000142ce141f  0fc6fee8             shufps   xmm7, xmm6, 0xe8
0000000142ce1423  0f11bf20010000       movups   xmmword ptr [rdi + 0x120], xmm7
0000000142ce142a  0f59c3               mulps    xmm0, xmm3
0000000142ce142d  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142ce1431  0f59cf               mulps    xmm1, xmm7
0000000142ce1434  0f58d0               addps    xmm2, xmm0
0000000142ce1437  0f58d1               addps    xmm2, xmm1
0000000142ce143a  410f57d6             xorps    xmm2, xmm14
0000000142ce143e  0f119730010000       movups   xmmword ptr [rdi + 0x130], xmm2
0000000142ce1445  0fbf83fe000000       movsx    eax, word ptr [rbx + 0xfe]
0000000142ce144c  443bf0               cmp      r14d, eax
0000000142ce144f  0f8cdbfcffff         jl       0x142ce1130
0000000142ce1455  488b7c2438           mov      rdi, qword ptr [rsp + 0x38]
0000000142ce145a  458bd5               mov      r10d, r13d
0000000142ce145d  440f28bc2450020000   movaps   xmm15, xmmword ptr [rsp + 0x250]
0000000142ce1466  440f28b42460020000   movaps   xmm14, xmmword ptr [rsp + 0x260]
0000000142ce146f  440f28ac2470020000   movaps   xmm13, xmmword ptr [rsp + 0x270]
0000000142ce1478  440f28a42480020000   movaps   xmm12, xmmword ptr [rsp + 0x280]
0000000142ce1481  440f289c2490020000   movaps   xmm11, xmmword ptr [rsp + 0x290]
0000000142ce148a  440f289424a0020000   movaps   xmm10, xmmword ptr [rsp + 0x2a0]
0000000142ce1493  440f288c24b0020000   movaps   xmm9, xmmword ptr [rsp + 0x2b0]
0000000142ce149c  440f288424c0020000   movaps   xmm8, xmmword ptr [rsp + 0x2c0]
0000000142ce14a5  0f28bc24d0020000     movaps   xmm7, xmmword ptr [rsp + 0x2d0]
0000000142ce14ad  0f28b424e0020000     movaps   xmm6, xmmword ptr [rsp + 0x2e0]
0000000142ce14b5  66443bab00010000     cmp      r13w, word ptr [rbx + 0x100]
0000000142ce14bd  0f8d66010000         jge      0x142ce1629
0000000142ce14c3  4d8bcd               mov      r9, r13
0000000142ce14c6  498bd5               mov      rdx, r13
0000000142ce14c9  0f1f8000000000       nop      dword ptr [rax]
0000000142ce14d0  488b8ec0000000       mov      rcx, qword ptr [rsi + 0xc0]
0000000142ce14d7  0f2805e2967b00       movaps   xmm0, xmmword ptr [rip + 0x7b96e2]
0000000142ce14de  4c8b9bd0000000       mov      r11, qword ptr [rbx + 0xd0]
0000000142ce14e5  4c8b8388010000       mov      r8, qword ptr [rbx + 0x188]
0000000142ce14ec  410f110410           movups   xmmword ptr [r8 + rdx], xmm0
0000000142ce14f1  0f280dd8967b00       movaps   xmm1, xmmword ptr [rip + 0x7b96d8]
0000000142ce14f8  410f114c1010         movups   xmmword ptr [r8 + rdx + 0x10], xmm1
0000000142ce14fe  0f2805db967b00       movaps   xmm0, xmmword ptr [rip + 0x7b96db]
0000000142ce1505  410f11441020         movups   xmmword ptr [r8 + rdx + 0x20], xmm0
0000000142ce150b  0f2805ae967b00       movaps   xmm0, xmmword ptr [rip + 0x7b96ae]
0000000142ce1512  410f11441030         movups   xmmword ptr [r8 + rdx + 0x30], xmm0
0000000142ce1518  0f280db1967b00       movaps   xmm1, xmmword ptr [rip + 0x7b96b1]
0000000142ce151f  410f114c1040         movups   xmmword ptr [r8 + rdx + 0x40], xmm1
0000000142ce1525  0f2805b4967b00       movaps   xmm0, xmmword ptr [rip + 0x7b96b4]
0000000142ce152c  410f11441050         movups   xmmword ptr [r8 + rdx + 0x50], xmm0
0000000142ce1532  420f100409           movups   xmm0, xmmword ptr [rcx + r9]
0000000142ce1537  410f11441060         movups   xmmword ptr [r8 + rdx + 0x60], xmm0
0000000142ce153d  420f104c0910         movups   xmm1, xmmword ptr [rcx + r9 + 0x10]
0000000142ce1543  410f114c1070         movups   xmmword ptr [r8 + rdx + 0x70], xmm1
0000000142ce1549  428b440920           mov      eax, dword ptr [rcx + r9 + 0x20]
0000000142ce154e  4189841080000000     mov      dword ptr [r8 + rdx + 0x80], eax
0000000142ce1556  428b440924           mov      eax, dword ptr [rcx + r9 + 0x24]
0000000142ce155b  4189841084000000     mov      dword ptr [r8 + rdx + 0x84], eax
0000000142ce1563  4d85db               test     r11, r11
0000000142ce1566  7413                 je       0x142ce157b
0000000142ce1568  4a0fbf440928         movsx    rax, word ptr [rcx + r9 + 0x28]
0000000142ce156e  6683f8ff             cmp      ax, -1
0000000142ce1572  7407                 je       0x142ce157b
0000000142ce1574  410fb70c43           movzx    ecx, word ptr [r11 + rax*2]
0000000142ce1579  eb05                 jmp      0x142ce1580
0000000142ce157b  b9ffffffff           mov      ecx, 0xffffffff
0000000142ce1580  6641898c1088000000   mov      word ptr [r8 + rdx + 0x88], cx
0000000142ce1589  6683f9ff             cmp      cx, -1
0000000142ce158d  7433                 je       0x142ce15c2
0000000142ce158f  480fbfc1             movsx    rax, cx
0000000142ce1593  488d0c40             lea      rcx, [rax + rax*2]
0000000142ce1597  488b8360010000       mov      rax, qword ptr [rbx + 0x160]
0000000142ce159e  4803c9               add      rcx, rcx
0000000142ce15a1  0f1004c8             movups   xmm0, xmmword ptr [rax + rcx*8]
0000000142ce15a5  0f104cc810           movups   xmm1, xmmword ptr [rax + rcx*8 + 0x10]
0000000142ce15aa  0f1054c820           movups   xmm2, xmmword ptr [rax + rcx*8 + 0x20]
0000000142ce15af  410f110410           movups   xmmword ptr [r8 + rdx], xmm0
0000000142ce15b4  410f114c1010         movups   xmmword ptr [r8 + rdx + 0x10], xmm1
0000000142ce15ba  410f11541020         movups   xmmword ptr [r8 + rdx + 0x20], xmm2
0000000142ce15c0  eb26                 jmp      0x142ce15e8
0000000142ce15c2  0f2805f7957b00       movaps   xmm0, xmmword ptr [rip + 0x7b95f7]
0000000142ce15c9  410f110410           movups   xmmword ptr [r8 + rdx], xmm0
0000000142ce15ce  0f280dfb957b00       movaps   xmm1, xmmword ptr [rip + 0x7b95fb]
0000000142ce15d5  410f114c1010         movups   xmmword ptr [r8 + rdx + 0x10], xmm1
0000000142ce15db  0f2805fe957b00       movaps   xmm0, xmmword ptr [rip + 0x7b95fe]
0000000142ce15e2  410f11441020         movups   xmmword ptr [r8 + rdx + 0x20], xmm0
0000000142ce15e8  410f100410           movups   xmm0, xmmword ptr [r8 + rdx]
0000000142ce15ed  41ffc2               inc      r10d
0000000142ce15f0  4983c130             add      r9, 0x30
0000000142ce15f4  410f104c1010         movups   xmm1, xmmword ptr [r8 + rdx + 0x10]
0000000142ce15fa  410f11441030         movups   xmmword ptr [r8 + rdx + 0x30], xmm0
0000000142ce1600  410f10441020         movups   xmm0, xmmword ptr [r8 + rdx + 0x20]
0000000142ce1606  410f114c1040         movups   xmmword ptr [r8 + rdx + 0x40], xmm1
0000000142ce160c  410f11441050         movups   xmmword ptr [r8 + rdx + 0x50], xmm0
0000000142ce1612  0fbf8300010000       movsx    eax, word ptr [rbx + 0x100]
0000000142ce1619  4881c290000000       add      rdx, 0x90
0000000142ce1620  443bd0               cmp      r10d, eax
0000000142ce1623  0f8ca7feffff         jl       0x142ce14d0
0000000142ce1629  4c89ab40020000       mov      qword ptr [rbx + 0x240], r13
0000000142ce1630  488d5740             lea      rdx, [rdi + 0x40]
0000000142ce1634  4c89ab48020000       mov      qword ptr [rbx + 0x248], r13
0000000142ce163b  488bcb               mov      rcx, rbx
0000000142ce163e  4c89ab50020000       mov      qword ptr [rbx + 0x250], r13
0000000142ce1645  4c89ab58020000       mov      qword ptr [rbx + 0x258], r13
0000000142ce164c  c783400300008988883c mov      dword ptr [rbx + 0x340], 0x3c888889
0000000142ce1656  48c7834403000000007042 mov      qword ptr [rbx + 0x344], 0x42700000
0000000142ce1661  0f280598332a00       movaps   xmm0, xmmword ptr [rip + 0x2a3398]
0000000142ce1668  0f118330030000       movups   xmmword ptr [rbx + 0x330], xmm0
0000000142ce166f  e8fc310000           call     0x142ce4870
0000000142ce1674  458be5               mov      r12d, r13d
0000000142ce1677  4489ab4c030000       mov      dword ptr [rbx + 0x34c], r13d
0000000142ce167e  66443babf0000000     cmp      r13w, word ptr [rbx + 0xf0]
0000000142ce1686  0f8d9d010000         jge      0x142ce1829
0000000142ce168c  4c8baba8000000       mov      r13, qword ptr [rbx + 0xa8]
0000000142ce1693  450fb74d00           movzx    r9d, word ptr [r13]
0000000142ce1698  410fb77502           movzx    esi, word ptr [r13 + 2]
0000000142ce169d  4c3bce               cmp      r9, rsi
0000000142ce16a0  0f8369010000         jae      0x142ce180f
0000000142ce16a6  440fb783e4000000     movzx    r8d, word ptr [rbx + 0xe4]
0000000142ce16ae  8bc6                 mov      eax, esi
0000000142ce16b0  488b7b78             mov      rdi, qword ptr [rbx + 0x78]
0000000142ce16b4  492bc1               sub      rax, r9
0000000142ce16b7  4883f804             cmp      rax, 4
0000000142ce16bb  0f8c0e010000         jl       0x142ce17cf
0000000142ce16c1  448bd6               mov      r10d, esi
0000000142ce16c4  488d5704             lea      rdx, [rdi + 4]
0000000142ce16c8  4d2bd1               sub      r10, r9
0000000142ce16cb  4a8d148a             lea      rdx, [rdx + r9*4]
0000000142ce16cf  4983ea04             sub      r10, 4
0000000142ce16d3  41bf04000000         mov      r15d, 4
0000000142ce16d9  41be08000000         mov      r14d, 8
0000000142ce16df  49c1ea02             shr      r10, 2
0000000142ce16e3  49c7c3fcffffff       mov      r11, 0xfffffffffffffffc
0000000142ce16ea  4c2bff               sub      r15, rdi
0000000142ce16ed  4c2bf7               sub      r14, rdi
0000000142ce16f0  4c2bdf               sub      r11, rdi
0000000142ce16f3  49ffc2               inc      r10
0000000142ce16f6  4f8d0c91             lea      r9, [r9 + r10*4]
0000000142ce16fa  660f1f440000         nop      word ptr [rax + rax]
0000000142ce1700  66443942fc           cmp      word ptr [rdx - 4], r8w
0000000142ce1705  7d28                 jge      0x142ce172f
0000000142ce1707  66443942fe           cmp      word ptr [rdx - 2], r8w
0000000142ce170c  7d21                 jge      0x142ce172f
0000000142ce170e  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
0000000142ce1715  4a8d0c1a             lea      rcx, [rdx + r11]
0000000142ce1719  f30f100401           movss    xmm0, dword ptr [rcx + rax]
0000000142ce171e  0f2f834c030000       comiss   xmm0, dword ptr [rbx + 0x34c]
0000000142ce1725  7608                 jbe      0x142ce172f
0000000142ce1727  f30f11834c030000     movss    dword ptr [rbx + 0x34c], xmm0
0000000142ce172f  66443902             cmp      word ptr [rdx], r8w
0000000142ce1733  7d29                 jge      0x142ce175e
0000000142ce1735  6644394202           cmp      word ptr [rdx + 2], r8w
0000000142ce173a  7d22                 jge      0x142ce175e
0000000142ce173c  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
0000000142ce1743  4a8d0c1a             lea      rcx, [rdx + r11]
0000000142ce1747  f30f10440104         movss    xmm0, dword ptr [rcx + rax + 4]
0000000142ce174d  0f2f834c030000       comiss   xmm0, dword ptr [rbx + 0x34c]
0000000142ce1754  7608                 jbe      0x142ce175e
0000000142ce1756  f30f11834c030000     movss    dword ptr [rbx + 0x34c], xmm0
0000000142ce175e  6644394204           cmp      word ptr [rdx + 4], r8w
0000000142ce1763  7d28                 jge      0x142ce178d
0000000142ce1765  6644394206           cmp      word ptr [rdx + 6], r8w
0000000142ce176a  7d21                 jge      0x142ce178d
0000000142ce176c  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
0000000142ce1773  4a8d0c3a             lea      rcx, [rdx + r15]
0000000142ce1777  f30f100401           movss    xmm0, dword ptr [rcx + rax]
0000000142ce177c  0f2f834c030000       comiss   xmm0, dword ptr [rbx + 0x34c]
0000000142ce1783  7608                 jbe      0x142ce178d
0000000142ce1785  f30f11834c030000     movss    dword ptr [rbx + 0x34c], xmm0
0000000142ce178d  6644394208           cmp      word ptr [rdx + 8], r8w
0000000142ce1792  7d28                 jge      0x142ce17bc
0000000142ce1794  664439420a           cmp      word ptr [rdx + 0xa], r8w
0000000142ce1799  7d21                 jge      0x142ce17bc
0000000142ce179b  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
0000000142ce17a2  4a8d0c32             lea      rcx, [rdx + r14]
0000000142ce17a6  f30f100401           movss    xmm0, dword ptr [rcx + rax]
0000000142ce17ab  0f2f834c030000       comiss   xmm0, dword ptr [rbx + 0x34c]
0000000142ce17b2  7608                 jbe      0x142ce17bc
0000000142ce17b4  f30f11834c030000     movss    dword ptr [rbx + 0x34c], xmm0
0000000142ce17bc  4883c210             add      rdx, 0x10
0000000142ce17c0  4983ea01             sub      r10, 1
0000000142ce17c4  0f8536ffffff         jne      0x142ce1700
0000000142ce17ca  4c3bce               cmp      r9, rsi
0000000142ce17cd  7d40                 jge      0x142ce180f
0000000142ce17cf  4a8d148f             lea      rdx, [rdi + r9*4]
0000000142ce17d3  66443902             cmp      word ptr [rdx], r8w
0000000142ce17d7  7d2a                 jge      0x142ce1803
0000000142ce17d9  6644394202           cmp      word ptr [rdx + 2], r8w
0000000142ce17de  7d23                 jge      0x142ce1803
0000000142ce17e0  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
0000000142ce17e7  488bca               mov      rcx, rdx
0000000142ce17ea  482bcf               sub      rcx, rdi
0000000142ce17ed  f30f100401           movss    xmm0, dword ptr [rcx + rax]
0000000142ce17f2  0f2f834c030000       comiss   xmm0, dword ptr [rbx + 0x34c]
0000000142ce17f9  7608                 jbe      0x142ce1803
0000000142ce17fb  f30f11834c030000     movss    dword ptr [rbx + 0x34c], xmm0
0000000142ce1803  49ffc1               inc      r9
0000000142ce1806  4883c204             add      rdx, 4
0000000142ce180a  4c3bce               cmp      r9, rsi
0000000142ce180d  7cc4                 jl       0x142ce17d3
0000000142ce180f  0fbf83f0000000       movsx    eax, word ptr [rbx + 0xf0]
0000000142ce1816  41ffc4               inc      r12d
0000000142ce1819  4983c504             add      r13, 4
0000000142ce181d  443be0               cmp      r12d, eax
0000000142ce1820  0f8c6dfeffff         jl       0x142ce1693
0000000142ce1826  4533ed               xor      r13d, r13d
0000000142ce1829  458be5               mov      r12d, r13d
0000000142ce182c  66443babf2000000     cmp      r13w, word ptr [rbx + 0xf2]
0000000142ce1834  0f8d97010000         jge      0x142ce19d1
0000000142ce183a  4c8babb0000000       mov      r13, qword ptr [rbx + 0xb0]
0000000142ce1841  450fb74d00           movzx    r9d, word ptr [r13]
0000000142ce1846  410fb77502           movzx    esi, word ptr [r13 + 2]
0000000142ce184b  4c3bce               cmp      r9, rsi
0000000142ce184e  0f8363010000         jae      0x142ce19b7
0000000142ce1854  440fb783e4000000     movzx    r8d, word ptr [rbx + 0xe4]
0000000142ce185c  8bc6                 mov      eax, esi
0000000142ce185e  488b7b78             mov      rdi, qword ptr [rbx + 0x78]
0000000142ce1862  492bc1               sub      rax, r9
0000000142ce1865  4883f804             cmp      rax, 4
0000000142ce1869  0f8c08010000         jl       0x142ce1977
0000000142ce186f  448bd6               mov      r10d, esi
0000000142ce1872  488d5704             lea      rdx, [rdi + 4]
0000000142ce1876  4d2bd1               sub      r10, r9
0000000142ce1879  4a8d148a             lea      rdx, [rdx + r9*4]
0000000142ce187d  4983ea04             sub      r10, 4
0000000142ce1881  41bf04000000         mov      r15d, 4
0000000142ce1887  41be08000000         mov      r14d, 8
0000000142ce188d  49c1ea02             shr      r10, 2
0000000142ce1891  49c7c3fcffffff       mov      r11, 0xfffffffffffffffc
0000000142ce1898  4c2bff               sub      r15, rdi
0000000142ce189b  4c2bf7               sub      r14, rdi
0000000142ce189e  4c2bdf               sub      r11, rdi
0000000142ce18a1  49ffc2               inc      r10
0000000142ce18a4  4f8d0c91             lea      r9, [r9 + r10*4]
0000000142ce18a8  66443942fc           cmp      word ptr [rdx - 4], r8w
0000000142ce18ad  7d28                 jge      0x142ce18d7
0000000142ce18af  66443942fe           cmp      word ptr [rdx - 2], r8w
0000000142ce18b4  7d21                 jge      0x142ce18d7
0000000142ce18b6  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
0000000142ce18bd  4a8d0c1a             lea      rcx, [rdx + r11]
0000000142ce18c1  f30f100401           movss    xmm0, dword ptr [rcx + rax]
0000000142ce18c6  0f2f834c030000       comiss   xmm0, dword ptr [rbx + 0x34c]
0000000142ce18cd  7608                 jbe      0x142ce18d7
0000000142ce18cf  f30f11834c030000     movss    dword ptr [rbx + 0x34c], xmm0
0000000142ce18d7  66443902             cmp      word ptr [rdx], r8w
0000000142ce18db  7d29                 jge      0x142ce1906
0000000142ce18dd  6644394202           cmp      word ptr [rdx + 2], r8w
0000000142ce18e2  7d22                 jge      0x142ce1906
0000000142ce18e4  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
0000000142ce18eb  4a8d0c1a             lea      rcx, [rdx + r11]
0000000142ce18ef  f30f10440104         movss    xmm0, dword ptr [rcx + rax + 4]
0000000142ce18f5  0f2f834c030000       comiss   xmm0, dword ptr [rbx + 0x34c]
0000000142ce18fc  7608                 jbe      0x142ce1906
0000000142ce18fe  f30f11834c030000     movss    dword ptr [rbx + 0x34c], xmm0
0000000142ce1906  6644394204           cmp      word ptr [rdx + 4], r8w
0000000142ce190b  7d28                 jge      0x142ce1935
0000000142ce190d  6644394206           cmp      word ptr [rdx + 6], r8w
0000000142ce1912  7d21                 jge      0x142ce1935
0000000142ce1914  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
0000000142ce191b  4a8d0c3a             lea      rcx, [rdx + r15]
0000000142ce191f  f30f100401           movss    xmm0, dword ptr [rcx + rax]
0000000142ce1924  0f2f834c030000       comiss   xmm0, dword ptr [rbx + 0x34c]
0000000142ce192b  7608                 jbe      0x142ce1935
0000000142ce192d  f30f11834c030000     movss    dword ptr [rbx + 0x34c], xmm0
0000000142ce1935  6644394208           cmp      word ptr [rdx + 8], r8w
0000000142ce193a  7d28                 jge      0x142ce1964
0000000142ce193c  664439420a           cmp      word ptr [rdx + 0xa], r8w
0000000142ce1941  7d21                 jge      0x142ce1964
0000000142ce1943  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
0000000142ce194a  4a8d0c32             lea      rcx, [rdx + r14]
0000000142ce194e  f30f100401           movss    xmm0, dword ptr [rcx + rax]
0000000142ce1953  0f2f834c030000       comiss   xmm0, dword ptr [rbx + 0x34c]
0000000142ce195a  7608                 jbe      0x142ce1964
0000000142ce195c  f30f11834c030000     movss    dword ptr [rbx + 0x34c], xmm0
0000000142ce1964  4883c210             add      rdx, 0x10
0000000142ce1968  4983ea01             sub      r10, 1
0000000142ce196c  0f8536ffffff         jne      0x142ce18a8
0000000142ce1972  4c3bce               cmp      r9, rsi
0000000142ce1975  7d40                 jge      0x142ce19b7
0000000142ce1977  4a8d148f             lea      rdx, [rdi + r9*4]
0000000142ce197b  66443902             cmp      word ptr [rdx], r8w
0000000142ce197f  7d2a                 jge      0x142ce19ab
0000000142ce1981  6644394202           cmp      word ptr [rdx + 2], r8w
0000000142ce1986  7d23                 jge      0x142ce19ab
0000000142ce1988  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
0000000142ce198f  488bca               mov      rcx, rdx
0000000142ce1992  482bcf               sub      rcx, rdi
0000000142ce1995  f30f100401           movss    xmm0, dword ptr [rcx + rax]
0000000142ce199a  0f2f834c030000       comiss   xmm0, dword ptr [rbx + 0x34c]
0000000142ce19a1  7608                 jbe      0x142ce19ab
0000000142ce19a3  f30f11834c030000     movss    dword ptr [rbx + 0x34c], xmm0
0000000142ce19ab  49ffc1               inc      r9
0000000142ce19ae  4883c204             add      rdx, 4
0000000142ce19b2  4c3bce               cmp      r9, rsi
0000000142ce19b5  7cc4                 jl       0x142ce197b
0000000142ce19b7  0fbf83f2000000       movsx    eax, word ptr [rbx + 0xf2]
0000000142ce19be  41ffc4               inc      r12d
0000000142ce19c1  4983c504             add      r13, 4
0000000142ce19c5  443be0               cmp      r12d, eax
0000000142ce19c8  0f8c73feffff         jl       0x142ce1841
0000000142ce19ce  4533ed               xor      r13d, r13d
0000000142ce19d1  c783500300000000803f mov      dword ptr [rbx + 0x350], 0x3f800000
0000000142ce19db  488d542440           lea      rdx, [rsp + 0x40]
0000000142ce19e0  c6835403000000       mov      byte ptr [rbx + 0x354], 0
0000000142ce19e7  488bcb               mov      rcx, rbx
0000000142ce19ea  48c7830003000000000000 mov      qword ptr [rbx + 0x300], 0
0000000142ce19f5  48c7830803000000000000 mov      qword ptr [rbx + 0x308], 0
0000000142ce1a00  48c7831003000000000000 mov      qword ptr [rbx + 0x310], 0
0000000142ce1a0b  48c7831803000000000000 mov      qword ptr [rbx + 0x318], 0
0000000142ce1a16  48c7832003000000000000 mov      qword ptr [rbx + 0x320], 0
0000000142ce1a21  4489ab28030000       mov      dword ptr [rbx + 0x328], r13d
0000000142ce1a28  0f2805d12f2a00       movaps   xmm0, xmmword ptr [rip + 0x2a2fd1]
0000000142ce1a2f  0f29442440           movaps   xmmword ptr [rsp + 0x40], xmm0
0000000142ce1a34  e8678d0000           call     0x142cea7a0
0000000142ce1a39  488b9c2440030000     mov      rbx, qword ptr [rsp + 0x340]
0000000142ce1a41  4881c4f0020000       add      rsp, 0x2f0
0000000142ce1a48  415f                 pop      r15
0000000142ce1a4a  415e                 pop      r14
0000000142ce1a4c  415d                 pop      r13
0000000142ce1a4e  415c                 pop      r12
0000000142ce1a50  5f                   pop      rdi
0000000142ce1a51  5e                   pop      rsi
0000000142ce1a52  5d                   pop      rbp
0000000142ce1a53  c3                   ret      
