; 0x140652690..0x140652953 linear .pdata disassembly
0000000140652690  48894c2408           mov      qword ptr [rsp + 8], rcx
0000000140652695  55                   push     rbp
0000000140652696  53                   push     rbx
0000000140652697  56                   push     rsi
0000000140652698  57                   push     rdi
0000000140652699  4154                 push     r12
000000014065269b  4157                 push     r15
000000014065269d  488d6c24e8           lea      rbp, [rsp - 0x18]
00000001406526a2  4881ec18010000       sub      rsp, 0x118
00000001406526a9  4c8b0550e1ae03       mov      r8, qword ptr [rip + 0x3aee150]
00000001406526b0  488bf9               mov      rdi, rcx
00000001406526b3  4c8b6110             mov      r12, qword ptr [rcx + 0x10]
00000001406526b7  498bc0               mov      rax, r8
00000001406526ba  482b4118             sub      rax, qword ptr [rcx + 0x18]
00000001406526be  4963542428           movsxd   rdx, dword ptr [r12 + 0x28]
00000001406526c3  48014120             add      qword ptr [rcx + 0x20], rax
00000001406526c7  4c8bfa               mov      r15, rdx
00000001406526ca  4c894118             mov      qword ptr [rcx + 0x18], r8
00000001406526ce  85d2                 test     edx, edx
00000001406526d0  0f8e60020000         jle      0x140652936
00000001406526d6  33f6                 xor      esi, esi
00000001406526d8  8bde                 mov      ebx, esi
00000001406526da  660f1f440000         nop      word ptr [rax + rax]
00000001406526e0  498b442420           mov      rax, qword ptr [r12 + 0x20]
00000001406526e5  488b5710             mov      rdx, qword ptr [rdi + 0x10]
00000001406526e9  4881c298000000       add      rdx, 0x98
00000001406526f0  488b0cd8             mov      rcx, qword ptr [rax + rbx*8]
00000001406526f4  488b01               mov      rax, qword ptr [rcx]
00000001406526f7  ff5048               call     qword ptr [rax + 0x48]
00000001406526fa  84c0                 test     al, al
00000001406526fc  750d                 jne      0x14065270b
00000001406526fe  48ffc3               inc      rbx
0000000140652701  493bdf               cmp      rbx, r15
0000000140652704  7cda                 jl       0x1406526e0
0000000140652706  e92b020000           jmp      0x140652936
000000014065270b  40387730             cmp      byte ptr [rdi + 0x30], sil
000000014065270f  740e                 je       0x14065271f
0000000140652711  488b4728             mov      rax, qword ptr [rdi + 0x28]
0000000140652715  48394720             cmp      qword ptr [rdi + 0x20], rax
0000000140652719  0f8217020000         jb       0x140652936
000000014065271f  488b4f28             mov      rcx, qword ptr [rdi + 0x28]
0000000140652723  488d5560             lea      rdx, [rbp + 0x60]
0000000140652727  488b4720             mov      rax, qword ptr [rdi + 0x20]
000000014065272b  482bc1               sub      rax, rcx
000000014065272e  4c89b42410010000     mov      qword ptr [rsp + 0x110], r14
0000000140652736  483bc1               cmp      rax, rcx
0000000140652739  480f42c8             cmovb    rcx, rax
000000014065273d  48894f20             mov      qword ptr [rdi + 0x20], rcx
0000000140652741  488b4f10             mov      rcx, qword ptr [rdi + 0x10]
0000000140652745  8b8198000000         mov      eax, dword ptr [rcx + 0x98]
000000014065274b  894560               mov      dword ptr [rbp + 0x60], eax
000000014065274e  488b4910             mov      rcx, qword ptr [rcx + 0x10]
0000000140652752  e82926d101           call     0x142364d80
0000000140652757  488b4f10             mov      rcx, qword ptr [rdi + 0x10]
000000014065275b  488d5560             lea      rdx, [rbp + 0x60]
000000014065275f  448bf0               mov      r14d, eax
0000000140652762  488b4910             mov      rcx, qword ptr [rcx + 0x10]
0000000140652766  e82526d101           call     0x142364d90
000000014065276b  8bd8                 mov      ebx, eax
000000014065276d  4585f6               test     r14d, r14d
0000000140652770  0f84b8010000         je       0x14065292e
0000000140652776  8b0d3c032003         mov      ecx, dword ptr [rip + 0x320033c]
000000014065277c  394d60               cmp      dword ptr [rbp + 0x60], ecx
000000014065277f  0f84a9010000         je       0x14065292e
0000000140652785  488d4c2430           lea      rcx, [rsp + 0x30]
000000014065278a  4c89ac2458010000     mov      qword ptr [rsp + 0x158], r13
0000000140652792  e8c9846500           call     0x140caac60
0000000140652797  0f57c0               xorps    xmm0, xmm0
000000014065279a  8974246c             mov      dword ptr [rsp + 0x6c], esi
000000014065279e  33c0                 xor      eax, eax
00000001406527a0  48897588             mov      qword ptr [rbp - 0x78], rsi
00000001406527a4  4889442460           mov      qword ptr [rsp + 0x60], rax
00000001406527a9  8b053959b303         mov      eax, dword ptr [rip + 0x3b35939]
00000001406527af  89442470             mov      dword ptr [rsp + 0x70], eax
00000001406527b3  89442474             mov      dword ptr [rsp + 0x74], eax
00000001406527b7  8b4560               mov      eax, dword ptr [rbp + 0x60]
00000001406527ba  89442458             mov      dword ptr [rsp + 0x58], eax
00000001406527be  0f114590             movups   xmmword ptr [rbp - 0x70], xmm0
00000001406527c2  895c2468             mov      dword ptr [rsp + 0x68], ebx
00000001406527c6  0f1145a0             movups   xmmword ptr [rbp - 0x60], xmm0
00000001406527ca  0f1145b0             movups   xmmword ptr [rbp - 0x50], xmm0
00000001406527ce  0f1145c0             movups   xmmword ptr [rbp - 0x40], xmm0
00000001406527d2  0f1145d0             movups   xmmword ptr [rbp - 0x30], xmm0
00000001406527d6  0f1145e0             movups   xmmword ptr [rbp - 0x20], xmm0
00000001406527da  0f1145f0             movups   xmmword ptr [rbp - 0x10], xmm0
00000001406527de  0f114500             movups   xmmword ptr [rbp], xmm0
00000001406527e2  f30f7f442478         movdqu   xmmword ptr [rsp + 0x78], xmm0
00000001406527e8  e833220402           call     0x142694a20
00000001406527ed  448b442448           mov      r8d, dword ptr [rsp + 0x48]
00000001406527f2  8bfe                 mov      edi, esi
00000001406527f4  0fb64c2440           movzx    ecx, byte ptr [rsp + 0x40]
00000001406527f9  4c8bee               mov      r13, rsi
00000001406527fc  4889442460           mov      qword ptr [rsp + 0x60], rax
0000000140652801  413bf6               cmp      esi, r14d
0000000140652804  7352                 jae      0x140652858
0000000140652806  498b442420           mov      rax, qword ptr [r12 + 0x20]
000000014065280b  488d5590             lea      rdx, [rbp - 0x70]
000000014065280f  0fb6d9               movzx    ebx, cl
0000000140652812  458bce               mov      r9d, r14d
0000000140652815  4103d8               add      ebx, r8d
0000000140652818  442bce               sub      r9d, esi
000000014065281b  4c8d442430           lea      r8, [rsp + 0x30]
0000000140652820  4a8b0ce8             mov      rcx, qword ptr [rax + r13*8]
0000000140652824  4863c7               movsxd   rax, edi
0000000140652827  488d14c2             lea      rdx, [rdx + rax*8]
000000014065282b  488b01               mov      rax, qword ptr [rcx]
000000014065282e  4889542420           mov      qword ptr [rsp + 0x20], rdx
0000000140652833  488d542458           lea      rdx, [rsp + 0x58]
0000000140652838  ff5038               call     qword ptr [rax + 0x38]
000000014065283b  0fb64c2440           movzx    ecx, byte ptr [rsp + 0x40]
0000000140652840  ffc7                 inc      edi
0000000140652842  448b442448           mov      r8d, dword ptr [rsp + 0x48]
0000000140652847  8bc1                 mov      eax, ecx
0000000140652849  2bc3                 sub      eax, ebx
000000014065284b  49ffc5               inc      r13
000000014065284e  4103c0               add      eax, r8d
0000000140652851  03f0                 add      esi, eax
0000000140652853  4d3bef               cmp      r13, r15
0000000140652856  7ca9                 jl       0x140652801
0000000140652858  4c8bac2458010000     mov      r13, qword ptr [rsp + 0x158]
0000000140652860  488b7d50             mov      rdi, qword ptr [rbp + 0x50]
0000000140652864  84c9                 test     cl, cl
0000000140652866  7479                 je       0x1406528e1
0000000140652868  8b542444             mov      edx, dword ptr [rsp + 0x44]
000000014065286c  418bc0               mov      eax, r8d
000000014065286f  c1e803               shr      eax, 3
0000000140652872  83c008               add      eax, 8
0000000140652875  3bc2                 cmp      eax, edx
0000000140652877  763e                 jbe      0x1406528b7
0000000140652879  8d98ff000000         lea      ebx, [rax + 0xff]
000000014065287f  81e300ffffff         and      ebx, 0xffffff00
0000000140652885  85d2                 test     edx, edx
0000000140652887  740e                 je       0x140652897
0000000140652889  488b4c2430           mov      rcx, qword ptr [rsp + 0x30]
000000014065288e  8bd3                 mov      edx, ebx
0000000140652890  e8cb3e5601           call     0x141bb6760
0000000140652895  eb08                 jmp      0x14065289f
0000000140652897  488bcb               mov      rcx, rbx
000000014065289a  e861824c01           call     0x141b1ab00
000000014065289f  448b442448           mov      r8d, dword ptr [rsp + 0x48]
00000001406528a4  4c8bc8               mov      r9, rax
00000001406528a7  0fb64c2440           movzx    ecx, byte ptr [rsp + 0x40]
00000001406528ac  4889442430           mov      qword ptr [rsp + 0x30], rax
00000001406528b1  895c2444             mov      dword ptr [rsp + 0x44], ebx
00000001406528b5  eb05                 jmp      0x1406528bc
00000001406528b7  4c8b4c2430           mov      r9, qword ptr [rsp + 0x30]
00000001406528bc  418bc0               mov      eax, r8d
00000001406528bf  ba01000000           mov      edx, 1
00000001406528c4  48d3e2               shl      rdx, cl
00000001406528c7  48ffca               dec      rdx
00000001406528ca  4823542438           and      rdx, qword ptr [rsp + 0x38]
00000001406528cf  48c1e803             shr      rax, 3
00000001406528d3  4a891408             mov      qword ptr [rax + r9], rdx
00000001406528d7  448b442448           mov      r8d, dword ptr [rsp + 0x48]
00000001406528dc  0fb64c2440           movzx    ecx, byte ptr [rsp + 0x40]
00000001406528e1  4c8b4c2430           mov      r9, qword ptr [rsp + 0x30]
00000001406528e6  418d5007             lea      edx, [r8 + 7]
00000001406528ea  0fb6c1               movzx    eax, cl
00000001406528ed  4c8d4550             lea      r8, [rbp + 0x50]
00000001406528f1  03d0                 add      edx, eax
00000001406528f3  c644244000           mov      byte ptr [rsp + 0x40], 0
00000001406528f8  488b4710             mov      rax, qword ptr [rdi + 0x10]
00000001406528fc  83e2f8               and      edx, 0xfffffff8
00000001406528ff  89542448             mov      dword ptr [rsp + 0x48], edx
0000000140652903  c1ea03               shr      edx, 3
0000000140652906  488b4810             mov      rcx, qword ptr [rax + 0x10]
000000014065290a  488d4590             lea      rax, [rbp - 0x70]
000000014065290e  4889442428           mov      qword ptr [rsp + 0x28], rax
0000000140652913  89542420             mov      dword ptr [rsp + 0x20], edx
0000000140652917  488d5560             lea      rdx, [rbp + 0x60]
000000014065291b  c6455001             mov      byte ptr [rbp + 0x50], 1
000000014065291f  e8bc26d101           call     0x142364fe0
0000000140652924  488d4c2430           lea      rcx, [rsp + 0x30]
0000000140652929  e8028a6101           call     0x141c6b330
000000014065292e  4c8bb42410010000     mov      r14, qword ptr [rsp + 0x110]
0000000140652936  488b4710             mov      rax, qword ptr [rdi + 0x10]
000000014065293a  488b4810             mov      rcx, qword ptr [rax + 0x10]
000000014065293e  e8ad23d101           call     0x142364cf0
0000000140652943  4881c418010000       add      rsp, 0x118
000000014065294a  415f                 pop      r15
000000014065294c  415c                 pop      r12
000000014065294e  5f                   pop      rdi
000000014065294f  5e                   pop      rsi
0000000140652950  5b                   pop      rbx
0000000140652951  5d                   pop      rbp
0000000140652952  c3                   ret      
