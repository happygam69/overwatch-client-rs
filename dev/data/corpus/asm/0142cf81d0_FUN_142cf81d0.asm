; 0x142cf81d0..0x142cf91d5 linear .pdata disassembly
0000000142cf81d0  4c8bdc               mov      r11, rsp
0000000142cf81d3  53                   push     rbx
0000000142cf81d4  57                   push     rdi
0000000142cf81d5  4156                 push     r14
0000000142cf81d7  4881ecc0010000       sub      rsp, 0x1c0
0000000142cf81de  450f299b78ffffff     movaps   xmmword ptr [r11 - 0x88], xmm11
0000000142cf81e6  488b0553dddc00       mov      rax, qword ptr [rip + 0xdcdd53]
0000000142cf81ed  4833c4               xor      rax, rsp
0000000142cf81f0  4889842400010000     mov      qword ptr [rsp + 0x100], rax
0000000142cf81f8  49896b10             mov      qword ptr [r11 + 0x10], rbp
0000000142cf81fc  488bd9               mov      rbx, rcx
0000000142cf81ff  49897318             mov      qword ptr [r11 + 0x18], rsi
0000000142cf8203  488d4c2440           lea      rcx, [rsp + 0x40]
0000000142cf8208  4d896320             mov      qword ptr [r11 + 0x20], r12
0000000142cf820c  4d896be0             mov      qword ptr [r11 - 0x20], r13
0000000142cf8210  4d897bd8             mov      qword ptr [r11 - 0x28], r15
0000000142cf8214  410f2973c8           movaps   xmmword ptr [r11 - 0x38], xmm6
0000000142cf8219  410f297bb8           movaps   xmmword ptr [r11 - 0x48], xmm7
0000000142cf821e  450f2943a8           movaps   xmmword ptr [r11 - 0x58], xmm8
0000000142cf8223  450f294b98           movaps   xmmword ptr [r11 - 0x68], xmm9
0000000142cf8228  450f295388           movaps   xmmword ptr [r11 - 0x78], xmm10
0000000142cf822d  450f29a368ffffff     movaps   xmmword ptr [r11 - 0x98], xmm12
0000000142cf8235  450f29ab58ffffff     movaps   xmmword ptr [r11 - 0xa8], xmm13
0000000142cf823d  450f29b348ffffff     movaps   xmmword ptr [r11 - 0xb8], xmm14
0000000142cf8245  450f29bb38ffffff     movaps   xmmword ptr [r11 - 0xc8], xmm15
0000000142cf824d  e86e4f0000           call     0x142cfd1c0
0000000142cf8252  488b03               mov      rax, qword ptr [rbx]
0000000142cf8255  4533f6               xor      r14d, r14d
0000000142cf8258  458bd6               mov      r10d, r14d
0000000142cf825b  440f105b50           movups   xmm11, xmmword ptr [rbx + 0x50]
0000000142cf8260  660f6f3538952800     movdqa   xmm6, xmmword ptr [rip + 0x289538]
0000000142cf8268  440f295c2420         movaps   xmmword ptr [rsp + 0x20], xmm11
0000000142cf826e  440f10b0a0010000     movups   xmm14, xmmword ptr [rax + 0x1a0]
0000000142cf8276  488bb888020000       mov      rdi, qword ptr [rax + 0x288]
0000000142cf827d  4c8bb890030000       mov      r15, qword ptr [rax + 0x390]
0000000142cf8284  440f29742430         movaps   xmmword ptr [rsp + 0x30], xmm14
0000000142cf828a  4439b3c0000000       cmp      dword ptr [rbx + 0xc0], r14d
0000000142cf8291  0f8ece070000         jle      0x142cf8a65
0000000142cf8297  660f6f2551c93a00     movdqa   xmm4, xmmword ptr [rip + 0x3ac951]
0000000142cf829f  458bce               mov      r9d, r14d
0000000142cf82a2  458bc6               mov      r8d, r14d
0000000142cf82a5  458bde               mov      r11d, r14d
0000000142cf82a8  0f1f840000000000     nop      dword ptr [rax + rax]
0000000142cf82b0  488b8390000000       mov      rax, qword ptr [rbx + 0x90]
0000000142cf82b7  49630c03             movsxd   rcx, dword ptr [r11 + rax]
0000000142cf82bb  488b83a8000000       mov      rax, qword ptr [rbx + 0xa8]
0000000142cf82c2  4869d1c0010000       imul     rdx, rcx, 0x1c0
0000000142cf82c9  440f10643a60         movups   xmm12, xmmword ptr [rdx + rdi + 0x60]
0000000142cf82cf  0f10543a50           movups   xmm2, xmmword ptr [rdx + rdi + 0x50]
0000000142cf82d4  410f111401           movups   xmmword ptr [r9 + rax], xmm2
0000000142cf82d9  488b83a8000000       mov      rax, qword ptr [rbx + 0xa8]
0000000142cf82e0  440f29642470         movaps   xmmword ptr [rsp + 0x70], xmm12
0000000142cf82e6  450f11640110         movups   xmmword ptr [r9 + rax + 0x10], xmm12
0000000142cf82ec  0fb6843aac010000     movzx    eax, byte ptr [rdx + rdi + 0x1ac]
0000000142cf82f4  3c02                 cmp      al, 2
0000000142cf82f6  7566                 jne      0x142cf835e
0000000142cf82f8  488b83b0000000       mov      rax, qword ptr [rbx + 0xb0]
0000000142cf82ff  0f2805fac62800       movaps   xmm0, xmmword ptr [rip + 0x28c6fa]
0000000142cf8306  410f110401           movups   xmmword ptr [r9 + rax], xmm0
0000000142cf830b  488b83b0000000       mov      rax, qword ptr [rbx + 0xb0]
0000000142cf8312  0f2805e7c62800       movaps   xmm0, xmmword ptr [rip + 0x28c6e7]
0000000142cf8319  410f11440110         movups   xmmword ptr [r9 + rax + 0x10], xmm0
0000000142cf831f  0f2805ca287a00       movaps   xmm0, xmmword ptr [rip + 0x7a28ca]
0000000142cf8326  488b83b8000000       mov      rax, qword ptr [rbx + 0xb8]
0000000142cf832d  410f110400           movups   xmmword ptr [r8 + rax], xmm0
0000000142cf8332  0f280dc7287a00       movaps   xmm1, xmmword ptr [rip + 0x7a28c7]
0000000142cf8339  410f114c0010         movups   xmmword ptr [r8 + rax + 0x10], xmm1
0000000142cf833f  0f2805ca287a00       movaps   xmm0, xmmword ptr [rip + 0x7a28ca]
0000000142cf8346  410f11440020         movups   xmmword ptr [r8 + rax + 0x20], xmm0
0000000142cf834c  0f280dcd287a00       movaps   xmm1, xmmword ptr [rip + 0x7a28cd]
0000000142cf8353  410f114c0030         movups   xmmword ptr [r8 + rax + 0x30], xmm1
0000000142cf8359  e9e3060000           jmp      0x142cf8a41
0000000142cf835e  3c01                 cmp      al, 1
0000000142cf8360  7573                 jne      0x142cf83d5
0000000142cf8362  488b83b0000000       mov      rax, qword ptr [rbx + 0xb0]
0000000142cf8369  0f10443a30           movups   xmm0, xmmword ptr [rdx + rdi + 0x30]
0000000142cf836e  410f110401           movups   xmmword ptr [r9 + rax], xmm0
0000000142cf8373  488b83b0000000       mov      rax, qword ptr [rbx + 0xb0]
0000000142cf837a  0f10443a40           movups   xmm0, xmmword ptr [rdx + rdi + 0x40]
0000000142cf837f  410f11440110         movups   xmmword ptr [r9 + rax + 0x10], xmm0
0000000142cf8385  0f280564287a00       movaps   xmm0, xmmword ptr [rip + 0x7a2864]
0000000142cf838c  488b83b8000000       mov      rax, qword ptr [rbx + 0xb8]
0000000142cf8393  410f110400           movups   xmmword ptr [r8 + rax], xmm0
0000000142cf8398  0f280d61287a00       movaps   xmm1, xmmword ptr [rip + 0x7a2861]
0000000142cf839f  410f114c0010         movups   xmmword ptr [r8 + rax + 0x10], xmm1
0000000142cf83a5  0f280564287a00       movaps   xmm0, xmmword ptr [rip + 0x7a2864]
0000000142cf83ac  410f11440020         movups   xmmword ptr [r8 + rax + 0x20], xmm0
0000000142cf83b2  0f280d67287a00       movaps   xmm1, xmmword ptr [rip + 0x7a2867]
0000000142cf83b9  410f114c0030         movups   xmmword ptr [r8 + rax + 0x30], xmm1
0000000142cf83bf  0f11943a80000000     movups   xmmword ptr [rdx + rdi + 0x80], xmm2
0000000142cf83c7  440f11a43a90000000   movups   xmmword ptr [rdx + rdi + 0x90], xmm12
0000000142cf83d0  e96c060000           jmp      0x142cf8a41
0000000142cf83d5  0f10ac3af0000000     movups   xmm5, xmmword ptr [rdx + rdi + 0xf0]
0000000142cf83dd  410f28dc             movaps   xmm3, xmm12
0000000142cf83e1  410f58dc             addps    xmm3, xmm12
0000000142cf83e5  450f28ec             movaps   xmm13, xmm12
0000000142cf83e9  450fc6ecff           shufps   xmm13, xmm12, 0xff
0000000142cf83ee  440f29ac2480000000   movaps   xmmword ptr [rsp + 0x80], xmm13
0000000142cf83f7  0f28d3               movaps   xmm2, xmm3
0000000142cf83fa  0f28cb               movaps   xmm1, xmm3
0000000142cf83fd  0fc6cbe6             shufps   xmm1, xmm3, 0xe6
0000000142cf8401  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142cf8405  410f59dd             mulps    xmm3, xmm13
0000000142cf8409  410f59d4             mulps    xmm2, xmm12
0000000142cf840d  440f28d3             movaps   xmm10, xmm3
0000000142cf8411  0f28c2               movaps   xmm0, xmm2
0000000142cf8414  0fc6c2c1             shufps   xmm0, xmm2, 0xc1
0000000142cf8418  0f540521c73a00       andps    xmm0, xmmword ptr [rip + 0x3ac721]
0000000142cf841f  0f5ce0               subps    xmm4, xmm0
0000000142cf8422  0fc6d2da             shufps   xmm2, xmm2, 0xda
0000000142cf8426  0f541513c73a00       andps    xmm2, xmmword ptr [rip + 0x3ac713]
0000000142cf842d  410f28c4             movaps   xmm0, xmm12
0000000142cf8431  410fc6c4d0           shufps   xmm0, xmm12, 0xd0
0000000142cf8436  0f59c8               mulps    xmm1, xmm0
0000000142cf8439  0f5ce2               subps    xmm4, xmm2
0000000142cf843c  0f10943a10010000     movups   xmm2, xmmword ptr [rdx + rdi + 0x110]
0000000142cf8444  440f58d1             addps    xmm10, xmm1
0000000142cf8448  0f5ccb               subps    xmm1, xmm3
0000000142cf844b  0f109c3a00010000     movups   xmm3, xmmword ptr [rdx + rdi + 0x100]
0000000142cf8453  440f28c4             movaps   xmm8, xmm4
0000000142cf8457  440f28cc             movaps   xmm9, xmm4
0000000142cf845b  410f28c2             movaps   xmm0, xmm10
0000000142cf845f  0fc6c149             shufps   xmm0, xmm1, 0x49
0000000142cf8463  0fc6c078             shufps   xmm0, xmm0, 0x78
0000000142cf8467  440fc6c0ed           shufps   xmm8, xmm0, 0xed
0000000142cf846c  440fc6c84c           shufps   xmm9, xmm0, 0x4c
0000000142cf8471  440fc6d1a0           shufps   xmm10, xmm1, 0xa0
0000000142cf8476  450fc6c072           shufps   xmm8, xmm8, 0x72
0000000142cf847b  450fc6c978           shufps   xmm9, xmm9, 0x78
0000000142cf8480  410f28f0             movaps   xmm6, xmm8
0000000142cf8484  410fc6f000           shufps   xmm6, xmm8, 0
0000000142cf8489  410f28c9             movaps   xmm1, xmm9
0000000142cf848d  0f59f3               mulps    xmm6, xmm3
0000000142cf8490  410fc6c900           shufps   xmm1, xmm9, 0
0000000142cf8495  0f59cd               mulps    xmm1, xmm5
0000000142cf8498  450fc6d288           shufps   xmm10, xmm10, 0x88
0000000142cf849d  440fc6d4e4           shufps   xmm10, xmm4, 0xe4
0000000142cf84a2  410f28c2             movaps   xmm0, xmm10
0000000142cf84a6  410f28fa             movaps   xmm7, xmm10
0000000142cf84aa  410fc6c200           shufps   xmm0, xmm10, 0
0000000142cf84af  410f28e2             movaps   xmm4, xmm10
0000000142cf84b3  0f59c2               mulps    xmm0, xmm2
0000000142cf84b6  410fc6fa55           shufps   xmm7, xmm10, 0x55
0000000142cf84bb  410fc6e2aa           shufps   xmm4, xmm10, 0xaa
0000000142cf84c0  0f59fa               mulps    xmm7, xmm2
0000000142cf84c3  0f58f0               addps    xmm6, xmm0
0000000142cf84c6  0f59e2               mulps    xmm4, xmm2
0000000142cf84c9  410f28c0             movaps   xmm0, xmm8
0000000142cf84cd  410fc6c055           shufps   xmm0, xmm8, 0x55
0000000142cf84d2  0f59c3               mulps    xmm0, xmm3
0000000142cf84d5  0f58f1               addps    xmm6, xmm1
0000000142cf84d8  410f28c9             movaps   xmm1, xmm9
0000000142cf84dc  410fc6c955           shufps   xmm1, xmm9, 0x55
0000000142cf84e1  0f59cd               mulps    xmm1, xmm5
0000000142cf84e4  0f58f8               addps    xmm7, xmm0
0000000142cf84e7  410f28c0             movaps   xmm0, xmm8
0000000142cf84eb  410fc6c0aa           shufps   xmm0, xmm8, 0xaa
0000000142cf84f0  0f59c3               mulps    xmm0, xmm3
0000000142cf84f3  0f28de               movaps   xmm3, xmm6
0000000142cf84f6  0fc6deaa             shufps   xmm3, xmm6, 0xaa
0000000142cf84fa  0f58f9               addps    xmm7, xmm1
0000000142cf84fd  410f59da             mulps    xmm3, xmm10
0000000142cf8501  0f58e0               addps    xmm4, xmm0
0000000142cf8504  410f28c9             movaps   xmm1, xmm9
0000000142cf8508  0f28c6               movaps   xmm0, xmm6
0000000142cf850b  410fc6c9aa           shufps   xmm1, xmm9, 0xaa
0000000142cf8510  0fc6c655             shufps   xmm0, xmm6, 0x55
0000000142cf8514  410f59c0             mulps    xmm0, xmm8
0000000142cf8518  0f59cd               mulps    xmm1, xmm5
0000000142cf851b  0fc6f600             shufps   xmm6, xmm6, 0
0000000142cf851f  0f58d8               addps    xmm3, xmm0
0000000142cf8522  410f59f1             mulps    xmm6, xmm9
0000000142cf8526  0f58e1               addps    xmm4, xmm1
0000000142cf8529  488b83b8000000       mov      rax, qword ptr [rbx + 0xb8]
0000000142cf8530  0f58de               addps    xmm3, xmm6
0000000142cf8533  0f280dc6c42800       movaps   xmm1, xmmword ptr [rip + 0x28c4c6]
0000000142cf853a  0f28c7               movaps   xmm0, xmm7
0000000142cf853d  0fc6c4aa             shufps   xmm0, xmm4, 0xaa
0000000142cf8541  450fc6d2e9           shufps   xmm10, xmm10, 0xe9
0000000142cf8546  440f59d0             mulps    xmm10, xmm0
0000000142cf854a  0f28c7               movaps   xmm0, xmm7
0000000142cf854d  0fc6c455             shufps   xmm0, xmm4, 0x55
0000000142cf8551  0f28d3               movaps   xmm2, xmm3
0000000142cf8554  410f111c00           movups   xmmword ptr [r8 + rax], xmm3
0000000142cf8559  0fc6fc00             shufps   xmm7, xmm4, 0
0000000142cf855d  450fc6c0e9           shufps   xmm8, xmm8, 0xe9
0000000142cf8562  440f59c0             mulps    xmm8, xmm0
0000000142cf8566  0f28c3               movaps   xmm0, xmm3
0000000142cf8569  450fc6c9e9           shufps   xmm9, xmm9, 0xe9
0000000142cf856e  440f59cf             mulps    xmm9, xmm7
0000000142cf8572  450f58d0             addps    xmm10, xmm8
0000000142cf8576  450f58d1             addps    xmm10, xmm9
0000000142cf857a  410fc6c24d           shufps   xmm0, xmm10, 0x4d
0000000142cf857f  0fc6c078             shufps   xmm0, xmm0, 0x78
0000000142cf8583  410f11440010         movups   xmmword ptr [r8 + rax + 0x10], xmm0
0000000142cf8589  410fc6d29e           shufps   xmm2, xmm10, 0x9e
0000000142cf858e  0fc6d278             shufps   xmm2, xmm2, 0x78
0000000142cf8592  410f11540020         movups   xmmword ptr [r8 + rax + 0x20], xmm2
0000000142cf8598  410f114c0030         movups   xmmword ptr [r8 + rax + 0x30], xmm1
0000000142cf859e  0f108c3a40010000     movups   xmm1, xmmword ptr [rdx + rdi + 0x140]
0000000142cf85a6  0f28e1               movaps   xmm4, xmm1
0000000142cf85a9  488b83b8000000       mov      rax, qword ptr [rbx + 0xb8]
0000000142cf85b0  f30f10ac3a6c010000   movss    xmm5, dword ptr [rdx + rdi + 0x16c]
0000000142cf85b9  f30f59ac3a64010000   mulss    xmm5, dword ptr [rdx + rdi + 0x164]
0000000142cf85c2  f30f10843a68010000   movss    xmm0, dword ptr [rdx + rdi + 0x168]
0000000142cf85cb  440f28152dc42800     movaps   xmm10, xmmword ptr [rip + 0x28c42d]
0000000142cf85d3  0fc6e155             shufps   xmm4, xmm1, 0x55
0000000142cf85d7  410f59640010         mulps    xmm4, xmmword ptr [r8 + rax + 0x10]
0000000142cf85dd  0fc6ed00             shufps   xmm5, xmm5, 0
0000000142cf85e1  0fc6c000             shufps   xmm0, xmm0, 0
0000000142cf85e5  410f59c3             mulps    xmm0, xmm11
0000000142cf85e9  410f59ee             mulps    xmm5, xmm14
0000000142cf85ed  440f29542460         movaps   xmmword ptr [rsp + 0x60], xmm10
0000000142cf85f3  0f58ac3a30010000     addps    xmm5, xmmword ptr [rdx + rdi + 0x130]
0000000142cf85fb  0f59e8               mulps    xmm5, xmm0
0000000142cf85fe  0f28c1               movaps   xmm0, xmm1
0000000142cf8601  0fc6c100             shufps   xmm0, xmm1, 0
0000000142cf8605  410f590400           mulps    xmm0, xmmword ptr [r8 + rax]
0000000142cf860a  0f586c3a30           addps    xmm5, xmmword ptr [rdx + rdi + 0x30]
0000000142cf860f  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142cf8613  410f594c0020         mulps    xmm1, xmmword ptr [r8 + rax + 0x20]
0000000142cf8619  0f58e0               addps    xmm4, xmm0
0000000142cf861c  0f29ac2490000000     movaps   xmmword ptr [rsp + 0x90], xmm5
0000000142cf8624  0f58e1               addps    xmm4, xmm1
0000000142cf8627  410f59e3             mulps    xmm4, xmm11
0000000142cf862b  0f58643a40           addps    xmm4, xmmword ptr [rdx + rdi + 0x40]
0000000142cf8630  4438b43ab7010000     cmp      byte ptr [rdx + rdi + 0x1b7], r14b
0000000142cf8638  0f8443030000         je       0x142cf8981
0000000142cf863e  0f10bc3ab0000000     movups   xmm7, xmmword ptr [rdx + rdi + 0xb0]
0000000142cf8646  0f28c4               movaps   xmm0, xmm4
0000000142cf8649  440f108c3ac0000000   movups   xmm9, xmmword ptr [rdx + rdi + 0xc0]
0000000142cf8652  450f28f4             movaps   xmm14, xmm12
0000000142cf8656  0fc6c4c9             shufps   xmm0, xmm4, 0xc9
0000000142cf865a  410f59c4             mulps    xmm0, xmm12
0000000142cf865e  450fc6f4c9           shufps   xmm14, xmm12, 0xc9
0000000142cf8663  450f28fe             movaps   xmm15, xmm14
0000000142cf8667  440f59fc             mulps    xmm15, xmm4
0000000142cf866b  440f5cf8             subps    xmm15, xmm0
0000000142cf866f  410f28c5             movaps   xmm0, xmm13
0000000142cf8673  0f59c4               mulps    xmm0, xmm4
0000000142cf8676  450fc6ffc9           shufps   xmm15, xmm15, 0xc9
0000000142cf867b  440f58f8             addps    xmm15, xmm0
0000000142cf867f  410f28c7             movaps   xmm0, xmm15
0000000142cf8683  410fc6c7c9           shufps   xmm0, xmm15, 0xc9
0000000142cf8688  410f59c4             mulps    xmm0, xmm12
0000000142cf868c  440f10a43ad0000000   movups   xmm12, xmmword ptr [rdx + rdi + 0xd0]
0000000142cf8695  450f59fe             mulps    xmm15, xmm14
0000000142cf8699  440f5cf8             subps    xmm15, xmm0
0000000142cf869d  450fc6ffc9           shufps   xmm15, xmm15, 0xc9
0000000142cf86a2  450f58ff             addps    xmm15, xmm15
0000000142cf86a6  440f58fc             addps    xmm15, xmm4
0000000142cf86aa  660f6f25ee902800     movdqa   xmm4, xmmword ptr [rip + 0x2890ee]
0000000142cf86b2  450f28c7             movaps   xmm8, xmm15
0000000142cf86b6  410f28c7             movaps   xmm0, xmm15
0000000142cf86ba  410fc6c700           shufps   xmm0, xmm15, 0
0000000142cf86bf  410f28cf             movaps   xmm1, xmm15
0000000142cf86c3  0f59c7               mulps    xmm0, xmm7
0000000142cf86c6  410f28ef             movaps   xmm5, xmm15
0000000142cf86ca  450fc6c755           shufps   xmm8, xmm15, 0x55
0000000142cf86cf  450f59c1             mulps    xmm8, xmm9
0000000142cf86d3  410fc6cfaa           shufps   xmm1, xmm15, 0xaa
0000000142cf86d8  410f59cc             mulps    xmm1, xmm12
0000000142cf86dc  440f58c0             addps    xmm8, xmm0
0000000142cf86e0  410fc6ef27           shufps   xmm5, xmm15, 0x27
0000000142cf86e5  f3410f10ea           movss    xmm5, xmm10
0000000142cf86ea  410f28c7             movaps   xmm0, xmm15
0000000142cf86ee  410fc6c7c9           shufps   xmm0, xmm15, 0xc9
0000000142cf86f3  0fc6ed27             shufps   xmm5, xmm5, 0x27
0000000142cf86f7  0f28dd               movaps   xmm3, xmm5
0000000142cf86fa  440f58c1             addps    xmm8, xmm1
0000000142cf86fe  0f28cf               movaps   xmm1, xmm7
0000000142cf8701  0fc6cfaa             shufps   xmm1, xmm7, 0xaa
0000000142cf8705  410f59c0             mulps    xmm0, xmm8
0000000142cf8709  450f28e8             movaps   xmm13, xmm8
0000000142cf870d  450fc6e8c9           shufps   xmm13, xmm8, 0xc9
0000000142cf8712  450f59ef             mulps    xmm13, xmm15
0000000142cf8716  450fc6c027           shufps   xmm8, xmm8, 0x27
0000000142cf871b  f3450f10c2           movss    xmm8, xmm10
0000000142cf8720  450f28d1             movaps   xmm10, xmm9
0000000142cf8724  450fc6c027           shufps   xmm8, xmm8, 0x27
0000000142cf8729  440f5ce8             subps    xmm13, xmm0
0000000142cf872d  450fc6d155           shufps   xmm10, xmm9, 0x55
0000000142cf8732  0f28c5               movaps   xmm0, xmm5
0000000142cf8735  410f57e0             xorps    xmm4, xmm8
0000000142cf8739  0f570560902800       xorps    xmm0, xmmword ptr [rip + 0x289060]
0000000142cf8740  410f28f0             movaps   xmm6, xmm8
0000000142cf8744  0f28d0               movaps   xmm2, xmm0
0000000142cf8747  0fc6d8db             shufps   xmm3, xmm0, 0xdb
0000000142cf874b  0fc6d5ce             shufps   xmm2, xmm5, 0xce
0000000142cf874f  0fc6e8cd             shufps   xmm5, xmm0, 0xcd
0000000142cf8753  0f28c7               movaps   xmm0, xmm7
0000000142cf8756  0fc6c700             shufps   xmm0, xmm7, 0
0000000142cf875a  0f59c3               mulps    xmm0, xmm3
0000000142cf875d  450fc6edc9           shufps   xmm13, xmm13, 0xc9
0000000142cf8762  450f59eb             mulps    xmm13, xmm11
0000000142cf8766  440f28df             movaps   xmm11, xmm7
0000000142cf876a  440fc6df55           shufps   xmm11, xmm7, 0x55
0000000142cf876f  440f59da             mulps    xmm11, xmm2
0000000142cf8773  0fc6edf8             shufps   xmm5, xmm5, 0xf8
0000000142cf8777  0f59cd               mulps    xmm1, xmm5
0000000142cf877a  440f58d8             addps    xmm11, xmm0
0000000142cf877e  0fc6f4cd             shufps   xmm6, xmm4, 0xcd
0000000142cf8782  410f28c0             movaps   xmm0, xmm8
0000000142cf8786  440f59d2             mulps    xmm10, xmm2
0000000142cf878a  0fc6c4db             shufps   xmm0, xmm4, 0xdb
0000000142cf878e  440f58d9             addps    xmm11, xmm1
0000000142cf8792  440f5cd8             subps    xmm11, xmm0
0000000142cf8796  440f595c2420         mulps    xmm11, xmmword ptr [rsp + 0x20]
0000000142cf879c  440f58df             addps    xmm11, xmm7
0000000142cf87a0  0fc6f6f8             shufps   xmm6, xmm6, 0xf8
0000000142cf87a4  410f28c1             movaps   xmm0, xmm9
0000000142cf87a8  410fc6c100           shufps   xmm0, xmm9, 0
0000000142cf87ad  410f28c9             movaps   xmm1, xmm9
0000000142cf87b1  0f59c3               mulps    xmm0, xmm3
0000000142cf87b4  410f28fc             movaps   xmm7, xmm12
0000000142cf87b8  410fc6c9aa           shufps   xmm1, xmm9, 0xaa
0000000142cf87bd  0f59cd               mulps    xmm1, xmm5
0000000142cf87c0  440f58d0             addps    xmm10, xmm0
0000000142cf87c4  410fc6fc55           shufps   xmm7, xmm12, 0x55
0000000142cf87c9  0f59fa               mulps    xmm7, xmm2
0000000142cf87cc  410f28c4             movaps   xmm0, xmm12
0000000142cf87d0  410fc6c400           shufps   xmm0, xmm12, 0
0000000142cf87d5  0f59c3               mulps    xmm0, xmm3
0000000142cf87d8  440f58d1             addps    xmm10, xmm1
0000000142cf87dc  410fc6e0ce           shufps   xmm4, xmm8, 0xce
0000000142cf87e1  66440f6f0546886900   movdqa   xmm8, xmmword ptr [rip + 0x698846]
0000000142cf87ea  410f28cc             movaps   xmm1, xmm12
0000000142cf87ee  410fc6ccaa           shufps   xmm1, xmm12, 0xaa
0000000142cf87f3  0f58f8               addps    xmm7, xmm0
0000000142cf87f6  0f59cd               mulps    xmm1, xmm5
0000000142cf87f9  440f5cd4             subps    xmm10, xmm4
0000000142cf87fd  410f28ed             movaps   xmm5, xmm13
0000000142cf8801  410fc6edd2           shufps   xmm5, xmm13, 0xd2
0000000142cf8806  0f58f9               addps    xmm7, xmm1
0000000142cf8809  440f59542420         mulps    xmm10, xmmword ptr [rsp + 0x20]
0000000142cf880f  0f5cfe               subps    xmm7, xmm6
0000000142cf8812  450f58d1             addps    xmm10, xmm9
0000000142cf8816  0f597c2420           mulps    xmm7, xmmword ptr [rsp + 0x20]
0000000142cf881b  410f28e2             movaps   xmm4, xmm10
0000000142cf881f  410fc6e2d2           shufps   xmm4, xmm10, 0xd2
0000000142cf8824  450fc6d2c9           shufps   xmm10, xmm10, 0xc9
0000000142cf8829  0f28c4               movaps   xmm0, xmm4
0000000142cf882c  410f58fc             addps    xmm7, xmm12
0000000142cf8830  410f28f2             movaps   xmm6, xmm10
0000000142cf8834  0f28df               movaps   xmm3, xmm7
0000000142cf8837  0fc6dfc9             shufps   xmm3, xmm7, 0xc9
0000000142cf883b  0f59c3               mulps    xmm0, xmm3
0000000142cf883e  0fc6ffd2             shufps   xmm7, xmm7, 0xd2
0000000142cf8842  0f59f7               mulps    xmm6, xmm7
0000000142cf8845  0f5cf0               subps    xmm6, xmm0
0000000142cf8848  0f28ce               movaps   xmm1, xmm6
0000000142cf884b  410f59f5             mulps    xmm6, xmm13
0000000142cf884f  410f59cb             mulps    xmm1, xmm11
0000000142cf8853  450fc6edc9           shufps   xmm13, xmm13, 0xc9
0000000142cf8858  410f28d5             movaps   xmm2, xmm13
0000000142cf885c  440f59ec             mulps    xmm13, xmm4
0000000142cf8860  440f28c9             movaps   xmm9, xmm1
0000000142cf8864  0f59d7               mulps    xmm2, xmm7
0000000142cf8867  440fc6c955           shufps   xmm9, xmm1, 0x55
0000000142cf886c  0f28c1               movaps   xmm0, xmm1
0000000142cf886f  0fc6c100             shufps   xmm0, xmm1, 0
0000000142cf8873  440f58c8             addps    xmm9, xmm0
0000000142cf8877  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142cf887b  660f6f056d222800     movdqa   xmm0, xmmword ptr [rip + 0x28226d]
0000000142cf8883  440f58c9             addps    xmm9, xmm1
0000000142cf8887  410f54c1             andps    xmm0, xmm9
0000000142cf888b  440fc2c001           cmpltps  xmm8, xmm0
0000000142cf8890  0f28c5               movaps   xmm0, xmm5
0000000142cf8893  410f59ea             mulps    xmm5, xmm10
0000000142cf8897  0f59c3               mulps    xmm0, xmm3
0000000142cf889a  0f28de               movaps   xmm3, xmm6
0000000142cf889d  0fc6de55             shufps   xmm3, xmm6, 0x55
0000000142cf88a1  410f5ced             subps    xmm5, xmm13
0000000142cf88a5  0f5cd0               subps    xmm2, xmm0
0000000142cf88a8  0f28c6               movaps   xmm0, xmm6
0000000142cf88ab  0fc6c600             shufps   xmm0, xmm6, 0
0000000142cf88af  0f58d8               addps    xmm3, xmm0
0000000142cf88b2  0fc6f6aa             shufps   xmm6, xmm6, 0xaa
0000000142cf88b6  410f59eb             mulps    xmm5, xmm11
0000000142cf88ba  410f59d3             mulps    xmm2, xmm11
0000000142cf88be  0f58de               addps    xmm3, xmm6
0000000142cf88c1  0f28ca               movaps   xmm1, xmm2
0000000142cf88c4  0f28c2               movaps   xmm0, xmm2
0000000142cf88c7  0fc6ca55             shufps   xmm1, xmm2, 0x55
0000000142cf88cb  0fc6c200             shufps   xmm0, xmm2, 0
0000000142cf88cf  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000142cf88d3  0f58c8               addps    xmm1, xmm0
0000000142cf88d6  0f58ca               addps    xmm1, xmm2
0000000142cf88d9  0f28d5               movaps   xmm2, xmm5
0000000142cf88dc  0f14d9               unpcklps xmm3, xmm1
0000000142cf88df  440f28542460         movaps   xmm10, xmmword ptr [rsp + 0x60]
0000000142cf88e5  0f28c5               movaps   xmm0, xmm5
0000000142cf88e8  440f285c2420         movaps   xmm11, xmmword ptr [rsp + 0x20]
0000000142cf88ee  0fc6c500             shufps   xmm0, xmm5, 0
0000000142cf88f2  0fc6d555             shufps   xmm2, xmm5, 0x55
0000000142cf88f6  0f58d0               addps    xmm2, xmm0
0000000142cf88f9  0fc6edaa             shufps   xmm5, xmm5, 0xaa
0000000142cf88fd  660f6f05ebd92a00     movdqa   xmm0, xmmword ptr [rip + 0x2ad9eb]
0000000142cf8905  410f5ec1             divps    xmm0, xmm9
0000000142cf8909  0f58d5               addps    xmm2, xmm5
0000000142cf890c  0f28ac2490000000     movaps   xmm5, xmmword ptr [rsp + 0x90]
0000000142cf8914  410f54c0             andps    xmm0, xmm8
0000000142cf8918  450f55c2             andnps   xmm8, xmm10
0000000142cf891c  410f56c0             orps     xmm0, xmm8
0000000142cf8920  0f16da               movlhps  xmm3, xmm2
0000000142cf8923  0f541d16c23a00       andps    xmm3, xmmword ptr [rip + 0x3ac216]
0000000142cf892a  0f59d8               mulps    xmm3, xmm0
0000000142cf892d  440f5cfb             subps    xmm15, xmm3
0000000142cf8931  410f28cf             movaps   xmm1, xmm15
0000000142cf8935  410f28c7             movaps   xmm0, xmm15
0000000142cf8939  410fc6cfc9           shufps   xmm1, xmm15, 0xc9
0000000142cf893e  0f594c2470           mulps    xmm1, xmmword ptr [rsp + 0x70]
0000000142cf8943  410f59c6             mulps    xmm0, xmm14
0000000142cf8947  0f5cc8               subps    xmm1, xmm0
0000000142cf894a  0f28842480000000     movaps   xmm0, xmmword ptr [rsp + 0x80]
0000000142cf8952  410f59c7             mulps    xmm0, xmm15
0000000142cf8956  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cf895a  0f58c8               addps    xmm1, xmm0
0000000142cf895d  0f28e1               movaps   xmm4, xmm1
0000000142cf8960  0fc6e1c9             shufps   xmm4, xmm1, 0xc9
0000000142cf8964  0f59642470           mulps    xmm4, xmmword ptr [rsp + 0x70]
0000000142cf8969  410f59ce             mulps    xmm1, xmm14
0000000142cf896d  440f28742430         movaps   xmm14, xmmword ptr [rsp + 0x30]
0000000142cf8973  0f5ce1               subps    xmm4, xmm1
0000000142cf8976  0fc6e4c9             shufps   xmm4, xmm4, 0xc9
0000000142cf897a  0f58e4               addps    xmm4, xmm4
0000000142cf897d  410f58e7             addps    xmm4, xmm15
0000000142cf8981  4438b38a000000       cmp      byte ptr [rbx + 0x8a], r14b
0000000142cf8988  7420                 je       0x142cf89aa
0000000142cf898a  440f11943a30010000   movups   xmmword ptr [rdx + rdi + 0x130], xmm10
0000000142cf8993  0f280566c02800       movaps   xmm0, xmmword ptr [rip + 0x28c066]
0000000142cf899a  0f11843a40010000     movups   xmmword ptr [rdx + rdi + 0x140], xmm0
0000000142cf89a2  440f281556c02800     movaps   xmm10, xmmword ptr [rip + 0x28c056]
0000000142cf89aa  0f28156f233700       movaps   xmm2, xmmword ptr [rip + 0x37236f]
0000000142cf89b1  410f28da             movaps   xmm3, xmm10
0000000142cf89b5  488b83b0000000       mov      rax, qword ptr [rbx + 0xb0]
0000000142cf89bc  0f28ca               movaps   xmm1, xmm2
0000000142cf89bf  f30f10843a74010000   movss    xmm0, dword ptr [rdx + rdi + 0x174]
0000000142cf89c8  0fc6c000             shufps   xmm0, xmm0, 0
0000000142cf89cc  410f59c3             mulps    xmm0, xmm11
0000000142cf89d0  0f5cc8               subps    xmm1, xmm0
0000000142cf89d3  f30f10843a70010000   movss    xmm0, dword ptr [rdx + rdi + 0x170]
0000000142cf89dc  0fc6c000             shufps   xmm0, xmm0, 0
0000000142cf89e0  410f59c3             mulps    xmm0, xmm11
0000000142cf89e4  0f5dca               minps    xmm1, xmm2
0000000142cf89e7  0f5fd9               maxps    xmm3, xmm1
0000000142cf89ea  0f28ca               movaps   xmm1, xmm2
0000000142cf89ed  0f5cc8               subps    xmm1, xmm0
0000000142cf89f0  0f59dc               mulps    xmm3, xmm4
0000000142cf89f3  660f6f25f5c13a00     movdqa   xmm4, xmmword ptr [rip + 0x3ac1f5]
0000000142cf89fb  0f5dca               minps    xmm1, xmm2
0000000142cf89fe  440f5fd1             maxps    xmm10, xmm1
0000000142cf8a02  440f59d5             mulps    xmm10, xmm5
0000000142cf8a06  450f111401           movups   xmmword ptr [r9 + rax], xmm10
0000000142cf8a0b  488b83b0000000       mov      rax, qword ptr [rbx + 0xb0]
0000000142cf8a12  410f115c0110         movups   xmmword ptr [r9 + rax + 0x10], xmm3
0000000142cf8a18  0f2805e1bf2800       movaps   xmm0, xmmword ptr [rip + 0x28bfe1]
0000000142cf8a1f  0f104c3a50           movups   xmm1, xmmword ptr [rdx + rdi + 0x50]
0000000142cf8a24  0f11843aa0000000     movups   xmmword ptr [rdx + rdi + 0xa0], xmm0
0000000142cf8a2c  0f10443a60           movups   xmm0, xmmword ptr [rdx + rdi + 0x60]
0000000142cf8a31  0f11843a90000000     movups   xmmword ptr [rdx + rdi + 0x90], xmm0
0000000142cf8a39  0f118c3a80000000     movups   xmmword ptr [rdx + rdi + 0x80], xmm1
0000000142cf8a41  41ffc2               inc      r10d
0000000142cf8a44  4983c304             add      r11, 4
0000000142cf8a48  4983c040             add      r8, 0x40
0000000142cf8a4c  4983c120             add      r9, 0x20
0000000142cf8a50  443b93c0000000       cmp      r10d, dword ptr [rbx + 0xc0]
0000000142cf8a57  0f8c53f8ffff         jl       0x142cf82b0
0000000142cf8a5d  660f6f353b8d2800     movdqa   xmm6, xmmword ptr [rip + 0x288d3b]
0000000142cf8a65  418bee               mov      ebp, r14d
0000000142cf8a68  488b83a8000000       mov      rax, qword ptr [rbx + 0xa8]
0000000142cf8a6f  0f104350             movups   xmm0, xmmword ptr [rbx + 0x50]
0000000142cf8a73  48898424e0000000     mov      qword ptr [rsp + 0xe0], rax
0000000142cf8a7b  0f104b60             movups   xmm1, xmmword ptr [rbx + 0x60]
0000000142cf8a7f  488b83b0000000       mov      rax, qword ptr [rbx + 0xb0]
0000000142cf8a86  0f298424a0000000     movaps   xmmword ptr [rsp + 0xa0], xmm0
0000000142cf8a8e  0f104370             movups   xmm0, xmmword ptr [rbx + 0x70]
0000000142cf8a92  48898424e8000000     mov      qword ptr [rsp + 0xe8], rax
0000000142cf8a9a  488b83b8000000       mov      rax, qword ptr [rbx + 0xb8]
0000000142cf8aa1  0f298c24b0000000     movaps   xmmword ptr [rsp + 0xb0], xmm1
0000000142cf8aa9  0f108b80000000       movups   xmm1, xmmword ptr [rbx + 0x80]
0000000142cf8ab0  48898424f0000000     mov      qword ptr [rsp + 0xf0], rax
0000000142cf8ab8  0f298424c0000000     movaps   xmmword ptr [rsp + 0xc0], xmm0
0000000142cf8ac0  0f298c24d0000000     movaps   xmmword ptr [rsp + 0xd0], xmm1
0000000142cf8ac8  4439b3c4000000       cmp      dword ptr [rbx + 0xc4], r14d
0000000142cf8acf  7e42                 jle      0x142cf8b13
0000000142cf8ad1  498bf6               mov      rsi, r14
0000000142cf8ad4  0f1f4000             nop      dword ptr [rax]
0000000142cf8ad8  0f1f840000000000     nop      dword ptr [rax + rax]
0000000142cf8ae0  488b83a0000000       mov      rax, qword ptr [rbx + 0xa0]
0000000142cf8ae7  4c8d8424a0000000     lea      r8, [rsp + 0xa0]
0000000142cf8aef  488b13               mov      rdx, qword ptr [rbx]
0000000142cf8af2  48630c30             movsxd   rcx, dword ptr [rax + rsi]
0000000142cf8af6  4869c9e0000000       imul     rcx, rcx, 0xe0
0000000142cf8afd  4903cf               add      rcx, r15
0000000142cf8b00  e88b11feff           call     0x142cd9c90
0000000142cf8b05  ffc5                 inc      ebp
0000000142cf8b07  488d7604             lea      rsi, [rsi + 4]
0000000142cf8b0b  3babc4000000         cmp      ebp, dword ptr [rbx + 0xc4]
0000000142cf8b11  7ccd                 jl       0x142cf8ae0
0000000142cf8b13  488d9424a0000000     lea      rdx, [rsp + 0xa0]
0000000142cf8b1b  488d4b08             lea      rcx, [rbx + 8]
0000000142cf8b1f  e8fc160200           call     0x142d1a220
0000000142cf8b24  488d4c2448           lea      rcx, [rsp + 0x48]
0000000142cf8b29  e892460000           call     0x142cfd1c0
0000000142cf8b2e  458be6               mov      r12d, r14d
0000000142cf8b31  4439b380000000       cmp      dword ptr [rbx + 0x80], r14d
0000000142cf8b38  7e66                 jle      0x142cf8ba0
0000000142cf8b3a  660f1f440000         nop      word ptr [rax + rax]
0000000142cf8b40  418bf6               mov      esi, r14d
0000000142cf8b43  4439b3c4000000       cmp      dword ptr [rbx + 0xc4], r14d
0000000142cf8b4a  7e37                 jle      0x142cf8b83
0000000142cf8b4c  498bee               mov      rbp, r14
0000000142cf8b4f  90                   nop      
0000000142cf8b50  488b83a0000000       mov      rax, qword ptr [rbx + 0xa0]
0000000142cf8b57  4c8d8424a0000000     lea      r8, [rsp + 0xa0]
0000000142cf8b5f  488b13               mov      rdx, qword ptr [rbx]
0000000142cf8b62  48630c28             movsxd   rcx, dword ptr [rax + rbp]
0000000142cf8b66  4869c9e0000000       imul     rcx, rcx, 0xe0
0000000142cf8b6d  4903cf               add      rcx, r15
0000000142cf8b70  e87b14feff           call     0x142cd9ff0
0000000142cf8b75  ffc6                 inc      esi
0000000142cf8b77  488d6d04             lea      rbp, [rbp + 4]
0000000142cf8b7b  3bb3c4000000         cmp      esi, dword ptr [rbx + 0xc4]
0000000142cf8b81  7ccd                 jl       0x142cf8b50
0000000142cf8b83  488d9424a0000000     lea      rdx, [rsp + 0xa0]
0000000142cf8b8b  488d4b08             lea      rcx, [rbx + 8]
0000000142cf8b8f  e82c330200           call     0x142d1bec0
0000000142cf8b94  41ffc4               inc      r12d
0000000142cf8b97  443ba380000000       cmp      r12d, dword ptr [rbx + 0x80]
0000000142cf8b9e  7ca0                 jl       0x142cf8b40
0000000142cf8ba0  488d4b08             lea      rcx, [rbx + 8]
0000000142cf8ba4  e8e73a0200           call     0x142d1c690
0000000142cf8ba9  458bc6               mov      r8d, r14d
0000000142cf8bac  66440f6f05bbbf2800   movdqa   xmm8, xmmword ptr [rip + 0x28bfbb]
0000000142cf8bb5  66440f6f2da2466200   movdqa   xmm13, xmmword ptr [rip + 0x6246a2]
0000000142cf8bbe  66440f6f0db9448f00   movdqa   xmm9, xmmword ptr [rip + 0x8f44b9]
0000000142cf8bc7  66440f6f25a0448f00   movdqa   xmm12, xmmword ptr [rip + 0x8f44a0]
0000000142cf8bd0  4439b3c0000000       cmp      dword ptr [rbx + 0xc0], r14d
0000000142cf8bd7  0f8e1a020000         jle      0x142cf8df7
0000000142cf8bdd  440f28350b478f00     movaps   xmm14, xmmword ptr [rip + 0x8f470b]
0000000142cf8be5  498bd6               mov      rdx, r14
0000000142cf8be8  f3440f103d277c4100   movss    xmm15, dword ptr [rip + 0x417c27]
0000000142cf8bf1  4d8bce               mov      r9, r14
0000000142cf8bf4  f3440f1015e71e2800   movss    xmm10, dword ptr [rip + 0x281ee7]
0000000142cf8bfd  0f1f00               nop      dword ptr [rax]
0000000142cf8c00  488b8390000000       mov      rax, qword ptr [rbx + 0x90]
0000000142cf8c07  4a630c08             movsxd   rcx, dword ptr [rax + r9]
0000000142cf8c0b  4c69d1c0010000       imul     r10, rcx, 0x1c0
0000000142cf8c12  4180bc3aac01000002   cmp      byte ptr [r10 + rdi + 0x1ac], 2
0000000142cf8c1b  0f84b6010000         je       0x142cf8dd7
0000000142cf8c21  488b83b0000000       mov      rax, qword ptr [rbx + 0xb0]
0000000142cf8c28  0f280d61a63800       movaps   xmm1, xmmword ptr [rip + 0x38a661]
0000000142cf8c2f  0f101c02             movups   xmm3, xmmword ptr [rdx + rax]
0000000142cf8c33  0f10640210           movups   xmm4, xmmword ptr [rdx + rax + 0x10]
0000000142cf8c38  0f28c3               movaps   xmm0, xmm3
0000000142cf8c3b  0f54c1               andps    xmm0, xmm1
0000000142cf8c3e  0fc2c100             cmpeqps  xmm0, xmm1
0000000142cf8c42  0f50c0               movmskps eax, xmm0
0000000142cf8c45  a807                 test     al, 7
0000000142cf8c47  7511                 jne      0x142cf8c5a
0000000142cf8c49  0f28c4               movaps   xmm0, xmm4
0000000142cf8c4c  0f54c1               andps    xmm0, xmm1
0000000142cf8c4f  0fc2c100             cmpeqps  xmm0, xmm1
0000000142cf8c53  0f50c0               movmskps eax, xmm0
0000000142cf8c56  a807                 test     al, 7
0000000142cf8c58  740a                 je       0x142cf8c64
0000000142cf8c5a  0f281d9fbd2800       movaps   xmm3, xmmword ptr [rip + 0x28bd9f]
0000000142cf8c61  0f28e3               movaps   xmm4, xmm3
0000000142cf8c64  0f282db5203700       movaps   xmm5, xmmword ptr [rip + 0x3720b5]
0000000142cf8c6b  0f28d3               movaps   xmm2, xmm3
0000000142cf8c6e  410f59d3             mulps    xmm2, xmm11
0000000142cf8c72  0f59d2               mulps    xmm2, xmm2
0000000142cf8c75  0f28ca               movaps   xmm1, xmm2
0000000142cf8c78  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cf8c7c  f30f58d1             addss    xmm2, xmm1
0000000142cf8c80  0f28c1               movaps   xmm0, xmm1
0000000142cf8c83  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cf8c87  f30f58d0             addss    xmm2, xmm0
0000000142cf8c8b  410f28c5             movaps   xmm0, xmm13
0000000142cf8c8f  0f28ca               movaps   xmm1, xmm2
0000000142cf8c92  0fc6ca00             shufps   xmm1, xmm2, 0
0000000142cf8c96  0fc2c101             cmpltps  xmm0, xmm1
0000000142cf8c9a  0f50c0               movmskps eax, xmm0
0000000142cf8c9d  83f80f               cmp      eax, 0xf
0000000142cf8ca0  750f                 jne      0x142cf8cb1
0000000142cf8ca2  f30f51d2             sqrtss   xmm2, xmm2
0000000142cf8ca6  410f28e8             movaps   xmm5, xmm8
0000000142cf8caa  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cf8cae  0f5eea               divps    xmm5, xmm2
0000000142cf8cb1  4538b43ab5010000     cmp      byte ptr [r10 + rdi + 0x1b5], r14b
0000000142cf8cb9  7549                 jne      0x142cf8d04
0000000142cf8cbb  0f28d4               movaps   xmm2, xmm4
0000000142cf8cbe  410f59d3             mulps    xmm2, xmm11
0000000142cf8cc2  0f59d2               mulps    xmm2, xmm2
0000000142cf8cc5  0f28ca               movaps   xmm1, xmm2
0000000142cf8cc8  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cf8ccc  f30f58d1             addss    xmm2, xmm1
0000000142cf8cd0  0f28c1               movaps   xmm0, xmm1
0000000142cf8cd3  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cf8cd7  f30f58d0             addss    xmm2, xmm0
0000000142cf8cdb  410f28c4             movaps   xmm0, xmm12
0000000142cf8cdf  0f28ca               movaps   xmm1, xmm2
0000000142cf8ce2  0fc6ca00             shufps   xmm1, xmm2, 0
0000000142cf8ce6  0fc2c101             cmpltps  xmm0, xmm1
0000000142cf8cea  0f50c0               movmskps eax, xmm0
0000000142cf8ced  83f80f               cmp      eax, 0xf
0000000142cf8cf0  7512                 jne      0x142cf8d04
0000000142cf8cf2  f30f51d2             sqrtss   xmm2, xmm2
0000000142cf8cf6  410f28c1             movaps   xmm0, xmm9
0000000142cf8cfa  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cf8cfe  0f5ec2               divps    xmm0, xmm2
0000000142cf8d01  0f5de8               minps    xmm5, xmm0
0000000142cf8d04  488b83a8000000       mov      rax, qword ptr [rbx + 0xa8]
0000000142cf8d0b  0f28ce               movaps   xmm1, xmm6
0000000142cf8d0e  0f28fd               movaps   xmm7, xmm5
0000000142cf8d11  0f59ec               mulps    xmm5, xmm4
0000000142cf8d14  0f59fb               mulps    xmm7, xmm3
0000000142cf8d17  0f28f5               movaps   xmm6, xmm5
0000000142cf8d1a  0fc6f555             shufps   xmm6, xmm5, 0x55
0000000142cf8d1e  0f28c7               movaps   xmm0, xmm7
0000000142cf8d21  410f59c3             mulps    xmm0, xmm11
0000000142cf8d25  0f580410             addps    xmm0, xmmword ptr [rax + rdx]
0000000142cf8d29  0f110410             movups   xmmword ptr [rax + rdx], xmm0
0000000142cf8d2d  488b83a8000000       mov      rax, qword ptr [rbx + 0xa8]
0000000142cf8d34  0f10641010           movups   xmm4, xmmword ptr [rax + rdx + 0x10]
0000000142cf8d39  0f57cc               xorps    xmm1, xmm4
0000000142cf8d3c  0f28d4               movaps   xmm2, xmm4
0000000142cf8d3f  0fc6d127             shufps   xmm2, xmm1, 0x27
0000000142cf8d43  0f28dc               movaps   xmm3, xmm4
0000000142cf8d46  0fc6d993             shufps   xmm3, xmm1, 0x93
0000000142cf8d4a  0f28c4               movaps   xmm0, xmm4
0000000142cf8d4d  0fc6c14e             shufps   xmm0, xmm1, 0x4e
0000000142cf8d51  0f28cd               movaps   xmm1, xmm5
0000000142cf8d54  0f59f0               mulps    xmm6, xmm0
0000000142cf8d57  0f28c5               movaps   xmm0, xmm5
0000000142cf8d5a  0fc6c5aa             shufps   xmm0, xmm5, 0xaa
0000000142cf8d5e  0fc6cd00             shufps   xmm1, xmm5, 0
0000000142cf8d62  0fc6d2d8             shufps   xmm2, xmm2, 0xd8
0000000142cf8d66  0f59ca               mulps    xmm1, xmm2
0000000142cf8d69  0fc6dbc6             shufps   xmm3, xmm3, 0xc6
0000000142cf8d6d  0f59c3               mulps    xmm0, xmm3
0000000142cf8d70  0f58f1               addps    xmm6, xmm1
0000000142cf8d73  0f58f0               addps    xmm6, xmm0
0000000142cf8d76  410f28c6             movaps   xmm0, xmm14
0000000142cf8d7a  410f59c3             mulps    xmm0, xmm11
0000000142cf8d7e  0f59f0               mulps    xmm6, xmm0
0000000142cf8d81  0f58f4               addps    xmm6, xmm4
0000000142cf8d84  0f28c6               movaps   xmm0, xmm6
0000000142cf8d87  0f59c6               mulps    xmm0, xmm6
0000000142cf8d8a  0f28c8               movaps   xmm1, xmm0
0000000142cf8d8d  0fc6c8b1             shufps   xmm1, xmm0, 0xb1
0000000142cf8d91  0f58c8               addps    xmm1, xmm0
0000000142cf8d94  0f28d1               movaps   xmm2, xmm1
0000000142cf8d97  0fc6d14e             shufps   xmm2, xmm1, 0x4e
0000000142cf8d9b  0f58d1               addps    xmm2, xmm1
0000000142cf8d9e  410f2fd7             comiss   xmm2, xmm15
0000000142cf8da2  761c                 jbe      0x142cf8dc0
0000000142cf8da4  0f57c9               xorps    xmm1, xmm1
0000000142cf8da7  f30f51d2             sqrtss   xmm2, xmm2
0000000142cf8dab  f3410f10ca           movss    xmm1, xmm10
0000000142cf8db0  f30f5eca             divss    xmm1, xmm2
0000000142cf8db4  0fc6c900             shufps   xmm1, xmm1, 0
0000000142cf8db8  0f59ce               mulps    xmm1, xmm6
0000000142cf8dbb  0f114c1010           movups   xmmword ptr [rax + rdx + 0x10], xmm1
0000000142cf8dc0  488b83b0000000       mov      rax, qword ptr [rbx + 0xb0]
0000000142cf8dc7  0f113c02             movups   xmmword ptr [rdx + rax], xmm7
0000000142cf8dcb  488b83b0000000       mov      rax, qword ptr [rbx + 0xb0]
0000000142cf8dd2  0f116c0210           movups   xmmword ptr [rdx + rax + 0x10], xmm5
0000000142cf8dd7  660f6f35c1892800     movdqa   xmm6, xmmword ptr [rip + 0x2889c1]
0000000142cf8ddf  41ffc0               inc      r8d
0000000142cf8de2  4983c104             add      r9, 4
0000000142cf8de6  4883c220             add      rdx, 0x20
0000000142cf8dea  443b83c0000000       cmp      r8d, dword ptr [rbx + 0xc0]
0000000142cf8df1  0f8c09feffff         jl       0x142cf8c00
0000000142cf8df7  488d4c2450           lea      rcx, [rsp + 0x50]
0000000142cf8dfc  e8bf430000           call     0x142cfd1c0
0000000142cf8e01  458be6               mov      r12d, r14d
0000000142cf8e04  660f6f35c4623700     movdqa   xmm6, xmmword ptr [rip + 0x3762c4]
0000000142cf8e0c  440f28bc2410010000   movaps   xmm15, xmmword ptr [rsp + 0x110]
0000000142cf8e15  440f28b42420010000   movaps   xmm14, xmmword ptr [rsp + 0x120]
0000000142cf8e1e  440f28ac2430010000   movaps   xmm13, xmmword ptr [rsp + 0x130]
0000000142cf8e27  440f28a42440010000   movaps   xmm12, xmmword ptr [rsp + 0x140]
0000000142cf8e30  440f28942460010000   movaps   xmm10, xmmword ptr [rsp + 0x160]
0000000142cf8e39  440f288c2470010000   movaps   xmm9, xmmword ptr [rsp + 0x170]
0000000142cf8e42  440f28842480010000   movaps   xmm8, xmmword ptr [rsp + 0x180]
0000000142cf8e4b  0f28bc2490010000     movaps   xmm7, xmmword ptr [rsp + 0x190]
0000000142cf8e53  4439b384000000       cmp      dword ptr [rbx + 0x84], r14d
0000000142cf8e5a  7e6e                 jle      0x142cf8eca
0000000142cf8e5c  0f1f4000             nop      dword ptr [rax]
0000000142cf8e60  418bf6               mov      esi, r14d
0000000142cf8e63  4439b3c4000000       cmp      dword ptr [rbx + 0xc4], r14d
0000000142cf8e6a  7e37                 jle      0x142cf8ea3
0000000142cf8e6c  498bee               mov      rbp, r14
0000000142cf8e6f  90                   nop      
0000000142cf8e70  488b83a0000000       mov      rax, qword ptr [rbx + 0xa0]
0000000142cf8e77  4c8d8424a0000000     lea      r8, [rsp + 0xa0]
0000000142cf8e7f  488b13               mov      rdx, qword ptr [rbx]
0000000142cf8e82  48630c28             movsxd   rcx, dword ptr [rax + rbp]
0000000142cf8e86  4869c9e0000000       imul     rcx, rcx, 0xe0
0000000142cf8e8d  4903cf               add      rcx, r15
0000000142cf8e90  e85b10feff           call     0x142cd9ef0
0000000142cf8e95  ffc6                 inc      esi
0000000142cf8e97  488d6d04             lea      rbp, [rbp + 4]
0000000142cf8e9b  3bb3c4000000         cmp      esi, dword ptr [rbx + 0xc4]
0000000142cf8ea1  7ccd                 jl       0x142cf8e70
0000000142cf8ea3  4c8d442430           lea      r8, [rsp + 0x30]
0000000142cf8ea8  0f29742430           movaps   xmmword ptr [rsp + 0x30], xmm6
0000000142cf8ead  488d9424a0000000     lea      rdx, [rsp + 0xa0]
0000000142cf8eb5  488d4b08             lea      rcx, [rbx + 8]
0000000142cf8eb9  e8222a0200           call     0x142d1b8e0
0000000142cf8ebe  41ffc4               inc      r12d
0000000142cf8ec1  443ba384000000       cmp      r12d, dword ptr [rbx + 0x84]
0000000142cf8ec8  7c96                 jl       0x142cf8e60
0000000142cf8eca  8b83c0000000         mov      eax, dword ptr [rbx + 0xc0]
0000000142cf8ed0  418bee               mov      ebp, r14d
0000000142cf8ed3  0f28b424a0010000     movaps   xmm6, xmmword ptr [rsp + 0x1a0]
0000000142cf8edb  4c8bac24b8010000     mov      r13, qword ptr [rsp + 0x1b8]
0000000142cf8ee3  4c8ba424f8010000     mov      r12, qword ptr [rsp + 0x1f8]
0000000142cf8eeb  85c0                 test     eax, eax
0000000142cf8eed  0f8e25010000         jle      0x142cf9018
0000000142cf8ef3  498bf6               mov      rsi, r14
0000000142cf8ef6  4d8bfe               mov      r15, r14
0000000142cf8ef9  0f1f8000000000       nop      dword ptr [rax]
0000000142cf8f00  488b8390000000       mov      rax, qword ptr [rbx + 0x90]
0000000142cf8f07  4a630c38             movsxd   rcx, dword ptr [rax + r15]
0000000142cf8f0b  4869c9c0010000       imul     rcx, rcx, 0x1c0
0000000142cf8f12  4803cf               add      rcx, rdi
0000000142cf8f15  80b9ac01000002       cmp      byte ptr [rcx + 0x1ac], 2
0000000142cf8f1c  0f84de000000         je       0x142cf9000
0000000142cf8f22  0f280d67a33800       movaps   xmm1, xmmword ptr [rip + 0x38a367]
0000000142cf8f29  488b93a8000000       mov      rdx, qword ptr [rbx + 0xa8]
0000000142cf8f30  0f102c32             movups   xmm5, xmmword ptr [rdx + rsi]
0000000142cf8f34  0f28c5               movaps   xmm0, xmm5
0000000142cf8f37  0f54c1               andps    xmm0, xmm1
0000000142cf8f3a  0fc2c100             cmpeqps  xmm0, xmm1
0000000142cf8f3e  0f50c0               movmskps eax, xmm0
0000000142cf8f41  a807                 test     al, 7
0000000142cf8f43  7579                 jne      0x142cf8fbe
0000000142cf8f45  0f10643210           movups   xmm4, xmmword ptr [rdx + rsi + 0x10]
0000000142cf8f4a  0f28c4               movaps   xmm0, xmm4
0000000142cf8f4d  0f54c1               andps    xmm0, xmm1
0000000142cf8f50  0fc2c100             cmpeqps  xmm0, xmm1
0000000142cf8f54  0f50c0               movmskps eax, xmm0
0000000142cf8f57  85c0                 test     eax, eax
0000000142cf8f59  7563                 jne      0x142cf8fbe
0000000142cf8f5b  0f105970             movups   xmm3, xmmword ptr [rcx + 0x70]
0000000142cf8f5f  0f28d4               movaps   xmm2, xmm4
0000000142cf8f62  0fc6d4c9             shufps   xmm2, xmm4, 0xc9
0000000142cf8f66  0f28cb               movaps   xmm1, xmm3
0000000142cf8f69  0fc6cbc9             shufps   xmm1, xmm3, 0xc9
0000000142cf8f6d  0f28c2               movaps   xmm0, xmm2
0000000142cf8f70  0f59cc               mulps    xmm1, xmm4
0000000142cf8f73  0f59c3               mulps    xmm0, xmm3
0000000142cf8f76  0f116950             movups   xmmword ptr [rcx + 0x50], xmm5
0000000142cf8f7a  0f116160             movups   xmmword ptr [rcx + 0x60], xmm4
0000000142cf8f7e  0f116120             movups   xmmword ptr [rcx + 0x20], xmm4
0000000142cf8f82  0f5cc8               subps    xmm1, xmm0
0000000142cf8f85  0f28c4               movaps   xmm0, xmm4
0000000142cf8f88  0fc6c4ff             shufps   xmm0, xmm4, 0xff
0000000142cf8f8c  0f59c3               mulps    xmm0, xmm3
0000000142cf8f8f  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cf8f93  0f58c1               addps    xmm0, xmm1
0000000142cf8f96  0f28c8               movaps   xmm1, xmm0
0000000142cf8f99  0fc6c8c9             shufps   xmm1, xmm0, 0xc9
0000000142cf8f9d  0f59cc               mulps    xmm1, xmm4
0000000142cf8fa0  0f59c2               mulps    xmm0, xmm2
0000000142cf8fa3  0f5cc8               subps    xmm1, xmm0
0000000142cf8fa6  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cf8faa  0f58c9               addps    xmm1, xmm1
0000000142cf8fad  0f58cb               addps    xmm1, xmm3
0000000142cf8fb0  0f5ce9               subps    xmm5, xmm1
0000000142cf8fb3  0f116910             movups   xmmword ptr [rcx + 0x10], xmm5
0000000142cf8fb7  0f280dd2a23800       movaps   xmm1, xmmword ptr [rip + 0x38a2d2]
0000000142cf8fbe  488b93b0000000       mov      rdx, qword ptr [rbx + 0xb0]
0000000142cf8fc5  0f101c16             movups   xmm3, xmmword ptr [rsi + rdx]
0000000142cf8fc9  0f28c3               movaps   xmm0, xmm3
0000000142cf8fcc  0f54c1               andps    xmm0, xmm1
0000000142cf8fcf  0fc2c100             cmpeqps  xmm0, xmm1
0000000142cf8fd3  0f50c0               movmskps eax, xmm0
0000000142cf8fd6  a807                 test     al, 7
0000000142cf8fd8  751e                 jne      0x142cf8ff8
0000000142cf8fda  0f10541610           movups   xmm2, xmmword ptr [rsi + rdx + 0x10]
0000000142cf8fdf  0f28c2               movaps   xmm0, xmm2
0000000142cf8fe2  0f54c1               andps    xmm0, xmm1
0000000142cf8fe5  0fc2c100             cmpeqps  xmm0, xmm1
0000000142cf8fe9  0f50c0               movmskps eax, xmm0
0000000142cf8fec  a807                 test     al, 7
0000000142cf8fee  7508                 jne      0x142cf8ff8
0000000142cf8ff0  0f115930             movups   xmmword ptr [rcx + 0x30], xmm3
0000000142cf8ff4  0f115140             movups   xmmword ptr [rcx + 0x40], xmm2
0000000142cf8ff8  488b13               mov      rdx, qword ptr [rbx]
0000000142cf8ffb  e8f0a0fbff           call     0x142cb30f0
0000000142cf9000  8b83c0000000         mov      eax, dword ptr [rbx + 0xc0]
0000000142cf9006  ffc5                 inc      ebp
0000000142cf9008  4983c704             add      r15, 4
0000000142cf900c  4883c620             add      rsi, 0x20
0000000142cf9010  3be8                 cmp      ebp, eax
0000000142cf9012  0f8ce8feffff         jl       0x142cf8f00
0000000142cf9018  4c8bbc24b0010000     mov      r15, qword ptr [rsp + 0x1b0]
0000000142cf9020  488bb424f0010000     mov      rsi, qword ptr [rsp + 0x1f0]
0000000142cf9028  488bac24e8010000     mov      rbp, qword ptr [rsp + 0x1e8]
0000000142cf9030  c683d800000001       mov      byte ptr [rbx + 0xd8], 1
0000000142cf9037  4438b389000000       cmp      byte ptr [rbx + 0x89], r14b
0000000142cf903e  0f846c010000         je       0x142cf91b0
0000000142cf9044  f30f101d8cb42800     movss    xmm3, dword ptr [rip + 0x28b48c]
0000000142cf904c  458bc6               mov      r8d, r14d
0000000142cf904f  660f6f25f93f8f00     movdqa   xmm4, xmmword ptr [rip + 0x8f3ff9]
0000000142cf9057  660f6f2d01408f00     movdqa   xmm5, xmmword ptr [rip + 0x8f4001]
0000000142cf905f  85c0                 test     eax, eax
0000000142cf9061  0f8e42010000         jle      0x142cf91a9
0000000142cf9067  4d8bce               mov      r9, r14
0000000142cf906a  660f1f440000         nop      word ptr [rax + rax]
0000000142cf9070  488b8390000000       mov      rax, qword ptr [rbx + 0x90]
0000000142cf9077  4a630c08             movsxd   rcx, dword ptr [rax + r9]
0000000142cf907b  4869d1c0010000       imul     rdx, rcx, 0x1c0
0000000142cf9082  80bc3aac01000002     cmp      byte ptr [rdx + rdi + 0x1ac], 2
0000000142cf908a  0f849a000000         je       0x142cf912a
0000000142cf9090  4438b43aad010000     cmp      byte ptr [rdx + rdi + 0x1ad], r14b
0000000142cf9098  0f8481000000         je       0x142cf911f
0000000142cf909e  0f10543a40           movups   xmm2, xmmword ptr [rdx + rdi + 0x40]
0000000142cf90a3  0f59d2               mulps    xmm2, xmm2
0000000142cf90a6  0f28ca               movaps   xmm1, xmm2
0000000142cf90a9  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cf90ad  f30f58d1             addss    xmm2, xmm1
0000000142cf90b1  0f28c1               movaps   xmm0, xmm1
0000000142cf90b4  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cf90b8  f30f58d0             addss    xmm2, xmm0
0000000142cf90bc  0f28c5               movaps   xmm0, xmm5
0000000142cf90bf  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cf90c3  0fc2c201             cmpltps  xmm0, xmm2
0000000142cf90c7  0f50c0               movmskps eax, xmm0
0000000142cf90ca  83f80f               cmp      eax, 0xf
0000000142cf90cd  7450                 je       0x142cf911f
0000000142cf90cf  0f10543a30           movups   xmm2, xmmword ptr [rdx + rdi + 0x30]
0000000142cf90d4  0f59d2               mulps    xmm2, xmm2
0000000142cf90d7  0f28ca               movaps   xmm1, xmm2
0000000142cf90da  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cf90de  f30f58d1             addss    xmm2, xmm1
0000000142cf90e2  0f28c1               movaps   xmm0, xmm1
0000000142cf90e5  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cf90e9  f30f58d0             addss    xmm2, xmm0
0000000142cf90ed  0f28c4               movaps   xmm0, xmm4
0000000142cf90f0  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cf90f4  0fc2c201             cmpltps  xmm0, xmm2
0000000142cf90f8  0f50c0               movmskps eax, xmm0
0000000142cf90fb  83f80f               cmp      eax, 0xf
0000000142cf90fe  741f                 je       0x142cf911f
0000000142cf9100  410f28c3             movaps   xmm0, xmm11
0000000142cf9104  f30f58843a7c010000   addss    xmm0, dword ptr [rdx + rdi + 0x17c]
0000000142cf910d  f30f11843a7c010000   movss    dword ptr [rdx + rdi + 0x17c], xmm0
0000000142cf9116  f30f5dc3             minss    xmm0, xmm3
0000000142cf911a  0f28d8               movaps   xmm3, xmm0
0000000142cf911d  eb0b                 jmp      0x142cf912a
0000000142cf911f  4489b43a7c010000     mov      dword ptr [rdx + rdi + 0x17c], r14d
0000000142cf9127  0f57db               xorps    xmm3, xmm3
0000000142cf912a  8b83c0000000         mov      eax, dword ptr [rbx + 0xc0]
0000000142cf9130  41ffc0               inc      r8d
0000000142cf9133  4983c104             add      r9, 4
0000000142cf9137  443bc0               cmp      r8d, eax
0000000142cf913a  0f8c30ffffff         jl       0x142cf9070
0000000142cf9140  0f2f1db17e2800       comiss   xmm3, dword ptr [rip + 0x287eb1]
0000000142cf9147  7267                 jb       0x142cf91b0
0000000142cf9149  85c0                 test     eax, eax
0000000142cf914b  7e5c                 jle      0x142cf91a9
0000000142cf914d  498bd6               mov      rdx, r14
0000000142cf9150  488b8390000000       mov      rax, qword ptr [rbx + 0x90]
0000000142cf9157  488d5204             lea      rdx, [rdx + 4]
0000000142cf915b  0f28059eb82800       movaps   xmm0, xmmword ptr [rip + 0x28b89e]
0000000142cf9162  41ffc6               inc      r14d
0000000142cf9165  48634c10fc           movsxd   rcx, dword ptr [rax + rdx - 4]
0000000142cf916a  4869c1c0010000       imul     rax, rcx, 0x1c0
0000000142cf9171  0f11443830           movups   xmmword ptr [rax + rdi + 0x30], xmm0
0000000142cf9176  0f280d83b82800       movaps   xmm1, xmmword ptr [rip + 0x28b883]
0000000142cf917d  0f114c3840           movups   xmmword ptr [rax + rdi + 0x40], xmm1
0000000142cf9182  0f280577b82800       movaps   xmm0, xmmword ptr [rip + 0x28b877]
0000000142cf9189  0f11843830010000     movups   xmmword ptr [rax + rdi + 0x130], xmm0
0000000142cf9191  0f280d68b82800       movaps   xmm1, xmmword ptr [rip + 0x28b868]
0000000142cf9198  0f118c3840010000     movups   xmmword ptr [rax + rdi + 0x140], xmm1
0000000142cf91a0  443bb3c0000000       cmp      r14d, dword ptr [rbx + 0xc0]
0000000142cf91a7  7ca7                 jl       0x142cf9150
0000000142cf91a9  c683d800000000       mov      byte ptr [rbx + 0xd8], 0
0000000142cf91b0  488b8c2400010000     mov      rcx, qword ptr [rsp + 0x100]
0000000142cf91b8  4833cc               xor      rcx, rsp
0000000142cf91bb  e880ab9cff           call     0x1426c3d40
0000000142cf91c0  440f289c2450010000   movaps   xmm11, xmmword ptr [rsp + 0x150]
0000000142cf91c9  4881c4c0010000       add      rsp, 0x1c0
0000000142cf91d0  415e                 pop      r14
0000000142cf91d2  5f                   pop      rdi
0000000142cf91d3  5b                   pop      rbx
0000000142cf91d4  c3                   ret      
