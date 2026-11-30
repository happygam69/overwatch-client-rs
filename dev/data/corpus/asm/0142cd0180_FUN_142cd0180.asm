; 0x142cd0180..0x142cd0537 linear .pdata disassembly
0000000142cd0180  4c89442418           mov      qword ptr [rsp + 0x18], r8
0000000142cd0185  55                   push     rbp
0000000142cd0186  56                   push     rsi
0000000142cd0187  4154                 push     r12
0000000142cd0189  4156                 push     r14
0000000142cd018b  4157                 push     r15
0000000142cd018d  4881ecc0000000       sub      rsp, 0xc0
0000000142cd0194  f30f100d48a92a00     movss    xmm1, dword ptr [rip + 0x2aa948]
0000000142cd019c  4c8bf1               mov      r14, rcx
0000000142cd019f  f30f5e4908           divss    xmm1, dword ptr [rcx + 8]
0000000142cd01a4  4d8bd0               mov      r10, r8
0000000142cd01a7  488bea               mov      rbp, rdx
0000000142cd01aa  410f1020             movups   xmm4, xmmword ptr [r8]
0000000142cd01ae  410f105810           movups   xmm3, xmmword ptr [r8 + 0x10]
0000000142cd01b3  0f28c4               movaps   xmm0, xmm4
0000000142cd01b6  0f28d1               movaps   xmm2, xmm1
0000000142cd01b9  0fc6c455             shufps   xmm0, xmm4, 0x55
0000000142cd01bd  f30f59d0             mulss    xmm2, xmm0
0000000142cd01c1  f30f2cca             cvttss2si ecx, xmm2
0000000142cd01c5  81f900000080         cmp      ecx, 0x80000000
0000000142cd01cb  741e                 je       0x142cd01eb
0000000142cd01cd  660f6ec1             movd     xmm0, ecx
0000000142cd01d1  0f5bc0               cvtdq2ps xmm0, xmm0
0000000142cd01d4  0f2ec2               ucomiss  xmm0, xmm2
0000000142cd01d7  7412                 je       0x142cd01eb
0000000142cd01d9  0f14d2               unpcklps xmm2, xmm2
0000000142cd01dc  0f50c2               movmskps eax, xmm2
0000000142cd01df  83e001               and      eax, 1
0000000142cd01e2  2bc8                 sub      ecx, eax
0000000142cd01e4  660f6ed1             movd     xmm2, ecx
0000000142cd01e8  0f5bd2               cvtdq2ps xmm2, xmm2
0000000142cd01eb  f3440f2ce2           cvttss2si r12d, xmm2
0000000142cd01f0  0f28d1               movaps   xmm2, xmm1
0000000142cd01f3  f30f59d3             mulss    xmm2, xmm3
0000000142cd01f7  f30f2cca             cvttss2si ecx, xmm2
0000000142cd01fb  81f900000080         cmp      ecx, 0x80000000
0000000142cd0201  741e                 je       0x142cd0221
0000000142cd0203  660f6ec1             movd     xmm0, ecx
0000000142cd0207  0f5bc0               cvtdq2ps xmm0, xmm0
0000000142cd020a  0f2ec2               ucomiss  xmm0, xmm2
0000000142cd020d  7412                 je       0x142cd0221
0000000142cd020f  0f14d2               unpcklps xmm2, xmm2
0000000142cd0212  0f50c2               movmskps eax, xmm2
0000000142cd0215  83e001               and      eax, 1
0000000142cd0218  2bc8                 sub      ecx, eax
0000000142cd021a  660f6ed1             movd     xmm2, ecx
0000000142cd021e  0f5bd2               cvtdq2ps xmm2, xmm2
0000000142cd0221  f30f2cd2             cvttss2si edx, xmm2
0000000142cd0225  0f28d1               movaps   xmm2, xmm1
0000000142cd0228  0fc6db55             shufps   xmm3, xmm3, 0x55
0000000142cd022c  f30f59d3             mulss    xmm2, xmm3
0000000142cd0230  89942408010000       mov      dword ptr [rsp + 0x108], edx
0000000142cd0237  f30f2cca             cvttss2si ecx, xmm2
0000000142cd023b  81f900000080         cmp      ecx, 0x80000000
0000000142cd0241  741e                 je       0x142cd0261
0000000142cd0243  660f6ec1             movd     xmm0, ecx
0000000142cd0247  0f5bc0               cvtdq2ps xmm0, xmm0
0000000142cd024a  0f2ec2               ucomiss  xmm0, xmm2
0000000142cd024d  7412                 je       0x142cd0261
0000000142cd024f  0f14d2               unpcklps xmm2, xmm2
0000000142cd0252  0f50c2               movmskps eax, xmm2
0000000142cd0255  83e001               and      eax, 1
0000000142cd0258  2bc8                 sub      ecx, eax
0000000142cd025a  660f6ed1             movd     xmm2, ecx
0000000142cd025e  0f5bd2               cvtdq2ps xmm2, xmm2
0000000142cd0261  f30f59cc             mulss    xmm1, xmm4
0000000142cd0265  f3440f2cfa           cvttss2si r15d, xmm2
0000000142cd026a  f30f2cc9             cvttss2si ecx, xmm1
0000000142cd026e  81f900000080         cmp      ecx, 0x80000000
0000000142cd0274  741e                 je       0x142cd0294
0000000142cd0276  660f6ec1             movd     xmm0, ecx
0000000142cd027a  0f5bc0               cvtdq2ps xmm0, xmm0
0000000142cd027d  0f2ec1               ucomiss  xmm0, xmm1
0000000142cd0280  7412                 je       0x142cd0294
0000000142cd0282  0f14c9               unpcklps xmm1, xmm1
0000000142cd0285  0f50c1               movmskps eax, xmm1
0000000142cd0288  83e001               and      eax, 1
0000000142cd028b  2bc8                 sub      ecx, eax
0000000142cd028d  660f6ec9             movd     xmm1, ecx
0000000142cd0291  0f5bc9               cvtdq2ps xmm1, xmm1
0000000142cd0294  f30f2cf1             cvttss2si esi, xmm1
0000000142cd0298  3bf2                 cmp      esi, edx
0000000142cd029a  0f8f87020000         jg       0x142cd0527
0000000142cd02a0  48899c24f8000000     mov      qword ptr [rsp + 0xf8], rbx
0000000142cd02a8  4889bc24b8000000     mov      qword ptr [rsp + 0xb8], rdi
0000000142cd02b0  4c89ac24b0000000     mov      qword ptr [rsp + 0xb0], r13
0000000142cd02b8  0f29b424a0000000     movaps   xmmword ptr [rsp + 0xa0], xmm6
0000000142cd02c0  0f29bc2490000000     movaps   xmmword ptr [rsp + 0x90], xmm7
0000000142cd02c8  440f29842480000000   movaps   xmmword ptr [rsp + 0x80], xmm8
0000000142cd02d1  440f294c2470         movaps   xmmword ptr [rsp + 0x70], xmm9
0000000142cd02d7  440f29542460         movaps   xmmword ptr [rsp + 0x60], xmm10
0000000142cd02dd  0f1f00               nop      dword ptr [rax]
0000000142cd02e0  85f6                 test     esi, esi
0000000142cd02e2  0f88f8010000         js       0x142cd04e0
0000000142cd02e8  418b06               mov      eax, dword ptr [r14]
0000000142cd02eb  83e802               sub      eax, 2
0000000142cd02ee  3bc6                 cmp      eax, esi
0000000142cd02f0  0f8cea010000         jl       0x142cd04e0
0000000142cd02f6  418b4604             mov      eax, dword ptr [r14 + 4]
0000000142cd02fa  448d6e01             lea      r13d, [rsi + 1]
0000000142cd02fe  418bdc               mov      ebx, r12d
0000000142cd0301  8d0445feffffff       lea      eax, [rax*2 - 2]
0000000142cd0308  0fafc6               imul     eax, esi
0000000142cd030b  453be7               cmp      r12d, r15d
0000000142cd030e  0f8fcc010000         jg       0x142cd04e0
0000000142cd0314  428d3c60             lea      edi, [rax + r12*2]
0000000142cd0318  85db                 test     ebx, ebx
0000000142cd031a  0f88ab010000         js       0x142cd04cb
0000000142cd0320  458b4604             mov      r8d, dword ptr [r14 + 4]
0000000142cd0324  418d40fe             lea      eax, [r8 - 2]
0000000142cd0328  3bc3                 cmp      eax, ebx
0000000142cd032a  0f8c9b010000         jl       0x142cd04cb
0000000142cd0330  4d8b4e38             mov      r9, qword ptr [r14 + 0x38]
0000000142cd0334  418bc8               mov      ecx, r8d
0000000142cd0337  0fafce               imul     ecx, esi
0000000142cd033a  8d0419               lea      eax, [rcx + rbx]
0000000142cd033d  4863d0               movsxd   rdx, eax
0000000142cd0340  41807cd10704         cmp      byte ptr [r9 + rdx*8 + 7], 4
0000000142cd0346  0f847f010000         je       0x142cd04cb
0000000142cd034c  f3450f105608         movss    xmm10, dword ptr [r14 + 8]
0000000142cd0352  450f57c0             xorps    xmm8, xmm8
0000000142cd0356  f3410f102cd1         movss    xmm5, dword ptr [r9 + rdx*8]
0000000142cd035c  410f28d2             movaps   xmm2, xmm10
0000000142cd0360  450fafc5             imul     r8d, r13d
0000000142cd0364  8d5301               lea      edx, [rbx + 1]
0000000142cd0367  8d040a               lea      eax, [rdx + rcx]
0000000142cd036a  c744242c00000000     mov      dword ptr [rsp + 0x2c], 0
0000000142cd0372  440f284c2420         movaps   xmm9, xmmword ptr [rsp + 0x20]
0000000142cd0378  0f57f6               xorps    xmm6, xmm6
0000000142cd037b  4863c8               movsxd   rcx, eax
0000000142cd037e  c744243c00000000     mov      dword ptr [rsp + 0x3c], 0
0000000142cd0386  0f28642430           movaps   xmm4, xmmword ptr [rsp + 0x30]
0000000142cd038b  c744244c00000000     mov      dword ptr [rsp + 0x4c], 0
0000000142cd0393  f3410f103cc9         movss    xmm7, dword ptr [r9 + rcx*8]
0000000142cd0399  0f285c2440           movaps   xmm3, xmmword ptr [rsp + 0x40]
0000000142cd039e  418d0418             lea      eax, [r8 + rbx]
0000000142cd03a2  4863c8               movsxd   rcx, eax
0000000142cd03a5  428d0402             lea      eax, [rdx + r8]
0000000142cd03a9  c744245c00000000     mov      dword ptr [rsp + 0x5c], 0
0000000142cd03b1  f3440f2ac6           cvtsi2ss xmm8, esi
0000000142cd03b6  f3410f1004c9         movss    xmm0, dword ptr [r9 + rcx*8]
0000000142cd03bc  f3450f59c2           mulss    xmm8, xmm10
0000000142cd03c1  4863c8               movsxd   rcx, eax
0000000142cd03c4  f30f2af3             cvtsi2ss xmm6, ebx
0000000142cd03c8  f3410f100cc9         movss    xmm1, dword ptr [r9 + rcx*8]
0000000142cd03ce  f3410f58d0           addss    xmm2, xmm8
0000000142cd03d3  f3410f10d8           movss    xmm3, xmm8
0000000142cd03d8  f3410f59f2           mulss    xmm6, xmm10
0000000142cd03dd  0fc6dbe1             shufps   xmm3, xmm3, 0xe1
0000000142cd03e1  f3440f10ca           movss    xmm9, xmm2
0000000142cd03e6  f3440f58d6           addss    xmm10, xmm6
0000000142cd03eb  f30f10e2             movss    xmm4, xmm2
0000000142cd03ef  450fc6c9e1           shufps   xmm9, xmm9, 0xe1
0000000142cd03f4  0f28542450           movaps   xmm2, xmmword ptr [rsp + 0x50]
0000000142cd03f9  f30f10de             movss    xmm3, xmm6
0000000142cd03fd  f3410f10d0           movss    xmm2, xmm8
0000000142cd0402  0fc6dbc6             shufps   xmm3, xmm3, 0xc6
0000000142cd0406  0fc6d2e1             shufps   xmm2, xmm2, 0xe1
0000000142cd040a  f3440f10ce           movss    xmm9, xmm6
0000000142cd040f  0fc6e4e1             shufps   xmm4, xmm4, 0xe1
0000000142cd0413  f30f10dd             movss    xmm3, xmm5
0000000142cd0417  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142cd041b  f3410f10d2           movss    xmm2, xmm10
0000000142cd0420  450fc6c9c6           shufps   xmm9, xmm9, 0xc6
0000000142cd0425  f3410f10e2           movss    xmm4, xmm10
0000000142cd042a  f3440f10c8           movss    xmm9, xmm0
0000000142cd042f  0f295c2440           movaps   xmmword ptr [rsp + 0x40], xmm3
0000000142cd0434  450fc6c9c9           shufps   xmm9, xmm9, 0xc9
0000000142cd0439  0fc6d2c6             shufps   xmm2, xmm2, 0xc6
0000000142cd043d  410f28c1             movaps   xmm0, xmm9
0000000142cd0441  0fc6e4c6             shufps   xmm4, xmm4, 0xc6
0000000142cd0445  f30f10d7             movss    xmm2, xmm7
0000000142cd0449  f30f10e1             movss    xmm4, xmm1
0000000142cd044d  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000142cd0451  0f28cb               movaps   xmm1, xmm3
0000000142cd0454  0fc6e4c9             shufps   xmm4, xmm4, 0xc9
0000000142cd0458  0f5dc4               minps    xmm0, xmm4
0000000142cd045b  0f5fda               maxps    xmm3, xmm2
0000000142cd045e  440f294c2420         movaps   xmmword ptr [rsp + 0x20], xmm9
0000000142cd0464  0f5dca               minps    xmm1, xmm2
0000000142cd0467  440f5fcc             maxps    xmm9, xmm4
0000000142cd046b  0f5dc8               minps    xmm1, xmm0
0000000142cd046e  410f104210           movups   xmm0, xmmword ptr [r10 + 0x10]
0000000142cd0473  410f5fd9             maxps    xmm3, xmm9
0000000142cd0477  0f5cc1               subps    xmm0, xmm1
0000000142cd047a  0f29642430           movaps   xmmword ptr [rsp + 0x30], xmm4
0000000142cd047f  410f5c1a             subps    xmm3, xmmword ptr [r10]
0000000142cd0483  0f29542450           movaps   xmmword ptr [rsp + 0x50], xmm2
0000000142cd0488  0f56c3               orps     xmm0, xmm3
0000000142cd048b  0f50c0               movmskps eax, xmm0
0000000142cd048e  a807                 test     al, 7
0000000142cd0490  7539                 jne      0x142cd04cb
0000000142cd0492  488d9424f0000000     lea      rdx, [rsp + 0xf0]
0000000142cd049a  89bc24f0000000       mov      dword ptr [rsp + 0xf0], edi
0000000142cd04a1  488bcd               mov      rcx, rbp
0000000142cd04a4  e817fcffff           call     0x142cd00c0
0000000142cd04a9  8d4701               lea      eax, [rdi + 1]
0000000142cd04ac  488bcd               mov      rcx, rbp
0000000142cd04af  488d9424f0000000     lea      rdx, [rsp + 0xf0]
0000000142cd04b7  898424f0000000       mov      dword ptr [rsp + 0xf0], eax
0000000142cd04be  e8fdfbffff           call     0x142cd00c0
0000000142cd04c3  4c8b942400010000     mov      r10, qword ptr [rsp + 0x100]
0000000142cd04cb  ffc3                 inc      ebx
0000000142cd04cd  83c702               add      edi, 2
0000000142cd04d0  413bdf               cmp      ebx, r15d
0000000142cd04d3  0f8e3ffeffff         jle      0x142cd0318
0000000142cd04d9  8b942408010000       mov      edx, dword ptr [rsp + 0x108]
0000000142cd04e0  ffc6                 inc      esi
0000000142cd04e2  3bf2                 cmp      esi, edx
0000000142cd04e4  0f8ef6fdffff         jle      0x142cd02e0
0000000142cd04ea  440f28542460         movaps   xmm10, xmmword ptr [rsp + 0x60]
0000000142cd04f0  440f284c2470         movaps   xmm9, xmmword ptr [rsp + 0x70]
0000000142cd04f6  440f28842480000000   movaps   xmm8, xmmword ptr [rsp + 0x80]
0000000142cd04ff  0f28bc2490000000     movaps   xmm7, xmmword ptr [rsp + 0x90]
0000000142cd0507  0f28b424a0000000     movaps   xmm6, xmmword ptr [rsp + 0xa0]
0000000142cd050f  4c8bac24b0000000     mov      r13, qword ptr [rsp + 0xb0]
0000000142cd0517  488bbc24b8000000     mov      rdi, qword ptr [rsp + 0xb8]
0000000142cd051f  488b9c24f8000000     mov      rbx, qword ptr [rsp + 0xf8]
0000000142cd0527  4881c4c0000000       add      rsp, 0xc0
0000000142cd052e  415f                 pop      r15
0000000142cd0530  415e                 pop      r14
0000000142cd0532  415c                 pop      r12
0000000142cd0534  5e                   pop      rsi
0000000142cd0535  5d                   pop      rbp
0000000142cd0536  c3                   ret      
