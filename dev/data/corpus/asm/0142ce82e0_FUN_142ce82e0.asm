; 0x142ce82e0..0x142ce8861 linear .pdata disassembly
0000000142ce82e0  4053                 push     rbx
0000000142ce82e2  4881ec30010000       sub      rsp, 0x130
0000000142ce82e9  f30f1081d4020000     movss    xmm0, dword ptr [rcx + 0x2d4]
0000000142ce82f1  488bd9               mov      rbx, rcx
0000000142ce82f4  0f2f0585942900       comiss   xmm0, dword ptr [rip + 0x299485]
0000000142ce82fb  730e                 jae      0x142ce830b
0000000142ce82fd  6683b9f800000000     cmp      word ptr [rcx + 0xf8], 0
0000000142ce8305  0f8f4d050000         jg       0x142ce8858
0000000142ce830b  6683b9fa00000000     cmp      word ptr [rcx + 0xfa], 0
0000000142ce8313  0fbf81e4000000       movsx    eax, word ptr [rcx + 0xe4]
0000000142ce831a  4889bc2450010000     mov      qword ptr [rsp + 0x150], rdi
0000000142ce8322  480fbfb9ea000000     movsx    rdi, word ptr [rcx + 0xea]
0000000142ce832a  0f29b42410010000     movaps   xmmword ptr [rsp + 0x110], xmm6
0000000142ce8332  0f2835c7c62900       movaps   xmm6, xmmword ptr [rip + 0x29c6c7]
0000000142ce8339  0f29bc2400010000     movaps   xmmword ptr [rsp + 0x100], xmm7
0000000142ce8341  0f28fe               movaps   xmm7, xmm6
0000000142ce8344  0fc6c000             shufps   xmm0, xmm0, 0
0000000142ce8348  0f5d05d1293800       minps    xmm0, xmmword ptr [rip + 0x3829d1]
0000000142ce834f  440f298424f0000000   movaps   xmmword ptr [rsp + 0xf0], xmm8
0000000142ce8358  0f5ff8               maxps    xmm7, xmm0
0000000142ce835b  440f298c24e0000000   movaps   xmmword ptr [rsp + 0xe0], xmm9
0000000142ce8364  0f297c2470           movaps   xmmword ptr [rsp + 0x70], xmm7
0000000142ce8369  0f29742410           movaps   xmmword ptr [rsp + 0x10], xmm6
0000000142ce836e  0f8ed1030000         jle      0x142ce8745
0000000142ce8374  3bf8                 cmp      edi, eax
0000000142ce8376  0f8db2040000         jge      0x142ce882e
0000000142ce837c  4889ac2440010000     mov      qword ptr [rsp + 0x140], rbp
0000000142ce8384  0f57c0               xorps    xmm0, xmm0
0000000142ce8387  4889b42448010000     mov      qword ptr [rsp + 0x148], rsi
0000000142ce838f  488bef               mov      rbp, rdi
0000000142ce8392  4c89b42428010000     mov      qword ptr [rsp + 0x128], r14
0000000142ce839a  488d34bd00000000     lea      rsi, [rdi*4]
0000000142ce83a2  4c89bc2420010000     mov      qword ptr [rsp + 0x120], r15
0000000142ce83aa  4c8d34fd00000000     lea      r14, [rdi*8]
0000000142ce83b2  440f299424d0000000   movaps   xmmword ptr [rsp + 0xd0], xmm10
0000000142ce83bb  4c8d3c3f             lea      r15, [rdi + rdi]
0000000142ce83bf  440f299c24c0000000   movaps   xmmword ptr [rsp + 0xc0], xmm11
0000000142ce83c8  440f29a424b0000000   movaps   xmmword ptr [rsp + 0xb0], xmm12
0000000142ce83d1  440f29ac24a0000000   movaps   xmmword ptr [rsp + 0xa0], xmm13
0000000142ce83da  440f29b42490000000   movaps   xmmword ptr [rsp + 0x90], xmm14
0000000142ce83e3  440f29bc2480000000   movaps   xmmword ptr [rsp + 0x80], xmm15
0000000142ce83ec  48c1e504             shl      rbp, 4
0000000142ce83f0  488b4310             mov      rax, qword ptr [rbx + 0x10]
0000000142ce83f4  0f2e0406             ucomiss  xmm0, dword ptr [rsi + rax]
0000000142ce83f8  0f84cb020000         je       0x142ce86c9
0000000142ce83fe  4c8b9378010000       mov      r10, qword ptr [rbx + 0x178]
0000000142ce8405  488b4b60             mov      rcx, qword ptr [rbx + 0x60]
0000000142ce8409  488b4358             mov      rax, qword ptr [rbx + 0x58]
0000000142ce840d  4c8b9b10010000       mov      r11, qword ptr [rbx + 0x110]
0000000142ce8414  4e0fbf4c3106         movsx    r9, word ptr [rcx + r14 + 6]
0000000142ce841a  0f100c28             movups   xmm1, xmmword ptr [rax + rbp]
0000000142ce841e  4e0fbf443104         movsx    r8, word ptr [rcx + r14 + 4]
0000000142ce8424  0f28d1               movaps   xmm2, xmm1
0000000142ce8427  4a0fbf543102         movsx    rdx, word ptr [rcx + r14 + 2]
0000000142ce842d  0f28d9               movaps   xmm3, xmm1
0000000142ce8430  488b03               mov      rax, qword ptr [rbx]
0000000142ce8433  0f28c1               movaps   xmm0, xmm1
0000000142ce8436  4a0fbf0c31           movsx    rcx, word ptr [rcx + r14]
0000000142ce843b  0fc6c1aa             shufps   xmm0, xmm1, 0xaa
0000000142ce843f  0fc6d955             shufps   xmm3, xmm1, 0x55
0000000142ce8443  0f103428             movups   xmm6, xmmword ptr [rax + rbp]
0000000142ce8447  488b4320             mov      rax, qword ptr [rbx + 0x20]
0000000142ce844b  0f28ee               movaps   xmm5, xmm6
0000000142ce844e  0fc6d100             shufps   xmm2, xmm1, 0
0000000142ce8452  0f28e6               movaps   xmm4, xmm6
0000000142ce8455  0f29442420           movaps   xmmword ptr [rsp + 0x20], xmm0
0000000142ce845a  0fc6c9ff             shufps   xmm1, xmm1, 0xff
0000000142ce845e  0f294c2430           movaps   xmmword ptr [rsp + 0x30], xmm1
0000000142ce8463  0fc6eeaa             shufps   xmm5, xmm6, 0xaa
0000000142ce8467  0fc6e655             shufps   xmm4, xmm6, 0x55
0000000142ce846b  0fc6f600             shufps   xmm6, xmm6, 0
0000000142ce846f  0f28c4               movaps   xmm0, xmm4
0000000142ce8472  0f28ce               movaps   xmm1, xmm6
0000000142ce8475  49c1e106             shl      r9, 6
0000000142ce8479  49c1e006             shl      r8, 6
0000000142ce847d  48c1e206             shl      rdx, 6
0000000142ce8481  0f29542440           movaps   xmmword ptr [rsp + 0x40], xmm2
0000000142ce8486  0f295c2450           movaps   xmmword ptr [rsp + 0x50], xmm3
0000000142ce848b  48c1e106             shl      rcx, 6
0000000142ce848f  420f59441110         mulps    xmm0, xmmword ptr [rcx + r10 + 0x10]
0000000142ce8495  420f590c11           mulps    xmm1, xmmword ptr [rcx + r10]
0000000142ce849a  420f584c1130         addps    xmm1, xmmword ptr [rcx + r10 + 0x30]
0000000142ce84a0  0f58c8               addps    xmm1, xmm0
0000000142ce84a3  0f290c24             movaps   xmmword ptr [rsp], xmm1
0000000142ce84a7  0f28cd               movaps   xmm1, xmm5
0000000142ce84aa  420f594c1120         mulps    xmm1, xmmword ptr [rcx + r10 + 0x20]
0000000142ce84b0  0f280424             movaps   xmm0, xmmword ptr [rsp]
0000000142ce84b4  0f58c1               addps    xmm0, xmm1
0000000142ce84b7  0f28cd               movaps   xmm1, xmm5
0000000142ce84ba  420f594c1220         mulps    xmm1, xmmword ptr [rdx + r10 + 0x20]
0000000142ce84c0  0f59c2               mulps    xmm0, xmm2
0000000142ce84c3  0f28d6               movaps   xmm2, xmm6
0000000142ce84c6  420f591412           mulps    xmm2, xmmword ptr [rdx + r10]
0000000142ce84cb  0f58442410           addps    xmm0, xmmword ptr [rsp + 0x10]
0000000142ce84d0  420f58541230         addps    xmm2, xmmword ptr [rdx + r10 + 0x30]
0000000142ce84d6  0f290424             movaps   xmmword ptr [rsp], xmm0
0000000142ce84da  0f28c4               movaps   xmm0, xmm4
0000000142ce84dd  420f59441210         mulps    xmm0, xmmword ptr [rdx + r10 + 0x10]
0000000142ce84e3  0f58d0               addps    xmm2, xmm0
0000000142ce84e6  0f280424             movaps   xmm0, xmmword ptr [rsp]
0000000142ce84ea  0f58d1               addps    xmm2, xmm1
0000000142ce84ed  0f28cd               movaps   xmm1, xmm5
0000000142ce84f0  430f594c1020         mulps    xmm1, xmmword ptr [r8 + r10 + 0x20]
0000000142ce84f6  430f596c1120         mulps    xmm5, xmmword ptr [r9 + r10 + 0x20]
0000000142ce84fc  0f59d3               mulps    xmm2, xmm3
0000000142ce84ff  0f28de               movaps   xmm3, xmm6
0000000142ce8502  430f591c10           mulps    xmm3, xmmword ptr [r8 + r10]
0000000142ce8507  430f593411           mulps    xmm6, xmmword ptr [r9 + r10]
0000000142ce850c  0f58c2               addps    xmm0, xmm2
0000000142ce850f  430f585c1030         addps    xmm3, xmmword ptr [r8 + r10 + 0x30]
0000000142ce8515  430f58741130         addps    xmm6, xmmword ptr [r9 + r10 + 0x30]
0000000142ce851b  0f290424             movaps   xmmword ptr [rsp], xmm0
0000000142ce851f  0f28c4               movaps   xmm0, xmm4
0000000142ce8522  430f59441010         mulps    xmm0, xmmword ptr [r8 + r10 + 0x10]
0000000142ce8528  430f59641110         mulps    xmm4, xmmword ptr [r9 + r10 + 0x10]
0000000142ce852e  0f58d8               addps    xmm3, xmm0
0000000142ce8531  0f280424             movaps   xmm0, xmmword ptr [rsp]
0000000142ce8535  0f58f4               addps    xmm6, xmm4
0000000142ce8538  0f58d9               addps    xmm3, xmm1
0000000142ce853b  0f58f5               addps    xmm6, xmm5
0000000142ce853e  0f595c2420           mulps    xmm3, xmmword ptr [rsp + 0x20]
0000000142ce8543  0f59742430           mulps    xmm6, xmmword ptr [rsp + 0x30]
0000000142ce8548  0f58c3               addps    xmm0, xmm3
0000000142ce854b  0f101c28             movups   xmm3, xmmword ptr [rax + rbp]
0000000142ce854f  0f58c6               addps    xmm0, xmm6
0000000142ce8552  0f290424             movaps   xmmword ptr [rsp], xmm0
0000000142ce8556  440f28442410         movaps   xmm8, xmmword ptr [rsp + 0x10]
0000000142ce855c  0f28e3               movaps   xmm4, xmm3
0000000142ce855f  488b4330             mov      rax, qword ptr [rbx + 0x30]
0000000142ce8563  0f28eb               movaps   xmm5, xmm3
0000000142ce8566  0fc6eb00             shufps   xmm5, xmm3, 0
0000000142ce856a  0fc6e3aa             shufps   xmm4, xmm3, 0xaa
0000000142ce856e  0f28f5               movaps   xmm6, xmm5
0000000142ce8571  420f593411           mulps    xmm6, xmmword ptr [rcx + r10]
0000000142ce8576  0f28d5               movaps   xmm2, xmm5
0000000142ce8579  420f591412           mulps    xmm2, xmmword ptr [rdx + r10]
0000000142ce857e  0f28cc               movaps   xmm1, xmm4
0000000142ce8581  420f594c1120         mulps    xmm1, xmmword ptr [rcx + r10 + 0x20]
0000000142ce8587  0fc6db55             shufps   xmm3, xmm3, 0x55
0000000142ce858b  0f28c3               movaps   xmm0, xmm3
0000000142ce858e  0f295c2460           movaps   xmmword ptr [rsp + 0x60], xmm3
0000000142ce8593  420f59441110         mulps    xmm0, xmmword ptr [rcx + r10 + 0x10]
0000000142ce8599  4a0fbf0c38           movsx    rcx, word ptr [rax + r15]
0000000142ce859e  0f287c2460           movaps   xmm7, xmmword ptr [rsp + 0x60]
0000000142ce85a3  488b8390010000       mov      rax, qword ptr [rbx + 0x190]
0000000142ce85aa  0f58f0               addps    xmm6, xmm0
0000000142ce85ad  0f28c3               movaps   xmm0, xmm3
0000000142ce85b0  420f59441210         mulps    xmm0, xmmword ptr [rdx + r10 + 0x10]
0000000142ce85b6  0f28dd               movaps   xmm3, xmm5
0000000142ce85b9  430f591c10           mulps    xmm3, xmmword ptr [r8 + r10]
0000000142ce85be  430f592c11           mulps    xmm5, xmmword ptr [r9 + r10]
0000000142ce85c3  0f58f1               addps    xmm6, xmm1
0000000142ce85c6  0f58d0               addps    xmm2, xmm0
0000000142ce85c9  0f28cc               movaps   xmm1, xmm4
0000000142ce85cc  420f594c1220         mulps    xmm1, xmmword ptr [rdx + r10 + 0x20]
0000000142ce85d2  0f28c7               movaps   xmm0, xmm7
0000000142ce85d5  430f59441010         mulps    xmm0, xmmword ptr [r8 + r10 + 0x10]
0000000142ce85db  0f59742440           mulps    xmm6, xmmword ptr [rsp + 0x40]
0000000142ce85e0  430f597c1110         mulps    xmm7, xmmword ptr [r9 + r10 + 0x10]
0000000142ce85e6  0f58d1               addps    xmm2, xmm1
0000000142ce85e9  0f58d8               addps    xmm3, xmm0
0000000142ce85ec  0f28cc               movaps   xmm1, xmm4
0000000142ce85ef  430f594c1020         mulps    xmm1, xmmword ptr [r8 + r10 + 0x20]
0000000142ce85f5  410f58f0             addps    xmm6, xmm8
0000000142ce85f9  0f59542450           mulps    xmm2, xmmword ptr [rsp + 0x50]
0000000142ce85fe  0f58ef               addps    xmm5, xmm7
0000000142ce8601  430f59641120         mulps    xmm4, xmmword ptr [r9 + r10 + 0x20]
0000000142ce8607  0f58d9               addps    xmm3, xmm1
0000000142ce860a  0f58f2               addps    xmm6, xmm2
0000000142ce860d  0f58ec               addps    xmm5, xmm4
0000000142ce8610  0f282424             movaps   xmm4, xmmword ptr [rsp]
0000000142ce8614  0f595c2420           mulps    xmm3, xmmword ptr [rsp + 0x20]
0000000142ce8619  0f596c2430           mulps    xmm5, xmmword ptr [rsp + 0x30]
0000000142ce861e  0f58f3               addps    xmm6, xmm3
0000000142ce8621  0f58f5               addps    xmm6, xmm5
0000000142ce8624  0f28d6               movaps   xmm2, xmm6
0000000142ce8627  0f59d6               mulps    xmm2, xmm6
0000000142ce862a  0f28ca               movaps   xmm1, xmm2
0000000142ce862d  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142ce8631  f30f58d1             addss    xmm2, xmm1
0000000142ce8635  0f28c1               movaps   xmm0, xmm1
0000000142ce8638  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142ce863c  f30f58d0             addss    xmm2, xmm0
0000000142ce8640  0fc6d200             shufps   xmm2, xmm2, 0
0000000142ce8644  0f5815554a9000       addps    xmm2, xmmword ptr [rip + 0x904a55]
0000000142ce864b  0f52da               rsqrtps  xmm3, xmm2
0000000142ce864e  410f10142b           movups   xmm2, xmmword ptr [r11 + rbp]
0000000142ce8653  0f5cd4               subps    xmm2, xmm4
0000000142ce8656  0f59de               mulps    xmm3, xmm6
0000000142ce8659  0f59d3               mulps    xmm2, xmm3
0000000142ce865c  0f28ca               movaps   xmm1, xmm2
0000000142ce865f  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142ce8663  f30f58d1             addss    xmm2, xmm1
0000000142ce8667  0f28c1               movaps   xmm0, xmm1
0000000142ce866a  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142ce866e  f30f58d0             addss    xmm2, xmm0
0000000142ce8672  f30f100488           movss    xmm0, dword ptr [rax + rcx*4]
0000000142ce8677  0fc6c000             shufps   xmm0, xmm0, 0
0000000142ce867b  0fc6d200             shufps   xmm2, xmm2, 0
0000000142ce867f  0f5cd0               subps    xmm2, xmm0
0000000142ce8682  660f6f0516912900     movdqa   xmm0, xmmword ptr [rip + 0x299116]
0000000142ce868a  0f57442470           xorps    xmm0, xmmword ptr [rsp + 0x70]
0000000142ce868f  0f59d0               mulps    xmm2, xmm0
0000000142ce8692  440f5fc2             maxps    xmm8, xmm2
0000000142ce8696  440f59c3             mulps    xmm8, xmm3
0000000142ce869a  450f58042b           addps    xmm8, xmmword ptr [r11 + rbp]
0000000142ce869f  450f11042b           movups   xmmword ptr [r11 + rbp], xmm8
0000000142ce86a4  488b8398010000       mov      rax, qword ptr [rbx + 0x198]
0000000142ce86ab  0f112428             movups   xmmword ptr [rax + rbp], xmm4
0000000142ce86af  488b83a0010000       mov      rax, qword ptr [rbx + 0x1a0]
0000000142ce86b6  0f111c28             movups   xmmword ptr [rax + rbp], xmm3
0000000142ce86ba  0f28053fc32900       movaps   xmm0, xmmword ptr [rip + 0x29c33f]
0000000142ce86c1  0f29442410           movaps   xmmword ptr [rsp + 0x10], xmm0
0000000142ce86c6  0f57c0               xorps    xmm0, xmm0
0000000142ce86c9  0fbf83e4000000       movsx    eax, word ptr [rbx + 0xe4]
0000000142ce86d0  ffc7                 inc      edi
0000000142ce86d2  4883c604             add      rsi, 4
0000000142ce86d6  4983c608             add      r14, 8
0000000142ce86da  4983c702             add      r15, 2
0000000142ce86de  4883c510             add      rbp, 0x10
0000000142ce86e2  3bf8                 cmp      edi, eax
0000000142ce86e4  0f8c06fdffff         jl       0x142ce83f0
0000000142ce86ea  440f28bc2480000000   movaps   xmm15, xmmword ptr [rsp + 0x80]
0000000142ce86f3  440f28b42490000000   movaps   xmm14, xmmword ptr [rsp + 0x90]
0000000142ce86fc  440f28ac24a0000000   movaps   xmm13, xmmword ptr [rsp + 0xa0]
0000000142ce8705  440f28a424b0000000   movaps   xmm12, xmmword ptr [rsp + 0xb0]
0000000142ce870e  440f289c24c0000000   movaps   xmm11, xmmword ptr [rsp + 0xc0]
0000000142ce8717  440f289424d0000000   movaps   xmm10, xmmword ptr [rsp + 0xd0]
0000000142ce8720  4c8bbc2420010000     mov      r15, qword ptr [rsp + 0x120]
0000000142ce8728  4c8bb42428010000     mov      r14, qword ptr [rsp + 0x128]
0000000142ce8730  488bb42448010000     mov      rsi, qword ptr [rsp + 0x148]
0000000142ce8738  488bac2440010000     mov      rbp, qword ptr [rsp + 0x140]
0000000142ce8740  e9e9000000           jmp      0x142ce882e
0000000142ce8745  3bf8                 cmp      edi, eax
0000000142ce8747  0f8de1000000         jge      0x142ce882e
0000000142ce874d  66440f6f0d4a902900   movdqa   xmm9, xmmword ptr [rip + 0x29904a]
0000000142ce8756  4c8d143f             lea      r10, [rdi + rdi]
0000000142ce875a  4c8bc7               mov      r8, rdi
0000000142ce875d  4c8d0cbd00000000     lea      r9, [rdi*4]
0000000142ce8765  49c1e004             shl      r8, 4
0000000142ce8769  450f57c0             xorps    xmm8, xmm8
0000000142ce876d  0f1f00               nop      dword ptr [rax]
0000000142ce8770  488b4310             mov      rax, qword ptr [rbx + 0x10]
0000000142ce8774  450f2e0401           ucomiss  xmm8, dword ptr [r9 + rax]
0000000142ce8779  0f8492000000         je       0x142ce8811
0000000142ce877f  488b9310010000       mov      rdx, qword ptr [rbx + 0x110]
0000000142ce8786  488b03               mov      rax, qword ptr [rbx]
0000000142ce8789  420f101402           movups   xmm2, xmmword ptr [rdx + r8]
0000000142ce878e  410f102400           movups   xmm4, xmmword ptr [r8 + rax]
0000000142ce8793  488b4320             mov      rax, qword ptr [rbx + 0x20]
0000000142ce8797  0f5cd4               subps    xmm2, xmm4
0000000142ce879a  410f102c00           movups   xmm5, xmmword ptr [r8 + rax]
0000000142ce879f  488b4330             mov      rax, qword ptr [rbx + 0x30]
0000000142ce87a3  0f59d5               mulps    xmm2, xmm5
0000000142ce87a6  4a0fbf0c10           movsx    rcx, word ptr [rax + r10]
0000000142ce87ab  488b8390010000       mov      rax, qword ptr [rbx + 0x190]
0000000142ce87b2  0f28ca               movaps   xmm1, xmm2
0000000142ce87b5  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142ce87b9  f30f58d1             addss    xmm2, xmm1
0000000142ce87bd  0f28c1               movaps   xmm0, xmm1
0000000142ce87c0  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142ce87c4  f30f58d0             addss    xmm2, xmm0
0000000142ce87c8  f30f100488           movss    xmm0, dword ptr [rax + rcx*4]
0000000142ce87cd  0fc6c000             shufps   xmm0, xmm0, 0
0000000142ce87d1  0fc6d200             shufps   xmm2, xmm2, 0
0000000142ce87d5  0f5cd0               subps    xmm2, xmm0
0000000142ce87d8  410f28c1             movaps   xmm0, xmm9
0000000142ce87dc  0f57c7               xorps    xmm0, xmm7
0000000142ce87df  0f59d0               mulps    xmm2, xmm0
0000000142ce87e2  0f5ff2               maxps    xmm6, xmm2
0000000142ce87e5  0f59f5               mulps    xmm6, xmm5
0000000142ce87e8  420f583402           addps    xmm6, xmmword ptr [rdx + r8]
0000000142ce87ed  420f113402           movups   xmmword ptr [rdx + r8], xmm6
0000000142ce87f2  488b8398010000       mov      rax, qword ptr [rbx + 0x198]
0000000142ce87f9  410f112400           movups   xmmword ptr [r8 + rax], xmm4
0000000142ce87fe  488b83a0010000       mov      rax, qword ptr [rbx + 0x1a0]
0000000142ce8805  410f112c00           movups   xmmword ptr [r8 + rax], xmm5
0000000142ce880a  0f2835efc12900       movaps   xmm6, xmmword ptr [rip + 0x29c1ef]
0000000142ce8811  0fbf83e4000000       movsx    eax, word ptr [rbx + 0xe4]
0000000142ce8818  ffc7                 inc      edi
0000000142ce881a  4983c104             add      r9, 4
0000000142ce881e  4983c202             add      r10, 2
0000000142ce8822  4983c010             add      r8, 0x10
0000000142ce8826  3bf8                 cmp      edi, eax
0000000142ce8828  0f8c42ffffff         jl       0x142ce8770
0000000142ce882e  440f288424f0000000   movaps   xmm8, xmmword ptr [rsp + 0xf0]
0000000142ce8837  0f28bc2400010000     movaps   xmm7, xmmword ptr [rsp + 0x100]
0000000142ce883f  0f28b42410010000     movaps   xmm6, xmmword ptr [rsp + 0x110]
0000000142ce8847  488bbc2450010000     mov      rdi, qword ptr [rsp + 0x150]
0000000142ce884f  440f288c24e0000000   movaps   xmm9, xmmword ptr [rsp + 0xe0]
0000000142ce8858  4881c430010000       add      rsp, 0x130
0000000142ce885f  5b                   pop      rbx
0000000142ce8860  c3                   ret      
