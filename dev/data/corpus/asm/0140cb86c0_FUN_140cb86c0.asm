; 0x140cb86c0..0x140cba02b linear .pdata disassembly
0000000140cb86c0  488bc4               mov      rax, rsp
0000000140cb86c3  48895820             mov      qword ptr [rax + 0x20], rbx
0000000140cb86c7  55                   push     rbp
0000000140cb86c8  56                   push     rsi
0000000140cb86c9  57                   push     rdi
0000000140cb86ca  4154                 push     r12
0000000140cb86cc  4155                 push     r13
0000000140cb86ce  4156                 push     r14
0000000140cb86d0  4157                 push     r15
0000000140cb86d2  488da828f4ffff       lea      rbp, [rax - 0xbd8]
0000000140cb86d9  4881eca00c0000       sub      rsp, 0xca0
0000000140cb86e0  0f2970b8             movaps   xmmword ptr [rax - 0x48], xmm6
0000000140cb86e4  0f2978a8             movaps   xmmword ptr [rax - 0x58], xmm7
0000000140cb86e8  440f294098           movaps   xmmword ptr [rax - 0x68], xmm8
0000000140cb86ed  440f294888           movaps   xmmword ptr [rax - 0x78], xmm9
0000000140cb86f2  440f299078ffffff     movaps   xmmword ptr [rax - 0x88], xmm10
0000000140cb86fa  440f299868ffffff     movaps   xmmword ptr [rax - 0x98], xmm11
0000000140cb8702  440f29a058ffffff     movaps   xmmword ptr [rax - 0xa8], xmm12
0000000140cb870a  440f29a848ffffff     movaps   xmmword ptr [rax - 0xb8], xmm13
0000000140cb8712  440f29b038ffffff     movaps   xmmword ptr [rax - 0xc8], xmm14
0000000140cb871a  440f29b828ffffff     movaps   xmmword ptr [rax - 0xd8], xmm15
0000000140cb8722  488b0517d8e002       mov      rax, qword ptr [rip + 0x2e0d817]
0000000140cb8729  4833c4               xor      rax, rsp
0000000140cb872c  488985f00a0000       mov      qword ptr [rbp + 0xaf0], rax
0000000140cb8733  440f28d3             movaps   xmm10, xmm3
0000000140cb8737  4c894530             mov      qword ptr [rbp + 0x30], r8
0000000140cb873b  f3440f115500         movss    dword ptr [rbp], xmm10
0000000140cb8741  488bf2               mov      rsi, rdx
0000000140cb8744  488bf9               mov      rdi, rcx
0000000140cb8747  e8b4ecfeff           call     0x140ca7400
0000000140cb874c  440f28c0             movaps   xmm8, xmm0
0000000140cb8750  e87b4ca101           call     0x1426cd3d0
0000000140cb8755  488b8fd81a0000       mov      rcx, qword ptr [rdi + 0x1ad8]
0000000140cb875c  f30f1145c0           movss    dword ptr [rbp - 0x40], xmm0
0000000140cb8761  e85a470002           call     0x142cbcec0
0000000140cb8766  0f108f40110000       movups   xmm1, xmmword ptr [rdi + 0x1140]
0000000140cb876d  4c8d4520             lea      r8, [rbp + 0x20]
0000000140cb8771  488d5540             lea      rdx, [rbp + 0x40]
0000000140cb8775  0f294d20             movaps   xmmword ptr [rbp + 0x20], xmm1
0000000140cb8779  488bcf               mov      rcx, rdi
0000000140cb877c  0f28f0               movaps   xmm6, xmm0
0000000140cb877f  e87ceffeff           call     0x140ca7700
0000000140cb8784  f787d01000000c008000 test     dword ptr [rdi + 0x10d0], 0x80000c
0000000140cb878e  0f5c7540             subps    xmm6, xmmword ptr [rbp + 0x40]
0000000140cb8792  f3440f103d35232c02   movss    xmm15, dword ptr [rip + 0x22c2335]
0000000140cb879b  0f59b7c0000000       mulps    xmm6, xmmword ptr [rdi + 0xc0]
0000000140cb87a2  440f28ee             movaps   xmm13, xmm6
0000000140cb87a6  0f28c6               movaps   xmm0, xmm6
0000000140cb87a9  440fc6ee55           shufps   xmm13, xmm6, 0x55
0000000140cb87ae  0fc6c600             shufps   xmm0, xmm6, 0
0000000140cb87b2  440f58e8             addps    xmm13, xmm0
0000000140cb87b6  0fc6f6aa             shufps   xmm6, xmm6, 0xaa
0000000140cb87ba  440f58ee             addps    xmm13, xmm6
0000000140cb87be  440f296d20           movaps   xmmword ptr [rbp + 0x20], xmm13
0000000140cb87c3  7409                 je       0x140cb87ce
0000000140cb87c5  450f57e4             xorps    xmm12, xmm12
0000000140cb87c9  e9af000000           jmp      0x140cb887d
0000000140cb87ce  488bcf               mov      rcx, rdi
0000000140cb87d1  e85aecfeff           call     0x140ca7430
0000000140cb87d6  0f109750110000       movups   xmm2, xmmword ptr [rdi + 0x1150]
0000000140cb87dd  0f28e8               movaps   xmm5, xmm0
0000000140cb87e0  0f59d2               mulps    xmm2, xmm2
0000000140cb87e3  0f57e4               xorps    xmm4, xmm4
0000000140cb87e6  0f28da               movaps   xmm3, xmm2
0000000140cb87e9  0f28ca               movaps   xmm1, xmm2
0000000140cb87ec  0fc6da55             shufps   xmm3, xmm2, 0x55
0000000140cb87f0  0fc6ca00             shufps   xmm1, xmm2, 0
0000000140cb87f4  0f58d9               addps    xmm3, xmm1
0000000140cb87f7  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000140cb87fb  0f58da               addps    xmm3, xmm2
0000000140cb87fe  410f2fdf             comiss   xmm3, xmm15
0000000140cb8802  7634                 jbe      0x140cb8838
0000000140cb8804  0f2815d57f4502       movaps   xmm2, xmmword ptr [rip + 0x2457fd5]
0000000140cb880b  f30f10e3             movss    xmm4, xmm3
0000000140cb880f  0f28dc               movaps   xmm3, xmm4
0000000140cb8812  0f28cc               movaps   xmm1, xmm4
0000000140cb8815  f30f52dc             rsqrtss  xmm3, xmm4
0000000140cb8819  0f28c3               movaps   xmm0, xmm3
0000000140cb881c  f30f59c3             mulss    xmm0, xmm3
0000000140cb8820  f30f591dd87f4502     mulss    xmm3, dword ptr [rip + 0x2457fd8]
0000000140cb8828  f30f59c8             mulss    xmm1, xmm0
0000000140cb882c  f30f5cd1             subss    xmm2, xmm1
0000000140cb8830  f30f59d3             mulss    xmm2, xmm3
0000000140cb8834  f30f59e2             mulss    xmm4, xmm2
0000000140cb8838  0f28c4               movaps   xmm0, xmm4
0000000140cb883b  488bcf               mov      rcx, rdi
0000000140cb883e  0f28f8               movaps   xmm7, xmm0
0000000140cb8841  0f57c0               xorps    xmm0, xmm0
0000000140cb8844  f30f10c5             movss    xmm0, xmm5
0000000140cb8848  f30f5df8             minss    xmm7, xmm0
0000000140cb884c  f30f593dd4c22c02     mulss    xmm7, dword ptr [rip + 0x22cc2d4]
0000000140cb8854  e857eafeff           call     0x140ca72b0
0000000140cb8859  0f28f0               movaps   xmm6, xmm0
0000000140cb885c  410f28c0             movaps   xmm0, xmm8
0000000140cb8860  e82b61a201           call     0x1426de990
0000000140cb8865  f30f59f0             mulss    xmm6, xmm0
0000000140cb8869  f30f59fe             mulss    xmm7, xmm6
0000000140cb886d  0f28cf               movaps   xmm1, xmm7
0000000140cb8870  440f28e1             movaps   xmm12, xmm1
0000000140cb8874  f3440f5fa7cc050000   maxss    xmm12, dword ptr [rdi + 0x5cc]
0000000140cb887d  488d5510             lea      rdx, [rbp + 0x10]
0000000140cb8881  450f57c0             xorps    xmm8, xmm8
0000000140cb8885  488d8fd0100000       lea      rcx, [rdi + 0x10d0]
0000000140cb888c  f3450f58e2           addss    xmm12, xmm10
0000000140cb8891  e8da5dfeff           call     0x140c9e670
0000000140cb8896  0f280563c12c02       movaps   xmm0, xmmword ptr [rip + 0x22cc163]
0000000140cb889d  488d95d0000000       lea      rdx, [rbp + 0xd0]
0000000140cb88a4  488b8fd81a0000       mov      rcx, qword ptr [rdi + 0x1ad8]
0000000140cb88ab  0f2985d0000000       movaps   xmmword ptr [rbp + 0xd0], xmm0
0000000140cb88b2  0f2985e0000000       movaps   xmmword ptr [rbp + 0xe0], xmm0
0000000140cb88b9  c785f000000000000000 mov      dword ptr [rbp + 0xf0], 0
0000000140cb88c3  c785f4000000ffffffff mov      dword ptr [rbp + 0xf4], 0xffffffff
0000000140cb88cd  e8ce450002           call     0x142cbcea0
0000000140cb88d2  488b8fd81a0000       mov      rcx, qword ptr [rdi + 0x1ad8]
0000000140cb88d9  e8e2450002           call     0x142cbcec0
0000000140cb88de  8b0504f84c03         mov      eax, dword ptr [rip + 0x34cf804]
0000000140cb88e4  0f28f0               movaps   xmm6, xmm0
0000000140cb88e7  398720150000         cmp      dword ptr [rdi + 0x1520], eax
0000000140cb88ed  7447                 je       0x140cb8936
0000000140cb88ef  4c8d87d0100000       lea      r8, [rdi + 0x10d0]
0000000140cb88f6  488bcf               mov      rcx, rdi
0000000140cb88f9  488d5520             lea      rdx, [rbp + 0x20]
0000000140cb88fd  e8aeecfeff           call     0x140ca75b0
0000000140cb8902  0f5c7520             subps    xmm6, xmmword ptr [rbp + 0x20]
0000000140cb8906  0f285510             movaps   xmm2, xmmword ptr [rbp + 0x10]
0000000140cb890a  0f5cd6               subps    xmm2, xmm6
0000000140cb890d  0f5997c0000000       mulps    xmm2, xmmword ptr [rdi + 0xc0]
0000000140cb8914  0f28ca               movaps   xmm1, xmm2
0000000140cb8917  0f28c2               movaps   xmm0, xmm2
0000000140cb891a  0fc6ca55             shufps   xmm1, xmm2, 0x55
0000000140cb891e  0fc6c200             shufps   xmm0, xmm2, 0
0000000140cb8922  0f58c8               addps    xmm1, xmm0
0000000140cb8925  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000140cb8929  0f58ca               addps    xmm1, xmm2
0000000140cb892c  f3440f58e9           addss    xmm13, xmm1
0000000140cb8931  440f296d20           movaps   xmmword ptr [rbp + 0x20], xmm13
0000000140cb8936  f3440f1095f0000000   movss    xmm10, dword ptr [rbp + 0xf0]
0000000140cb893f  4c8d4c2450           lea      r9, [rsp + 0x50]
0000000140cb8944  488b5f08             mov      rbx, qword ptr [rdi + 8]
0000000140cb8948  f3450f58d5           addss    xmm10, xmm13
0000000140cb894d  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
0000000140cb8957  4c8d442460           lea      r8, [rsp + 0x60]
0000000140cb895c  4803d8               add      rbx, rax
0000000140cb895f  488d55e0             lea      rdx, [rbp - 0x20]
0000000140cb8963  48c1cb22             ror      rbx, 0x22
0000000140cb8967  488d4dd0             lea      rcx, [rbp - 0x30]
0000000140cb896b  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
0000000140cb8975  f3440f5815d61b2d02   addss    xmm10, dword ptr [rip + 0x22d1bd6]
0000000140cb897e  4833d8               xor      rbx, rax
0000000140cb8981  48c1cb2b             ror      rbx, 0x2b
0000000140cb8985  e886460900           call     0x140d4d010
0000000140cb898a  8b542450             mov      edx, dword ptr [rsp + 0x50]
0000000140cb898e  49b85555555555555555 movabs   r8, 0x5555555555555555
0000000140cb8998  8b4c2460             mov      ecx, dword ptr [rsp + 0x60]
0000000140cb899c  4c8b65d0             mov      r12, qword ptr [rbp - 0x30]
0000000140cb89a0  488b84d310010000     mov      rax, qword ptr [rbx + rdx*8 + 0x110]
0000000140cb89a8  4c23e0               and      r12, rax
0000000140cb89ab  49d3ec               shr      r12, cl
0000000140cb89ae  488b4de0             mov      rcx, qword ptr [rbp - 0x20]
0000000140cb89b2  4823c8               and      rcx, rax
0000000140cb89b5  488bc1               mov      rax, rcx
0000000140cb89b8  48d1e8               shr      rax, 1
0000000140cb89bb  4923c0               and      rax, r8
0000000140cb89be  49b83333333333333333 movabs   r8, 0x3333333333333333
0000000140cb89c8  482bc8               sub      rcx, rax
0000000140cb89cb  488bc1               mov      rax, rcx
0000000140cb89ce  4923c8               and      rcx, r8
0000000140cb89d1  48c1e802             shr      rax, 2
0000000140cb89d5  4923c0               and      rax, r8
0000000140cb89d8  4803c1               add      rax, rcx
0000000140cb89db  488bc8               mov      rcx, rax
0000000140cb89de  48c1e904             shr      rcx, 4
0000000140cb89e2  4803c8               add      rcx, rax
0000000140cb89e5  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
0000000140cb89ef  4823c8               and      rcx, rax
0000000140cb89f2  48b80101010101010101 movabs   rax, 0x101010101010101
0000000140cb89fc  480fafc8             imul     rcx, rax
0000000140cb8a00  0fb6841a30010000     movzx    eax, byte ptr [rdx + rbx + 0x130]
0000000140cb8a08  48c1e938             shr      rcx, 0x38
0000000140cb8a0c  4803c8               add      rcx, rax
0000000140cb8a0f  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
0000000140cb8a16  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000140cb8a1a  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
0000000140cb8a24  48c1ca38             ror      rdx, 0x38
0000000140cb8a28  488d4df0             lea      rcx, [rbp - 0x10]
0000000140cb8a2c  4803d0               add      rdx, rax
0000000140cb8a2f  488b05620bec02       mov      rax, qword ptr [rip + 0x2ec0b62]
0000000140cb8a36  48339098010000       xor      rdx, qword ptr [rax + 0x198]
0000000140cb8a3d  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
0000000140cb8a47  4833d0               xor      rdx, rax
0000000140cb8a4a  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
0000000140cb8a54  482bd0               sub      rdx, rax
0000000140cb8a57  0fb60595f6b802       movzx    eax, byte ptr [rip + 0x2b8f695]
0000000140cb8a5e  4833d0               xor      rdx, rax
0000000140cb8a61  488955f0             mov      qword ptr [rbp - 0x10], rdx
0000000140cb8a65  e8d6a988ff           call     0x140543440
0000000140cb8a6a  660f1f440000         nop      word ptr [rax + rax]
0000000140cb8a70  710e                 jno      0x140cb8a80
0000000140cb8a72  86c9                 xchg     cl, cl
0000000140cb8a74  702b                 jo       0x140cb8aa1
0000000140cb8a76  e8e16a0100           call     0x140ccf55c
0000000140cb8a7b  80c0f3               add      al, 0xf3
0000000140cb8a7e  52                   push     rdx
0000000140cb8a7f  e871120100           call     0x140cc9cf5
0000000140cb8a84  81c0f9d47925         add      eax, 0x2579d4f9
0000000140cb8a8a  5e                   pop      rsi
0000000140cb8a8b  80c115               add      cl, 0x15
0000000140cb8a8e  f6db                 neg      bl
0000000140cb8a90  80ef0d               sub      bh, 0xd
0000000140cb8a93  e871150000           call     0x140cba009
0000000140cb8a98  78f8                 js       0x140cb8a92
0000000140cb8a9a  83c76d               add      edi, 0x6d
0000000140cb8a9d  c6c047               mov      al, 0x47
0000000140cb8aa0  e870080000           call     0x140cb9315
0000000140cb8aa5  83853cd8862348       add      dword ptr [rbp + 0x2386d83c], 0x48
0000000140cb8aac  8b45f0               mov      eax, dword ptr [rbp - 0x10]
0000000140cb8aaf  488d95a0000000       lea      rdx, [rbp + 0xa0]
0000000140cb8ab6  4c8bf0               mov      r14, rax
0000000140cb8ab9  488d8fd0100000       lea      rcx, [rdi + 0x10d0]
0000000140cb8ac0  48c1e815             shr      rax, 0x15
0000000140cb8ac4  41f7dc               neg      r12d
0000000140cb8ac7  49c1e62b             shl      r14, 0x2b
0000000140cb8acb  4c0bf0               or       r14, rax
0000000140cb8ace  4963c4               movsxd   rax, r12d
0000000140cb8ad1  4c23f0               and      r14, rax
0000000140cb8ad4  e83766feff           call     0x140c9f110
0000000140cb8ad9  440fb6af55060000     movzx    r13d, byte ptr [rdi + 0x655]
0000000140cb8ae1  0f57c0               xorps    xmm0, xmm0
0000000140cb8ae4  f3480f2a87e8000000   cvtsi2ss xmm0, qword ptr [rdi + 0xe8]
0000000140cb8aed  4533ff               xor      r15d, r15d
0000000140cb8af0  44383d5980cf02       cmp      byte ptr [rip + 0x2cf8059], r15b
0000000140cb8af7  450f45ef             cmovne   r13d, r15d
0000000140cb8afb  440f284d10           movaps   xmm9, xmmword ptr [rbp + 0x10]
0000000140cb8b00  f30f590500c62c02     mulss    xmm0, dword ptr [rip + 0x22cc600]
0000000140cb8b08  440f28d8             movaps   xmm11, xmm0
0000000140cb8b0c  f30f1005d4a1bb02     movss    xmm0, dword ptr [rip + 0x2bba1d4]
0000000140cb8b14  450fc6db00           shufps   xmm11, xmm11, 0
0000000140cb8b19  440f5918             mulps    xmm11, xmmword ptr [rax]
0000000140cb8b1d  0fc6c000             shufps   xmm0, xmm0, 0
0000000140cb8b21  440f59d8             mulps    xmm11, xmm0
0000000140cb8b25  450f58d9             addps    xmm11, xmm9
0000000140cb8b29  4d85f6               test     r14, r14
0000000140cb8b2c  7449                 je       0x140cb8b77
0000000140cb8b2e  4584ed               test     r13b, r13b
0000000140cb8b31  7544                 jne      0x140cb8b77
0000000140cb8b33  488b9f40020000       mov      rbx, qword ptr [rdi + 0x240]
0000000140cb8b3a  498bce               mov      rcx, r14
0000000140cb8b3d  e8ce390900           call     0x140d4c510
0000000140cb8b42  8bd0                 mov      edx, eax
0000000140cb8b44  488bcb               mov      rcx, rbx
0000000140cb8b47  e8e4743701           call     0x142030030
0000000140cb8b4c  440f284d10           movaps   xmm9, xmmword ptr [rbp + 0x10]
0000000140cb8b51  4885c0               test     rax, rax
0000000140cb8b54  7421                 je       0x140cb8b77
0000000140cb8b56  f30f10802c2d0000     movss    xmm0, dword ptr [rax + 0x2d2c]
0000000140cb8b5e  f30f58c0             addss    xmm0, xmm0
0000000140cb8b62  0f28c8               movaps   xmm1, xmm0
0000000140cb8b65  410f28c2             movaps   xmm0, xmm10
0000000140cb8b69  450f57d2             xorps    xmm10, xmm10
0000000140cb8b6d  f3440f10d0           movss    xmm10, xmm0
0000000140cb8b72  f3440f5fd1           maxss    xmm10, xmm1
0000000140cb8b77  488d8530010000       lea      rax, [rbp + 0x130]
0000000140cb8b7e  0f1097c0000000       movups   xmm2, xmmword ptr [rdi + 0xc0]
0000000140cb8b85  410f28c2             movaps   xmm0, xmm10
0000000140cb8b89  0f2835b0415d02       movaps   xmm6, xmmword ptr [rip + 0x25d41b0]
0000000140cb8b90  410f28cc             movaps   xmm1, xmm12
0000000140cb8b94  f3440f1035471f2c02   movss    xmm14, dword ptr [rip + 0x22c1f47]
0000000140cb8b9d  41b808000000         mov      r8d, 8
0000000140cb8ba3  0fc6c000             shufps   xmm0, xmm0, 0
0000000140cb8ba7  48898520010000       mov      qword ptr [rbp + 0x120], rax
0000000140cb8bae  488d8540020000       lea      rax, [rbp + 0x240]
0000000140cb8bb5  0f59c2               mulps    xmm0, xmm2
0000000140cb8bb8  48898530020000       mov      qword ptr [rbp + 0x230], rax
0000000140cb8bbf  488d8550030000       lea      rax, [rbp + 0x350]
0000000140cb8bc6  48898540030000       mov      qword ptr [rbp + 0x340], rax
0000000140cb8bcd  b8e0300000           mov      eax, 0x30e0
0000000140cb8bd2  0fc6c900             shufps   xmm1, xmm1, 0
0000000140cb8bd6  0f59ca               mulps    xmm1, xmm2
0000000140cb8bd9  6689851a010000       mov      word ptr [rbp + 0x11a], ax
0000000140cb8be0  48b80000000000000300 movabs   rax, 0x3000000000000
0000000140cb8bea  410f58c3             addps    xmm0, xmm11
0000000140cb8bee  66c785060100000f00   mov      word ptr [rbp + 0x106], 0xf
0000000140cb8bf7  4489bd28010000       mov      dword ptr [rbp + 0x128], r15d
0000000140cb8bfe  c7852c01000020000080 mov      dword ptr [rbp + 0x12c], 0x80000020
0000000140cb8c08  4489bd38020000       mov      dword ptr [rbp + 0x238], r15d
0000000140cb8c0f  c7853c02000020000080 mov      dword ptr [rbp + 0x23c], 0x80000020
0000000140cb8c19  0f298550050000       movaps   xmmword ptr [rbp + 0x550], xmm0
0000000140cb8c20  410f28c3             movaps   xmm0, xmm11
0000000140cb8c24  0f5cc1               subps    xmm0, xmm1
0000000140cb8c27  4489bd48030000       mov      dword ptr [rbp + 0x348], r15d
0000000140cb8c2e  c7854c03000020000080 mov      dword ptr [rbp + 0x34c], 0x80000020
0000000140cb8c38  4488bd18010000       mov      byte ptr [rbp + 0x118], r15b
0000000140cb8c3f  4488bd1c010000       mov      byte ptr [rbp + 0x11c], r15b
0000000140cb8c46  48898508010000       mov      qword ptr [rbp + 0x108], rax
0000000140cb8c4d  0f298560050000       movaps   xmmword ptr [rbp + 0x560], xmm0
0000000140cb8c54  4c89bd10010000       mov      qword ptr [rbp + 0x110], r15
0000000140cb8c5b  0f29b580050000       movaps   xmmword ptr [rbp + 0x580], xmm6
0000000140cb8c62  4c89bd90050000       mov      qword ptr [rbp + 0x590], r15
0000000140cb8c69  4489bd98050000       mov      dword ptr [rbp + 0x598], r15d
0000000140cb8c70  4c89bd70050000       mov      qword ptr [rbp + 0x570], r15
0000000140cb8c77  c7859c0500000000803f mov      dword ptr [rbp + 0x59c], 0x3f800000
0000000140cb8c81  4488bda4050000       mov      byte ptr [rbp + 0x5a4], r15b
0000000140cb8c88  4438bf751a0000       cmp      byte ptr [rdi + 0x1a75], r15b
0000000140cb8c8f  740c                 je       0x140cb8c9d
0000000140cb8c91  c785000100000200a110 mov      dword ptr [rbp + 0x100], 0x10a10002
0000000140cb8c9b  eb5f                 jmp      0x140cb8cfc
0000000140cb8c9d  0fb68f791a0000       movzx    ecx, byte ptr [rdi + 0x1a79]
0000000140cb8ca4  8b87601a0000         mov      eax, dword ptr [rdi + 0x1a60]
0000000140cb8caa  80c159               add      cl, 0x59
0000000140cb8cad  80f171               xor      cl, 0x71
0000000140cb8cb0  80c114               add      cl, 0x14
0000000140cb8cb3  d0c9                 ror      cl, 1
0000000140cb8cb5  85c0                 test     eax, eax
0000000140cb8cb7  750f                 jne      0x140cb8cc8
0000000140cb8cb9  6644898500010000     mov      word ptr [rbp + 0x100], r8w
0000000140cb8cc1  bab1100000           mov      edx, 0x10b1
0000000140cb8cc6  eb22                 jmp      0x140cb8cea
0000000140cb8cc8  83f801               cmp      eax, 1
0000000140cb8ccb  750c                 jne      0x140cb8cd9
0000000140cb8ccd  b810000000           mov      eax, 0x10
0000000140cb8cd2  baa9100000           mov      edx, 0x10a9
0000000140cb8cd7  eb0a                 jmp      0x140cb8ce3
0000000140cb8cd9  b818000000           mov      eax, 0x18
0000000140cb8cde  bab9100000           mov      edx, 0x10b9
0000000140cb8ce3  66898500010000       mov      word ptr [rbp + 0x100], ax
0000000140cb8cea  84c9                 test     cl, cl
0000000140cb8cec  b8a1100000           mov      eax, 0x10a1
0000000140cb8cf1  660f45c2             cmovne   ax, dx
0000000140cb8cf5  66898502010000       mov      word ptr [rbp + 0x102], ax
0000000140cb8cfc  0f28fe               movaps   xmm7, xmm6
0000000140cb8cff  0fb7873c020000       movzx    eax, word ptr [rdi + 0x23c]
0000000140cb8d06  488b0d037b4502       mov      rcx, qword ptr [rip + 0x2457b03]
0000000140cb8d0d  66898504010000       mov      word ptr [rbp + 0x104], ax
0000000140cb8d14  48894d98             mov      qword ptr [rbp - 0x68], rcx
0000000140cb8d18  448985a0050000       mov      dword ptr [rbp + 0x5a0], r8d
0000000140cb8d1f  0f297580             movaps   xmmword ptr [rbp - 0x80], xmm6
0000000140cb8d23  0f29742470           movaps   xmmword ptr [rsp + 0x70], xmm6
0000000140cb8d28  4c897d90             mov      qword ptr [rbp - 0x70], r15
0000000140cb8d2c  c745a00000803f       mov      dword ptr [rbp - 0x60], 0x3f800000
0000000140cb8d33  48c745a4ffffffff     mov      qword ptr [rbp - 0x5c], 0xffffffffffffffff
0000000140cb8d3b  4c897db0             mov      qword ptr [rbp - 0x50], r15
0000000140cb8d3f  c745ac01000000       mov      dword ptr [rbp - 0x54], 1
0000000140cb8d46  44887db8             mov      byte ptr [rbp - 0x48], r15b
0000000140cb8d4a  4438bf59060000       cmp      byte ptr [rdi + 0x659], r15b
0000000140cb8d51  0f8496000000         je       0x140cb8ded
0000000140cb8d57  4c8d8500010000       lea      r8, [rbp + 0x100]
0000000140cb8d5e  488bcf               mov      rcx, rdi
0000000140cb8d61  488d542470           lea      rdx, [rsp + 0x70]
0000000140cb8d66  e8058b0000           call     0x140cc1870
0000000140cb8d6b  0f287580             movaps   xmm6, xmmword ptr [rbp - 0x80]
0000000140cb8d6f  84c0                 test     al, al
0000000140cb8d71  7469                 je       0x140cb8ddc
0000000140cb8d73  0fb64dae             movzx    ecx, byte ptr [rbp - 0x52]
0000000140cb8d77  0f1097c0000000       movups   xmm2, xmmword ptr [rdi + 0xc0]
0000000140cb8d7e  0fb6c1               movzx    eax, cl
0000000140cb8d81  f6d0                 not      al
0000000140cb8d83  0f59d6               mulps    xmm2, xmm6
0000000140cb8d86  2401                 and      al, 1
0000000140cb8d88  7423                 je       0x140cb8dad
0000000140cb8d8a  0f28ca               movaps   xmm1, xmm2
0000000140cb8d8d  0f28c2               movaps   xmm0, xmm2
0000000140cb8d90  0fc6ca55             shufps   xmm1, xmm2, 0x55
0000000140cb8d94  0fc6c200             shufps   xmm0, xmm2, 0
0000000140cb8d98  0f58c8               addps    xmm1, xmm0
0000000140cb8d9b  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000140cb8d9f  0f58ca               addps    xmm1, xmm2
0000000140cb8da2  0f2f4dc0             comiss   xmm1, dword ptr [rbp - 0x40]
0000000140cb8da6  7605                 jbe      0x140cb8dad
0000000140cb8da8  41b401               mov      r12b, 1
0000000140cb8dab  eb03                 jmp      0x140cb8db0
0000000140cb8dad  4532e4               xor      r12b, r12b
0000000140cb8db0  440f284d10           movaps   xmm9, xmmword ptr [rbp + 0x10]
0000000140cb8db5  3401                 xor      al, 1
0000000140cb8db7  0f287c2470           movaps   xmm7, xmmword ptr [rsp + 0x70]
0000000140cb8dbc  c0e902               shr      cl, 2
0000000140cb8dbf  80e101               and      cl, 1
0000000140cb8dc2  884641               mov      byte ptr [rsi + 0x41], al
0000000140cb8dc5  0fb745ac             movzx    eax, word ptr [rbp - 0x54]
0000000140cb8dc9  884e42               mov      byte ptr [rsi + 0x42], cl
0000000140cb8dcc  488b4d30             mov      rcx, qword ptr [rbp + 0x30]
0000000140cb8dd0  668901               mov      word ptr [rcx], ax
0000000140cb8dd3  488b0d367a4502       mov      rcx, qword ptr [rip + 0x2457a36]
0000000140cb8dda  eb19                 jmp      0x140cb8df5
0000000140cb8ddc  440f284d10           movaps   xmm9, xmmword ptr [rbp + 0x10]
0000000140cb8de1  488b0d287a4502       mov      rcx, qword ptr [rip + 0x2457a28]
0000000140cb8de8  0f287c2470           movaps   xmm7, xmmword ptr [rsp + 0x70]
0000000140cb8ded  4532e4               xor      r12b, r12b
0000000140cb8df0  6644897e41           mov      word ptr [rsi + 0x41], r15w
0000000140cb8df5  4d85f6               test     r14, r14
0000000140cb8df8  742c                 je       0x140cb8e26
0000000140cb8dfa  4584ed               test     r13b, r13b
0000000140cb8dfd  7527                 jne      0x140cb8e26
0000000140cb8dff  4588a616100000       mov      byte ptr [r14 + 0x1016], r12b
0000000140cb8e06  4438bf821a0000       cmp      byte ptr [rdi + 0x1a82], r15b
0000000140cb8e0d  757b                 jne      0x140cb8e8a
0000000140cb8e0f  4538be420d0000       cmp      byte ptr [r14 + 0xd42], r15b
0000000140cb8e16  7572                 jne      0x140cb8e8a
0000000140cb8e18  440f284d10           movaps   xmm9, xmmword ptr [rbp + 0x10]
0000000140cb8e1d  0f287580             movaps   xmm6, xmmword ptr [rbp - 0x80]
0000000140cb8e21  0f287c2470           movaps   xmm7, xmmword ptr [rsp + 0x70]
0000000140cb8e26  4584e4               test     r12b, r12b
0000000140cb8e29  0f85130f0000         jne      0x140cb9d42
0000000140cb8e2f  4438bf59060000       cmp      byte ptr [rdi + 0x659], r15b
0000000140cb8e36  0f84060f0000         je       0x140cb9d42
0000000140cb8e3c  4d85f6               test     r14, r14
0000000140cb8e3f  0f841e040000         je       0x140cb9263
0000000140cb8e45  4584ed               test     r13b, r13b
0000000140cb8e48  0f8515040000         jne      0x140cb9263
0000000140cb8e4e  488b9f40020000       mov      rbx, qword ptr [rdi + 0x240]
0000000140cb8e55  498bce               mov      rcx, r14
0000000140cb8e58  e8b3360900           call     0x140d4c510
0000000140cb8e5d  8bd0                 mov      edx, eax
0000000140cb8e5f  488bcb               mov      rcx, rbx
0000000140cb8e62  e8c9713701           call     0x142030030
0000000140cb8e67  488bd8               mov      rbx, rax
0000000140cb8e6a  4885c0               test     rax, rax
0000000140cb8e6d  0f84e2030000         je       0x140cb9255
0000000140cb8e73  4538bec0100000       cmp      byte ptr [r14 + 0x10c0], r15b
0000000140cb8e7a  7421                 je       0x140cb8e9d
0000000140cb8e7c  410f1086600f0000     movups   xmm0, xmmword ptr [r14 + 0xf60]
0000000140cb8e84  0f294540             movaps   xmmword ptr [rbp + 0x40], xmm0
0000000140cb8e88  eb1f                 jmp      0x140cb8ea9
0000000140cb8e8a  440f284d10           movaps   xmm9, xmmword ptr [rbp + 0x10]
0000000140cb8e8f  4532e4               xor      r12b, r12b
0000000140cb8e92  0f287580             movaps   xmm6, xmmword ptr [rbp - 0x80]
0000000140cb8e96  0f287c2470           movaps   xmm7, xmmword ptr [rsp + 0x70]
0000000140cb8e9b  eb92                 jmp      0x140cb8e2f
0000000140cb8e9d  488d5540             lea      rdx, [rbp + 0x40]
0000000140cb8ea1  498bce               mov      rcx, r14
0000000140cb8ea4  e87732f8ff           call     0x140c3c120
0000000140cb8ea9  4c8d4540             lea      r8, [rbp + 0x40]
0000000140cb8ead  488bd3               mov      rdx, rbx
0000000140cb8eb0  488d4d50             lea      rcx, [rbp + 0x50]
0000000140cb8eb4  e8b771e300           call     0x141af0070
0000000140cb8eb9  4c8d85a0000000       lea      r8, [rbp + 0xa0]
0000000140cb8ec0  488bcb               mov      rcx, rbx
0000000140cb8ec3  488d5550             lea      rdx, [rbp + 0x50]
0000000140cb8ec7  e8e4afe200           call     0x141ae3eb0
0000000140cb8ecc  4538bec0100000       cmp      byte ptr [r14 + 0x10c0], r15b
0000000140cb8ed3  740a                 je       0x140cb8edf
0000000140cb8ed5  410f1086600f0000     movups   xmm0, xmmword ptr [r14 + 0xf60]
0000000140cb8edd  eb10                 jmp      0x140cb8eef
0000000140cb8edf  488d5520             lea      rdx, [rbp + 0x20]
0000000140cb8ee3  498bce               mov      rcx, r14
0000000140cb8ee6  e83532f8ff           call     0x140c3c120
0000000140cb8eeb  0f284520             movaps   xmm0, xmmword ptr [rbp + 0x20]
0000000140cb8eef  0f289da0000000       movaps   xmm3, xmmword ptr [rbp + 0xa0]
0000000140cb8ef6  4c8db5b0050000       lea      r14, [rbp + 0x5b0]
0000000140cb8efd  0fb74da8             movzx    ecx, word ptr [rbp - 0x58]
0000000140cb8f01  0f28d3               movaps   xmm2, xmm3
0000000140cb8f04  488b4590             mov      rax, qword ptr [rbp - 0x70]
0000000140cb8f08  41bd05000000         mov      r13d, 5
0000000140cb8f0e  f30f108db8000000     movss    xmm1, dword ptr [rbp + 0xb8]
0000000140cb8f16  f3440f102db9b52c02   movss    xmm13, dword ptr [rip + 0x22cb5b9]
0000000140cb8f1f  f3440f100d30ff2f02   movss    xmm9, dword ptr [rip + 0x22fff30]
0000000140cb8f28  440f28442470         movaps   xmm8, xmmword ptr [rsp + 0x70]
0000000140cb8f2e  440f287580           movaps   xmm14, xmmword ptr [rbp - 0x80]
0000000140cb8f33  488b5d98             mov      rbx, qword ptr [rbp - 0x68]
0000000140cb8f37  f3440f107da0         movss    xmm15, dword ptr [rbp - 0x60]
0000000140cb8f3d  0f286510             movaps   xmm4, xmmword ptr [rbp + 0x10]
0000000140cb8f41  488945d0             mov      qword ptr [rbp - 0x30], rax
0000000140cb8f45  8b45a4               mov      eax, dword ptr [rbp - 0x5c]
0000000140cb8f48  0fc6d355             shufps   xmm2, xmm3, 0x55
0000000140cb8f4c  89442460             mov      dword ptr [rsp + 0x60], eax
0000000140cb8f50  0fb745aa             movzx    eax, word ptr [rbp - 0x56]
0000000140cb8f54  6689442440           mov      word ptr [rsp + 0x40], ax
0000000140cb8f59  0fb745ae             movzx    eax, word ptr [rbp - 0x52]
0000000140cb8f5d  0f2985b0050000       movaps   xmmword ptr [rbp + 0x5b0], xmm0
0000000140cb8f64  f30f1085b0000000     movss    xmm0, dword ptr [rbp + 0xb0]
0000000140cb8f6c  66894c2438           mov      word ptr [rsp + 0x38], cx
0000000140cb8f71  0fb74dac             movzx    ecx, word ptr [rbp - 0x54]
0000000140cb8f75  6689442448           mov      word ptr [rsp + 0x48], ax
0000000140cb8f7a  0fb645b8             movzx    eax, byte ptr [rbp - 0x48]
0000000140cb8f7e  f30f119dd0050000     movss    dword ptr [rbp + 0x5d0], xmm3
0000000140cb8f86  f30f1185e0050000     movss    dword ptr [rbp + 0x5e0], xmm0
0000000140cb8f8e  f30f1185f0050000     movss    dword ptr [rbp + 0x5f0], xmm0
0000000140cb8f96  660f6f05521b2c02     movdqa   xmm0, xmmword ptr [rip + 0x22c1b52]
0000000140cb8f9e  0f299dc0050000       movaps   xmmword ptr [rbp + 0x5c0], xmm3
0000000140cb8fa5  66894c2444           mov      word ptr [rsp + 0x44], cx
0000000140cb8faa  488b4db0             mov      rcx, qword ptr [rbp - 0x50]
0000000140cb8fae  0fc6dbaa             shufps   xmm3, xmm3, 0xaa
0000000140cb8fb2  4489bddc050000       mov      dword ptr [rbp + 0x5dc], r15d
0000000140cb8fb9  4489bdec050000       mov      dword ptr [rbp + 0x5ec], r15d
0000000140cb8fc0  4489bdfc050000       mov      dword ptr [rbp + 0x5fc], r15d
0000000140cb8fc7  4c8b7d30             mov      r15, qword ptr [rbp + 0x30]
0000000140cb8fcb  88442430             mov      byte ptr [rsp + 0x30], al
0000000140cb8fcf  f30f1195d4050000     movss    dword ptr [rbp + 0x5d4], xmm2
0000000140cb8fd7  f30f118dd8050000     movss    dword ptr [rbp + 0x5d8], xmm1
0000000140cb8fdf  f30f1195e4050000     movss    dword ptr [rbp + 0x5e4], xmm2
0000000140cb8fe7  f30f119de8050000     movss    dword ptr [rbp + 0x5e8], xmm3
0000000140cb8fef  f30f1195f4050000     movss    dword ptr [rbp + 0x5f4], xmm2
0000000140cb8ff7  f30f118df8050000     movss    dword ptr [rbp + 0x5f8], xmm1
0000000140cb8fff  48894c2450           mov      qword ptr [rsp + 0x50], rcx
0000000140cb9004  450fc6d200           shufps   xmm10, xmm10, 0
0000000140cb9009  450fc6e400           shufps   xmm12, xmm12, 0
0000000140cb900e  660f7f4520           movdqa   xmmword ptr [rbp + 0x20], xmm0
0000000140cb9013  0f1f4000             nop      dword ptr [rax]
0000000140cb9017  660f1f840000000000   nop      word ptr [rax + rax]
0000000140cb9020  0f109fc0000000       movups   xmm3, xmmword ptr [rdi + 0xc0]
0000000140cb9027  4c8d8500010000       lea      r8, [rbp + 0x100]
0000000140cb902e  410f5c26             subps    xmm4, xmmword ptr [r14]
0000000140cb9032  488b8f40020000       mov      rcx, qword ptr [rdi + 0x240]
0000000140cb9039  488d542470           lea      rdx, [rsp + 0x70]
0000000140cb903e  0f59e3               mulps    xmm4, xmm3
0000000140cb9041  0f28cc               movaps   xmm1, xmm4
0000000140cb9044  0f28c4               movaps   xmm0, xmm4
0000000140cb9047  0fc6cc55             shufps   xmm1, xmm4, 0x55
0000000140cb904b  0fc6c400             shufps   xmm0, xmm4, 0
0000000140cb904f  0f58c8               addps    xmm1, xmm0
0000000140cb9052  0fc6e4aa             shufps   xmm4, xmm4, 0xaa
0000000140cb9056  410f28c2             movaps   xmm0, xmm10
0000000140cb905a  0f59c3               mulps    xmm0, xmm3
0000000140cb905d  0f58cc               addps    xmm1, xmm4
0000000140cb9060  0fc6c900             shufps   xmm1, xmm1, 0
0000000140cb9064  0f59cb               mulps    xmm1, xmm3
0000000140cb9067  410f580e             addps    xmm1, xmmword ptr [r14]
0000000140cb906b  0f58c1               addps    xmm0, xmm1
0000000140cb906e  0f298550050000       movaps   xmmword ptr [rbp + 0x550], xmm0
0000000140cb9075  410f28c4             movaps   xmm0, xmm12
0000000140cb9079  0f59c3               mulps    xmm0, xmm3
0000000140cb907c  0f5cc8               subps    xmm1, xmm0
0000000140cb907f  0f298d60050000       movaps   xmmword ptr [rbp + 0x560], xmm1
0000000140cb9086  e835983701           call     0x1420328c0
0000000140cb908b  0f286510             movaps   xmm4, xmmword ptr [rbp + 0x10]
0000000140cb908f  0f287c2470           movaps   xmm7, xmmword ptr [rsp + 0x70]
0000000140cb9094  0f287580             movaps   xmm6, xmmword ptr [rbp - 0x80]
0000000140cb9098  84c0                 test     al, al
0000000140cb909a  0f843a010000         je       0x140cb91da
0000000140cb90a0  0fb64dae             movzx    ecx, byte ptr [rbp - 0x52]
0000000140cb90a4  0f28d6               movaps   xmm2, xmm6
0000000140cb90a7  0f5997c0000000       mulps    xmm2, xmmword ptr [rdi + 0xc0]
0000000140cb90ae  0fb6c1               movzx    eax, cl
0000000140cb90b1  f6d0                 not      al
0000000140cb90b3  2401                 and      al, 1
0000000140cb90b5  7422                 je       0x140cb90d9
0000000140cb90b7  0f28ca               movaps   xmm1, xmm2
0000000140cb90ba  0f28c2               movaps   xmm0, xmm2
0000000140cb90bd  0fc6ca55             shufps   xmm1, xmm2, 0x55
0000000140cb90c1  0fc6c200             shufps   xmm0, xmm2, 0
0000000140cb90c5  0f58c8               addps    xmm1, xmm0
0000000140cb90c8  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000140cb90cc  0f58ca               addps    xmm1, xmm2
0000000140cb90cf  0f2f4dc0             comiss   xmm1, dword ptr [rbp - 0x40]
0000000140cb90d3  7604                 jbe      0x140cb90d9
0000000140cb90d5  b201                 mov      dl, 1
0000000140cb90d7  eb02                 jmp      0x140cb90db
0000000140cb90d9  32d2                 xor      dl, dl
0000000140cb90db  3401                 xor      al, 1
0000000140cb90dd  c0e902               shr      cl, 2
0000000140cb90e0  084641               or       byte ptr [rsi + 0x41], al
0000000140cb90e3  80e101               and      cl, 1
0000000140cb90e6  0fb745ac             movzx    eax, word ptr [rbp - 0x54]
0000000140cb90ea  884e42               mov      byte ptr [rsi + 0x42], cl
0000000140cb90ed  66418907             mov      word ptr [r15], ax
0000000140cb90f1  84d2                 test     dl, dl
0000000140cb90f3  0f84e1000000         je       0x140cb91da
0000000140cb90f9  0f109fc0000000       movups   xmm3, xmmword ptr [rdi + 0xc0]
0000000140cb9100  410f28d3             movaps   xmm2, xmm11
0000000140cb9104  0f5cd7               subps    xmm2, xmm7
0000000140cb9107  0f59d3               mulps    xmm2, xmm3
0000000140cb910a  0f28ca               movaps   xmm1, xmm2
0000000140cb910d  0f28c2               movaps   xmm0, xmm2
0000000140cb9110  0fc6ca55             shufps   xmm1, xmm2, 0x55
0000000140cb9114  0fc6c200             shufps   xmm0, xmm2, 0
0000000140cb9118  0f58c8               addps    xmm1, xmm0
0000000140cb911b  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000140cb911f  0f58ca               addps    xmm1, xmm2
0000000140cb9122  0f544d20             andps    xmm1, xmmword ptr [rbp + 0x20]
0000000140cb9126  410f2fcd             comiss   xmm1, xmm13
0000000140cb912a  0f83aa000000         jae      0x140cb91da
0000000140cb9130  0f28c7               movaps   xmm0, xmm7
0000000140cb9133  0fc6c755             shufps   xmm0, xmm7, 0x55
0000000140cb9137  410f2fc1             comiss   xmm0, xmm9
0000000140cb913b  0f8699000000         jbe      0x140cb91da
0000000140cb9141  440fb665b8           movzx    r12d, byte ptr [rbp - 0x48]
0000000140cb9146  440f28c8             movaps   xmm9, xmm0
0000000140cb914a  488b4d90             mov      rcx, qword ptr [rbp - 0x70]
0000000140cb914e  0f28d7               movaps   xmm2, xmm7
0000000140cb9151  440fb745a8           movzx    r8d, word ptr [rbp - 0x58]
0000000140cb9156  0f5cd4               subps    xmm2, xmm4
0000000140cb9159  440fb74daa           movzx    r9d, word ptr [rbp - 0x56]
0000000140cb915e  440f28e9             movaps   xmm13, xmm1
0000000140cb9162  440fb755ae           movzx    r10d, word ptr [rbp - 0x52]
0000000140cb9167  440f28f6             movaps   xmm14, xmm6
0000000140cb916b  4c8b5db0             mov      r11, qword ptr [rbp - 0x50]
0000000140cb916f  8b55a4               mov      edx, dword ptr [rbp - 0x5c]
0000000140cb9172  488b5d98             mov      rbx, qword ptr [rbp - 0x68]
0000000140cb9176  f3440f107da0         movss    xmm15, dword ptr [rbp - 0x60]
0000000140cb917c  0f59d3               mulps    xmm2, xmm3
0000000140cb917f  4488642430           mov      byte ptr [rsp + 0x30], r12b
0000000140cb9184  41b401               mov      r12b, 1
0000000140cb9187  48894dd0             mov      qword ptr [rbp - 0x30], rcx
0000000140cb918b  89542460             mov      dword ptr [rsp + 0x60], edx
0000000140cb918f  664489442438         mov      word ptr [rsp + 0x38], r8w
0000000140cb9195  440f28c2             movaps   xmm8, xmm2
0000000140cb9199  6644894c2440         mov      word ptr [rsp + 0x40], r9w
0000000140cb919f  440fc6c255           shufps   xmm8, xmm2, 0x55
0000000140cb91a4  0f28c2               movaps   xmm0, xmm2
0000000140cb91a7  0fc6c200             shufps   xmm0, xmm2, 0
0000000140cb91ab  440f58c0             addps    xmm8, xmm0
0000000140cb91af  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000140cb91b3  6689442444           mov      word ptr [rsp + 0x44], ax
0000000140cb91b8  664489542448         mov      word ptr [rsp + 0x48], r10w
0000000140cb91be  4c895c2450           mov      qword ptr [rsp + 0x50], r11
0000000140cb91c3  440f58c2             addps    xmm8, xmm2
0000000140cb91c7  450f28c0             movaps   xmm8, xmm8
0000000140cb91cb  450fc6c000           shufps   xmm8, xmm8, 0
0000000140cb91d0  440f59c3             mulps    xmm8, xmm3
0000000140cb91d4  440f58c4             addps    xmm8, xmm4
0000000140cb91d8  eb24                 jmp      0x140cb91fe
0000000140cb91da  4c8b5c2450           mov      r11, qword ptr [rsp + 0x50]
0000000140cb91df  440fb7542448         movzx    r10d, word ptr [rsp + 0x48]
0000000140cb91e5  0fb7442444           movzx    eax, word ptr [rsp + 0x44]
0000000140cb91ea  440fb74c2440         movzx    r9d, word ptr [rsp + 0x40]
0000000140cb91f0  440fb7442438         movzx    r8d, word ptr [rsp + 0x38]
0000000140cb91f6  8b542460             mov      edx, dword ptr [rsp + 0x60]
0000000140cb91fa  488b4dd0             mov      rcx, qword ptr [rbp - 0x30]
0000000140cb91fe  4983c610             add      r14, 0x10
0000000140cb9202  4983ed01             sub      r13, 1
0000000140cb9206  0f8514feffff         jne      0x140cb9020
0000000140cb920c  4d8bfd               mov      r15, r13
0000000140cb920f  4584e4               test     r12b, r12b
0000000140cb9212  0f84230b0000         je       0x140cb9d3b
0000000140cb9218  668945ac             mov      word ptr [rbp - 0x54], ax
0000000140cb921c  410f28f6             movaps   xmm6, xmm14
0000000140cb9220  0fb6442430           movzx    eax, byte ptr [rsp + 0x30]
0000000140cb9225  410f28f8             movaps   xmm7, xmm8
0000000140cb9229  8845b8               mov      byte ptr [rbp - 0x48], al
0000000140cb922c  f3440f117da0         movss    dword ptr [rbp - 0x60], xmm15
0000000140cb9232  0f297580             movaps   xmmword ptr [rbp - 0x80], xmm6
0000000140cb9236  48894d90             mov      qword ptr [rbp - 0x70], rcx
0000000140cb923a  8955a4               mov      dword ptr [rbp - 0x5c], edx
0000000140cb923d  66448945a8           mov      word ptr [rbp - 0x58], r8w
0000000140cb9242  6644894daa           mov      word ptr [rbp - 0x56], r9w
0000000140cb9247  66448955ae           mov      word ptr [rbp - 0x52], r10w
0000000140cb924c  4c895db0             mov      qword ptr [rbp - 0x50], r11
0000000140cb9250  e9dd0a0000           jmp      0x140cb9d32
0000000140cb9255  0f287580             movaps   xmm6, xmmword ptr [rbp - 0x80]
0000000140cb9259  0f287c2470           movaps   xmm7, xmmword ptr [rsp + 0x70]
0000000140cb925e  e9d80a0000           jmp      0x140cb9d3b
0000000140cb9263  448bb7bc050000       mov      r14d, dword ptr [rdi + 0x5bc]
0000000140cb926a  4585f6               test     r14d, r14d
0000000140cb926d  0f8ecf0a0000         jle      0x140cb9d42
0000000140cb9273  44383d3e75cf02       cmp      byte ptr [rip + 0x2cf753e], r15b
0000000140cb927a  f3440f10975c060000   movss    xmm10, dword ptr [rdi + 0x65c]
0000000140cb9283  f3440f5f1520fd3902   maxss    xmm10, dword ptr [rip + 0x239fd20]
0000000140cb928c  f3440f5997b8050000   mulss    xmm10, dword ptr [rdi + 0x5b8]
0000000140cb9295  0f8497070000         je       0x140cb9a32
0000000140cb929b  f30f108df0000000     movss    xmm1, dword ptr [rbp + 0xf0]
0000000140cb92a3  488d85c0050000       lea      rax, [rbp + 0x5c0]
0000000140cb92aa  0f1097c0000000       movups   xmm2, xmmword ptr [rdi + 0xc0]
0000000140cb92b1  f3410f58cd           addss    xmm1, xmm13
0000000140cb92b6  488985b0050000       mov      qword ptr [rbp + 0x5b0], rax
0000000140cb92bd  410f28c4             movaps   xmm0, xmm12
0000000140cb92c1  0fc6c000             shufps   xmm0, xmm0, 0
0000000140cb92c5  418bc7               mov      eax, r15d
0000000140cb92c8  0f59c2               mulps    xmm0, xmm2
0000000140cb92cb  8985b8050000         mov      dword ptr [rbp + 0x5b8], eax
0000000140cb92d1  0fc6c900             shufps   xmm1, xmm1, 0
0000000140cb92d5  0f59ca               mulps    xmm1, xmm2
0000000140cb92d8  c785bc05000008000080 mov      dword ptr [rbp + 0x5bc], 0x80000008
0000000140cb92e2  f3440f5c1535754502   subss    xmm10, dword ptr [rip + 0x2457535]
0000000140cb92eb  410f58c9             addps    xmm1, xmm9
0000000140cb92ef  440f5cc8             subps    xmm9, xmm0
0000000140cb92f3  0f298d50050000       movaps   xmmword ptr [rbp + 0x550], xmm1
0000000140cb92fa  440f298d60050000     movaps   xmmword ptr [rbp + 0x560], xmm9
0000000140cb9302  4183fe08             cmp      r14d, 8
0000000140cb9306  7e13                 jle      0x140cb931b
0000000140cb9308  418bd6               mov      edx, r14d
0000000140cb930b  488d8db0050000       lea      rcx, [rbp + 0x5b0]
0000000140cb9312  e8e9d690ff           call     0x1405c6a00
0000000140cb9317  84c0                 test     al, al
0000000140cb9319  7407                 je       0x140cb9322
0000000140cb931b  4489b5b8050000       mov      dword ptr [rbp + 0x5b8], r14d
0000000140cb9322  f30f100deef82c02     movss    xmm1, dword ptr [rip + 0x22cf8ee]
0000000140cb932a  66410f6ec6           movd     xmm0, r14d
0000000140cb932f  0f5bc0               cvtdq2ps xmm0, xmm0
0000000140cb9332  f30f5ec8             divss    xmm1, xmm0
0000000140cb9336  0f28c1               movaps   xmm0, xmm1
0000000140cb9339  e8b2ada001           call     0x1426c40f0
0000000140cb933e  4963d6               movsxd   rdx, r14d
0000000140cb9341  0f28f0               movaps   xmm6, xmm0
0000000140cb9344  0fc6f001             shufps   xmm6, xmm0, 1
0000000140cb9348  0f28e8               movaps   xmm5, xmm0
0000000140cb934b  410f28d8             movaps   xmm3, xmm8
0000000140cb934f  410f28e6             movaps   xmm4, xmm14
0000000140cb9353  4585f6               test     r14d, r14d
0000000140cb9356  7e68                 jle      0x140cb93c0
0000000140cb9358  498bcf               mov      rcx, r15
0000000140cb935b  0f1f440000           nop      dword ptr [rax + rax]
0000000140cb9360  488b85b0050000       mov      rax, qword ptr [rbp + 0x5b0]
0000000140cb9367  0f28c3               movaps   xmm0, xmm3
0000000140cb936a  f3410f59c2           mulss    xmm0, xmm10
0000000140cb936f  0f28d4               movaps   xmm2, xmm4
0000000140cb9372  0f28cc               movaps   xmm1, xmm4
0000000140cb9375  f30f59d6             mulss    xmm2, xmm6
0000000140cb9379  c74401048fc2753c     mov      dword ptr [rcx + rax + 4], 0x3c75c28f
0000000140cb9381  f30f110401           movss    dword ptr [rcx + rax], xmm0
0000000140cb9386  0f28c3               movaps   xmm0, xmm3
0000000140cb9389  f30f59c5             mulss    xmm0, xmm5
0000000140cb938d  44897c010c           mov      dword ptr [rcx + rax + 0xc], r15d
0000000140cb9392  f30f59e5             mulss    xmm4, xmm5
0000000140cb9396  f30f5cd0             subss    xmm2, xmm0
0000000140cb939a  f3410f59ca           mulss    xmm1, xmm10
0000000140cb939f  0f28c3               movaps   xmm0, xmm3
0000000140cb93a2  0f28dc               movaps   xmm3, xmm4
0000000140cb93a5  f30f59c6             mulss    xmm0, xmm6
0000000140cb93a9  f30f114c0108         movss    dword ptr [rcx + rax + 8], xmm1
0000000140cb93af  4883c110             add      rcx, 0x10
0000000140cb93b3  0f28e2               movaps   xmm4, xmm2
0000000140cb93b6  f30f58d8             addss    xmm3, xmm0
0000000140cb93ba  4883ea01             sub      rdx, 1
0000000140cb93be  75a0                 jne      0x140cb9360
0000000140cb93c0  8b85bc050000         mov      eax, dword ptr [rbp + 0x5bc]
0000000140cb93c6  0f57f6               xorps    xmm6, xmm6
0000000140cb93c9  8b95b8050000         mov      edx, dword ptr [rbp + 0x5b8]
0000000140cb93cf  03c0                 add      eax, eax
0000000140cb93d1  d1f8                 sar      eax, 1
0000000140cb93d3  ffc2                 inc      edx
0000000140cb93d5  3bd0                 cmp      edx, eax
0000000140cb93d7  7e18                 jle      0x140cb93f1
0000000140cb93d9  488d8db0050000       lea      rcx, [rbp + 0x5b0]
0000000140cb93e0  e81bd690ff           call     0x1405c6a00
0000000140cb93e5  84c0                 test     al, al
0000000140cb93e7  7508                 jne      0x140cb93f1
0000000140cb93e9  8b85b8050000         mov      eax, dword ptr [rbp + 0x5b8]
0000000140cb93ef  eb23                 jmp      0x140cb9414
0000000140cb93f1  48638db8050000       movsxd   rcx, dword ptr [rbp + 0x5b8]
0000000140cb93f8  488b85b0050000       mov      rax, qword ptr [rbp + 0x5b0]
0000000140cb93ff  4803c9               add      rcx, rcx
0000000140cb9402  0f1134c8             movups   xmmword ptr [rax + rcx*8], xmm6
0000000140cb9406  8b85b8050000         mov      eax, dword ptr [rbp + 0x5b8]
0000000140cb940c  ffc0                 inc      eax
0000000140cb940e  8985b8050000         mov      dword ptr [rbp + 0x5b8], eax
0000000140cb9414  660f6f0534744502     movdqa   xmm0, xmmword ptr [rip + 0x2457434]
0000000140cb941c  4c8d8500010000       lea      r8, [rbp + 0x100]
0000000140cb9423  898598050000         mov      dword ptr [rbp + 0x598], eax
0000000140cb9429  488d542470           lea      rdx, [rsp + 0x70]
0000000140cb942e  488b85b0050000       mov      rax, qword ptr [rbp + 0x5b0]
0000000140cb9435  48b928a398471a42e201 movabs   rcx, 0x1e2421a4798a328
0000000140cb943f  48898590050000       mov      qword ptr [rbp + 0x590], rax
0000000140cb9446  488b4708             mov      rax, qword ptr [rdi + 8]
0000000140cb944a  4803c1               add      rax, rcx
0000000140cb944d  0f298580050000       movaps   xmmword ptr [rbp + 0x580], xmm0
0000000140cb9454  48c1c822             ror      rax, 0x22
0000000140cb9458  48b90d1708b33c9e37e1 movabs   rcx, 0xe1379e3cb308170d
0000000140cb9462  4833c1               xor      rax, rcx
0000000140cb9465  488b8f40020000       mov      rcx, qword ptr [rdi + 0x240]
0000000140cb946c  48c1c82b             ror      rax, 0x2b
0000000140cb9470  488b5828             mov      rbx, qword ptr [rax + 0x28]
0000000140cb9474  48b821782cdd67461872 movabs   rax, 0x72184667dd2c7821
0000000140cb947e  482bd8               sub      rbx, rax
0000000140cb9481  48b89937f5229b26f38e movabs   rax, 0x8ef3269b22f53799
0000000140cb948b  4833d8               xor      rbx, rax
0000000140cb948e  48b8f7bc6eda03141746 movabs   rax, 0x46171403da6ebcf7
0000000140cb9498  482bd8               sub      rbx, rax
0000000140cb949b  e820943701           call     0x1420328c0
0000000140cb94a0  84c0                 test     al, al
0000000140cb94a2  0f8435050000         je       0x140cb99dd
0000000140cb94a8  0fb745ac             movzx    eax, word ptr [rbp - 0x54]
0000000140cb94ac  4532f6               xor      r14b, r14b
0000000140cb94af  488b4d30             mov      rcx, qword ptr [rbp + 0x30]
0000000140cb94b3  4489bd98050000       mov      dword ptr [rbp + 0x598], r15d
0000000140cb94ba  4c89bd90050000       mov      qword ptr [rbp + 0x590], r15
0000000140cb94c1  668901               mov      word ptr [rcx], ax
0000000140cb94c4  b8ffff0000           mov      eax, 0xffff
0000000140cb94c9  0f282d70385d02       movaps   xmm5, xmmword ptr [rip + 0x25d3870]
0000000140cb94d0  0f29ad80050000       movaps   xmmword ptr [rbp + 0x580], xmm5
0000000140cb94d7  6639459e             cmp      word ptr [rbp - 0x62], ax
0000000140cb94db  7512                 jne      0x140cb94ef
0000000140cb94dd  837d98ff             cmp      dword ptr [rbp - 0x68], -1
0000000140cb94e1  750c                 jne      0x140cb94ef
0000000140cb94e3  6644397d9c           cmp      word ptr [rbp - 0x64], r15w
0000000140cb94e8  7505                 jne      0x140cb94ef
0000000140cb94ea  41b4ff               mov      r12b, 0xff
0000000140cb94ed  eb24                 jmp      0x140cb9513
0000000140cb94ef  488b4d98             mov      rcx, qword ptr [rbp - 0x68]
0000000140cb94f3  e828120002           call     0x142cba720
0000000140cb94f8  440fb6e0             movzx    r12d, al
0000000140cb94fc  84c0                 test     al, al
0000000140cb94fe  0f8489030000         je       0x140cb988d
0000000140cb9504  3c01                 cmp      al, 1
0000000140cb9506  0f8481030000         je       0x140cb988d
0000000140cb950c  0f282d2d385d02       movaps   xmm5, xmmword ptr [rip + 0x25d382d]
0000000140cb9513  0f28442470           movaps   xmm0, xmmword ptr [rsp + 0x70]
0000000140cb9518  0f5c8550050000       subps    xmm0, xmmword ptr [rbp + 0x550]
0000000140cb951f  0f2825ba724502       movaps   xmm4, xmmword ptr [rip + 0x24572ba]
0000000140cb9526  0f2835d3724502       movaps   xmm6, xmmword ptr [rip + 0x24572d3]
0000000140cb952d  0f2945e0             movaps   xmmword ptr [rbp - 0x20], xmm0
0000000140cb9531  f30f104de8           movss    xmm1, dword ptr [rbp - 0x18]
0000000140cb9536  f30f1045e0           movss    xmm0, dword ptr [rbp - 0x20]
0000000140cb953b  f30f59c9             mulss    xmm1, xmm1
0000000140cb953f  44897de4             mov      dword ptr [rbp - 0x1c], r15d
0000000140cb9543  f30f59c0             mulss    xmm0, xmm0
0000000140cb9547  f30f58c8             addss    xmm1, xmm0
0000000140cb954b  410f2fcf             comiss   xmm1, xmm15
0000000140cb954f  722f                 jb       0x140cb9580
0000000140cb9551  0f287de0             movaps   xmm7, xmmword ptr [rbp - 0x20]
0000000140cb9555  0f28d9               movaps   xmm3, xmm1
0000000140cb9558  0fc6db00             shufps   xmm3, xmm3, 0
0000000140cb955c  0f28d4               movaps   xmm2, xmm4
0000000140cb955f  0f52cb               rsqrtps  xmm1, xmm3
0000000140cb9562  0f28c1               movaps   xmm0, xmm1
0000000140cb9565  0f59c1               mulps    xmm0, xmm1
0000000140cb9568  0f59ce               mulps    xmm1, xmm6
0000000140cb956b  0f59c3               mulps    xmm0, xmm3
0000000140cb956e  0f5cd0               subps    xmm2, xmm0
0000000140cb9571  0f59d1               mulps    xmm2, xmm1
0000000140cb9574  0f59fa               mulps    xmm7, xmm2
0000000140cb9577  0f59d3               mulps    xmm2, xmm3
0000000140cb957a  410f2fd0             comiss   xmm2, xmm8
0000000140cb957e  7307                 jae      0x140cb9587
0000000140cb9580  0f283d59385d02       movaps   xmm7, xmmword ptr [rip + 0x25d3859]
0000000140cb9587  0f284580             movaps   xmm0, xmmword ptr [rbp - 0x80]
0000000140cb958b  0f5705be375d02       xorps    xmm0, xmmword ptr [rip + 0x25d37be]
0000000140cb9592  0f2945e0             movaps   xmmword ptr [rbp - 0x20], xmm0
0000000140cb9596  f30f104de8           movss    xmm1, dword ptr [rbp - 0x18]
0000000140cb959b  f30f1045e0           movss    xmm0, dword ptr [rbp - 0x20]
0000000140cb95a0  f30f59c9             mulss    xmm1, xmm1
0000000140cb95a4  44897de4             mov      dword ptr [rbp - 0x1c], r15d
0000000140cb95a8  f30f59c0             mulss    xmm0, xmm0
0000000140cb95ac  f30f58c8             addss    xmm1, xmm0
0000000140cb95b0  410f2fcf             comiss   xmm1, xmm15
0000000140cb95b4  722e                 jb       0x140cb95e4
0000000140cb95b6  440f2855e0           movaps   xmm10, xmmword ptr [rbp - 0x20]
0000000140cb95bb  0f28d1               movaps   xmm2, xmm1
0000000140cb95be  0fc6d200             shufps   xmm2, xmm2, 0
0000000140cb95c2  0f52ca               rsqrtps  xmm1, xmm2
0000000140cb95c5  0f28c1               movaps   xmm0, xmm1
0000000140cb95c8  0f59c1               mulps    xmm0, xmm1
0000000140cb95cb  0f59ce               mulps    xmm1, xmm6
0000000140cb95ce  0f59c2               mulps    xmm0, xmm2
0000000140cb95d1  0f5ce0               subps    xmm4, xmm0
0000000140cb95d4  0f59e1               mulps    xmm4, xmm1
0000000140cb95d7  440f59d4             mulps    xmm10, xmm4
0000000140cb95db  0f59e2               mulps    xmm4, xmm2
0000000140cb95de  410f2fe0             comiss   xmm4, xmm8
0000000140cb95e2  7304                 jae      0x140cb95e8
0000000140cb95e4  440f28d7             movaps   xmm10, xmm7
0000000140cb95e8  488b0521724502       mov      rax, qword ptr [rip + 0x2457221]
0000000140cb95ef  488d9500010000       lea      rdx, [rbp + 0x100]
0000000140cb95f6  440f591542724502     mulps    xmm10, xmmword ptr [rip + 0x2457242]
0000000140cb95fe  488d8d40060000       lea      rcx, [rbp + 0x640]
0000000140cb9605  48894578             mov      qword ptr [rbp + 0x78], rax
0000000140cb9609  0f28f7               movaps   xmm6, xmm7
0000000140cb960c  0f296d60             movaps   xmmword ptr [rbp + 0x60], xmm5
0000000140cb9610  0fc6f7aa             shufps   xmm6, xmm7, 0xaa
0000000140cb9614  0f296d50             movaps   xmmword ptr [rbp + 0x50], xmm5
0000000140cb9618  4c897d70             mov      qword ptr [rbp + 0x70], r15
0000000140cb961c  c785800000000000803f mov      dword ptr [rbp + 0x80], 0x3f800000
0000000140cb9626  48c78584000000ffffffff mov      qword ptr [rbp + 0x84], 0xffffffffffffffff
0000000140cb9631  4c89bd90000000       mov      qword ptr [rbp + 0x90], r15
0000000140cb9638  c7858c00000001000000 mov      dword ptr [rbp + 0x8c], 1
0000000140cb9642  4488b598000000       mov      byte ptr [rbp + 0x98], r14b
0000000140cb9649  e8127fd4ff           call     0x140a01560
0000000140cb964e  4180fc03             cmp      r12b, 3
0000000140cb9652  753a                 jne      0x140cb968e
0000000140cb9654  4438357572cf02       cmp      byte ptr [rip + 0x2cf7275], r14b
0000000140cb965b  7431                 je       0x140cb968e
0000000140cb965d  f30f1045c0           movss    xmm0, dword ptr [rbp - 0x40]
0000000140cb9662  488d542470           lea      rdx, [rsp + 0x70]
0000000140cb9667  440fb78d00010000     movzx    r9d, word ptr [rbp + 0x100]
0000000140cb966f  488bcb               mov      rcx, rbx
0000000140cb9672  f30f10157296bb02     movss    xmm2, dword ptr [rip + 0x2bb9672]
0000000140cb967a  f30f11442420         movss    dword ptr [rsp + 0x20], xmm0
0000000140cb9680  e80b8c0000           call     0x140cc2290
0000000140cb9685  440fb6f0             movzx    r14d, al
0000000140cb9689  e9ea010000           jmp      0x140cb9878
0000000140cb968e  f3440f101d89fd2c02   movss    xmm11, dword ptr [rip + 0x22cfd89]
0000000140cb9697  418bdf               mov      ebx, r15d
0000000140cb969a  f3440f1025054f3902   movss    xmm12, dword ptr [rip + 0x2394f05]
0000000140cb96a3  f3440f100578714502   movss    xmm8, dword ptr [rip + 0x2457178]
0000000140cb96ac  f3440f100d73714502   movss    xmm9, dword ptr [rip + 0x2457173]
0000000140cb96b5  f3440f1075c0         movss    xmm14, dword ptr [rbp - 0x40]
0000000140cb96bb  895de4               mov      dword ptr [rbp - 0x1c], ebx
0000000140cb96be  895dec               mov      dword ptr [rbp - 0x14], ebx
0000000140cb96c1  0f286de0             movaps   xmm5, xmmword ptr [rbp - 0x20]
0000000140cb96c5  4c8d8540060000       lea      r8, [rbp + 0x640]
0000000140cb96cc  f30f105c2470         movss    xmm3, dword ptr [rsp + 0x70]
0000000140cb96d2  488d5550             lea      rdx, [rbp + 0x50]
0000000140cb96d6  f30f10642478         movss    xmm4, dword ptr [rsp + 0x78]
0000000140cb96dc  0f28c7               movaps   xmm0, xmm7
0000000140cb96df  f30f109554050000     movss    xmm2, dword ptr [rbp + 0x554]
0000000140cb96e7  0f28ce               movaps   xmm1, xmm6
0000000140cb96ea  488b8f40020000       mov      rcx, qword ptr [rdi + 0x240]
0000000140cb96f1  f3410f59c3           mulss    xmm0, xmm11
0000000140cb96f6  f3410f59cb           mulss    xmm1, xmm11
0000000140cb96fb  f30f10e8             movss    xmm5, xmm0
0000000140cb96ff  0f2885900a0000       movaps   xmm0, xmmword ptr [rbp + 0xa90]
0000000140cb9706  f30f10c3             movss    xmm0, xmm3
0000000140cb970a  0fc6edd2             shufps   xmm5, xmm5, 0xd2
0000000140cb970e  f30f10e9             movss    xmm5, xmm1
0000000140cb9712  0fc6c0d2             shufps   xmm0, xmm0, 0xd2
0000000140cb9716  0f288da00a0000       movaps   xmm1, xmmword ptr [rbp + 0xaa0]
0000000140cb971d  f30f10c4             movss    xmm0, xmm4
0000000140cb9721  f30f10cb             movss    xmm1, xmm3
0000000140cb9725  0fc6c0c6             shufps   xmm0, xmm0, 0xc6
0000000140cb9729  0fc6c9d2             shufps   xmm1, xmm1, 0xd2
0000000140cb972d  f30f10c2             movss    xmm0, xmm2
0000000140cb9731  f30f10cc             movss    xmm1, xmm4
0000000140cb9735  0fc6c0e1             shufps   xmm0, xmm0, 0xe1
0000000140cb9739  0fc6c9c6             shufps   xmm1, xmm1, 0xc6
0000000140cb973d  0fc6edc9             shufps   xmm5, xmm5, 0xc9
0000000140cb9741  0f296de0             movaps   xmmword ptr [rbp - 0x20], xmm5
0000000140cb9745  410f58ea             addps    xmm5, xmm10
0000000140cb9749  0f58c5               addps    xmm0, xmm5
0000000140cb974c  0f2985900a0000       movaps   xmmword ptr [rbp + 0xa90], xmm0
0000000140cb9753  f30f10442474         movss    xmm0, dword ptr [rsp + 0x74]
0000000140cb9759  f3410f5cc4           subss    xmm0, xmm12
0000000140cb975e  f30f10c8             movss    xmm1, xmm0
0000000140cb9762  0fc6c9e1             shufps   xmm1, xmm1, 0xe1
0000000140cb9766  0f58cd               addps    xmm1, xmm5
0000000140cb9769  0f298da00a0000       movaps   xmmword ptr [rbp + 0xaa0], xmm1
0000000140cb9770  e84b913701           call     0x1420328c0
0000000140cb9775  84c0                 test     al, al
0000000140cb9777  0f84bf000000         je       0x140cb983c
0000000140cb977d  f6858e00000001       test     byte ptr [rbp + 0x8e], 1
0000000140cb9784  0f1097c0000000       movups   xmm2, xmmword ptr [rdi + 0xc0]
0000000140cb978b  0f285d60             movaps   xmm3, xmmword ptr [rbp + 0x60]
0000000140cb978f  0f59d3               mulps    xmm2, xmm3
0000000140cb9792  7522                 jne      0x140cb97b6
0000000140cb9794  0f28ca               movaps   xmm1, xmm2
0000000140cb9797  0f28c2               movaps   xmm0, xmm2
0000000140cb979a  0fc6ca55             shufps   xmm1, xmm2, 0x55
0000000140cb979e  0fc6c200             shufps   xmm0, xmm2, 0
0000000140cb97a2  0f58c8               addps    xmm1, xmm0
0000000140cb97a5  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000140cb97a9  0f58ca               addps    xmm1, xmm2
0000000140cb97ac  410f2fce             comiss   xmm1, xmm14
0000000140cb97b0  7604                 jbe      0x140cb97b6
0000000140cb97b2  b101                 mov      cl, 1
0000000140cb97b4  eb02                 jmp      0x140cb97b8
0000000140cb97b6  32c9                 xor      cl, cl
0000000140cb97b8  4584f6               test     r14b, r14b
0000000140cb97bb  7404                 je       0x140cb97c1
0000000140cb97bd  84c9                 test     cl, cl
0000000140cb97bf  747b                 je       0x140cb983c
0000000140cb97c1  488b4570             mov      rax, qword ptr [rbp + 0x70]
0000000140cb97c5  41b601               mov      r14b, 1
0000000140cb97c8  0f284550             movaps   xmm0, xmmword ptr [rbp + 0x50]
0000000140cb97cc  48894590             mov      qword ptr [rbp - 0x70], rax
0000000140cb97d0  488b4578             mov      rax, qword ptr [rbp + 0x78]
0000000140cb97d4  48894598             mov      qword ptr [rbp - 0x68], rax
0000000140cb97d8  8b8584000000         mov      eax, dword ptr [rbp + 0x84]
0000000140cb97de  8945a4               mov      dword ptr [rbp - 0x5c], eax
0000000140cb97e1  0fb78588000000       movzx    eax, word ptr [rbp + 0x88]
0000000140cb97e8  668945a8             mov      word ptr [rbp - 0x58], ax
0000000140cb97ec  0fb7858a000000       movzx    eax, word ptr [rbp + 0x8a]
0000000140cb97f3  668945aa             mov      word ptr [rbp - 0x56], ax
0000000140cb97f7  0fb7858c000000       movzx    eax, word ptr [rbp + 0x8c]
0000000140cb97fe  668945ac             mov      word ptr [rbp - 0x54], ax
0000000140cb9802  0fb7858e000000       movzx    eax, word ptr [rbp + 0x8e]
0000000140cb9809  668945ae             mov      word ptr [rbp - 0x52], ax
0000000140cb980d  488b8590000000       mov      rax, qword ptr [rbp + 0x90]
0000000140cb9814  488945b0             mov      qword ptr [rbp - 0x50], rax
0000000140cb9818  0fb68598000000       movzx    eax, byte ptr [rbp + 0x98]
0000000140cb981f  0f29442470           movaps   xmmword ptr [rsp + 0x70], xmm0
0000000140cb9824  f30f108580000000     movss    xmm0, dword ptr [rbp + 0x80]
0000000140cb982c  8845b8               mov      byte ptr [rbp - 0x48], al
0000000140cb982f  f30f1145a0           movss    dword ptr [rbp - 0x60], xmm0
0000000140cb9834  0f295d80             movaps   xmmword ptr [rbp - 0x80], xmm3
0000000140cb9838  84c9                 test     cl, cl
0000000140cb983a  7533                 jne      0x140cb986f
0000000140cb983c  0f28ce               movaps   xmm1, xmm6
0000000140cb983f  0f28c7               movaps   xmm0, xmm7
0000000140cb9842  f3410f59f1           mulss    xmm6, xmm9
0000000140cb9847  ffc3                 inc      ebx
0000000140cb9849  f3410f59f8           mulss    xmm7, xmm8
0000000140cb984e  f3410f59c8           mulss    xmm1, xmm8
0000000140cb9853  f3410f59c1           mulss    xmm0, xmm9
0000000140cb9858  f30f58f7             addss    xmm6, xmm7
0000000140cb985c  f30f5cc8             subss    xmm1, xmm0
0000000140cb9860  0f28fe               movaps   xmm7, xmm6
0000000140cb9863  0f28f1               movaps   xmm6, xmm1
0000000140cb9866  83fb05               cmp      ebx, 5
0000000140cb9869  0f8c52feffff         jl       0x140cb96c1
0000000140cb986f  f3440f10356c122c02   movss    xmm14, dword ptr [rip + 0x22c126c]
0000000140cb9878  488d8d40060000       lea      rcx, [rbp + 0x640]
0000000140cb987f  e8ecfd8dff           call     0x140599670
0000000140cb9884  4584f6               test     r14b, r14b
0000000140cb9887  0f8450010000         je       0x140cb99dd
0000000140cb988d  0fb64dae             movzx    ecx, byte ptr [rbp - 0x52]
0000000140cb9891  0f1097c0000000       movups   xmm2, xmmword ptr [rdi + 0xc0]
0000000140cb9898  0fb6c1               movzx    eax, cl
0000000140cb989b  0f287580             movaps   xmm6, xmmword ptr [rbp - 0x80]
0000000140cb989f  f6d0                 not      al
0000000140cb98a1  0f59d6               mulps    xmm2, xmm6
0000000140cb98a4  2401                 and      al, 1
0000000140cb98a6  7423                 je       0x140cb98cb
0000000140cb98a8  0f28ca               movaps   xmm1, xmm2
0000000140cb98ab  0f28c2               movaps   xmm0, xmm2
0000000140cb98ae  0fc6ca55             shufps   xmm1, xmm2, 0x55
0000000140cb98b2  0fc6c200             shufps   xmm0, xmm2, 0
0000000140cb98b6  0f58c8               addps    xmm1, xmm0
0000000140cb98b9  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000140cb98bd  0f58ca               addps    xmm1, xmm2
0000000140cb98c0  0f2f4dc0             comiss   xmm1, dword ptr [rbp - 0x40]
0000000140cb98c4  7605                 jbe      0x140cb98cb
0000000140cb98c6  41b401               mov      r12b, 1
0000000140cb98c9  eb03                 jmp      0x140cb98ce
0000000140cb98cb  4532e4               xor      r12b, r12b
0000000140cb98ce  0f28bd60050000       movaps   xmm7, xmmword ptr [rbp + 0x560]
0000000140cb98d5  3401                 xor      al, 1
0000000140cb98d7  440f288550050000     movaps   xmm8, xmmword ptr [rbp + 0x550]
0000000140cb98df  0f28ce               movaps   xmm1, xmm6
0000000140cb98e2  084641               or       byte ptr [rsi + 0x41], al
0000000140cb98e5  410f5cf8             subps    xmm7, xmm8
0000000140cb98e9  0f286c2470           movaps   xmm5, xmmword ptr [rsp + 0x70]
0000000140cb98ee  c0e902               shr      cl, 2
0000000140cb98f1  80e101               and      cl, 1
0000000140cb98f4  0f59ee               mulps    xmm5, xmm6
0000000140cb98f7  884e42               mov      byte ptr [rsi + 0x42], cl
0000000140cb98fa  0f59cf               mulps    xmm1, xmm7
0000000140cb98fd  0f28d1               movaps   xmm2, xmm1
0000000140cb9900  0f28c1               movaps   xmm0, xmm1
0000000140cb9903  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000140cb9907  0fc6c100             shufps   xmm0, xmm1, 0
0000000140cb990b  0f58d0               addps    xmm2, xmm0
0000000140cb990e  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000140cb9912  0f58d1               addps    xmm2, xmm1
0000000140cb9915  0f5715847e2c02       xorps    xmm2, xmmword ptr [rip + 0x22c7e84]
0000000140cb991c  0f2f15b5112c02       comiss   xmm2, dword ptr [rip + 0x22c11b5]
0000000140cb9923  0f8298000000         jb       0x140cb99c1
0000000140cb9929  0f28ce               movaps   xmm1, xmm6
0000000140cb992c  0f57e4               xorps    xmm4, xmm4
0000000140cb992f  f30f10e2             movss    xmm4, xmm2
0000000140cb9933  410f59c8             mulps    xmm1, xmm8
0000000140cb9937  0f28dc               movaps   xmm3, xmm4
0000000140cb993a  450f57c9             xorps    xmm9, xmm9
0000000140cb993e  f30f53dc             rcpss    xmm3, xmm4
0000000140cb9942  0f28d1               movaps   xmm2, xmm1
0000000140cb9945  0f28c1               movaps   xmm0, xmm1
0000000140cb9948  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000140cb994c  0fc6c100             shufps   xmm0, xmm1, 0
0000000140cb9950  0f58d0               addps    xmm2, xmm0
0000000140cb9953  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000140cb9957  0f28c5               movaps   xmm0, xmm5
0000000140cb995a  0fc6c500             shufps   xmm0, xmm5, 0
0000000140cb995e  0f58d1               addps    xmm2, xmm1
0000000140cb9961  0f28cd               movaps   xmm1, xmm5
0000000140cb9964  0fc6cd55             shufps   xmm1, xmm5, 0x55
0000000140cb9968  0f58c8               addps    xmm1, xmm0
0000000140cb996b  0fc6edaa             shufps   xmm5, xmm5, 0xaa
0000000140cb996f  0f28c3               movaps   xmm0, xmm3
0000000140cb9972  f30f59c3             mulss    xmm0, xmm3
0000000140cb9976  0f58cd               addps    xmm1, xmm5
0000000140cb9979  f30f59c4             mulss    xmm0, xmm4
0000000140cb997d  f30f5cd1             subss    xmm2, xmm1
0000000140cb9981  0f57c9               xorps    xmm1, xmm1
0000000140cb9984  f30f10ca             movss    xmm1, xmm2
0000000140cb9988  0f2815616e4502       movaps   xmm2, xmmword ptr [rip + 0x2456e61]
0000000140cb998f  f30f59d3             mulss    xmm2, xmm3
0000000140cb9993  f30f5cd0             subss    xmm2, xmm0
0000000140cb9997  f30f59d1             mulss    xmm2, xmm1
0000000140cb999b  410f2fd1             comiss   xmm2, xmm9
0000000140cb999f  7224                 jb       0x140cb99c5
0000000140cb99a1  410f2fd6             comiss   xmm2, xmm14
0000000140cb99a5  771e                 ja       0x140cb99c5
0000000140cb99a7  0f28c2               movaps   xmm0, xmm2
0000000140cb99aa  0fc6c000             shufps   xmm0, xmm0, 0
0000000140cb99ae  0f59c7               mulps    xmm0, xmm7
0000000140cb99b1  410f58c0             addps    xmm0, xmm8
0000000140cb99b5  0fc6c055             shufps   xmm0, xmm0, 0x55
0000000140cb99b9  f30f11442474         movss    dword ptr [rsp + 0x74], xmm0
0000000140cb99bf  eb04                 jmp      0x140cb99c5
0000000140cb99c1  450f57c9             xorps    xmm9, xmm9
0000000140cb99c5  f30f104510           movss    xmm0, dword ptr [rbp + 0x10]
0000000140cb99ca  f30f104d18           movss    xmm1, dword ptr [rbp + 0x18]
0000000140cb99cf  f30f11442470         movss    dword ptr [rsp + 0x70], xmm0
0000000140cb99d5  f30f114c2478         movss    dword ptr [rsp + 0x78], xmm1
0000000140cb99db  eb0b                 jmp      0x140cb99e8
0000000140cb99dd  0f287580             movaps   xmm6, xmmword ptr [rbp - 0x80]
0000000140cb99e1  450f57c9             xorps    xmm9, xmm9
0000000140cb99e5  4532e4               xor      r12b, r12b
0000000140cb99e8  488b95b0050000       mov      rdx, qword ptr [rbp + 0x5b0]
0000000140cb99ef  4885d2               test     rdx, rdx
0000000140cb99f2  742d                 je       0x140cb9a21
0000000140cb99f4  f785bc05000000000080 test     dword ptr [rbp + 0x5bc], 0x80000000
0000000140cb99fe  7521                 jne      0x140cb9a21
0000000140cb9a00  488d0d1183d402       lea      rcx, [rip + 0x2d48311]
0000000140cb9a07  e884e78bff           call     0x140578190
0000000140cb9a0c  488b0dfd6d4502       mov      rcx, qword ptr [rip + 0x2456dfd]
0000000140cb9a13  0f287580             movaps   xmm6, xmmword ptr [rbp - 0x80]
0000000140cb9a17  0f287c2470           movaps   xmm7, xmmword ptr [rsp + 0x70]
0000000140cb9a1c  e925030000           jmp      0x140cb9d46
0000000140cb9a21  488b0de86d4502       mov      rcx, qword ptr [rip + 0x2456de8]
0000000140cb9a28  0f287c2470           movaps   xmm7, xmmword ptr [rsp + 0x70]
0000000140cb9a2d  e914030000           jmp      0x140cb9d46
0000000140cb9a32  f30f100ddef12c02     movss    xmm1, dword ptr [rip + 0x22cf1de]
0000000140cb9a3a  66410f6ec6           movd     xmm0, r14d
0000000140cb9a3f  0f5bc0               cvtdq2ps xmm0, xmm0
0000000140cb9a42  f30f5ec8             divss    xmm1, xmm0
0000000140cb9a46  0f28c1               movaps   xmm0, xmm1
0000000140cb9a49  e8a2a6a001           call     0x1426c40f0
0000000140cb9a4e  0fb74da8             movzx    ecx, word ptr [rbp - 0x58]
0000000140cb9a52  440f28f8             movaps   xmm15, xmm0
0000000140cb9a56  8b45a4               mov      eax, dword ptr [rbp - 0x5c]
0000000140cb9a59  410f28ec             movaps   xmm5, xmm12
0000000140cb9a5d  4c8b6d90             mov      r13, qword ptr [rbp - 0x70]
0000000140cb9a61  450f28d8             movaps   xmm11, xmm8
0000000140cb9a65  488b5d98             mov      rbx, qword ptr [rbp - 0x68]
0000000140cb9a69  440f28ef             movaps   xmm13, xmm7
0000000140cb9a6d  f3440f102562aa2c02   movss    xmm12, dword ptr [rip + 0x22caa62]
0000000140cb9a76  89442450             mov      dword ptr [rsp + 0x50], eax
0000000140cb9a7a  0fb745aa             movzx    eax, word ptr [rbp - 0x56]
0000000140cb9a7e  6689442444           mov      word ptr [rsp + 0x44], ax
0000000140cb9a83  0fb745ae             movzx    eax, word ptr [rbp - 0x52]
0000000140cb9a87  66894c2448           mov      word ptr [rsp + 0x48], cx
0000000140cb9a8c  0fb74dac             movzx    ecx, word ptr [rbp - 0x54]
0000000140cb9a90  0fc6c001             shufps   xmm0, xmm0, 1
0000000140cb9a94  6689442438           mov      word ptr [rsp + 0x38], ax
0000000140cb9a99  0fb645b8             movzx    eax, byte ptr [rbp - 0x48]
0000000140cb9a9d  0f2985c0000000       movaps   xmmword ptr [rbp + 0xc0], xmm0
0000000140cb9aa4  f30f1045a0           movss    xmm0, dword ptr [rbp - 0x60]
0000000140cb9aa9  66894c2440           mov      word ptr [rsp + 0x40], cx
0000000140cb9aae  488b4db0             mov      rcx, qword ptr [rbp - 0x50]
0000000140cb9ab2  0fc6ed00             shufps   xmm5, xmm5, 0
0000000140cb9ab6  88442430             mov      byte ptr [rsp + 0x30], al
0000000140cb9aba  f30f11442460         movss    dword ptr [rsp + 0x60], xmm0
0000000140cb9ac0  0f297540             movaps   xmmword ptr [rbp + 0x40], xmm6
0000000140cb9ac4  48894df0             mov      qword ptr [rbp - 0x10], rcx
0000000140cb9ac8  44897de4             mov      dword ptr [rbp - 0x1c], r15d
0000000140cb9acc  44897dec             mov      dword ptr [rbp - 0x14], r15d
0000000140cb9ad0  0f29ada0000000       movaps   xmmword ptr [rbp + 0xa0], xmm5
0000000140cb9ad7  660f1f840000000000   nop      word ptr [rax + rax]
0000000140cb9ae0  f30f1095f0000000     movss    xmm2, dword ptr [rbp + 0xf0]
0000000140cb9ae8  4c8d8500010000       lea      r8, [rbp + 0x100]
0000000140cb9aef  f30f585520           addss    xmm2, dword ptr [rbp + 0x20]
0000000140cb9af4  0f10a7c0000000       movups   xmm4, xmmword ptr [rdi + 0xc0]
0000000140cb9afb  488d542470           lea      rdx, [rsp + 0x70]
0000000140cb9b00  440f2845e0           movaps   xmm8, xmmword ptr [rbp - 0x20]
0000000140cb9b05  410f28cb             movaps   xmm1, xmm11
0000000140cb9b09  488b8f40020000       mov      rcx, qword ptr [rdi + 0x240]
0000000140cb9b10  410f28de             movaps   xmm3, xmm14
0000000140cb9b14  f3410f59ca           mulss    xmm1, xmm10
0000000140cb9b19  4489bd98050000       mov      dword ptr [rbp + 0x598], r15d
0000000140cb9b20  0fc6d200             shufps   xmm2, xmm2, 0
0000000140cb9b24  0f59d4               mulps    xmm2, xmm4
0000000140cb9b27  4c89bd90050000       mov      qword ptr [rbp + 0x590], r15
0000000140cb9b2e  f3440f10c1           movss    xmm8, xmm1
0000000140cb9b33  0f59ec               mulps    xmm5, xmm4
0000000140cb9b36  450fc6c0d2           shufps   xmm8, xmm8, 0xd2
0000000140cb9b3b  410f58d1             addps    xmm2, xmm9
0000000140cb9b3f  f3410f59da           mulss    xmm3, xmm10
0000000140cb9b44  440f5ccd             subps    xmm9, xmm5
0000000140cb9b48  f3440f10c3           movss    xmm8, xmm3
0000000140cb9b4d  450fc6c0c9           shufps   xmm8, xmm8, 0xc9
0000000140cb9b52  410f58d0             addps    xmm2, xmm8
0000000140cb9b56  440f2945e0           movaps   xmmword ptr [rbp - 0x20], xmm8
0000000140cb9b5b  450f58c8             addps    xmm9, xmm8
0000000140cb9b5f  0f299550050000       movaps   xmmword ptr [rbp + 0x550], xmm2
0000000140cb9b66  440f298d60050000     movaps   xmmword ptr [rbp + 0x560], xmm9
0000000140cb9b6e  e84d8d3701           call     0x1420328c0
0000000140cb9b73  440f284d10           movaps   xmm9, xmmword ptr [rbp + 0x10]
0000000140cb9b78  0f287580             movaps   xmm6, xmmword ptr [rbp - 0x80]
0000000140cb9b7c  0f287c2470           movaps   xmm7, xmmword ptr [rsp + 0x70]
0000000140cb9b81  84c0                 test     al, al
0000000140cb9b83  0f84fe000000         je       0x140cb9c87
0000000140cb9b89  0fb64dae             movzx    ecx, byte ptr [rbp - 0x52]
0000000140cb9b8d  0f28d6               movaps   xmm2, xmm6
0000000140cb9b90  0f5997c0000000       mulps    xmm2, xmmword ptr [rdi + 0xc0]
0000000140cb9b97  0fb6c1               movzx    eax, cl
0000000140cb9b9a  f6d0                 not      al
0000000140cb9b9c  2401                 and      al, 1
0000000140cb9b9e  7422                 je       0x140cb9bc2
0000000140cb9ba0  0f28ca               movaps   xmm1, xmm2
0000000140cb9ba3  0f28c2               movaps   xmm0, xmm2
0000000140cb9ba6  0fc6ca55             shufps   xmm1, xmm2, 0x55
0000000140cb9baa  0fc6c200             shufps   xmm0, xmm2, 0
0000000140cb9bae  0f58c8               addps    xmm1, xmm0
0000000140cb9bb1  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000140cb9bb5  0f58ca               addps    xmm1, xmm2
0000000140cb9bb8  0f2f4dc0             comiss   xmm1, dword ptr [rbp - 0x40]
0000000140cb9bbc  7604                 jbe      0x140cb9bc2
0000000140cb9bbe  b201                 mov      dl, 1
0000000140cb9bc0  eb02                 jmp      0x140cb9bc4
0000000140cb9bc2  32d2                 xor      dl, dl
0000000140cb9bc4  c0e902               shr      cl, 2
0000000140cb9bc7  3401                 xor      al, 1
0000000140cb9bc9  084641               or       byte ptr [rsi + 0x41], al
0000000140cb9bcc  80e101               and      cl, 1
0000000140cb9bcf  0fb745ac             movzx    eax, word ptr [rbp - 0x54]
0000000140cb9bd3  884e42               mov      byte ptr [rsi + 0x42], cl
0000000140cb9bd6  488b4d30             mov      rcx, qword ptr [rbp + 0x30]
0000000140cb9bda  668901               mov      word ptr [rcx], ax
0000000140cb9bdd  84d2                 test     dl, dl
0000000140cb9bdf  0f84a2000000         je       0x140cb9c87
0000000140cb9be5  410f28d1             movaps   xmm2, xmm9
0000000140cb9be9  0f5cd7               subps    xmm2, xmm7
0000000140cb9bec  0f5997c0000000       mulps    xmm2, xmmword ptr [rdi + 0xc0]
0000000140cb9bf3  0f28ca               movaps   xmm1, xmm2
0000000140cb9bf6  0f28c2               movaps   xmm0, xmm2
0000000140cb9bf9  0fc6ca55             shufps   xmm1, xmm2, 0x55
0000000140cb9bfd  0fc6c200             shufps   xmm0, xmm2, 0
0000000140cb9c01  0f58c8               addps    xmm1, xmm0
0000000140cb9c04  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000140cb9c08  0f58ca               addps    xmm1, xmm2
0000000140cb9c0b  0f540dde0e2c02       andps    xmm1, xmmword ptr [rip + 0x22c0ede]
0000000140cb9c12  410f2fcc             comiss   xmm1, xmm12
0000000140cb9c16  736f                 jae      0x140cb9c87
0000000140cb9c18  f30f1065a0           movss    xmm4, dword ptr [rbp - 0x60]
0000000140cb9c1d  440f28ef             movaps   xmm13, xmm7
0000000140cb9c21  0fb755a8             movzx    edx, word ptr [rbp - 0x58]
0000000140cb9c25  450f5ce8             subps    xmm13, xmm8
0000000140cb9c29  440fb745aa           movzx    r8d, word ptr [rbp - 0x56]
0000000140cb9c2e  0f28de               movaps   xmm3, xmm6
0000000140cb9c31  440fb74dae           movzx    r9d, word ptr [rbp - 0x52]
0000000140cb9c36  41b401               mov      r12b, 1
0000000140cb9c39  4c8b55b0             mov      r10, qword ptr [rbp - 0x50]
0000000140cb9c3d  440fb65db8           movzx    r11d, byte ptr [rbp - 0x48]
0000000140cb9c42  8b4da4               mov      ecx, dword ptr [rbp - 0x5c]
0000000140cb9c45  4c8b6d90             mov      r13, qword ptr [rbp - 0x70]
0000000140cb9c49  488b5d98             mov      rbx, qword ptr [rbp - 0x68]
0000000140cb9c4d  f30f114dd0           movss    dword ptr [rbp - 0x30], xmm1
0000000140cb9c52  f3440f1065d0         movss    xmm12, dword ptr [rbp - 0x30]
0000000140cb9c58  f30f11642460         movss    dword ptr [rsp + 0x60], xmm4
0000000140cb9c5e  6689542448           mov      word ptr [rsp + 0x48], dx
0000000140cb9c63  664489442444         mov      word ptr [rsp + 0x44], r8w
0000000140cb9c69  6644894c2438         mov      word ptr [rsp + 0x38], r9w
0000000140cb9c6f  4c8955f0             mov      qword ptr [rbp - 0x10], r10
0000000140cb9c73  44885c2430           mov      byte ptr [rsp + 0x30], r11b
0000000140cb9c78  0f297540             movaps   xmmword ptr [rbp + 0x40], xmm6
0000000140cb9c7c  894c2450             mov      dword ptr [rsp + 0x50], ecx
0000000140cb9c80  6689442440           mov      word ptr [rsp + 0x40], ax
0000000140cb9c85  eb2e                 jmp      0x140cb9cb5
0000000140cb9c87  0f285d40             movaps   xmm3, xmmword ptr [rbp + 0x40]
0000000140cb9c8b  f30f10642460         movss    xmm4, dword ptr [rsp + 0x60]
0000000140cb9c91  8b4c2450             mov      ecx, dword ptr [rsp + 0x50]
0000000140cb9c95  0fb7542448           movzx    edx, word ptr [rsp + 0x48]
0000000140cb9c9a  440fb7442444         movzx    r8d, word ptr [rsp + 0x44]
0000000140cb9ca0  0fb7442440           movzx    eax, word ptr [rsp + 0x40]
0000000140cb9ca5  440fb74c2438         movzx    r9d, word ptr [rsp + 0x38]
0000000140cb9cab  4c8b55f0             mov      r10, qword ptr [rbp - 0x10]
0000000140cb9caf  440fb65c2430         movzx    r11d, byte ptr [rsp + 0x30]
0000000140cb9cb5  0f2895c0000000       movaps   xmm2, xmmword ptr [rbp + 0xc0]
0000000140cb9cbc  410f28c3             movaps   xmm0, xmm11
0000000140cb9cc0  0f28ada0000000       movaps   xmm5, xmmword ptr [rbp + 0xa0]
0000000140cb9cc7  410f28ce             movaps   xmm1, xmm14
0000000140cb9ccb  f3410f59c7           mulss    xmm0, xmm15
0000000140cb9cd0  f30f59ca             mulss    xmm1, xmm2
0000000140cb9cd4  f3450f59f7           mulss    xmm14, xmm15
0000000140cb9cd9  f30f5cc8             subss    xmm1, xmm0
0000000140cb9cdd  410f28c3             movaps   xmm0, xmm11
0000000140cb9ce1  f30f59c2             mulss    xmm0, xmm2
0000000140cb9ce5  450f28de             movaps   xmm11, xmm14
0000000140cb9ce9  f3440f58d8           addss    xmm11, xmm0
0000000140cb9cee  440f28f1             movaps   xmm14, xmm1
0000000140cb9cf2  4983ee01             sub      r14, 1
0000000140cb9cf6  0f85e4fdffff         jne      0x140cb9ae0
0000000140cb9cfc  4584e4               test     r12b, r12b
0000000140cb9cff  743a                 je       0x140cb9d3b
0000000140cb9d01  f30f1165a0           movss    dword ptr [rbp - 0x60], xmm4
0000000140cb9d06  410f28fd             movaps   xmm7, xmm13
0000000140cb9d0a  0f28f3               movaps   xmm6, xmm3
0000000140cb9d0d  0f295d80             movaps   xmmword ptr [rbp - 0x80], xmm3
0000000140cb9d11  4c896d90             mov      qword ptr [rbp - 0x70], r13
0000000140cb9d15  894da4               mov      dword ptr [rbp - 0x5c], ecx
0000000140cb9d18  668955a8             mov      word ptr [rbp - 0x58], dx
0000000140cb9d1c  66448945aa           mov      word ptr [rbp - 0x56], r8w
0000000140cb9d21  668945ac             mov      word ptr [rbp - 0x54], ax
0000000140cb9d25  6644894dae           mov      word ptr [rbp - 0x52], r9w
0000000140cb9d2a  4c8955b0             mov      qword ptr [rbp - 0x50], r10
0000000140cb9d2e  44885db8             mov      byte ptr [rbp - 0x48], r11b
0000000140cb9d32  48895d98             mov      qword ptr [rbp - 0x68], rbx
0000000140cb9d36  0f297c2470           movaps   xmmword ptr [rsp + 0x70], xmm7
0000000140cb9d3b  488b0dce6a4502       mov      rcx, qword ptr [rip + 0x2456ace]
0000000140cb9d42  450f57c9             xorps    xmm9, xmm9
0000000140cb9d46  440f2f8f10060000     comiss   xmm9, dword ptr [rdi + 0x610]
0000000140cb9d4e  720f                 jb       0x140cb9d5f
0000000140cb9d50  f30f104500           movss    xmm0, dword ptr [rbp]
0000000140cb9d55  410f2fc1             comiss   xmm0, xmm9
0000000140cb9d59  0f863f020000         jbe      0x140cb9f9e
0000000140cb9d5f  4584e4               test     r12b, r12b
0000000140cb9d62  0f8436020000         je       0x140cb9f9e
0000000140cb9d68  488b5d90             mov      rbx, qword ptr [rbp - 0x70]
0000000140cb9d6c  4885db               test     rbx, rbx
0000000140cb9d6f  0f84fc010000         je       0x140cb9f71
0000000140cb9d75  b255                 mov      dl, 0x55
0000000140cb9d77  488bcb               mov      rcx, rbx
0000000140cb9d7a  e8013afa00           call     0x141c5d780
0000000140cb9d7f  84c0                 test     al, al
0000000140cb9d81  0f84e1010000         je       0x140cb9f68
0000000140cb9d87  b223                 mov      dl, 0x23
0000000140cb9d89  488bcb               mov      rcx, rbx
0000000140cb9d8c  e8ef39fa00           call     0x141c5d780
0000000140cb9d91  84c0                 test     al, al
0000000140cb9d93  752e                 jne      0x140cb9dc3
0000000140cb9d95  b22e                 mov      dl, 0x2e
0000000140cb9d97  488bcb               mov      rcx, rbx
0000000140cb9d9a  e8e139fa00           call     0x141c5d780
0000000140cb9d9f  84c0                 test     al, al
0000000140cb9da1  7520                 jne      0x140cb9dc3
0000000140cb9da3  b222                 mov      dl, 0x22
0000000140cb9da5  488bcb               mov      rcx, rbx
0000000140cb9da8  e8d339fa00           call     0x141c5d780
0000000140cb9dad  84c0                 test     al, al
0000000140cb9daf  7512                 jne      0x140cb9dc3
0000000140cb9db1  b268                 mov      dl, 0x68
0000000140cb9db3  488bcb               mov      rcx, rbx
0000000140cb9db6  e8c539fa00           call     0x141c5d780
0000000140cb9dbb  84c0                 test     al, al
0000000140cb9dbd  0f84a5010000         je       0x140cb9f68
0000000140cb9dc3  8b8338010000         mov      eax, dword ptr [rbx + 0x138]
0000000140cb9dc9  4c8d4d00             lea      r9, [rbp]
0000000140cb9dcd  4c8d45d0             lea      r8, [rbp - 0x30]
0000000140cb9dd1  89442450             mov      dword ptr [rsp + 0x50], eax
0000000140cb9dd5  488d542460           lea      rdx, [rsp + 0x60]
0000000140cb9dda  488d4de0             lea      rcx, [rbp - 0x20]
0000000140cb9dde  e8adeb3501           call     0x142018990
0000000140cb9de3  8b5500               mov      edx, dword ptr [rbp]
0000000140cb9de6  49b85555555555555555 movabs   r8, 0x5555555555555555
0000000140cb9df0  8b4dd0               mov      ecx, dword ptr [rbp - 0x30]
0000000140cb9df3  4c8b75e0             mov      r14, qword ptr [rbp - 0x20]
0000000140cb9df7  488b84d310010000     mov      rax, qword ptr [rbx + rdx*8 + 0x110]
0000000140cb9dff  4c23f0               and      r14, rax
0000000140cb9e02  49d3ee               shr      r14, cl
0000000140cb9e05  488b4c2460           mov      rcx, qword ptr [rsp + 0x60]
0000000140cb9e0a  4823c8               and      rcx, rax
0000000140cb9e0d  488bc1               mov      rax, rcx
0000000140cb9e10  48d1e8               shr      rax, 1
0000000140cb9e13  4923c0               and      rax, r8
0000000140cb9e16  49b83333333333333333 movabs   r8, 0x3333333333333333
0000000140cb9e20  482bc8               sub      rcx, rax
0000000140cb9e23  488bc1               mov      rax, rcx
0000000140cb9e26  4923c8               and      rcx, r8
0000000140cb9e29  48c1e802             shr      rax, 2
0000000140cb9e2d  4923c0               and      rax, r8
0000000140cb9e30  4803c1               add      rax, rcx
0000000140cb9e33  488bc8               mov      rcx, rax
0000000140cb9e36  48c1e904             shr      rcx, 4
0000000140cb9e3a  4803c8               add      rcx, rax
0000000140cb9e3d  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
0000000140cb9e47  4823c8               and      rcx, rax
0000000140cb9e4a  48b80101010101010101 movabs   rax, 0x101010101010101
0000000140cb9e54  480fafc8             imul     rcx, rax
0000000140cb9e58  0fb6841330010000     movzx    eax, byte ptr [rbx + rdx + 0x130]
0000000140cb9e60  48c1e938             shr      rcx, 0x38
0000000140cb9e64  4803c8               add      rcx, rax
0000000140cb9e67  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
0000000140cb9e6e  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000140cb9e72  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
0000000140cb9e7c  48c1ca38             ror      rdx, 0x38
0000000140cb9e80  488d4df0             lea      rcx, [rbp - 0x10]
0000000140cb9e84  4803d0               add      rdx, rax
0000000140cb9e87  488b050af7eb02       mov      rax, qword ptr [rip + 0x2ebf70a]
0000000140cb9e8e  48339098010000       xor      rdx, qword ptr [rax + 0x198]
0000000140cb9e95  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
0000000140cb9e9f  4833d0               xor      rdx, rax
0000000140cb9ea2  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
0000000140cb9eac  482bd0               sub      rdx, rax
0000000140cb9eaf  0fb6053de2b802       movzx    eax, byte ptr [rip + 0x2b8e23d]
0000000140cb9eb6  4833d0               xor      rdx, rax
0000000140cb9eb9  488955f0             mov      qword ptr [rbp - 0x10], rdx
0000000140cb9ebd  e87e9588ff           call     0x140543440
0000000140cb9ec2  80f000               xor      al, 0
0000000140cb9ec5  7318                 jae      0x140cb9edf
0000000140cb9ec7  c6c216               mov      dl, 0x16
0000000140cb9eca  81c02624922c         add      eax, 0x2c922426
0000000140cb9ed0  80c703               add      bh, 3
0000000140cb9ed3  e828710100           call     0x140cd1000
0000000140cb9ed8  e807870100           call     0x140cd25e4
0000000140cb9edd  0f82731c0000         jb       0x140cbbb56
0000000140cb9ee3  c7c325d62eed         mov      ebx, 0xed2ed625
0000000140cb9ee9  0f31                 rdtsc    
0000000140cb9eeb  83c5bf               add      ebp, -0x41
0000000140cb9eee  0f8739790000         ja       0x140cc182d
0000000140cb9ef4  6a09                 push     9
0000000140cb9ef6  58                   pop      rax
0000000140cb9ef7  6ba04dbbbe8148       imul     esp, dword ptr [rax - 0x7e4144b3], 0x48
0000000140cb9efe  8b45f0               mov      eax, dword ptr [rbp - 0x10]
0000000140cb9f01  41f7de               neg      r14d
0000000140cb9f04  488bc8               mov      rcx, rax
0000000140cb9f07  48c1e815             shr      rax, 0x15
0000000140cb9f0b  48c1e12b             shl      rcx, 0x2b
0000000140cb9f0f  480bc8               or       rcx, rax
0000000140cb9f12  4963c6               movsxd   rax, r14d
0000000140cb9f15  4823c8               and      rcx, rax
0000000140cb9f18  7414                 je       0x140cb9f2e
0000000140cb9f1a  0fbf45a8             movsx    eax, word ptr [rbp - 0x58]
0000000140cb9f1e  6683f8ff             cmp      ax, -1
0000000140cb9f22  740a                 je       0x140cb9f2e
0000000140cb9f24  8bd0                 mov      edx, eax
0000000140cb9f26  e825643501           call     0x142010350
0000000140cb9f2b  448bf8               mov      r15d, eax
0000000140cb9f2e  0f28442470           movaps   xmm0, xmmword ptr [rsp + 0x70]
0000000140cb9f33  4c8d442450           lea      r8, [rsp + 0x50]
0000000140cb9f38  458bcf               mov      r9d, r15d
0000000140cb9f3b  0f294520             movaps   xmmword ptr [rbp + 0x20], xmm0
0000000140cb9f3f  488d5520             lea      rdx, [rbp + 0x20]
0000000140cb9f43  488bcf               mov      rcx, rdi
0000000140cb9f46  e845bcfeff           call     0x140ca5b90
0000000140cb9f4b  488b4598             mov      rax, qword ptr [rbp - 0x68]
0000000140cb9f4f  0f284520             movaps   xmm0, xmmword ptr [rbp + 0x20]
0000000140cb9f53  0f284d80             movaps   xmm1, xmmword ptr [rbp - 0x80]
0000000140cb9f57  0f1106               movups   xmmword ptr [rsi], xmm0
0000000140cb9f5a  0f114e10             movups   xmmword ptr [rsi + 0x10], xmm1
0000000140cb9f5e  48894638             mov      qword ptr [rsi + 0x38], rax
0000000140cb9f62  8b442450             mov      eax, dword ptr [rsp + 0x50]
0000000140cb9f66  eb1e                 jmp      0x140cb9f86
0000000140cb9f68  0f287580             movaps   xmm6, xmmword ptr [rbp - 0x80]
0000000140cb9f6c  0f287c2470           movaps   xmm7, xmmword ptr [rsp + 0x70]
0000000140cb9f71  488b4598             mov      rax, qword ptr [rbp - 0x68]
0000000140cb9f75  0f113e               movups   xmmword ptr [rsi], xmm7
0000000140cb9f78  0f117610             movups   xmmword ptr [rsi + 0x10], xmm6
0000000140cb9f7c  48894638             mov      qword ptr [rsi + 0x38], rax
0000000140cb9f80  8b0562e14c03         mov      eax, dword ptr [rip + 0x34ce162]
0000000140cb9f86  488b4d30             mov      rcx, qword ptr [rbp + 0x30]
0000000140cb9f8a  894630               mov      dword ptr [rsi + 0x30], eax
0000000140cb9f8d  44897e34             mov      dword ptr [rsi + 0x34], r15d
0000000140cb9f91  c6464001             mov      byte ptr [rsi + 0x40], 1
0000000140cb9f95  0fb745ac             movzx    eax, word ptr [rbp - 0x54]
0000000140cb9f99  668901               mov      word ptr [rcx], ax
0000000140cb9f9c  eb1f                 jmp      0x140cb9fbd
0000000140cb9f9e  0f57c0               xorps    xmm0, xmm0
0000000140cb9fa1  0f1106               movups   xmmword ptr [rsi], xmm0
0000000140cb9fa4  0f114610             movups   xmmword ptr [rsi + 0x10], xmm0
0000000140cb9fa8  8b053ae14c03         mov      eax, dword ptr [rip + 0x34ce13a]
0000000140cb9fae  894630               mov      dword ptr [rsi + 0x30], eax
0000000140cb9fb1  44897e34             mov      dword ptr [rsi + 0x34], r15d
0000000140cb9fb5  c6464000             mov      byte ptr [rsi + 0x40], 0
0000000140cb9fb9  48894e38             mov      qword ptr [rsi + 0x38], rcx
0000000140cb9fbd  488d8d00010000       lea      rcx, [rbp + 0x100]
0000000140cb9fc4  e8a7f68dff           call     0x140599670
0000000140cb9fc9  488b8df00a0000       mov      rcx, qword ptr [rbp + 0xaf0]
0000000140cb9fd0  4833cc               xor      rcx, rsp
0000000140cb9fd3  e8689da001           call     0x1426c3d40
0000000140cb9fd8  4c8d9c24a00c0000     lea      r11, [rsp + 0xca0]
0000000140cb9fe0  498b5b58             mov      rbx, qword ptr [r11 + 0x58]
0000000140cb9fe4  410f2873f0           movaps   xmm6, xmmword ptr [r11 - 0x10]
0000000140cb9fe9  410f287be0           movaps   xmm7, xmmword ptr [r11 - 0x20]
0000000140cb9fee  450f2843d0           movaps   xmm8, xmmword ptr [r11 - 0x30]
0000000140cb9ff3  450f284bc0           movaps   xmm9, xmmword ptr [r11 - 0x40]
0000000140cb9ff8  450f2853b0           movaps   xmm10, xmmword ptr [r11 - 0x50]
0000000140cb9ffd  450f285ba0           movaps   xmm11, xmmword ptr [r11 - 0x60]
0000000140cba002  450f286390           movaps   xmm12, xmmword ptr [r11 - 0x70]
0000000140cba007  450f286b80           movaps   xmm13, xmmword ptr [r11 - 0x80]
0000000140cba00c  450f28b370ffffff     movaps   xmm14, xmmword ptr [r11 - 0x90]
0000000140cba014  450f28bb60ffffff     movaps   xmm15, xmmword ptr [r11 - 0xa0]
0000000140cba01c  498be3               mov      rsp, r11
0000000140cba01f  415f                 pop      r15
0000000140cba021  415e                 pop      r14
0000000140cba023  415d                 pop      r13
0000000140cba025  415c                 pop      r12
0000000140cba027  5f                   pop      rdi
0000000140cba028  5e                   pop      rsi
0000000140cba029  5d                   pop      rbp
0000000140cba02a  c3                   ret      
