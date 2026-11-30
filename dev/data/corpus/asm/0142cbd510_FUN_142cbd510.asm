; 0x142cbd510..0x142cbd87d linear .pdata disassembly
0000000142cbd510  488bc4               mov      rax, rsp
0000000142cbd513  55                   push     rbp
0000000142cbd514  53                   push     rbx
0000000142cbd515  56                   push     rsi
0000000142cbd516  57                   push     rdi
0000000142cbd517  4154                 push     r12
0000000142cbd519  4156                 push     r14
0000000142cbd51b  4157                 push     r15
0000000142cbd51d  488da8e8faffff       lea      rbp, [rax - 0x518]
0000000142cbd524  4881ece0050000       sub      rsp, 0x5e0
0000000142cbd52b  0f2970b8             movaps   xmmword ptr [rax - 0x48], xmm6
0000000142cbd52f  0f2978a8             movaps   xmmword ptr [rax - 0x58], xmm7
0000000142cbd533  440f294098           movaps   xmmword ptr [rax - 0x68], xmm8
0000000142cbd538  440f294888           movaps   xmmword ptr [rax - 0x78], xmm9
0000000142cbd53d  440f299078ffffff     movaps   xmmword ptr [rax - 0x88], xmm10
0000000142cbd545  440f299868ffffff     movaps   xmmword ptr [rax - 0x98], xmm11
0000000142cbd54d  440f29a058ffffff     movaps   xmmword ptr [rax - 0xa8], xmm12
0000000142cbd555  440f29a848ffffff     movaps   xmmword ptr [rax - 0xb8], xmm13
0000000142cbd55d  440f29b038ffffff     movaps   xmmword ptr [rax - 0xc8], xmm14
0000000142cbd565  440f29b828ffffff     movaps   xmmword ptr [rax - 0xd8], xmm15
0000000142cbd56d  488b05cc89e000       mov      rax, qword ptr [rip + 0xe089cc]
0000000142cbd574  4833c4               xor      rax, rsp
0000000142cbd577  48898530040000       mov      qword ptr [rbp + 0x430], rax
0000000142cbd57e  410f107020           movups   xmm6, xmmword ptr [r8 + 0x20]
0000000142cbd583  488d7144             lea      rsi, [rcx + 0x44]
0000000142cbd587  410f104840           movups   xmm1, xmmword ptr [r8 + 0x40]
0000000142cbd58c  0f28c6               movaps   xmm0, xmm6
0000000142cbd58f  410f105050           movups   xmm2, xmmword ptr [r8 + 0x50]
0000000142cbd594  450fb6f9             movzx    r15d, r9b
0000000142cbd598  410f105860           movups   xmm3, xmmword ptr [r8 + 0x60]
0000000142cbd59d  4c8bf2               mov      r14, rdx
0000000142cbd5a0  410f106070           movups   xmm4, xmmword ptr [r8 + 0x70]
0000000142cbd5a5  41bc04000000         mov      r12d, 4
0000000142cbd5ab  450f1028             movups   xmm13, xmmword ptr [r8]
0000000142cbd5af  450f107010           movups   xmm14, xmmword ptr [r8 + 0x10]
0000000142cbd5b4  450f107830           movups   xmm15, xmmword ptr [r8 + 0x30]
0000000142cbd5b9  66440f6f251e6f2c00   movdqa   xmm12, xmmword ptr [rip + 0x2c6f1e]
0000000142cbd5c2  66440f6f1d25d52b00   movdqa   xmm11, xmmword ptr [rip + 0x2bd525]
0000000142cbd5cb  0f294c2460           movaps   xmmword ptr [rsp + 0x60], xmm1
0000000142cbd5d0  0f29542470           movaps   xmmword ptr [rsp + 0x70], xmm2
0000000142cbd5d5  0f295d80             movaps   xmmword ptr [rbp - 0x80], xmm3
0000000142cbd5d9  0f296590             movaps   xmmword ptr [rbp - 0x70], xmm4
0000000142cbd5dd  0f1f00               nop      dword ptr [rax]
0000000142cbd5e0  41f6c701             test     r15b, 1
0000000142cbd5e4  0f8425020000         je       0x142cbd80f
0000000142cbd5ea  4c8d4c2430           lea      r9, [rsp + 0x30]
0000000142cbd5ef  440f296da0           movaps   xmmword ptr [rbp - 0x60], xmm13
0000000142cbd5f4  4c8d442420           lea      r8, [rsp + 0x20]
0000000142cbd5f9  440f2975b0           movaps   xmmword ptr [rbp - 0x50], xmm14
0000000142cbd5fe  488d542440           lea      rdx, [rsp + 0x40]
0000000142cbd603  0f2945c0             movaps   xmmword ptr [rbp - 0x40], xmm0
0000000142cbd607  488d4da0             lea      rcx, [rbp - 0x60]
0000000142cbd60b  440f297dd0           movaps   xmmword ptr [rbp - 0x30], xmm15
0000000142cbd610  0f294de0             movaps   xmmword ptr [rbp - 0x20], xmm1
0000000142cbd614  0f2955f0             movaps   xmmword ptr [rbp - 0x10], xmm2
0000000142cbd618  0f295d00             movaps   xmmword ptr [rbp], xmm3
0000000142cbd61c  0f296510             movaps   xmmword ptr [rbp + 0x10], xmm4
0000000142cbd620  440f296c2420         movaps   xmmword ptr [rsp + 0x20], xmm13
0000000142cbd626  440f29742430         movaps   xmmword ptr [rsp + 0x30], xmm14
0000000142cbd62c  e80f7f0100           call     0x142cd5540
0000000142cbd631  0f28642420           movaps   xmm4, xmmword ptr [rsp + 0x20]
0000000142cbd636  450f28d3             movaps   xmm10, xmm11
0000000142cbd63a  440f284c2430         movaps   xmm9, xmmword ptr [rsp + 0x30]
0000000142cbd640  0f28fc               movaps   xmm7, xmm4
0000000142cbd643  0f2845c0             movaps   xmm0, xmmword ptr [rbp - 0x40]
0000000142cbd647  440f5ccc             subps    xmm9, xmm4
0000000142cbd64b  8b06                 mov      eax, dword ptr [rsi]
0000000142cbd64d  440f28c4             movaps   xmm8, xmm4
0000000142cbd651  410f59c1             mulps    xmm0, xmm9
0000000142cbd655  450f54d1             andps    xmm10, xmm9
0000000142cbd659  440f58156ff49200     addps    xmm10, xmmword ptr [rip + 0x92f46f]
0000000142cbd661  0f58c4               addps    xmm0, xmm4
0000000142cbd664  0f5df8               minps    xmm7, xmm0
0000000142cbd667  440f5fc0             maxps    xmm8, xmm0
0000000142cbd66b  83f8ff               cmp      eax, -1
0000000142cbd66e  0f8486010000         je       0x142cbd7fa
0000000142cbd674  0f282d75f49200       movaps   xmm5, xmmword ptr [rip + 0x92f475]
0000000142cbd67b  488d4d28             lea      rcx, [rbp + 0x28]
0000000142cbd67f  48894d20             mov      qword ptr [rbp + 0x20], rcx
0000000142cbd683  ba01000000           mov      edx, 1
0000000142cbd688  c7852c04000000010000 mov      dword ptr [rbp + 0x42c], 0x100
0000000142cbd692  894528               mov      dword ptr [rbp + 0x28], eax
0000000142cbd695  6666660f1f840000000000 nop      word ptr [rax + rax]
0000000142cbd6a0  488b4520             mov      rax, qword ptr [rbp + 0x20]
0000000142cbd6a4  ffca                 dec      edx
0000000142cbd6a6  488b7eec             mov      rdi, qword ptr [rsi - 0x14]
0000000142cbd6aa  410f28c0             movaps   xmm0, xmm8
0000000142cbd6ae  899528040000         mov      dword ptr [rbp + 0x428], edx
0000000142cbd6b4  4863ca               movsxd   rcx, edx
0000000142cbd6b7  48631c88             movsxd   rbx, dword ptr [rax + rcx*4]
0000000142cbd6bb  48c1e306             shl      rbx, 6
0000000142cbd6bf  0f105c3b10           movups   xmm3, xmmword ptr [rbx + rdi + 0x10]
0000000142cbd6c4  0f585c2440           addps    xmm3, xmmword ptr [rsp + 0x40]
0000000142cbd6c9  0f10143b             movups   xmm2, xmmword ptr [rbx + rdi]
0000000142cbd6cd  0f5c542440           subps    xmm2, xmmword ptr [rsp + 0x40]
0000000142cbd6d2  0f28cb               movaps   xmm1, xmm3
0000000142cbd6d5  0f5ccf               subps    xmm1, xmm7
0000000142cbd6d8  0f5cc2               subps    xmm0, xmm2
0000000142cbd6db  0f56c8               orps     xmm1, xmm0
0000000142cbd6de  0f50c1               movmskps eax, xmm1
0000000142cbd6e1  a807                 test     al, 7
0000000142cbd6e3  0f85f7000000         jne      0x142cbd7e0
0000000142cbd6e9  0f28c3               movaps   xmm0, xmm3
0000000142cbd6ec  410f28c9             movaps   xmm1, xmm9
0000000142cbd6f0  0f58da               addps    xmm3, xmm2
0000000142cbd6f3  410fc6c9c9           shufps   xmm1, xmm9, 0xc9
0000000142cbd6f8  0f5cc2               subps    xmm0, xmm2
0000000142cbd6fb  0f28d4               movaps   xmm2, xmm4
0000000142cbd6fe  410f59dc             mulps    xmm3, xmm12
0000000142cbd702  410f59c4             mulps    xmm0, xmm12
0000000142cbd706  0f5cd3               subps    xmm2, xmm3
0000000142cbd709  410f28da             movaps   xmm3, xmm10
0000000142cbd70d  410fc6dac9           shufps   xmm3, xmm10, 0xc9
0000000142cbd712  0f59d8               mulps    xmm3, xmm0
0000000142cbd715  0fc6c0c9             shufps   xmm0, xmm0, 0xc9
0000000142cbd719  0f59ca               mulps    xmm1, xmm2
0000000142cbd71c  410f59c2             mulps    xmm0, xmm10
0000000142cbd720  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000142cbd724  410f59d1             mulps    xmm2, xmm9
0000000142cbd728  0f58d8               addps    xmm3, xmm0
0000000142cbd72b  0f28c5               movaps   xmm0, xmm5
0000000142cbd72e  0f5cca               subps    xmm1, xmm2
0000000142cbd731  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142cbd735  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cbd739  410f54cb             andps    xmm1, xmm11
0000000142cbd73d  0f5ccb               subps    xmm1, xmm3
0000000142cbd740  0fc2c101             cmpltps  xmm0, xmm1
0000000142cbd744  0f50c0               movmskps eax, xmm0
0000000142cbd747  a807                 test     al, 7
0000000142cbd749  0f8591000000         jne      0x142cbd7e0
0000000142cbd74f  488d572c             lea      rdx, [rdi + 0x2c]
0000000142cbd753  4803d3               add      rdx, rbx
0000000142cbd756  833aff               cmp      dword ptr [rdx], -1
0000000142cbd759  741b                 je       0x142cbd776
0000000142cbd75b  488d4d20             lea      rcx, [rbp + 0x20]
0000000142cbd75f  e8fc7306fe           call     0x140d24b60
0000000142cbd764  488d5730             lea      rdx, [rdi + 0x30]
0000000142cbd768  4803d3               add      rdx, rbx
0000000142cbd76b  488d4d20             lea      rcx, [rbp + 0x20]
0000000142cbd76f  e8ec7306fe           call     0x140d24b60
0000000142cbd774  eb58                 jmp      0x142cbd7ce
0000000142cbd776  448b4c3b20           mov      r9d, dword ptr [rbx + rdi + 0x20]
0000000142cbd77b  4c8d45a0             lea      r8, [rbp - 0x60]
0000000142cbd77f  488d542450           lea      rdx, [rsp + 0x50]
0000000142cbd784  498bce               mov      rcx, r14
0000000142cbd787  e8843e0000           call     0x142cc1610
0000000142cbd78c  83f802               cmp      eax, 2
0000000142cbd78f  7538                 jne      0x142cbd7c9
0000000142cbd791  0f284c2450           movaps   xmm1, xmmword ptr [rsp + 0x50]
0000000142cbd796  0f28c1               movaps   xmm0, xmm1
0000000142cbd799  0fc245c001           cmpltps  xmm0, xmmword ptr [rbp - 0x40]
0000000142cbd79e  0f50c0               movmskps eax, xmm0
0000000142cbd7a1  0f5df1               minps    xmm6, xmm1
0000000142cbd7a4  83f80f               cmp      eax, 0xf
0000000142cbd7a7  7525                 jne      0x142cbd7ce
0000000142cbd7a9  0f28642420           movaps   xmm4, xmmword ptr [rsp + 0x20]
0000000142cbd7ae  0f294dc0             movaps   xmmword ptr [rbp - 0x40], xmm1
0000000142cbd7b2  0f28fc               movaps   xmm7, xmm4
0000000142cbd7b5  410f59c9             mulps    xmm1, xmm9
0000000142cbd7b9  440f28c4             movaps   xmm8, xmm4
0000000142cbd7bd  0f58cc               addps    xmm1, xmm4
0000000142cbd7c0  0f5df9               minps    xmm7, xmm1
0000000142cbd7c3  440f5fc1             maxps    xmm8, xmm1
0000000142cbd7c7  eb0a                 jmp      0x142cbd7d3
0000000142cbd7c9  83f801               cmp      eax, 1
0000000142cbd7cc  741a                 je       0x142cbd7e8
0000000142cbd7ce  0f28642420           movaps   xmm4, xmmword ptr [rsp + 0x20]
0000000142cbd7d3  0f282d16f39200       movaps   xmm5, xmmword ptr [rip + 0x92f316]
0000000142cbd7da  8b9528040000         mov      edx, dword ptr [rbp + 0x428]
0000000142cbd7e0  85d2                 test     edx, edx
0000000142cbd7e2  0f8fb8feffff         jg       0x142cbd6a0
0000000142cbd7e8  488b4d20             mov      rcx, qword ptr [rbp + 0x20]
0000000142cbd7ec  488d4528             lea      rax, [rbp + 0x28]
0000000142cbd7f0  483bc8               cmp      rcx, rax
0000000142cbd7f3  7405                 je       0x142cbd7fa
0000000142cbd7f5  e80607ffff           call     0x142cadf00
0000000142cbd7fa  0f284c2460           movaps   xmm1, xmmword ptr [rsp + 0x60]
0000000142cbd7ff  0f28c6               movaps   xmm0, xmm6
0000000142cbd802  0f28542470           movaps   xmm2, xmmword ptr [rsp + 0x70]
0000000142cbd807  0f285d80             movaps   xmm3, xmmword ptr [rbp - 0x80]
0000000142cbd80b  0f286590             movaps   xmm4, xmmword ptr [rbp - 0x70]
0000000142cbd80f  41d0ef               shr      r15b, 1
0000000142cbd812  4883c628             add      rsi, 0x28
0000000142cbd816  4983ec01             sub      r12, 1
0000000142cbd81a  0f85c0fdffff         jne      0x142cbd5e0
0000000142cbd820  488b8d30040000       mov      rcx, qword ptr [rbp + 0x430]
0000000142cbd827  4833cc               xor      rcx, rsp
0000000142cbd82a  e81165a0ff           call     0x1426c3d40
0000000142cbd82f  4c8d9c24e0050000     lea      r11, [rsp + 0x5e0]
0000000142cbd837  410f2873f0           movaps   xmm6, xmmword ptr [r11 - 0x10]
0000000142cbd83c  410f287be0           movaps   xmm7, xmmword ptr [r11 - 0x20]
0000000142cbd841  450f2843d0           movaps   xmm8, xmmword ptr [r11 - 0x30]
0000000142cbd846  450f284bc0           movaps   xmm9, xmmword ptr [r11 - 0x40]
0000000142cbd84b  450f2853b0           movaps   xmm10, xmmword ptr [r11 - 0x50]
0000000142cbd850  450f285ba0           movaps   xmm11, xmmword ptr [r11 - 0x60]
0000000142cbd855  450f286390           movaps   xmm12, xmmword ptr [r11 - 0x70]
0000000142cbd85a  450f286b80           movaps   xmm13, xmmword ptr [r11 - 0x80]
0000000142cbd85f  450f28b370ffffff     movaps   xmm14, xmmword ptr [r11 - 0x90]
0000000142cbd867  450f28bb60ffffff     movaps   xmm15, xmmword ptr [r11 - 0xa0]
0000000142cbd86f  498be3               mov      rsp, r11
0000000142cbd872  415f                 pop      r15
0000000142cbd874  415e                 pop      r14
0000000142cbd876  415c                 pop      r12
0000000142cbd878  5f                   pop      rdi
0000000142cbd879  5e                   pop      rsi
0000000142cbd87a  5b                   pop      rbx
0000000142cbd87b  5d                   pop      rbp
0000000142cbd87c  c3                   ret      
