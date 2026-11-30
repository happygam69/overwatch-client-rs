; 0x140cba030..0x140cba65d linear .pdata disassembly
0000000140cba030  4055                 push     rbp
0000000140cba032  53                   push     rbx
0000000140cba033  56                   push     rsi
0000000140cba034  57                   push     rdi
0000000140cba035  4155                 push     r13
0000000140cba037  4157                 push     r15
0000000140cba039  488d6c24d1           lea      rbp, [rsp - 0x2f]
0000000140cba03e  4881ecf8000000       sub      rsp, 0xf8
0000000140cba045  410f1001             movups   xmm0, xmmword ptr [r9]
0000000140cba049  4c8db9d0100000       lea      r15, [rcx + 0x10d0]
0000000140cba050  0f114260             movups   xmmword ptr [rdx + 0x60], xmm0
0000000140cba054  488bf2               mov      rsi, rdx
0000000140cba057  488bf9               mov      rdi, rcx
0000000140cba05a  4c89b424e8000000     mov      qword ptr [rsp + 0xe8], r14
0000000140cba062  488d542440           lea      rdx, [rsp + 0x40]
0000000140cba067  498bcf               mov      rcx, r15
0000000140cba06a  4d8bf1               mov      r14, r9
0000000140cba06d  4d8be8               mov      r13, r8
0000000140cba070  e88b52feff           call     0x140c9f300
0000000140cba075  0f1000               movups   xmm0, xmmword ptr [rax]
0000000140cba078  0f1106               movups   xmmword ptr [rsi], xmm0
0000000140cba07b  418b07               mov      eax, dword ptr [r15]
0000000140cba07e  0f10a7c0000000       movups   xmm4, xmmword ptr [rdi + 0xc0]
0000000140cba085  0fbae017             bt       eax, 0x17
0000000140cba089  730f                 jae      0x140cba09a
0000000140cba08b  0f116610             movups   xmmword ptr [rsi + 0x10], xmm4
0000000140cba08f  0f57c0               xorps    xmm0, xmm0
0000000140cba092  0f57d2               xorps    xmm2, xmm2
0000000140cba095  e9b7000000           jmp      0x140cba151
0000000140cba09a  a90c008000           test     eax, 0x80000c
0000000140cba09f  750e                 jne      0x140cba0af
0000000140cba0a1  41807e4000           cmp      byte ptr [r14 + 0x40], 0
0000000140cba0a6  7407                 je       0x140cba0af
0000000140cba0a8  410f105e10           movups   xmm3, xmmword ptr [r14 + 0x10]
0000000140cba0ad  eb03                 jmp      0x140cba0b2
0000000140cba0af  0f28dc               movaps   xmm3, xmm4
0000000140cba0b2  33d2                 xor      edx, edx
0000000140cba0b4  0f115e10             movups   xmmword ptr [rsi + 0x10], xmm3
0000000140cba0b8  418b0f               mov      ecx, dword ptr [r15]
0000000140cba0bb  498d8720010000       lea      rax, [r15 + 0x120]
0000000140cba0c2  81e180000000         and      ecx, 0x80
0000000140cba0c8  480f44c2             cmove    rax, rdx
0000000140cba0cc  4885c0               test     rax, rax
0000000140cba0cf  7454                 je       0x140cba125
0000000140cba0d1  85c9                 test     ecx, ecx
0000000140cba0d3  488d8710120000       lea      rax, [rdi + 0x1210]
0000000140cba0da  ba20000000           mov      edx, 0x20
0000000140cba0df  480f44c2             cmove    rax, rdx
0000000140cba0e3  0fb608               movzx    ecx, byte ptr [rax]
0000000140cba0e6  80f904               cmp      cl, 4
0000000140cba0e9  740c                 je       0x140cba0f7
0000000140cba0eb  8d41fe               lea      eax, [rcx - 2]
0000000140cba0ee  a8fc                 test     al, 0xfc
0000000140cba0f0  7533                 jne      0x140cba125
0000000140cba0f2  80f904               cmp      cl, 4
0000000140cba0f5  742e                 je       0x140cba125
0000000140cba0f7  0f108f50110000       movups   xmm1, xmmword ptr [rdi + 0x1150]
0000000140cba0fe  0f59cb               mulps    xmm1, xmm3
0000000140cba101  0f28d1               movaps   xmm2, xmm1
0000000140cba104  0f28c1               movaps   xmm0, xmm1
0000000140cba107  0fc6c100             shufps   xmm0, xmm1, 0
0000000140cba10b  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000140cba10f  0f58d0               addps    xmm2, xmm0
0000000140cba112  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000140cba116  0f58d1               addps    xmm2, xmm1
0000000140cba119  0f28c2               movaps   xmm0, xmm2
0000000140cba11c  0fc6c000             shufps   xmm0, xmm0, 0
0000000140cba120  0f59c3               mulps    xmm0, xmm3
0000000140cba123  eb2c                 jmp      0x140cba151
0000000140cba125  0f108f50110000       movups   xmm1, xmmword ptr [rdi + 0x1150]
0000000140cba12c  0f59cc               mulps    xmm1, xmm4
0000000140cba12f  0f28d1               movaps   xmm2, xmm1
0000000140cba132  0f28c1               movaps   xmm0, xmm1
0000000140cba135  0fc6c100             shufps   xmm0, xmm1, 0
0000000140cba139  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000140cba13d  0f58d0               addps    xmm2, xmm0
0000000140cba140  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000140cba144  0f58d1               addps    xmm2, xmm1
0000000140cba147  0f28c2               movaps   xmm0, xmm2
0000000140cba14a  0fc6c000             shufps   xmm0, xmm0, 0
0000000140cba14e  0f59c4               mulps    xmm0, xmm4
0000000140cba151  488bce               mov      rcx, rsi
0000000140cba154  488d542440           lea      rdx, [rsp + 0x40]
0000000140cba159  b888000000           mov      eax, 0x88
0000000140cba15e  f30f111401           movss    dword ptr [rcx + rax], xmm2
0000000140cba163  498bcf               mov      rcx, r15
0000000140cba166  0f114620             movups   xmmword ptr [rsi + 0x20], xmm0
0000000140cba16a  e89151feff           call     0x140c9f300
0000000140cba16f  488d5e70             lea      rbx, [rsi + 0x70]
0000000140cba173  488bcf               mov      rcx, rdi
0000000140cba176  0f1000               movups   xmm0, xmmword ptr [rax]
0000000140cba179  0f5c4620             subps    xmm0, xmmword ptr [rsi + 0x20]
0000000140cba17d  0f114630             movups   xmmword ptr [rsi + 0x30], xmm0
0000000140cba181  410fb64640           movzx    eax, byte ptr [r14 + 0x40]
0000000140cba186  888698000000         mov      byte ptr [rsi + 0x98], al
0000000140cba18c  410f104620           movups   xmm0, xmmword ptr [r14 + 0x20]
0000000140cba191  0f1103               movups   xmmword ptr [rbx], xmm0
0000000140cba194  e817d1feff           call     0x140ca72b0
0000000140cba199  0f2f05e0752c02       comiss   xmm0, dword ptr [rip + 0x22c75e0]
0000000140cba1a0  0f86d0030000         jbe      0x140cba576
0000000140cba1a6  0f29b424d0000000     movaps   xmmword ptr [rsp + 0xd0], xmm6
0000000140cba1ae  41b805000000         mov      r8d, 5
0000000140cba1b4  0f28f0               movaps   xmm6, xmm0
0000000140cba1b7  488bd3               mov      rdx, rbx
0000000140cba1ba  0f1003               movups   xmm0, xmmword ptr [rbx]
0000000140cba1bd  488bcf               mov      rcx, rdi
0000000140cba1c0  0fc6f600             shufps   xmm6, xmm6, 0
0000000140cba1c4  0f5ec6               divps    xmm0, xmm6
0000000140cba1c7  0f1103               movups   xmmword ptr [rbx], xmm0
0000000140cba1ca  e84199ffff           call     0x140cb3b10
0000000140cba1cf  0f1003               movups   xmm0, xmmword ptr [rbx]
0000000140cba1d2  0f59c6               mulps    xmm0, xmm6
0000000140cba1d5  0f1103               movups   xmmword ptr [rbx], xmm0
0000000140cba1d8  84c0                 test     al, al
0000000140cba1da  0f848e030000         je       0x140cba56e
0000000140cba1e0  498b4e38             mov      rcx, qword ptr [r14 + 0x38]
0000000140cba1e4  410fb65640           movzx    edx, byte ptr [r14 + 0x40]
0000000140cba1e9  410f104610           movups   xmm0, xmmword ptr [r14 + 0x10]
0000000140cba1ee  410f104e20           movups   xmm1, xmmword ptr [r14 + 0x20]
0000000140cba1f3  418b4630             mov      eax, dword ptr [r14 + 0x30]
0000000140cba1f7  458b4634             mov      r8d, dword ptr [r14 + 0x34]
0000000140cba1fb  48894dbf             mov      qword ptr [rbp - 0x41], rcx
0000000140cba1ff  410fb64e41           movzx    ecx, byte ptr [r14 + 0x41]
0000000140cba204  884dc8               mov      byte ptr [rbp - 0x38], cl
0000000140cba207  410fb64e42           movzx    ecx, byte ptr [r14 + 0x42]
0000000140cba20c  884dc9               mov      byte ptr [rbp - 0x37], cl
0000000140cba20f  410fb64e43           movzx    ecx, byte ptr [r14 + 0x43]
0000000140cba214  440f298424b0000000   movaps   xmmword ptr [rsp + 0xb0], xmm8
0000000140cba21d  450f1006             movups   xmm8, xmmword ptr [r14]
0000000140cba221  884dca               mov      byte ptr [rbp - 0x36], cl
0000000140cba224  440f294587           movaps   xmmword ptr [rbp - 0x79], xmm8
0000000140cba229  0f294597             movaps   xmmword ptr [rbp - 0x69], xmm0
0000000140cba22d  0f294da7             movaps   xmmword ptr [rbp - 0x59], xmm1
0000000140cba231  8945b7               mov      dword ptr [rbp - 0x49], eax
0000000140cba234  448945bb             mov      dword ptr [rbp - 0x45], r8d
0000000140cba238  8855c7               mov      byte ptr [rbp - 0x39], dl
0000000140cba23b  84d2                 test     dl, dl
0000000140cba23d  0f85d8010000         jne      0x140cba41b
0000000140cba243  488b5f08             mov      rbx, qword ptr [rdi + 8]
0000000140cba247  4c8d4d67             lea      r9, [rbp + 0x67]
0000000140cba24b  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
0000000140cba255  4c89a424f0000000     mov      qword ptr [rsp + 0xf0], r12
0000000140cba25d  4803d8               add      rbx, rax
0000000140cba260  4c8d456f             lea      r8, [rbp + 0x6f]
0000000140cba264  48c1cb22             ror      rbx, 0x22
0000000140cba268  488d542430           lea      rdx, [rsp + 0x30]
0000000140cba26d  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
0000000140cba277  488d4d7f             lea      rcx, [rbp + 0x7f]
0000000140cba27b  4833d8               xor      rbx, rax
0000000140cba27e  48c1cb2b             ror      rbx, 0x2b
0000000140cba282  e809e73501           call     0x142018990
0000000140cba287  448b4567             mov      r8d, dword ptr [rbp + 0x67]
0000000140cba28b  8b4d6f               mov      ecx, dword ptr [rbp + 0x6f]
0000000140cba28e  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
0000000140cba296  4c8be2               mov      r12, rdx
0000000140cba299  4823542430           and      rdx, qword ptr [rsp + 0x30]
0000000140cba29e  4c23657f             and      r12, qword ptr [rbp + 0x7f]
0000000140cba2a2  488bc2               mov      rax, rdx
0000000140cba2a5  48d1e8               shr      rax, 1
0000000140cba2a8  49d3ec               shr      r12, cl
0000000140cba2ab  48b95555555555555555 movabs   rcx, 0x5555555555555555
0000000140cba2b5  4823c1               and      rax, rcx
0000000140cba2b8  48b93333333333333333 movabs   rcx, 0x3333333333333333
0000000140cba2c2  482bd0               sub      rdx, rax
0000000140cba2c5  488bc2               mov      rax, rdx
0000000140cba2c8  4823d1               and      rdx, rcx
0000000140cba2cb  48c1e802             shr      rax, 2
0000000140cba2cf  4823c1               and      rax, rcx
0000000140cba2d2  4803c2               add      rax, rdx
0000000140cba2d5  488bc8               mov      rcx, rax
0000000140cba2d8  48c1e904             shr      rcx, 4
0000000140cba2dc  4803c8               add      rcx, rax
0000000140cba2df  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
0000000140cba2e9  4823c8               and      rcx, rax
0000000140cba2ec  48b80101010101010101 movabs   rax, 0x101010101010101
0000000140cba2f6  480fafc8             imul     rcx, rax
0000000140cba2fa  410fb6841830010000   movzx    eax, byte ptr [r8 + rbx + 0x130]
0000000140cba303  48c1e938             shr      rcx, 0x38
0000000140cba307  4803c8               add      rcx, rax
0000000140cba30a  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
0000000140cba311  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000140cba315  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
0000000140cba31f  48c1ca38             ror      rdx, 0x38
0000000140cba323  488d4d77             lea      rcx, [rbp + 0x77]
0000000140cba327  4803d0               add      rdx, rax
0000000140cba32a  488b0567f2eb02       mov      rax, qword ptr [rip + 0x2ebf267]
0000000140cba331  48339098010000       xor      rdx, qword ptr [rax + 0x198]
0000000140cba338  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
0000000140cba342  4833d0               xor      rdx, rax
0000000140cba345  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
0000000140cba34f  482bd0               sub      rdx, rax
0000000140cba352  0fb6059addb802       movzx    eax, byte ptr [rip + 0x2b8dd9a]
0000000140cba359  4833d0               xor      rdx, rax
0000000140cba35c  48895577             mov      qword ptr [rbp + 0x77], rdx
0000000140cba360  e8db9088ff           call     0x140543440
0000000140cba365  6666660f1f840000000000 nop      word ptr [rax + rax]
0000000140cba370  7e29                 jle      0x140cba39b
0000000140cba372  c0ea00               shr      dl, 0
0000000140cba375  7f29                 jg       0x140cba3a0
0000000140cba377  90                   nop      
0000000140cba378  90                   nop      
0000000140cba379  6690                 nop      
0000000140cba37b  5d                   pop      rbp
0000000140cba37c  80c686               add      dh, 0x86
0000000140cba37f  81e869907f26         sub      eax, 0x267f9069
0000000140cba385  81eac5bd9fa5         sub      edx, 0xa59fbdc5
0000000140cba38b  80eba8               sub      bl, 0xa8
0000000140cba38e  0f31                 rdtsc    
0000000140cba390  f6dd                 neg      ch
0000000140cba392  83c7eb               add      edi, -0x15
0000000140cba395  80c595               add      ch, 0x95
0000000140cba398  c7c37e907e0d         mov      ebx, 0xd7e907e
0000000140cba39e  0f887f070100         js       0x140ccab23
0000000140cba3a4  8391a536147fd7       adc      dword ptr [rcx + 0x7f1436a5], -0x29
0000000140cba3ab  488b4577             mov      rax, qword ptr [rbp + 0x77]
0000000140cba3af  41f7dc               neg      r12d
0000000140cba3b2  488bc8               mov      rcx, rax
0000000140cba3b5  48c1e815             shr      rax, 0x15
0000000140cba3b9  48c1e12b             shl      rcx, 0x2b
0000000140cba3bd  480bc8               or       rcx, rax
0000000140cba3c0  4963c4               movsxd   rax, r12d
0000000140cba3c3  4c8ba424f0000000     mov      r12, qword ptr [rsp + 0xf0]
0000000140cba3cb  4823c8               and      rcx, rax
0000000140cba3ce  7409                 je       0x140cba3d9
0000000140cba3d0  0fb781bc000000       movzx    eax, word ptr [rcx + 0xbc]
0000000140cba3d7  eb05                 jmp      0x140cba3de
0000000140cba3d9  b801000000           mov      eax, 1
0000000140cba3de  f30f101d56a72c02     movss    xmm3, dword ptr [rip + 0x22ca756]
0000000140cba3e6  4c8d4567             lea      r8, [rbp + 0x67]
0000000140cba3ea  488d5587             lea      rdx, [rbp - 0x79]
0000000140cba3ee  66894567             mov      word ptr [rbp + 0x67], ax
0000000140cba3f2  488bcf               mov      rcx, rdi
0000000140cba3f5  c644242001           mov      byte ptr [rsp + 0x20], 1
0000000140cba3fa  e8c1e2ffff           call     0x140cb86c0
0000000140cba3ff  0fb655c7             movzx    edx, byte ptr [rbp - 0x39]
0000000140cba403  488d5e70             lea      rbx, [rsi + 0x70]
0000000140cba407  448b45bb             mov      r8d, dword ptr [rbp - 0x45]
0000000140cba40b  8b45b7               mov      eax, dword ptr [rbp - 0x49]
0000000140cba40e  440f284587           movaps   xmm8, xmmword ptr [rbp - 0x79]
0000000140cba413  84d2                 test     dl, dl
0000000140cba415  0f844a010000         je       0x140cba565
0000000140cba41b  0f29bc24c0000000     movaps   xmmword ptr [rsp + 0xc0], xmm7
0000000140cba423  440f298c24a0000000   movaps   xmmword ptr [rsp + 0xa0], xmm9
0000000140cba42c  3b4778               cmp      eax, dword ptr [rdi + 0x78]
0000000140cba42f  7552                 jne      0x140cba483
0000000140cba431  443b477c             cmp      r8d, dword ptr [rdi + 0x7c]
0000000140cba435  754c                 jne      0x140cba483
0000000140cba437  0f1087c0000000       movups   xmm0, xmmword ptr [rdi + 0xc0]
0000000140cba43e  488d542440           lea      rdx, [rsp + 0x40]
0000000140cba443  0f108f90000000       movups   xmm1, xmmword ptr [rdi + 0x90]
0000000140cba44a  488bcf               mov      rcx, rdi
0000000140cba44d  0f10b780000000       movups   xmm6, xmmword ptr [rdi + 0x80]
0000000140cba454  0f29442440           movaps   xmmword ptr [rsp + 0x40], xmm0
0000000140cba459  0f294c2430           movaps   xmmword ptr [rsp + 0x30], xmm1
0000000140cba45e  e89db8feff           call     0x140ca5d00
0000000140cba463  488d542430           lea      rdx, [rsp + 0x30]
0000000140cba468  488bcf               mov      rcx, rdi
0000000140cba46b  e890b8feff           call     0x140ca5d00
0000000140cba470  0f287c2430           movaps   xmm7, xmmword ptr [rsp + 0x30]
0000000140cba475  0f58fe               addps    xmm7, xmm6
0000000140cba478  410f5cf8             subps    xmm7, xmm8
0000000140cba47c  0f597c2440           mulps    xmm7, xmmword ptr [rsp + 0x40]
0000000140cba481  eb2c                 jmp      0x140cba4af
0000000140cba483  4c8d4587             lea      r8, [rbp - 0x79]
0000000140cba487  488bcf               mov      rcx, rdi
0000000140cba48a  488d542440           lea      rdx, [rsp + 0x40]
0000000140cba48f  e86cd2feff           call     0x140ca7700
0000000140cba494  488b8fd81a0000       mov      rcx, qword ptr [rdi + 0x1ad8]
0000000140cba49b  e8202a0002           call     0x142cbcec0
0000000140cba4a0  0f28f8               movaps   xmm7, xmm0
0000000140cba4a3  0f5c7c2440           subps    xmm7, xmmword ptr [rsp + 0x40]
0000000140cba4a8  0f59bfc0000000       mulps    xmm7, xmmword ptr [rdi + 0xc0]
0000000140cba4af  440f28c7             movaps   xmm8, xmm7
0000000140cba4b3  440f28cf             movaps   xmm9, xmm7
0000000140cba4b7  440fc6c7aa           shufps   xmm8, xmm7, 0xaa
0000000140cba4bc  488bcf               mov      rcx, rdi
0000000140cba4bf  440fc6cf55           shufps   xmm9, xmm7, 0x55
0000000140cba4c4  0fc6ff00             shufps   xmm7, xmm7, 0
0000000140cba4c8  e823d1feff           call     0x140ca75f0
0000000140cba4cd  0f10b7c0000000       movups   xmm6, xmmword ptr [rdi + 0xc0]
0000000140cba4d4  410f58f9             addps    xmm7, xmm9
0000000140cba4d8  0f104e70             movups   xmm1, xmmword ptr [rsi + 0x70]
0000000140cba4dc  0f28d8               movaps   xmm3, xmm0
0000000140cba4df  410f105620           movups   xmm2, xmmword ptr [r14 + 0x20]
0000000140cba4e4  440f288c24a0000000   movaps   xmm9, xmmword ptr [rsp + 0xa0]
0000000140cba4ed  0f59ce               mulps    xmm1, xmm6
0000000140cba4f0  0f59d6               mulps    xmm2, xmm6
0000000140cba4f3  410f58f8             addps    xmm7, xmm8
0000000140cba4f7  0f28e1               movaps   xmm4, xmm1
0000000140cba4fa  0f28c1               movaps   xmm0, xmm1
0000000140cba4fd  0fc6c100             shufps   xmm0, xmm1, 0
0000000140cba501  0fc6e155             shufps   xmm4, xmm1, 0x55
0000000140cba505  f30f5cdf             subss    xmm3, xmm7
0000000140cba509  0f28bc24c0000000     movaps   xmm7, xmmword ptr [rsp + 0xc0]
0000000140cba511  0f58e0               addps    xmm4, xmm0
0000000140cba514  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000140cba518  0f28c2               movaps   xmm0, xmm2
0000000140cba51b  0fc6c200             shufps   xmm0, xmm2, 0
0000000140cba51f  0f58e1               addps    xmm4, xmm1
0000000140cba522  0f28ca               movaps   xmm1, xmm2
0000000140cba525  0fc6ca55             shufps   xmm1, xmm2, 0x55
0000000140cba529  0f58c8               addps    xmm1, xmm0
0000000140cba52c  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000140cba530  0f57c0               xorps    xmm0, xmm0
0000000140cba533  f30f10c3             movss    xmm0, xmm3
0000000140cba537  0f58ca               addps    xmm1, xmm2
0000000140cba53a  0f57d2               xorps    xmm2, xmm2
0000000140cba53d  f30f10d1             movss    xmm2, xmm1
0000000140cba541  0f57c9               xorps    xmm1, xmm1
0000000140cba544  f30f5dc2             minss    xmm0, xmm2
0000000140cba548  f30f10cc             movss    xmm1, xmm4
0000000140cba54c  f30f5fc8             maxss    xmm1, xmm0
0000000140cba550  f30f5ccc             subss    xmm1, xmm4
0000000140cba554  0f28c1               movaps   xmm0, xmm1
0000000140cba557  0fc6c000             shufps   xmm0, xmm0, 0
0000000140cba55b  0f59c6               mulps    xmm0, xmm6
0000000140cba55e  0f584670             addps    xmm0, xmmword ptr [rsi + 0x70]
0000000140cba562  0f1103               movups   xmmword ptr [rbx], xmm0
0000000140cba565  440f288424b0000000   movaps   xmm8, xmmword ptr [rsp + 0xb0]
0000000140cba56e  0f28b424d0000000     movaps   xmm6, xmmword ptr [rsp + 0xd0]
0000000140cba576  80be9b00000000       cmp      byte ptr [rsi + 0x9b], 0
0000000140cba57d  4c8bb424e8000000     mov      r14, qword ptr [rsp + 0xe8]
0000000140cba585  0f84a4000000         je       0x140cba62f
0000000140cba58b  498bcf               mov      rcx, r15
0000000140cba58e  e89d3efeff           call     0x140c9e430
0000000140cba593  488d542440           lea      rdx, [rsp + 0x40]
0000000140cba598  f30f11868c000000     movss    dword ptr [rsi + 0x8c], xmm0
0000000140cba5a0  498bcf               mov      rcx, r15
0000000140cba5a3  e8b83cfeff           call     0x140c9e260
0000000140cba5a8  4c8d442430           lea      r8, [rsp + 0x30]
0000000140cba5ad  488d5640             lea      rdx, [rsi + 0x40]
0000000140cba5b1  488d4c2440           lea      rcx, [rsp + 0x40]
0000000140cba5b6  e805bcfa00           call     0x141c661c0
0000000140cba5bb  0f104e40             movups   xmm1, xmmword ptr [rsi + 0x40]
0000000140cba5bf  0f28542430           movaps   xmm2, xmmword ptr [rsp + 0x30]
0000000140cba5c4  0f28c1               movaps   xmm0, xmm1
0000000140cba5c7  0f28da               movaps   xmm3, xmm2
0000000140cba5ca  0fc6c1d2             shufps   xmm0, xmm1, 0xd2
0000000140cba5ce  0fc6dac9             shufps   xmm3, xmm2, 0xc9
0000000140cba5d2  0fc6d2d2             shufps   xmm2, xmm2, 0xd2
0000000140cba5d6  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000140cba5da  0f59d1               mulps    xmm2, xmm1
0000000140cba5dd  0f59d8               mulps    xmm3, xmm0
0000000140cba5e0  0f5cda               subps    xmm3, xmm2
0000000140cba5e3  0f28cb               movaps   xmm1, xmm3
0000000140cba5e6  0f59cb               mulps    xmm1, xmm3
0000000140cba5e9  0f28d1               movaps   xmm2, xmm1
0000000140cba5ec  0f28c1               movaps   xmm0, xmm1
0000000140cba5ef  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000140cba5f3  0fc6c100             shufps   xmm0, xmm1, 0
0000000140cba5f7  0f58d0               addps    xmm2, xmm0
0000000140cba5fa  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000140cba5fe  0f58d1               addps    xmm2, xmm1
0000000140cba601  0f52ca               rsqrtps  xmm1, xmm2
0000000140cba604  0f28c1               movaps   xmm0, xmm1
0000000140cba607  0f59c1               mulps    xmm0, xmm1
0000000140cba60a  0f590def614502       mulps    xmm1, xmmword ptr [rip + 0x24561ef]
0000000140cba611  0f59c2               mulps    xmm0, xmm2
0000000140cba614  0f2815c5614502       movaps   xmm2, xmmword ptr [rip + 0x24561c5]
0000000140cba61b  0f5cd0               subps    xmm2, xmm0
0000000140cba61e  0f59d1               mulps    xmm2, xmm1
0000000140cba621  0f59d3               mulps    xmm2, xmm3
0000000140cba624  0f571525275d02       xorps    xmm2, xmmword ptr [rip + 0x25d2725]
0000000140cba62b  0f115650             movups   xmmword ptr [rsi + 0x50], xmm2
0000000140cba62f  418b4500             mov      eax, dword ptr [r13]
0000000140cba633  488bd6               mov      rdx, rsi
0000000140cba636  898680000000         mov      dword ptr [rsi + 0x80], eax
0000000140cba63c  488bcf               mov      rcx, rdi
0000000140cba63f  418b4504             mov      eax, dword ptr [r13 + 4]
0000000140cba643  898684000000         mov      dword ptr [rsi + 0x84], eax
0000000140cba649  4881c4f8000000       add      rsp, 0xf8
0000000140cba650  415f                 pop      r15
0000000140cba652  415d                 pop      r13
0000000140cba654  5f                   pop      rdi
0000000140cba655  5e                   pop      rsi
0000000140cba656  5b                   pop      rbx
0000000140cba657  5d                   pop      rbp
0000000140cba658  e9839fffff           jmp      0x140cb45e0
