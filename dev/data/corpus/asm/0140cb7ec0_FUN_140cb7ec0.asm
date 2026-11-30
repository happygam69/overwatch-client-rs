; 0x140cb7ec0..0x140cb83a6 linear .pdata disassembly
0000000140cb7ec0  4055                 push     rbp
0000000140cb7ec2  53                   push     rbx
0000000140cb7ec3  56                   push     rsi
0000000140cb7ec4  57                   push     rdi
0000000140cb7ec5  4154                 push     r12
0000000140cb7ec7  4155                 push     r13
0000000140cb7ec9  4157                 push     r15
0000000140cb7ecb  488d6c24d9           lea      rbp, [rsp - 0x27]
0000000140cb7ed0  4881ec90000000       sub      rsp, 0x90
0000000140cb7ed7  498bf8               mov      rdi, r8
0000000140cb7eda  4c8d4d6f             lea      r9, [rbp + 0x6f]
0000000140cb7ede  4c8bfa               mov      r15, rdx
0000000140cb7ee1  4c8d457f             lea      r8, [rbp + 0x7f]
0000000140cb7ee5  488bf1               mov      rsi, rcx
0000000140cb7ee8  488d55cf             lea      rdx, [rbp - 0x31]
0000000140cb7eec  488d4dc7             lea      rcx, [rbp - 0x39]
0000000140cb7ef0  e88ba03401           call     0x142001f80
0000000140cb7ef5  448b556f             mov      r10d, dword ptr [rbp + 0x6f]
0000000140cb7ef9  49bc3333333333333333 movabs   r12, 0x3333333333333333
0000000140cb7f03  8b4d7f               mov      ecx, dword ptr [rbp + 0x7f]
0000000140cb7f06  49bd5555555555555555 movabs   r13, 0x5555555555555555
0000000140cb7f10  4f8b8cd710010000     mov      r9, qword ptr [r15 + r10*8 + 0x110]
0000000140cb7f18  498bd9               mov      rbx, r9
0000000140cb7f1b  4c234dcf             and      r9, qword ptr [rbp - 0x31]
0000000140cb7f1f  48235dc7             and      rbx, qword ptr [rbp - 0x39]
0000000140cb7f23  498bc1               mov      rax, r9
0000000140cb7f26  48d1e8               shr      rax, 1
0000000140cb7f29  4923c5               and      rax, r13
0000000140cb7f2c  48d3eb               shr      rbx, cl
0000000140cb7f2f  4c2bc8               sub      r9, rax
0000000140cb7f32  498bc1               mov      rax, r9
0000000140cb7f35  4d23cc               and      r9, r12
0000000140cb7f38  48c1e802             shr      rax, 2
0000000140cb7f3c  4923c4               and      rax, r12
0000000140cb7f3f  4903c1               add      rax, r9
0000000140cb7f42  488bc8               mov      rcx, rax
0000000140cb7f45  48c1e904             shr      rcx, 4
0000000140cb7f49  4803c8               add      rcx, rax
0000000140cb7f4c  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
0000000140cb7f56  4823c8               and      rcx, rax
0000000140cb7f59  48b80101010101010101 movabs   rax, 0x101010101010101
0000000140cb7f63  480fafc8             imul     rcx, rax
0000000140cb7f67  430fb6843a30010000   movzx    eax, byte ptr [r10 + r15 + 0x130]
0000000140cb7f70  48c1e938             shr      rcx, 0x38
0000000140cb7f74  4803c8               add      rcx, rax
0000000140cb7f77  498b8780000000       mov      rax, qword ptr [r15 + 0x80]
0000000140cb7f7e  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000140cb7f82  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
0000000140cb7f8c  48c1ca38             ror      rdx, 0x38
0000000140cb7f90  488d4db7             lea      rcx, [rbp - 0x49]
0000000140cb7f94  4803d0               add      rdx, rax
0000000140cb7f97  488b05fa15ec02       mov      rax, qword ptr [rip + 0x2ec15fa]
0000000140cb7f9e  48339098010000       xor      rdx, qword ptr [rax + 0x198]
0000000140cb7fa5  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
0000000140cb7faf  4833d0               xor      rdx, rax
0000000140cb7fb2  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
0000000140cb7fbc  482bd0               sub      rdx, rax
0000000140cb7fbf  0fb6052d01b902       movzx    eax, byte ptr [rip + 0x2b9012d]
0000000140cb7fc6  4833d0               xor      rdx, rax
0000000140cb7fc9  488955b7             mov      qword ptr [rbp - 0x49], rdx
0000000140cb7fcd  e86eb488ff           call     0x140543440
0000000140cb7fd2  80e5ff               and      ch, 0xff
0000000140cb7fd5  7310                 jae      0x140cb7fe7
0000000140cb7fd7  6690                 nop      
0000000140cb7fd9  6690                 nop      
0000000140cb7fdb  c6c0d3               mov      al, 0xd3
0000000140cb7fde  f6db                 neg      bl
0000000140cb7fe0  80e9c0               sub      cl, 0xc0
0000000140cb7fe3  c6c502               mov      ch, 2
0000000140cb7fe6  e8731a0100           call     0x140cc9a5e
0000000140cb7feb  83c7a5               add      edi, -0x5b
0000000140cb7fee  81ef90731ace         sub      edi, 0xce1a7390
0000000140cb7ff4  80c5bc               add      ch, 0xbc
0000000140cb7ff7  81c3776dfdbf         add      ebx, 0xbffd6d77
0000000140cb7ffd  83c24a               add      edx, 0x4a
0000000140cb8000  81eff39073ea         sub      edi, 0xea7390f3
0000000140cb8006  699cb1a9714b69488b45b7 imul     ebx, dword ptr [rcx + rsi*4 + 0x694b71a9], 0xb7458b48
0000000140cb8011  f7db                 neg      ebx
0000000140cb8013  488bc8               mov      rcx, rax
0000000140cb8016  48c1e815             shr      rax, 0x15
0000000140cb801a  48c1e12b             shl      rcx, 0x2b
0000000140cb801e  480bc8               or       rcx, rax
0000000140cb8021  4863c3               movsxd   rax, ebx
0000000140cb8024  4885c8               test     rax, rcx
0000000140cb8027  750f                 jne      0x140cb8038
0000000140cb8029  0f2805104d5d02       movaps   xmm0, xmmword ptr [rip + 0x25d4d10]
0000000140cb8030  0f1106               movups   xmmword ptr [rsi], xmm0
0000000140cb8033  e959030000           jmp      0x140cb8391
0000000140cb8038  4c89b424d0000000     mov      qword ptr [rsp + 0xd0], r14
0000000140cb8040  4c8d4d6f             lea      r9, [rbp + 0x6f]
0000000140cb8044  4c8d457f             lea      r8, [rbp + 0x7f]
0000000140cb8048  0f29b42480000000     movaps   xmmword ptr [rsp + 0x80], xmm6
0000000140cb8050  488d55c7             lea      rdx, [rbp - 0x39]
0000000140cb8054  488d4dcf             lea      rcx, [rbp - 0x31]
0000000140cb8058  e8c311ffff           call     0x140ca9220
0000000140cb805d  448b456f             mov      r8d, dword ptr [rbp + 0x6f]
0000000140cb8061  8b4d7f               mov      ecx, dword ptr [rbp + 0x7f]
0000000140cb8064  4b8b94c710010000     mov      rdx, qword ptr [r15 + r8*8 + 0x110]
0000000140cb806c  4c8bf2               mov      r14, rdx
0000000140cb806f  482355c7             and      rdx, qword ptr [rbp - 0x39]
0000000140cb8073  4c2375cf             and      r14, qword ptr [rbp - 0x31]
0000000140cb8077  488bc2               mov      rax, rdx
0000000140cb807a  48d1e8               shr      rax, 1
0000000140cb807d  4923c5               and      rax, r13
0000000140cb8080  49d3ee               shr      r14, cl
0000000140cb8083  482bd0               sub      rdx, rax
0000000140cb8086  488bc2               mov      rax, rdx
0000000140cb8089  4923d4               and      rdx, r12
0000000140cb808c  48c1e802             shr      rax, 2
0000000140cb8090  4923c4               and      rax, r12
0000000140cb8093  4803c2               add      rax, rdx
0000000140cb8096  488bc8               mov      rcx, rax
0000000140cb8099  48c1e904             shr      rcx, 4
0000000140cb809d  4803c8               add      rcx, rax
0000000140cb80a0  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
0000000140cb80aa  4823c8               and      rcx, rax
0000000140cb80ad  48b80101010101010101 movabs   rax, 0x101010101010101
0000000140cb80b7  480fafc8             imul     rcx, rax
0000000140cb80bb  430fb6843830010000   movzx    eax, byte ptr [r8 + r15 + 0x130]
0000000140cb80c4  48c1e938             shr      rcx, 0x38
0000000140cb80c8  4803c8               add      rcx, rax
0000000140cb80cb  498b8780000000       mov      rax, qword ptr [r15 + 0x80]
0000000140cb80d2  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000140cb80d6  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
0000000140cb80e0  48c1ca38             ror      rdx, 0x38
0000000140cb80e4  488d4db7             lea      rcx, [rbp - 0x49]
0000000140cb80e8  4803d0               add      rdx, rax
0000000140cb80eb  488b05a614ec02       mov      rax, qword ptr [rip + 0x2ec14a6]
0000000140cb80f2  48339098010000       xor      rdx, qword ptr [rax + 0x198]
0000000140cb80f9  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
0000000140cb8103  4833d0               xor      rdx, rax
0000000140cb8106  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
0000000140cb8110  482bd0               sub      rdx, rax
0000000140cb8113  0fb605d9ffb802       movzx    eax, byte ptr [rip + 0x2b8ffd9]
0000000140cb811a  4833d0               xor      rdx, rax
0000000140cb811d  488955b7             mov      qword ptr [rbp - 0x49], rdx
0000000140cb8121  e81ab388ff           call     0x140543440
0000000140cb8126  66660f1f840000000000 nop      word ptr [rax + rax]
0000000140cb8130  a947fc7336           test     eax, 0x3673fc47
0000000140cb8135  c0fe00               sar      dh, 0
0000000140cb8138  73f9                 jae      0x140cb8133
0000000140cb813a  90                   nop      
0000000140cb813b  90                   nop      
0000000140cb813c  0f8d51130100         jge      0x140cc9493
0000000140cb8142  81ed02431b89         sub      ebp, 0x891b4302
0000000140cb8148  81c3234ab11a         add      ebx, 0x1ab14a23
0000000140cb814e  80efbd               sub      bh, 0xbd
0000000140cb8151  5e                   pop      rsi
0000000140cb8152  0f841f790000         je       0x140cbfa77
0000000140cb8158  c7c5773e7834         mov      ebp, 0x34783e77
0000000140cb815e  80ebf1               sub      bl, 0xf1
0000000140cb8161  80eb4b               sub      bl, 0x4b
0000000140cb8164  839b410d4161e0       sbb      dword ptr [rbx + 0x61410d41], -0x20
0000000140cb816b  488b45b7             mov      rax, qword ptr [rbp - 0x49]
0000000140cb816f  41f7de               neg      r14d
0000000140cb8172  488bd8               mov      rbx, rax
0000000140cb8175  48c1e815             shr      rax, 0x15
0000000140cb8179  48c1e32b             shl      rbx, 0x2b
0000000140cb817d  480bd8               or       rbx, rax
0000000140cb8180  4963c6               movsxd   rax, r14d
0000000140cb8183  4c8bb424d0000000     mov      r14, qword ptr [rsp + 0xd0]
0000000140cb818b  4823d8               and      rbx, rax
0000000140cb818e  7438                 je       0x140cb81c8
0000000140cb8190  4885ff               test     rdi, rdi
0000000140cb8193  750c                 jne      0x140cb81a1
0000000140cb8195  488dbbd0100000       lea      rdi, [rbx + 0x10d0]
0000000140cb819c  4885ff               test     rdi, rdi
0000000140cb819f  7427                 je       0x140cb81c8
0000000140cb81a1  488d55d7             lea      rdx, [rbp - 0x29]
0000000140cb81a5  488bcf               mov      rcx, rdi
0000000140cb81a8  e8c364feff           call     0x140c9e670
0000000140cb81ad  4c8bc7               mov      r8, rdi
0000000140cb81b0  488d55b7             lea      rdx, [rbp - 0x49]
0000000140cb81b4  488bcb               mov      rcx, rbx
0000000140cb81b7  0f1030               movups   xmm6, xmmword ptr [rax]
0000000140cb81ba  e8f1f3feff           call     0x140ca75b0
0000000140cb81bf  0f5875b7             addps    xmm6, xmmword ptr [rbp - 0x49]
0000000140cb81c3  e9be010000           jmp      0x140cb8386
0000000140cb81c8  4c8d4d6f             lea      r9, [rbp + 0x6f]
0000000140cb81cc  4c8d457f             lea      r8, [rbp + 0x7f]
0000000140cb81d0  488d55c7             lea      rdx, [rbp - 0x39]
0000000140cb81d4  488d4dcf             lea      rcx, [rbp - 0x31]
0000000140cb81d8  e8a39d3401           call     0x142001f80
0000000140cb81dd  8b556f               mov      edx, dword ptr [rbp + 0x6f]
0000000140cb81e0  8b4d7f               mov      ecx, dword ptr [rbp + 0x7f]
0000000140cb81e3  488b7dcf             mov      rdi, qword ptr [rbp - 0x31]
0000000140cb81e7  498b84d710010000     mov      rax, qword ptr [r15 + rdx*8 + 0x110]
0000000140cb81ef  4823f8               and      rdi, rax
0000000140cb81f2  48d3ef               shr      rdi, cl
0000000140cb81f5  488b4dc7             mov      rcx, qword ptr [rbp - 0x39]
0000000140cb81f9  4823c8               and      rcx, rax
0000000140cb81fc  488bc1               mov      rax, rcx
0000000140cb81ff  48d1e8               shr      rax, 1
0000000140cb8202  4923c5               and      rax, r13
0000000140cb8205  482bc8               sub      rcx, rax
0000000140cb8208  488bc1               mov      rax, rcx
0000000140cb820b  4923cc               and      rcx, r12
0000000140cb820e  48c1e802             shr      rax, 2
0000000140cb8212  4923c4               and      rax, r12
0000000140cb8215  4803c1               add      rax, rcx
0000000140cb8218  488bc8               mov      rcx, rax
0000000140cb821b  48c1e904             shr      rcx, 4
0000000140cb821f  4803c8               add      rcx, rax
0000000140cb8222  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
0000000140cb822c  4823c8               and      rcx, rax
0000000140cb822f  48b80101010101010101 movabs   rax, 0x101010101010101
0000000140cb8239  480fafc8             imul     rcx, rax
0000000140cb823d  420fb6843a30010000   movzx    eax, byte ptr [rdx + r15 + 0x130]
0000000140cb8246  48c1e938             shr      rcx, 0x38
0000000140cb824a  4803c8               add      rcx, rax
0000000140cb824d  498b8780000000       mov      rax, qword ptr [r15 + 0x80]
0000000140cb8254  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000140cb8258  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
0000000140cb8262  48c1ca38             ror      rdx, 0x38
0000000140cb8266  488d4db7             lea      rcx, [rbp - 0x49]
0000000140cb826a  4803d0               add      rdx, rax
0000000140cb826d  488b052413ec02       mov      rax, qword ptr [rip + 0x2ec1324]
0000000140cb8274  48339098010000       xor      rdx, qword ptr [rax + 0x198]
0000000140cb827b  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
0000000140cb8285  4833d0               xor      rdx, rax
0000000140cb8288  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
0000000140cb8292  482bd0               sub      rdx, rax
0000000140cb8295  0fb60557feb802       movzx    eax, byte ptr [rip + 0x2b8fe57]
0000000140cb829c  4833d0               xor      rdx, rax
0000000140cb829f  488955b7             mov      qword ptr [rbp - 0x49], rdx
0000000140cb82a3  e898b188ff           call     0x140543440
0000000140cb82a8  0f1f840000000000     nop      dword ptr [rax + rax]
0000000140cb82b0  7b1f                 jnp      0x140cb82d1
0000000140cb82b2  86e4                 xchg     ah, ah
0000000140cb82b4  7a06                 jp       0x140cb82bc
0000000140cb82b6  90                   nop      
0000000140cb82b7  90                   nop      
0000000140cb82b8  81c1ee57eb24         add      ecx, 0x24eb57ee
0000000140cb82be  c7c78c907b27         mov      edi, 0x277b908c
0000000140cb82c4  e89d2d0000           call     0x140cbb066
0000000140cb82c9  83c1de               add      ecx, -0x22
0000000140cb82cc  c6c075               mov      al, 0x75
0000000140cb82cf  0f8d7bee0100         jge      0x140cd7150
0000000140cb82d5  80ed9b               sub      ch, 0x9b
0000000140cb82d8  f6df                 neg      bh
0000000140cb82da  83c6e4               add      esi, -0x1c
0000000140cb82dd  c6c5c9               mov      ch, 0xc9
0000000140cb82e0  81c0907a067c         add      eax, 0x7c067a90
0000000140cb82e6  6babce67a3488b       imul     ebp, dword ptr [rbx + 0x48a367ce], -0x75
0000000140cb82ed  45b7f7               mov      r15b, 0xf7
0000000140cb82f0  df488b               fisttp   word ptr [rax - 0x75]
0000000140cb82f3  d848c1               fmul     dword ptr [rax - 0x3f]
0000000140cb82f6  e81548c1e3           call     0x1248ccb10
0000000140cb82fb  2b480b               sub      ecx, dword ptr [rax + 0xb]
0000000140cb82fe  d84863               fmul     dword ptr [rax + 0x63]
0000000140cb8301  c7                   .byte    0xc7
0000000140cb8302  4823d8               and      rbx, rax
0000000140cb8305  4883bb9802000000     cmp      qword ptr [rbx + 0x298], 0
0000000140cb830d  7470                 je       0x140cb837f
0000000140cb830f  488d55e7             lea      rdx, [rbp - 0x19]
0000000140cb8313  488bcb               mov      rcx, rbx
0000000140cb8316  e875283401           call     0x141ffab90
0000000140cb831b  0f284de7             movaps   xmm1, xmmword ptr [rbp - 0x19]
0000000140cb831f  0f2865f7             movaps   xmm4, xmmword ptr [rbp - 9]
0000000140cb8323  0f28d9               movaps   xmm3, xmm1
0000000140cb8326  0f59a3f0000000       mulps    xmm4, xmmword ptr [rbx + 0xf0]
0000000140cb832d  0fc6d9d2             shufps   xmm3, xmm1, 0xd2
0000000140cb8331  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000140cb8335  0f28d4               movaps   xmm2, xmm4
0000000140cb8338  0f28c4               movaps   xmm0, xmm4
0000000140cb833b  0fc6d4d2             shufps   xmm2, xmm4, 0xd2
0000000140cb833f  0fc6c4c9             shufps   xmm0, xmm4, 0xc9
0000000140cb8343  0f59d1               mulps    xmm2, xmm1
0000000140cb8346  0f59c3               mulps    xmm0, xmm3
0000000140cb8349  0f5cd0               subps    xmm2, xmm0
0000000140cb834c  f30f1045f3           movss    xmm0, dword ptr [rbp - 0xd]
0000000140cb8351  0fc6c000             shufps   xmm0, xmm0, 0
0000000140cb8355  0f59c4               mulps    xmm0, xmm4
0000000140cb8358  0f58d0               addps    xmm2, xmm0
0000000140cb835b  0f28f2               movaps   xmm6, xmm2
0000000140cb835e  0fc6f2d2             shufps   xmm6, xmm2, 0xd2
0000000140cb8362  0f59f1               mulps    xmm6, xmm1
0000000140cb8365  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000140cb8369  0f59d3               mulps    xmm2, xmm3
0000000140cb836c  0f5cf2               subps    xmm6, xmm2
0000000140cb836f  0f59350a4a5d02       mulps    xmm6, xmmword ptr [rip + 0x25d4a0a]
0000000140cb8376  0f58f4               addps    xmm6, xmm4
0000000140cb8379  0f587507             addps    xmm6, xmmword ptr [rbp + 7]
0000000140cb837d  eb07                 jmp      0x140cb8386
0000000140cb837f  0f10b3f0000000       movups   xmm6, xmmword ptr [rbx + 0xf0]
0000000140cb8386  0f1136               movups   xmmword ptr [rsi], xmm6
0000000140cb8389  0f28b42480000000     movaps   xmm6, xmmword ptr [rsp + 0x80]
0000000140cb8391  488bc6               mov      rax, rsi
0000000140cb8394  4881c490000000       add      rsp, 0x90
0000000140cb839b  415f                 pop      r15
0000000140cb839d  415d                 pop      r13
0000000140cb839f  415c                 pop      r12
0000000140cb83a1  5f                   pop      rdi
0000000140cb83a2  5e                   pop      rsi
0000000140cb83a3  5b                   pop      rbx
0000000140cb83a4  5d                   pop      rbp
0000000140cb83a5  c3                   ret      
