; 0x142cd4610..0x142cd4bb1 linear .pdata disassembly
0000000142cd4610  4c8bdc               mov      r11, rsp
0000000142cd4613  55                   push     rbp
0000000142cd4614  56                   push     rsi
0000000142cd4615  57                   push     rdi
0000000142cd4616  4157                 push     r15
0000000142cd4618  498dab58feffff       lea      rbp, [r11 - 0x1a8]
0000000142cd461f  4881ec88020000       sub      rsp, 0x288
0000000142cd4626  410f297b98           movaps   xmmword ptr [r11 - 0x68], xmm7
0000000142cd462b  488b050e19df00       mov      rax, qword ptr [rip + 0xdf190e]
0000000142cd4632  4833c4               xor      rax, rsp
0000000142cd4635  48898520010000       mov      qword ptr [rbp + 0x120], rax
0000000142cd463c  0f1019               movups   xmm3, xmmword ptr [rcx]
0000000142cd463f  498bf0               mov      rsi, r8
0000000142cd4642  660f6f2da6053d00     movdqa   xmm5, xmmword ptr [rip + 0x3d05a6]
0000000142cd464a  0f28e3               movaps   xmm4, xmm3
0000000142cd464d  410f1039             movups   xmm7, xmmword ptr [r9]
0000000142cd4651  0f58e3               addps    xmm4, xmm3
0000000142cd4654  8b4124               mov      eax, dword ptr [rcx + 0x24]
0000000142cd4657  0f28d3               movaps   xmm2, xmm3
0000000142cd465a  0f295de0             movaps   xmmword ptr [rbp - 0x20], xmm3
0000000142cd465e  4c8bfa               mov      r15, rdx
0000000142cd4661  0f295d80             movaps   xmmword ptr [rbp - 0x80], xmm3
0000000142cd4665  488bf9               mov      rdi, rcx
0000000142cd4668  49895bd8             mov      qword ptr [r11 - 0x28], rbx
0000000142cd466c  0f59d4               mulps    xmm2, xmm4
0000000142cd466f  0f28cc               movaps   xmm1, xmm4
0000000142cd4672  4d896bc8             mov      qword ptr [r11 - 0x38], r13
0000000142cd4676  0fc6cce6             shufps   xmm1, xmm4, 0xe6
0000000142cd467a  0fc6e4c9             shufps   xmm4, xmm4, 0xc9
0000000142cd467e  4d8973c0             mov      qword ptr [r11 - 0x40], r14
0000000142cd4682  410f2973a8           movaps   xmmword ptr [r11 - 0x58], xmm6
0000000142cd4687  0f28c2               movaps   xmm0, xmm2
0000000142cd468a  0f107110             movups   xmm6, xmmword ptr [rcx + 0x10]
0000000142cd468e  0fc6c2c1             shufps   xmm0, xmm2, 0xc1
0000000142cd4692  0f5405a7043d00       andps    xmm0, xmmword ptr [rip + 0x3d04a7]
0000000142cd4699  0fc6d2da             shufps   xmm2, xmm2, 0xda
0000000142cd469d  0f5ce8               subps    xmm5, xmm0
0000000142cd46a0  0f541599043d00       andps    xmm2, xmmword ptr [rip + 0x3d0499]
0000000142cd46a7  0f28c3               movaps   xmm0, xmm3
0000000142cd46aa  0fc6c3d0             shufps   xmm0, xmm3, 0xd0
0000000142cd46ae  0f59c8               mulps    xmm1, xmm0
0000000142cd46b1  4889542450           mov      qword ptr [rsp + 0x50], rdx
0000000142cd46b6  0fc6dbff             shufps   xmm3, xmm3, 0xff
0000000142cd46ba  0f5cea               subps    xmm5, xmm2
0000000142cd46bd  0f59e3               mulps    xmm4, xmm3
0000000142cd46c0  48894c2438           mov      qword ptr [rsp + 0x38], rcx
0000000142cd46c5  0f2975d0             movaps   xmmword ptr [rbp - 0x30], xmm6
0000000142cd46c9  0f29b510010000       movaps   xmmword ptr [rbp + 0x110], xmm6
0000000142cd46d0  0f29bdd0000000       movaps   xmmword ptr [rbp + 0xd0], xmm7
0000000142cd46d7  0f28d5               movaps   xmm2, xmm5
0000000142cd46da  0f28dc               movaps   xmm3, xmm4
0000000142cd46dd  0f58d9               addps    xmm3, xmm1
0000000142cd46e0  0f5ccc               subps    xmm1, xmm4
0000000142cd46e3  0f28c3               movaps   xmm0, xmm3
0000000142cd46e6  0fc6d9a0             shufps   xmm3, xmm1, 0xa0
0000000142cd46ea  0fc6c149             shufps   xmm0, xmm1, 0x49
0000000142cd46ee  0f28cd               movaps   xmm1, xmm5
0000000142cd46f1  0fc6c078             shufps   xmm0, xmm0, 0x78
0000000142cd46f5  0fc6d04c             shufps   xmm2, xmm0, 0x4c
0000000142cd46f9  0fc6d278             shufps   xmm2, xmm2, 0x78
0000000142cd46fd  0fc6c8ed             shufps   xmm1, xmm0, 0xed
0000000142cd4701  0fc6c972             shufps   xmm1, xmm1, 0x72
0000000142cd4705  0fc6db88             shufps   xmm3, xmm3, 0x88
0000000142cd4709  0fc6dde4             shufps   xmm3, xmm5, 0xe4
0000000142cd470d  0f2995e0000000       movaps   xmmword ptr [rbp + 0xe0], xmm2
0000000142cd4714  0f298df0000000       movaps   xmmword ptr [rbp + 0xf0], xmm1
0000000142cd471b  0f2995a0000000       movaps   xmmword ptr [rbp + 0xa0], xmm2
0000000142cd4722  0f298db0000000       movaps   xmmword ptr [rbp + 0xb0], xmm1
0000000142cd4729  0f299d00010000       movaps   xmmword ptr [rbp + 0x100], xmm3
0000000142cd4730  0f299dc0000000       movaps   xmmword ptr [rbp + 0xc0], xmm3
0000000142cd4737  83f8ff               cmp      eax, -1
0000000142cd473a  7469                 je       0x142cd47a5
0000000142cd473c  0f1f4000             nop      dword ptr [rax]
0000000142cd4740  488b8eb8020000       mov      rcx, qword ptr [rsi + 0x2b8]
0000000142cd4747  4c8d8da0000000       lea      r9, [rbp + 0xa0]
0000000142cd474e  4898                 cdqe     
0000000142cd4750  4c8d85e0000000       lea      r8, [rbp + 0xe0]
0000000142cd4757  488bd6               mov      rdx, rsi
0000000142cd475a  488d1c40             lea      rbx, [rax + rax*2]
0000000142cd475e  48c1e306             shl      rbx, 6
0000000142cd4762  4803cb               add      rcx, rbx
0000000142cd4765  e8a649feff           call     0x142cb9110
0000000142cd476a  4c8b86b8020000       mov      r8, qword ptr [rsi + 0x2b8]
0000000142cd4771  4c03c3               add      r8, rbx
0000000142cd4774  418b90a4000000       mov      edx, dword ptr [r8 + 0xa4]
0000000142cd477b  83faff               cmp      edx, -1
0000000142cd477e  7415                 je       0x142cd4795
0000000142cd4780  f3410f109888000000   movss    xmm3, dword ptr [r8 + 0x88]
0000000142cd4789  488d8eb0010000       lea      rcx, [rsi + 0x1b0]
0000000142cd4790  e83beb0100           call     0x142cf32d0
0000000142cd4795  488b86b8020000       mov      rax, qword ptr [rsi + 0x2b8]
0000000142cd479c  8b441854             mov      eax, dword ptr [rax + rbx + 0x54]
0000000142cd47a0  83f8ff               cmp      eax, -1
0000000142cd47a3  759b                 jne      0x142cd4740
0000000142cd47a5  488bd6               mov      rdx, rsi
0000000142cd47a8  488d8eb0010000       lea      rcx, [rsi + 0x1b0]
0000000142cd47af  e8bcb1fdff           call     0x142caf970
0000000142cd47b4  0f283565653900       movaps   xmm6, xmmword ptr [rip + 0x396565]
0000000142cd47bb  488d45f0             lea      rax, [rbp - 0x10]
0000000142cd47bf  0f5c7dd0             subps    xmm7, xmmword ptr [rbp - 0x30]
0000000142cd47c3  4533f6               xor      r14d, r14d
0000000142cd47c6  48894570             mov      qword ptr [rbp + 0x70], rax
0000000142cd47ca  8b4724               mov      eax, dword ptr [rdi + 0x24]
0000000142cd47cd  41bb20000000         mov      r11d, 0x20
0000000142cd47d3  44895d78             mov      dword ptr [rbp + 0x78], r11d
0000000142cd47d7  418bd6               mov      edx, r14d
0000000142cd47da  89557c               mov      dword ptr [rbp + 0x7c], edx
0000000142cd47dd  89442430             mov      dword ptr [rsp + 0x30], eax
0000000142cd47e1  83f8ff               cmp      eax, -1
0000000142cd47e4  0f84fc020000         je       0x142cd4ae6
0000000142cd47ea  0f28150f022b00       movaps   xmm2, xmmword ptr [rip + 0x2b020f]
0000000142cd47f1  4c89a42478020000     mov      qword ptr [rsp + 0x278], r12
0000000142cd47f9  440f29842430020000   movaps   xmmword ptr [rsp + 0x230], xmm8
0000000142cd4802  66440f6f0595cf2a00   movdqa   xmm8, xmmword ptr [rip + 0x2acf95]
0000000142cd480b  0f1f440000           nop      dword ptr [rax + rax]
0000000142cd4810  4898                 cdqe     
0000000142cd4812  4c8d2440             lea      r12, [rax + rax*2]
0000000142cd4816  49c1e406             shl      r12, 6
0000000142cd481a  4c03a6b8020000       add      r12, qword ptr [rsi + 0x2b8]
0000000142cd4821  4c89642440           mov      qword ptr [rsp + 0x40], r12
0000000142cd4826  418b4c2448           mov      ecx, dword ptr [r12 + 0x48]
0000000142cd482b  418b8424a4000000     mov      eax, dword ptr [r12 + 0xa4]
0000000142cd4833  83f9ff               cmp      ecx, -1
0000000142cd4836  0f846a020000         je       0x142cd4aa6
0000000142cd483c  448bc0               mov      r8d, eax
0000000142cd483f  41c1f802             sar      r8d, 2
0000000142cd4843  83e003               and      eax, 3
0000000142cd4846  4489442434           mov      dword ptr [rsp + 0x34], r8d
0000000142cd484b  4c8d1480             lea      r10, [rax + rax*4]
0000000142cd484f  4c89542448           mov      qword ptr [rsp + 0x48], r10
0000000142cd4854  0f1f4000             nop      dword ptr [rax]
0000000142cd4858  0f1f840000000000     nop      dword ptr [rax + rax]
0000000142cd4860  448bf9               mov      r15d, ecx
0000000142cd4863  83e101               and      ecx, 1
0000000142cd4866  8bf9                 mov      edi, ecx
0000000142cd4868  41d1ff               sar      r15d, 1
0000000142cd486b  4963c7               movsxd   rax, r15d
0000000142cd486e  486bd858             imul     rbx, rax, 0x58
0000000142cd4872  488d0c49             lea      rcx, [rcx + rcx*2]
0000000142cd4876  48039e48030000       add      rbx, qword ptr [rsi + 0x348]
0000000142cd487d  48c1e102             shl      rcx, 2
0000000142cd4881  488bc3               mov      rax, rbx
0000000142cd4884  482bc1               sub      rax, rcx
0000000142cd4887  48634020             movsxd   rax, dword ptr [rax + 0x20]
0000000142cd488b  4c8d0c40             lea      r9, [rax + rax*2]
0000000142cd488f  49c1e106             shl      r9, 6
0000000142cd4893  4c038eb8020000       add      r9, qword ptr [rsi + 0x2b8]
0000000142cd489a  418b81a4000000       mov      eax, dword ptr [r9 + 0xa4]
0000000142cd48a1  8bc8                 mov      ecx, eax
0000000142cd48a3  c1f902               sar      ecx, 2
0000000142cd48a6  83e003               and      eax, 3
0000000142cd48a9  4585c0               test     r8d, r8d
0000000142cd48ac  781b                 js       0x142cd48c9
0000000142cd48ae  463984d6e8010000     cmp      dword ptr [rsi + r10*8 + 0x1e8], r8d
0000000142cd48b6  7e11                 jle      0x142cd48c9
0000000142cd48b8  4d63c0               movsxd   r8, r8d
0000000142cd48bb  49c1e006             shl      r8, 6
0000000142cd48bf  4e0384d6e0010000     add      r8, qword ptr [rsi + r10*8 + 0x1e0]
0000000142cd48c7  eb15                 jmp      0x142cd48de
0000000142cd48c9  0f291570c15c01       movaps   xmmword ptr [rip + 0x15cc170], xmm2
0000000142cd48d0  4c8d0569c15c01       lea      r8, [rip + 0x15cc169]
0000000142cd48d7  0f291572c15c01       movaps   xmmword ptr [rip + 0x15cc172], xmm2
0000000142cd48de  488d0480             lea      rax, [rax + rax*4]
0000000142cd48e2  85c9                 test     ecx, ecx
0000000142cd48e4  781e                 js       0x142cd4904
0000000142cd48e6  398cc6e8010000       cmp      dword ptr [rsi + rax*8 + 0x1e8], ecx
0000000142cd48ed  7e15                 jle      0x142cd4904
0000000142cd48ef  4c63d1               movsxd   r10, ecx
0000000142cd48f2  49c1e206             shl      r10, 6
0000000142cd48f6  4c0394c6e0010000     add      r10, qword ptr [rsi + rax*8 + 0x1e0]
0000000142cd48fe  410f101a             movups   xmm3, xmmword ptr [r10]
0000000142cd4902  eb18                 jmp      0x142cd491c
0000000142cd4904  0f291535c15c01       movaps   xmmword ptr [rip + 0x15cc135], xmm2
0000000142cd490b  4c8d152ec15c01       lea      r10, [rip + 0x15cc12e]
0000000142cd4912  0f291537c15c01       movaps   xmmword ptr [rip + 0x15cc137], xmm2
0000000142cd4919  0f28da               movaps   xmm3, xmm2
0000000142cd491c  410f104a10           movups   xmm1, xmmword ptr [r10 + 0x10]
0000000142cd4921  410f104010           movups   xmm0, xmmword ptr [r8 + 0x10]
0000000142cd4926  410f5c08             subps    xmm1, xmmword ptr [r8]
0000000142cd492a  0f5cc3               subps    xmm0, xmm3
0000000142cd492d  0f56c8               orps     xmm1, xmm0
0000000142cd4930  0f50c1               movmskps eax, xmm1
0000000142cd4933  a807                 test     al, 7
0000000142cd4935  747c                 je       0x142cd49b3
0000000142cd4937  413bd3               cmp      edx, r11d
0000000142cd493a  755f                 jne      0x142cd499b
0000000142cd493c  438d0c1b             lea      ecx, [r11 + r11]
0000000142cd4940  4533c9               xor      r9d, r9d
0000000142cd4943  488d05b6602a00       lea      rax, [rip + 0x2a60b6]
0000000142cd494a  894d78               mov      dword ptr [rbp + 0x78], ecx
0000000142cd494d  8d0c8d00000000       lea      ecx, [rcx*4]
0000000142cd4954  4889442420           mov      qword ptr [rsp + 0x20], rax
0000000142cd4959  4c8bc0               mov      r8, rax
0000000142cd495c  ba10000000           mov      edx, 0x10
0000000142cd4961  e87a95fdff           call     0x142cadee0
0000000142cd4966  4c63457c             movsxd   r8, dword ptr [rbp + 0x7c]
0000000142cd496a  488bc8               mov      rcx, rax
0000000142cd496d  488b5570             mov      rdx, qword ptr [rbp + 0x70]
0000000142cd4971  4c8be0               mov      r12, rax
0000000142cd4974  49c1e002             shl      r8, 2
0000000142cd4978  e833992200           call     0x142efe2b0
0000000142cd497d  488b4d70             mov      rcx, qword ptr [rbp + 0x70]
0000000142cd4981  488d45f0             lea      rax, [rbp - 0x10]
0000000142cd4985  483bc8               cmp      rcx, rax
0000000142cd4988  7405                 je       0x142cd498f
0000000142cd498a  e87195fdff           call     0x142cadf00
0000000142cd498f  8b557c               mov      edx, dword ptr [rbp + 0x7c]
0000000142cd4992  4c896570             mov      qword ptr [rbp + 0x70], r12
0000000142cd4996  4c8b642440           mov      r12, qword ptr [rsp + 0x40]
0000000142cd499b  488b4570             mov      rax, qword ptr [rbp + 0x70]
0000000142cd499f  4863ca               movsxd   rcx, edx
0000000142cd49a2  44893c88             mov      dword ptr [rax + rcx*4], r15d
0000000142cd49a6  8b557c               mov      edx, dword ptr [rbp + 0x7c]
0000000142cd49a9  ffc2                 inc      edx
0000000142cd49ab  89557c               mov      dword ptr [rbp + 0x7c], edx
0000000142cd49ae  e9cd000000           jmp      0x142cd4a80
0000000142cd49b3  4538b424b2000000     cmp      byte ptr [r12 + 0xb2], r14b
0000000142cd49bb  0f84ca000000         je       0x142cd4a8b
0000000142cd49c1  488b442438           mov      rax, qword ptr [rsp + 0x38]
0000000142cd49c6  440fb74030           movzx    r8d, word ptr [rax + 0x30]
0000000142cd49cb  664183f8ff           cmp      r8w, -1
0000000142cd49d0  7428                 je       0x142cd49fa
0000000142cd49d2  4180b9b000000002     cmp      byte ptr [r9 + 0xb0], 2
0000000142cd49da  751e                 jne      0x142cd49fa
0000000142cd49dc  49634150             movsxd   rax, dword ptr [r9 + 0x50]
0000000142cd49e0  488d0c80             lea      rcx, [rax + rax*4]
0000000142cd49e4  488b86a0020000       mov      rax, qword ptr [rsi + 0x2a0]
0000000142cd49eb  4803c9               add      rcx, rcx
0000000142cd49ee  66443b44c830         cmp      r8w, word ptr [rax + rcx*8 + 0x30]
0000000142cd49f4  0f8491000000         je       0x142cd4a8b
0000000142cd49fa  4c8bc6               mov      r8, rsi
0000000142cd49fd  488d9580000000       lea      rdx, [rbp + 0x80]
0000000142cd4a04  498bc9               mov      rcx, r9
0000000142cd4a07  e87441feff           call     0x142cb8b80
0000000142cd4a0c  0f2805edff2a00       movaps   xmm0, xmmword ptr [rip + 0x2affed]
0000000142cd4a13  488d442460           lea      rax, [rsp + 0x60]
0000000142cd4a18  0f294590             movaps   xmmword ptr [rbp - 0x70], xmm0
0000000142cd4a1c  4c8bc6               mov      r8, rsi
0000000142cd4a1f  0f2945a0             movaps   xmmword ptr [rbp - 0x60], xmm0
0000000142cd4a23  488d5590             lea      rdx, [rbp - 0x70]
0000000142cd4a27  0f2805f2623900       movaps   xmm0, xmmword ptr [rip + 0x3962f2]
0000000142cd4a2e  488bcb               mov      rcx, rbx
0000000142cd4a31  0f2945b0             movaps   xmmword ptr [rbp - 0x50], xmm0
0000000142cd4a35  4c8975c0             mov      qword ptr [rbp - 0x40], r14
0000000142cd4a39  4889442428           mov      qword ptr [rsp + 0x28], rax
0000000142cd4a3e  85ff                 test     edi, edi
0000000142cd4a40  7519                 jne      0x142cd4a5b
0000000142cd4a42  410f28c0             movaps   xmm0, xmm8
0000000142cd4a46  488d8580000000       lea      rax, [rbp + 0x80]
0000000142cd4a4d  0f57c7               xorps    xmm0, xmm7
0000000142cd4a50  4c8d4dd0             lea      r9, [rbp - 0x30]
0000000142cd4a54  0f29442460           movaps   xmmword ptr [rsp + 0x60], xmm0
0000000142cd4a59  eb10                 jmp      0x142cd4a6b
0000000142cd4a5b  0f297c2460           movaps   xmmword ptr [rsp + 0x60], xmm7
0000000142cd4a60  488d45d0             lea      rax, [rbp - 0x30]
0000000142cd4a64  4c8d8d80000000       lea      r9, [rbp + 0x80]
0000000142cd4a6b  4889442420           mov      qword ptr [rsp + 0x20], rax
0000000142cd4a70  e88b0bffff           call     0x142cc5600
0000000142cd4a75  84c0                 test     al, al
0000000142cd4a77  7404                 je       0x142cd4a7d
0000000142cd4a79  0f5d75b0             minps    xmm6, xmmword ptr [rbp - 0x50]
0000000142cd4a7d  8b557c               mov      edx, dword ptr [rbp + 0x7c]
0000000142cd4a80  0f281579ff2a00       movaps   xmm2, xmmword ptr [rip + 0x2aff79]
0000000142cd4a87  448b5d78             mov      r11d, dword ptr [rbp + 0x78]
0000000142cd4a8b  448b442434           mov      r8d, dword ptr [rsp + 0x34]
0000000142cd4a90  488d0c7f             lea      rcx, [rdi + rdi*2]
0000000142cd4a94  8b4c8b1c             mov      ecx, dword ptr [rbx + rcx*4 + 0x1c]
0000000142cd4a98  4c8b542448           mov      r10, qword ptr [rsp + 0x48]
0000000142cd4a9d  83f9ff               cmp      ecx, -1
0000000142cd4aa0  0f85bafdffff         jne      0x142cd4860
0000000142cd4aa6  4863442430           movsxd   rax, dword ptr [rsp + 0x30]
0000000142cd4aab  488d0c40             lea      rcx, [rax + rax*2]
0000000142cd4aaf  488b86b8020000       mov      rax, qword ptr [rsi + 0x2b8]
0000000142cd4ab6  48c1e106             shl      rcx, 6
0000000142cd4aba  8b440154             mov      eax, dword ptr [rcx + rax + 0x54]
0000000142cd4abe  89442430             mov      dword ptr [rsp + 0x30], eax
0000000142cd4ac2  83f8ff               cmp      eax, -1
0000000142cd4ac5  0f8545fdffff         jne      0x142cd4810
0000000142cd4acb  440f28842430020000   movaps   xmm8, xmmword ptr [rsp + 0x230]
0000000142cd4ad4  4c8ba42478020000     mov      r12, qword ptr [rsp + 0x278]
0000000142cd4adc  488b7c2438           mov      rdi, qword ptr [rsp + 0x38]
0000000142cd4ae1  4c8b7c2450           mov      r15, qword ptr [rsp + 0x50]
0000000142cd4ae6  4c8bac2470020000     mov      r13, qword ptr [rsp + 0x270]
0000000142cd4aee  85d2                 test     edx, edx
0000000142cd4af0  7e2a                 jle      0x142cd4b1c
0000000142cd4af2  498bde               mov      rbx, r14
0000000142cd4af5  6666660f1f840000000000 nop      word ptr [rax + rax]
0000000142cd4b00  488b5570             mov      rdx, qword ptr [rbp + 0x70]
0000000142cd4b04  488bce               mov      rcx, rsi
0000000142cd4b07  8b1413               mov      edx, dword ptr [rbx + rdx]
0000000142cd4b0a  e8a1befeff           call     0x142cc09b0
0000000142cd4b0f  41ffc6               inc      r14d
0000000142cd4b12  488d5b04             lea      rbx, [rbx + 4]
0000000142cd4b16  443b757c             cmp      r14d, dword ptr [rbp + 0x7c]
0000000142cd4b1a  7ce4                 jl       0x142cd4b00
0000000142cd4b1c  4c8bb42468020000     mov      r14, qword ptr [rsp + 0x268]
0000000142cd4b24  488b9c2480020000     mov      rbx, qword ptr [rsp + 0x280]
0000000142cd4b2c  0f59fe               mulps    xmm7, xmm6
0000000142cd4b2f  0f28b42450020000     movaps   xmm6, xmmword ptr [rsp + 0x250]
0000000142cd4b37  0f587dd0             addps    xmm7, xmmword ptr [rbp - 0x30]
0000000142cd4b3b  0f28cf               movaps   xmm1, xmm7
0000000142cd4b3e  0f297c2470           movaps   xmmword ptr [rsp + 0x70], xmm7
0000000142cd4b43  0f540d46e73a00       andps    xmm1, xmmword ptr [rip + 0x3ae746]
0000000142cd4b4a  0fc20d3ee73a0000     cmpeqps  xmm1, xmmword ptr [rip + 0x3ae73e]
0000000142cd4b52  0f50c9               movmskps ecx, xmm1
0000000142cd4b55  f6c107               test     cl, 7
0000000142cd4b58  740a                 je       0x142cd4b64
0000000142cd4b5a  0f104710             movups   xmm0, xmmword ptr [rdi + 0x10]
0000000142cd4b5e  410f1107             movups   xmmword ptr [r15], xmm0
0000000142cd4b62  eb14                 jmp      0x142cd4b78
0000000142cd4b64  4c8d442470           lea      r8, [rsp + 0x70]
0000000142cd4b69  488bd6               mov      rdx, rsi
0000000142cd4b6c  488bcf               mov      rcx, rdi
0000000142cd4b6f  e84c000000           call     0x142cd4bc0
0000000142cd4b74  410f113f             movups   xmmword ptr [r15], xmm7
0000000142cd4b78  488b4d70             mov      rcx, qword ptr [rbp + 0x70]
0000000142cd4b7c  488d45f0             lea      rax, [rbp - 0x10]
0000000142cd4b80  483bc8               cmp      rcx, rax
0000000142cd4b83  7405                 je       0x142cd4b8a
0000000142cd4b85  e87693fdff           call     0x142cadf00
0000000142cd4b8a  498bc7               mov      rax, r15
0000000142cd4b8d  488b8d20010000       mov      rcx, qword ptr [rbp + 0x120]
0000000142cd4b94  4833cc               xor      rcx, rsp
0000000142cd4b97  e8a4f19eff           call     0x1426c3d40
0000000142cd4b9c  0f28bc2440020000     movaps   xmm7, xmmword ptr [rsp + 0x240]
0000000142cd4ba4  4881c488020000       add      rsp, 0x288
0000000142cd4bab  415f                 pop      r15
0000000142cd4bad  5f                   pop      rdi
0000000142cd4bae  5e                   pop      rsi
0000000142cd4baf  5d                   pop      rbp
0000000142cd4bb0  c3                   ret      
