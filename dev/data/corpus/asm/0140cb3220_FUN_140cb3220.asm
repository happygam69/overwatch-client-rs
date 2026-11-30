; 0x140cb3220..0x140cb3380 linear .pdata disassembly
0000000140cb3220  48895c2410           mov      qword ptr [rsp + 0x10], rbx
0000000140cb3225  4889742418           mov      qword ptr [rsp + 0x18], rsi
0000000140cb322a  57                   push     rdi
0000000140cb322b  4883ec60             sub      rsp, 0x60
0000000140cb322f  4883b9d81a000000     cmp      qword ptr [rcx + 0x1ad8], 0
0000000140cb3237  418bf1               mov      esi, r9d
0000000140cb323a  418bd8               mov      ebx, r8d
0000000140cb323d  488bf9               mov      rdi, rcx
0000000140cb3240  0f8427010000         je       0x140cb336d
0000000140cb3246  e895990000           call     0x140cbcbe0
0000000140cb324b  488bcf               mov      rcx, rdi
0000000140cb324e  e87dd10000           call     0x140cc03d0
0000000140cb3253  85db                 test     ebx, ebx
0000000140cb3255  7428                 je       0x140cb327f
0000000140cb3257  83eb01               sub      ebx, 1
0000000140cb325a  741c                 je       0x140cb3278
0000000140cb325c  83eb01               sub      ebx, 1
0000000140cb325f  7410                 je       0x140cb3271
0000000140cb3261  83fb01               cmp      ebx, 1
0000000140cb3264  0f8503010000         jne      0x140cb336d
0000000140cb326a  b825000000           mov      eax, 0x25
0000000140cb326f  eb13                 jmp      0x140cb3284
0000000140cb3271  b824000000           mov      eax, 0x24
0000000140cb3276  eb0c                 jmp      0x140cb3284
0000000140cb3278  b823000000           mov      eax, 0x23
0000000140cb327d  eb05                 jmp      0x140cb3284
0000000140cb327f  b822000000           mov      eax, 0x22
0000000140cb3284  4883bfd81a000000     cmp      qword ptr [rdi + 0x1ad8], 0
0000000140cb328c  488b9c2490000000     mov      rbx, qword ptr [rsp + 0x90]
0000000140cb3294  48896c2470           mov      qword ptr [rsp + 0x70], rbp
0000000140cb3299  8bac2498000000       mov      ebp, dword ptr [rsp + 0x98]
0000000140cb32a0  747b                 je       0x140cb331d
0000000140cb32a2  f30f108424a0000000   movss    xmm0, dword ptr [rsp + 0xa0]
0000000140cb32ab  488d0d6ece4502       lea      rcx, [rip + 0x245ce6e]
0000000140cb32b2  f30f108c24a8000000   movss    xmm1, dword ptr [rsp + 0xa8]
0000000140cb32bb  488d542420           lea      rdx, [rsp + 0x20]
0000000140cb32c0  8974244c             mov      dword ptr [rsp + 0x4c], esi
0000000140cb32c4  488db770080000       lea      rsi, [rdi + 0x870]
0000000140cb32cb  f30f11442450         movss    dword ptr [rsp + 0x50], xmm0
0000000140cb32d1  f30f108424b0000000   movss    xmm0, dword ptr [rsp + 0xb0]
0000000140cb32da  48894c2420           mov      qword ptr [rsp + 0x20], rcx
0000000140cb32df  488bce               mov      rcx, rsi
0000000140cb32e2  f30f11442438         movss    dword ptr [rsp + 0x38], xmm0
0000000140cb32e8  f30f114c2454         movss    dword ptr [rsp + 0x54], xmm1
0000000140cb32ee  c7442440ffffffff     mov      dword ptr [rsp + 0x40], 0xffffffff
0000000140cb32f6  c744242803000000     mov      dword ptr [rsp + 0x28], 3
0000000140cb32fe  48895c2430           mov      qword ptr [rsp + 0x30], rbx
0000000140cb3303  896c243c             mov      dword ptr [rsp + 0x3c], ebp
0000000140cb3307  89442448             mov      dword ptr [rsp + 0x48], eax
0000000140cb330b  e8d0ccffff           call     0x140caffe0
0000000140cb3310  488b07               mov      rax, qword ptr [rdi]
0000000140cb3313  b201                 mov      dl, 1
0000000140cb3315  488bcf               mov      rcx, rdi
0000000140cb3318  ff5068               call     qword ptr [rax + 0x68]
0000000140cb331b  eb07                 jmp      0x140cb3324
0000000140cb331d  488db770080000       lea      rsi, [rdi + 0x870]
0000000140cb3324  ffc5                 inc      ebp
0000000140cb3326  4883bfd81a000000     cmp      qword ptr [rdi + 0x1ad8], 0
0000000140cb332e  7438                 je       0x140cb3368
0000000140cb3330  8b4608               mov      eax, dword ptr [rsi + 8]
0000000140cb3333  83e801               sub      eax, 1
0000000140cb3336  7825                 js       0x140cb335d
0000000140cb3338  4863c8               movsxd   rcx, eax
0000000140cb333b  486bc138             imul     rax, rcx, 0x38
0000000140cb333f  480306               add      rax, qword ptr [rsi]
0000000140cb3342  83780803             cmp      dword ptr [rax + 8], 3
0000000140cb3346  7506                 jne      0x140cb334e
0000000140cb3348  48395810             cmp      qword ptr [rax + 0x10], rbx
0000000140cb334c  740c                 je       0x140cb335a
0000000140cb334e  4883e838             sub      rax, 0x38
0000000140cb3352  4883e901             sub      rcx, 1
0000000140cb3356  79ea                 jns      0x140cb3342
0000000140cb3358  eb03                 jmp      0x140cb335d
0000000140cb335a  896820               mov      dword ptr [rax + 0x20], ebp
0000000140cb335d  488b07               mov      rax, qword ptr [rdi]
0000000140cb3360  b201                 mov      dl, 1
0000000140cb3362  488bcf               mov      rcx, rdi
0000000140cb3365  ff5068               call     qword ptr [rax + 0x68]
0000000140cb3368  488b6c2470           mov      rbp, qword ptr [rsp + 0x70]
0000000140cb336d  488b5c2478           mov      rbx, qword ptr [rsp + 0x78]
0000000140cb3372  488bb42480000000     mov      rsi, qword ptr [rsp + 0x80]
0000000140cb337a  4883c460             add      rsp, 0x60
0000000140cb337e  5f                   pop      rdi
0000000140cb337f  c3                   ret      
