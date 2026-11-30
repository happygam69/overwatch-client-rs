; 0x142ccf540..0x142ccf81d linear .pdata disassembly
0000000142ccf540  488bc4               mov      rax, rsp
0000000142ccf543  48895808             mov      qword ptr [rax + 8], rbx
0000000142ccf547  48896810             mov      qword ptr [rax + 0x10], rbp
0000000142ccf54b  48897018             mov      qword ptr [rax + 0x18], rsi
0000000142ccf54f  57                   push     rdi
0000000142ccf550  4156                 push     r14
0000000142ccf552  4157                 push     r15
0000000142ccf554  4881ecb0000000       sub      rsp, 0xb0
0000000142ccf55b  448b5104             mov      r10d, dword ptr [rcx + 4]
0000000142ccf55f  488bf1               mov      rsi, rcx
0000000142ccf562  0f2970d8             movaps   xmmword ptr [rax - 0x28], xmm6
0000000142ccf566  488bfa               mov      rdi, rdx
0000000142ccf569  0f2978c8             movaps   xmmword ptr [rax - 0x38], xmm7
0000000142ccf56d  418be8               mov      ebp, r8d
0000000142ccf570  440f2940b8           movaps   xmmword ptr [rax - 0x48], xmm8
0000000142ccf575  418bd8               mov      ebx, r8d
0000000142ccf578  4c8b5e38             mov      r11, qword ptr [rsi + 0x38]
0000000142ccf57c  458d4aff             lea      r9d, [r10 - 1]
0000000142ccf580  f30f104608           movss    xmm0, dword ptr [rsi + 8]
0000000142ccf585  440f2948a8           movaps   xmmword ptr [rax - 0x58], xmm9
0000000142ccf58a  440f295098           movaps   xmmword ptr [rax - 0x68], xmm10
0000000142ccf58f  440f295888           movaps   xmmword ptr [rax - 0x78], xmm11
0000000142ccf594  d1fd                 sar      ebp, 1
0000000142ccf596  8bc5                 mov      eax, ebp
0000000142ccf598  440f29642440         movaps   xmmword ptr [rsp + 0x40], xmm12
0000000142ccf59e  99                   cdq      
0000000142ccf59f  440f296c2430         movaps   xmmword ptr [rsp + 0x30], xmm13
0000000142ccf5a5  41f7f9               idiv     r9d
0000000142ccf5a8  8bc8                 mov      ecx, eax
0000000142ccf5aa  448bf0               mov      r14d, eax
0000000142ccf5ad  410fafc9             imul     ecx, r9d
0000000142ccf5b1  418d5601             lea      edx, [r14 + 1]
0000000142ccf5b5  66410f6ef6           movd     xmm6, r14d
0000000142ccf5ba  410fafd2             imul     edx, r10d
0000000142ccf5be  2be9                 sub      ebp, ecx
0000000142ccf5c0  8bc8                 mov      ecx, eax
0000000142ccf5c2  410fafca             imul     ecx, r10d
0000000142ccf5c6  0f5bf6               cvtdq2ps xmm6, xmm6
0000000142ccf5c9  448d4501             lea      r8d, [rbp + 1]
0000000142ccf5cd  660f6efd             movd     xmm7, ebp
0000000142ccf5d1  0f5bff               cvtdq2ps xmm7, xmm7
0000000142ccf5d4  8d0429               lea      eax, [rcx + rbp]
0000000142ccf5d7  4c63c8               movsxd   r9, eax
0000000142ccf5da  428d0401             lea      eax, [rcx + r8]
0000000142ccf5de  4863c8               movsxd   rcx, eax
0000000142ccf5e1  8d042a               lea      eax, [rdx + rbp]
0000000142ccf5e4  f30f59f0             mulss    xmm6, xmm0
0000000142ccf5e8  f3450f101ccb         movss    xmm11, dword ptr [r11 + rcx*8]
0000000142ccf5ee  f3470f1014cb         movss    xmm10, dword ptr [r11 + r9*8]
0000000142ccf5f4  4863c8               movsxd   rcx, eax
0000000142ccf5f7  440f28c6             movaps   xmm8, xmm6
0000000142ccf5fb  428d0402             lea      eax, [rdx + r8]
0000000142ccf5ff  f30f59f8             mulss    xmm7, xmm0
0000000142ccf603  f3440f58c0           addss    xmm8, xmm0
0000000142ccf608  f3450f1024cb         movss    xmm12, dword ptr [r11 + rcx*8]
0000000142ccf60e  4863c8               movsxd   rcx, eax
0000000142ccf611  440f28cf             movaps   xmm9, xmm7
0000000142ccf615  4b8b04cb             mov      rax, qword ptr [r11 + r9*8]
0000000142ccf619  f3440f58c8           addss    xmm9, xmm0
0000000142ccf61e  4c8bf8               mov      r15, rax
0000000142ccf621  49c1ef38             shr      r15, 0x38
0000000142ccf625  f3450f102ccb         movss    xmm13, dword ptr [r11 + rcx*8]
0000000142ccf62b  4183ff04             cmp      r15d, 4
0000000142ccf62f  0f84a3010000         je       0x142ccf7d8
0000000142ccf635  48c1e820             shr      rax, 0x20
0000000142ccf639  66898780000000       mov      word ptr [rdi + 0x80], ax
0000000142ccf640  4c8b4e40             mov      r9, qword ptr [rsi + 0x40]
0000000142ccf644  4d85c9               test     r9, r9
0000000142ccf647  741f                 je       0x142ccf668
0000000142ccf649  4c8b4638             mov      r8, qword ptr [rsi + 0x38]
0000000142ccf64d  418bc6               mov      eax, r14d
0000000142ccf650  0faf4604             imul     eax, dword ptr [rsi + 4]
0000000142ccf654  8bd3                 mov      edx, ebx
0000000142ccf656  488bce               mov      rcx, rsi
0000000142ccf659  03c5                 add      eax, ebp
0000000142ccf65b  4898                 cdqe     
0000000142ccf65d  450fb644c006         movzx    r8d, byte ptr [r8 + rax*8 + 6]
0000000142ccf663  41ffd1               call     r9
0000000142ccf666  eb04                 jmp      0x142ccf66c
0000000142ccf668  0fb74630             movzx    eax, word ptr [rsi + 0x30]
0000000142ccf66c  83e301               and      ebx, 1
0000000142ccf66f  66898782000000       mov      word ptr [rdi + 0x82], ax
0000000142ccf676  4585ff               test     r15d, r15d
0000000142ccf679  750c                 jne      0x142ccf687
0000000142ccf67b  83e501               and      ebp, 1
0000000142ccf67e  4183e601             and      r14d, 1
0000000142ccf682  443bf5               cmp      r14d, ebp
0000000142ccf685  eb04                 jmp      0x142ccf68b
0000000142ccf687  4183ff01             cmp      r15d, 1
0000000142ccf68b  c744242c00000000     mov      dword ptr [rsp + 0x2c], 0
0000000142ccf693  0f284c2420           movaps   xmm1, xmmword ptr [rsp + 0x20]
0000000142ccf698  757a                 jne      0x142ccf714
0000000142ccf69a  f30f10ce             movss    xmm1, xmm6
0000000142ccf69e  0fc6c9e1             shufps   xmm1, xmm1, 0xe1
0000000142ccf6a2  f30f10cf             movss    xmm1, xmm7
0000000142ccf6a6  0fc6c9c6             shufps   xmm1, xmm1, 0xc6
0000000142ccf6aa  f3410f10ca           movss    xmm1, xmm10
0000000142ccf6af  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ccf6b3  0f294c2420           movaps   xmmword ptr [rsp + 0x20], xmm1
0000000142ccf6b8  c744242c00000000     mov      dword ptr [rsp + 0x2c], 0
0000000142ccf6c0  0f28442420           movaps   xmm0, xmmword ptr [rsp + 0x20]
0000000142ccf6c5  0f110f               movups   xmmword ptr [rdi], xmm1
0000000142ccf6c8  f3410f10c0           movss    xmm0, xmm8
0000000142ccf6cd  0fc6c0e1             shufps   xmm0, xmm0, 0xe1
0000000142ccf6d1  85db                 test     ebx, ebx
0000000142ccf6d3  0f85b9000000         jne      0x142ccf792
0000000142ccf6d9  f30f10c7             movss    xmm0, xmm7
0000000142ccf6dd  0fc6c0c6             shufps   xmm0, xmm0, 0xc6
0000000142ccf6e1  f3410f10c4           movss    xmm0, xmm12
0000000142ccf6e6  0fc6c0c9             shufps   xmm0, xmm0, 0xc9
0000000142ccf6ea  0f29442420           movaps   xmmword ptr [rsp + 0x20], xmm0
0000000142ccf6ef  895c242c             mov      dword ptr [rsp + 0x2c], ebx
0000000142ccf6f3  0f284c2420           movaps   xmm1, xmmword ptr [rsp + 0x20]
0000000142ccf6f8  f3410f10c8           movss    xmm1, xmm8
0000000142ccf6fd  0fc6c9e1             shufps   xmm1, xmm1, 0xe1
0000000142ccf701  f3410f10c9           movss    xmm1, xmm9
0000000142ccf706  0fc6c9c6             shufps   xmm1, xmm1, 0xc6
0000000142ccf70a  f3410f10cd           movss    xmm1, xmm13
0000000142ccf70f  e9b8000000           jmp      0x142ccf7cc
0000000142ccf714  85db                 test     ebx, ebx
0000000142ccf716  7542                 jne      0x142ccf75a
0000000142ccf718  f30f10ce             movss    xmm1, xmm6
0000000142ccf71c  0fc6c9e1             shufps   xmm1, xmm1, 0xe1
0000000142ccf720  f30f10cf             movss    xmm1, xmm7
0000000142ccf724  0fc6c9c6             shufps   xmm1, xmm1, 0xc6
0000000142ccf728  f3410f10ca           movss    xmm1, xmm10
0000000142ccf72d  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ccf731  0f294c2420           movaps   xmmword ptr [rsp + 0x20], xmm1
0000000142ccf736  895c242c             mov      dword ptr [rsp + 0x2c], ebx
0000000142ccf73a  0f28442420           movaps   xmm0, xmmword ptr [rsp + 0x20]
0000000142ccf73f  f3410f10c0           movss    xmm0, xmm8
0000000142ccf744  0f110f               movups   xmmword ptr [rdi], xmm1
0000000142ccf747  0fc6c0e1             shufps   xmm0, xmm0, 0xe1
0000000142ccf74b  f30f10c7             movss    xmm0, xmm7
0000000142ccf74f  0fc6c0c6             shufps   xmm0, xmm0, 0xc6
0000000142ccf753  f3410f10c4           movss    xmm0, xmm12
0000000142ccf758  eb46                 jmp      0x142ccf7a0
0000000142ccf75a  f3410f10c8           movss    xmm1, xmm8
0000000142ccf75f  0fc6c9e1             shufps   xmm1, xmm1, 0xe1
0000000142ccf763  f30f10cf             movss    xmm1, xmm7
0000000142ccf767  0fc6c9c6             shufps   xmm1, xmm1, 0xc6
0000000142ccf76b  f3410f10cc           movss    xmm1, xmm12
0000000142ccf770  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ccf774  0f294c2420           movaps   xmmword ptr [rsp + 0x20], xmm1
0000000142ccf779  c744242c00000000     mov      dword ptr [rsp + 0x2c], 0
0000000142ccf781  0f28442420           movaps   xmm0, xmmword ptr [rsp + 0x20]
0000000142ccf786  f3410f10c0           movss    xmm0, xmm8
0000000142ccf78b  0f110f               movups   xmmword ptr [rdi], xmm1
0000000142ccf78e  0fc6c0e1             shufps   xmm0, xmm0, 0xe1
0000000142ccf792  f3410f10c1           movss    xmm0, xmm9
0000000142ccf797  0fc6c0c6             shufps   xmm0, xmm0, 0xc6
0000000142ccf79b  f3410f10c5           movss    xmm0, xmm13
0000000142ccf7a0  0fc6c0c9             shufps   xmm0, xmm0, 0xc9
0000000142ccf7a4  0f29442420           movaps   xmmword ptr [rsp + 0x20], xmm0
0000000142ccf7a9  c744242c00000000     mov      dword ptr [rsp + 0x2c], 0
0000000142ccf7b1  0f284c2420           movaps   xmm1, xmmword ptr [rsp + 0x20]
0000000142ccf7b6  f30f10ce             movss    xmm1, xmm6
0000000142ccf7ba  0fc6c9e1             shufps   xmm1, xmm1, 0xe1
0000000142ccf7be  f3410f10c9           movss    xmm1, xmm9
0000000142ccf7c3  0fc6c9c6             shufps   xmm1, xmm1, 0xc6
0000000142ccf7c7  f3410f10cb           movss    xmm1, xmm11
0000000142ccf7cc  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ccf7d0  0f114f20             movups   xmmword ptr [rdi + 0x20], xmm1
0000000142ccf7d4  0f114710             movups   xmmword ptr [rdi + 0x10], xmm0
0000000142ccf7d8  4c8d9c24b0000000     lea      r11, [rsp + 0xb0]
0000000142ccf7e0  498b5b20             mov      rbx, qword ptr [r11 + 0x20]
0000000142ccf7e4  498b6b28             mov      rbp, qword ptr [r11 + 0x28]
0000000142ccf7e8  498b7330             mov      rsi, qword ptr [r11 + 0x30]
0000000142ccf7ec  410f2873f0           movaps   xmm6, xmmword ptr [r11 - 0x10]
0000000142ccf7f1  410f287be0           movaps   xmm7, xmmword ptr [r11 - 0x20]
0000000142ccf7f6  450f2843d0           movaps   xmm8, xmmword ptr [r11 - 0x30]
0000000142ccf7fb  450f284bc0           movaps   xmm9, xmmword ptr [r11 - 0x40]
0000000142ccf800  450f2853b0           movaps   xmm10, xmmword ptr [r11 - 0x50]
0000000142ccf805  450f285ba0           movaps   xmm11, xmmword ptr [r11 - 0x60]
0000000142ccf80a  450f286390           movaps   xmm12, xmmword ptr [r11 - 0x70]
0000000142ccf80f  450f286b80           movaps   xmm13, xmmword ptr [r11 - 0x80]
0000000142ccf814  498be3               mov      rsp, r11
0000000142ccf817  415f                 pop      r15
0000000142ccf819  415e                 pop      r14
0000000142ccf81b  5f                   pop      rdi
0000000142ccf81c  c3                   ret      
