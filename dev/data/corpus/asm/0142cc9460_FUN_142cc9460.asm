; 0x142cc9460..0x142cc9feb linear .pdata disassembly
0000000142cc9460  488bc4               mov      rax, rsp
0000000142cc9463  48895810             mov      qword ptr [rax + 0x10], rbx
0000000142cc9467  48897018             mov      qword ptr [rax + 0x18], rsi
0000000142cc946b  48897820             mov      qword ptr [rax + 0x20], rdi
0000000142cc946f  55                   push     rbp
0000000142cc9470  4154                 push     r12
0000000142cc9472  4155                 push     r13
0000000142cc9474  4156                 push     r14
0000000142cc9476  4157                 push     r15
0000000142cc9478  488da828f6ffff       lea      rbp, [rax - 0x9d8]
0000000142cc947f  4881ecb00a0000       sub      rsp, 0xab0
0000000142cc9486  0f2970c8             movaps   xmmword ptr [rax - 0x38], xmm6
0000000142cc948a  0f2978b8             movaps   xmmword ptr [rax - 0x48], xmm7
0000000142cc948e  440f2940a8           movaps   xmmword ptr [rax - 0x58], xmm8
0000000142cc9493  440f294898           movaps   xmmword ptr [rax - 0x68], xmm9
0000000142cc9498  440f295088           movaps   xmmword ptr [rax - 0x78], xmm10
0000000142cc949d  440f299878ffffff     movaps   xmmword ptr [rax - 0x88], xmm11
0000000142cc94a5  440f29a068ffffff     movaps   xmmword ptr [rax - 0x98], xmm12
0000000142cc94ad  440f29a858ffffff     movaps   xmmword ptr [rax - 0xa8], xmm13
0000000142cc94b5  440f29b048ffffff     movaps   xmmword ptr [rax - 0xb8], xmm14
0000000142cc94bd  440f29b838ffffff     movaps   xmmword ptr [rax - 0xc8], xmm15
0000000142cc94c5  488b0574cadf00       mov      rax, qword ptr [rip + 0xdfca74]
0000000142cc94cc  4833c4               xor      rax, rsp
0000000142cc94cf  48898500090000       mov      qword ptr [rbp + 0x900], rax
0000000142cc94d6  0f105250             movups   xmm2, xmmword ptr [rdx + 0x50]
0000000142cc94da  4c8bea               mov      r13, rdx
0000000142cc94dd  0f282d5cb63d00       movaps   xmm5, xmmword ptr [rip + 0x3db65c]
0000000142cc94e4  0f28da               movaps   xmm3, xmm2
0000000142cc94e7  66440f6f35d04b4500   movdqa   xmm14, xmmword ptr [rip + 0x454bd0]
0000000142cc94f0  0f58da               addps    xmm3, xmm2
0000000142cc94f3  660f6f35f5b63d00     movdqa   xmm6, xmmword ptr [rip + 0x3db6f5]
0000000142cc94fb  4c8bc9               mov      r9, rcx
0000000142cc94fe  0f104210             movups   xmm0, xmmword ptr [rdx + 0x10]
0000000142cc9502  48894c2430           mov      qword ptr [rsp + 0x30], rcx
0000000142cc9507  0f107a30             movups   xmm7, xmmword ptr [rdx + 0x30]
0000000142cc950b  440f102a             movups   xmm13, xmmword ptr [rdx]
0000000142cc950f  440f106220           movups   xmm12, xmmword ptr [rdx + 0x20]
0000000142cc9514  440f105a40           movups   xmm11, xmmword ptr [rdx + 0x40]
0000000142cc9519  0f28cb               movaps   xmm1, xmm3
0000000142cc951c  0f59ca               mulps    xmm1, xmm2
0000000142cc951f  0f28e6               movaps   xmm4, xmm6
0000000142cc9522  410f5fc6             maxps    xmm0, xmm14
0000000142cc9526  410f5ffe             maxps    xmm7, xmm14
0000000142cc952a  0f2945a0             movaps   xmmword ptr [rbp - 0x60], xmm0
0000000142cc952e  0f58f8               addps    xmm7, xmm0
0000000142cc9531  0f28c1               movaps   xmm0, xmm1
0000000142cc9534  0fc6c1c1             shufps   xmm0, xmm1, 0xc1
0000000142cc9538  0f54c5               andps    xmm0, xmm5
0000000142cc953b  0fc6c9da             shufps   xmm1, xmm1, 0xda
0000000142cc953f  0f5ce0               subps    xmm4, xmm0
0000000142cc9542  0f54cd               andps    xmm1, xmm5
0000000142cc9545  0f28c2               movaps   xmm0, xmm2
0000000142cc9548  0fc6c2d0             shufps   xmm0, xmm2, 0xd0
0000000142cc954c  0fc6d2ff             shufps   xmm2, xmm2, 0xff
0000000142cc9550  0f5ce1               subps    xmm4, xmm1
0000000142cc9553  0f28cb               movaps   xmm1, xmm3
0000000142cc9556  0fc6cbe6             shufps   xmm1, xmm3, 0xe6
0000000142cc955a  0f59c8               mulps    xmm1, xmm0
0000000142cc955d  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142cc9561  0f59da               mulps    xmm3, xmm2
0000000142cc9564  440f28cc             movaps   xmm9, xmm4
0000000142cc9568  0f105270             movups   xmm2, xmmword ptr [rdx + 0x70]
0000000142cc956c  440f28d4             movaps   xmm10, xmm4
0000000142cc9570  440f28c3             movaps   xmm8, xmm3
0000000142cc9574  440f58c1             addps    xmm8, xmm1
0000000142cc9578  0f5ccb               subps    xmm1, xmm3
0000000142cc957b  0f28da               movaps   xmm3, xmm2
0000000142cc957e  0f58da               addps    xmm3, xmm2
0000000142cc9581  410f28c0             movaps   xmm0, xmm8
0000000142cc9585  0fc6c149             shufps   xmm0, xmm1, 0x49
0000000142cc9589  440fc6c1a0           shufps   xmm8, xmm1, 0xa0
0000000142cc958e  0f28cb               movaps   xmm1, xmm3
0000000142cc9591  0fc6c078             shufps   xmm0, xmm0, 0x78
0000000142cc9595  0f59ca               mulps    xmm1, xmm2
0000000142cc9598  440fc6c84c           shufps   xmm9, xmm0, 0x4c
0000000142cc959d  440fc6d0ed           shufps   xmm10, xmm0, 0xed
0000000142cc95a2  450fc6c088           shufps   xmm8, xmm8, 0x88
0000000142cc95a7  0f28c1               movaps   xmm0, xmm1
0000000142cc95aa  440fc6c4e4           shufps   xmm8, xmm4, 0xe4
0000000142cc95af  0fc6c1c1             shufps   xmm0, xmm1, 0xc1
0000000142cc95b3  0f54c5               andps    xmm0, xmm5
0000000142cc95b6  0fc6c9da             shufps   xmm1, xmm1, 0xda
0000000142cc95ba  0f5cf0               subps    xmm6, xmm0
0000000142cc95bd  450fc6c978           shufps   xmm9, xmm9, 0x78
0000000142cc95c2  0f54cd               andps    xmm1, xmm5
0000000142cc95c5  450fc6d272           shufps   xmm10, xmm10, 0x72
0000000142cc95ca  0f28c2               movaps   xmm0, xmm2
0000000142cc95cd  0fc6c2d0             shufps   xmm0, xmm2, 0xd0
0000000142cc95d1  0fc6d2ff             shufps   xmm2, xmm2, 0xff
0000000142cc95d5  0f5cf1               subps    xmm6, xmm1
0000000142cc95d8  0f28cb               movaps   xmm1, xmm3
0000000142cc95db  0fc6cbe6             shufps   xmm1, xmm3, 0xe6
0000000142cc95df  0f59c8               mulps    xmm1, xmm0
0000000142cc95e2  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142cc95e6  0f59da               mulps    xmm3, xmm2
0000000142cc95e9  0f28ee               movaps   xmm5, xmm6
0000000142cc95ec  0f28e3               movaps   xmm4, xmm3
0000000142cc95ef  0f58e1               addps    xmm4, xmm1
0000000142cc95f2  0f5ccb               subps    xmm1, xmm3
0000000142cc95f5  0f28de               movaps   xmm3, xmm6
0000000142cc95f8  0f28c4               movaps   xmm0, xmm4
0000000142cc95fb  0fc6c149             shufps   xmm0, xmm1, 0x49
0000000142cc95ff  0fc6c078             shufps   xmm0, xmm0, 0x78
0000000142cc9603  0fc6d84c             shufps   xmm3, xmm0, 0x4c
0000000142cc9607  0fc6e1a0             shufps   xmm4, xmm1, 0xa0
0000000142cc960b  448b7208             mov      r14d, dword ptr [rdx + 8]
0000000142cc960f  664d0f7ee0           movq     r8, xmm12
0000000142cc9614  0fc6e8ed             shufps   xmm5, xmm0, 0xed
0000000142cc9618  0fc6db78             shufps   xmm3, xmm3, 0x78
0000000142cc961c  0fc6e488             shufps   xmm4, xmm4, 0x88
0000000142cc9620  410f1008             movups   xmm1, xmmword ptr [r8]
0000000142cc9624  0fc6e6e4             shufps   xmm4, xmm6, 0xe4
0000000142cc9628  440f28f9             movaps   xmm15, xmm1
0000000142cc962c  0f107260             movups   xmm6, xmmword ptr [rdx + 0x60]
0000000142cc9630  0f28c1               movaps   xmm0, xmm1
0000000142cc9633  440fc6f900           shufps   xmm15, xmm1, 0
0000000142cc9638  440f59fb             mulps    xmm15, xmm3
0000000142cc963c  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc9640  0fc6ed72             shufps   xmm5, xmm5, 0x72
0000000142cc9644  0f59c5               mulps    xmm0, xmm5
0000000142cc9647  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142cc964b  440f58fe             addps    xmm15, xmm6
0000000142cc964f  0f59cc               mulps    xmm1, xmm4
0000000142cc9652  440f58f8             addps    xmm15, xmm0
0000000142cc9656  440f58f9             addps    xmm15, xmm1
0000000142cc965a  440f297d90           movaps   xmmword ptr [rbp - 0x70], xmm15
0000000142cc965f  4585f6               test     r14d, r14d
0000000142cc9662  7e59                 jle      0x142cc96bd
0000000142cc9664  488d8d00050000       lea      rcx, [rbp + 0x500]
0000000142cc966b  664c0f7eea           movq     rdx, xmm13
0000000142cc9670  482bd1               sub      rdx, rcx
0000000142cc9673  488d8500050000       lea      rax, [rbp + 0x500]
0000000142cc967a  418bce               mov      ecx, r14d
0000000142cc967d  0f1f00               nop      dword ptr [rax]
0000000142cc9680  0f100c10             movups   xmm1, xmmword ptr [rax + rdx]
0000000142cc9684  0f28d1               movaps   xmm2, xmm1
0000000142cc9687  0f28c1               movaps   xmm0, xmm1
0000000142cc968a  0fc6d100             shufps   xmm2, xmm1, 0
0000000142cc968e  410f59d1             mulps    xmm2, xmm9
0000000142cc9692  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc9696  410f59c2             mulps    xmm0, xmm10
0000000142cc969a  410f58d3             addps    xmm2, xmm11
0000000142cc969e  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142cc96a2  410f59c8             mulps    xmm1, xmm8
0000000142cc96a6  0f58d0               addps    xmm2, xmm0
0000000142cc96a9  0f58d1               addps    xmm2, xmm1
0000000142cc96ac  410f5cd7             subps    xmm2, xmm15
0000000142cc96b0  0f1110               movups   xmmword ptr [rax], xmm2
0000000142cc96b3  4883c010             add      rax, 0x10
0000000142cc96b7  4883e901             sub      rcx, 1
0000000142cc96bb  75c3                 jne      0x142cc9680
0000000142cc96bd  440f28153bb32b00     movaps   xmm10, xmmword ptr [rip + 0x2bb33b]
0000000142cc96c5  66410f73dc08         psrldq   xmm12, 8
0000000142cc96cb  450f28c2             movaps   xmm8, xmm10
0000000142cc96cf  66440f7ee6           movd     esi, xmm12
0000000142cc96d4  440f299500010000     movaps   xmmword ptr [rbp + 0x100], xmm10
0000000142cc96dc  83fe01               cmp      esi, 1
0000000142cc96df  7e62                 jle      0x142cc9743
0000000142cc96e1  488d8510010000       lea      rax, [rbp + 0x110]
0000000142cc96e8  4c2bc0               sub      r8, rax
0000000142cc96eb  488d8d10010000       lea      rcx, [rbp + 0x110]
0000000142cc96f2  8d56ff               lea      edx, [rsi - 1]
0000000142cc96f5  6666660f1f840000000000 nop      word ptr [rax + rax]
0000000142cc9700  420f104c0110         movups   xmm1, xmmword ptr [rcx + r8 + 0x10]
0000000142cc9706  0f28d1               movaps   xmm2, xmm1
0000000142cc9709  0f28c1               movaps   xmm0, xmm1
0000000142cc970c  0fc6d100             shufps   xmm2, xmm1, 0
0000000142cc9710  0f59d3               mulps    xmm2, xmm3
0000000142cc9713  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc9717  0f59c5               mulps    xmm0, xmm5
0000000142cc971a  0f58d6               addps    xmm2, xmm6
0000000142cc971d  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142cc9721  0f59cc               mulps    xmm1, xmm4
0000000142cc9724  0f58d0               addps    xmm2, xmm0
0000000142cc9727  0f58d1               addps    xmm2, xmm1
0000000142cc972a  410f5cd7             subps    xmm2, xmm15
0000000142cc972e  0f1111               movups   xmmword ptr [rcx], xmm2
0000000142cc9731  4883c110             add      rcx, 0x10
0000000142cc9735  4883ea01             sub      rdx, 1
0000000142cc9739  75c5                 jne      0x142cc9700
0000000142cc973b  440f288500010000     movaps   xmm8, xmmword ptr [rbp + 0x100]
0000000142cc9743  440f28ad00050000     movaps   xmm13, xmmword ptr [rbp + 0x500]
0000000142cc974b  410f5cfe             subps    xmm7, xmm14
0000000142cc974f  410f108580000000     movups   xmm0, xmmword ptr [r13 + 0x80]
0000000142cc9757  33d2                 xor      edx, edx
0000000142cc9759  66440f6f358e359200   movdqa   xmm14, xmmword ptr [rip + 0x92358e]
0000000142cc9762  410f28d0             movaps   xmm2, xmm8
0000000142cc9766  0f282553359200       movaps   xmm4, xmmword ptr [rip + 0x923553]
0000000142cc976d  410f5cd5             subps    xmm2, xmm13
0000000142cc9771  66440f6f2526802b00   movdqa   xmm12, xmmword ptr [rip + 0x2b8026]
0000000142cc977a  410f28f2             movaps   xmm6, xmm10
0000000142cc977e  0f28ad80000000       movaps   xmm5, xmmword ptr [rbp + 0x80]
0000000142cc9785  440f58f7             addps    xmm14, xmm7
0000000142cc9789  0f29442470           movaps   xmmword ptr [rsp + 0x70], xmm0
0000000142cc978e  4532e4               xor      r12b, r12b
0000000142cc9791  410f108590000000     movups   xmm0, xmmword ptr [r13 + 0x90]
0000000142cc9799  450f28cd             movaps   xmm9, xmm13
0000000142cc979d  0f294580             movaps   xmmword ptr [rbp - 0x80], xmm0
0000000142cc97a1  0f28da               movaps   xmm3, xmm2
0000000142cc97a4  8995f0000000         mov      dword ptr [rbp + 0xf0], edx
0000000142cc97aa  4533ff               xor      r15d, r15d
0000000142cc97ad  450f28de             movaps   xmm11, xmm14
0000000142cc97b1  0f29542420           movaps   xmmword ptr [rsp + 0x20], xmm2
0000000142cc97b6  450f59de             mulps    xmm11, xmm14
0000000142cc97ba  440f28fe             movaps   xmm15, xmm6
0000000142cc97be  0f297c2440           movaps   xmmword ptr [rsp + 0x40], xmm7
0000000142cc97c3  0f29642460           movaps   xmmword ptr [rsp + 0x60], xmm4
0000000142cc97c8  440f295c2450         movaps   xmmword ptr [rsp + 0x50], xmm11
0000000142cc97ce  0f59d2               mulps    xmm2, xmm2
0000000142cc97d1  41b801000000         mov      r8d, 1
0000000142cc97d7  0f28ca               movaps   xmm1, xmm2
0000000142cc97da  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cc97de  f30f58d1             addss    xmm2, xmm1
0000000142cc97e2  0f28c1               movaps   xmm0, xmm1
0000000142cc97e5  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc97e9  f30f58d0             addss    xmm2, xmm0
0000000142cc97ed  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cc97f1  0f28c2               movaps   xmm0, xmm2
0000000142cc97f4  410fc2c301           cmpltps  xmm0, xmm11
0000000142cc97f9  0f50c0               movmskps eax, xmm0
0000000142cc97fc  83f80f               cmp      eax, 0xf
0000000142cc97ff  0f8580000000         jne      0x142cc9885
0000000142cc9805  410f28c7             movaps   xmm0, xmm15
0000000142cc9809  410fc2c200           cmpeqps  xmm0, xmm10
0000000142cc980e  0f50c0               movmskps eax, xmm0
0000000142cc9811  83f80f               cmp      eax, 0xf
0000000142cc9814  0f852d050000         jne      0x142cc9d47
0000000142cc981a  4180bda100000000     cmp      byte ptr [r13 + 0xa1], 0
0000000142cc9822  0f8403060000         je       0x142cc9e2b
0000000142cc9828  0f28c4               movaps   xmm0, xmm4
0000000142cc982b  0fc2c202             cmpleps  xmm0, xmm2
0000000142cc982f  0f50c0               movmskps eax, xmm0
0000000142cc9832  83f80f               cmp      eax, 0xf
0000000142cc9835  7546                 jne      0x142cc987d
0000000142cc9837  660f6f05b1926c00     movdqa   xmm0, xmmword ptr [rip + 0x6c92b1]
0000000142cc983f  0fc2c201             cmpltps  xmm0, xmm2
0000000142cc9843  0f50c0               movmskps eax, xmm0
0000000142cc9846  83f80f               cmp      eax, 0xf
0000000142cc9849  0f8502050000         jne      0x142cc9d51
0000000142cc984f  0f51fa               sqrtps   xmm7, xmm2
0000000142cc9852  4532e4               xor      r12b, r12b
0000000142cc9855  0f5c3d74349200       subps    xmm7, xmmword ptr [rip + 0x923474]
0000000142cc985c  440f28f7             movaps   xmm14, xmm7
0000000142cc9860  0f297c2440           movaps   xmmword ptr [rsp + 0x40], xmm7
0000000142cc9865  440f583583349200     addps    xmm14, xmmword ptr [rip + 0x923483]
0000000142cc986d  450f28de             movaps   xmm11, xmm14
0000000142cc9871  450f59de             mulps    xmm11, xmm14
0000000142cc9875  440f295c2450         movaps   xmmword ptr [rsp + 0x50], xmm11
0000000142cc987b  eb08                 jmp      0x142cc9885
0000000142cc987d  41b401               mov      r12b, 1
0000000142cc9880  0f29542460           movaps   xmmword ptr [rsp + 0x60], xmm2
0000000142cc9885  4533db               xor      r11d, r11d
0000000142cc9888  33ff                 xor      edi, edi
0000000142cc988a  410f28e2             movaps   xmm4, xmm10
0000000142cc988e  418bc8               mov      ecx, r8d
0000000142cc9891  4183fe01             cmp      r14d, 1
0000000142cc9895  7e54                 jle      0x142cc98eb
0000000142cc9897  4c8d8d10050000       lea      r9, [rbp + 0x510]
0000000142cc989e  6690                 nop      
0000000142cc98a0  410f1011             movups   xmm2, xmmword ptr [r9]
0000000142cc98a4  410f5cd5             subps    xmm2, xmm13
0000000142cc98a8  0f59d3               mulps    xmm2, xmm3
0000000142cc98ab  0f28ca               movaps   xmm1, xmm2
0000000142cc98ae  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cc98b2  f30f58d1             addss    xmm2, xmm1
0000000142cc98b6  0f28c1               movaps   xmm0, xmm1
0000000142cc98b9  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc98bd  f30f58d0             addss    xmm2, xmm0
0000000142cc98c1  0f28c4               movaps   xmm0, xmm4
0000000142cc98c4  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cc98c8  0fc2c201             cmpltps  xmm0, xmm2
0000000142cc98cc  0f50c0               movmskps eax, xmm0
0000000142cc98cf  83f80f               cmp      eax, 0xf
0000000142cc98d2  7509                 jne      0x142cc98dd
0000000142cc98d4  0f28e2               movaps   xmm4, xmm2
0000000142cc98d7  448bd9               mov      r11d, ecx
0000000142cc98da  498bf8               mov      rdi, r8
0000000142cc98dd  ffc1                 inc      ecx
0000000142cc98df  49ffc0               inc      r8
0000000142cc98e2  4983c110             add      r9, 0x10
0000000142cc98e6  413bce               cmp      ecx, r14d
0000000142cc98e9  7cb5                 jl       0x142cc98a0
0000000142cc98eb  b801000000           mov      eax, 1
0000000142cc98f0  4533d2               xor      r10d, r10d
0000000142cc98f3  33db                 xor      ebx, ebx
0000000142cc98f5  410f28ec             movaps   xmm5, xmm12
0000000142cc98f9  0f57eb               xorps    xmm5, xmm3
0000000142cc98fc  410f28e2             movaps   xmm4, xmm10
0000000142cc9900  8bc8                 mov      ecx, eax
0000000142cc9902  448bc0               mov      r8d, eax
0000000142cc9905  3bf0                 cmp      esi, eax
0000000142cc9907  7e51                 jle      0x142cc995a
0000000142cc9909  4c8d8d10010000       lea      r9, [rbp + 0x110]
0000000142cc9910  410f1011             movups   xmm2, xmmword ptr [r9]
0000000142cc9914  410f5cd0             subps    xmm2, xmm8
0000000142cc9918  0f59d5               mulps    xmm2, xmm5
0000000142cc991b  0f28ca               movaps   xmm1, xmm2
0000000142cc991e  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cc9922  f30f58d1             addss    xmm2, xmm1
0000000142cc9926  0f28c1               movaps   xmm0, xmm1
0000000142cc9929  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc992d  f30f58d0             addss    xmm2, xmm0
0000000142cc9931  0f28c4               movaps   xmm0, xmm4
0000000142cc9934  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cc9938  0fc2c201             cmpltps  xmm0, xmm2
0000000142cc993c  0f50c0               movmskps eax, xmm0
0000000142cc993f  83f80f               cmp      eax, 0xf
0000000142cc9942  7509                 jne      0x142cc994d
0000000142cc9944  0f28e2               movaps   xmm4, xmm2
0000000142cc9947  448bd1               mov      r10d, ecx
0000000142cc994a  498bd8               mov      rbx, r8
0000000142cc994d  ffc1                 inc      ecx
0000000142cc994f  49ffc0               inc      r8
0000000142cc9952  4983c110             add      r9, 0x10
0000000142cc9956  3bce                 cmp      ecx, esi
0000000142cc9958  7cb6                 jl       0x142cc9910
0000000142cc995a  f30f103582112b00     movss    xmm6, dword ptr [rip + 0x2b1182]
0000000142cc9962  0f28d3               movaps   xmm2, xmm3
0000000142cc9965  440f28442470         movaps   xmm8, xmmword ptr [rsp + 0x70]
0000000142cc996b  4803ff               add      rdi, rdi
0000000142cc996e  0f59d3               mulps    xmm2, xmm3
0000000142cc9971  4803db               add      rbx, rbx
0000000142cc9974  440f108cfd00050000   movups   xmm9, xmmword ptr [rbp + rdi*8 + 0x500]
0000000142cc997d  0f10acdd00010000     movups   xmm5, xmmword ptr [rbp + rbx*8 + 0x100]
0000000142cc9985  0f28ca               movaps   xmm1, xmm2
0000000142cc9988  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cc998c  f30f58d1             addss    xmm2, xmm1
0000000142cc9990  0f28c1               movaps   xmm0, xmm1
0000000142cc9993  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc9997  f30f58d0             addss    xmm2, xmm0
0000000142cc999b  410f28c7             movaps   xmm0, xmm15
0000000142cc999f  410f59c0             mulps    xmm0, xmm8
0000000142cc99a3  f30f51d2             sqrtss   xmm2, xmm2
0000000142cc99a7  f30f5ef2             divss    xmm6, xmm2
0000000142cc99ab  410f28d1             movaps   xmm2, xmm9
0000000142cc99af  0f5cd5               subps    xmm2, xmm5
0000000142cc99b2  0fc6f600             shufps   xmm6, xmm6, 0
0000000142cc99b6  0f59f3               mulps    xmm6, xmm3
0000000142cc99b9  0f5cd0               subps    xmm2, xmm0
0000000142cc99bc  0f59d6               mulps    xmm2, xmm6
0000000142cc99bf  0f28ca               movaps   xmm1, xmm2
0000000142cc99c2  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cc99c6  f30f58d1             addss    xmm2, xmm1
0000000142cc99ca  0f28c1               movaps   xmm0, xmm1
0000000142cc99cd  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc99d1  f30f58d0             addss    xmm2, xmm0
0000000142cc99d5  410f28c6             movaps   xmm0, xmm14
0000000142cc99d9  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cc99dd  410f57d4             xorps    xmm2, xmm12
0000000142cc99e1  0fc2c201             cmpltps  xmm0, xmm2
0000000142cc99e5  0f50c0               movmskps eax, xmm0
0000000142cc99e8  83f80f               cmp      eax, 0xf
0000000142cc99eb  7563                 jne      0x142cc9a50
0000000142cc99ed  4584e4               test     r12b, r12b
0000000142cc99f0  755e                 jne      0x142cc9a50
0000000142cc99f2  0f28e6               movaps   xmm4, xmm6
0000000142cc99f5  410f59e0             mulps    xmm4, xmm8
0000000142cc99f9  0f28cc               movaps   xmm1, xmm4
0000000142cc99fc  0fc6cc99             shufps   xmm1, xmm4, 0x99
0000000142cc9a00  f30f58e1             addss    xmm4, xmm1
0000000142cc9a04  0f28c1               movaps   xmm0, xmm1
0000000142cc9a07  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc9a0b  f30f58e0             addss    xmm4, xmm0
0000000142cc9a0f  0fc6e400             shufps   xmm4, xmm4, 0
0000000142cc9a13  410f57e4             xorps    xmm4, xmm12
0000000142cc9a17  0f28c4               movaps   xmm0, xmm4
0000000142cc9a1a  0fc2058e32920001     cmpltps  xmm0, xmmword ptr [rip + 0x92328e]
0000000142cc9a22  0f50c0               movmskps eax, xmm0
0000000142cc9a25  83f80f               cmp      eax, 0xf
0000000142cc9a28  0f8423030000         je       0x142cc9d51
0000000142cc9a2e  0f284580             movaps   xmm0, xmmword ptr [rbp - 0x80]
0000000142cc9a32  0f5cd7               subps    xmm2, xmm7
0000000142cc9a35  0f5ed4               divps    xmm2, xmm4
0000000142cc9a38  410f58d7             addps    xmm2, xmm15
0000000142cc9a3c  0fc2c202             cmpleps  xmm0, xmm2
0000000142cc9a40  0f50c0               movmskps eax, xmm0
0000000142cc9a43  440f28fa             movaps   xmm15, xmm2
0000000142cc9a47  83f80f               cmp      eax, 0xf
0000000142cc9a4a  0f8401030000         je       0x142cc9d51
0000000142cc9a50  4532c0               xor      r8b, r8b
0000000142cc9a53  4533c9               xor      r9d, r9d
0000000142cc9a56  410f28cf             movaps   xmm1, xmm15
0000000142cc9a5a  bb01000000           mov      ebx, 1
0000000142cc9a5f  410f59c8             mulps    xmm1, xmm8
0000000142cc9a63  85d2                 test     edx, edx
0000000142cc9a65  7e51                 jle      0x142cc9ab8
0000000142cc9a67  488d4dd0             lea      rcx, [rbp - 0x30]
0000000142cc9a6b  0f1f440000           nop      dword ptr [rax + rax]
0000000142cc9a70  48635124             movsxd   rdx, dword ptr [rcx + 0x24]
0000000142cc9a74  488bc2               mov      rax, rdx
0000000142cc9a77  4803c0               add      rax, rax
0000000142cc9a7a  0f1084c500010000     movups   xmm0, xmmword ptr [rbp + rax*8 + 0x100]
0000000142cc9a82  0f58c1               addps    xmm0, xmm1
0000000142cc9a85  0f1101               movups   xmmword ptr [rcx], xmm0
0000000142cc9a88  0f5c41f0             subps    xmm0, xmmword ptr [rcx - 0x10]
0000000142cc9a8c  0f1141e0             movups   xmmword ptr [rcx - 0x20], xmm0
0000000142cc9a90  44395920             cmp      dword ptr [rcx + 0x20], r11d
0000000142cc9a94  750b                 jne      0x142cc9aa1
0000000142cc9a96  413bd2               cmp      edx, r10d
0000000142cc9a99  450fb6c0             movzx    r8d, r8b
0000000142cc9a9d  440f44c3             cmove    r8d, ebx
0000000142cc9aa1  8b95f0000000         mov      edx, dword ptr [rbp + 0xf0]
0000000142cc9aa7  41ffc1               inc      r9d
0000000142cc9aaa  4883c150             add      rcx, 0x50
0000000142cc9aae  443bca               cmp      r9d, edx
0000000142cc9ab1  7cbd                 jl       0x142cc9a70
0000000142cc9ab3  4584c0               test     r8b, r8b
0000000142cc9ab6  754d                 jne      0x142cc9b05
0000000142cc9ab8  4863c2               movsxd   rax, edx
0000000142cc9abb  0f58cd               addps    xmm1, xmm5
0000000142cc9abe  488d0c80             lea      rcx, [rax + rax*4]
0000000142cc9ac2  4803c9               add      rcx, rcx
0000000142cc9ac5  0f114ccdd0           movups   xmmword ptr [rbp + rcx*8 - 0x30], xmm1
0000000142cc9aca  410f5cc9             subps    xmm1, xmm9
0000000142cc9ace  44895ccdf0           mov      dword ptr [rbp + rcx*8 - 0x10], r11d
0000000142cc9ad3  440f114ccdc0         movups   xmmword ptr [rbp + rcx*8 - 0x40], xmm9
0000000142cc9ad9  448954cdf4           mov      dword ptr [rbp + rcx*8 - 0xc], r10d
0000000142cc9ade  0f114ccdb0           movups   xmmword ptr [rbp + rcx*8 - 0x50], xmm1
0000000142cc9ae3  0f280536123a00       movaps   xmm0, xmmword ptr [rip + 0x3a1236]
0000000142cc9aea  0f1144cde0           movups   xmmword ptr [rbp + rcx*8 - 0x20], xmm0
0000000142cc9aef  8b95f0000000         mov      edx, dword ptr [rbp + 0xf0]
0000000142cc9af5  440f281503af2b00     movaps   xmm10, xmmword ptr [rip + 0x2baf03]
0000000142cc9afd  ffc2                 inc      edx
0000000142cc9aff  8995f0000000         mov      dword ptr [rbp + 0xf0], edx
0000000142cc9b05  8bca                 mov      ecx, edx
0000000142cc9b07  83e901               sub      ecx, 1
0000000142cc9b0a  0f8448020000         je       0x142cc9d58
0000000142cc9b10  83e901               sub      ecx, 1
0000000142cc9b13  7476                 je       0x142cc9b8b
0000000142cc9b15  83e901               sub      ecx, 1
0000000142cc9b18  7446                 je       0x142cc9b60
0000000142cc9b1a  83f901               cmp      ecx, 1
0000000142cc9b1d  7533                 jne      0x142cc9b52
0000000142cc9b1f  488d55b0             lea      rdx, [rbp - 0x50]
0000000142cc9b23  488d4c2420           lea      rcx, [rsp + 0x20]
0000000142cc9b28  e813dcffff           call     0x142cc7740
0000000142cc9b2d  440f2815cbae2b00     movaps   xmm10, xmmword ptr [rip + 0x2baecb]
0000000142cc9b35  410f28dc             movaps   xmm3, xmm12
0000000142cc9b39  0f575c2420           xorps    xmm3, xmmword ptr [rsp + 0x20]
0000000142cc9b3e  8b95f0000000         mov      edx, dword ptr [rbp + 0xf0]
0000000142cc9b44  440f284500           movaps   xmm8, xmmword ptr [rbp]
0000000142cc9b49  0f2865b0             movaps   xmm4, xmmword ptr [rbp - 0x50]
0000000142cc9b4d  e9d1010000           jmp      0x142cc9d23
0000000142cc9b52  440f284500           movaps   xmm8, xmmword ptr [rbp]
0000000142cc9b57  0f2865b0             movaps   xmm4, xmmword ptr [rbp - 0x50]
0000000142cc9b5b  e9cc010000           jmp      0x142cc9d2c
0000000142cc9b60  488d55b0             lea      rdx, [rbp - 0x50]
0000000142cc9b64  488d4c2420           lea      rcx, [rsp + 0x20]
0000000142cc9b69  e812f2ffff           call     0x142cc8d80
0000000142cc9b6e  8b95f0000000         mov      edx, dword ptr [rbp + 0xf0]
0000000142cc9b74  410f28dc             movaps   xmm3, xmm12
0000000142cc9b78  0f575c2420           xorps    xmm3, xmmword ptr [rsp + 0x20]
0000000142cc9b7d  440f284500           movaps   xmm8, xmmword ptr [rbp]
0000000142cc9b82  0f2865b0             movaps   xmm4, xmmword ptr [rbp - 0x50]
0000000142cc9b86  e998010000           jmp      0x142cc9d23
0000000142cc9b8b  0f2865b0             movaps   xmm4, xmmword ptr [rbp - 0x50]
0000000142cc9b8f  440f284500           movaps   xmm8, xmmword ptr [rbp]
0000000142cc9b94  450f28d8             movaps   xmm11, xmm8
0000000142cc9b98  440f5cdc             subps    xmm11, xmm4
0000000142cc9b9c  410f28eb             movaps   xmm5, xmm11
0000000142cc9ba0  0f59ec               mulps    xmm5, xmm4
0000000142cc9ba3  0f28cd               movaps   xmm1, xmm5
0000000142cc9ba6  0fc6cd99             shufps   xmm1, xmm5, 0x99
0000000142cc9baa  f30f58e9             addss    xmm5, xmm1
0000000142cc9bae  0f28c1               movaps   xmm0, xmm1
0000000142cc9bb1  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc9bb5  f30f58e8             addss    xmm5, xmm0
0000000142cc9bb9  0fc6ed00             shufps   xmm5, xmm5, 0
0000000142cc9bbd  410f57ec             xorps    xmm5, xmm12
0000000142cc9bc1  0f28c5               movaps   xmm0, xmm5
0000000142cc9bc4  410fc2c202           cmpleps  xmm0, xmm10
0000000142cc9bc9  0f50c0               movmskps eax, xmm0
0000000142cc9bcc  83f80f               cmp      eax, 0xf
0000000142cc9bcf  751f                 jne      0x142cc9bf0
0000000142cc9bd1  0f280548113a00       movaps   xmm0, xmmword ptr [rip + 0x3a1148]
0000000142cc9bd8  410f28dc             movaps   xmm3, xmm12
0000000142cc9bdc  0f2945e0             movaps   xmmword ptr [rbp - 0x20], xmm0
0000000142cc9be0  0f57dc               xorps    xmm3, xmm4
0000000142cc9be3  8bd3                 mov      edx, ebx
0000000142cc9be5  899df0000000         mov      dword ptr [rbp + 0xf0], ebx
0000000142cc9beb  e92d010000           jmp      0x142cc9d1d
0000000142cc9bf0  410f28fb             movaps   xmm7, xmm11
0000000142cc9bf4  410f59f8             mulps    xmm7, xmm8
0000000142cc9bf8  0f28cf               movaps   xmm1, xmm7
0000000142cc9bfb  0fc6cf99             shufps   xmm1, xmm7, 0x99
0000000142cc9bff  f30f58f9             addss    xmm7, xmm1
0000000142cc9c03  0f28c1               movaps   xmm0, xmm1
0000000142cc9c06  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc9c0a  f30f58f8             addss    xmm7, xmm0
0000000142cc9c0e  0fc6ff00             shufps   xmm7, xmm7, 0
0000000142cc9c12  0f28c7               movaps   xmm0, xmm7
0000000142cc9c15  410fc2c202           cmpleps  xmm0, xmm10
0000000142cc9c1a  0f50c0               movmskps eax, xmm0
0000000142cc9c1d  83f80f               cmp      eax, 0xf
0000000142cc9c20  7544                 jne      0x142cc9c66
0000000142cc9c22  0f284510             movaps   xmm0, xmmword ptr [rbp + 0x10]
0000000142cc9c26  410f28e0             movaps   xmm4, xmm8
0000000142cc9c2a  0f2815ef103a00       movaps   xmm2, xmmword ptr [rip + 0x3a10ef]
0000000142cc9c31  410f28dc             movaps   xmm3, xmm12
0000000142cc9c35  0f284d20             movaps   xmm1, xmmword ptr [rbp + 0x20]
0000000142cc9c39  8bd3                 mov      edx, ebx
0000000142cc9c3b  0f2945c0             movaps   xmmword ptr [rbp - 0x40], xmm0
0000000142cc9c3f  410f57d8             xorps    xmm3, xmm8
0000000142cc9c43  0f284540             movaps   xmm0, xmmword ptr [rbp + 0x40]
0000000142cc9c47  0f2945f0             movaps   xmmword ptr [rbp - 0x10], xmm0
0000000142cc9c4b  0f295530             movaps   xmmword ptr [rbp + 0x30], xmm2
0000000142cc9c4f  899df0000000         mov      dword ptr [rbp + 0xf0], ebx
0000000142cc9c55  0f2965b0             movaps   xmmword ptr [rbp - 0x50], xmm4
0000000142cc9c59  0f294dd0             movaps   xmmword ptr [rbp - 0x30], xmm1
0000000142cc9c5d  0f2955e0             movaps   xmmword ptr [rbp - 0x20], xmm2
0000000142cc9c61  e9b7000000           jmp      0x142cc9d1d
0000000142cc9c66  440f28ef             movaps   xmm13, xmm7
0000000142cc9c6a  440f58ed             addps    xmm13, xmm5
0000000142cc9c6e  410f28c5             movaps   xmm0, xmm13
0000000142cc9c72  410fc2c202           cmpleps  xmm0, xmm10
0000000142cc9c77  0f50c0               movmskps eax, xmm0
0000000142cc9c7a  83f80f               cmp      eax, 0xf
0000000142cc9c7d  750f                 jne      0x142cc9c8e
0000000142cc9c7f  440f28ad00050000     movaps   xmm13, xmmword ptr [rbp + 0x500]
0000000142cc9c87  32c0                 xor      al, al
0000000142cc9c89  e991000000           jmp      0x142cc9d1f
0000000142cc9c8e  660f6f155ac62d00     movdqa   xmm2, xmmword ptr [rip + 0x2dc65a]
0000000142cc9c96  ba02000000           mov      edx, 2
0000000142cc9c9b  660f6f054d0e2b00     movdqa   xmm0, xmmword ptr [rip + 0x2b0e4d]
0000000142cc9ca3  660f6f0d85736c00     movdqa   xmm1, xmmword ptr [rip + 0x6c7385]
0000000142cc9cab  410f54c5             andps    xmm0, xmm13
0000000142cc9caf  0fc2c801             cmpltps  xmm1, xmm0
0000000142cc9cb3  410f5ed5             divps    xmm2, xmm13
0000000142cc9cb7  8995f0000000         mov      dword ptr [rbp + 0xf0], edx
0000000142cc9cbd  440f28ad00050000     movaps   xmm13, xmmword ptr [rbp + 0x500]
0000000142cc9cc5  0f54d1               andps    xmm2, xmm1
0000000142cc9cc8  410f55ca             andnps   xmm1, xmm10
0000000142cc9ccc  0f56d1               orps     xmm2, xmm1
0000000142cc9ccf  410f28c8             movaps   xmm1, xmm8
0000000142cc9cd3  0f28c2               movaps   xmm0, xmm2
0000000142cc9cd6  0f58cc               addps    xmm1, xmm4
0000000142cc9cd9  0f59c7               mulps    xmm0, xmm7
0000000142cc9cdc  0f59d5               mulps    xmm2, xmm5
0000000142cc9cdf  0f2945e0             movaps   xmmword ptr [rbp - 0x20], xmm0
0000000142cc9ce3  0f28c1               movaps   xmm0, xmm1
0000000142cc9ce6  0fc6c1c9             shufps   xmm0, xmm1, 0xc9
0000000142cc9cea  410f59c3             mulps    xmm0, xmm11
0000000142cc9cee  0f295530             movaps   xmmword ptr [rbp + 0x30], xmm2
0000000142cc9cf2  410f28d3             movaps   xmm2, xmm11
0000000142cc9cf6  410fc6d3c9           shufps   xmm2, xmm11, 0xc9
0000000142cc9cfb  0f28da               movaps   xmm3, xmm2
0000000142cc9cfe  0f59d9               mulps    xmm3, xmm1
0000000142cc9d01  0f5cd8               subps    xmm3, xmm0
0000000142cc9d04  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142cc9d08  0f28c3               movaps   xmm0, xmm3
0000000142cc9d0b  0fc6c3c9             shufps   xmm0, xmm3, 0xc9
0000000142cc9d0f  0f59da               mulps    xmm3, xmm2
0000000142cc9d12  410f59c3             mulps    xmm0, xmm11
0000000142cc9d16  0f5cd8               subps    xmm3, xmm0
0000000142cc9d19  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142cc9d1d  b001                 mov      al, 1
0000000142cc9d1f  410f57dc             xorps    xmm3, xmm12
0000000142cc9d23  0f295c2420           movaps   xmmword ptr [rsp + 0x20], xmm3
0000000142cc9d28  84c0                 test     al, al
0000000142cc9d2a  7425                 je       0x142cc9d51
0000000142cc9d2c  83fa04               cmp      edx, 4
0000000142cc9d2f  7538                 jne      0x142cc9d69
0000000142cc9d31  4180bda000000000     cmp      byte ptr [r13 + 0xa0], 0
0000000142cc9d39  7416                 je       0x142cc9d51
0000000142cc9d3b  0f28ad80000000       movaps   xmm5, xmmword ptr [rbp + 0x80]
0000000142cc9d42  4c8b4c2430           mov      r9, qword ptr [rsp + 0x30]
0000000142cc9d47  4183ff28             cmp      r15d, 0x28
0000000142cc9d4b  0f85ed000000         jne      0x142cc9e3e
0000000142cc9d51  32c0                 xor      al, al
0000000142cc9d53  e92b020000           jmp      0x142cc9f83
0000000142cc9d58  0f2865b0             movaps   xmm4, xmmword ptr [rbp - 0x50]
0000000142cc9d5c  440f284500           movaps   xmm8, xmmword ptr [rbp]
0000000142cc9d61  0f28dc               movaps   xmm3, xmm4
0000000142cc9d64  0f29642420           movaps   xmmword ptr [rsp + 0x20], xmm4
0000000142cc9d69  0f28ad80000000       movaps   xmm5, xmmword ptr [rbp + 0x80]
0000000142cc9d70  8bca                 mov      ecx, edx
0000000142cc9d72  83e901               sub      ecx, 1
0000000142cc9d75  7476                 je       0x142cc9ded
0000000142cc9d77  83e901               sub      ecx, 1
0000000142cc9d7a  745d                 je       0x142cc9dd9
0000000142cc9d7c  83e901               sub      ecx, 1
0000000142cc9d7f  743a                 je       0x142cc9dbb
0000000142cc9d81  83f901               cmp      ecx, 1
0000000142cc9d84  7406                 je       0x142cc9d8c
0000000142cc9d86  410f28d2             movaps   xmm2, xmm10
0000000142cc9d8a  eb64                 jmp      0x142cc9df0
0000000142cc9d8c  0f285530             movaps   xmm2, xmmword ptr [rbp + 0x30]
0000000142cc9d90  0f2845e0             movaps   xmm0, xmmword ptr [rbp - 0x20]
0000000142cc9d94  0f284d50             movaps   xmm1, xmmword ptr [rbp + 0x50]
0000000142cc9d98  410f59d0             mulps    xmm2, xmm8
0000000142cc9d9c  0f59c4               mulps    xmm0, xmm4
0000000142cc9d9f  0f59cd               mulps    xmm1, xmm5
0000000142cc9da2  0f58d0               addps    xmm2, xmm0
0000000142cc9da5  0f2885a0000000       movaps   xmm0, xmmword ptr [rbp + 0xa0]
0000000142cc9dac  0f5985d0000000       mulps    xmm0, xmmword ptr [rbp + 0xd0]
0000000142cc9db3  0f58d1               addps    xmm2, xmm1
0000000142cc9db6  0f58d0               addps    xmm2, xmm0
0000000142cc9db9  eb35                 jmp      0x142cc9df0
0000000142cc9dbb  0f285530             movaps   xmm2, xmmword ptr [rbp + 0x30]
0000000142cc9dbf  0f2845e0             movaps   xmm0, xmmword ptr [rbp - 0x20]
0000000142cc9dc3  0f284d50             movaps   xmm1, xmmword ptr [rbp + 0x50]
0000000142cc9dc7  410f59d0             mulps    xmm2, xmm8
0000000142cc9dcb  0f59c4               mulps    xmm0, xmm4
0000000142cc9dce  0f59cd               mulps    xmm1, xmm5
0000000142cc9dd1  0f58d0               addps    xmm2, xmm0
0000000142cc9dd4  0f58d1               addps    xmm2, xmm1
0000000142cc9dd7  eb17                 jmp      0x142cc9df0
0000000142cc9dd9  0f285530             movaps   xmm2, xmmword ptr [rbp + 0x30]
0000000142cc9ddd  0f2845e0             movaps   xmm0, xmmword ptr [rbp - 0x20]
0000000142cc9de1  410f59d0             mulps    xmm2, xmm8
0000000142cc9de5  0f59c4               mulps    xmm0, xmm4
0000000142cc9de8  0f58d0               addps    xmm2, xmm0
0000000142cc9deb  eb03                 jmp      0x142cc9df0
0000000142cc9ded  0f28d4               movaps   xmm2, xmm4
0000000142cc9df0  4c8b4c2430           mov      r9, qword ptr [rsp + 0x30]
0000000142cc9df5  41ffc7               inc      r15d
0000000142cc9df8  45897930             mov      dword ptr [r9 + 0x30], r15d
0000000142cc9dfc  440f2815fcab2b00     movaps   xmm10, xmmword ptr [rip + 0x2babfc]
0000000142cc9e04  4183ff14             cmp      r15d, 0x14
0000000142cc9e08  0f8d39ffffff         jge      0x142cc9d47
0000000142cc9e0e  0f287c2440           movaps   xmm7, xmmword ptr [rsp + 0x40]
0000000142cc9e13  440f288500010000     movaps   xmm8, xmmword ptr [rbp + 0x100]
0000000142cc9e1b  440f285c2450         movaps   xmm11, xmmword ptr [rsp + 0x50]
0000000142cc9e21  0f28642460           movaps   xmm4, xmmword ptr [rsp + 0x60]
0000000142cc9e26  e9a3f9ffff           jmp      0x142cc97ce
0000000142cc9e2b  4180bda000000000     cmp      byte ptr [r13 + 0xa0], 0
0000000142cc9e33  0f8418ffffff         je       0x142cc9d51
0000000142cc9e39  e909ffffff           jmp      0x142cc9d47
0000000142cc9e3e  85d2                 test     edx, edx
0000000142cc9e40  0f8e93000000         jle      0x142cc9ed9
0000000142cc9e46  83ea01               sub      edx, 1
0000000142cc9e49  0f8485000000         je       0x142cc9ed4
0000000142cc9e4f  83ea01               sub      edx, 1
0000000142cc9e52  7468                 je       0x142cc9ebc
0000000142cc9e54  83ea01               sub      edx, 1
0000000142cc9e57  7440                 je       0x142cc9e99
0000000142cc9e59  83fa01               cmp      edx, 1
0000000142cc9e5c  7406                 je       0x142cc9e64
0000000142cc9e5e  450f28ca             movaps   xmm9, xmm10
0000000142cc9e62  eb75                 jmp      0x142cc9ed9
0000000142cc9e64  440f284d10           movaps   xmm9, xmmword ptr [rbp + 0x10]
0000000142cc9e69  440f594d30           mulps    xmm9, xmmword ptr [rbp + 0x30]
0000000142cc9e6e  0f2845c0             movaps   xmm0, xmmword ptr [rbp - 0x40]
0000000142cc9e72  0f5945e0             mulps    xmm0, xmmword ptr [rbp - 0x20]
0000000142cc9e76  0f284d60             movaps   xmm1, xmmword ptr [rbp + 0x60]
0000000142cc9e7a  0f59cd               mulps    xmm1, xmm5
0000000142cc9e7d  440f58c8             addps    xmm9, xmm0
0000000142cc9e81  0f2885b0000000       movaps   xmm0, xmmword ptr [rbp + 0xb0]
0000000142cc9e88  0f5985d0000000       mulps    xmm0, xmmword ptr [rbp + 0xd0]
0000000142cc9e8f  440f58c9             addps    xmm9, xmm1
0000000142cc9e93  440f58c8             addps    xmm9, xmm0
0000000142cc9e97  eb40                 jmp      0x142cc9ed9
0000000142cc9e99  440f284d10           movaps   xmm9, xmmword ptr [rbp + 0x10]
0000000142cc9e9e  440f594d30           mulps    xmm9, xmmword ptr [rbp + 0x30]
0000000142cc9ea3  0f2845c0             movaps   xmm0, xmmword ptr [rbp - 0x40]
0000000142cc9ea7  0f5945e0             mulps    xmm0, xmmword ptr [rbp - 0x20]
0000000142cc9eab  0f284d60             movaps   xmm1, xmmword ptr [rbp + 0x60]
0000000142cc9eaf  0f59cd               mulps    xmm1, xmm5
0000000142cc9eb2  440f58c8             addps    xmm9, xmm0
0000000142cc9eb6  440f58c9             addps    xmm9, xmm1
0000000142cc9eba  eb1d                 jmp      0x142cc9ed9
0000000142cc9ebc  440f284d10           movaps   xmm9, xmmword ptr [rbp + 0x10]
0000000142cc9ec1  0f2845c0             movaps   xmm0, xmmword ptr [rbp - 0x40]
0000000142cc9ec5  440f594d30           mulps    xmm9, xmmword ptr [rbp + 0x30]
0000000142cc9eca  0f5945e0             mulps    xmm0, xmmword ptr [rbp - 0x20]
0000000142cc9ece  440f58c8             addps    xmm9, xmm0
0000000142cc9ed2  eb05                 jmp      0x142cc9ed9
0000000142cc9ed4  440f284dc0           movaps   xmm9, xmmword ptr [rbp - 0x40]
0000000142cc9ed9  f30f102537694400     movss    xmm4, dword ptr [rip + 0x446937]
0000000142cc9ee1  0f28d3               movaps   xmm2, xmm3
0000000142cc9ee4  0f59d3               mulps    xmm2, xmm3
0000000142cc9ee7  0f28ca               movaps   xmm1, xmm2
0000000142cc9eea  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cc9eee  f30f58d1             addss    xmm2, xmm1
0000000142cc9ef2  0f28c1               movaps   xmm0, xmm1
0000000142cc9ef5  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc9ef9  f30f58d0             addss    xmm2, xmm0
0000000142cc9efd  0f2fd4               comiss   xmm2, xmm4
0000000142cc9f00  7619                 jbe      0x142cc9f1b
0000000142cc9f02  f30f1035da0b2b00     movss    xmm6, dword ptr [rip + 0x2b0bda]
0000000142cc9f0a  f30f51d2             sqrtss   xmm2, xmm2
0000000142cc9f0e  f30f5ef2             divss    xmm6, xmm2
0000000142cc9f12  0fc6f600             shufps   xmm6, xmm6, 0
0000000142cc9f16  0f59f3               mulps    xmm6, xmm3
0000000142cc9f19  eb44                 jmp      0x142cc9f5f
0000000142cc9f1b  410f109d80000000     movups   xmm3, xmmword ptr [r13 + 0x80]
0000000142cc9f23  0f28d3               movaps   xmm2, xmm3
0000000142cc9f26  0f59d3               mulps    xmm2, xmm3
0000000142cc9f29  0f28ca               movaps   xmm1, xmm2
0000000142cc9f2c  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cc9f30  f30f58d1             addss    xmm2, xmm1
0000000142cc9f34  0f28c1               movaps   xmm0, xmm1
0000000142cc9f37  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cc9f3b  f30f58d0             addss    xmm2, xmm0
0000000142cc9f3f  0f2fd4               comiss   xmm2, xmm4
0000000142cc9f42  761b                 jbe      0x142cc9f5f
0000000142cc9f44  f30f1035980b2b00     movss    xmm6, dword ptr [rip + 0x2b0b98]
0000000142cc9f4c  f30f51d2             sqrtss   xmm2, xmm2
0000000142cc9f50  f30f5ef2             divss    xmm6, xmm2
0000000142cc9f54  0fc6f600             shufps   xmm6, xmm6, 0
0000000142cc9f58  0f59f3               mulps    xmm6, xmm3
0000000142cc9f5b  410f57f4             xorps    xmm6, xmm12
0000000142cc9f5f  440f584d90           addps    xmm9, xmmword ptr [rbp - 0x70]
0000000142cc9f64  0f28c6               movaps   xmm0, xmm6
0000000142cc9f67  410f117110           movups   xmmword ptr [r9 + 0x10], xmm6
0000000142cc9f6c  0f5945a0             mulps    xmm0, xmmword ptr [rbp - 0x60]
0000000142cc9f70  b001                 mov      al, 1
0000000142cc9f72  45897930             mov      dword ptr [r9 + 0x30], r15d
0000000142cc9f76  450f117920           movups   xmmword ptr [r9 + 0x20], xmm15
0000000142cc9f7b  440f58c8             addps    xmm9, xmm0
0000000142cc9f7f  450f1109             movups   xmmword ptr [r9], xmm9
0000000142cc9f83  488b8d00090000       mov      rcx, qword ptr [rbp + 0x900]
0000000142cc9f8a  4833cc               xor      rcx, rsp
0000000142cc9f8d  e8ae9d9fff           call     0x1426c3d40
0000000142cc9f92  4c8d9c24b00a0000     lea      r11, [rsp + 0xab0]
0000000142cc9f9a  498b5b38             mov      rbx, qword ptr [r11 + 0x38]
0000000142cc9f9e  498b7340             mov      rsi, qword ptr [r11 + 0x40]
0000000142cc9fa2  498b7b48             mov      rdi, qword ptr [r11 + 0x48]
0000000142cc9fa6  410f2873f0           movaps   xmm6, xmmword ptr [r11 - 0x10]
0000000142cc9fab  410f287be0           movaps   xmm7, xmmword ptr [r11 - 0x20]
0000000142cc9fb0  450f2843d0           movaps   xmm8, xmmword ptr [r11 - 0x30]
0000000142cc9fb5  450f284bc0           movaps   xmm9, xmmword ptr [r11 - 0x40]
0000000142cc9fba  450f2853b0           movaps   xmm10, xmmword ptr [r11 - 0x50]
0000000142cc9fbf  450f285ba0           movaps   xmm11, xmmword ptr [r11 - 0x60]
0000000142cc9fc4  450f286390           movaps   xmm12, xmmword ptr [r11 - 0x70]
0000000142cc9fc9  450f286b80           movaps   xmm13, xmmword ptr [r11 - 0x80]
0000000142cc9fce  450f28b370ffffff     movaps   xmm14, xmmword ptr [r11 - 0x90]
0000000142cc9fd6  450f28bb60ffffff     movaps   xmm15, xmmword ptr [r11 - 0xa0]
0000000142cc9fde  498be3               mov      rsp, r11
0000000142cc9fe1  415f                 pop      r15
0000000142cc9fe3  415e                 pop      r14
0000000142cc9fe5  415d                 pop      r13
0000000142cc9fe7  415c                 pop      r12
0000000142cc9fe9  5d                   pop      rbp
0000000142cc9fea  c3                   ret      
